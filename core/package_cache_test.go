package main

import (
	"fmt"
	"sync"
	"testing"
)

func TestUIDPackageCacheHitMissAndEmpty(t *testing.T) {
	var cache uidPackageCache

	if got, ok := cache.get(10001); ok || got != "" {
		t.Fatalf("get(10001) on empty cache = (%q, %v), want (\"\", false)", got, ok)
	}

	cache.set(10001, "com.example.app")
	if got, ok := cache.get(10001); !ok || got != "com.example.app" {
		t.Fatalf("get(10001) = (%q, %v), want (%q, true)", got, ok, "com.example.app")
	}

	cache.set(0, "")
	if got, ok := cache.get(0); !ok || got != "" {
		t.Fatalf("get(0) = (%q, %v), want (\"\", true)", got, ok)
	}
}

func TestUIDPackageCacheClear(t *testing.T) {
	var cache uidPackageCache
	cache.set(10001, "com.example.one")
	cache.set(10002, "com.example.two")

	cache.clear()

	if _, ok := cache.get(10001); ok {
		t.Error("get(10001) hit after clear")
	}
	if _, ok := cache.get(10002); ok {
		t.Error("get(10002) hit after clear")
	}

	cache.set(10001, "com.example.reinstalled")
	if got, ok := cache.get(10001); !ok || got != "com.example.reinstalled" {
		t.Fatalf("get(10001) after repopulate = (%q, %v), want (%q, true)", got, ok, "com.example.reinstalled")
	}
}

func TestUIDPackageCacheLimit(t *testing.T) {
	cache := uidPackageCache{limit: 2}
	cache.set(1, "pkg.one")
	cache.set(2, "pkg.two")
	cache.set(2, "pkg.two.updated")

	if got, ok := cache.get(1); !ok || got != "pkg.one" {
		t.Fatalf("updating an existing key evicted uid 1: got (%q, %v)", got, ok)
	}

	cache.set(3, "pkg.three")
	if got, ok := cache.get(3); !ok || got != "pkg.three" {
		t.Fatalf("get(3) = (%q, %v), want (%q, true)", got, ok, "pkg.three")
	}
	if len(cache.entries) > 2 {
		t.Fatalf("len(entries) = %d, want <= 2", len(cache.entries))
	}
	if _, ok := cache.get(1); ok {
		t.Error("expected old entries to be cleared when exceeding limit")
	}
}

func TestUIDPackageCacheConcurrent(t *testing.T) {
	cache := uidPackageCache{limit: 32}
	var wg sync.WaitGroup
	for g := range 8 {
		wg.Add(1)
		go func(id int) {
			defer wg.Done()
			for i := range 200 {
				uid := id*1000 + i
				pkg := fmt.Sprintf("pkg.%d", uid)
				cache.set(uid, pkg)
				_, _ = cache.get(uid)
				if i%50 == 0 {
					cache.clear()
				}
			}
		}(g)
	}
	wg.Wait()
}
