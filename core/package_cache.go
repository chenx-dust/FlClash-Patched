package main

import "sync"

const maxUIDPackageCacheEntries = 2048

type uidPackageCache struct {
	mu      sync.RWMutex
	entries map[int]string
	limit   int
}

func (c *uidPackageCache) get(uid int) (string, bool) {
	c.mu.RLock()
	defer c.mu.RUnlock()
	pkg, ok := c.entries[uid]
	return pkg, ok
}

func (c *uidPackageCache) set(uid int, packageName string) {
	c.mu.Lock()
	defer c.mu.Unlock()
	limit := c.limit
	if limit <= 0 {
		limit = maxUIDPackageCacheEntries
	}
	if c.entries == nil {
		c.entries = make(map[int]string)
	} else if _, exists := c.entries[uid]; !exists && len(c.entries) >= limit {
		clear(c.entries)
	}
	c.entries[uid] = packageName
}

func (c *uidPackageCache) clear() {
	c.mu.Lock()
	defer c.mu.Unlock()
	c.entries = nil
}
