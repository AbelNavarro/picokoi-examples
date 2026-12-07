// Command job runs a task and pings Picokoi (https://picokoi.com):
// a success ping, or /fail when the task returns an error.
//
//	PICOKOI_PING_URL=https://ping.picokoi.com/<token> go run .
package main

import (
	"fmt"
	"log"
	"net/http"
	"os"
	"time"
)

func run() error {
	fmt.Println("replace with your job")
	return nil
}

func ping(suffix string) {
	url := os.Getenv("PICOKOI_PING_URL")
	if url == "" {
		return
	}
	client := &http.Client{Timeout: 10 * time.Second}
	resp, err := client.Get(url + suffix)
	if err != nil {
		log.Print("picokoi ping failed") // the error text would contain the secret URL
		return
	}
	resp.Body.Close()
}

func main() {
	if err := run(); err != nil {
		ping("/fail")
		log.Fatal(err)
	}
	ping("")
}
