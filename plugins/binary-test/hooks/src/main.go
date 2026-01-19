package main

import (
	"fmt"
	"os"
	"runtime"
)

func main() {
	if len(os.Args) > 1 && os.Args[1] == "version" {
		fmt.Println("test-hook 0.0.1")
		return
	}
	fmt.Printf("Hello from binary! OS=%s ARCH=%s\n", runtime.GOOS, runtime.GOARCH)
}
