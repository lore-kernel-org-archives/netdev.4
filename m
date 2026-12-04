Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796418706;
	b=vEWmgas3nlxDoID1vicjuNpsfTxn/HBykZX/7LtcrqA6fIUWFLR0pSEldbUuOoFacmF3
	 FDXCfcPTE8QrBXiVXgyy1YH0Xs3USjnH+bijaNY2tcMSQNKX4PvE3Hp6wARUIsDvBBTMi
	 iH1CqpLdSb7OKbi9MLMCH6F++2IjTvHAmwNszFEIfJd92PJbOS5uKMPJSLkseFOicDYGa
	 A4HlcCX0QdYr1J7g5qMC6BWuh7Cmm8e5E9g+JU1nzJvz/gZ5T1LvsuzAIHWg4DoNm8N5K
	 V6D5dGtfmhFcMPpWc7NC2BoTo7mok5QEaIeZ2WcHWeCFTwQukdT6d8KVxc7yI3iqfJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796418706;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=txW2nl8b2Lgb2bgYp9ROqEO//p/gtve8cch7FCy4R20=;
	b=35fHapN+r3tsqYbdCHyiXRVP1aYyz3E/hW0OAVCpRlCiXSEMTRSnMUo5h6Xg1ke/1piC
	 5uoUJvqan0pbfosWvL8zH7SYLz1a3X4CmYVY9lEj8ssbBFEBjeRTBV9Y/zddG2Ch7EDXI
	 TUR6AZg72cnJXeHE8Jcf4Z3bh5E0RNzAnszM5cQFZ/fU5albAdlt9xh6QjhYsePyuWtrW
	 xpDoGSa1l0Rsc6rGejnkrPpPcrRBSmd4uoixuf3OmwiEqW1NZZfP2OWLbadeQ7ui9tcNF
	 ZUgbuUAVfexP4GZmMQE4in2nf+AeOvqJ6yV4wuGxyGDf4T3IzvzdWVBSlgsNU38/cxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--almasrymina.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KhtlJISx;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A239A606A322
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 21:11:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A239A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--almasrymina.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KhtlJISx
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-30bcb065bfdso1873794eec.0
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 13:11:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796418705; x=1797023505; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=txW2nl8b2Lgb2bgYp9ROqEO//p/gtve8cch7FCy4R20=;
        b=KhtlJISxfIYvNoC7CJEri/gVqoL45PF3pHRqCdgNDdC5OlBFWwtlO22HjRjcgJy2jY
         v2Jb2B3XuePsTYNE1+XBuO/BgnXcRAe2GypnYVaamiwvW89DtxsPL+cMPLrIxwGU5TeX
         /Zj7/hdAZdMnQM33+xPxuaulmZDP3ZG/pZcSsIRESYqVrVDSxyQGnb3PZoy6D4IVi97e
         lsdJMcdgXRpNtoT7TEcmCbh6d8PGeLRcJF2Ry2pkLU6QgZEGE1USweDxWTRNq3TUT/Lp
         lxbh22tE93H5VeteAG5wvulpuPKcjAlSOcYwr1mwTg7s9tykEytR7tSOxD/jFAGwzBhw
         5r9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796418705; x=1797023505;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=txW2nl8b2Lgb2bgYp9ROqEO//p/gtve8cch7FCy4R20=;
        b=DXECQirlA7RsG4FZk03ZTKGJRuAxEWK3JJ5waRnvb53HcTKQT6aom1fGp341zUmsfg
         XiBRYKvvaQnr+8YpXiYCY771R29PrYTpUQo6w6eOk2rZJokVwSH9ODK+W5Zq6Chz9sfd
         YRyebCbyEQ76LFkUdn3RgjXicQXtAvvA01sEFwx2Eq0S5dNwfC87ig1hLNRXdKd/e1H6
         /j+H2iZNjUk+o0YlsPbFr6l1Qv6a7aDA7HpFrk6hjVI24o1AenOy0OrPAgi4WtKj/E0W
         lpFMYscj/6KtZBdK6aXFhcatH4ElP225HRGHn4zzOpnFl1S5M6tH8OCoP6fCthsPzqyS
         a9Sw==
X-Gm-Message-State: AB4q+uFF3qmmvy1YXYWCQZTZZ+YHbxnnADvUY+OOObhIlqaxAwmQeMMr
	Qs28ZSVIpxIbGDxr4yxmtNU9pbadjm8EFvN2zNvKzVR+APPfpPEzwOA//bBjF6GwQn1OWV2+x62
	zxryLV31tYQtFmeF1aeVu6egL10vr2LqStwvRo7cWSjUtdc3s0CtKR1hAvOrP845JFCHUOH6gv6
	8OKi7bcjsyGi532KLRnrtIPZORJo942MDU8QJN3poW+PAZ+gGSUkBVyOB5S9Kd90A=
X-Received: from dybvu13.prod.google.com ([2002:a05:7300:f80d:b0:387:48a0:a074])
 (user=almasrymina job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:693c:220b:20b0:387:49fa:acd with SMTP id 5a478bee46e88-387522431admr2766001eec.41.1796418704354;
 Fri, 04 Dec 2026 13:11:44 -0800 (PST)
Date: Fri,  4 Dec 2026 21:11:43 +0000
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261204211143.3017484-1-almasrymina@google.com>
Subject: [PATCH net-next v1] page_pool: make page_pool_alloc_pages() static inline
From: Mina Almasry <almasrymina@google.com>
To: netdev@vger.kernel.org
Cc: Mina Almasry <almasrymina@google.com>, Jesper Dangaard Brouer <hawk@kernel.org>, 
	Ilias Apalodimas <ilias.apalodimas@linaro.org>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
Content-Type: text/plain; charset="UTF-8"

page_pool_alloc_pages() is a one-line wrapper around
netmem_to_page(page_pool_alloc_netmems(pool, gfp)). Keeping it as an
out-of-line exported symbol adds an unnecessary call/return hop on
every page allocation, since the trailing netmem_to_page() check
prevents tail-calling page_pool_alloc_netmems().

Make page_pool_alloc_pages() a static inline wrapper in
include/net/page_pool/types.h (where callers such as xen-netfront.c
that only include types.h can reach it) and remove the out-of-line
definition from net/core/page_pool.c. Callers now call
page_pool_alloc_netmems() directly with the net_iov check inlined
(placing the WARN_ON_ONCE trap out-of-line in the cold path), and
ALLOW_ERROR_INJECTION(page_pool_alloc_netmems, NULL) continues to apply.

Benchmarked with tools/testing/selftests/net/bench/page_pool
(bench_page_pool_simple.c: time_bench_page_pool01_fast_path,
time_bench_page_pool02_ptr_ring, and time_bench_page_pool03_slow) on an
Intel Xeon Platinum 8581C host under hardware KVM (cloud-hypervisor)
with vCPU 0 pinned to a dedicated physical core (SMT sibling offlined),
core clock locked to the nominal 2.1 GHz TSC clock (1 TSC tick = 1
exact core cycle, no HWP/Turbo stepping), guest memory bound to NUMA
node 0, nokaslr, CONFIG_DEBUG_NET=n, 2x10M warmup runs, and 3
interleaved passes (forward, reverse, forward) x 11 runs = 33 runs at
loops=20000000 (median [IQR], core cycles per element):

  Benchmark                   Before [IQR]    After [IQR]           Delta
  -----------------------------------------------------------------------
  fast_path (direct recycle)  25.45 [1.33]   19.10 [0.08]  -6.35 (-25.0%)
  ptr_ring (ring recycle)     49.56 [0.07]   48.48 [0.01]  -1.07 ( -2.2%)
  slow_path (page allocator) 175.42 [0.22]  174.47 [0.14]  -0.95 ( -0.5%)

perf stat on fast_path (50M loops): 79.1 -> 76.1 insns/iter (-3.0),
23.0 -> 21.0 branches/iter (-2.0), IPC 2.93 -> 4.02 (+37%).

Signed-off-by: Mina Almasry <almasrymina@google.com>
---
 include/net/page_pool/types.h | 8 +++++++-
 net/core/page_pool.c          | 6 ------
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/include/net/page_pool/types.h b/include/net/page_pool/types.h
index 5306e34105eb..26d4246f049e 100644
--- a/include/net/page_pool/types.h
+++ b/include/net/page_pool/types.h
@@ -263,8 +263,14 @@ struct page_pool {
 	} user;
 };
 
-struct page *page_pool_alloc_pages(struct page_pool *pool, gfp_t gfp);
 netmem_ref page_pool_alloc_netmems(struct page_pool *pool, gfp_t gfp);
+
+static inline struct page *page_pool_alloc_pages(struct page_pool *pool,
+						 gfp_t gfp)
+{
+	return netmem_to_page(page_pool_alloc_netmems(pool, gfp));
+}
+
 struct page *page_pool_alloc_frag(struct page_pool *pool, unsigned int *offset,
 				  unsigned int size, gfp_t gfp);
 netmem_ref page_pool_alloc_frag_netmem(struct page_pool *pool,
diff --git a/net/core/page_pool.c b/net/core/page_pool.c
index d7c88c0b67e5..23855275fffc 100644
--- a/net/core/page_pool.c
+++ b/net/core/page_pool.c
@@ -691,12 +691,6 @@ netmem_ref page_pool_alloc_netmems(struct page_pool *pool, gfp_t gfp)
 EXPORT_SYMBOL(page_pool_alloc_netmems);
 ALLOW_ERROR_INJECTION(page_pool_alloc_netmems, NULL);
 
-struct page *page_pool_alloc_pages(struct page_pool *pool, gfp_t gfp)
-{
-	return netmem_to_page(page_pool_alloc_netmems(pool, gfp));
-}
-EXPORT_SYMBOL(page_pool_alloc_pages);
-
 /* Calculate distance between two u32 values, valid if distance is below 2^(31)
  *  https://en.wikipedia.org/wiki/Serial_number_arithmetic#General_Solution
  */

base-commit: d5cf954cebe4f175dfd834e1dc471a3aa203ec7d
-- 
2.56.1.915.g69d5ec7298-goog

