package main

import "os"

func main() {
	if err := os.Remove("one"); err != nil {
		panic(err)
	}
}
