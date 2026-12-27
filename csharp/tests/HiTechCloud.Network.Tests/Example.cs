// Example (not a test): credentials come from HITECHCLOUD_TOKEN.
using System;
using System.Threading.Tasks;
using HiTechCloud.Network;

namespace HiTechCloud.Network.Tests
{
    internal static class Example
    {
        public static async Task RunAsync()
        {
            var client = new NetworkClient();
            try
            {
                Console.WriteLine(await client.Services.ServiceAsync());
            }
            catch (ApiException e)
            {
                Console.Error.WriteLine($"HTTP {e.Status} {e.Code}: {e.Message}");
            }
        }
    }
}
