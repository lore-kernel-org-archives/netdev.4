Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946496;
	b=JNXZGDpLgXuwDRZwVSM6pVacjIgf2B+Ke9cV8bQfwyXIK3y+q1Kt8ea4NDr32oxwaKFB
	 JT/vuIZSrLTSvSNaI+efIOoN1RFhLprtfqIepUPzWN72jor0wg/3nzP6GctgmLRdSTxrM
	 3iU8mfcS+AWiOEsfH1NyWsKhkyrl5/bAnQEKspbdXdVLOD8ynmF/iOcVRlR7/1ZYR/xRi
	 7S1lBhSFtSjjP2MtZTI6cqZvLYGLtlDrIT8397H3GinbyCFb995LidqXlK0uBadIXwmpW
	 Vgz48JRiMrS6bvfZmIKBoNHWQ797MyAwojr8KqQkrF5gL6y4IFAZ+6ojn1VAXWJIp3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946496;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=Cz2BcKtkU5E6MylAVEZiENgL9tfjjcku8VDNJIPKVBY=;
	b=PzPJnZ3gS0Suic55XsPYMJMaRXOcqqfzbAj3IJHw9cQNn+TGpX1co+AIPaoTK1/poSNT
	 KY03cYf3dBwCzDzAG1xuhyfD1ZeEsELad1UeH2J1CwST+34D9IfBhpVKeqlRLubNefhDk
	 sl+rbnOGOTnsxs0JuAYjz4iI8GYcUX5KaEZUwTxGpR3imw/rFgss4j3jMdPI+TignKtvF
	 7kbfokJ/Jwsei+dc5QBim7wG1fw4N/5T9ZPelcGPide7m/797SakYCusTr/2U+GXjMuOM
	 pvQX5HFlyqk+z8IC8KBWTWOb1n0CtuleNeoPObYT6YGmSjaHgUbUYArrBgiTSZ34QGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=atSmUKPq;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76907606A31D
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 23:48:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76907606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=atSmUKPq
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f47a86637fso1350395ad.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 15:48:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796946496; x=1797551296; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Cz2BcKtkU5E6MylAVEZiENgL9tfjjcku8VDNJIPKVBY=;
        b=atSmUKPqwTAAW886/TRm6rXegMtdjzzsKZMF7EulM44ltAvevkXDNqbWaqSwWBasFs
         dLEzNpQPt0ZJypwQJtsbJgVbKanGQbK9Rsmfau46anxaCwxDGHM+263uiCDR9Ut2GIrx
         z0s3SE842H7plMaI702bf762BUkWHdhHPLKtGhFwrSjIetD57A9PdcfOtDU8q+ccAQAD
         HgDBXzUqd7OLoWnIxd0l2ZA6pipejdA5hxpmon86xSfGtnO3/Vc90FYz8w7s4CRfqGMq
         0J1Dd9YAKDZhhT/2g3a0w9CihZScztM4bU8Ezkr+Loiq5u7rXuiSS2SzjnEZuoHn+X13
         Q5sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796946496; x=1797551296;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Cz2BcKtkU5E6MylAVEZiENgL9tfjjcku8VDNJIPKVBY=;
        b=fvLk+wIpvYSam1e8ZC6zFAdcRSXoSdVjlpfGRb0ejXx1GZjeUD/nraDHHVvvRVT7zx
         +BVSs4vAdHAbaZ5R+QDw9zCKGjho6esNqk/b+QD9n1/Qb6BrDKlIFbzzEeXfolxwjFsK
         KWQHr/X7WXrKSWVIiGD1XOrclMrPAEBQdrclGuAUwgwxUA1EjomVr83w72xXULILfsfI
         hnXM+4qbR8ZzOmC7rvoTqnKVNPbQHPbvxCqyrZgvFwcE5ev+DKlMon+SwfTVKuAeJKsX
         wQNPOJL5Bu+I6GRdGXrOuZAziMEhXGBbRMjzkGGCjfAY57tFL9o8vZi7mVFY8A303pQ7
         0pRQ==
X-Gm-Message-State: AB4q+uGLTSXGV+nc3y7CTQz/eW6Bl9BscMF4o6Zmk5kWlodCSDeE7OzM
	Bcs4CgxEX+9qsPr0JUDEoJC7HxhQ0tSboiyADF+Ol3WMLjhs5fYwQbsw
X-Gm-Gg: AZFdTZcUBLmh18+bkA8KW5xLbill4dtfCZyqs7/fRGvMNSfyLVEih2tBFIYW95wXbRF
	mDmiGzFAn1oQlNoqdl9WOvMekXAGqrGABr99SwzIxbatUj79Tr5yMDSK1abVM8QpR7ErSzrNZft
	7LbAeE02daie5vLn4Tj81JY90uG8cucxMRwL3+jQWDG9JLXQxHyhc95w+GBWj1FgHgIQ39rFaAA
	KHujUnTBxkRtctgkn7w5x5EAlGzEi6yEv5k10zUbMJA380WaVzjbDZV9iS24S7htpmEqYF5Tjne
	QPpmfzu/iaSpu71f+gN3Kn6KzHe4sFtt0RxU9MX5YZR5cjJGf3fpTHGYDUvmCYgJFlLKiA1qUDt
	1shW4429jtUhcLXVBz8/hbXczGL6Q3ue0ek4QJ3QlCCPbAu7qNx+gRTz7MGwFc9N4dQpS7trZzT
	PUz0XAWKMsypU0V/41SOmPyKCA7JYj+VP3lK3hQe22Pk/uX75H6s4+U2c7FEo59rdVcq8nzlaiq
	6XfZhrc4Pkip3P1n/1h8Q+BglTcN7wzWqdnIXjouYI2sAaLrhw65vH9DDIzjO/ka/gHqA1/8A9u
	bTIjt76mVwdiruStXl4UfUqkOV3aBLI2cplZzZI/PzDqwFmKz+iJo5kxZW96hro1ZXtH1KFs6Ne
	mfef1FDJJeibXPU9gc8xMvYMmNFD6BwH+MBi8yQD7KohvfG464YqmPyGeU6x3
X-Received: by 2002:a17:902:cf4a:b0:2f0:f6a2:213c with SMTP id d9443c01a7336-2f47b59a51dmr9150325ad.8.1796946495835;
        Thu, 10 Dec 2026 15:48:15 -0800 (PST)
Received: from bogon ([43.128.120.24])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a44c6sm3031585ad.52.2026.12.10.15.48.09
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 15:48:15 -0800 (PST)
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
Subject: [PATCH net-next v2 3/8] xsk: group the read-mostly members shared by Tx and Rx in xsk_buff_pool
Date: Fri, 11 Dec 2026 07:47:38 +0800
Message-ID: <20261210234743.71506-4-kerneljasonxing@gmail.com>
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

The data path section of struct xsk_buff_pool mixes members that are
only read per packet with members that are written per packet, so a
CPU that merely needs the pool geometry shares cachelines with the
counters and locks that other CPUs keep dirtying.

Start sorting the read-mostly members by the code path that reads
them. This patch collects the members that both the Tx and the Rx
path read into a xsk_pool_read_txrx group:

  - addrs, addrs_cnt, chunk_size and unaligned are read by
    xp_validate_desc() and xp_raw_get_data() on Tx and by xp_alloc()
    and xp_get_handle() on Rx,
  - dma_pages is read by xp_raw_get_dma() on Tx and by
    xp_alloc_batch() on Rx,
  - dev is checked by xp_alloc() on Rx and by
    xsk_buff_raw_dma_sync_for_device() on Tx,
  - umem is read by xsk_build_skb_zerocopy() on Tx and, together with
    dev, by xsk_pool_get_rx_frame_size() which virtio_net calls for
    every received buffer,
  - uses_need_wakeup is read by the drivers at the end of every NAPI
    poll in both directions.

Add xsk_struct_check() with CACHELINE_ASSERT_GROUP_MEMBER() and
CACHELINE_ASSERT_GROUP_SIZE() so that the layout is verified at build
time.

The remaining data path members are left in place and sorted by the
following patches.

Signed-off-by: Jason Xing <kerneljasonxing@gmail.com>
Acked-by: Magnus Karlsson <magnus.karlsson@intel.com>
Reviewed-by: Björn Töpel <bjorn@kernel.org>
---
 include/net/xsk_buff_pool.h | 30 +++++++++++++++++-------------
 net/xdp/xsk.c               | 16 ++++++++++++++++
 2 files changed, 33 insertions(+), 13 deletions(-)

diff --git a/include/net/xsk_buff_pool.h b/include/net/xsk_buff_pool.h
index c5fccc8fc222..3e836b608e20 100644
--- a/include/net/xsk_buff_pool.h
+++ b/include/net/xsk_buff_pool.h
@@ -6,6 +6,7 @@
 
 #include <linux/if_xdp.h>
 #include <linux/types.h>
+#include <linux/cache.h>
 #include <linux/dma-mapping.h>
 #include <linux/bpf.h>
 #include <net/xdp.h>
@@ -55,28 +56,34 @@ struct xsk_buff_pool {
 	u32 dma_pages_cnt;
 	u16 queue_id;
 
-	/* Data path members as close to free_heads at the end as possible. */
-	struct xsk_queue *fq ____cacheline_aligned_in_smp;
-	struct xsk_queue *cq;
+	/* TXRX read-mostly hotpath cache lines */
+	__cacheline_group_begin_aligned(xsk_pool_read_txrx);
 	struct device *dev;
-	struct list_head xsk_tx_list;
+	void *addrs;
+	/* For performance reasons, each buff pool has its own array of dma_pages
+	 * even when they are identical.
+	 */
+	dma_addr_t *dma_pages;
 	struct xdp_umem *umem;
+	u64 addrs_cnt;
+	u32 chunk_size;
+	bool unaligned;
+	bool uses_need_wakeup;
+	__cacheline_group_end(xsk_pool_read_txrx);
+
+	struct xsk_queue *fq;
+	struct xsk_queue *cq;
+	struct list_head xsk_tx_list;
 	/* Protects generic receive in shared and non-shared umem mode. */
 	spinlock_t rx_lock;
 	struct list_head free_list;
 	struct list_head xskb_list;
-	/* For performance reasons, each buff pool has its own array of dma_pages
-	 * even when they are identical.
-	 */
-	dma_addr_t *dma_pages;
 	struct xdp_buff_xsk *heads;
 	struct xdp_desc *tx_descs;
 	u64 chunk_mask;
-	u64 addrs_cnt;
 	u32 free_list_cnt;
 	u32 free_heads_cnt;
 	u32 headroom;
-	u32 chunk_size;
 	u32 chunk_shift;
 	u32 frame_len;
 	u32 tx_descs_nentries;
@@ -85,10 +92,7 @@ struct xsk_buff_pool {
 	u32 xdp_zc_max_segs;
 	u8 tx_metadata_len; /* inherited from umem */
 	u8 cached_need_wakeup;
-	bool uses_need_wakeup;
-	bool unaligned;
 	bool tx_sw_csum;
-	void *addrs;
 	/* Mutual exclusion of the completion ring in the SKB mode.
 	 * Protect: NAPI TX thread and sendmsg error paths in the SKB
 	 * destructor callback.
diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
index 48a835e53518..b6eae5d912ae 100644
--- a/net/xdp/xsk.c
+++ b/net/xdp/xsk.c
@@ -2260,10 +2260,26 @@ static struct pernet_operations xsk_net_ops = {
 	.exit = xsk_net_exit,
 };
 
+static void __init xsk_struct_check(void)
+{
+	/* TXRX read-mostly hotpath cache lines */
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_txrx, dev);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_txrx, addrs);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_txrx, dma_pages);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_txrx, umem);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_txrx, addrs_cnt);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_txrx, chunk_size);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_txrx, unaligned);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_txrx, uses_need_wakeup);
+	CACHELINE_ASSERT_GROUP_SIZE(struct xsk_buff_pool, xsk_pool_read_txrx, 46);
+}
+
 static int __init xsk_init(void)
 {
 	int err;
 
+	xsk_struct_check();
+
 	err = proto_register(&xsk_proto, 0 /* no slab */);
 	if (err)
 		goto out;
-- 
2.43.7

