Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798832829;
	b=Ym21o+ABHjnl+NFSqedfST7Pxtr3kBqFInVnR+gimgd8qj2TsL7P+pgQubitVt4hj61f
	 ZcJAlozZcMEIlNTBoLYKo+ko0hmCTIXqLhmIqSgZ73uC4IgDsR0u1tjxNHDOZ/sBg+BPA
	 H5Rny2OpEHXATL5aY5Lu+YpZQJBgJbWlOAeNDXIt6xpHmEBpIjlDd7fGSBKegLTo59xG5
	 XR4wWo6FwjaQzPT3nLBSCCvD3xsajR+d0i9nX1FDKk8MzsGDj+ra/r3TlWTGQpJdbvrEL
	 c6u5w5/5Cg/H0qtY2D3xq+UL0GNqiewj+ysU4oIdHyX9Fuge0dmCzczKvDcgP7XolXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798832829;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XrhC2xEMRoAwvJrxWRL5v4HXgjNcmNAWMaYuizZ2ijA=;
	b=JuIhIkotsEMJLq0Hn6klXx9FZM3+pWRfEey1gUoZLeK0VFTiaHQVNCjmnLga2I6iQmAy
	 EPcBxcC3creyBVqTze8aHMlqtn4ZIULQ/5I6cd1EiVqDA+vo3pD4pUfyH4BoRfE14rURt
	 Q4uZfZd1FdPVEww/lE/BScxe3B6tZbdytctfC8TCA+vcxEnsDrqTZR6DyxVp+sbvLJ1HZ
	 E0DdPCaO+JSxc+JGrXjNbFLdTYN7JHo8PG9Rg8URQvxswdQG8p0KD4BTpT70ebGyPwCir
	 gliIxdlp5wn4kmCJUalFTYjH8Tcqi8YbrY6rlmtVZVz5wWbc5aeCE+1jPo4N3g+yASA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lQ5se0LM;
	arc=none smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74CEE606A696
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 19:47:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74CEE606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lQ5se0LM
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c568849c81so5690024e87.0
        for <netdev@vger.kernel.org>; Fri, 01 Jan 2027 11:47:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798832828; x=1799437628; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XrhC2xEMRoAwvJrxWRL5v4HXgjNcmNAWMaYuizZ2ijA=;
        b=lQ5se0LMhMhHSjFEZfaOBhC8K3Pkw8ZgxrUXUAQ0yyRRm4H+n3TyskNuhJvvxhTaOv
         n2PrJngrJ4WSCMDcVUq6xuLOhjKRsfd9iAWP5DF3gFNqMhoQMcl+DZv17qoGp1oHO+xF
         CJe6+byEcPaqbFXdKKlbfys0jyxXAfZw0CDX98G10SkIaWi2zmeTPfJQWAyovDVanpjG
         RAG0EI+xWsGrwTKBDDW1t0kVLN9fGy5ghAekjuP8sc+Qp+S+bj/RZJbITXh1sELuBhcs
         F6zzb8CKj4oHJp/vKT21AoM8JkZnpR2neAqro1qaV+ud6Qf7+H/wBD4SQKZJVBkJIBMN
         E1AA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798832828; x=1799437628;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XrhC2xEMRoAwvJrxWRL5v4HXgjNcmNAWMaYuizZ2ijA=;
        b=IKAOszYRUVyFgDU3qtgjsJYqLIaThu6HjssnxxmWXh/tmQTPjVXeRIdZ1dwLaEDcc/
         W9GwuQ4JjLuCI8e9/Uu8gkQuyl0HEfxum3Ve4IszFw5ec1MVVGtMEx4EHNqvseh4mExc
         EhO2CU/EUGnrKKQlyIvtH0J3F/wUJCqt5ptrhAC/EHVs43fUZ1YGLvRwJmRNf1RBvL13
         p2iJ44CrIfQS4RL2OW7BBjY1eg6L6aM4DwGrXKd+YrQjMt6y60m4VH8Nplv47KcPccic
         BbVtG8O9PxAI/5ErhfnmNGcg9HiRimXt7252nLy+ixmrdZOl+RfOcvVnIXkqc0ZcUFhm
         rRjg==
X-Gm-Message-State: AB4q+uEPIzJMv2JIYxhBmBl85bRPpzlban78ge/7KuZeoeqXo+qn0810
	DJAWA/P+rCKPAkSSJi1PiWDiJ+4Bl+sJqIMnXwY0SUJoTKZZGrW8Ii5x58VDkFM6
X-Gm-Gg: AZFdTZdSNGs4zH6Ib1TpisHt+4+rZgUPqeZinGrJEjf2OtO8Fh9LOZ4A3qiJZ5x5BE6
	qW6eA5BJ59cktrrnABROn70CyWBln+h3LjP4iNud9LjCmKt7g1jqj/UXxQg7fyOchM2Q30lOfQK
	fvOli9DXuWAYBktyT3czSp4cKBVjAsP9kV792Vyt6V0z6NOCZpqIxjFHv+qvU08OuG6fqory+eK
	h4b8BmxRSHHH+nH6A9IuotEQn8+pAXPhL1KppKUyAFGFYWXyjzSNtHn3tjnVad4MKE+GHPmNo7t
	KHCBk/iSIhikrrxcMIVbiiuUKekG8nW5rLFPrtlThBlS/apZwzvkwQSBjU3VIoR4f0tLdOZb/za
	b9KmTOq4B+RFBW04NdRlDZqU/Xdgn2kCpJLvmIdEl2t+L4xHINpp3TlnlPlHHm1L42vOy7BB9Ei
	ooqHYNBD4whLhWI3brMI6TMNcy61K0X7PtK7z23BprhQHnFmJFzBNG9kFvC/EDyBR3k9m6hiMGi
	nbr2MbPPhLZE2hL+eVMMx0c+uDQguMmjtUY86pbzXd/Wh4zprDGQB6hDY40rSpdqVUqtuRi3lvR
	nHZwVf30nlyNoqxLcU7G2VyDaYUqqy+M6/fahgcyistfwZJDSDOVTvXSejCId+NFgdaaKNAc6wa
	mwtk7ACcJSvO6zRTezUyiPJbBAAmBafl2HxUoNuFDFaFBEy5nqoBcGPMkttAYLWBId9E=
X-Received: by 2002:a05:6512:68d:b0:5c3:5fb0:8511 with SMTP id 2adb3069b0e04-5c5a401388cmr9961109e87.60.1798832827537;
        Fri, 01 Jan 2027 11:47:07 -0800 (PST)
Received: from laptop.tail250202.ts.net ([2a03:ec00:b98a:f004:775e:56ca:ded0:5997])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c7785fcf61sm634446e87.56.2027.01.01.11.47.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 11:47:06 -0800 (PST)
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
Subject: [RFC PATCH net-next 7/8] vhost_net: drop xdp descriptors on pool disable
Date: Fri,  1 Jan 2027 21:45:37 +0200
Message-ID: <20270101194538.934666-8-janislacis06@gmail.com>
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

vhost_net batches entries from the tap TX ring into its private RX
queue. Draining the tap ring alone therefore leaves vhost_net with
pointers to descriptors that may outlive their backing XSK pool.

On NETDEV_XSK_POOL_DISABLE, ask tun which ring is being drained via
tun_xsk_get_teardown_ring(). Recheck the ring under the mutex in case the
backend changed, then remove cached XDP descriptors while preserving
the order of the remaining entries.

Keep each instance on the list until its queues have been stopped,
as stopping a queue may return descriptors to the tap ring.

Signed-off-by: Janis Edvarts Lacis <janislacis06@gmail.com>
---
 drivers/vhost/net.c | 74 ++++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 73 insertions(+), 1 deletion(-)

diff --git a/drivers/vhost/net.c b/drivers/vhost/net.c
index 16c708fc0618..d86354a80115 100644
--- a/drivers/vhost/net.c
+++ b/drivers/vhost/net.c
@@ -147,8 +147,13 @@ struct vhost_net {
 	bool tx_flush;
 	/* Private page frag cache */
 	struct page_frag_cache pf_cache;
+	/* Entry in vhost_net_list */
+	struct list_head node;
 };
 
+static LIST_HEAD(vhost_net_list);
+static DEFINE_MUTEX(vhost_net_list_lock);
+
 static unsigned vhost_net_zcopy_mask __read_mostly;
 
 static void *vhost_net_buf_get_ptr(struct vhost_net_buf *rxq)
@@ -1401,6 +1406,10 @@ static int vhost_net_open(struct inode *inode, struct file *f)
 	f->private_data = n;
 	page_frag_cache_init(&n->pf_cache);
 
+	mutex_lock(&vhost_net_list_lock);
+	list_add(&n->node, &vhost_net_list);
+	mutex_unlock(&vhost_net_list_lock);
+
 	return 0;
 }
 
@@ -1451,6 +1460,10 @@ static int vhost_net_release(struct inode *inode, struct file *f)
 	struct socket *rx_sock;
 
 	vhost_net_stop(n, &tx_sock, &rx_sock);
+	/* Only after the stop, which can put descriptors back into the ring */
+	mutex_lock(&vhost_net_list_lock);
+	list_del(&n->node);
+	mutex_unlock(&vhost_net_list_lock);
 	vhost_net_flush(n);
 	vhost_dev_stop(&n->dev);
 	vhost_dev_cleanup(&n->dev, true);
@@ -1894,6 +1907,54 @@ static struct miscdevice vhost_net_misc = {
 	.fops = &vhost_net_fops,
 };
 
+static void vhost_net_drop_xdp_descs(struct vhost_net_virtqueue *nvq,
+				     struct ptr_ring *ring)
+{
+	struct vhost_net_buf *rxq = &nvq->rxq;
+	int i, tail;
+
+	mutex_lock(&nvq->vq.mutex);
+	/* The backend may have changed since the lockless check */
+	if (nvq->rx_ring == ring) {
+		tail = rxq->head;
+		for (i = rxq->head; i < rxq->tail; i++)
+			if (!tun_is_xdp_desc(rxq->queue[i]))
+				rxq->queue[tail++] = rxq->queue[i];
+		rxq->tail = tail;
+	}
+	mutex_unlock(&nvq->vq.mutex);
+}
+
+static int vhost_net_netdev_event(struct notifier_block *nb,
+				  unsigned long event, void *ptr)
+{
+	struct ptr_ring *target_ring;
+	struct vhost_net *n;
+
+	if (event != NETDEV_XSK_POOL_DISABLE)
+		return NOTIFY_DONE;
+
+	target_ring = tun_xsk_get_teardown_ring(netdev_notifier_info_to_dev(ptr));
+	if (!target_ring)
+		return NOTIFY_DONE;
+
+	mutex_lock(&vhost_net_list_lock);
+	list_for_each_entry(n, &vhost_net_list, node) {
+		struct vhost_net_virtqueue *nvq;
+
+		nvq = &n->vqs[VHOST_NET_VQ_RX];
+		if (nvq->rx_ring == target_ring)
+			vhost_net_drop_xdp_descs(nvq, target_ring);
+	}
+	mutex_unlock(&vhost_net_list_lock);
+
+	return NOTIFY_DONE;
+}
+
+static struct notifier_block vhost_net_notifier = {
+	.notifier_call = vhost_net_netdev_event,
+};
+
 static int __init vhost_net_init(void)
 {
 	int rc;
@@ -1903,10 +1964,20 @@ static int __init vhost_net_init(void)
 
 	net_zcopy_register(UBUF_TYPE_VHOST, vhost_zerocopy_complete);
 
+	rc = register_netdevice_notifier(&vhost_net_notifier);
+	if (rc)
+		goto err_zcopy;
+
 	rc = misc_register(&vhost_net_misc);
 	if (rc)
-		net_zcopy_register(UBUF_TYPE_VHOST, NULL);
+		goto err_notifier;
 
+	return 0;
+
+err_notifier:
+	unregister_netdevice_notifier(&vhost_net_notifier);
+err_zcopy:
+	net_zcopy_register(UBUF_TYPE_VHOST, NULL);
 	return rc;
 }
 module_init(vhost_net_init);
@@ -1914,6 +1985,7 @@ module_init(vhost_net_init);
 static void __exit vhost_net_exit(void)
 {
 	misc_deregister(&vhost_net_misc);
+	unregister_netdevice_notifier(&vhost_net_notifier);
 	net_zcopy_register(UBUF_TYPE_VHOST, NULL);
 }
 module_exit(vhost_net_exit);
-- 
2.43.0

