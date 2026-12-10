// Package extensionslibrary embeds the OpenSysML Extensions Library project
// so a Go program can bundle it by requiring this module at a version instead
// of copying the files.
package extensionslibrary

import (
	"embed"
	"io/fs"
)

//go:embed libraries/*.sysml libraries/*.kerml engine-contract.json .project.json .meta.json LICENSE
var project embed.FS

// FS returns the project tree as it is at this module version: the units
// under libraries/, engine-contract.json, the .project.json and .meta.json
// manifests, and LICENSE.
func FS() fs.FS { return project }
