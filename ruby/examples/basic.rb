# frozen_string_literal: true

# Credentials come from HITECHCLOUD_TOKEN.
# Run: ruby -Ilib examples/basic.rb

require "hitechcloud/network"

client = HiTechCloudNetwork::Client.new
begin
  puts client.services.service.inspect
rescue HiTechCloudNetwork::Error => e
  warn "#{e.class}: #{e.message}"
end
