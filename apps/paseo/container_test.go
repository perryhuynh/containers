package main

import (
	"testing"

	"github.com/home-operations/containers/testhelpers"
)

func Test(t *testing.T) {
	image := testhelpers.GetTestImage("ghcr.io/perryhuynh/paseo:rolling")

	testhelpers.TestCommandSucceeds(t, image, nil, "/usr/local/bin/paseo", "--version")
	testhelpers.TestCommandSucceeds(t, image, nil, "/usr/local/bin/claude", "--version")
	testhelpers.TestCommandSucceeds(t, image, nil, "/usr/local/bin/codex", "--version")
	testhelpers.TestCommandSucceeds(t, image, nil, "/usr/bin/git", "--version")
	testhelpers.TestCommandSucceeds(t, image, nil, "/usr/bin/rg", "--version")
}
