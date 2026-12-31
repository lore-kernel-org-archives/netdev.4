Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798713921;
	b=IdxIyjHCPZWOB2XU7wbbm2TnIBJFHuIk49eT8mW/uSpG3bXLGt3u2sqjMs7Y8KdTiIeA
	 5oBuuERpdXBgcac4ZmP5b39WoqBsHdkrGjYrt9XflZrBudQfLPKp2Hk56U4P8wu6mD/pf
	 e8j1ckHl8JV/Ds8crrif5I8+UPhsIROncRXjoxmKQ0+BaXyu1FecHEDQqEhZQW9M1WKQq
	 83U/Xn4e69GZndD+0P4DEJXf6hBvfWhCrOanX4ymwlqZk7APQE/Zbdb6RLUNGXVizaPVW
	 SRulZF3LNwDkagGIbt0psUjytzOFSu3kIBUluD5BofVED9L3PxZs0PgH2lu7ULn9xAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798713921;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=FJSp5VZXQrXqLmq/r5WP45+0gYr6IotWylddWWXecRY=;
	b=fExVtOvjlhJH8Qmk51zNyFEX+m1VSCj1rgQ8YNEtRddi2RIeCWQ9MkSTkOI3fO9bzaqD
	 GYSjvlXAaG0kAdy/qTH1aw/5t4dBZNMCr/tkRa7OxW01Juf1lCNWYWLGWaNPWRsOotiRz
	 AfwUAWQoqiJYj3y6mu2vfcd7i7WNEP2VydeyiUK0X24Xx82Ee0qLJVk/uUDxYHTvxSPUh
	 wyB1Q1deVdrrPx56v69Tz7hEsd1TaCRWFBtyM3mMfcZnWx+TvknlkT9zoBJI0xY3BbWl/
	 hfRRhUAMUZtbKfdBSJyjFQ0Vev2SRSdFccfcQaBWw5Z6fIDsh/7s7jHBvEUYqr4ZbcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VcweILyS;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB4B5606A683
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 10:45:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB4B5606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VcweILyS
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4efce28383aso4853966f8f.1
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 02:45:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798713919; x=1799318719; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FJSp5VZXQrXqLmq/r5WP45+0gYr6IotWylddWWXecRY=;
        b=VcweILySMcHU4sGc0l1eo4BOaeaFB6pqSZMm0lkgNRa+hI/u1AhOVJOSRkwBZS/7pz
         rSQLi68m17Y2fW1Jv/kBZdVNkJXFhwjFEoNBCue39sqIcjLaFt3/5EPNx1htIv6BUVrF
         +u4PfPstYVyP/qSaL/iXSWMIpkgeCrgNoqC24u+f3vHMOVOBHNmB41syvrAf981z/ZYK
         DiDgE1pQhC3Q7dP1e/0UeUCikkvTddmrjYNfYT5uCJhLpOAwuzN8FlxfDlxM/Okg0aTN
         W7RDhFPs6/tNFzPQXX7XuTpxn0LvREesMwCKwTwMh/caYVt4PgaTU+y6zA52SXZtn/m6
         BvCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798713919; x=1799318719;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FJSp5VZXQrXqLmq/r5WP45+0gYr6IotWylddWWXecRY=;
        b=TKnauHe0EOuEqdjyKaoPzDek3BDJyZQMMdEZj70rrzk09+uj8ZipLK+6Z4G42Udzu1
         xu8H2ZHJaR+/X9v3IpKP8lLLqoVMqFUtOL6iWBFDmSroDVrRe0Ymf5oC/w+wFEeMdw2v
         UbsDsDsb9x+bASQ5/1vRQu7R+lwaJsJJdr1BoEzb/dxsCKBthO5t70PN1Ob/+RS3pUzb
         tPNWokilfILGpgRjnew2mSPNsr7ULgkqDadpHtN3ylUw6vZJoqSogMAo5yFe8utzGqNJ
         81EBcZhLVbPdP6h+314+f2DoS8zRM2JnCMxi/DBjWhIvONDN5tmLns642NcsmMOuymCT
         FPgg==
X-Forwarded-Encrypted: i=1; AL+hErEho/bURbPWL5VQdXOr6gTMj4ch3SbRPI1LSYzvaNM8EDa6OPLBk95ZqyS+CCV0ZYdEyVLHaTY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHHjcZerN+PqEa+vIaMebmyXzhnE0X4kXVi+bFMVZKcp4U0ISaU
	IxJR/f1H3wlrbMLtSi3p4eDNEb+OBjS+NMvVk7uTv2Eshyaq+ZD2edi8
X-Gm-Gg: AZFdTZeNpLh7BqJ3TqrzeEp9NUjrDCuTDQKgTRb+M8aqszcJTwEDMardPjDQPKfE/ev
	VQ+CR1t6DtA767Yy/ojNF/iNFyY54j4IjzntpAv+PXfKVBr1OR2KW8/PteJaQxUR7ArjHk0Ri+p
	h69+zIY9rMiQSLJnU2zCQjVjAnCk4gPUxcPAHZ8SRi38SoBl9/+M8EIv+trvPAyZKfeA2nUZCF/
	YS67bxIfyyjcmQs5svxBGR29VVZKSG5U2ytvL1e73m/Bxo2eXQGxHIxNfEE2Tudb1FAGkC93d1c
	GqSgA1agmwiDB/7LoUJVVGUq6POkDpHeLSieQeZ++H+tHMgT5JHOLbJhOWztM40EXa/kpQn3Smh
	u/bjL3QLkx/WxHeslYSZiVMJyUq3VuYZ8elvk+SHQn83DcQbz4e9pgiUW1yZJfoORHzXv8cBzyC
	EbTbG4bzJBhlcR1Rbf5cW+v5x+DTgr7dZpjPUNE+BrWEbn/zwTjM3oko6iDwxD7vZgkurMF6rVS
	7Hekti3CLAI6erZrqfzrg2X85bYG5vx+uCeGiA6+l4SnAK/Cj3HsHNzl0efsk2gy/7IVLfWTnJZ
	x95ekj4bGYOZFqY3Fj2AIy5M1dhI+0BtStGH1NbpqlMG3NAg
X-Received: by 2002:a05:6000:26ca:b0:4ef:f30f:28df with SMTP id ffacd0b85a97d-4f00def293dmr48561607f8f.56.1798713919068;
        Thu, 31 Dec 2026 02:45:19 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff9fd21dasm62187706f8f.47.2026.12.31.02.45.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 02:45:18 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>
Cc: Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	netdev@vger.kernel.org,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org
Subject: [PATCH net] virtio_net: fix use-after-free between XDP xmit and tx ring reset
Date: Thu, 31 Dec 2026 12:40:41 +0300
Message-ID: <20261231104504.299749-1-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.98.0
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

A tx ring resize or an AF_XDP bind frees and reallocates the vring.
sq->reset only keeps virtnet_poll_cleantx() away from it, so
virtnet_xdp_xmit() and the XDP_TX kick in virtnet_poll() can still use
the old vring.

Check sq->reset in both places. Dedicated XDP queues do not take the tx
lock, so also wait for a grace period before resetting one of them.

Found by Sashiko. Reproduced in QEMU by running
"ethtool -G" in a loop under XDP_REDIRECT load: KASAN reports
use-after-free in vring_read_split_used_idx() without this patch. With
it, 250 resize iterations complete without a report.

With dedicated XDP queues (8 queue pairs, 2 CPUs), KASAN also reports
use-after-free from virtnet_xdp_xmit() without this patch. With it, three
120 second runs with more than 370 resizes each complete without a report.
The AF_XDP bind path was not tested.

Fixes: ebcce4926365 ("virtio_net: support tx queue resize")
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
How to test: KASAN, loop "ethtool -G" under XDP_REDIRECT load, also with dedicated XDP queues.

 drivers/net/virtio_net.c | 25 +++++++++++++++++++++----
 1 file changed, 21 insertions(+), 4 deletions(-)

diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
index ac87a87574ef..65516e5d4052 100644
--- a/drivers/net/virtio_net.c
+++ b/drivers/net/virtio_net.c
@@ -1627,6 +1627,12 @@ static int __virtnet_xdp_xmit_one(struct virtnet_info *vi,
 		__netif_tx_unlock(txq);                                 \
 }
 
+static bool virtnet_sq_in_reset(struct send_queue *sq)
+{
+	/* Pairs with smp_store_release() in virtnet_tx_resume() */
+	return smp_load_acquire(&sq->reset);
+}
+
 static int virtnet_xdp_xmit(struct net_device *dev,
 			    int n, struct xdp_frame **frames, u32 flags)
 {
@@ -1654,6 +1660,11 @@ static int virtnet_xdp_xmit(struct net_device *dev,
 		goto out;
 	}
 
+	if (unlikely(virtnet_sq_in_reset(sq))) {
+		ret = -ENETDOWN;
+		goto out;
+	}
+
 	/* Free up any pending old buffers before queueing new ones. */
 	virtnet_free_old_xmit(sq, netdev_get_tx_queue(dev, sq - vi->sq),
 			      false, &stats);
@@ -3082,7 +3093,9 @@ static int virtnet_poll(struct napi_struct *napi, int budget)
 
 	if (xdp_xmit & VIRTIO_XDP_TX) {
 		sq = virtnet_xdp_get_sq(vi);
-		if (virtqueue_kick_prepare(sq->vq) && virtqueue_notify(sq->vq)) {
+		if (!virtnet_sq_in_reset(sq) &&
+		    virtqueue_kick_prepare(sq->vq) &&
+		    virtqueue_notify(sq->vq)) {
 			u64_stats_update_begin(&sq->stats.syncp);
 			u64_stats_inc(&sq->stats.kicks);
 			u64_stats_update_end(&sq->stats.syncp);
@@ -3546,8 +3559,8 @@ static void virtnet_tx_pause(struct virtnet_info *vi, struct send_queue *sq)
 	 */
 	__netif_tx_lock_bh(txq);
 
-	/* Prevent rx poll from accessing sq. */
-	sq->reset = true;
+	/* Prevent rx poll and XDP xmit from accessing sq. */
+	WRITE_ONCE(sq->reset, true);
 
 	/* Prevent the upper layer from trying to send packets. */
 	netif_stop_subqueue(vi->dev, qindex);
@@ -3556,6 +3569,9 @@ static void virtnet_tx_pause(struct virtnet_info *vi, struct send_queue *sq)
 	u64_stats_update_end(&sq->stats.syncp);
 
 	__netif_tx_unlock_bh(txq);
+
+	if (is_xdp_raw_buffer_queue(vi, qindex))
+		synchronize_net();
 }
 
 static void virtnet_tx_resume(struct virtnet_info *vi, struct send_queue *sq)
@@ -3569,7 +3585,8 @@ static void virtnet_tx_resume(struct virtnet_info *vi, struct send_queue *sq)
 	txq = netdev_get_tx_queue(vi->dev, qindex);
 
 	__netif_tx_lock_bh(txq);
-	sq->reset = false;
+	/* Pairs with smp_load_acquire() in virtnet_sq_in_reset() */
+	smp_store_release(&sq->reset, false);
 	virtnet_tx_wake_queue(vi, sq);
 	__netif_tx_unlock_bh(txq);
 
-- 
2.43.0

