# frozen_string_literal: true

# Our load balancers append the connecting client to X-Forwarded-For and pass the RFC 7239 Forwarded
# header through unchanged, so a Forwarded header is always client-supplied. Read the client IP, scheme,
# host and port from the X-Forwarded-* headers only (GHSA-2gff-2mmg-m73p).
Rack::Request.forwarded_priority = [:x_forwarded]
