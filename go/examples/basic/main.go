// Example: credentials come from HITECHCLOUD_TOKEN.
package main

import (
	"context"
	"fmt"
	"log"

	network "github.com/hitechcloudvn/hitechcloud-network-sdk/go"
)

func main() {
	client, err := network.NewClient(network.Options{})
	if err != nil {
		log.Fatal(err)
	}
	result, err := client.Services.Service(context.Background())
	if err != nil {
		log.Fatal(err)
	}
	fmt.Println(result)
}
