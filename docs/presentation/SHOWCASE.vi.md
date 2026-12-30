<p align="center"><img src="images/banner-vi.png" alt="SDK HiTechCloud Network"></p>

# Showcase: SDK HiTechCloud Network

[English](SHOWCASE.md) · **Tiếng Việt** · [Về README](../../README.vi.md)

Địa chỉ IP, reverse DNS và IPAM của dịch vụ mạng HiTechCloud ngay trong code.

Tải về: [PowerPoint](hitechcloud-network-sdk-vi.pptx) · [PDF](hitechcloud-network-sdk-vi.pdf)

## Địa chỉ khớp với sổ sách

| Trước đây | Với dự án này |
| --- | --- |
| Bảng quy hoạch IP lúc nào cũng cũ | Công cụ của bạn đọc IP và dải mạng được cấp từ API |
| Máy chủ thư phải chờ ticket đặt reverse DNS | Script của bạn tự đặt tên bằng lời gọi cập nhật rDNS |
| Nhóm di động và nhóm máy chủ hiểu API mỗi bên một kiểu | Client Kotlin, Swift, Dart theo cùng quy tắc với client phía máy chủ |
| Xử lý lỗi bằng cách so mã trạng thái từng chỗ | Lỗi có kiểu riêng: xác thực, không tìm thấy, vượt giới hạn và các loại khác |

## Nhóm mạng gồm những gì

<img src="images/features-vi.png" alt="IP được cấp; Reverse DNS; Dải mạng; Vòng đời dịch vụ; 11 client sinh tự động; Sandbox OTE">

## Đặt reverse DNS

<img src="images/flow-vi.png" alt="Tìm dịch vụ → Đọc IP → Cập nhật → Kiểm tra">

## Một manifest, mười một client

| Thành phần | Nhiệm vụ |
| --- | --- |
| 11 thư mục ngôn ngữ | Mã nguồn client, README, ví dụ và unit test cho từng ngôn ngữ |
| sdk-manifest.json | Mô tả API dùng để sinh mọi client: 17 endpoint |
| Nhóm endpoint: 4 | services, networkServices, ipprovisioningSingle, hiTechCloudIpam |
| hitechcloud-network-laravel | Gói Laravel riêng, xây trên client PHP |
| GitHub release | Gói đã build, mã kiểm tra và ghi chú thay đổi của từng phiên bản |

## Từ cài đặt đến yêu cầu đầu tiên

1. Tạo token cá nhân tại my.hitechcloud.vn (API & MCP)
2. Cài gói cho ngôn ngữ của bạn, xem bảng Cài đặt
3. Đặt HITECHCLOUD_TOKEN và HITECHCLOUD_ENV=ote
4. Chạy tệp mẫu trong thư mục examples của ngôn ngữ bạn dùng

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

## Giới hạn và trách nhiệm

- **Không cấu hình lưu lượng.** Luật cân bằng tải, peer VPN và cache CDN không nằm trong API này
- **PTR cần bản ghi xuôi.** Hãy tạo bản ghi xuôi trước, nếu không máy chủ thư khác vẫn từ chối
- **Chưa có trên mọi registry.** PHP và Rust có trên registry công khai; npm, PyPI, Maven, NuGet, RubyGems và pub.dev cài từ bản release

## Xem trước bài giới thiệu

[<img src="images/deck-vi.png" alt="Xem trước bài giới thiệu">](hitechcloud-network-sdk-vi.pdf)
