# frozen_string_literal: true

require "rails_helper"

require "prism"
require "rack"

require "generators/thermite/install/rack/rack_generator"

RSpec.describe Thermite::Install::RackGenerator do
  def initializer_path = File.join(destination_root, "config/initializers/rack.rb")

  it "completes successfully" do
    expect { run_generator }.not_to raise_error
  end

  it "writes a syntactically valid initializer" do
    run_generator

    expect(Prism.parse_file(initializer_path).errors).to be_empty
  end

  it "makes Rack read forwarded values from X-Forwarded-* headers only" do
    run_generator
    original_priority = Rack::Request.forwarded_priority

    load initializer_path

    expect(Rack::Request.forwarded_priority).to eq([:x_forwarded])
  ensure
    Rack::Request.forwarded_priority = original_priority
  end
end
