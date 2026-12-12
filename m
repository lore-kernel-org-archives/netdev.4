Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797037908;
	b=wRzfVuy7MSL+olUJCsgBvdZp1Hbirn+alDYjDNoKwcU1od6SrBRbI3eWvJBmpif2lHAp
	 NNRU+1xpd9qiBS7SrsCPNaawBXkkRKc1M0OMMFHV2ZBLO8SfxrmoIGFg/Ur8s9RB/eIQ4
	 4Y4WWwhwhmDCcbqqzZ61V9TvP9l5wThVzIqweto5yOxGx+T/U4XarDKM6sp2hyay6EiBW
	 Y1M2Mo1ZIUz6xQ3Q8sKWebxZMwriMebUxoLK+vB1PAhLRydzgwGox1FTnM9/0P3ZEJhhM
	 gOMwgZzztox5BK7ABkvfKy5nBTPDJcY4RT82oWaqdLuL1BREn30ZCFMLPUHA1zxm36w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797037908;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=/sDaa/+CYJxtLyGVdlrhoWqj8rNqpyOd3l9R1CZVg7k=;
	b=Ize72Bdlt4nnEIufze3mrFeV1GyhOUMqKktKV/Y5l830juA02JYCzin7axKqoodh3cnL
	 +tcRNX6g9KmyQ/xkgDaR03zyRg3+4tNZr6LxIZkfO7ekclCJL6d9xZV6/Pex/3jzPuhgA
	 zXkGJ/t/QmNW4ubtyHz0XGX4rnUc6L6ltlFvoCnaRgW9XbDfumd4jdz47kRuUWa4ns90C
	 xS4iyiX+jUGO8Vn2mDHaTD1kN3apk4qnDI/3PSgEtvDcZc2/jjENwfs0OQFe2vWm2++/+
	 cHfe8VI8jcfAZopp4zBGNvSf811mjbyoSdO3d3AdOZT3+JRp/CgmPXdeuL/iBblFJuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--namangulati.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XlWvnQpz;
	arc=none smtp.remote-ip=209.85.222.199
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6CF3606A699
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 01:11:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6CF3606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--namangulati.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XlWvnQpz
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94a7d3639e1so264180385a.2
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 17:11:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797037907; x=1797642707; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/sDaa/+CYJxtLyGVdlrhoWqj8rNqpyOd3l9R1CZVg7k=;
        b=XlWvnQpzeLE+vBjxuT7O/0eWMFyiLoNm1JLvfEjPQh+DX7EZ3yj+BXn0hxrQGc7MDJ
         S/+1oeWs4j5SatTl8ZHb+NS1rm5ju7CtLIhPdhkotr2PMVZFsdrYKB5Eu/mdHc0yCdFu
         kJiykM3tjyJXHIrV/Q6UPCn6RJmYTtW9u6wIUiCd8OR49uLtGGyj6BljespgrNCcUe6l
         wD34B9ZWir3WA5IpUFVcrxnWS2WqnmEKc0LcFubQmDoifkzZ4LBD3jvXStXB715M2+35
         NLmaoSQbbOU2ivaMrL/8jtY0N3F2j58hbVKb2VMjACtqssaVQb0BciaPvmBOb82a/lvt
         /x9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797037907; x=1797642707;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/sDaa/+CYJxtLyGVdlrhoWqj8rNqpyOd3l9R1CZVg7k=;
        b=m3vPL4DnG2E9fPb9Aflt10IutJr7LOam54yYmcvPXcRIgJn2MheUawVb2SO2I9S961
         TE5g8V5EL19tYreJpAggMdvakx0CGSKsD+WOFnTw2KDK8U/g8KX5nnThlYVvLNsDAd7n
         b9z/oKR13h6kU0yghHVKU6ERyGDJRQTMYHaQ/rPS5s3NppE/DWXIHFfSFkm5Ua6n46am
         eQDIvaN+Ivwso86jDmYhaeUi+F2TRg0NpKMVjQRA/vBEWnQjFApYjmDbw5pkomZjDFFJ
         ZiIYkvm7G0BQD8ibkusML5SIlt7moilw2+f7FsSO0D09PGpkSikQnHvAct0Fwg5oUGnz
         RXFQ==
X-Gm-Message-State: APuU4Z8UmNNrRV64rzdQgB9tHDmdYKzCbMewaELSwZFumCcFFAF+668H
	Q8hSRSGgGJfhLo+FeAFGV9KAUZ6Ugc9CIMxgWnjWxKZkNSGMXm/MPizwoK6/aSBCmBw9nSx/nok
	uDBXyzRkkgnHLdH730OO2DuMqPofrW59VDBFLEK6LYON7vZDXNArdS8ZdWvJraAV14MvRAdfyct
	tqcRcsg/0FCKW3Fd/wjFxmskuzmw5mixDUSgul+FL8Qt9K28BveQPlZMw5YkU9xk4=
X-Received: from qknvw8.prod.google.com ([2002:a05:620a:5648:b0:93f:31eb:2292])
 (user=namangulati job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:1a1b:b0:949:7270:b96 with SMTP id af79cd13be357-94afde4ec1bmr13954485a.36.1797037906685;
 Fri, 11 Dec 2026 17:11:46 -0800 (PST)
Date: Sat, 12 Dec 2026 01:08:08 +0000
In-Reply-To: <20261212010810.3436586-1-namangulati@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261212010810.3436586-1-namangulati@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261212010810.3436586-7-namangulati@google.com>
Subject: [RFC net-next 6/8] net: netdev_dma: reclaim orphaned pages
From: Naman Gulati <namangulati@google.com>
To: netdev@vger.kernel.org
Cc: linux-mm@kvack.org, Jesper Dangaard Brouer <hawk@kernel.org>, 
	Ilias Apalodimas <ilias.apalodimas@linaro.org>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R . Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Mina Almasry <almasrymina@google.com>, Willem de Bruijn <willemb@google.com>, 
	Luigi Rizzo <lrizzo@google.com>, Naman Gulati <namangulati@google.com>
Content-Type: text/plain; charset="UTF-8"

A page that page_pool releases while something else still holds a
reference to it, such as a zero-copy receive mapping or a pipe after
splice(), becomes an orphan. The provider keeps its own reference and
does not hand the page out again. Nothing tells the provider when the
other reference is dropped, so the page stays unused until its chunk is
freed.

Record which pages of a chunk are orphans and which chunks have any.
When no free page is left, and before a chunk is created, check the
orphans of a few of those chunks and take back the ones that only the
provider still references. The check runs under the lock and often in
NAPI, so it covers at most 8 chunks and stops at the first chunk that
gives a page back.

Signed-off-by: Naman Gulati <namangulati@google.com>
---
 net/core/netdev_dma.c | 77 +++++++++++++++++++++++++++++++++++++++----
 1 file changed, 70 insertions(+), 7 deletions(-)

diff --git a/net/core/netdev_dma.c b/net/core/netdev_dma.c
index 28ea6b8b3a9d8..3d3cea1e8f0dc 100644
--- a/net/core/netdev_dma.c
+++ b/net/core/netdev_dma.c
@@ -9,8 +9,8 @@
  * A page is free (held by the provider alone), issued (handed out to the
  * page_pool with page->dma_addr set), or an orphan (returned by the page_pool
  * while external references remain). The provider keeps its own reference on
- * an orphan so the device never writes to a page that was freed and reused.
- * An orphan is not handed out again, and is freed with its chunk.
+ * an orphan so the device never writes to a page that was freed and reused,
+ * and reclaims it once that reference is the last one.
  *
  * A chunk none of whose pages is issued is unused and is unmapped and freed
  * immediately, unless it is the only chunk with free pages.
@@ -48,6 +48,11 @@
 #define NETDEV_DMA_CHUNK_PAGES	BIT(NETDEV_DMA_CHUNK_ORDER)
 
 #define NETDEV_DMA_ATTRS	(DMA_ATTR_SKIP_CPU_SYNC | DMA_ATTR_WEAK_ORDERING)
+/*
+ * Chunks with orphans scanned per reclaim pass: each may have hundreds of
+ * orphans to check, under the lock and often in NAPI.
+ */
+#define NETDEV_DMA_RECLAIM_MAX	8
 
 int sysctl_netdev_dma_provider __read_mostly;
 
@@ -59,13 +64,16 @@ struct netdev_dma_chunk {
 	unsigned int		nr_free;	/* pages ready to hand out */
 	unsigned int		nr_orphans;	/* released with other refs */
 	struct list_head	list;		/* priv->partial, or to free */
+	struct list_head	orphan_list;	/* priv->orphaned */
 	DECLARE_BITMAP(free, NETDEV_DMA_CHUNK_PAGES);
+	DECLARE_BITMAP(orphan, NETDEV_DMA_CHUNK_PAGES);
 };
 
 /* Per-page_pool state stored in pool->mp_priv */
 struct netdev_dma_priv {
 	spinlock_t		lock;		/* priv and its chunks */
 	struct list_head	partial;	/* mapped, with free pages */
+	struct list_head	orphaned;	/* chunks with orphans */
 	struct xarray		chunks;		/* by pfn >> chunk order */
 	bool			dead;		/* unmapped for good by scrub */
 };
@@ -165,6 +173,7 @@ netdev_dma_create_chunk(struct page_pool *pool, int nid, gfp_t gfp)
 	chunk->nr_free = netdev_dma_chunk_pages(chunk);
 	bitmap_fill(chunk->free, netdev_dma_chunk_pages(chunk));
 	INIT_LIST_HEAD(&chunk->list);
+	INIT_LIST_HEAD(&chunk->orphan_list);
 	return chunk;
 
 unmap:
@@ -203,6 +212,7 @@ static void netdev_dma_retire_chunk(struct page_pool *pool,
 
 	lockdep_assert_held(&priv->lock);
 	list_move(&chunk->list, dead);
+	list_del_init(&chunk->orphan_list);
 	netdev_dma_unmap_chunk(pool, chunk);
 	xa_erase(&priv->chunks, netdev_dma_chunk_key(chunk->base));
 }
@@ -242,7 +252,53 @@ static void netdev_dma_put_free_page(struct netdev_dma_priv *priv,
 		list_add(&chunk->list, &priv->partial);
 }
 
-/* Take up to @nr free pages, using up the first chunk on @partial first */
+/*
+ * Reclaim orphans that only the provider still references. Scan a few chunks
+ * with orphans and stop at the first one that gives a page back.
+ */
+static noinline void netdev_dma_reclaim_orphans(struct netdev_dma_priv *priv)
+{
+	struct netdev_dma_chunk *chunk, *first = NULL;
+	bool reclaimed = false;
+	unsigned int i, idx;
+	struct page *page;
+
+	lockdep_assert_held(&priv->lock);
+	/*
+	 * Go around the list: a chunk that was looked at moves to the tail, so
+	 * the next pass starts after it, and this pass ends when it is back at
+	 * its first chunk.
+	 */
+	for (i = 0; i < NETDEV_DMA_RECLAIM_MAX && !reclaimed; i++) {
+		chunk = list_first_entry_or_null(&priv->orphaned,
+						 struct netdev_dma_chunk,
+						 orphan_list);
+		if (!chunk || chunk == first)
+			break;
+		if (!first)
+			first = chunk;
+		list_move_tail(&chunk->orphan_list, &priv->orphaned);
+		if (!chunk->mapped)
+			continue;
+		for_each_set_bit(idx, chunk->orphan,
+				 netdev_dma_chunk_pages(chunk)) {
+			page = netdev_dma_chunk_page(chunk, idx);
+			if (page_ref_count(page) != 1)
+				continue;
+			__clear_bit(idx, chunk->orphan);
+			chunk->nr_orphans--;
+			netdev_dma_put_free_page(priv, chunk, idx);
+			reclaimed = true;
+		}
+		if (!chunk->nr_orphans)
+			list_del_init(&chunk->orphan_list);
+	}
+}
+
+/*
+ * Take up to @nr free pages, using up the first chunk on @partial first. When
+ * there is no free page, orphans are reclaimed first.
+ */
 static unsigned int netdev_dma_pop_free_pages(struct netdev_dma_priv *priv,
 					      struct page **pages,
 					      unsigned int nr)
@@ -253,6 +309,8 @@ static unsigned int netdev_dma_pop_free_pages(struct netdev_dma_priv *priv,
 	dma_addr_t dma;
 
 	lockdep_assert_held(&priv->lock);
+	if (unlikely(list_empty(&priv->partial)))
+		netdev_dma_reclaim_orphans(priv);
 	while (n < nr && !list_empty(&priv->partial)) {
 		chunk = list_first_entry(&priv->partial,
 					 struct netdev_dma_chunk, list);
@@ -382,11 +440,15 @@ static bool netdev_dma_release_netmem(struct page_pool *pool, netmem_ref netmem)
 
 	spin_lock_bh(&priv->lock);
 	/* Released twice? */
-	DEBUG_NET_WARN_ON_ONCE(test_bit(idx, chunk->free));
-	if (page_ref_count(page) == 1)
+	DEBUG_NET_WARN_ON_ONCE(test_bit(idx, chunk->free) ||
+			       test_bit(idx, chunk->orphan));
+	if (page_ref_count(page) == 1) {
 		netdev_dma_put_free_page(priv, chunk, idx);
-	else
-		chunk->nr_orphans++;
+	} else {
+		__set_bit(idx, chunk->orphan);
+		if (!chunk->nr_orphans++)
+			list_add_tail(&chunk->orphan_list, &priv->orphaned);
+	}
 	/*
 	 * Keep an unused chunk if it is the only one with free pages. Else,
 	 * when a ring drains between bursts, the chunk would be unmapped and
@@ -413,6 +475,7 @@ static int netdev_dma_init(struct page_pool *pool)
 
 	spin_lock_init(&priv->lock);
 	INIT_LIST_HEAD(&priv->partial);
+	INIT_LIST_HEAD(&priv->orphaned);
 	xa_init(&priv->chunks);
 
 	pool->mp_priv = priv;
-- 
2.56.1.987.g2ec0ab4260-goog

