package main

import (
	"livina/backend/internal/app"
	"log"
	"os"
)

func main() {
	var err error
	if len(os.Args) > 1 {
		switch os.Args[1] {
		case "migrate":
			err = app.Migrate()
		case "admin":
			err = app.BootstrapAdmin()
		default:
			log.Fatal("unknown command")
		}
	} else {
		err = app.Run()
	}
	if err != nil {
		log.Fatal(err)
	}
}
