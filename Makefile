.PHONY: clean build test

clean:
	go clean ./...

build:
	go build ./...

test:
	go test -race -v ./...

cover:
	go test -cover ./...

# Run one test: make one T=TestSolve/many_items
one:
	go test -v -run '$(T)' ./...