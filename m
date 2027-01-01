Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798832827;
	b=nT7aGlYcNc/3Fw8hL6NHB5/az/qyG85zEUi90iCysmVbkxMYLdK/eOtIseY5g2hdHXB8
	 KU2ZGNLuWv8L7qANmChF7bKLfjh4WB7j8sZxz0k6+IVSkO4cRFCzzZczYj4VPpRonKfjC
	 l2D21o36mDN1XoZno84VeYmZVI87fSPGw+2x9DeWAZ5klASYIkyZ5C1JEzvwe7w/fJtrT
	 wpu1j1FtXdy0RdJoG6tfg9exmZfG9ggYokT/yzN2cjTAV2JtEkE+Dozjk64NvRdEyZcNc
	 IrSGXeDErMl3jnVO0ovgi9Pd8yfn7yt39GJDvlSbG2DREqgMKM04XB3wjVMoPVQDxrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798832827;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NvdbDQ6Sgh7ftS+tyk3REspB6gskrPQE9PP8+0K5lX8=;
	b=iHCoVOzRTdjrC/kvwpxfg3ZM/VYsDJhyJIpqltBpJ3IsCJAckb08bPb82TDgE3be5YQ/
	 V0eVyN+smfzAl8q3b0fyZcSMEH9quR9Pqch1St5zemstGj/yFmfOtc/1qrOncyHWfHXqv
	 KGpXkmOWguXelvJClC7tyYAvIyaKZ3ADw4QfY5bIGFdjzA6df1pkooVeAZNjd+0H0e+fH
	 At9bWI9XWzYj0Gfjol8wy7aCD7jMSU9DLfTXuYugwycwR3ooAqiMeTg/mYf/BM04Mb0+R
	 /iFri16/2NHbmjcN6dejIM19eFtO4iKCcp9vksXvtvHIncL+Mgn9WDAGLmpXZOPF1hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Hq9Tk/5s";
	arc=none smtp.remote-ip=209.85.208.169
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 559EC606A684
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 19:47:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 559EC606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hq9Tk/5s
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3c33e7716b3so68110421fa.1
        for <netdev@vger.kernel.org>; Fri, 01 Jan 2027 11:47:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798832825; x=1799437625; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NvdbDQ6Sgh7ftS+tyk3REspB6gskrPQE9PP8+0K5lX8=;
        b=Hq9Tk/5sW90BExiChfMAR4R/rgnEt2PMsiBacKWjmHmbZR2hp8XqUuzQbxg5fvTIKY
         21X8rvMnMOXuvCfRWeRQfkNBfudUw7awzGnZV8k1mMTlna1X3mEmKJjGCDOkTEBtW9dC
         VEMs5blekOOv1mdJM0uEc4yVdEdZEiU/160cRBZ4pCb2xcVbIhLb1B4FQhyfmdzuZBNm
         Z+8O/XiAwRX6SPpJetCvMkmaAcp23cqLuCXZn5uan46AwVSlUGSIfa2WrVkQRuPFlGjW
         2pFQ7qUDGwEpOcX6jJiWwk0L9flovYGQ/dyQM7W4reIwBklnCtheglqeVOw6YnxrsIWj
         refg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798832825; x=1799437625;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NvdbDQ6Sgh7ftS+tyk3REspB6gskrPQE9PP8+0K5lX8=;
        b=lKEIlZZo0JXsKnqyn++yiw35se1p05BNpcgbYa+1A8DDXyb8yEVw0ZZqUixWAew+FB
         CCsC4sck1xYE7sRwQ/Jk4DT39L9xpYHun4n483sZO8QP3V2cQs8KqYYuT5iTRvwpaRVU
         JlX1oolvytqLkDaBFklNJZX2PjrLXVF+ifZER0JTVVGbOxMYjRzGere0U5icarnwmzTP
         QHwgMWeX2xOWQoiis0HTQIybtuFHVvMKYlCwVWNqRL8+ObZSrFeugm5n5SNKnLwwwMDZ
         4+V5RhfZ1hLp9IClyGbzVkRjn3ZFhn8s5fD9U9XqTwVmkcYNfqzfoBvxDLvVmrTL4g5d
         5mPA==
X-Gm-Message-State: AB4q+uFmxyDnzgQ3T+kBGUwtdOBR9GV/LQGCnlLj4KpDTIgfeDOYOdOR
	qwVlB0QD9flw9/vDMlZPRVlp0xgaIBJMiOv7bi3AIfwADLWz9M6KpI2fdO/ChOHG
X-Gm-Gg: AZFdTZe7PPXduD4jiW3DK24H+ExS8LDRX4mWFnSe3MCsavbo3Jyd+von0UtS4JtlJyq
	msH4+szAEx5vmIXEw0LVVVm8oCej9vBc11Rt19DFjIKJnNyJ0Bdr8Uxr2gSBwH1JYkzRntGpDKF
	WgkIlhWSbAgY//oVXa44B7EYvFQN6ygsyzArDV9jnUMlfpVo7jCfI46yjLOq1ErGJHejlbNpGyY
	hSuTPyYwmV6UoTK+GW3P2A06E8l3tSYLfa5oEhEyKgq3xVWVeBDz6HXuiksamJp/BZoLDhejS07
	8Gth4nd7dWvdN3J09GQbbSSrBmhG2yRI+UQ6QtJIn9ASY5lpaUUDWylZURHZQ+HFdzpq3IfOVep
	kOKwN5rEJzDHxrJIrz8NfizVEVdNjO5G9iHG8AOBQ2HQhoqz3FzEtYVKnVN6UGSXpDU3MTeKK1d
	SVtwL8M/lNvOGumRRrU5N4mH1KHKCitgtAPxRRXZ1ecrQPCjDLjvea1LpxWLX32Hk9mrBVnivtU
	v59m7K+2UseuFwsh6dLjyiPisH0a+l1ytLzmV3jsheL4LXA+aCP81Muz5gH+cd+jFU+9Gvh6VHY
	T2bDSzTWfq3a1tAePcqGVohSts2urwx79wsQwf0ia9s1+2C1EQ7H1VlMVPNBBQIIN4dRdJxh/cH
	8mHW2nHDHcsZpopIaWei+KI5MGsCNdG1itPvhwre5vFyhoqBakRCJwB5dF8MnGjUulvA=
X-Received: by 2002:a05:6512:3c9f:b0:5c5:1eb8:6f56 with SMTP id 2adb3069b0e04-5c59ec0e467mr6832068e87.12.1798832825194;
        Fri, 01 Jan 2027 11:47:05 -0800 (PST)
Received: from laptop.tail250202.ts.net ([2a03:ec00:b98a:f004:775e:56ca:ded0:5997])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c7785fcf61sm634446e87.56.2027.01.01.11.47.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 11:47:03 -0800 (PST)
From: Janis Edvarts Lacis <janislacis06@gmail.com>
To: netdev@vger.kernel.org
Cc: willemdebruijn.kernel@gmail.com,
	jasowangio@gmail.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	mst@redhat.com,
	eperezma@redhat.com,
	horms@kernel.org,
	magnus.karlsson@intel.com,
	maciej.fijalkowski@intel.com,
	sdf@fomichev.me,
	bjorn@kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	hawk@kernel.org,
	john.fastabend@gmail.com,
	kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org
Subject: [RFC PATCH net-next 6/8] tun: retry XSK TX when ring space becomes available
Date: Fri,  1 Jan 2027 21:45:36 +0200
Message-ID: <20270101194538.934666-7-janislacis06@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270101194538.934666-1-janislacis06@gmail.com>
References: <20270101194538.934666-1-janislacis06@gmail.com>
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

If userspace posts TX descriptors and kicks a queue while the tap
TX ring is full, the wakeup returns without consuming any descriptors.
A reader can then drain the ring without triggering another XSK
wakeup, leaving the descriptors queued until the next userspace kick.

Take inspiration from tun_net_xmit() - set tx_pending before rechecking
ring space and pair the barrier with one on the consumer side.

Retry after tun or vhost_net consumes entries and after a ring resize.
Also mark TX pending at batch completion since dropping the last
descriptor can bypass the normal reader's refill path.

Signed-off-by: Janis Edvarts Lacis <janislacis06@gmail.com>
---
 drivers/net/tun.c      | 47 ++++++++++++++++++++++++++++++++++++++++--
 drivers/vhost/net.c    |  2 ++
 include/linux/if_tun.h |  3 +++
 3 files changed, 50 insertions(+), 2 deletions(-)

diff --git a/drivers/net/tun.c b/drivers/net/tun.c
index 0f6ba89b2623..0fee4f027010 100644
--- a/drivers/net/tun.c
+++ b/drivers/net/tun.c
@@ -125,6 +125,7 @@ struct tun_xsk_pool {
 	struct tun_xdp_desc *descs;
 	spinlock_t lock; /* Protects XSK pool state (this struct's members). */
 	bool tearing_down;
+	bool tx_pending;
 	u32 nb_descs;
 	atomic_t descs_rem;
 	u32 readers;
@@ -586,6 +587,7 @@ static void tun_xsk_finish_batch(struct tun_file *tfile)
 	if (xsk_uses_need_wakeup(pool))
 		xsk_set_tx_need_wakeup(pool);
 
+	WRITE_ONCE(tfile->xsk_pool.tx_pending, true);
 	tfile->xsk_pool.nb_descs = 0;
 }
 
@@ -635,7 +637,10 @@ static void tun_xsk_pool_set(struct tun_file *tfile, struct xsk_buff_pool *pool)
 	spin_lock_bh(&tfile->xsk_pool.lock);
 	tfile->xsk_pool.nb_descs = 0;
 	tfile->xsk_pool.readers = 0;
-	tfile->xsk_pool.pool = pool;
+	/* Serialize enabling retries with consumers that skip the barrier */
+	spin_lock(&tfile->tx_ring.consumer_lock);
+	WRITE_ONCE(tfile->xsk_pool.pool, pool);
+	spin_unlock(&tfile->tx_ring.consumer_lock);
 	tfile->xsk_pool.tearing_down = false;
 	spin_unlock_bh(&tfile->xsk_pool.lock);
 }
@@ -713,7 +718,8 @@ static void tun_xsk_pool_cleanup(struct tun_file *tfile)
 	if (tfile->xsk_pool.nb_descs)
 		tun_xsk_finish_batch(tfile);
 
-	tfile->xsk_pool.pool = NULL;
+	WRITE_ONCE(tfile->xsk_pool.pool, NULL);
+	WRITE_ONCE(tfile->xsk_pool.tx_pending, false);
 	spin_unlock_bh(&tfile->xsk_pool.lock);
 }
 
@@ -1638,6 +1644,17 @@ static int __tun_xsk_wakeup(struct tun_file *tfile)
 		xsk_set_tx_need_wakeup(pool);
 
 	budget = tun_ptr_ring_produce_budget(&tfile->tx_ring, TUN_XSK_BATCH);
+	if (unlikely(!budget)) {
+		/* Publish the retry before rechecking space. Pairs with tun_xsk_retry() */
+		smp_store_mb(tfile->xsk_pool.tx_pending, true);
+		budget = tun_ptr_ring_produce_budget(&tfile->tx_ring, TUN_XSK_BATCH);
+		if (!budget) {
+			spin_unlock_bh(&tfile->tx_ring.producer_lock);
+			return 0;
+		}
+	}
+
+	WRITE_ONCE(tfile->xsk_pool.tx_pending, false);
 	produced = tun_xsk_produce(tfile, budget);
 	if (produced && xsk_uses_need_wakeup(pool))
 		xsk_clear_tx_need_wakeup(pool);
@@ -1650,6 +1667,22 @@ static int __tun_xsk_wakeup(struct tun_file *tfile)
 	return 0;
 }
 
+static void tun_xsk_retry(struct tun_file *tfile)
+{
+	if (!READ_ONCE(tfile->xsk_pool.pool))
+		return;
+
+	/* Publish freed slots before testing the producer's retry request */
+	smp_mb();
+	if (!READ_ONCE(tfile->xsk_pool.tx_pending))
+		return;
+
+	spin_lock_bh(&tfile->xsk_pool.lock);
+	if (READ_ONCE(tfile->xsk_pool.tx_pending))
+		__tun_xsk_wakeup(tfile);
+	spin_unlock_bh(&tfile->xsk_pool.lock);
+}
+
 static int tun_xsk_wakeup(struct net_device *dev, u32 queue_id, u32 flags)
 {
 	struct tun_struct *tun = netdev_priv(dev);
@@ -2632,6 +2665,8 @@ static void *tun_ring_consume(struct tun_struct *tun, struct tun_file *tfile)
 		__tun_wake_queue(tun, tfile, 1);
 
 	spin_unlock(&tfile->tx_ring.consumer_lock);
+	if (ptr)
+		tun_xsk_retry(tfile);
 	return ptr;
 }
 
@@ -4234,6 +4269,7 @@ static int tun_queue_resize(struct tun_struct *tun)
 		for (i = 0; i < tun->numqueues; i++) {
 			tfile = rtnl_dereference(tun->tfiles[i]);
 			tun_force_wake_queue(tun, tfile);
+			tun_xsk_retry(tfile);
 		}
 	}
 
@@ -4371,6 +4407,13 @@ void tun_wake_queue(struct file *file, int consumed)
 }
 EXPORT_SYMBOL_GPL(tun_wake_queue);
 
+void tun_xsk_retry_tx(struct file *file)
+{
+	if (file->f_op == &tun_fops)
+		tun_xsk_retry(file->private_data);
+}
+EXPORT_SYMBOL_GPL(tun_xsk_retry_tx);
+
 /* For NETDEV_XSK_POOL_DISABLE handlers, which run under RTNL */
 struct ptr_ring *tun_xsk_get_teardown_ring(struct net_device *dev)
 {
diff --git a/drivers/vhost/net.c b/drivers/vhost/net.c
index b8e2ef4661f4..16c708fc0618 100644
--- a/drivers/vhost/net.c
+++ b/drivers/vhost/net.c
@@ -191,6 +191,8 @@ static int vhost_net_buf_produce(struct sock *sk,
 		tun_wake_queue(file, rxq->tail);
 
 	spin_unlock(&nvq->rx_ring->consumer_lock);
+	if (rxq->tail)
+		tun_xsk_retry_tx(file);
 	return rxq->tail;
 }
 
diff --git a/include/linux/if_tun.h b/include/linux/if_tun.h
index db6619023f12..75befc0a4533 100644
--- a/include/linux/if_tun.h
+++ b/include/linux/if_tun.h
@@ -31,6 +31,8 @@ struct socket *tun_get_socket(struct file *);
 struct ptr_ring *tun_get_tx_ring(struct file *file);
 /* Callers must hold the consumer_lock of the ring of file */
 void tun_wake_queue(struct file *file, int consumed);
+/* Call after releasing the ring's consumer_lock. */
+void tun_xsk_retry_tx(struct file *file);
 struct ptr_ring *tun_xsk_get_teardown_ring(struct net_device *dev);
 
 static inline bool tun_is_xdp_frame(void *ptr)
@@ -82,6 +84,7 @@ static inline struct ptr_ring *tun_get_tx_ring(struct file *f)
 }
 
 static inline void tun_wake_queue(struct file *f, int consumed) {}
+static inline void tun_xsk_retry_tx(struct file *f) {}
 
 static inline struct ptr_ring *tun_xsk_get_teardown_ring(struct net_device *dev)
 {
-- 
2.43.0

