Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797037909;
	b=Z/GpZByK07EVYEndpPIv1oeb2pNs3lmcgeANAbSYS69rw9ala8UsM8ETGnlh2MsfjeRF
	 m/GTHwYq/aVHR8i/ObboegV4sz2Sol98LPkf6cDM5/29sGD7WuKicegWNVSiUq2gIipsy
	 mPAY77jUzOMka4pIBoIPYXerB2ZgtDV4gTW2t5EOdQwcqwVZbvY4ONOKjySg+P+uB4LhR
	 2l/XJij1m2+ZnUKDMITMxkM0umiXMiPlwEoqXycqS9Z0qTHX4Zp4n5zTXG/9JwpKyGBpi
	 8CsS26Q5KQhR0r0li6rTz9ToJgs99jOrNooiMkt97p/HsbOJq3XjIaaUuyM61vNhsqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797037909;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=cgsFcjkqftlFRXsYXuOEYti3g0CSsHFIu75CRrzTTHM=;
	b=CvJVqWNJqM4L51pRqBG+8D04c+wz4axgZOjsTddfR+e/zlHbN3QGXmm8fZZp6GYJIXNo
	 DQABgmnTxm+Z7cqK/LXs55KSxAhIWzE7Q5DO3K7uZdBpS0cC+IOPGyiJeLZDca1SPhVbm
	 qWWlSWiZo37aurZIwk6Ew/R3nC7N7O8ScXKVuXl+ApSuPwBOQ05W5GGgrIIPfs3198prT
	 Gly67UMhD7dprF7UXQx3wT9C27O4gq2YYhl9ijHHwRFUW3IumeCEJ260JCLrTCDNoIJqx
	 qnX5NkhG1u84d4LWeoRjNSy69vmB5zbYs0goYvv94dVf9mV1ZY2A0b6QVGIs4UZQrjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--namangulati.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=REmkUx8P;
	arc=none smtp.remote-ip=209.85.219.69
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7A92606A6A2
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 01:11:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7A92606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--namangulati.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=REmkUx8P
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-921dd762487so43101486d6.0
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 17:11:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797037908; x=1797642708; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cgsFcjkqftlFRXsYXuOEYti3g0CSsHFIu75CRrzTTHM=;
        b=REmkUx8PK/oZHI7VPeBjm7L/M7rcW8pdfLKhHg+/EadgIh8mwJ+bi4M6106cs4mjHe
         hGHJloSDc3azGXu39kG3ydmwZ/1zSpxYjTgXsj0UxHRXE3ghvZ0nTwZ1ZJAMo05f91TE
         3/gDuDYMTtRMQXjg2ZZgbhl8/EaZlSK79s81x9FmE2RfmIehU706lQC0sD7sXFqkHjc/
         hIPt5MiwIfu7NQo5q0wcKswINnFP7q0HFSVygNUqalVI9mBbnY9JFj1zs2diPHY5XT63
         gFu7atXmewKfJ7JdRdIKyV6EI3GY2xjIWNNO98FG0HVU6dfsJZvQAmNgzEZ3wFDT7+Zs
         H5cA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797037908; x=1797642708;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cgsFcjkqftlFRXsYXuOEYti3g0CSsHFIu75CRrzTTHM=;
        b=hFUrkGh3C26PHbjuOx5dGS8TVQszKmkjkj69Z92mWTcwdZq4B5P688KZOTVz00JVCo
         YopYlGOrfrbD2ICZS4eH8vvdH3WLsBUfQt+Oyc3fC1WsXjttkezkAcTijdF624TBEvmM
         6+HEvMk/l5CQa/g9K3ni1aIySfnGsuhRp8U5DQcAZgj57TAkb1kSJC3N9Hq+lDG4dF5p
         6ngP7QDtOAHrfUYMJQJdHRGh9GnyUt9czwGi0Msd1jPi+5NnqtWrYOSA1spVmiC4KYzP
         1X5lXobl44J5RKG3+n4CRbQ8J5C/cMekTfRuWifmAV2bnO3IDROOLN2pkY0FKBGdWe4a
         uX2Q==
X-Gm-Message-State: AB4q+uGCbwsTWDIMZnZ5yqLk7iP+tJIcAY5zZOqE0QD35K6XHyUxKEQa
	/TkreEDgUTVStooJjcuzWnhKkOwdKOUIF0FzsUGdC/lXyu2Bg74BrkKbN6OLpmAod2fv58L9rdm
	Cr/8CKN6jVuXn71auVoykTuUl7LQ+QlTaYNXXR3Xtee6hemMcgOqQekA2L3tkllwGQYlbMJ9vi6
	OIcDO3uEnotNs9LR2/KhxDrNqAIwkIj8xjCVFI8Ru16OapZ0alILmD7BL46BwX+0Y=
X-Received: from qvbct6.prod.google.com ([2002:a05:6214:1786:b0:923:f573:775a])
 (user=namangulati job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6214:3199:b0:921:e1af:d20b with SMTP id 6a1803df08f44-923f5d17c31mr8133966d6.1.1797037907560;
 Fri, 11 Dec 2026 17:11:47 -0800 (PST)
Date: Sat, 12 Dec 2026 01:08:09 +0000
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
Message-ID: <20261212010810.3436586-8-namangulati@google.com>
Subject: [RFC net-next 7/8] net: netdev_dma: follow the page pool to another
 NUMA node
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

A page pool follows its NAPI to another NUMA node
(page_pool_nid_changed()). page_pool then stops recycling the pages of
the old node: its refill path releases them and allocates on the new
node. So far the provider hands such a page out again, so the pool
keeps receiving into the old node's chunks.

Record the node of each chunk and the node the pool takes pages from. A
chunk is usable while it is mapped and on that node. When the node
changes, the chunks on the old node are taken off the list that pages
are handed out from. Pages released to them are not handed out again,
and each of these chunks is unmapped and freed once none of its pages
is handed out. New chunks are created on the new node.

The chunks of the old node are not kept in case the pool moves back:
page_pool does not keep its pages for that either, and a chunk kept
that way would stay mapped on a node the pool has left.

Signed-off-by: Naman Gulati <namangulati@google.com>
---
 net/core/netdev_dma.c | 53 ++++++++++++++++++++++++++++++++++++++-----
 1 file changed, 47 insertions(+), 6 deletions(-)

diff --git a/net/core/netdev_dma.c b/net/core/netdev_dma.c
index 3d3cea1e8f0dc..544b6e775ce84 100644
--- a/net/core/netdev_dma.c
+++ b/net/core/netdev_dma.c
@@ -59,6 +59,7 @@ int sysctl_netdev_dma_provider __read_mostly;
 struct netdev_dma_chunk {
 	struct page		*base;		/* first page of the block */
 	dma_addr_t		dma;		/* valid while mapped */
+	int			nid;
 	unsigned int		order;		/* of its pages */
 	bool			mapped;		/* false only after scrub */
 	unsigned int		nr_free;	/* pages ready to hand out */
@@ -69,12 +70,16 @@ struct netdev_dma_chunk {
 	DECLARE_BITMAP(orphan, NETDEV_DMA_CHUNK_PAGES);
 };
 
-/* Per-page_pool state stored in pool->mp_priv */
+/*
+ * Per-page_pool state stored in pool->mp_priv. A chunk is usable if it is
+ * mapped and on the node pages are taken from.
+ */
 struct netdev_dma_priv {
 	spinlock_t		lock;		/* priv and its chunks */
-	struct list_head	partial;	/* mapped, with free pages */
+	struct list_head	partial;	/* usable, with free pages */
 	struct list_head	orphaned;	/* chunks with orphans */
 	struct xarray		chunks;		/* by pfn >> chunk order */
+	int			nid;		/* node pages are taken from */
 	bool			dead;		/* unmapped for good by scrub */
 };
 
@@ -112,6 +117,12 @@ static int netdev_dma_pool_nid(const struct page_pool *pool)
 	return nid;
 }
 
+static bool netdev_dma_chunk_usable(const struct netdev_dma_priv *priv,
+				    const struct netdev_dma_chunk *chunk)
+{
+	return chunk->mapped && chunk->nid == priv->nid;
+}
+
 static bool netdev_dma_chunk_unused(const struct netdev_dma_chunk *chunk)
 {
 	return (chunk->nr_free + chunk->nr_orphans) ==
@@ -169,6 +180,7 @@ netdev_dma_create_chunk(struct page_pool *pool, int nid, gfp_t gfp)
 			page_ref_unfreeze(page, 1);
 	}
 	chunk->dma = dma;
+	chunk->nid = nid;
 	chunk->mapped = true;
 	chunk->nr_free = netdev_dma_chunk_pages(chunk);
 	bitmap_fill(chunk->free, netdev_dma_chunk_pages(chunk));
@@ -246,7 +258,7 @@ static void netdev_dma_put_free_page(struct netdev_dma_priv *priv,
 	lockdep_assert_held(&priv->lock);
 	__set_bit(idx, chunk->free);
 	chunk->nr_free++;
-	if (!chunk->mapped)
+	if (!netdev_dma_chunk_usable(priv, chunk))
 		return;
 	if (list_empty(&chunk->list))
 		list_add(&chunk->list, &priv->partial);
@@ -278,7 +290,7 @@ static noinline void netdev_dma_reclaim_orphans(struct netdev_dma_priv *priv)
 		if (!first)
 			first = chunk;
 		list_move_tail(&chunk->orphan_list, &priv->orphaned);
-		if (!chunk->mapped)
+		if (!netdev_dma_chunk_usable(priv, chunk))
 			continue;
 		for_each_set_bit(idx, chunk->orphan,
 				 netdev_dma_chunk_pages(chunk)) {
@@ -331,6 +343,31 @@ static unsigned int netdev_dma_pop_free_pages(struct netdev_dma_priv *priv,
 	return n;
 }
 
+/*
+ * The node changes when a page pool follows its NAPI to another node
+ * (page_pool_nid_changed()); page_pool then stops recycling pages of the old
+ * node. Take the chunks there off @partial, which so holds only usable chunks,
+ * and free them as they become unused. Only the alloc side calls this, so it
+ * alone writes priv->nid.
+ */
+static noinline void netdev_dma_change_node(struct page_pool *pool, int nid)
+{
+	struct netdev_dma_priv *priv = pool->mp_priv;
+	struct netdev_dma_chunk *chunk, *tmp;
+	LIST_HEAD(dead);
+
+	spin_lock_bh(&priv->lock);
+	priv->nid = nid;
+	list_for_each_entry_safe(chunk, tmp, &priv->partial, list) {
+		if (netdev_dma_chunk_unused(chunk))
+			netdev_dma_retire_chunk(pool, chunk, &dead);
+		else
+			list_del_init(&chunk->list);
+	}
+	spin_unlock_bh(&priv->lock);
+	netdev_dma_free_chunk(&dead);
+}
+
 /*
  * No free page is left: create a chunk on @nid and take up to @nr pages from
  * it. Only __GFP_DMA and __GFP_DMA32 of @gfp are used for the chunk.
@@ -375,6 +412,9 @@ static unsigned int netdev_dma_get_pages(struct page_pool *pool, int nid,
 	struct netdev_dma_priv *priv = pool->mp_priv;
 	unsigned int n;
 
+	if (unlikely(priv->nid != nid))
+		netdev_dma_change_node(pool, nid);
+
 	spin_lock_bh(&priv->lock);
 	n = netdev_dma_pop_free_pages(priv, pages, nr);
 	spin_unlock_bh(&priv->lock);
@@ -455,8 +495,8 @@ static bool netdev_dma_release_netmem(struct page_pool *pool, netmem_ref netmem)
 	 * freed, and the next alloc would allocate and map a new one.
 	 */
 	if (netdev_dma_chunk_unused(chunk) &&
-	    (priv->dead || chunk->nr_orphans ||
-	     !list_is_singular(&priv->partial)))
+	    (priv->dead || !netdev_dma_chunk_usable(priv, chunk) ||
+	     chunk->nr_orphans || !list_is_singular(&priv->partial)))
 		netdev_dma_retire_chunk(pool, chunk, &dead);
 	spin_unlock_bh(&priv->lock);
 	netdev_dma_free_chunk(&dead);
@@ -477,6 +517,7 @@ static int netdev_dma_init(struct page_pool *pool)
 	INIT_LIST_HEAD(&priv->partial);
 	INIT_LIST_HEAD(&priv->orphaned);
 	xa_init(&priv->chunks);
+	priv->nid = nid;
 
 	pool->mp_priv = priv;
 	pool->readable = true;
-- 
2.56.1.987.g2ec0ab4260-goog

