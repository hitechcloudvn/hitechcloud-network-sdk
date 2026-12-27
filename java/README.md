# HiTechCloud Network — Java SDK

Maven coordinates: `vn.hitechcloud:hitechcloud-network:0.1.0` (Java 17+).

```java
NetworkClient client = ClientOptions.builder()
    .apiKey(System.getenv("HITECHCLOUD_TOKEN"))
    .build();
```

Build and test: `mvn -B test`. See the repository [README](../README.md) for the full guide.
