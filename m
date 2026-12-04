Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796417057;
	b=2EVMap+Ds83/d1dC1LyaOK9rMWHntmuBVWRXmCzjEYDddQGPFjf/oj1WCW2tHTnpEb7S
	 H9OWDBAs/29+Hi0uXJur8dGCCEfsSDBBGLq7sdGOTJgtLc0mrA9W7m2F9VvoKX76hqJB0
	 PoosjpKTSrYIetGEzZJ2zveqo5tnACu/ZFoh6EdcYY+mhU3HURlJwAZR3a1PTNn8bonTd
	 i7JDWCR9fVz4VQPB0F+5wds9UuWZV1iYnME/vaH4SxPe8oOWs62cIrtBR4dhbtfbtUAK7
	 Kz9YdFiAdAU9oBaylLdwEbQgcV4BVoq41ELx1IaXOhoml4zGDxn7HPdqSRaPjsvAveg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796417057;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Qds+Zin9yQWTNvSgukRhknEnNHdBboiJNulsf5tWjZ4=;
	b=2JbQ/T9SkyPj4VimvD0OR237V8/jMcina0Tq0PbWV1+ey9pqZgbSxWFnPi4Dqh8XPttN
	 b55VYMyWstHZjAypbeJRLpAdaVq8CSocWwqecLCf0xgIKPbPTCecF4ZUiiEJPc9EHx9x/
	 ujNVjGd3CPsJE4p5KOaukrPtHkJ/poCpr7y1FenGj5wM6eL8XVE+lrr6ILQ/jQSII4i66
	 XkqJzbPvjlpJaKrArL4ubgQhdXAXA0ru6OnNE5QBkQJjeC0loJav81H2/iwIrgCLd8ATO
	 C3XC8GY1ync89pRuYXggRxJIVX/QCnPjwFXnoDzxGLR/WI1+VlSrp2bz63Oa4fOThiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iM4hMyoh;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C471606A6B0
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 20:44:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C471606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iM4hMyoh
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-48dee593f18so1389787f8f.3
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 12:44:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796417055; x=1797021855; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qds+Zin9yQWTNvSgukRhknEnNHdBboiJNulsf5tWjZ4=;
        b=iM4hMyohLiRH0t9XDpTKfl0iFBf5/MwJTadNQI7JSM66f1jItMu2n+zyWH/3gcJBX7
         tsjDdw21HzwtaHcRCVUo1Phog4OEuje6+404vxLi+UuKSRDctTjq9pUzQQjywNmuWCic
         imntUwPzOBY12m2VynKbqQlF613KmoPQjSwTTCe47ra4DJDcxydagbaE9nsmzbltybJM
         NgZQEc0VbJCqOABq+nCT8ftAX0sN9NpTbHBUhxe6k0jauj3j6LWrr6ch98Xnwzke5i59
         /jEJI91Fvh8Vp+6OE5NKy3gTNfRSk87OR/ON43BYSLzZdoyi/OVWowm5BT2+EJ5U/7Tj
         B+yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796417055; x=1797021855;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qds+Zin9yQWTNvSgukRhknEnNHdBboiJNulsf5tWjZ4=;
        b=giMFkC4R1RFbH4/hR0XbzntpHSQ9o4JtBokHtUapCG8SSPGChlZYDpM09yk0INP10F
         OLMG+m9zR/yPUrItq3Pdqn8cJepUHaoHhGFBlRqhidetXSdwBi0ZnmYh2JNwZKmvN5et
         kgNoxuL8E5Bs/uEpCzvrQTom3pKaxoIZN0jcVDSslJNRKICn5eJ7XLwM5Rt1a5ezevDl
         KNms0VgtfK9blM8kVJgcawmEU+am9h7R/05BgV+6xBnzSDctOSf0214cg/LIeVTjmF+E
         jaG7Zm5/ErJgoVnAl/KfgNvQPNka6g84TufLYCWRi3fgwhwwOC7n/zh8U7tK4DqU6RWz
         DBIQ==
X-Gm-Message-State: AB4q+uHN9f7/IFDHpYDw4rVeKn2Q1coOC7lJigr8b/JDtL1hIHp6uF5F
	QkQGprf113+x4GxgwKhnNzXWjn7mZ/UOKdWZQKTuyPsMJQBIjkDP1CG2
X-Gm-Gg: AZFdTZczPUrxiroo2mcjI5VAUIbNr8I/z6HQ+swKhvNKAljNxM1/cdAqHwiom47BIzh
	oB7pP866s9gVW2H0bKL+RFLORxgcuM9ooEmoRa+vVREZk+5gvdmyYck5IAG1DDfau86D4UO1/B8
	2wmzQZg+xMRr6BcHkiqER7/9CiadYpDcZUHDNyd7+JTaPHftUOuwX///9t8hJkzB25gDmhfkbKn
	JmO7o6jHjzOLZDEwfX5ekBwwVOEFa/uY3vr48kY9I7QPvHqMseO2lwRJ4Xyhe2U+jX4OgQ9BJa4
	eCvQ0ZI99bRqgBBD6tCKVpmHrmTA8RtzYfmuDFA2E3oMuloBApAm+icFq8Bv2sFY0savDZe+P1a
	lYB8PZF4hVhnwEoqhcJZjtu+mcsCLqZbbge7B6kkD3RsIuiIrIpag4frGWkJW+xp77JhJm/vCoS
	1YoHoPxNRGGQLMWQNJzKqYkPndIF9YixlwDC16fFKeC5hUb2lQpmF2OP6ND8qBooJ4trBY7JI/T
	xmcsxuN342JiRsfGznttFgtjAYcO7gBo8KZc9CajW4Z2YR2gMJWyjWJ9MX0IL7He/muTn4bd7Ig
	tA9zMZrUJ9cge5GbtI+cK3cS7NqrsvnLYcxAaF2+KoK+XUDy0G2MZXD82xTxq6LAIgI=
X-Received: by 2002:a05:6000:4311:b0:4d0:6f3e:382b with SMTP id ffacd0b85a97d-4d1dd3aed96mr5849326f8f.0.1796417054908;
        Fri, 04 Dec 2026 12:44:14 -0800 (PST)
Received: from turbo.teknoraver.net ([195.182.211.216])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm7851524f8f.41.2026.12.04.12.44.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 12:44:14 -0800 (PST)
From: Matteo Croce <technoboy85@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Mohsin Bashir <mohsin.bashr@gmail.com>,
	"Nemo D'ACREMONT" <nemo.dacremont@dacremont.xyz>
Cc: netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	intel-wired-lan@lists.osuosl.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v5 6/6] e1000e: add .ndo_xdp_xmit support
Date: Fri,  4 Dec 2026 21:44:00 +0100
Message-ID: <20261204204400.87468-7-technoboy85@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204204400.87468-1-technoboy85@gmail.com>
References: <20261204204400.87468-1-technoboy85@gmail.com>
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

Allow the device to be the target of XDP_REDIRECT, by implementing
.ndo_xdp_xmit, including frames spanning multiple buffers.

The redirected frames are placed on the Tx ring with the Tx queue lock
held, as it is shared with the regular transmit path, and are returned
on Tx completion. As the Tx ring is always available when the interface
is up, the feature doesn't depend on an XDP program being attached.

To make sure the Tx ring is not cleaned while frames are being placed on
it, e1000e_down() now takes the Tx queue lock when stopping the queue,
after flagging the device as down.

Signed-off-by: Matteo Croce <technoboy85@gmail.com>
---
 drivers/net/ethernet/intel/e1000e/e1000.h  |   9 +-
 drivers/net/ethernet/intel/e1000e/netdev.c | 158 +++++++++++++++++++--
 2 files changed, 156 insertions(+), 11 deletions(-)

diff --git a/drivers/net/ethernet/intel/e1000e/e1000.h b/drivers/net/ethernet/intel/e1000e/e1000.h
index b11b0bb38d5e..fd33ed337248 100644
--- a/drivers/net/ethernet/intel/e1000e/e1000.h
+++ b/drivers/net/ethernet/intel/e1000e/e1000.h
@@ -129,6 +129,7 @@ enum e1000_boards {
 enum e1000_tx_buf_type {
 	E1000_TX_BUF_SKB = 0,
 	E1000_TX_BUF_XDP_TX,
+	E1000_TX_BUF_XDP_XMIT,
 };
 
 /* wrappers around a pointer to a socket buffer,
@@ -137,8 +138,12 @@ enum e1000_tx_buf_type {
 struct e1000_buffer {
 	dma_addr_t dma;
 	struct sk_buff *skb;
-	/* XDP_TX buffer, returned to its page_pool on completion */
-	netmem_ref netmem;
+	union {
+		/* XDP_TX buffer, returned to its page_pool on completion */
+		netmem_ref netmem;
+		/* frame from .ndo_xdp_xmit(), set on its first buffer */
+		struct xdp_frame *xdpf;
+	};
 	unsigned long time_stamp;
 	u16 length;
 	u16 next_to_watch;
diff --git a/drivers/net/ethernet/intel/e1000e/netdev.c b/drivers/net/ethernet/intel/e1000e/netdev.c
index 9926cd84ce21..607da8121d42 100644
--- a/drivers/net/ethernet/intel/e1000e/netdev.c
+++ b/drivers/net/ethernet/intel/e1000e/netdev.c
@@ -987,13 +987,21 @@ static void e1000_put_txbuf(struct e1000_ring *tx_ring,
 			dev_consume_skb_any(buffer_info->skb);
 		buffer_info->skb = NULL;
 	}
-	if (buffer_info->type == E1000_TX_BUF_XDP_TX) {
-		netmem_ref netmem = buffer_info->netmem;
-
-		page_pool_put_full_netmem(netmem_get_pp(netmem), netmem, false);
+	switch (buffer_info->type) {
+	case E1000_TX_BUF_XDP_TX:
+		page_pool_put_full_netmem(netmem_get_pp(buffer_info->netmem),
+					  buffer_info->netmem, false);
 		buffer_info->netmem = 0;
-		buffer_info->type = E1000_TX_BUF_SKB;
+		break;
+	case E1000_TX_BUF_XDP_XMIT:
+		if (buffer_info->xdpf)
+			xdp_return_frame(buffer_info->xdpf);
+		buffer_info->xdpf = NULL;
+		break;
+	default:
+		break;
 	}
+	buffer_info->type = E1000_TX_BUF_SKB;
 	buffer_info->time_stamp = 0;
 }
 
@@ -3790,7 +3798,8 @@ void e1000e_down(struct e1000_adapter *adapter, bool reset)
 		ew32(RCTL, rctl & ~E1000_RCTL_EN);
 	/* flush and sleep below */
 
-	netif_stop_queue(netdev);
+	/* also waits for .ndo_xdp_xmit() to release the Tx ring */
+	netif_tx_disable(netdev);
 
 	/* disable transmits in the hardware */
 	tctl = er32(TCTL);
@@ -6875,6 +6884,138 @@ static int e1000_xdp(struct net_device *netdev, struct netdev_bpf *xdp)
 	}
 }
 
+/**
+ * e1000_xdp_xmit_frame - place a redirected XDP frame on the Tx ring
+ * @tx_ring: Tx descriptor ring
+ * @xdpf: frame to transmit
+ *
+ * Must be called with the Tx queue lock held, as the ring is shared with
+ * the regular transmit path.
+ *
+ * Return: true on success, false if the frame was not placed on the ring.
+ **/
+static bool e1000_xdp_xmit_frame(struct e1000_ring *tx_ring,
+				 struct xdp_frame *xdpf)
+{
+	struct device *dev = &tx_ring->adapter->pdev->dev;
+	const struct skb_shared_info *sinfo = NULL;
+	u32 i, first, last, nr_frags = 0;
+	struct e1000_buffer *buffer_info;
+
+	if (unlikely(xdp_frame_has_frags(xdpf))) {
+		sinfo = xdp_get_shared_info_from_frame(xdpf);
+		nr_frags = sinfo->nr_frags;
+	}
+
+	if (unlikely(e1000_desc_unused(tx_ring) < nr_frags + 1))
+		return false;
+
+	first = tx_ring->next_to_use;
+	i = first;
+
+	for (u32 f = 0; f <= nr_frags; f++) {
+		dma_addr_t dma;
+		u32 len;
+
+		if (!f) {
+			len = xdpf->len;
+			dma = dma_map_single(dev, xdpf->data, len,
+					     DMA_TO_DEVICE);
+		} else {
+			const skb_frag_t *frag = &sinfo->frags[f - 1];
+
+			len = skb_frag_size(frag);
+			dma = skb_frag_dma_map(dev, frag);
+		}
+
+		if (dma_mapping_error(dev, dma))
+			goto unmap;
+
+		buffer_info = &tx_ring->buffer_info[i];
+		buffer_info->type = E1000_TX_BUF_XDP_XMIT;
+		buffer_info->xdpf = f ? NULL : xdpf;
+		buffer_info->dma = dma;
+		buffer_info->length = len;
+		buffer_info->mapped_as_page = !!f;
+		buffer_info->time_stamp = jiffies;
+		buffer_info->next_to_watch = i;
+		buffer_info->segs = 0;
+		buffer_info->bytecount = 0;
+
+		e1000_xdp_tx_desc(tx_ring, i, dma, len, f == nr_frags);
+
+		last = i;
+		if (unlikely(++i == tx_ring->count))
+			i = 0;
+	}
+
+	/* the frame is completed when its last descriptor is done */
+	tx_ring->buffer_info[first].next_to_watch = last;
+	tx_ring->buffer_info[last].segs = 1;
+	tx_ring->buffer_info[last].bytecount = xdp_get_frame_len(xdpf);
+
+	tx_ring->next_to_use = i;
+
+	return true;
+
+unmap:
+	/* the frame is freed by the caller */
+	tx_ring->buffer_info[first].xdpf = NULL;
+
+	while (i != first) {
+		if (i-- == 0)
+			i = tx_ring->count - 1;
+
+		e1000_put_txbuf(tx_ring, &tx_ring->buffer_info[i], false);
+	}
+
+	return false;
+}
+
+/**
+ * e1000_xdp_xmit - transmit XDP frames redirected from other devices
+ * @netdev: network interface device structure
+ * @n: number of frames to transmit
+ * @frames: frames to transmit
+ * @flags: XDP_XMIT_* flags
+ *
+ * Return: the number of frames placed on the Tx ring, negative on failure.
+ **/
+static int e1000_xdp_xmit(struct net_device *netdev, int n,
+			  struct xdp_frame **frames, u32 flags)
+{
+	struct e1000_adapter *adapter = netdev_priv(netdev);
+	struct e1000_ring *tx_ring = adapter->tx_ring;
+	struct netdev_queue *nq;
+	int nxmit = 0;
+
+	if (unlikely(flags & ~XDP_XMIT_FLAGS_MASK))
+		return -EINVAL;
+
+	nq = netdev_get_tx_queue(netdev, 0);
+	__netif_tx_lock(nq, smp_processor_id());
+
+	/* e1000e_down() takes the lock after setting the flag, so the Tx ring
+	 * can't be cleaned while the frames are being placed on it
+	 */
+	if (unlikely(test_bit(__E1000_DOWN, &adapter->state))) {
+		__netif_tx_unlock(nq);
+		return -ENETDOWN;
+	}
+
+	txq_trans_cond_update(nq);
+
+	while (nxmit < n && e1000_xdp_xmit_frame(tx_ring, frames[nxmit]))
+		nxmit++;
+
+	if (flags & XDP_XMIT_FLUSH)
+		e1000_xdp_ring_update_tail(tx_ring);
+
+	__netif_tx_unlock(nq);
+
+	return nxmit;
+}
+
 static const struct net_device_ops e1000e_netdev_ops = {
 	.ndo_open		= e1000e_open,
 	.ndo_stop		= e1000e_close,
@@ -6894,6 +7035,7 @@ static const struct net_device_ops e1000e_netdev_ops = {
 #endif
 	.ndo_set_features	= e1000_set_features,
 	.ndo_bpf		= e1000_xdp,
+	.ndo_xdp_xmit		= e1000_xdp_xmit,
 	.ndo_fix_features	= e1000_fix_features,
 	.ndo_features_check	= passthru_features_check,
 	.ndo_hwtstamp_get	= e1000e_hwtstamp_get,
@@ -7109,9 +7251,7 @@ static int e1000_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 	netdev->features |= NETIF_F_HIGHDMA;
 	netdev->vlan_features |= NETIF_F_HIGHDMA;
 
-	xdp_set_features_flag(netdev, NETDEV_XDP_ACT_BASIC |
-			      NETDEV_XDP_ACT_REDIRECT |
-			      NETDEV_XDP_ACT_RX_SG);
+	libeth_xdp_set_features(netdev);
 
 	/* MTU range: 68 - max_hw_frame_size */
 	netdev->min_mtu = ETH_MIN_MTU;
-- 
2.56.1

