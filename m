Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807407;
	b=J3y0WRYMFh7KBdRUva2mjEAUj8mgP8tByKUgk047qhxYuPUDKByQ18qddcYTAFIsG3Jd
	 4QpRNRT2hOY2LACJLeSdfPYxI4YUdyLa0xUe3ela48guc+pYqkaxeDzCSmGEBUQXr2yyK
	 JYge/fy2IidEWUzbo+ur8ZhnsFPszM9PA4Y7gNrxHMVm2s68TGM20ynGtnBiyi09bxX4D
	 WI0u5jBaIb3nU8bbKnuuZC9JikjpRNZghZc1A5BgAaib/I6Skqv7hENG1+ZjEsYbCOXkW
	 nS/x6iIae65jZF3HJhFJarNZk6tgCth+SHMJtcUo5hrWv4E85QSiwG7uvRfkhynqZ5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807407;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AeRdhhb+F2KWZM8WGWoJ9U/aBLG55KVkgeyvHOQQw/E=;
	b=vjkDpbmjjIMHCZlf7km3ruUH9huw5B3Pw1yY5qdTf8JjFBF3T7ZZ2d271A2tllbLZ+pj
	 xNh7XKm8/cBu8Bt5R/Xc2hpMbgR9xq+jShuf5Hglo+sR4j9rCPc2YjXag1wFEqQUIMGDP
	 fqZSHc1wueO1qFqqHmOqhoweP7zyXPM0FFWbKJTRNTTyH4/qDAMQ2+4G+PuYxF25uecWP
	 uSW9hhr8CP5aMHRd0sWkBJiW9BYdafnx8z1dTguRNu1szJPiK2N/3+jJta/qn/h4gM3b9
	 T6RmgXF3vYv3rPCuUGabXljWi8jEHZa7xx3y1gCEobVA7Di5Q8WfkZTcFrY1CJLZVOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WHhzcBVt;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F666606A334
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 09:10:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F666606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WHhzcBVt
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-3874cf7625cso944438eec.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 01:10:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796807406; x=1797412206; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AeRdhhb+F2KWZM8WGWoJ9U/aBLG55KVkgeyvHOQQw/E=;
        b=WHhzcBVtPRTFTxMhbJhLFkZqdjtKchV4XdgG3TCx7fY14QZX4QISRlsjlduod0tTr4
         LXh6P9aZtwB7ndeqj6lfZJ05bQ5KT6dZlP9JvoZPNcQqYlI6MOXH4F/Dl2H6q1Xb91Kf
         na6et2dOcmtkMKhXM2C6NjwobMoPd8CbeY/o+bipGnyfXJYhmQEmZjg4Ea0oj8XMfhf6
         H2kz9y/lKLBf7uHHc5N3s2B0pOydh5GiUm1Xziw1kKnn823lJdGE3EUTKY+vOORSldFL
         9TmVnaqswDCMEZvr3t1fsN8IZuWRTem0MiLilvUBqDCb5ZawX/eN627uSj9jKtfEiDfY
         4dRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796807407; x=1797412207;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AeRdhhb+F2KWZM8WGWoJ9U/aBLG55KVkgeyvHOQQw/E=;
        b=lxhh/NUgx54plC4eDUmaQ0zN/ES1ROTHkV3dDlRs5F9a5eRiN3bGn+P+ctX5Ao6lkC
         K1SO3AToZyJ/I++QT3iTspOJQ4BojNw9E7VjbOim50a6QSPiouG0kdhv0v8geKNNNNY2
         cHMqgbZ/zcAI6MOq5tglHFeVt13D33JCC4yzbvlP0TxaU562I53oZfu7lm5GW5A83DUs
         ZqCatzP86wcWaoTjUF3WAT7sFIXStxPgo0O1RAhNEQFjk2iyYiZaEDvQbtZaRHSyScWn
         Y/0s3wrf6THYKaxZnFg3zL454QEnXsv9cISV2CUETLUW2MnziH62/aoXLMITG/XQyfpk
         2I/w==
X-Gm-Message-State: AB4q+uElqK/lk7PuVq5YtA5JSuV4puS4NkkN1T/M7akj/emEMEjmNbi0
	SVHBpo4hXuQ+ZOfvNWWbSwVdg8pDipXMQmU6Yg816gwR0w+dfx9XTaJj
X-Gm-Gg: AZFdTZftjnh1Zva6xEyva9CIGcFXHGHQHkgIYT4bG126M9vTdq4BRc+5QcI7NOgQhe2
	AxyIT7x1y3TgYgzLrKw1NrH6qEYV9jIwXShFPHN97QNkWyXhZ4C86EOQIMfTJNLmolQOv2/4i8g
	LvmA+QQWX22id5fWkxsLrP8dr4nOb+ccFFvMxy4VAgVeNYFUTPMtL6O3XFyMp6BAnUUGvhdHUfI
	uz+vhVx5iU6EkTCF+TacB11jnfHBQ1b8uw4+Ooe+LVjpxKwxkfnnaNMcKSldQK1wI+aOxSIKUgD
	ZHy8yos9xyY+UM37eE+o5aF8DPp0JOhK+5vPf5ZcvXjfz8vSuhn2p9QQJ/Ec+ptCUK8s7k+WXs6
	EiQ1weEEG10+WnFqAea99cYNBKkSxTjUPMK0BO6go4z499gYQsUFh7pt+uAiVc8LnLjYZ+VVLoe
	hxiCqC3hpNRkR6gE+wS11aWvyTXhyZJaXS6HK75V8r03DB2TwPYEJCmWalz06Xz9KmUdSdA9dpD
	worApYQ7waVsMkJEhY57WMSi53sjPF4OGPNwZ+q4eqYSUB5QjeCxlrpCcR1k1FMdFOAgdxi5s3U
	zM3q1bXs8pn7DtZ/9TldS/wfsKkMt4s9BEYhtVk+2fbgDbfONpNjMaWyuwDZriPdzvrmGfmVJLP
	fdNYJ/m7hJRrQxiJB/rUp3HfPt4AStCpuKfROHqAto2bgYralxdadGwWNv/tVTXvEvyBMFgoJYQ
	==
X-Received: by 2002:a05:7300:8416:b0:387:490c:a366 with SMTP id 5a478bee46e88-389bc5edb7fmr2125864eec.41.1796807406313;
        Wed, 09 Dec 2026 01:10:06 -0800 (PST)
Received: from localhost.localdomain ([38.114.108.154])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befe690csm5812060eec.28.2026.12.09.01.10.02
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 01:10:05 -0800 (PST)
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
Subject: [PATCH net-next 6/8] xsk: group the members of xsk_buff_pool written by the zero-copy NAPI threads
Date: Wed,  9 Dec 2026 17:09:31 +0800
Message-ID: <20261209090933.58563-7-kerneljasonxing@gmail.com>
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

