package main

import "os"

func main() {
	if _, err := os.Stdout.WriteString("Full Cycle Rocks!!\n"); err != nil {
		os.Exit(1)
	}
}
