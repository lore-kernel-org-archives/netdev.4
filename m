Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807399;
	b=3uzbfuPXxLrds06RoEWuTXpEww9oMLVzU73fICbWIMAaZHEULI36ujIgfnz3m3RPcZzL
	 iPvZExXLeM+vvSQPzyZ1o6Aw9GdG+bh7eEkt591VQnYqLYTCDfDpHqyQWGzEoCCZ51rFe
	 RzmKE0wvNqpnnjQI4sA80IZSPSCuo6FyAf094uphhy9+8J4rxle49eopwzN5MsL9wdFQk
	 l52+lkhMYP/Y1bzpzLJ8GvRAbFXOKqHQDL3IzGf1MSHQsmuVTwUcSr0Ckhm7NzFgeC+Vq
	 bLgUsx1XbMSHu4xnXWOM5T9lUyGQjp81qjzKf2TdwmFPsFm0OkgeyP4oTZmyQBN0S1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807399;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2UP91J/cf/F+UDwTksHCwJ6IC2UNWzJVYRL+RO/NSr4=;
	b=xRvu02+VgOWrYNSau+eXX0tXgtV8bJ65LM/8FMLLEeKNOujlnAKpden8xHWQCZ5ndzRT
	 JaKfAVn47mjwwqfmvFkq0PPBqpNjlEWOrI0oKCp0e2Q7kX+xsWwhT/pFHVPUfmR8FYqX9
	 5o2JDwGk/qgrY1qAL2Rnpra097h5tT2lzEyS+l7P5S2u4R9MwC1H3I7wL5yGBs7VBV4cA
	 cYxUGw4NhS8V1ZOp5EMP6nqbtoCbmX0sjWPEwCzTc8lVo2UmqDIpe59WDNyIy/YH7H9YT
	 mzTNpiMQBg3gmOLzfJC0Lr7fQ3jhKVbTWV0I6C04P79zp92Jep8EBo8URVlJDoxRAuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lr6N9dV2;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EC6A606A32D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 09:09:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EC6A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lr6N9dV2
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-3866a784546so1012572eec.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 01:09:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796807399; x=1797412199; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2UP91J/cf/F+UDwTksHCwJ6IC2UNWzJVYRL+RO/NSr4=;
        b=lr6N9dV2t/khyc2JGD7Bu15p+4o31kTOXAfWk935RmNr1nogD8/fBqoeJpNEVzktWf
         g776TojbjjVV3giWIcYSBIfcYCqIzeFKHfFG2/tKh8sf2bnWa+qQ950a5tOoPqUMqh0g
         ciFPalvcijfr//2D4Q0piJjNdQXvgVCmuFG/H2/+KtA/cYvvjUvEz5EN4wFbh+afYUGe
         YiFrsRwwBjbYVhdWk/a5ExXsv2cz9x23fOSmAV3wfF/QuwaQJ0Zpty00w0GlbLQWxFaY
         tNSR4H1M96e/GAJhSHHUZHtFlCVlzq7lrFOCcY86R3YrR7igginYqHJOtuIeTM+fnToV
         nsFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796807399; x=1797412199;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2UP91J/cf/F+UDwTksHCwJ6IC2UNWzJVYRL+RO/NSr4=;
        b=oQEclklHy9PZPuM31QUI+DbjFK4fUKCnIJSITeQ/qEiwz87VjYwBnPNt3ZMdlQCQvm
         m5Hg+3TKybsEqud6V1EIJ93IafvmtqDuHEPBfx6PZaGBVR3vqnbKMIG4AqA/yX7zrucS
         XKaKXWK/TZ5jbD5GTLLn8QPr55a0J3SQCLzr46P4t9Mb6JoqxDUjHWolt/8dvsJX64gm
         qYCVd4pDgaidw8cqtFe+8cwcYvvOp/Q4fgP+xd+wKYqEvi3yHbQdXRxm0j2rGdALUcMU
         PIf76h/gf6tDNN/xrp16EIdXVuKhjfeww6c/1vNW6Sit6pkgQOISEl0FZPQmWFwlbQo/
         iAXA==
X-Gm-Message-State: AB4q+uGhqLZRynvUvx+sZu6nCXHADddmOKAB7UNlwk4H8BmLg4jCbOPz
	HgyzDFheQmMmjg8GZ+RSFJAnju7DNBZUZ3lyUekjFOswIhuxbdObQqBR
X-Gm-Gg: AZFdTZfJZmP54GPg3o/4C8mpguVUFvtJvqOJdWt7ATBLUhlyElJV+uAz6c+BMuzLkcY
	+v8p9ijui74O1k29uhsUwnVkRffFGh5Gs7Ob/pplEjFhKnoPvPStAKcwIIwIdHhZ/dBypR+W/Bp
	HtBufCDaRxE1hcYF2qMAc5GKFNnEC0Sp+78lYZb+iVMTO+Hy/hT2NNDjdnlctSwADDaavzRps9T
	34wOekRG96g41F4tsuIeOIvaVSfMFDpbPXTlixg15HDzUmsNIjxUe2/zdzVK+t+J4/3XO7cRkdI
	3jpxwa53JrDnTKJDXaf/m/aiTyqxvUfgLRaF+J+kMoRftq8Rhq916Cw/xFLYUfxeouvtSxsHMGd
	FjsuX85LTwGkRF/16Gu8oIhOveqsryYprCEbVKmRfcTEyy9TLqEUWpqpz/99hlPHLq2hF0yMZpM
	yX/Gvfn5R0IbdZ0nTsisZavWaWOkk5zPivSwJjA35QZ/qi0OP/yeJCwEjfUC8sAW8TYFFL/DxyW
	1NOBtNyU/70LozwyCThS+H9BuKZymN3LH+DVIfPLJrLp7jKE92RxOwfm2tyeDt78WaOg+4tNTvT
	eVAa+N0d6NEFiYvuhoITRQwaDfnQPWNO+bhwyEbaiSN8AedrDahlaj4BzPIDqJanZ/xO2tnBbQl
	XAbf3H1My93DEs+NyJKQ8TvVhYP683uytcqkj1+8SpZfNvGyVeoGfBnyDbIT0h5yLQGjHqisD7A
	==
X-Received: by 2002:a05:7300:214a:b0:389:c077:ce9 with SMTP id 5a478bee46e88-389c0770e6bmr1764763eec.10.1796807398634;
        Wed, 09 Dec 2026 01:09:58 -0800 (PST)
Received: from localhost.localdomain ([38.114.108.154])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befe690csm5812060eec.28.2026.12.09.01.09.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 01:09:57 -0800 (PST)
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
Subject: [PATCH net-next 4/8] xsk: group the Tx read-mostly members of xsk_buff_pool
Date: Wed,  9 Dec 2026 17:09:29 +0800
Message-ID: <20261209090933.58563-5-kerneljasonxing@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261209090933.58563-1-kerneljasonxing@gmail.com>
References: <20261209090933.58563-1-kerneljasonxing@gmail.com>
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

