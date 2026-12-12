Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797037905;
	b=32VlSJuvKDeppWaAha6EL45NmjjyY3lzd3zl1t9nQoxeI9//JIuRbcX3BpoG1UKmzOM9
	 IK7bFAXnOmt8D78uLSQnKESx9MLY3ZjSNM4dwaryMSLZ7PDFK+1tQLVKo5U/TmWoHqpSM
	 mMDG9cXb82Peq26x24bmPoJSWNHUWbDvpwjqzE1WV7FhxXIx+8yb+WGFMDLpRyKOrMZcA
	 /rmyvLGY742f1vl4mJH4sBUoQzy+Jm3C/YBxjxQMszb6M749n+5RpLXruHim5FafRKNLC
	 GQY01MDOsU4A2k/ppyqsMevb+KfyhMTDBfi1v9kEEZJfAsbua6TpEI1GahI+yBlX+Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797037905;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=wNpb9oXxdR28TkSe7BKK1iMKviNdnbGsrieR+TYhuCg=;
	b=iC2EE4Vn1gOXEBAXLZxi8Gl//EDd2c1uE8q3BsfWlTmVil16L+O9DyDZ7ngUkxmgMVUl
	 8OFz6h5/sZ08n4s/rQPIw/gqRdERQctVaALILOr+AvB5e61KZ6EMTcDmaDmgyT1yVtbfE
	 lsdoabqMgJAO/zsbFkS+rSMZsUTFgbCajOO2RpvZfBYXA6rVNdW6jKv2v3ZF/xZrCcbq6
	 whnlZpBZWhcyXiAhaAVR8s7AHgJlUGIgGASMfhrhsYoC4Qsjbj/jkfsmF0jP6KQ8h3kPH
	 lYdmfksZybL/BpQfysm52PUGE2PBbNEb1IAr48lV9TUOKjq/ON06v+EVs5FiGX0B6ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--namangulati.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kk5jFIhF;
	arc=none smtp.remote-ip=209.85.222.199
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2E04606A33A
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 01:11:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2E04606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--namangulati.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kk5jFIhF
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-948d83322f6so241290985a.1
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 17:11:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797037904; x=1797642704; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wNpb9oXxdR28TkSe7BKK1iMKviNdnbGsrieR+TYhuCg=;
        b=kk5jFIhFOWsCDkcwuu/4xe/J6t4KlVnZbcPT2GtOm4G4zNJgiEPrMRDNU3VNNw+BMD
         PzyUiLIzqabJM4srVTx48bFO7n/nFkvjf53+RAfjq6SZi1+CbpdyY70fkGjveWGHHG5Z
         6xnnUmv15QuL9zazFREMAVJ2zlAu34GRmK6IprWNWPVt/Kf4vm2dpMFfrcjdesxksNhF
         91CW1ycK64coOdE9CtHquXAAFZ9a3H2+sIFY1sklbNtN8r7xXCTaZdS/OwBFj7jFtTm2
         L1WHtxjDsYPb3zny0vGakSixJPBKIPTa0Uzj57WgHbs5r3kX+IDV6J6Zrl64oxXufEsF
         o5gQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797037904; x=1797642704;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wNpb9oXxdR28TkSe7BKK1iMKviNdnbGsrieR+TYhuCg=;
        b=JnLkCsPvKFv7rSXWrD8mJFozHA8uc6fHDF8iko8LkoLLDhPYIKpFOdfaLyALrYC9oj
         B4NW8SDxOHmyhbQeL5xNBFQuIEia/y5peDKMJDQizDrUIltItLjJY5ExKVsoHUIRFSfW
         HpesCGWymLxQHrKQeRXxT4ss1hlUAXIQ94+OahwcsdGUld6QCyhBFjI0X52N4edHSy1k
         Fz+G96yMWc/pNYbIIOhxlES3oi/PBBnCqlIT/b3g4ryuzWq267F2damSxGfGfCpMpWRE
         PA+g4jfx+LugCkFMwEkEp01qFAnbgA5WDEqVUBevSfivA4Vt18BcYoTnS7nG9k6wk7DZ
         di+g==
X-Gm-Message-State: APuU4Z/ObDlOIOf32E9uYIgLo/GZssGHoOyusK5sh7+moR8Mv6AmB0fv
	5SqileSNOhtMWnyMPWgnxLnFgSzECyaUq0vipqmnxzGrfpzULy4wWa4qnmO+cXySnvbE6JMrMC2
	ge+KYJ8eVZYp+28yNqjYZYrFulp34kLIyGnjl2spMa7YR/wKka11XG+nTTMcUls2GAmFH3TCRUu
	uoJII9RJOFkvoxcqmaGKBTsbpJTTeeo0gf0X18ZGV3HlUGL+u4H1sl39xBJjxY3sg=
X-Received: from qkbn7.prod.google.com ([2002:a05:620a:a3c7:b0:940:9275:c508])
 (user=namangulati job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:1a07:b0:93f:1dbf:6cec with SMTP id af79cd13be357-94ae6d7d26cmr708164585a.36.1797037903351;
 Fri, 11 Dec 2026 17:11:43 -0800 (PST)
Date: Sat, 12 Dec 2026 01:08:04 +0000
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
Message-ID: <20261212010810.3436586-3-namangulati@google.com>
Subject: [RFC net-next 2/8] net: page_pool: add scrub callback for memory providers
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

A memory provider that DMA-maps memory for the pool's device must unmap
it before the driver unbinds the device. Existing providers (devmem and
io_uring zcrx) are bound to rxq->mp_params and already handle this
synchronously in their queue-scoped uninstall() callback on unbind or
NETDEV_UNREGISTER.

In-kernel providers that attach directly to a page_pool (rather than
rxq->mp_params) do not implement per-queue uninstall() callbacks, and
their DMA mappings follow the page_pool's own lifetime across ring
resizes, interface down, and device removal. For such a provider,
page_pool_destroy() -> page_pool_scrub() is the last synchronous point
where the pool knows the device is still bound (just as stock page_pool
unmaps its own DMA-mapped pages there), whereas mp_ops->destroy() runs
only once the last in-flight page returns.

Add an optional scrub() callback to struct memory_provider_ops, called
from page_pool_scrub().

Signed-off-by: Naman Gulati <namangulati@google.com>
---
 include/net/page_pool/memory_provider.h |  8 ++++++++
 net/core/page_pool.c                    | 14 ++++++++++++--
 2 files changed, 20 insertions(+), 2 deletions(-)

diff --git a/include/net/page_pool/memory_provider.h b/include/net/page_pool/memory_provider.h
index bceb5f7740e2f..c56c397dadcba 100644
--- a/include/net/page_pool/memory_provider.h
+++ b/include/net/page_pool/memory_provider.h
@@ -18,12 +18,20 @@ struct sk_buff;
  *
  * Per-provider custom logic must be delegated to memory_provider_ops rather
  * than handled directly in page_pool core code.
+ *
+ * @scrub is for a provider that maps memory for the pool's device and has no
+ * other point at which to unmap it before the device goes away. page_pool
+ * calls it once when the pool is destroyed, after emptying the alloc cache,
+ * while pages may still be in flight, unlike @destroy, which runs only once
+ * the last page in flight is back. The provider must unmap all of that memory
+ * before returning.
  */
 struct memory_provider_ops {
 	netmem_ref (*alloc_netmems)(struct page_pool *pool, gfp_t gfp);
 	bool (*release_netmem)(struct page_pool *pool, netmem_ref netmem);
 	int (*init)(struct page_pool *pool);
 	void (*destroy)(struct page_pool *pool);
+	void (*scrub)(struct page_pool *pool);
 	int (*nl_fill)(void *mp_priv, struct sk_buff *rsp,
 		       struct netdev_rx_queue *rxq);
 	void (*uninstall)(void *mp_priv, struct netdev_rx_queue *rxq);
diff --git a/net/core/page_pool.c b/net/core/page_pool.c
index d7c88c0b67e53..a3bdf1ded3f00 100644
--- a/net/core/page_pool.c
+++ b/net/core/page_pool.c
@@ -1162,11 +1162,15 @@ static void page_pool_empty_alloc_cache_once(struct page_pool *pool)
 
 static void page_pool_scrub(struct page_pool *pool)
 {
+	bool mp_scrub = pool->mp_ops && pool->mp_ops->scrub;
 	unsigned long id;
 	void *ptr;
 
 	page_pool_empty_alloc_cache_once(pool);
-	if (!pool->destroy_cnt++ && pool->dma_map) {
+	if (pool->destroy_cnt++)
+		goto empty_ring;
+
+	if (pool->dma_map) {
 		if (pool->dma_sync) {
 			/* Disable page_pool_dma_sync_for_device() */
 			pool->dma_sync = false;
@@ -1178,7 +1182,8 @@ static void page_pool_scrub(struct page_pool *pool)
 			 * if there are no outstanding mapped pages.
 			 */
 			if (dma_dev_need_sync(pool->p.dev) &&
-			    !xa_empty(&pool->dma_mapped))
+			    (!xa_empty(&pool->dma_mapped) ||
+			     (mp_scrub && page_pool_inflight(pool, false))))
 				synchronize_net();
 		}
 
@@ -1187,6 +1192,11 @@ static void page_pool_scrub(struct page_pool *pool)
 			__page_pool_unmap_netmem_dma(pool, page_to_netmem((struct page *)ptr));
 	}
 
+	/* Let the provider unmap what it mapped for the device */
+	if (mp_scrub)
+		pool->mp_ops->scrub(pool);
+
+empty_ring:
 	/* No more consumers should exist, but producers could still
 	 * be in-flight.
 	 */
-- 
2.56.1.987.g2ec0ab4260-goog

