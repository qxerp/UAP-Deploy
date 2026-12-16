# UAP Community Edition - Windows Installer Build Makefile
# Prerequisites: Go 1.25+, Node.js 18+, Inno Setup 6 (iscc), MongoDB Windows binaries in vendor/mongo/

BUILD_DIR   := build
SERVER_DIR  := ../../UAP-Server
WEB_DIR     := ../../UAP-Web
SEED_FILE   := ../seed/qxerp-seed.archive
GO_FLAGS    := -trimpath -ldflags="-s -w"

.PHONY: all clean frontend server vendor config seed setup

all: clean frontend server vendor config seed

clean:
	rm -rf $(BUILD_DIR)
	mkdir -p $(BUILD_DIR)

frontend:
	cd $(WEB_DIR) && npm ci && npm run release && npx cross-env NODE_ENV=production API_SERVER=/wwwapi/ WEBPACK_PUBLIC_PATH=/dist/pack/ npx gulp generate-mainweb && npx gulp copy
	mkdir -p $(BUILD_DIR)/web/dist
	cp -R $(WEB_DIR)/build/dist/* $(BUILD_DIR)/web/dist/
	if [ -d "$(WEB_DIR)/build/files" ]; then mkdir -p $(BUILD_DIR)/web/files && cp -R $(WEB_DIR)/build/files/* $(BUILD_DIR)/web/files/; fi
	if [ -d "$(WEB_DIR)/build/pdf" ]; then mkdir -p $(BUILD_DIR)/web/pdf && cp -R $(WEB_DIR)/build/pdf/* $(BUILD_DIR)/web/pdf/; fi

server:
	cd $(SERVER_DIR) && CGO_ENABLED=0 GOOS=windows GOARCH=amd64 go build $(GO_FLAGS) -o $(abspath $(BUILD_DIR))/uap-server.exe ./cmd/server

vendor:
	mkdir -p $(BUILD_DIR)/vendor/mongo
	if [ -d "vendor/mongo" ]; then cp -R vendor/mongo/* $(BUILD_DIR)/vendor/mongo/; else echo "WARNING: place mongod.exe in windows/vendor/mongo/ before running iscc"; fi

config:
	mkdir -p $(BUILD_DIR)/config
	cp config.yaml $(BUILD_DIR)/config/config.yaml
	cp config.yaml $(BUILD_DIR)/config/config.example.yaml

seed:
	mkdir -p $(BUILD_DIR)/seed
	cp $(SEED_FILE) $(BUILD_DIR)/seed/qxerp-seed.archive

setup: all
	iscc setup.iss
