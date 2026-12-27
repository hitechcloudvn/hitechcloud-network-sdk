# hitechcloud-network (Ruby)

Official Ruby SDK for HiTechCloud Network. Ruby 3.0+, standard library only.

```ruby
# Gemfile
gem "hitechcloud-network", git: "https://github.com/hitechcloudvn/hitechcloud-network-sdk", glob: "ruby/*.gemspec"
```

```ruby
require "hitechcloud/network"

client = HiTechCloudNetwork::Client.new # reads HITECHCLOUD_API_URL, HITECHCLOUD_TOKEN
```

Errors inherit from `HiTechCloudNetwork::Error` (`APIError` subclasses carry `status`, `code`, `body`, `retry_after`).
See the repository README and https://developers.hitechcloud.vn/sdk.
