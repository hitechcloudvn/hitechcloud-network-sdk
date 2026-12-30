<p align="center"><img src="images/banner-en.png" alt="HiTechCloud Network SDK"></p>

# HiTechCloud Network SDK: showcase

**English** · [Tiếng Việt](SHOWCASE.vi.md) · [Back to README](../../README.md)

IP addresses, reverse DNS and IPAM of your HiTechCloud network services from code.

Download: [PowerPoint](hitechcloud-network-sdk-en.pptx) · [PDF](hitechcloud-network-sdk-en.pdf)

## Addresses that match your records

| Before | With this project |
| --- | --- |
| The IP plan is a document that is always out of date | Your tools read assigned IPs and subnets from the API |
| A mail server waits for a reverse DNS ticket | setrdns sets the name from your own script |
| The mobile team and the server team read the API differently | Kotlin, Swift and Dart clients follow the same rules as the server ones |
| Error handling means comparing status codes by hand | Errors arrive as types: authentication, not found, rate limit and more |

## What the network group covers

<img src="images/features-en.png" alt="Assigned IPs; Reverse DNS; Subnets; Service lifecycle; 11 generated clients; OTE sandbox">

## Setting reverse DNS

<img src="images/flow-en.png" alt="Find the service → Read the IPs → Update → Verify">

## One manifest, eleven clients

| Part | What it does |
| --- | --- |
| 11 language folders | Client source, README, example and unit tests for each language |
| sdk-manifest.json | The API description that all clients are generated from: 17 endpoints |
| Endpoint groups: 4 | services, networkServices, ipprovisioningSingle, hiTechCloudIpam |
| hitechcloud-network-laravel | Separate Laravel package built on the PHP client |
| GitHub releases | Built packages, checksums and the changelog of each version |

## From install to first request

1. Create a personal access token at my.hitechcloud.vn (API & MCP)
2. Install the package for your language, see the Install table
3. Set HITECHCLOUD_TOKEN and HITECHCLOUD_ENV=ote
4. Run the example in the examples folder of your language

```bash
# PHP (Packagist) and Rust (crates.io)
composer require hitechcloud/network-sdk
cargo add hitechcloud-network

# Python and Go, from the release tag
REPO=github.com/hitechcloudvn/hitechcloud-network-sdk
pip install "git+https://$REPO@v0.3.0#subdirectory=python"
go get $REPO/go@v0.3.0

export HITECHCLOUD_TOKEN=hbuat_...
export HITECHCLOUD_ENV=ote   # sandbox, remove for production
```

## Limits and duties

- **No traffic settings.** Load balancer rules, VPN peers and CDN caching are not in this API
- **PTR needs a matching record.** Create the forward record first, or mail servers will still reject the address
- **Not on every registry yet.** PHP and Rust are on public registries; npm, PyPI, Maven, NuGet, RubyGems and pub.dev install from the release

## Deck preview

[<img src="images/deck-en.png" alt="Deck preview">](hitechcloud-network-sdk-en.pdf)
