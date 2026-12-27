# HiTechCloud Network — .NET SDK

NuGet package: `HiTechCloud.Network` (.NET 8).

```csharp
using HiTechCloud.Network;

var client = new NetworkClient(new ClientOptions { ApiKey = Environment.GetEnvironmentVariable("HITECHCLOUD_TOKEN") });
```

Build and test: `dotnet test tests/HiTechCloud.Network.Tests`. See the repository [README](../README.md) for the full guide.
