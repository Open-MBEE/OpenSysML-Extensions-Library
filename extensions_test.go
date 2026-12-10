package extensionslibrary

import (
	"crypto/sha256"
	"encoding/hex"
	"encoding/json"
	"io/fs"
	"slices"
	"testing"
)

// The embedded tree is the published project: every file .meta.json records
// is embedded with the recorded checksum, and nothing else is.
func TestEmbeddedFilesAreTheRecordedProject(t *testing.T) {
	raw, err := fs.ReadFile(FS(), ".meta.json")
	if err != nil {
		t.Fatal(err)
	}
	var meta struct {
		Checksum map[string]struct {
			Algorithm string `json:"algorithm"`
			Value     string `json:"value"`
		} `json:"checksum"`
	}
	if err := json.Unmarshal(raw, &meta); err != nil {
		t.Fatal(err)
	}
	if len(meta.Checksum) == 0 {
		t.Fatal(".meta.json records no checksums")
	}

	unrecorded := []string{".meta.json", ".project.json", "engine-contract.json"}
	var embedded []string
	err = fs.WalkDir(FS(), ".", func(path string, d fs.DirEntry, err error) error {
		if err != nil {
			return err
		}
		if !d.IsDir() && !slices.Contains(unrecorded, path) {
			embedded = append(embedded, path)
		}
		return nil
	})
	if err != nil {
		t.Fatal(err)
	}
	for _, name := range unrecorded {
		if _, err := fs.Stat(FS(), name); err != nil {
			t.Errorf("%s is not embedded: %v", name, err)
		}
	}

	recorded := make([]string, 0, len(meta.Checksum))
	for name := range meta.Checksum {
		recorded = append(recorded, name)
	}
	slices.Sort(recorded)
	slices.Sort(embedded)
	if !slices.Equal(embedded, recorded) {
		t.Fatalf("embedded files and .meta.json disagree\nembedded: %v\nrecorded: %v", embedded, recorded)
	}

	for _, name := range recorded {
		entry := meta.Checksum[name]
		if entry.Algorithm != "SHA256" {
			t.Errorf("%s: checksum algorithm %q, want SHA256", name, entry.Algorithm)
			continue
		}
		data, err := fs.ReadFile(FS(), name)
		if err != nil {
			t.Errorf("%s: %v", name, err)
			continue
		}
		sum := sha256.Sum256(data)
		if got := hex.EncodeToString(sum[:]); got != entry.Value {
			t.Errorf("%s: embedded bytes hash to %s, .meta.json records %s", name, got, entry.Value)
		}
	}
}
