Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797560235;
	b=CRJ2QNvxWOMF0aZTaf+UPDUeVKGWwgxg773yfZluWEoqvD3dkdIXOKoQFvrVqzTUT5h3
	 iI0bNaOjLZcZvenvz8kprO4OmzBZ38kSJSau9dS2B4Jmee8dQdl5a06Ne3qfAJsBst/Qs
	 wdikVYZKJ+MGRzSb18sxc5YAGcIBU5pdFfu0+XXjJ2H/7kWE0UAmJs6dC1mTAHeRLbGMs
	 2Xs9yYS605ENFsmIPY2wNNlB+HD6BFWYlb7WdY+DMdr0KPq3mJRfZINb1VLv2DSqiWcvE
	 KQWG4hPF5AVwVtE/kQreLzyqgFQD+96lhbrSeoO3Y368Oed5KXIBLe5wG0AtAi2xOjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797560235;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=7fBekO4cJzxswXYrD/9Fz3r2MPFjyPsg5BluKGIKibA=;
	b=dk8nfFYinuNe2S5RPh/S3bidum2NNvweiY9IFRsf7rHqv950Lml+ZfU0EWBoinjVBAB5
	 fzLQQpuFRkkzbg18uD+KbehM+Y/i7YmSsUxECg0bk457A5fA2LtKMvMAAAGtfYzfdTmOb
	 YnAg0RpWZhFkYr5uTseiBAiuqyq7XM85+rpIn3vmHmqFjkoLIgg7lQDpqi/cT0ZDstpDj
	 n1U6aM6i8hM4zQoLdHp97b6/c9ValW+CKJqdRWqbK7v5ulD7s5GN93ql0t7qWdaa/jWSU
	 ncvhkDkJoJF9uGFajyUmp1+O4KiD+tZ3BO8mpuMhvQypyoxqWUW2sQtyRkypehCs4ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fGBUo20X;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67395606A337
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 02:17:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67395606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fGBUo20X
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1aefd1bf74aso131517c88.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 18:17:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797560234; x=1798165034; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7fBekO4cJzxswXYrD/9Fz3r2MPFjyPsg5BluKGIKibA=;
        b=fGBUo20X/cZ9TaV2HPMn22rJPgWNxc8Xxo78rdhZVTFJRtnmFb9RHVkg03MF/ijgD8
         5VtYEq+xYI9tXUhtSvwOsqPW+0JBIPaCBopaOuAdvi/JEjCSuJbnsIcrvR4NleHNys9I
         b3ja2TqjTaPKJLDlMliNStdHi4WL+q0CZqpHGLJzQgV5tjtKd16JT/io39wHimkWuWM2
         QpDN1uXholxr6+NMNzt56cKQUXVYHG4JoSFHpexQB50bN/8YZ5JQBg3FomleNuriQp9B
         M7IiCqiB63IvgS6ADvF8sc3Sd2gHiul1XLtvPbM2YT3G6I2zC8MTDBlNPS8LqBy8/Ceu
         Ee5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797560234; x=1798165034;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7fBekO4cJzxswXYrD/9Fz3r2MPFjyPsg5BluKGIKibA=;
        b=UE1KKZ6Ay/rI1LvCqfX5cJc36rPTLOOOVztmjee6fiS0TCrBZH+Su778ueC3MHIhli
         fKJE4KkFY1CEWbUVj+C+WZHuGLA5RXH8sW2yVUZOO4wDXuEsRx/+UX5pToA10VfljYa1
         L8trvnJBjMCH/mMvvFC4rHef10jR/vaAqFeI8wB3UllBm9DOPvDje4KF9+uUkIrSY6gg
         RKO7tUCh2TqzVAodp6kS0zf11yrHrcCJGr+Yx7Qbbu2z/FnvccvIN/tsostHHXLqP+20
         aqgxj0L1OltVxdhVezEds5ba1CyRfV0c8iYueUGCS2w8n6/4DWTU7GMRlcRGOVha+z8w
         R+LQ==
X-Gm-Message-State: AB4q+uEg5CHtPtIQTcPSjK1Qojgzs/XcKZOeRDxiPgja9lTXX9g8b3Pd
	U1OYZwAEcnb3EZy1lF1Kvp4d/BUmz74W8h5fmDab/ohILZ7yfpBg0k2Q
X-Gm-Gg: AZFdTZdd/jImMm9x0qC957picgXmDvKpYIH5Ah10TaUOmutOsqmHCROFIJVmUtzWYqk
	y8W6nt74xePjs1LIL89nOMFHio19XNVaCrk5J1bxb07pPbyZTXEE6bu7AfdPEQl8ih7BRAJ0/7Y
	H4KV/zGrZTYfiJ3bw4ESA5tVJG39E/5k7Mx84SPuzpTKLUN/9lNtvYStg5y3L3IkINFeyZjYuRE
	G8aaeNCmAXlwIIVFywYWm0WQE7rtT3JDBSqGP6Z0ljtqb1BhHCq3PIZlqNcgkyjAeZDey5C6hti
	blV/Fo6a2JAUf+yh2w7rf2PC+iTEBqxG0znNw+z+FwouLBJtC1pYUS5Hir2nHZUBmuGLWBNbdb8
	RByvlQzeJBPrjhiP900FmVnU/uHrgBQtW4hj4a76J0IlyAgNE8y/7LwVPyM8Pph6iRoPn7Bh6dq
	UkEZrGh2d5FHEAuub0iwOhZFMelt9bRHQBVQQ6HVcR0gV79urvY/Pr1dLXr3H8bwgfEanNPK0gr
	E65j6tPfczUD14qcc56eiQIUsvzGSdGhAMuW7deNcB51P+GtDkg1KADmSeJeztEB+cZbFBQM3Ka
	tsdQjudJAcVpj9eXxjUlrO6BFOzWBZvzQGfMTPeibQVvxOhwvnIj+JRBcQpT0LZAS+NXEv8JMaz
	S7ImNCn7Tq23AJMzx5Sj1lGoXZ5TMuz1Chx3ZQ2FM3R+QLQEUs4PqhFwNDZuvbJhoAm7aD2qewB
	03IOyh69UEizJYvDxb3Q==
X-Received: by 2002:a05:701a:cca2:20b0:1b7:7a07:a1d0 with SMTP id a92af1059eb24-1bc0b48208amr3643978c88.15.1797560234419;
        Thu, 17 Dec 2026 18:17:14 -0800 (PST)
Received: from localhost.localdomain ([38.114.108.154])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b86sm21298690c88.3.2026.12.17.18.17.11
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 18:17:14 -0800 (PST)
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
Subject: [PATCH net-next v3 6/8] xsk: group the members of xsk_buff_pool written by the zero-copy NAPI threads
Date: Fri, 18 Dec 2026 10:16:43 +0800
Message-ID: <20261218021645.7963-7-kerneljasonxing@gmail.com>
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

In zero-copy mode the NAPI threads write four members of the pool:
the Tx NAPI thread updates reclaim_descs and tx_zc_pending_descs in
xsk_tx_commit_batch() and xsk_tx_completed(), and the Rx and Tx NAPI
threads update cached_rx_need_wakeup and cached_tx_need_wakeup through
xsk_{set,clear}_{rx,tx}_need_wakeup() at the end of every poll.

The group is called txrx rather than tx because of
cached_rx_need_wakeup: on drivers with separate Rx and Tx NAPI
instances, such as virtio_net, the Rx poll dirties this line while the
Tx poll reads reclaim_descs from it.  The application also reads
cached_{rx,tx}_need_wakeup from sendmsg(), recvmsg() and poll().

Move them into a xsk_pool_write_txrx group on their own cacheline.

The group uses the _aligned() markers so that its end is padded and
the Rx members that follow start on a fresh line.

Signed-off-by: Jason Xing <kerneljasonxing@gmail.com>
Acked-by: Magnus Karlsson <magnus.karlsson@intel.com>
Reviewed-by: Björn Töpel <bjorn@kernel.org>
---
 include/net/xsk_buff_pool.h | 12 ++++++++----
 net/xdp/xsk.c               | 10 ++++++++++
 2 files changed, 18 insertions(+), 4 deletions(-)

diff --git a/include/net/xsk_buff_pool.h b/include/net/xsk_buff_pool.h
index 2d1b39203932..e393ec631bb8 100644
--- a/include/net/xsk_buff_pool.h
+++ b/include/net/xsk_buff_pool.h
@@ -92,6 +92,14 @@ struct xsk_buff_pool {
 	u32 frame_len;
 	__cacheline_group_end(xsk_pool_read_rx);
 
+	/* TXRX read-write hotpath cache line */
+	__cacheline_group_begin_aligned(xsk_pool_write_txrx);
+	u32 reclaim_descs;
+	u32 tx_zc_pending_descs;
+	u8 cached_rx_need_wakeup;
+	u8 cached_tx_need_wakeup;
+	__cacheline_group_end_aligned(xsk_pool_write_txrx);
+
 	/* Members written on the data path. */
 	/* Protects generic receive in shared and non-shared umem mode. */
 	spinlock_t rx_lock ____cacheline_aligned_in_smp;
@@ -99,10 +107,6 @@ struct xsk_buff_pool {
 	struct list_head xskb_list;
 	u32 free_list_cnt;
 	u32 free_heads_cnt;
-	u32 reclaim_descs;
-	u32 tx_zc_pending_descs;
-	u8 cached_rx_need_wakeup;
-	u8 cached_tx_need_wakeup;
 	/* Mutual exclusion of the completion ring in the SKB mode.
 	 * Protect: NAPI TX thread and sendmsg error paths in the SKB
 	 * destructor callback.
diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
index fc1e9883f7e2..f5497e1e934b 100644
--- a/net/xdp/xsk.c
+++ b/net/xdp/xsk.c
@@ -2365,6 +2365,16 @@ static void __init xsk_struct_check(void)
 	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_rx, chunk_shift);
 	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_rx, frame_len);
 	CACHELINE_ASSERT_GROUP_SIZE(struct xsk_buff_pool, xsk_pool_read_rx, 36);
+
+	/* TXRX read-write hotpath cache line */
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_write_txrx, reclaim_descs);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_write_txrx,
+				      tx_zc_pending_descs);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_write_txrx,
+				      cached_rx_need_wakeup);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_write_txrx,
+				      cached_tx_need_wakeup);
+	CACHELINE_ASSERT_GROUP_SIZE(struct xsk_buff_pool, xsk_pool_write_txrx, 16);
 }
 
 static int __init xsk_init(void)
-- 
2.43.7

