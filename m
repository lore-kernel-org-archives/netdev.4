Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946484;
	b=H0toTgUrw2z6vSCWAiAjxqYoI6QJjtTEz1K4NigAFMC5WeMv6/sS8hQZWZ8tVmiv7TPH
	 hYN6r6r3pPfWUnAt3y8Q9krHQB7pgKpSNXMkeg7sOAWVdzrcJ+JIdnuNrFM32baeN9vMT
	 pw4x8/CAgKxRk6VaxWpjaKOciAFFydnr4Y+5geMJ5vbDurDccdVM2Wh2ygkHpJBlYYM0A
	 Q5oosDpIUt61JBKiq/9f+A32Ck9QwCyU6Hp3a6RW0IilTmD1nw2PShWUSZe2NGPBpFeFi
	 3KrCabiK+etyi/AzIlcJYuOH4JAyvSCsgou3oOg3At1BH52R2GhBPvgYIZos+ILuCWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946484;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=mUITz6MSS5mOS9X4V9uorwFatQf1Rgn5fBxNFBAPo7o=;
	b=3za2KfnTgCNqqM9pIUDVHRl3/FiztDZ0BwUD4wgATBB2sNDrWqwPi+DEKRTcOUqfRV+T
	 7SBhsNmi0zmHkE8NcEUtn9UlfPDSBKlyMserAWAblHc61vhOsKyTKa76F4dGwVtG14mq5
	 4TN0am7beunDyVMuXujRsNjeqx0P6CW4HFlNE9atHpa64ySSIVsYDjP6I3CVntR5Ow1+v
	 U9VIVMsv1uQujbvfNsEDhPLks+gBaqZjMyFb2qDa1RHwbU/qDMo5R4CW5wleG3VoEQPwN
	 ZBh6YSDOIkob5AbLsv8r5L4UQhfggPQZL23rI/tRdHg66onmydWzjQS/kXZ00/B8vXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mKtJ89jA;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92825606A31D
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 23:48:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92825606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mKtJ89jA
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f0481b35c9so513625ad.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 15:48:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796946483; x=1797551283; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mUITz6MSS5mOS9X4V9uorwFatQf1Rgn5fBxNFBAPo7o=;
        b=mKtJ89jAcQR9nfCN1t7ztHc4h/+rqBRjOCKxDSlO90QZ00qwD9GqE1P1JT5MxSWU3e
         Wz/Rkm7r6YYisUdhlKHQhOmSEhEvr8fbYmewWB+yG/0SavuEt6g+kgmqAygyicK45ozU
         4Mh/pbNc28FSFXBlPqv8gjwUf0VV9Aw9ZiMHunwS1CxTl9yEUiXZHBVZ8eSdsHmx4K6t
         Wf1FJhl1XVFbSIzsumC0pumrUlZlrIOHNtSEEWeRS9nQGP5xomDEl6NEPwaoDitO4KpH
         sGtJTrFFWcpSrF4XZH4kKz/5gezcpe/2dQRNmfO1JXqoRtuc2S/RKEI4+YIkBqmyMSVo
         4MLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796946483; x=1797551283;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mUITz6MSS5mOS9X4V9uorwFatQf1Rgn5fBxNFBAPo7o=;
        b=g6zka55IpXvupEv3fGnMjoTrYJqhIyHneHTuz0Z06yXGAxf43iU8IuAO9QyyS8FuBP
         cyiLG4SL9dB0z3l3//7e6PsqnsdWRk5ieZZRPtR8BCVoUFQYlXWfdBRqxw9o5OxUxUTn
         ldCF5gCRjzqMG4tJV2K8yYZYPcm2INSUhCzroqGqEot3lmW4JFbZ/3syc9wKL3UA2Fcx
         mBdYsju5Wud/6nzSRvEg2fcJd8XsS7sSUKPEMNUg0Ub5ZaYek/zLv94wvBAs4dzUtXDe
         tzWnscQxQKtv0nu8QXmc/t4lKN2zHBqizmafCbXYdvGB2UsjLdg/tGyS3BBIY240lJYP
         bCMw==
X-Gm-Message-State: AB4q+uEtM6nY0Y6hP8g1sJA2Pou3Dld7g7JTfFQF691mNIlYjhvJCp/Z
	Xd1ORRlyt6zWm79rsbcExxETW5T95RVdhAUYumWc4AeOHngTSTWLZEZE
X-Gm-Gg: AZFdTZcKnFFSR9O0TtSlQf+u9VKsYK+JSr3NDOEJzu3bCUZ5x1NV6RAiDxNYY4w8VIA
	WXbsyO3ZI1+gvTQL+/atMaVB5vH7HXOA0q25T7vV1wbzHF+6yxUGhjY3TmH60GBeiEwXzNFomMB
	6/c/zHmNko/6lFHLYxNY+E1tW2VXdIzYMzgqMBciGRRPgX1GLI3HIdQ5KlCj+OlTQ2NvO49tsEC
	/FtK1pFl8M5k/N2olVgxqBGjWfabcBuIrPS6IZjlURDX6mz5eBkd3X2H53rFlhyJ/mSuRVSyuoX
	zAnrt9asbbU9NcHCwi0Wc6tL+zLPcMdv4lqld3wmC7marljIqQb8G991VLBFJYy1D8Rl+zWCJVI
	sgMKG7/O2ISuI6PnppzwPn+mF3ee6Hiq5lFhGrHGkOfvvsjsFlgll0so7J8MauVC+pg9RJ68niT
	bCPsFkF1PuEbpTlxINgrdrABJRHLq6pnoRO8EhtOPYK6lVvXgsLa04d3e978di5C43TVujTCIfl
	2ZXyNcnfRaOTPkItFGM0Bbf2mEAcxM7GJFKa0V8CQdQLUJD87e5W1IsYAQt7iElzrqnn7a58zt8
	Q2ephJoNwnd+GKc16g8q00ezEV9RQUZoiOGu11TdD9r3Co8w401Z094UXuue8NN3oqZWA7aTG2G
	NqLn6KhRQu9rfMK/ZkMT8NTkGQ+Plu4QWaOFieCk=
X-Received: by 2002:a17:903:8c7:b0:2e9:7dda:bfc7 with SMTP id d9443c01a7336-2f47bb2abfbmr7447165ad.66.1796946482899;
        Thu, 10 Dec 2026 15:48:02 -0800 (PST)
Received: from bogon ([43.128.120.24])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a44c6sm3031585ad.52.2026.12.10.15.47.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 15:48:02 -0800 (PST)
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
Subject: [PATCH net-next v2 1/8] xsk: drop unused control buffer fill helpers
Date: Fri, 11 Dec 2026 07:47:36 +0800
Message-ID: <20261210234743.71506-2-kerneljasonxing@gmail.com>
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
index a40ad3f90f13..cb81f5fdc95b 100644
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
@@ -427,11 +415,6 @@ static inline void xsk_pool_set_rxq_info(struct xsk_buff_pool *pool,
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
index 02e89350faf9..9fe60f94c9f7 100644
--- a/include/net/xsk_buff_pool.h
+++ b/include/net/xsk_buff_pool.h
@@ -12,7 +12,6 @@
 
 struct xsk_buff_pool;
 struct xdp_rxq_info;
-struct xsk_cb_desc;
 struct xsk_queue;
 struct xdp_desc;
 struct xdp_umem;
@@ -142,7 +141,6 @@ static inline void xp_init_xskb_dma(struct xdp_buff_xsk *xskb, struct xsk_buff_p
 
 /* AF_XDP ZC drivers, via xdp_sock_buff.h */
 void xp_set_rxq_info(struct xsk_buff_pool *pool, struct xdp_rxq_info *rxq);
-void xp_fill_cb(struct xsk_buff_pool *pool, struct xsk_cb_desc *desc);
 int xp_dma_map(struct xsk_buff_pool *pool, struct device *dev,
 	       unsigned long attrs, struct page **pages, u32 nr_pages);
 void xp_dma_unmap(struct xsk_buff_pool *pool, unsigned long attrs);
diff --git a/net/xdp/xsk_buff_pool.c b/net/xdp/xsk_buff_pool.c
index 5ec092f7cb6f..971aa5bbc983 100644
--- a/net/xdp/xsk_buff_pool.c
+++ b/net/xdp/xsk_buff_pool.c
@@ -130,18 +130,6 @@ void xp_set_rxq_info(struct xsk_buff_pool *pool, struct xdp_rxq_info *rxq)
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
 	struct netdev_bpf bpf;
-- 
2.43.7

