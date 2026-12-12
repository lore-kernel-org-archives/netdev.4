Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797037910;
	b=P6HhbNvesBSoEB5bxX0AZ/Vdvspt77RsaFbp+8gQlNDP6GiopijeNkYRb9Xk7aBaHzKp
	 /+WitsqL5uu6KXQD1vBPxay++zRScnc/PknHNTZ1fybqKlwkQgikIwx1yoUY//1QxQW4Q
	 Vn66ar2v1eTnZVDLlAyK8NJTP1H5LDUIksHf/EbKEMc15ytPQzxy3M0sSS9vx9hE4kpMR
	 /Q4U8QsVl3D9+SjvxjxOkQBRWd6Nuc4F0qBLtW52twJmO0e6tFgNzOu7QKU8ZDo1b8d8A
	 KIttRiWNLO17oAeX7TU5Vc+ffvzbei2x2vOg4jTMf2pNf5Jv5G7wTn5Ytslc7JDtFNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797037910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=zrgyxVL1ycAfUEkAlWrKVco7SB1OKwGNAPYtLU1W7d0=;
	b=W06pPT8KzMS3JDE1+E0NhIyu4mGkAz1qs40DEXdLEjM+9/mI220Xty3aSH0fwWUx5E+c
	 4MJ5SecdEZREmMrHpKGlAc7ar8kHHrOkA9wq49o5TryhCva6HdOb7uBIQCnJcn1JSgJbF
	 +3FfjuBVxMQkrHQ9NlFtjmQ29p7yjBItM6OkSbbIN+4ioxgRWOgqLf5enAZC9KyJ93vw5
	 7pgD18LDZgA3LQOsMK51e5N3yeXLc7dmUxwaS1KJyp6Dl7L1fX/361fXyYnOcWHJjotHT
	 n8flVzINhJLbOom5NOdhs0chjdI8FTbWGvUdG1ys4l+ObhX+TiWywpdVyGuWiUAUZKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--namangulati.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oRKmMsEL;
	arc=none smtp.remote-ip=209.85.219.71
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3DDB606A68A
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 01:11:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3DDB606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--namangulati.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oRKmMsEL
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-921286add9fso30089186d6.3
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 17:11:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797037909; x=1797642709; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zrgyxVL1ycAfUEkAlWrKVco7SB1OKwGNAPYtLU1W7d0=;
        b=oRKmMsELAQRQHtCa3iWwD3KYaB7ZVRJAy6xtvEdbSzR2TuCkB3+TbE33+0YtvlYPQd
         MTwg6Ji9UkOqgQ2DLObek+VaexpcZHtFyFRxD8fiJOIJW+N7TOizi/FYPZbTmGy68Iis
         mBLpoOV7ehz8eViigNWyUofxkwZ8059H416l6ljUgq1v1iSAP0cyB6odLwul+CbwlHyO
         xYQo1y7zDUSIkUntzIYEwdeNpVnElAOWUX66PX8cCOYkUYosNs/nYqQGPgNxMi4AOcoK
         zNqxkIkWyHab2NcUrgECMHsHgNc9/yPiSODipvo9hcDCSbRa5KTyjcv1+9w5ILg3nI96
         D6eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797037909; x=1797642709;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zrgyxVL1ycAfUEkAlWrKVco7SB1OKwGNAPYtLU1W7d0=;
        b=YuDpaouUifSGMlbH95HeSfNp3wQof7KNLZEyC/WnIfZHpQPWSLyFKh35Kx7diO0qIx
         fQAoSA0G8pKsaanbg9KtL3gjqLdKeguN03DJh+rLcUnbiwbCQbjv2m9Fn7iUFyQJ7ajM
         xd3NTmQOPLMDLO8NxTx/W+6izys9UEGGkgLHMInaZW7Tv5FTTOXGOBo2ekmBiXYdbSie
         opjYmA5vw4/nsF982+9AS5yNhXVWpV50vR7pwK3Kz+TadEU3E1o5+g4NegLPnAztSiVc
         yNv22CCxh3tN/WHg8+42gNU1qhB9IM4+spacqXwp+s/sGlVngmnJz4DK+Y7QEhG+DksZ
         wmKQ==
X-Gm-Message-State: AB4q+uEvr1AtH8dBdkTOY6g8IiJi8FkjpQcxndOecwRzYye4WqYHY3N3
	MXMW+zPjKHi3gpp6azr6fSAximHyrqwPrrEC14e6Kv3kWUX9AGhM1pQQ/vYfGpDyYHgiTVee5WO
	XqWom6wHKFDx6sK5uV8SSmG3Tvd9hEco2UdpBYMprIG4BrAay/BWNUA3d4QmAemQfPLX7bCrDVL
	aN3eNmEr6GkFNkuoE74Nw56U3Y01HIIfBNNVZqu0xiDZs2sc73E8wCrBMrVg2cTSE=
X-Received: from qvbej20.prod.google.com ([2002:ad4:5a54:0:b0:923:b615:d53b])
 (user=namangulati job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6214:1241:b0:921:2427:ac08 with SMTP id 6a1803df08f44-923e5727317mr62057986d6.11.1797037908456;
 Fri, 11 Dec 2026 17:11:48 -0800 (PST)
Date: Sat, 12 Dec 2026 01:08:10 +0000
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
Message-ID: <20261212010810.3436586-9-namangulati@google.com>
Subject: [RFC net-next 8/8] docs: net: document the netdev_dma page_pool
 memory provider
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

Document the built-in readable 2 MiB chunk memory provider (netdev_dma)
in Documentation/networking/page_pool.rst, covering how it works, how to
enable it via net.core.netdev_dma_provider, fallback and scrub teardown
behavior, and chunk-granularity retention.

Signed-off-by: Naman Gulati <namangulati@google.com>
---
 Documentation/networking/page_pool.rst | 30 ++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/Documentation/networking/page_pool.rst b/Documentation/networking/page_pool.rst
index d0be2b800a060..4b712ff3654fc 100644
--- a/Documentation/networking/page_pool.rst
+++ b/Documentation/networking/page_pool.rst
@@ -118,6 +118,36 @@ Unless the driver author really understands page pool internals
 it's recommended to always use ``offset = 0``, ``max_len = PAGE_SIZE``
 with fragmented page pools.
 
+Premapped huge-page chunks (netdev_dma)
+=======================================
+
+``page_pool`` includes a built-in readable memory provider (``netdev_dma``)
+that backs receive pools with naturally aligned 2 MiB blocks instead of
+mapping and unmapping individual pages. Each block is allocated whole,
+DMA-mapped once for the pool's device, and split into pages of the pool's
+order whose DMA addresses sit at fixed offsets within the block. Behind an
+IOMMU this lets the hardware map each block with a single huge-page entry,
+reducing IOTLB misses and per-page mapping churn.
+
+The provider is opt-in via the ``net.core.netdev_dma_provider`` sysctl
+(see ``Documentation/admin-guide/sysctl/net.rst``). When enabled,
+``page_pool_create()`` attaches it automatically to eligible
+``DMA_FROM_DEVICE``, DMA-mapped netdev pools with pages smaller than 2 MiB
+whose RX queue has no user-space memory provider (such as ``devmem`` or
+``io_uring``) bound, requiring no driver changes.
+
+If a free 2 MiB block cannot be allocated or mapped without sleeping or
+reclaim, the provider falls back to ``page_pool``'s regular single-page
+slow path. On pool teardown, ``page_pool_destroy()`` invokes the provider's
+``scrub`` callback to unmap all chunks synchronously while the device is
+still bound.
+
+A 2 MiB block returns to the page allocator only once none of its pages
+is in use, so a pool can retain close to peak memory until destroyed.
+Pages released while external references remain (e.g. zero-copy receive
+or ``splice``) are kept as orphans until those references drop so they are
+not reused for DMA while still referenced.
+
 Coding examples
 ===============
 
-- 
2.56.1.987.g2ec0ab4260-goog

