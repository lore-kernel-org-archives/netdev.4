Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946516;
	b=2whWa2F5EuT1pVZqpQMCX4Nmz1H/PodOrgIA4VsyAanqBIZQU++NxSyXyZ3luCRN7r0q
	 O+IDRrJWEXvsNIniLuJyoYFX3Jmr8txHGw69gjIZrPBF10lF9Vuq8deiCuwcZMoXNXIcr
	 5rZI/Bf+Dn1sy/wEVu5BRhH4UFS1ZVxZNakzGmDOuJJ8pTS7nhjwxasoI5MIPh2vd7rCF
	 PJoWeRHSAJHKZE6wo95t7wB2FaOfA6rBh2t+wctW7HAfoZzoxUwOpMxgHOgszKIl3XyRF
	 IowTZLVZibHjSPcjhUdygdcbNcm3UAjYceDsOXupVqpnJxoILWCG8Otxydsucv4xJHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946516;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=c3+kRK4jVF+ETFWmbppe7XlDMZkELitNES5kxerkRSA=;
	b=vvwClIEEdg7mjoOXZoIoFdFh6wurJGIuxpQVppNN/mG9MqfwJM4WrbQfVgaqucDEpEIU
	 BfM5hOeRvGcACM4Jd4VYd5vMOx83bAAszo1/jzqkMH8v3CaLYSljy6cGgIu8geOYbIMfY
	 V+oz6v0FgFyfGS5MCv8RSwpajCzJh0OwyuGiRhb1UHM41Q2O+qixYPxLEdejPHTourlq8
	 rbU1Y6DFKgA4hUezE0qkreZQQb9KjaZ5TWPx26YYuPexi1pUzf8WuVzvsQVjnjlMgIGAG
	 5WYE4vZHQJm5eHeNAuqL5u/tRCkjjpWAJ/qS3wxKyMqUPsxqjb72gWY6qZKNeDCbC3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XeOcPLxP;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F572606A325
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 23:48:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F572606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XeOcPLxP
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f0414c1062so402225ad.2
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 15:48:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796946516; x=1797551316; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=c3+kRK4jVF+ETFWmbppe7XlDMZkELitNES5kxerkRSA=;
        b=XeOcPLxPB31OqKPE6iEAp59r0pvQdjCh0ETmPCr34A6y02Fx4eoijrYKxOn/48JYM+
         Wp1szJck/FAqev15XYSLt1pIPoHzgRnRIiH+MTQvUA1kMnqyCwyg+v43g4xzT/34zR7y
         C27jCgKcPMt1q/6K7fgxQXchOoPrwIP6TxpbjWxD4ks6Ei5hPDl428cFMLh0hik5rkN+
         PNts8J2QukCzK7U0+tOU4cA/L9g4jAD3jqRMh3Ksha+G0TJ3wnGZsKLyIUKx1BHGaAtO
         gmJnQz7EJMaoe9hnyOtE0diUAefS54017dnagvSNweF5NzmfkD6ybdPn31Vor9zfunUt
         i5ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796946516; x=1797551316;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c3+kRK4jVF+ETFWmbppe7XlDMZkELitNES5kxerkRSA=;
        b=me6O/nzdrR3tEybZnRKAYrsHDoBUb8dNVXbuLKoJKq98TXJgECDTh32wG3RAqiAFmB
         swOJqemVvATC9atlIck0GZjkCFBFz8iB2oh2lhYijRnOi5fde5JaWPe1+wyVm51j/1o9
         LvRU7xlWwPfU0+8Fr9oaTmAvWFRuoM5CGcc219ah9+zxsmbWvtXlIvkvyGWc/JEo0AyG
         fVC5fK11RTyVWL6lpMGFqGKC0eWwfx8PSMM58aVvAqHF1L4WfHNX+Z9rbSb50BIGR+gu
         PTBSksnlTQS0gM+GFIjEn8r7K61z7qu6NZ0+B5R6uwm6unhexJ+SvwIL5LxqhwPW71xm
         2qmQ==
X-Gm-Message-State: AB4q+uEUbmsI94ZiNVVOvCfmH+/OCniy8HPJR7w6CfEoIBmQDyO9f1n4
	5TvnhWEBsXHVcwTxHZ970vBwDd6ueZKfpFJam+/2gHFRZA5Juw03a7xt
X-Gm-Gg: AZFdTZddqBpPgkDhcIfJgYZAo9KrxyEzzu6FNaZn0PG53odqOWP5oyTzjImInpyCkMh
	WoWH+9219nVjdLeNU9fqbYsnY4bnwRm4NQxdHP8SVw2b2dhbSiI5icFm3T3g4dhp9BUk+3teSbK
	sJnlRVYdKQk50ndgnvle9PaUKxhT6iqdRHvOE6FGBBvSvI8MP4FkhiI7UbS+PmP9JzRSSgukEOV
	pdkUBPY82HLrpYDJld9zBoEjHIoUOeZwxm60S9ldb4lx7bzJfbzSbIY0Q0ifZrqIuw7YRPr+epX
	U+ubiExWKFT0PZdtW/9dkU/HtrabCZuQ5xOLS16qZnjxJlRmahBevY4cMw/G/1tgs8NXsQiobOE
	CJgmp1MqvNmWG1R9on9ZqH32SrSGif1c/PqmR0y/k3zIJqQ+LxRmDn3CpEW8VOccyMVaTSHqo+D
	Ob6ReYYTaATUUYyXJczu6GT9gifNSUD/RffbAIrhpa7HcDAiFsKrC5iCAOy8qOUiBJDiIAC3XX3
	UGl0sdV/SFLgRi/qWl/wDEWJQlFDEIQxaoDYgmtprKY0Bdl31hX1duzcsDWtnvQyT1e9GwpV9bT
	SlyEL6yCpYmfJ/hHs+5VhUFmYlBMy/gmivFLE1oMqP9JQgZpBEoioSH1QqRRT5FeiEyBtQ7bNtD
	WDlmG+PrukJ6DZeagajN9iYjAyFS7rG4JGG/poj8=
X-Received: by 2002:a17:902:fd90:b0:2dd:ad73:5b68 with SMTP id d9443c01a7336-2f47bb20690mr7812255ad.24.1796946515819;
        Thu, 10 Dec 2026 15:48:35 -0800 (PST)
Received: from bogon ([43.128.120.24])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a44c6sm3031585ad.52.2026.12.10.15.48.28
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 15:48:34 -0800 (PST)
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
Subject: [PATCH net-next v2 6/8] xsk: group the members of xsk_buff_pool written by the zero-copy NAPI threads
Date: Fri, 11 Dec 2026 07:47:41 +0800
Message-ID: <20261210234743.71506-7-kerneljasonxing@gmail.com>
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

In zero-copy mode the NAPI threads write three members of the pool:
the Tx NAPI thread updates reclaim_descs and tx_zc_pending_descs in
xsk_tx_commit_batch() and xsk_tx_completed(), and both the Rx and the
Tx NAPI thread flip cached_need_wakeup through
xsk_{set,clear}_{rx,tx}_need_wakeup() at the end of every poll.

The group is called txrx rather than tx because of cached_need_wakeup:
on drivers with separate Rx and Tx NAPI instances, such as virtio_net,
the Rx poll dirties this line while the Tx poll reads reclaim_descs
from it.  The application also reads cached_need_wakeup from
sendmsg(), recvmsg() and poll().

Move them into a xsk_pool_write_txrx group on their own cacheline.

The group uses the _aligned() markers so that its end is padded and
the Rx members that follow start on a fresh line.

Signed-off-by: Jason Xing <kerneljasonxing@gmail.com>
Acked-by: Magnus Karlsson <magnus.karlsson@intel.com>
Reviewed-by: Björn Töpel <bjorn@kernel.org>
---
 include/net/xsk_buff_pool.h | 10 +++++++---
 net/xdp/xsk.c               |  8 ++++++++
 2 files changed, 15 insertions(+), 3 deletions(-)

diff --git a/include/net/xsk_buff_pool.h b/include/net/xsk_buff_pool.h
index 614e357ea670..a05ee71edb5d 100644
--- a/include/net/xsk_buff_pool.h
+++ b/include/net/xsk_buff_pool.h
@@ -92,6 +92,13 @@ struct xsk_buff_pool {
 	u32 frame_len;
 	__cacheline_group_end(xsk_pool_read_rx);
 
+	/* TXRX read-write hotpath cache line */
+	__cacheline_group_begin_aligned(xsk_pool_write_txrx);
+	u32 reclaim_descs;
+	u32 tx_zc_pending_descs;
+	u8 cached_need_wakeup;
+	__cacheline_group_end_aligned(xsk_pool_write_txrx);
+
 	/* Members written on the data path. */
 	/* Protects generic receive in shared and non-shared umem mode. */
 	spinlock_t rx_lock ____cacheline_aligned_in_smp;
@@ -99,9 +106,6 @@ struct xsk_buff_pool {
 	struct list_head xskb_list;
 	u32 free_list_cnt;
 	u32 free_heads_cnt;
-	u32 reclaim_descs;
-	u32 tx_zc_pending_descs;
-	u8 cached_need_wakeup;
 	/* Mutual exclusion of the completion ring in the SKB mode.
 	 * Protect: NAPI TX thread and sendmsg error paths in the SKB
 	 * destructor callback.
diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
index d942c9fb901c..5d67824d63b4 100644
--- a/net/xdp/xsk.c
+++ b/net/xdp/xsk.c
@@ -2291,6 +2291,14 @@ static void __init xsk_struct_check(void)
 	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_rx, chunk_shift);
 	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_rx, frame_len);
 	CACHELINE_ASSERT_GROUP_SIZE(struct xsk_buff_pool, xsk_pool_read_rx, 36);
+
+	/* TXRX read-write hotpath cache line */
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_write_txrx, reclaim_descs);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_write_txrx,
+				      tx_zc_pending_descs);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_write_txrx,
+				      cached_need_wakeup);
+	CACHELINE_ASSERT_GROUP_SIZE(struct xsk_buff_pool, xsk_pool_write_txrx, 16);
 }
 
 static int __init xsk_init(void)
-- 
2.43.7

