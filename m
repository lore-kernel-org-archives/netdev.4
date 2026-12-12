Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797037904;
	b=cT8NEdzUAX94cs9WKM2M4CYYqCf3jofpoV3I68nrAnw3DqXyE5WUkIGpI+4S166u5v18
	 HttUk78PVLDp6fnK10RuEhm5Krw0ctiwk10PfKsnZ77cPcemttr7cH1WFV1WUicN/VeqU
	 N3tsV6YF4KvDlpI1M/+UXX+f4tSwRNHW5UYMXueOkWVass6u6yJwHBuDmiN5ZJiXyePjR
	 2HrNr3D1HaMsGHsRI+Kg1QnYiOC/ZMQN/OHn6z7F9s/NdvJky75LJLYI1Vdb+dwo4AluG
	 9tviHNaU+NQqnPJ3g2t0/ePEn6tdh7p8qNjmPUoiyX1MRkHAB6etVHfYC9Ml4eE7bRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797037904;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=fGgPLiiyY4P9k4ziQux1u3gg78ItHqMo3/7Wat+PsU4=;
	b=EPA40IRJ2U3xN/RwHqfHV1EHTuK04Lv0Aa83DkJ1T1XINCI3BKR+es7ZoSgq3Vkm0KLo
	 rT2SDGVLUCL22HZaIpSM+5mUb9JTODOZl8V5/OPAIcktxdrRW2jAjLAOx5gHLpo0GCUiu
	 umjMV9JVKf4DUAsYtLeRVTLxc8/7SZLhYNCKt2vnlQunnmfn5SzEzSGiriOqrD/GCvwvc
	 LD16LXW8v8zXCqlp/cY2wrTGWKW9OoLnY5pJk3tYtjvOUlI70Iii2XdsREOsd9yQWkeXH
	 nnr63awvFYRYYOr7Gd5TK3suGH2SGW+sSOJOdaaJwzJhqNWsEDxwpgZnxl/pXMW2PYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--namangulati.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RV4hiFed;
	arc=none smtp.remote-ip=209.85.219.71
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACD93606A329
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 01:11:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACD93606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--namangulati.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RV4hiFed
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-921161ab1a2so20119616d6.0
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 17:11:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797037903; x=1797642703; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fGgPLiiyY4P9k4ziQux1u3gg78ItHqMo3/7Wat+PsU4=;
        b=RV4hiFedH9HWKyMU1zzPudrHRAkkndbv2bX97Qr271V/c5Qzq+TOOZudYXDjopI6EV
         tFVgiG3bWm+PJO28+/PtH1MhQA9I+xtWIjb9dc+ApT/wQr1FVcJyho26d+GVVHrtMctX
         k3EQnPpK+VIEEj9zKUIQ21m82kR1gWU9AQN/1u5aIPhovOkC8OqJFNst1eq8P7lTarU6
         C4JJOtB5jNn3Tjew1dVfQF2s4v16Pa4Fo1ViOyuLBp0OBbrypuSaGaUen6FIZT9Uhp4M
         m7PC5a1kv5NnB1NQMLdCGbsQYL7+RSl7mz+QiRyD5a8gsF+Ey01SnMfVmJPgpSwiIHOU
         4i6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797037903; x=1797642703;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fGgPLiiyY4P9k4ziQux1u3gg78ItHqMo3/7Wat+PsU4=;
        b=zUwweYUCUcDJnH8egNgxe9hiTY9h8SX7smn7rKbCsdXTJJREJ1GwprNnnbjmUqysGs
         9mpd4uJ6+lqJhC7DWg3oyu1LWHXWnlYBTX60Xn//3hHCYc5omhDqSq2oKTn0Xt+dbB1b
         oCCklf+kkqxduvwUamGCTC00E3Bdr+UcmR3m7WQHlY58OEE/qECaixI22weZd726Ph4n
         K0AYLNi3zAtNEkiuia5rTWkPMekgzRVX6+SrEyA6XrHK8njlXAWj23TfBW9BS32sY70V
         HToURe7BKGCzKb4zVnUHJDA+EB+uS0CpvWbafhS+VZn0sjS0a5NH5hnnJDDSLmh1xjHf
         gneA==
X-Gm-Message-State: AB4q+uFmxQnwt9Wlg2EMpCezjaF8XS6/yveYyzA9xQ4RaWYhZ/ev7cKb
	AmNTLYVMaHoTlox1NAz8JsgQJ4/36pi2nq/PBCDfxyD4QXqfuhhxaaRE2kbv6gDfnBgOFfUwt2a
	IJ+TJWOu7rim/dkku2bGFvymk5/QdPekHRMXu/EAo2isIiOPWkmR10/+qIiAQnGFnP1YC0ZR+1D
	mfdxuettntee2mRIQyqodM16LMEED75+nwtNlFFbPJfryR1q5lNSjChwlNNLNNc94=
X-Received: from qvop8.prod.google.com ([2002:a0c:fac8:0:b0:921:b58f:f76e])
 (user=namangulati job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6214:c2b:b0:921:d0e:3980 with SMTP id 6a1803df08f44-923f3dd09e7mr17392376d6.13.1797037902445;
 Fri, 11 Dec 2026 17:11:42 -0800 (PST)
Date: Sat, 12 Dec 2026 01:08:03 +0000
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
Message-ID: <20261212010810.3436586-2-namangulati@google.com>
Subject: [RFC net-next 1/8] net: page_pool: support readable memory providers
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

Memory providers so far hand out net_iovs that the kernel cannot read,
and page_pool treats any provider as unreadable: page_pool_is_unreadable()
returns true as soon as the pool has one. A provider could also serve
ordinary pages that it maps for the device in its own way, for example
from larger mappings, and drivers should treat those pages like any other.

Add a readable bitfield to struct page_pool that a memory provider sets
when it hands out ordinary readable pages.

netif_rxq_has_unreadable_mp() is left as it is: it looks at the provider
installed on rxq->mp_params, where only unreadable user-space providers
are installed.

Nothing changes for the existing providers, which are all installed on
rxq->mp_params and leave pool->readable unset.

Signed-off-by: Naman Gulati <namangulati@google.com>
---
 include/net/page_pool/helpers.h | 10 +++++-----
 include/net/page_pool/types.h   |  1 +
 2 files changed, 6 insertions(+), 5 deletions(-)

diff --git a/include/net/page_pool/helpers.h b/include/net/page_pool/helpers.h
index 28635ce9454e8..ffaf1decc144c 100644
--- a/include/net/page_pool/helpers.h
+++ b/include/net/page_pool/helpers.h
@@ -510,16 +510,16 @@ static inline void page_pool_nid_changed(struct page_pool *pool, int new_nid)
  * @pool: queried page pool
  *
  * Check if page pool will return buffers which are unreadable to the CPU /
- * kernel. This will only be the case if user space bound a memory provider (mp)
- * which returns unreadable memory to the queue served by the page pool.
- * If %PP_FLAG_ALLOW_UNREADABLE_NETMEM was set but there is no mp bound
- * this helper will return false. See also netif_rxq_has_unreadable_mp().
+ * kernel. This is only the case when the pool uses a memory provider (mp)
+ * whose memory is not readable by the kernel. A readable memory provider, or
+ * %PP_FLAG_ALLOW_UNREADABLE_NETMEM with no mp bound, will return false.
+ * See also netif_rxq_has_unreadable_mp().
  *
  * Return: true if memory allocated by the page pool may be unreadable
  */
 static inline bool page_pool_is_unreadable(struct page_pool *pool)
 {
-	return !!pool->mp_ops;
+	return pool->mp_ops && !pool->readable;
 }
 
 #endif /* _NET_PAGE_POOL_HELPERS_H */
diff --git a/include/net/page_pool/types.h b/include/net/page_pool/types.h
index 6d543076a0c0b..00a6be5dec9c0 100644
--- a/include/net/page_pool/types.h
+++ b/include/net/page_pool/types.h
@@ -183,6 +183,7 @@ struct page_pool {
 	bool dma_map:1;			/* Perform DMA mapping */
 	bool dma_sync:1;		/* Perform DMA sync for device */
 	bool dma_sync_for_cpu:1;	/* Perform DMA sync for cpu */
+	bool readable:1;		/* Provider returns readable netmems */
 #ifdef CONFIG_PAGE_POOL_STATS
 	bool system:1;			/* This is a global percpu pool */
 #endif
-- 
2.56.1.987.g2ec0ab4260-goog

