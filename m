Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797037905;
	b=35pTNf7RY6tKiHYHld89UVsQm1stSY4Q3u0VydQdHw/7/VuS0g0WcedD1W7bpvZcJLEO
	 KmDXAyUNO2qNXx1jCqOC8utOuZqPxq/8HTYijvbiCv/oVwhyHK9YUEDuLD4Vn9LxJZX41
	 +UMJawbL6FOdtryZK2CW3MOQ2vAgaFk7TZHYg/SDSw3tvoXAIFYUkhUEpmFv7QkRgjsDb
	 Be10/yL+D2wqHPtMdzuR7+8bPQyEjAr9x51KY7p/AYGCVHQdcPj+dEZsRL/whsbgpnglK
	 1Q8rvxMrUpHriCZ+s9YzfzDFIy3GOSSRNwQmobv3dApl7Fg7+eKO3BWbIJ/Rdj/Cfhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797037905;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=HWHCtwjmIiERVsJVKjxFifi6JQyKGF67P896CQI9aRo=;
	b=1X4AGU2AyP1GOYne4wqbyMdLHC5I4O+ihQQoczH/J8cbdNw0J02cMUMMwOddV0E4suJn
	 yM5Pv3KrZmTUJ6CP7Jl9Wi7msjirPBjNUbSkRWeg+bNjn0GDykcNuOuREW6O+2g7t1dEl
	 mJsQmP1NLGBu78jJaroYk9JFjkKcijW4BIcRecV6HWxckjeIYl4NDAvZpjBlWKgwvTZIE
	 Y9Es3ujjRozlkZbuJ58Sh5c1rpE5oj9fKIe3eYBSwBogafhlfzHwaZK+/JcMQIPWUl6yh
	 T+nZ68/cNKNMER66anBNYYImtpV0pB05nDqxii2ip4tap+idR6IDm/FvPzHOeJ7I69A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--namangulati.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CJuf66Aq;
	arc=none smtp.remote-ip=209.85.222.198
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DD67606A686
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 01:11:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DD67606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--namangulati.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CJuf66Aq
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f5844cb60so132496185a.0
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 17:11:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797037904; x=1797642704; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HWHCtwjmIiERVsJVKjxFifi6JQyKGF67P896CQI9aRo=;
        b=CJuf66AqOtppezxKbl7LjA9Sl+FMBC/8VIPPRMTAmnhxnhb2yNIMdLV6tNqoVswOXa
         RMiF7vdlOfVZ+SHQTkNZBQNYELeDBs1qcJNTMXAyyvZK9sLKR6jZ2xmB9rpQ37hg8Gqp
         O7jT5nI/k9gOEYteXPg4Yq5YSLVZu8UW+830eQ+5yoElZgoxOv4rVYV1FkzQ8fYqSa3/
         4kae96wvdx6Z4Y4oaAVecch16jbFoZtGJra30Fox5NtwcwnRP4m2LDyNfBViYAsBVoLT
         n89vjQO4T8fzz1FYN241atUnMRXiAjT7o5pBHJMx3+iUb5pfafJrUhot2olKDNUzmcDi
         9DpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797037904; x=1797642704;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HWHCtwjmIiERVsJVKjxFifi6JQyKGF67P896CQI9aRo=;
        b=KHF9FQmD5/PBBYCEenmf/FU0palCAw/dCcmwMx436n18BjdQ/o84F0KEALC1DqIfUA
         rbhjD0HYaHb8MIzGHpFNRblXv4EqvBjWLbHepuK/Z0gY5rZBB/OjfoVCLtSNOx/VcZ94
         Sj9PI8+IqjEqWD7Jca7uxcLor1jow+J9iGD5WSOQ6NKMsqdI9jo5uzkw8Cr9AOvqktHT
         r079mV0odQSeFRIknGJCV2xXoX6yDUHfNGuEzsH82S3W9ewPt+cx0MeySLXInhZ2VRF3
         7pkDbWD67O0Wc+ijmVw7YxzL9GKatxfWATWWobexG7+11jDT7lJEChfE9ljFaKABBRnZ
         6jhQ==
X-Gm-Message-State: APuU4Z/Fy9Jgff1gdD8neULFccLAxbATCQyn5ezSteVoX0q3k8SWPM9r
	beuN9dsZ8uaErHb25vNwxKc5ZE5cQEHCCN1WC42gXLCIQe2k/PZDtV8lD8P6ZZdrW8ubRvKtVeX
	sfjrhUk+z6o6M2e8jhKD0qejt8TzZoMdz0NKpqBvO0ZuF3WqaeXVVQTNf1AG7fihDC34AvtFO+3
	BIpzpnXFxDsfAN5NW4AHBHK5G0HacAeVUaE2U7L3k1vtMbXNe17MzBHH9YdhVImzk=
X-Received: from qkch4-n2.prod.google.com ([2002:a05:620a:a884:20b0:94a:91f:7324])
 (user=namangulati job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:394b:b0:945:e177:895b with SMTP id af79cd13be357-94af876573fmr149180885a.7.1797037904206;
 Fri, 11 Dec 2026 17:11:44 -0800 (PST)
Date: Sat, 12 Dec 2026 01:08:05 +0000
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
Message-ID: <20261212010810.3436586-4-namangulati@google.com>
Subject: [RFC net-next 3/8] net: page_pool: allow memory providers to fall
 back to regular pages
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

A memory provider that hands out ordinary pages may need to fall back to
page_pool's own pages when it cannot allocate from its own backing memory.

Expose __page_pool_alloc_netmems_slow() inside net/core via
page_pool_priv.h so a provider can call page_pool's slow path directly.
On release, when mp_ops->release_netmem() returns true for a page,
page_pool_return_netmem() now also runs __page_pool_release_netmem_dma()
so a fallback page mapped by page_pool is unmapped and untracked before
being put.

Signed-off-by: Naman Gulati <namangulati@google.com>
---
 include/net/page_pool/memory_provider.h | 3 +++
 net/core/page_pool_priv.h               | 2 ++
 net/core/page_pool.c                    | 7 ++++---
 3 files changed, 9 insertions(+), 3 deletions(-)

diff --git a/include/net/page_pool/memory_provider.h b/include/net/page_pool/memory_provider.h
index c56c397dadcba..96244bb766022 100644
--- a/include/net/page_pool/memory_provider.h
+++ b/include/net/page_pool/memory_provider.h
@@ -19,6 +19,9 @@ struct sk_buff;
  * Per-provider custom logic must be delegated to memory_provider_ops rather
  * than handled directly in page_pool core code.
  *
+ * If @release_netmem returns true for a page, page_pool releases the page as
+ * one of its own: it unmaps it if it mapped it, and puts it.
+ *
  * @scrub is for a provider that maps memory for the pool's device and has no
  * other point at which to unmap it before the device goes away. page_pool
  * calls it once when the pool is destroyed, after emptying the alloc cache,
diff --git a/net/core/page_pool_priv.h b/net/core/page_pool_priv.h
index 430b97cd88dad..38b3c91ed84c1 100644
--- a/net/core/page_pool_priv.h
+++ b/net/core/page_pool_priv.h
@@ -32,6 +32,8 @@ void page_pool_set_pp_info(struct page_pool *pool, netmem_ref netmem);
 void page_pool_clear_pp_info(netmem_ref netmem);
 int page_pool_check_memory_provider(struct net_device *dev,
 				    struct netdev_rx_queue *rxq);
+/* For memory providers that fall back to page_pool's own pages */
+netmem_ref __page_pool_alloc_netmems_slow(struct page_pool *pool, gfp_t gfp);
 #else
 static inline void page_pool_set_pp_info(struct page_pool *pool,
 					 netmem_ref netmem)
diff --git a/net/core/page_pool.c b/net/core/page_pool.c
index a3bdf1ded3f00..54a22c72e4df4 100644
--- a/net/core/page_pool.c
+++ b/net/core/page_pool.c
@@ -608,8 +608,8 @@ static struct page *__page_pool_alloc_page_order(struct page_pool *pool,
 }
 
 /* slow path */
-static noinline netmem_ref __page_pool_alloc_netmems_slow(struct page_pool *pool,
-							  gfp_t gfp)
+noinline netmem_ref __page_pool_alloc_netmems_slow(struct page_pool *pool,
+						   gfp_t gfp)
 {
 	const int bulk = PP_ALLOC_CACHE_REFILL;
 	unsigned int pp_order = pool->p.order;
@@ -771,7 +771,8 @@ static void page_pool_return_netmem(struct page_pool *pool, netmem_ref netmem)
 	put = true;
 	if (static_branch_unlikely(&page_pool_mem_providers) && pool->mp_ops)
 		put = pool->mp_ops->release_netmem(pool, netmem);
-	else
+	/* Also a page a provider hands back: unmap it if page_pool mapped it */
+	if (put)
 		__page_pool_release_netmem_dma(pool, netmem);
 
 	/* This may be the last page returned, releasing the pool, so
-- 
2.56.1.987.g2ec0ab4260-goog

