target "docker-metadata-action" {}

variable "APP" {
  default = "paseo"
}

variable "VERSION" {
  // renovate: datasource=docker depName=ghcr.io/getpaseo/paseo
  default = "0.22.4"
}

variable "CLAUDE_CODE_VERSION" {
  // renovate: datasource=npm depName=@anthropic-ai/claude-code
  default = "2.1.353"
}

variable "CODEX_VERSION" {
  // renovate: datasource=npm depName=@openai/codex
  default = "0.179.0"
}

variable "SOURCE" {
  default = "https://github.com/getpaseo/paseo"
}

group "default" {
  targets = ["image-local"]
}

target "image" {
  inherits = ["docker-metadata-action"]
  args = {
    VERSION             = "${VERSION}"
    CLAUDE_CODE_VERSION = "${CLAUDE_CODE_VERSION}"
    CODEX_VERSION       = "${CODEX_VERSION}"
  }
  labels = {
    "org.opencontainers.image.source" = "${SOURCE}"
  }
}

target "image-local" {
  inherits = ["image"]
  output   = ["type=docker"]
  tags     = ["${APP}:${VERSION}"]
}

target "image-all" {
  inherits = ["image"]
  platforms = [
    "linux/amd64",
    "linux/arm64"
  ]
}
