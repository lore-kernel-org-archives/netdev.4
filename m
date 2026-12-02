Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796205607;
	b=3J8y5mVFVtjbosKnqrBp6uRNRyK8Lu38vYvRGpVgG7zcIqLW0izROCyMzYscEFwXUNCJ
	 HaThlmDd0oYXGusZ1GYMbKJvqN6jw34cSa5+AHMevhwZ6739naW5JCOMRB7KmR2SkKdDs
	 DleqkIZ9G1QrX6G+l30WshtLYj3xLfsc+jPbm2ntl779MSkXcEIB/HZk7Gzcl6VnPtZfr
	 EJoAdNbOPm5o5exuv8SAk/QmSuC5bHoG6WgoBNtb4gQDghcyRZ6IZeEW+FTEz72mXmElq
	 svIRuR1IU4lrSQncXe0Ho5dgFFdrmi0EAxR4xuoCSokW+3KuEPONSOqw/MkA+S9Uceg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205607;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+1yJKXfIDwLvP1UBsYWc5y+URSlR79b80PTrPUP/Mu0=;
	b=vKjZ/SIViULO80cuFjuwN6eGOD0WnfSUpDfGkbyr6cdjZr6Ble3oq2mAYT0spYztc5Vh
	 12rUhz5a/s1l7kWsUcPqvpCMjbXBHU2DzxD2CAszHGJxIq1ylj26yGzMZymTEKXh7unV6
	 ht67V6Jawein5Hu2iyKEKvFCXuGeae2PIvS9xjXL+kiRLGH3xj9FERF125BG8LkxG5DRt
	 JpOvpx4dxmS02pWi4ocEXkMAcOTqpOmU8st/3nK1Gkl/HJlmQSFirHlDDzk7Iv2IZse8i
	 EpRgQysocwsWvTAMuYTWk/IwaXZ2+cbf42DZ4dbo0OExCNShPRB8Y8bIlZpq8Zuj+Lw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=azfhX7W0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 164D9606A32D
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 10:00:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=azfhX7W0
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796205606;
	b=gqd/bNGVdg6BqK8BaiwC81DCOHWakP2swOCULLu10lZYXt5EZ9c6MQmv2XiyCJQ6GZqG
	 Nfv0y/j8vvFt2Wu3Nf55d45Ekn0veyX+9z7sjqPY0+aBHJx7VMpkZ6Vs+woym5AsOxJY1
	 DgiwzbMXkv1q+mKWJj8+0CGbbRiNO9678gHgV1xHLMLeXM6oirPfhjWeAqyM/eI74PCYw
	 INi4FRRRKWzA9oVryKrUtllc1SLieVDDjvAexJ0NddoCRJbsktb21OVMsjAb/d4Z1/4qb
	 3Q7vYYvg7EOeZNbrxjSGwOIn+blSX8eA6Xm+VGox649xgyi3uzNPEbrmGF769HZkXZA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796205606;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+1yJKXfIDwLvP1UBsYWc5y+URSlR79b80PTrPUP/Mu0=;
	b=g8rjpUmHC/xM1P4HogcCAzJ4Cs+hgc9Zl7EKm8Ioa2nQFDOf53mBuRMwrTIcgFzDDB5A
	 +wE2IKvtY3kiNcfEZU0ohKIzyFU9Pyp9erv9iWpv3pE3fvZaiwk/fW5+qmw/LGnzccGHr
	 EQfeUGx2yyvxldrZ5xQJct7d+BS1IVP/3Wq9un+ywNNxY9KomjMecOqh120NW3svLzhGP
	 eAjxy2kaBj5aAIQdpZATURkYzMuwH/9Xu5GxTcgYoa84TaFSYPdDl5VPLKNOdeDu6YkMO
	 7SBk56oWo/YD3Ns+8b2ZRx2V3c5XESDdT7Jshhno3eStWdT0s7dsTEVP7S5XFlErE5A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B5E8D1F00899;
	Wed,  2 Dec 2026 09:59:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796205606;
	bh=+1yJKXfIDwLvP1UBsYWc5y+URSlR79b80PTrPUP/Mu0=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=azfhX7W0ui+351SUThKzju8e77J37xi0Y0IqxdW2mXnNwcCfOTo5jPipnhhhjZ28e
	 psA7bDHmy4GECpmD9RRBXMnyxTwRiLsK5/j/sK4bPerSOEWDIEprGfwHRooHTC2Hyw
	 0qWUqyt9x4MCeKkt/rl54GhRRzP+8vducUv4S/NWprepITqeTFhWh63HvptBiaU2kx
	 DpyKXm0T5/fjvVn+IdMzMRieWBZnHdM/pl72s9YjvW6aHpR+kXDDHVj5BhuYPEMmJj
	 YFOVVfABFHmZnKPM3t/uPFQ0z8geVPDu0OX0EbNU94WNrK4vB4QAd8N+RkgjQmAUkl
	 M7x8UvitPXh8A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 172584F364;
	Wed,  2 Dec 2026 09:59:45 +0000 (UTC)
From: Amir Hosseini via B4 Relay <devnull+me.amir.fyi@kernel.org>
Date: Wed, 02 Dec 2026 09:59:43 +0000
Subject: [PATCH v2] mm/mm_init: don't shrink large system hash tables below
 low_limit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261202-mm-hash-low-limit-v2-1-44a8d2426acd@amir.fyi>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32NQQ6CMBBFr0Jm7RjaGtu48h6GxViKHUOBtIgSw
 t0tuHf5kvffXyC5yC7BpVgguokT910GeSjAeuoeDrnODLKUZyGkwhDQU/LY9m9sOfCISpOik7b
 a1gLyboiu4c/evFU/Tq/709lxC22G5zT2cd5PJ7F5//qTQIGGTKmIDFldXilwPDYzQ7Wu6xcii
 i5TwwAAAA==
X-Change-ID: 20261123-mm-hash-low-limit-37a3a47c7cd1
To: Mike Rapoport <rppt@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>
Cc: Eric Dumazet <edumazet@kernel.org>, 
 "David S. Miller" <davem@davemloft.net>, 
 Willem de Bruijn <willemdebruijn.kernel@gmail.com>, 
 Christian Brauner <brauner@kernel.org>, Muchun Song <muchun.song@linux.dev>, 
 linux-mm@kvack.org, netdev@vger.kernel.org, Amir Hosseini <me@amir.fyi>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796205584; l=3981;
 i=me@amir.fyi; s=archbox; h=from:subject:message-id;
 bh=uROSNLpJ4djfqpCSO7dXIrwm4BjpZrlrzBkvx41N+No=;
 b=ZYr0DN3qsJQbCXdSGxKI8mqsvU8Mdx451F96WFUaUzg9l+2QxH0voqli0VllO78ZhFTnxq1w+
 r4TDagPQByGBIQFbtsWXzXPP2QWPV+4OxSXGdrt6RVcA4pbVkL595Z9
X-Developer-Key: i=me@amir.fyi; a=ed25519;
 pk=YmuzvXl0k+J8pTqIG0kjwtCeJ1ggyIgBHm2jFmzNbeU=
X-Endpoint-Received: by B4 Relay for me@amir.fyi/archbox with auth_id=1620
X-Original-From: Amir Hosseini <me@amir.fyi>
Reply-To: me@amir.fyi
Content-Transfer-Encoding: 7bit

From: Amir Hosseini <me@amir.fyi>

alloc_large_system_hash() takes a low_limit, the smallest table the
caller can work with. But when an allocation fails, it keeps halving
the table and never looks at low_limit.

UDP and TCP both depend on that limit. Commit 31fe62b95866 ("mm: add a
low limit to alloc_large_system_hash") added it for UDP and dropped
UDP's own size check. So if the UDP table comes out too small, bind()
to port 0 overflows a bitmap on the stack. TCP's table_perturb always
uses its full size, and the first connect() writes past its end.

This only happens when an allocation fails at boot, for example when
most memory was reserved for HugeTLB pages. It's rare.

Stop halving at low_limit. If the allocation still fails, the kernel
panics with "Failed to allocate <name> hash table". It already does
that when the smallest table it tries can't be allocated. A panic at
boot is better than memory corruption later on.

Callers that pass a low_limit of 0 see no change. The others now panic
in this case, instead of getting a smaller table than they asked for.

I tested this in a single node QEMU guest with KASAN, by making the UDP
and table_perturb allocations fail. Without the patch, both tables
shrank and KASAN reported out-of-bounds writes. With it, the boot stops
with the panic.

Fixes: 31fe62b95866 ("mm: add a low limit to alloc_large_system_hash")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Amir Hosseini <me@amir.fyi>
---
For UDP I used a test-only hack that fails its allocation above order 0.
The table ended up with 64 slots, and KASAN caught a stack-out-of-bounds
write in udp_lib_lport_inuse(). For table_perturb, plain fail_page_alloc
was enough. The table got halved and the kernel crashed on the first
connect().

table_perturb also has its own fix in net, which falls back to vmalloc
[1]. Neither patch depends on the other.

[1] https://lore.kernel.org/all/20261201-tcp-perturb-kvmalloc-v1-1-deee7c745fa3@amir.fyi/
---
Changes in v2:
- Only stop halving at low_limit, drop the vmalloc_huge() fallback (Mike)
- Rewrite the changelog, rebase on v7.4-rc5
- Link to v1: https://patch.msgid.link/20261123-mm-hash-low-limit-v1-1-8a803aa8ac70@amir.fyi
---
 mm/mm_init.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/mm/mm_init.c b/mm/mm_init.c
index d99af80ec752..36031ba34709 100644
--- a/mm/mm_init.c
+++ b/mm/mm_init.c
@@ -2359,6 +2359,7 @@ void __init page_alloc_init_late(void)
  * - it is assumed that the hash table must contain an exact power-of-2
  *   quantity of entries
  * - limit is the number of hash buckets, not the total allocation size
+ * - the table is not shrunk below low_limit buckets when an allocation fails
  */
 void *__init alloc_large_system_hash(const char *tablename,
 				     unsigned long bucketsize,
@@ -2371,7 +2372,7 @@ void *__init alloc_large_system_hash(const char *tablename,
 				     unsigned long high_limit)
 {
 	unsigned long long max = high_limit;
-	unsigned long log2qty, size;
+	unsigned long log2qty, min_log2qty, size;
 	void *table;
 	gfp_t gfp_flags;
 	bool virt;
@@ -2420,6 +2421,7 @@ void *__init alloc_large_system_hash(const char *tablename,
 		numentries = max;
 
 	log2qty = ilog2(numentries);
+	min_log2qty = max(order_base_2(low_limit), 1);
 
 	gfp_flags = (flags & HASH_ZERO) ? GFP_ATOMIC | __GFP_ZERO : GFP_ATOMIC;
 	do {
@@ -2445,7 +2447,7 @@ void *__init alloc_large_system_hash(const char *tablename,
 			table = alloc_pages_exact(size, gfp_flags);
 			kmemleak_alloc(table, size, 1, gfp_flags);
 		}
-	} while (!table && size > PAGE_SIZE && --log2qty);
+	} while (!table && size > PAGE_SIZE && --log2qty >= min_log2qty);
 
 	if (!table)
 		panic("Failed to allocate %s hash table\n", tablename);

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261123-mm-hash-low-limit-37a3a47c7cd1

Best regards,
--  
Amir Hosseini <me@amir.fyi>


