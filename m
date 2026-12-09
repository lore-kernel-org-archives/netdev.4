Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807403;
	b=S2OU4jJ0Gf6m3c5yIVw10PIr0i0faGmIM/+JyGcJbxLtnVGcX0Joe4v6+aZN1AN+NnT5
	 BeBQrT0lfIvhLGSk/XKlhZgi3sFPuaANtU5uY3a6/KUm3P217Na0nCyYRODles+yWtTzX
	 OcSCtHmMdjZPJ7GvarBVTC8NV0tLuv4qicm7GLznfjU0abiIrfK6fN80D2+E6E5YYhCfl
	 3EjCQ3DR4S0mBEaJ2fMZEyuKYOStPLujN1EOFp9AA32ploCbHce0Lzaah93mufxVeQ9hn
	 3mw49oGHr9valwYP0ehHjpn56F4bncecJ2woKiXmInwonAHJDxeuwF9HlXh9dNqDDqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XGRKmBcvfak586ggXgNAhBQIfyjE0RCUYuNF9SEJ4yE=;
	b=zo2s92bdBtmEModtVIHduG1P80kBztji3GLjbQFjsEVF0PBCcq1BNd6hSFG3UiDwRCkA
	 n0JMZw9WU76jDrnSZuNpzUvOeTDKmx0aDSf0+pA2h3x/nCXb2K22jR4E2xpwnxrN1HBjA
	 8bo8WEHEPRxLi1ikIfner/ldy/2t4Q1uZmL11z9G1rbGKuAHTWjGBLMsB6h6nz1dHT6yb
	 LsXs0+h2uBsuMEZEI31E4kswL7QcGZjjmjww74gHpV4xPp3cIzxYWpZREC/x68CpHFNg6
	 wwGl1eQovuvabGepyEsych2BTKbYMxRrRCrJI1gPHQHdfbXQsL40ksudV6ubXFaU+jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ne9FBdEG;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FA2C606A334
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 09:10:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FA2C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ne9FBdEG
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so940325c88.1
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 01:10:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796807402; x=1797412202; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XGRKmBcvfak586ggXgNAhBQIfyjE0RCUYuNF9SEJ4yE=;
        b=Ne9FBdEGdBPVXkMtRl5Y3yL8ZJfxHthDR7bFUQRycSW9Qk929VA5pIPLlv+LOxJc3M
         a3oJWvi5HK5l7ILcDxUr5fJFuJwr6SUzJ4+9h/Xgkeeis1QxfG4LnvwVf/g8k1+P4mnh
         YMukvpz9UVJnVXAbeq4C2xcAC+oFEmBHzjY/LXT7nl4jO7G1ClEqNlUnCI7EzmwF0pzg
         j0AxtbfbTN4JrJMeKAzyIip1dMOd6RFu3m17V9OlrRCBudfLVKxCFHoC7TJEZbsvAUjP
         0rbor4wQ4QQ1APg8mzu89nRW7gYlym5m7gDFi4TdN9kROmf0+HI4roZdivFnSmW9fWb4
         SVjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796807402; x=1797412202;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XGRKmBcvfak586ggXgNAhBQIfyjE0RCUYuNF9SEJ4yE=;
        b=EvmeaRZ40/nXuNuLFUPkjkmaOlIFGS8BLBdT8iUcPXwnz5D7vh4ka5l8qUm3FKo4jU
         WDA+iA3b8TanlhR1yEexWp9MPRpdNb9waUHFy6OLjpjzjOAXJhGu9BSgBLV/JDh6bFMB
         D9SpIL487Ux990tF6PH+mDdjVIAlZzlGFg3x3A+gWbqRmhD803XgtBh3nAgGbV3TdxvL
         If+Dn48WtAyngxS5R2VlvsPpevmbAL3pwfQlDhHSjcInB6J6l4aGdTbldHE/yyVkR5pq
         GCWTGqqHZRxwc9JgYt0hEbFOknceSaMHxItJv/Q5gat4d3BvIMTqISndvyHdehciKYHu
         EpRw==
X-Gm-Message-State: AB4q+uHn42uK0Pdr1WbuD+M6v76o+eaXqXUFwEjSIv1boRtFPZHGEYU+
	yMaKdLp7xMEiuvUoryiO7Vu1+BZj2jhabFE89q8U8f7OiMjjhcdSjfwe
X-Gm-Gg: AZFdTZe1wcMrry50Yju9ZvuPojqxNgCzGaQACdEMpF3PRduclnNW4hxJDYulvvDtc0I
	1KhahnaAYW6qWhzKNX1YRNgwAJIhPUbRASow10zjogR8D4Z2aXBo9B1TdZCd99sxZX0DWw120F1
	1nVz0yEBGfMfp6Ii2vnA85OSpfJeEV6bct14F1nsuY4FiIBZcgRY1V6qq3FP3pO2bEfokdc3uLb
	QEJ7/r+F9lX31AKtdcsc9mO/IpWsyrI7WBx47jFWKhEdCvNMKbRmIWv4VEvCPy88L8NNWtKd7XQ
	3JkQ1LIgO/ZV0klFmznmfR3vXrKlCUgZ313er7oKSLOZK5Fne8df5GjYefOcR7Bo3BBFUhAFFYU
	qKC9X3i9X7OKlXgZqAyuwHcuZO68JACANLTpTZh2y9uRgwqD0BTPASZiMdiajf49hp4QSYsOiqN
	OtsFlP5rtjNw+390IfKM10PRYsuaYruIdoUAddksYK9+D911K1do5pr0GB+3IHIuCRKl9zqJ+vO
	xEQ47q0m0E0cZ+u0V1Y6PKCJZBfc5m9eek6jfLeEQvGcBEMUwrRsD7fMZrfBaXYB0Xk+9JYPmNe
	sRaGNJDnduEXSFL/jnVHzmdbX5blLnrYwGSoc8Gdko5gS+Ai7iVgzcLjsjEuMLJ9WFOY5r+T7S5
	1+wCDEX4l2IG8jvE78H60d4hwpZnCS+FJ74PaGC+F1mGBeOgUuZ1gzguW6qrlvL2fTNBUbI5rQA
	==
X-Received: by 2002:a05:693c:69dc:b0:386:a70b:75dc with SMTP id 5a478bee46e88-389bc54f4abmr2113251eec.11.1796807402411;
        Wed, 09 Dec 2026 01:10:02 -0800 (PST)
Received: from localhost.localdomain ([38.114.108.154])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befe690csm5812060eec.28.2026.12.09.01.09.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 01:10:01 -0800 (PST)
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
Subject: [PATCH net-next 5/8] xsk: group the Rx read-mostly members of xsk_buff_pool
Date: Wed,  9 Dec 2026 17:09:30 +0800
Message-ID: <20261209090933.58563-6-kerneljasonxing@gmail.com>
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

Collect the members that only the Rx path reads into a xsk_pool_read_rx
group:

  - fq, heads, chunk_mask and chunk_shift are read by xp_alloc() and
    xp_alloc_batch() for every buffer handed to the driver, chunk_mask
    through xp_aligned_extract_addr(),
  - headroom is read by the same allocation path, by xp_get_handle()
    for every received buffer and by __xsk_pool_get_rx_frame_size()
    in xsk_rcv_check(),
  - frame_len is read by xp_dma_sync_for_cpu() and
    xp_dma_sync_for_device().

All of them are set up by xp_create_and_assign_umem() or
xp_assign_dev() on bind and never written afterwards.

Signed-off-by: Jason Xing <kerneljasonxing@gmail.com>
---
 include/net/xsk_buff_pool.h | 17 +++++++++++------
 net/xdp/xsk.c               |  9 +++++++++
 2 files changed, 20 insertions(+), 6 deletions(-)

diff --git a/include/net/xsk_buff_pool.h b/include/net/xsk_buff_pool.h
index a1a3ed23b4ee..614e357ea670 100644
--- a/include/net/xsk_buff_pool.h
+++ b/include/net/xsk_buff_pool.h
@@ -82,18 +82,23 @@ struct xsk_buff_pool {
 	struct list_head xsk_tx_list;
 	__cacheline_group_end(xsk_pool_read_tx);
 
+	/* RX read-mostly hotpath cache lines */
+	__cacheline_group_begin(xsk_pool_read_rx);
 	struct xsk_queue *fq;
-	/* Protects generic receive in shared and non-shared umem mode. */
-	spinlock_t rx_lock;
-	struct list_head free_list;
-	struct list_head xskb_list;
 	struct xdp_buff_xsk *heads;
 	u64 chunk_mask;
-	u32 free_list_cnt;
-	u32 free_heads_cnt;
 	u32 headroom;
 	u32 chunk_shift;
 	u32 frame_len;
+	__cacheline_group_end(xsk_pool_read_rx);
+
+	/* Members written on the data path. */
+	/* Protects generic receive in shared and non-shared umem mode. */
+	spinlock_t rx_lock ____cacheline_aligned_in_smp;
+	struct list_head free_list;
+	struct list_head xskb_list;
+	u32 free_list_cnt;
+	u32 free_heads_cnt;
 	u32 reclaim_descs;
 	u32 tx_zc_pending_descs;
 	u8 cached_need_wakeup;
diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
index cf4b2e34e50d..d942c9fb901c 100644
--- a/net/xdp/xsk.c
+++ b/net/xdp/xsk.c
@@ -2282,6 +2282,15 @@ static void __init xsk_struct_check(void)
 	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_tx, tx_descs);
 	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_tx, xsk_tx_list);
 	CACHELINE_ASSERT_GROUP_SIZE(struct xsk_buff_pool, xsk_pool_read_tx, 42);
+
+	/* RX read-mostly hotpath cache lines */
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_rx, fq);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_rx, heads);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_rx, chunk_mask);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_rx, headroom);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_rx, chunk_shift);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_rx, frame_len);
+	CACHELINE_ASSERT_GROUP_SIZE(struct xsk_buff_pool, xsk_pool_read_rx, 36);
 }
 
 static int __init xsk_init(void)
-- 
2.43.7

