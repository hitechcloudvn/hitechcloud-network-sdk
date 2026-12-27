# hitechcloud-network (Rust)

Official Rust SDK for HiTechCloud Network. Async (Tokio + reqwest with rustls); enable the `blocking` feature for `BlockingClient`.

```toml
[dependencies]
hitechcloud-network = { git = "https://github.com/hitechcloudvn/hitechcloud-network-sdk" }
tokio = { version = "1", features = ["macros", "rt-multi-thread"] }
```

```rust
use hitechcloud_network::{Client, Options};

# async fn run() -> Result<(), hitechcloud_network::Error> {
let client = Client::new(Options::default())?; // reads HITECHCLOUD_API_URL, HITECHCLOUD_TOKEN
# Ok(()) }
```

See the repository README and https://developers.hitechcloud.vn/sdk.
