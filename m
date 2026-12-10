Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946503;
	b=LDmvd8BNt74XXz/Oyq+5b1S8ZlGLUQbqeKgTeBc3TS+g6HKAvRNrId5WMXezeDh4ePjR
	 N7Rztws/eQsEAg/yhYbBuj/pj+fcg8tkMdUyMzcj00KthKATAsAMGW5MMVQ8vwoP+btCG
	 4M5mXLkx1ixi6vu1N1H7azHnJxitvxhB01kn6yjRM1eTQuecoXoYJkLzkqZe7KNMTgFHe
	 KrwyoWL8sMjHVn3lxxlu/2PvITzhFDvvRkqqghjP7nsvAdOGtzPNkFvGgt8CsF1CeSUk7
	 sTRQsSq9JmMm1LTA0yecM9DNkneeg2F2M80cYQUgsPNIj7gwTfRsKbDQ2IyV9M/fIPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946503;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=Jynx66b97c07wkjTHcz2Mnnj8+1PpF2E/zJknfNwki4=;
	b=cgmOmhtWwT1xbLUS4Mc8Rp7xX5rgCAw1WOEXG+xUpPyV2hpVYkbtOSEOp1sX95b8OSZH
	 qdKtjZPjoQqfuG9lweO7SCvqXz3y2g7CYk+o345n7bjucVmZmmNPEYPeqXHklnGfFv7R2
	 jj6vzPRwpF11Lhm8ogeTFtwFy/AvZM6ubmDMsWYlXPzj+Dkc8YBJyUU+8S6Q+a+c+Detc
	 X0YQWKTNS3daHvwYrQQbFTJY8xcHv3pQVDBxDnm6eBQ94dOBpnBbyYCRe0YCmGzV1gEsf
	 0ob9lHhlQXRFcWvB2X0RBJ9SwT067GOEESykIsC/tZS9bwzp5KEPUBcdVH/+gUUrp2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R0MHJErd;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47F23606A331
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 23:48:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47F23606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R0MHJErd
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f04b676219so1620245ad.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 15:48:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796946503; x=1797551303; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Jynx66b97c07wkjTHcz2Mnnj8+1PpF2E/zJknfNwki4=;
        b=R0MHJErdm52/Ee+mpn1qj5Bo3ZR4oCr0/UZdEuKOot7bYkz88JmwrAxHPBrto+9CIc
         STCRrtANzBYIWYdey2rs0I3PtKI4EZm0D/SWijM4SuwFWv78p3Q9AHdhBm6OksOFXFAj
         nKWUH3qSGSmjqGVDL6cnrObWBw7ZOp8vd5BJYVSShDKvGB8+Vj6qH/tcbbzsVDl+yZva
         hamTcH+sSgjMxkf9mW//gyAoJYWy2NRVNk1jpTaOaoaxcayGVnJ+HYPfsPF+v/z1C77K
         oGcNc2RFZUnRoR6cxq4i5oCukGG30XKu4PjuuxcGgslVLXLGCVCikCRxW8W3JlH7phGq
         yMew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796946503; x=1797551303;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jynx66b97c07wkjTHcz2Mnnj8+1PpF2E/zJknfNwki4=;
        b=kxfnM69Dneq7Hc+ajhksn37frE7isobhkEpWX6X8Vl8SmPozXmIqBcKhQxLNpCkwU3
         3ObktgGi5k7YXWZ0gAj1FyH8ynL8FgbbFvFsjec9bhcc49s+ABUxYtAo6mFE6O2e1fJq
         MavEukyhpmpJzDRJVRUgVibXRHO94Um+1AF4Dx82T/AO0oNywRrUSuvuVrM1Lsbw2+R0
         0sCngVd34piEZ0J9DSv3cn55ZLhOweqRPROHt4DlrfcVx63AJva8M5RkXPdUsF2irDgT
         YzqrkROZEOMoPzaF98GvdkrYTK4+IyolDYn8ZsmvFK+xEHAZXk41k5Pv5717k7TTbWzL
         7t3g==
X-Gm-Message-State: AB4q+uFRd8rfnmMGxLJJvSgypanosdxCdcd+qgVJS2/dAYO09IQOkDGc
	MzQuwtSTAshFpE6fR0RRuSnXXCKABCb9/PjSTpEr9tSxmlwzvbhVy0+t
X-Gm-Gg: AZFdTZfV1Q1QuqU3xmgBbJEV9kZveJ1Mehc5eynX68P/urMyGhYxoqaFHUzgjY3aOQ/
	zyqQAUK7NFVFrlWkWLodYUC4/TWZDT3cICTkM2pEq+EbJdmM6YXymx+4c7u9UmCZDLW0/xhwCBD
	y6Yam1uyJzAnFKGAi5ohrZo0GZNIKtYL9sCihxCHMUzW00TPB3J8618Tay3dPq642OiG68zUb3w
	FLg82I4jURjRR8dQpv+3QLmF4lVhOCyCPb/6SI4svI3T1rFtryt5pwBxKeEbBPaNUG1Ul4WP33O
	qynhXtet6tS4AqQqWtq7kuR10cdKnoxQIUBRHtGPW9uPnQX5S8Uz/g2s4WNGcvgPOIHvSzoNLYb
	NsurB72vo3FnpptiN1fTc6rvU6yAhuGXVuQx4g6X7oASUYbGTUlALBHlSazH48YVLI4ECr9jNkm
	72l86L78xTqinWCVW3ijDP/M7srd2aRHbMDxj//83TLho7+hpYjIrDV6QgYE3RWrsbrZY/PNn2q
	0sT39IaxDx2IEodfNEDS+ondjwmBCy1KuRxxAfWYFaAGxvDHZH5J/8P/JF6OmBnfK2t19Dn4QEA
	5TqyWHm/z10HFqeRhcTZVDMryeG+78XIUnKKJCEpYw+oGSAOtwd/WIEHm8GjQG8UNgWpPZlV8Q9
	6VHQkntHPA/K2e8r/4NOWpimVxCbhxZkt7xVXMX4=
X-Received: by 2002:a17:903:38c8:b0:2e9:3dd2:a90c with SMTP id d9443c01a7336-2f47b7f0e33mr9001715ad.20.1796946502519;
        Thu, 10 Dec 2026 15:48:22 -0800 (PST)
Received: from bogon ([43.128.120.24])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a44c6sm3031585ad.52.2026.12.10.15.48.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 15:48:20 -0800 (PST)
From: Jason Xing <kerneljasonxing@gmail.com>
To: willemb@google.com,
	magnus.karlsson@intel.com,
	maciej.fijalkowski@intel.com,
	sdf@fomichev.me,
	bjorn@kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org
Cc: netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	Jason Xing <kerneljasonxing@gmail.com>
Subject: [PATCH net-next v2 4/8] xsk: group the Tx read-mostly members of xsk_buff_pool
Date: Fri, 11 Dec 2026 07:47:39 +0800
Message-ID: <20261210234743.71506-5-kerneljasonxing@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261210234743.71506-1-kerneljasonxing@gmail.com>
References: <20261210234743.71506-1-kerneljasonxing@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Collect the members that only the Tx path reads into a xsk_pool_read_tx
group:

  - cq, tx_descs, tx_descs_nentries and xdp_zc_max_segs are read by
    xsk_tx_peek_release_desc_batch() and xskq_cons_read_desc_batch()
    in zero-copy mode and by xsk_tx_completed() on completion,
  - tx_metadata_len is read by xp_validate_desc() for every descriptor
    and by xsk_buff_get_metadata() in the drivers,
  - tx_sw_csum is read by xsk_skb_sw_csum() from __xsk_generic_xmit()
    in copy mode,
  - the list head of xsk_tx_list is only modified on bind and unbind,
    the Tx path walks the list under RCU.

None of them is written on the data path.

Signed-off-by: Jason Xing <kerneljasonxing@gmail.com>
Acked-by: Magnus Karlsson <magnus.karlsson@intel.com>
Reviewed-by: Björn Töpel <bjorn@kernel.org>
---
 include/net/xsk_buff_pool.h | 16 ++++++++++------
 net/xdp/xsk.c               | 10 ++++++++++
 2 files changed, 20 insertions(+), 6 deletions(-)

diff --git a/include/net/xsk_buff_pool.h b/include/net/xsk_buff_pool.h
index 3e836b608e20..a1a3ed23b4ee 100644
--- a/include/net/xsk_buff_pool.h
+++ b/include/net/xsk_buff_pool.h
@@ -71,28 +71,32 @@ struct xsk_buff_pool {
 	bool uses_need_wakeup;
 	__cacheline_group_end(xsk_pool_read_txrx);
 
-	struct xsk_queue *fq;
+	/* TX read-mostly hotpath cache lines */
+	__cacheline_group_begin(xsk_pool_read_tx);
+	u8 tx_metadata_len; /* inherited from umem */
+	bool tx_sw_csum;
+	u32 tx_descs_nentries;
+	u32 xdp_zc_max_segs;
 	struct xsk_queue *cq;
+	struct xdp_desc *tx_descs;
 	struct list_head xsk_tx_list;
+	__cacheline_group_end(xsk_pool_read_tx);
+
+	struct xsk_queue *fq;
 	/* Protects generic receive in shared and non-shared umem mode. */
 	spinlock_t rx_lock;
 	struct list_head free_list;
 	struct list_head xskb_list;
 	struct xdp_buff_xsk *heads;
-	struct xdp_desc *tx_descs;
 	u64 chunk_mask;
 	u32 free_list_cnt;
 	u32 free_heads_cnt;
 	u32 headroom;
 	u32 chunk_shift;
 	u32 frame_len;
-	u32 tx_descs_nentries;
 	u32 reclaim_descs;
 	u32 tx_zc_pending_descs;
-	u32 xdp_zc_max_segs;
-	u8 tx_metadata_len; /* inherited from umem */
 	u8 cached_need_wakeup;
-	bool tx_sw_csum;
 	/* Mutual exclusion of the completion ring in the SKB mode.
 	 * Protect: NAPI TX thread and sendmsg error paths in the SKB
 	 * destructor callback.
diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
index b6eae5d912ae..cf4b2e34e50d 100644
--- a/net/xdp/xsk.c
+++ b/net/xdp/xsk.c
@@ -2272,6 +2272,16 @@ static void __init xsk_struct_check(void)
 	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_txrx, unaligned);
 	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_txrx, uses_need_wakeup);
 	CACHELINE_ASSERT_GROUP_SIZE(struct xsk_buff_pool, xsk_pool_read_txrx, 46);
+
+	/* TX read-mostly hotpath cache lines */
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_tx, tx_metadata_len);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_tx, tx_sw_csum);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_tx, tx_descs_nentries);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_tx, xdp_zc_max_segs);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_tx, cq);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_tx, tx_descs);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_tx, xsk_tx_list);
+	CACHELINE_ASSERT_GROUP_SIZE(struct xsk_buff_pool, xsk_pool_read_tx, 42);
 }
 
 static int __init xsk_init(void)
-- 
2.43.7

