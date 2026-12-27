// Example: credentials come from HITECHCLOUD_TOKEN.
// Run: swift run HiTechCloudNetworkExample
import Foundation
import HiTechCloudNetwork

@main
struct BasicExample {
    static func main() async {
        do {
            let client = try Network()
            let result = try await client.services.service()
            print(result)
        } catch let error as APIError {
            print("HTTP \(error.status) \(error.code ?? ""): \(error.message)")
        } catch {
            print(error)
        }
    }
}
