Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796038623;
	b=5o9ABRXzzFPAlmPynx9xQeOLX/V9KenVo7dy/mhiW+BHQQ0HevvjdcQjP1m/bAEGWn++
	 NZ4eKKxkukqK84aGqkV3qecHFhxrJDiGLhTw8Ij/MCfDuDVb8JB7GplCASb4vZ/Hpeprs
	 0n96hJwjNFVP0woKNSqfMqR8a8phBR/BPjx+5gtTq/eRO35FGNg6gonJWnCGtKoGolxwj
	 9Wyf7VS7ME0AOTo5HVcJhaOe+ZV4faaHmNHU1b3W2s7+ABF+gFL9gk7rVZcrc9IF2JKHR
	 KMmJnM5JAH68Azz9tJ9S5kTybHfEfw6PYEab6RhTQ1vSpbyu4ClA0eIhsrohm+OnJsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038623;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=13zCBItIrJioXQqSYphwbPElRkF9WIG3KaqpQxDMJPQ=;
	b=R9TUcd/afG62ihpvG/SwGiG9kZjN9bW88WDnt1ZeyT9SP46197MqeNppegPoUqgkHm5a
	 f4m+oj6IHnXsfB8dLvQOXGY4yCuTZTRxXDGhqzEgVEzXIf2sosgqW+5GxXyuJOV5gifMK
	 OOaw9N+gP+acPDmR+XtYH4EHoHw7+63M60v6tNYja1mGCaoeWWj7R4gNMZL2XqtZAmGVK
	 4X2a532WLuaf9Ys5fHOTJ6RItaMNY+9uPZ8Sup4lhwRk/JsGqEWRxLeEI2BzKVkKOGWAH
	 ofcvSXXoJxmRWNligxW5XkVLxWhFaIoLzCgHpfzk6oDhsrxlOKZc/Q4b5LYZEn8qD3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iOZ3eB1i;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52E82606A330
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 11:37:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52E82606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iOZ3eB1i
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796038622; x=1827574622;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=13zCBItIrJioXQqSYphwbPElRkF9WIG3KaqpQxDMJPQ=;
  b=iOZ3eB1iczobrtSUJDJSihR0eME6s7gGlQwe/a55go4UnUrok13YyZVr
   f5W2fPsf0lqkwraQmx7756QjfDygNpvJJGfPSsMAfk53+Bv13+yY5FVJK
   qbUYHYlab0ECG5PsryQsmZbvzFicwIs219GaVFj9iotpohjOoB4YrSBOU
   3qL0Ztvh41I46UXRFVC19ZzWJ6dihdgzQ1j7cJwCi1orgi7SAKt23oU6b
   U5FtiEpx6FLPBzXtkpRRHXuB/nx0Ju77cJs+QT5b8gIrnHYR5v1uBj+vk
   nf3LYkcGKg60Oc96VKccnf2BJKMqkJAKEstUeo9kDBSiC+PcXRdDluaAM
   w==;
X-CSE-ConnectionGUID: SH6Ck7DGQ7GTGCI585DwgQ==
X-CSE-MsgGUID: AD4r91vGTnaZ2OzKgxpYZg==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4769617"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4769617"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 03:37:01 -0800
X-CSE-ConnectionGUID: L2U+mmjuTU67BtohEqbVVg==
X-CSE-MsgGUID: MI46VbN1T5SYScGVAEgmuQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="14671902"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa011.fm.intel.com with ESMTP; 30 Nov 2026 03:36:58 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id A56169E; Mon, 30 Nov 2026 12:36:57 +0100 (CET)
From: Mika Westerberg <mika.westerberg@linux.intel.com>
To: netdev@vger.kernel.org
Cc: Yehezkel Bernat <YehezkelShB@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Mika Westerberg <mika.westerberg@linux.intel.com>,
	Mika Westerberg <westeri@kernel.org>
Subject: [PATCH v3 3/4] net: thunderbolt: Prevent Tx descriptor leak in tbnet_start_xmit()
Date: Mon, 30 Nov 2026 12:36:56 +0100
Message-ID: <20261130113657.3440005-4-mika.westerberg@linux.intel.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261130113657.3440005-1-mika.westerberg@linux.intel.com>
References: <20261130113657.3440005-1-mika.westerberg@linux.intel.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: "Mika Westerberg (Intel)" <westeri@kernel.org>

Sashiko pointed out that tbnet_start_xmit() may leak one Tx
descriptor on three error paths jumping to err_drop because frame_index
is not yet updated but the Tx descriptor is already used. This will
accumulate over time and in the worst case run out of Tx descriptors
completely.

Fix this by subtracting the correct number on error path.

Fixes: e69b6c02b4c3 ("net: Add support for networking over Thunderbolt cable")
Closes: https://sashiko.dev/#/patchset/20260902082128.1148463-1-mika.westerberg%40linux.intel.com
Cc: stable@vger.kernel.org
Signed-off-by: Mika Westerberg (Intel) <westeri@kernel.org>
---
 drivers/net/thunderbolt/main.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/net/thunderbolt/main.c b/drivers/net/thunderbolt/main.c
index d5e49bc38104..0bf4c8137f21 100644
--- a/drivers/net/thunderbolt/main.c
+++ b/drivers/net/thunderbolt/main.c
@@ -1173,13 +1173,13 @@ static netdev_tx_t tbnet_start_xmit(struct sk_buff *skb,
 	struct tbnet_frame *frames[MAX_SKB_FRAGS];
 	u16 frame_id = atomic_read(&net->frame_id);
 	struct thunderbolt_ip_frame_header *hdr;
+	bool unmap = false, index_used = false;
 	unsigned int len = skb_headlen(skb);
 	unsigned int data_len = skb->len;
 	unsigned int nframes, i;
 	unsigned int frag = 0;
 	void *src = skb->data;
 	u32 frame_index = 0;
-	bool unmap = false;
 	void *dest;
 
 	trace_tbnet_tx_skb(skb);
@@ -1233,6 +1233,7 @@ static netdev_tx_t tbnet_start_xmit(struct sk_buff *skb,
 				src = tbnet_kmap_frag(skb, frag++, &len);
 				unmap = true;
 			} else if (unlikely(size_left > 0)) {
+				index_used = true;
 				goto err_drop;
 			}
 		} while (size_left > 0);
@@ -1269,6 +1270,7 @@ static netdev_tx_t tbnet_start_xmit(struct sk_buff *skb,
 			src = tbnet_kmap_frag(skb, frag++, &len);
 			unmap = true;
 		} else if (unlikely(data_len > 0)) {
+			index_used = true;
 			goto err_drop;
 		}
 	}
@@ -1278,8 +1280,10 @@ static netdev_tx_t tbnet_start_xmit(struct sk_buff *skb,
 	if (unmap)
 		kunmap_local(src);
 
-	if (!tbnet_xmit_csum_and_map(net, skb, frames, frame_index + 1))
+	if (!tbnet_xmit_csum_and_map(net, skb, frames, frame_index + 1)) {
+		index_used = true;
 		goto err_drop;
+	}
 
 	for (i = 0; i < frame_index + 1; i++)
 		tb_ring_tx_more(net->tx_ring.ring, &frames[i]->frame);
@@ -1299,6 +1303,9 @@ static netdev_tx_t tbnet_start_xmit(struct sk_buff *skb,
 err_drop:
 	/* We can re-use the buffers */
 	net->tx_ring.cons -= frame_index;
+	/* Return back the current slot as well */
+	if (index_used)
+		net->tx_ring.cons--;
 
 	dev_kfree_skb_any(skb);
 	net->stats.tx_errors++;
-- 
2.50.1

