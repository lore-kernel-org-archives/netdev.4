Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797037903;
	b=nlVsV61OSBmzgt6Rov7oGOOp/ayVVsu4IXbdpNs51rrPU44jIqGaNCG1LW/fGE4y5veP
	 dHq2aOZoVC8j6H4HjHJUIxYDMG35aCU1kERvxCeAKyYutnK0YFJI/lG2oD5Wqn4IYekFt
	 ASCPVful2pwF+5Hcudvj1prAsao0uB3fLPkjNAVczmcAluZ9e3wiAOrf63icqwqZ9vCG1
	 qDljJRez6rVIZtpCn7uaOWE5RfNQdl330mon/RtJzZU+THTEBSF8yrXvCqM5OJmO0dQXT
	 R507gyZHKY9HFHzF1blW9UcbEG2GC2QPdvNa3cnSh9m12ztuUu4iYShpicdj/CIXvMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797037903;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=POzWaiaCUYPN0sl+2rHcZXIk75TzmYmFwFOramdD9/A=;
	b=fCqDhhgSP7+0xJ1PSeVgN2ZZRVAumSL3nESVeK0fD+u/Po/iq8Hf0Nfr1fhH7b+hiwWD
	 TxAtpmz5YFCL+G0GyZbqeyI69H5nHb7cdQnfMhLasSZ5UZ295ft8qLiJOv7cbwn9s4lD/
	 URjp58z0kGnhOiOqrSKucx20OC417WdOe0PRwQdT6wNfeAQMn9FR1c8fQ2mfEId3IWcQ8
	 HkvCS5AM0LeHhC1T9FrIPnBR22jAf4lAA/Pe5jbaN5+Jyl9tX1KT4s75qx/BvemmSehkq
	 ffvkSiFxJ0Qf8xE0s9Fhr9TVUa9M1Bm4v8BOMzU+ErOcnvDIdNajNj3bR1E4swiYubw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--namangulati.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iCHoXjGD;
	arc=none smtp.remote-ip=209.85.219.69
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA53D606A31A
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 01:11:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA53D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--namangulati.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iCHoXjGD
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-923d6121736so32444746d6.3
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 17:11:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797037902; x=1797642702; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=POzWaiaCUYPN0sl+2rHcZXIk75TzmYmFwFOramdD9/A=;
        b=iCHoXjGDPaS+BpPh1ACD1cv2lla9DIBtyBhmzeM9LGAlrs96zF+QV2xcDZfsZN/Izw
         qaR9AfOpaItuIZCAiw8XUYCh5PHr//7InpNsTo81axbMyVnTlxHvFwKYgBdIKXFdxwIb
         ToC4b1dX1PbEwo1itL0FSsyNe5NqqMAlZdLkXV+sSZbNwCRsx+kD994SJ2+e5rf9MC3/
         QyKksoYNAL9HmztxXkiJ220SkyF22whqMICHQ8iUttmGlyavqAr04nc1nriZZrti2ukW
         yFbBTxZscyXpwDIaljjV5E4r86FOKP4W+HLlMyeEm/UXq+hHYJF+lVZy3/sOF2kuOncU
         3Gbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797037902; x=1797642702;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=POzWaiaCUYPN0sl+2rHcZXIk75TzmYmFwFOramdD9/A=;
        b=dDBLCD8qfRerWLce0xjQ0RSRLyvWHooTLqvA9LaH6E86V+IoUIdTuvVnxGkN6yFVw1
         h/kwfpogwHqz+xdUuvjdp+Uue8U8tWJyhcB96LzlNAkln3QKhHdy86znN1pOzuBALVTy
         fI0mu2Ss0WDiLzypooTS/3pcTv27+Kf0ajqBGoEyQrW7RWKc2DhKZumiAbcESap1uIbU
         Q1pgJHrtEjBbz4ud//Z2/O/E3m6ql0C36fTPePUT7e8Asl0AXVFXUmsSwLcs6BSVXyjJ
         4ay6o1yKK3p0YHW3JOumtvq2Abyt1FZW/xU3LP86jz+bznSTBL4q/4SWRPOwQVGz5O+x
         ak3g==
X-Gm-Message-State: AB4q+uG3Hu3aqtpPAydfsFq8UNfxpnJWgkqYkxhIs7g4Zsgp3KpzXPLE
	xMvCBJqct25mXp5eeHw/Ar7bbgXwPuKyqVwfl1zbSoRgC0S8dlkapE6kcB9jeBhQkN25AFaIwmV
	JLIwbYBxFPOM6PCNeYupceURemmRW0GypkLEAoYyEDQ9ssdP4rrJ3Z8fRpbF1r7qcAGZRQMPmeD
	L9FJPdOhR8DGDEUDs5NP8PRQcIW5VEMw7Ca3CIOWMOMdnIXbnlZA3Uqm0HRVgd8as=
X-Received: from qvwt4.prod.google.com ([2002:a05:6214:1544:b0:91c:7696:d255])
 (user=namangulati job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6214:202b:b0:923:d02e:4ba9 with SMTP id 6a1803df08f44-923f5ec0e2emr7256036d6.56.1797037901468;
 Fri, 11 Dec 2026 17:11:41 -0800 (PST)
Date: Sat, 12 Dec 2026 01:08:02 +0000
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261212010810.3436586-1-namangulati@google.com>
Subject: [RFC net-next 0/8] net: page_pool: premapped 2 MiB chunks for RX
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

This series adds a new memory provider (netdev_dma) that page-pool uses
to obtain RX buffers backed by 2MiB chunks of memory managed &
dma-mapped by the netdev_dma provider. This builds on the feedback in
the DMA_PISA RFC [1] and Jakub's 2023 huge-page page_pool RFC [2].

Motivation: Enabling IOMMU isolation of devices severely degrades
networking performance as inline dma_map/unmap calls and IOTLB thrashing
from churning individual IOTLB entries for large amounts of 4K pages in
a burst of traffic add significant latency to the TX/RX path.
Additionally, dynamically dma-mapping and unmapping memory in VMs with
virtio-iommu dramatically amplifies the cost as each map/unmap becomes a
vmexit.

We plan on eliminating this IOMMU overhead over multiple patch series.
This first one aims to lay the foundation with the netdev_dma memory
provider that uses 2MiB dma-mapped chunks to reduce IOTLB thrashing from
the RX datapath. Subsequent series will build on top of this to extend
this provider and page-pool to the TX path. A rough sketch of the full
implementation can be found at [3].

In this series the netdev_dma provider attaches to page_pools and owns a
per-pool list of 2MiB huge-pages to allocate page-pool pages from. The
provider splits the huge-pages into pages of the pool's order and tracks
their lifecycle as they are vended out to pools and the protocol stack.

Series layout:
- Patches 1-3: page_pool hooks (readable providers, scrub callback on
  destroy, slow-path fallback)
- Patch 4: add split_page_compound() in mm/ for higher-order pools
- Patches 5-7: netdev_dma provider and sysctl, orphan page reclaim,
  and NUMA node tracking
- Patch 8: documentation

Benchmarking:

Neper tcp-stream with 32 threads, 200 flows on a large ARM64 system with
SMMUv3 and 2x200G IDPF NICs with iommu in either identity or DMA-FQ
mode.

Throughput (Gbps) / busy cores:

                    identity      4K            2M
  RX, 1 NIC         190 / 5.4     190 / 5.6     190 / 5.4
  RX, 2 NICs        389 / 13.0    370 / 16.0    388 / 12.4
  bidir, 2 NICs     752 / 25.9    467 / 19.2    584 / 21.7

IOTLB lookups / misses per second in the same runs:

                    4K                2M
  RX, 1 NIC         10.0M / 6.0M      7.8M / 0.45M
  RX, 2 NICs        24.6M / 14.0M     24.1M / 0.95M
  bidir, 2 NICs     23.8M / 16.3M     32.6M / 7.8M

Enabling the netdev_dma provider shows clear gains on the RX path,
drastically reducing IOTLB misses and bridging performance between iommu
in identity and DMA-FQ mode. Bidirectional throughput suffers because of
unmitigated costs in the TX path. Using the iommu in strict mode does
not show significant improvements with this RX series alone, as each TCP
ack triggers a synchronous IOTLB flush from dma_unmap.

Out of scope from this series:
1. TX path: As mentioned above the TX path suffers significantly when
   the IOMMU is enabled. A future series will plug page-pool and the
   netdev_dma memory provider into the TX page-frag allocation to make
   TX draw from a pool of dma-mapped buffers similar to RX. See
   prototype at [3].
2. Metrics: The memory allocated by the provider should be reported
   somewhere either via its own stats family or page-pool's existing
   stats -- will address in a future series.
3. Smarter buffer management: The current implementation uses a very
   simple scheme to allocate and free chunks in the netdev_dma provider.
   However we may want to make this a bit more intelligent by responding
   to memory pressure on the host or trying to avoid internal
   fragmentation within the chunks. This requires some more discussion
   and is left out of scope to keep this series simple.

[1] https://lore.kernel.org/linux-iommu/20261003212241.3432303-1-lrizzo@google.com/
[2] https://lore.kernel.org/netdev/20230707183935.997267-1-kuba@kernel.org/
[3] https://github.com/NamanGulati/linux/tree/netdev_dma_pool

Luigi Rizzo (1):
  mm: add split_page_compound()

Naman Gulati (7):
  net: page_pool: support readable memory providers
  net: page_pool: add scrub callback for memory providers
  net: page_pool: allow memory providers to fall back to regular pages
  net: netdev_dma: Add the netdev_dma page-pool hugepage memory provider
  net: netdev_dma: reclaim orphaned pages
  net: netdev_dma: follow the page pool to another NUMA node
  docs: net: document the netdev_dma page_pool memory provider

 Documentation/admin-guide/sysctl/net.rst |  27 +
 Documentation/networking/page_pool.rst   |  30 ++
 include/linux/mm.h                       |   2 +
 include/net/page_pool/helpers.h          |  10 +-
 include/net/page_pool/memory_provider.h  |  11 +
 include/net/page_pool/types.h            |   1 +
 net/core/dev.h                           |   1 +
 net/core/netdev_dma.h                    |   9 +
 net/core/page_pool_priv.h                |   2 +
 mm/page_alloc.c                          |  71 +++
 net/core/netdev_dma.c                    | 610 +++++++++++++++++++++++
 net/core/page_pool.c                     |  33 +-
 net/core/sysctl_net_core.c               |  11 +
 net/core/Makefile                        |   2 +-
 14 files changed, 806 insertions(+), 14 deletions(-)
 create mode 100644 net/core/netdev_dma.h
 create mode 100644 net/core/netdev_dma.c


base-commit: 57f165ff2f30491bc3511d24a52ca516751a268b
-- 
2.56.1.987.g2ec0ab4260-goog

