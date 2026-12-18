Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797560219;
	b=OK5SXrUGUV6MmUjZUrr5EO+gk2akolS2Sy2KUR56MzL5GZEMhP3JvaRm2CuaR9M1+Bd8
	 RIh1xfHKU8if+I2jNSLtRZZma91XXEof2ElRbfM4mhU7PCYtXAYcp3RDfLONZXlRSYOh0
	 nXw49Fb18ykAiEf/8mk56Fn0mn9uYLZ2sHIBb/ip/YTty17mKR/1jkrgRc+CpDb3Mh6Vo
	 k4L2oeYNxat4C2iL/wUzJNi5pj0xuaqbwBvcVxmcgOnIPtDobDQM1qV/MZ1iAn7a1MQqF
	 H/kMHBAuPyAIJEg5MGzzvhInEmdrKAb6gCQxARJBO115reJQ61Q8MFA4l0nI9zFs3AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797560219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=i7hVXFztvy+3pDDofG+SYy02mRs1noNGwCCYpTycmHc=;
	b=kRafUa90fKdjWYqUatr5KvLbdyz6D/sz64STm+NxEkJlKlZQ6sYHxnH+UlWI9AblybnH
	 rdOR328dhclM7BL6cgFgF1omVLQHaBWPCCcgrtCMefAFJYud4bWu9lG9t/fJMxpZvIAfc
	 m9aYi1Vn/0wRrUcxzc0G10BnpSLiHWZs4pDrQeQHl60OTFfqRDwTW7puHaBXKnkUHJtO0
	 WOy2JDowj8RpsVf9AB5OymFxds3kzICVE33yEcz1DHRl1t91AXBpc0M3QcIaAh7ErfQus
	 YQ0ATJNW7GwoEVmb+FqoGt7wjWLNgZUG+M2p/mUBsp/VT4Vf8QD9YIbrl3NU9qW/HBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LqkEoJt0;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03252606A33D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 02:16:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03252606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LqkEoJt0
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5ffcf160dso1271000c88.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 18:16:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797560218; x=1798165018; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=i7hVXFztvy+3pDDofG+SYy02mRs1noNGwCCYpTycmHc=;
        b=LqkEoJt0WWBo23GFy3fFV/aUjT1iVVC2NdmBsE8G0vKNLtDMjdaYOSMOZN6b1qIuTH
         umR7RcfpFXXz5+6tkT2rksCCTU8czJ/4ow2WadeYKG3a6cm3WP3DRMXb8T7HGDtZvfPh
         BTS2ezk8iv6dsExIwSgsu4Tge/xZrFovBPD/jqF3kafeC/vXV14CxyYIE4o++fzRTZMs
         pv4Zl6nkgJ2jQaeEHGydspDdZj5uUDAKHWo6UyB+l3VdiUJsP2RemLiPBAIbVgFs3Yfg
         iV9Irr4JAvKRGJqUGHYNgi/yijzz65E/4HWe+qnTcVfJAGW8rmZsLE4/mpttIneHrPYy
         6vLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797560218; x=1798165018;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i7hVXFztvy+3pDDofG+SYy02mRs1noNGwCCYpTycmHc=;
        b=P2zXhl58V6BFoAXSjzWbdsqBjYNdevzW+WIKw/3Oz5Z9DDoYvjE+8SWGGST7qQ+JrW
         17w6gGZJbGbauvLeKGxgp91BOno8V/UrIdK4CFG+ttsMUCBRYHNL7qLAd04OIYuumVsE
         iCoZdwu+sdNOIYsLBZkwsCFhlmM+Uqqkfdc4LwnfvxHKjgzfUNWJf8sDcH+FQJpej6iM
         fxByMEoFOBbyLcufswTSuK7GYX+9/tSZH4Zm6ddwIZE6lkLaJDWI2iP+8NylismFxEQ3
         GktXu8W8NnlchvLfJplUTI2j/g5cmV5V9gkzhDgFIXAW60Z1Aa/ZxMIYUYGGLgtts+LC
         UzlA==
X-Gm-Message-State: AB4q+uFXnKNHu+T6xwvczG3aIGJ81Kr7JM/ZdhMtogNWD0NxZqoBN7gy
	jJmGSL8U4I58pTAs13FtiF6Ns0Eojg6/pZQA/lGjw4ZBQEHiSLfkRP17
X-Gm-Gg: AZFdTZdF3HrKqafx36ek39mxaXEwJnThGfD4sj4EOAXThLCpjXUJWHElrP1S6+1sqlH
	Nkuqi6vOv//nI+373+2MnX5Vyh7N+5Vk7szVH/nrKKMtsJshyEqEqBDxEKrVbXXMYQSJ2CD13uo
	76tlYYbE6TwVhCMh3riLwk7jqMvbuVwk4GGYTOyBaWIkQ17mRkeyEa0P0wNPWxRuXkyaKzsNzIJ
	Adx7hrT/CxaC4G5nJNDjDwZMDNb7HwlNRWgvpPsGR6CSXkpuuonkPSF6ZVbkfNJbY7S+1SdBkE7
	HZeQqAqpnw5WAB5Wcq36+TBWAB+nrHxid6BFIXqea2PJKYqNvt18Q/MehNXOPMyQODOBNF2feR9
	2lyEpa/vQxtpy28KODdHv9CukzlmwybaZg4XHSt0mD2DFx8R4Cd9STZRKFaKAKR1bqXejZ2Epfv
	BdTBwOArwF9ykeGRzOySIDIuwW9o0U8WA8lc/mtO8wT+8RNnuosrZlaQHPnq6Zgo2EoHQ244e/0
	TSkHM4/amzKpgXFG6vtk9TZDtS86XALo9aQXYh+Gk36czBR3QNfC9YBfhPDlGxraXPBViU+VVDo
	HQZbfP4yRbuHbJ0hbrDPjPvBUqNn0xcZft8T/fmk07gJUhISXVDXyTuZFxv1OnZ69sgh6h0wme5
	Vi920P5pqk6swpHTiC3NyMjSL1+oioaqk0EwL/LM78wn0k6WGpTsFwTlt4aZBSZGEZof59LDZN2
	wd1E7+NkM4tnziXxPtP1/y7meieoBEJKVhnr/1ByU=
X-Received: by 2002:a05:701b:4660:10b0:1b7:7fa4:6976 with SMTP id a92af1059eb24-1bbffe31bbdmr3601336c88.0.1797560217881;
        Thu, 17 Dec 2026 18:16:57 -0800 (PST)
Received: from localhost.localdomain ([38.114.108.154])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b86sm21298690c88.3.2026.12.17.18.16.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 18:16:57 -0800 (PST)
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
Subject: [PATCH net-next v3 1/8] xsk: drop unused control buffer fill helpers
Date: Fri, 18 Dec 2026 10:16:38 +0800
Message-ID: <20261218021645.7963-2-kerneljasonxing@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261218021645.7963-1-kerneljasonxing@gmail.com>
References: <20261218021645.7963-1-kerneljasonxing@gmail.com>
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

When checking the users of pool->heads_cnt and pool->heads[], I noticed
xp_fill_cb() can be removed.

xp_fill_cb() and its xsk_pool_fill_cb() wrapper were added by commit
b4e352ff1169 ("xsk: add functions to fill control buffer") for the ice
XDP hints support in AF_XDP ZC mode.

The only in-tree user disappeared with commit 93f53db9f9dc ("ice: switch
to Page Pool"), which moved ice over to the libeth_xdp helpers.  Nothing
calls the helper anymore, so drop it together with struct xsk_cb_desc.

Signed-off-by: Jason Xing <kerneljasonxing@gmail.com>
Acked-by: Magnus Karlsson <magnus.karlsson@intel.com>
Reviewed-by: Björn Töpel <bjorn@kernel.org>
---
 include/net/xdp_sock_drv.h  | 17 -----------------
 include/net/xsk_buff_pool.h |  2 --
 net/xdp/xsk_buff_pool.c     | 12 ------------
 3 files changed, 31 deletions(-)

diff --git a/include/net/xdp_sock_drv.h b/include/net/xdp_sock_drv.h
index 4026d6eaa72f..fcccbf5c55ee 100644
--- a/include/net/xdp_sock_drv.h
+++ b/include/net/xdp_sock_drv.h
@@ -16,12 +16,6 @@
 				 NETDEV_XDP_ACT_REDIRECT |	\
 				 NETDEV_XDP_ACT_XSK_ZEROCOPY)
 
-struct xsk_cb_desc {
-	void *src;
-	u8 off;
-	u8 bytes;
-};
-
 #ifdef CONFIG_XDP_SOCKETS
 
 void xsk_tx_completed(struct xsk_buff_pool *pool, u32 nb_entries);
@@ -83,12 +77,6 @@ static inline void xsk_pool_set_rxq_info(struct xsk_buff_pool *pool,
 	xp_set_rxq_info(pool, rxq);
 }
 
-static inline void xsk_pool_fill_cb(struct xsk_buff_pool *pool,
-				    struct xsk_cb_desc *desc)
-{
-	xp_fill_cb(pool, desc);
-}
-
 static inline void xsk_pool_dma_unmap(struct xsk_buff_pool *pool,
 				      unsigned long attrs)
 {
@@ -429,11 +417,6 @@ static inline void xsk_pool_set_rxq_info(struct xsk_buff_pool *pool,
 {
 }
 
-static inline void xsk_pool_fill_cb(struct xsk_buff_pool *pool,
-				    struct xsk_cb_desc *desc)
-{
-}
-
 static inline void xsk_pool_dma_unmap(struct xsk_buff_pool *pool,
 				      unsigned long attrs)
 {
diff --git a/include/net/xsk_buff_pool.h b/include/net/xsk_buff_pool.h
index 266ec0f6162e..c27fb62f8687 100644
--- a/include/net/xsk_buff_pool.h
+++ b/include/net/xsk_buff_pool.h
@@ -12,7 +12,6 @@
 
 struct xsk_buff_pool;
 struct xdp_rxq_info;
-struct xsk_cb_desc;
 struct xsk_queue;
 struct xdp_desc;
 struct xdp_umem;
@@ -145,7 +144,6 @@ static inline void xp_init_xskb_dma(struct xdp_buff_xsk *xskb, struct xsk_buff_p
 
 /* AF_XDP ZC drivers, via xdp_sock_buff.h */
 void xp_set_rxq_info(struct xsk_buff_pool *pool, struct xdp_rxq_info *rxq);
-void xp_fill_cb(struct xsk_buff_pool *pool, struct xsk_cb_desc *desc);
 int xp_dma_map(struct xsk_buff_pool *pool, struct device *dev,
 	       unsigned long attrs, struct page **pages, u32 nr_pages);
 void xp_dma_unmap(struct xsk_buff_pool *pool, unsigned long attrs);
diff --git a/net/xdp/xsk_buff_pool.c b/net/xdp/xsk_buff_pool.c
index a1951582e5f7..67275d194840 100644
--- a/net/xdp/xsk_buff_pool.c
+++ b/net/xdp/xsk_buff_pool.c
@@ -138,18 +138,6 @@ void xp_set_rxq_info(struct xsk_buff_pool *pool, struct xdp_rxq_info *rxq)
 }
 EXPORT_SYMBOL(xp_set_rxq_info);
 
-void xp_fill_cb(struct xsk_buff_pool *pool, struct xsk_cb_desc *desc)
-{
-	u32 i;
-
-	for (i = 0; i < pool->heads_cnt; i++) {
-		struct xdp_buff_xsk *xskb = &pool->heads[i];
-
-		memcpy(xskb->cb + desc->off, desc->src, desc->bytes);
-	}
-}
-EXPORT_SYMBOL(xp_fill_cb);
-
 static void xp_disable_drv_zc(struct xsk_buff_pool *pool)
 {
 	struct netdev_bpf bpf = {};
-- 
2.43.7

