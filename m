Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798746867;
	b=VWO6NXb1XdDs1l9BQXU3HZ+GifeuHMUHWQQtTFuwzDcB7nhnUL8nuPiFiWOjEvohFRfn
	 feUYTbmfQRfzdK5G0l10+2SmAT1EofBufPh0D2blPrv8YvCSYTbKFxSil+qxvkfxZGuSI
	 tksMyebV+dNDqbpkE/cza9V3JJTe900+eB94TiTna1YnrPwCKM+sUylsMtsX8k7/hMEHx
	 jMho23zF5Y5Zrdllt4HFQuO3Lmfuuuu13JGgQty040fxjy+l1URWF30G8E2vy/U0WeZve
	 ur7WPmPYO7ZI5mM0ztkGyTMsvkw7tDtCqnMbr/3U0pB1OQ/ZXEFja/lbdUZ3VH4pWAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798746867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=mLWbrhJDjConkWkPkE9tqXTAPuktEgCMLz0UjmwJWwQ=;
	b=o96iMTArs5PeUkg7HxDcgb56xFFVPJrS2rE58DBWYYF9mdU14dyi5/klhEIPrcwBCJR1
	 8ZeZWpW+XQ44xDtBu3Wic8JElWNIczIYjX/nF6fECqiJUf9tMMZrk7FZAzj0riYjz2w+E
	 lCeczTWg7xD5kk7n9FSu216H6qdfGoqmJxhPBylvcwOtoYy9qFJ5jfenYhFFnuYRSQ9vb
	 1XVBIR04HVLWbOKqldwbiuQ+LI1Wq0A28p8YZMut1/8u/EdK/x9SpwAGIPtISwKN17cGc
	 B7+7mV/YCzmsKaVEUAo9xe0Mv+xY7KwatOjhP5vENZcFHzY6icA/DSYqofsH/c2ZHvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="n0/H72Dh";
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89CDA606A685
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 19:54:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89CDA606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n0/H72Dh
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4f16b711e33so2759686f8f.2
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 11:54:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798746866; x=1799351666; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mLWbrhJDjConkWkPkE9tqXTAPuktEgCMLz0UjmwJWwQ=;
        b=n0/H72DhIDXvcGKvcjO2ibNes/cRC5HLxkrnpJcKlqHXHYsGQrgGpgL0LLlLGMe1oD
         Ir33EOkc8RX89DqJu/YdklFtMujAS8puXFlA/5AvOUeZXt25lvvo8Y606RwVdlfWBToI
         xe9WJSSkQ2o3U39bkZy7wfL/Wdgn6/+QhgTZDrfaQ6WPNK23SccNHn8FJwtpMgZU91vG
         ET6S6gFmUhnc6sYMtrMyNGMu4p6jHknAg0CiTGudeEC/p0WVQCIGM9R3K20oh9ZmlRsm
         GA3rdLGmCAjmvjq6J2XcGxrcru87tNbKMnc8Z0Q1p3oL2n6ylV6rTTqE7tImkLBX891g
         +/SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798746866; x=1799351666;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mLWbrhJDjConkWkPkE9tqXTAPuktEgCMLz0UjmwJWwQ=;
        b=SUUOpLXZJolorcXuo2R3f+k3reLYp8ivKvfMVQURVNiPvZVzO9LifVwxvvpnb/gUKy
         JQWUmCDKEsKSwYqzWfzaNBs1diGepp4aeoypcIFzPHXFrbBow1i4qCrL+0W3CVb9pgkA
         KBsvg+qpXMm3OiRTYCCbWKnuJfpWghclOQIV8DpNkQrvzRza39bXoxWrBB17n6oBMqRA
         0acEXcYUZdsoO53T0ZpknmXs6pQyWanonilV5Vf8EptwG0D+ijHNucPK+5U5GoWLP7Xh
         y9rGdqSpe1Lw1ZLKKlC4QIpssfwMGG2W6Bom46q/lZLhaFCrAlyP5j6z6VphinF3JHzl
         Ikig==
X-Forwarded-Encrypted: i=1; AL+hErEzc31gz9vXi1FO38cnB0Cg1cXjGrnGKiKbkLfuyKRpJ/qbeM16h7W9R3XF7Zf+q556nFaJKLE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGlGnqsv4cKHd+6QHVsZJGgAhx0V3CTDDYyqmIMOQWaiE6PQH/O
	dPvEhpfTwcCeAVSEqk4+XrngbSPKFeiKc7B4lNaUz/ca4apTAhGnstiF
X-Gm-Gg: AZFdTZchJQ5OHUc0jHb9ozuPS02s9BvDpVOP3e6QelhTUCaCIBSHb+eFBBK43bDn7pd
	1jX2iwSMxitn3vOn2pDPAIwRzbS+uReXyvbOccMV5zTVqaZ1kl5nms/+kmq3XR1kEOYtxqAoqg5
	+dFORj4Aq3KebTFBWdiBtjCm2+a99gn3aNWcBn7WM3P1jrM4T5BufzXDMjfTRScsvwI3v2nDkeq
	6/6d0PGhXkOePj8BYG5gJp+G5c34rgpbXJhaRSZH1JQENcp91i9xo6/BouradqgKqMscTdDTAlq
	tWPLEzo16Q9ZpGsBR5bxBPo+OSr9K1cTLlPrvIR+19bZOKXfTJPymnG0h1ZBFcsUhkdsV+0xyUP
	NbdNELaxE88Nm8g0KBD4skiaXxU2dhs8RWsE+tIVVKRSYp7UYivmOpSib/8EN4mj8evRopkKcr7
	QyWc3duViRhbw51fJ2HdT0DhVvH2XJh8xgHqWn2PGlaqT+9/bVKF3U5aYXTPFsxefDZFG9ytM61
	RYA+HfG6mgcEOVJn+ZmDjuW9kLCYWTNVJsstnpyeO4I+RN/QC491smlVtPtqmI68oYDSWLywlYf
	uZ3cGlsuTFxJEvHzwevSxxHg5+fGGV7tLUxrbknEwH2SyHWM
X-Received: by 2002:a05:6000:4201:b0:4ef:6649:4c97 with SMTP id ffacd0b85a97d-4effbcba0d4mr44971437f8f.10.1798746865856;
        Thu, 31 Dec 2026 11:54:25 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f01653ea71sm62134010f8f.13.2026.12.31.11.54.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 11:54:25 -0800 (PST)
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
Cc: stable@vger.kernel.org,
	Jiaming Fan <fan.jiaming@hotmail.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Andrew Melnychenko <andrew@daynix.com>,
	netdev@vger.kernel.org,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org,
	Dust Li <dust.li@linux.alibaba.com>
Subject: [PATCH net v3 1/3] virtio_net: set the number of queues without VIRTIO_NET_F_MQ
Date: Thu, 31 Dec 2026 22:51:52 +0300
Message-ID: <20261231195354.463712-2-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231195354.463712-1-omermetekaya0@gmail.com>
References: <20261231195354.463712-1-omermetekaya0@gmail.com>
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

A device can offer VIRTIO_NET_F_RSS and several queue pairs without
VIRTIO_NET_F_MQ. virtnet_set_queues() then does nothing but returns 0, and
its callers go on as if the number of queues had changed:

- "ethtool -L eth0 combined 8" succeeds, but only 2 queue pairs are used
- attaching XDP takes regular send queues for XDP queues. They are not
  cleaned from the RX NAPI and stall, and the netdev watchdog fires. The
  last patch of this series selects the XDP send queue by xdp_queue_pairs
  and would then also skip the tx lock or index sq[] out of bounds.

The RSS command sets the number of queues too, through max_tx_vq. Use it
if VIRTIO_NET_F_MQ is missing, also when the user has configured the
indirection table, which is kept. Return an error if neither feature can
change the number of queues, and let XDP share the regular queues then.

This also sends the RSS configuration again after resume, which was lost
without VIRTIO_NET_F_MQ.

Found by Sashiko. Tested in QEMU with mq=off,rss=on, 8 queue pairs and 2
CPUs: ethtool -L takes effect with the default and with a user configured
indirection table, and XDP gets its own queues. The watchdog stays quiet
under XDP_TX, XDP_REDIRECT and regular TX load. mq=on with rss=on and
rss=off, and a single queue pair, still work.

Fixes: c7114b1249fa ("drivers/net/virtio_net: Added basic RSS support.")
Cc: stable@vger.kernel.org
Suggested-by: Jiaming Fan <fan.jiaming@hotmail.com>
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
Changes in v3:
- Fix virtnet_set_queues() instead of only virtnet_xdp_set(), so that
  ethtool -L works as well
v2: https://lore.kernel.org/netdev/20261229175058.577998-1-omermetekaya0@gmail.com/

 drivers/net/virtio_net.c | 31 ++++++++++++++++++++++++++-----
 1 file changed, 26 insertions(+), 5 deletions(-)

diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
index 5eef2c3159..21c977bbe0 100644
--- a/drivers/net/virtio_net.c
+++ b/drivers/net/virtio_net.c
@@ -3777,6 +3777,12 @@ static void virtnet_rss_update_by_qpairs(struct virtnet_info *vi, u16 queue_pair
 	vi->rss_trailer.max_tx_vq = cpu_to_le16(queue_pairs);
 }
 
+static bool virtnet_can_set_queues(struct virtnet_info *vi)
+{
+	return vi->has_cvq &&
+	       (virtio_has_feature(vi->vdev, VIRTIO_NET_F_MQ) || vi->has_rss);
+}
+
 static int virtnet_set_queues(struct virtnet_info *vi, u16 queue_pairs)
 {
 	struct virtio_net_ctrl_mq *mq __free(kfree) = NULL;
@@ -3785,8 +3791,8 @@ static int virtnet_set_queues(struct virtnet_info *vi, u16 queue_pairs)
 	struct net_device *dev = vi->dev;
 	struct scatterlist sg;
 
-	if (!vi->has_cvq || !virtio_has_feature(vi->vdev, VIRTIO_NET_F_MQ))
-		return 0;
+	if (!virtnet_can_set_queues(vi))
+		return queue_pairs == vi->curr_queue_pairs ? 0 : -EOPNOTSUPP;
 
 	/* Firstly check if we need update rss. Do updating if both (1) rss enabled and
 	 * (2) no user configuration.
@@ -3821,6 +3827,19 @@ static int virtnet_set_queues(struct virtnet_info *vi, u16 queue_pairs)
 		goto succ;
 	}
 
+	/* Only max_tx_vq changes, the indirection table is set by the user */
+	if (!virtio_has_feature(vi->vdev, VIRTIO_NET_F_MQ)) {
+		old_rss_trailer = vi->rss_trailer;
+		vi->rss_trailer.max_tx_vq = cpu_to_le16(queue_pairs);
+		if (!virtnet_commit_rss_command(vi)) {
+			vi->rss_trailer = old_rss_trailer;
+			dev_warn(&dev->dev, "Fail to set num of queue pairs to %d, because committing RSS failed\n",
+				 queue_pairs);
+			return -EINVAL;
+		}
+		goto succ;
+	}
+
 	mq = kzalloc_obj(*mq);
 	if (!mq)
 		return -ENOMEM;
@@ -6110,7 +6129,7 @@ static int virtnet_xdp_set(struct net_device *dev, struct bpf_prog *prog,
 	unsigned int max_sz = PAGE_SIZE - room - ETH_HLEN;
 	struct virtnet_info *vi = netdev_priv(dev);
 	struct bpf_prog *old_prog;
-	u16 xdp_qp = 0, curr_qp;
+	u16 xdp_qp = 0, curr_qp, max_qp;
 	int i, err;
 
 	if (!virtio_has_feature(vi->vdev, VIRTIO_NET_F_CTRL_GUEST_OFFLOADS)
@@ -6140,10 +6159,12 @@ static int virtnet_xdp_set(struct net_device *dev, struct bpf_prog *prog,
 	if (prog)
 		xdp_qp = nr_cpu_ids;
 
+	max_qp = virtnet_can_set_queues(vi) ? vi->max_queue_pairs : curr_qp;
+
 	/* XDP requires extra queues for XDP_TX */
-	if (curr_qp + xdp_qp > vi->max_queue_pairs) {
+	if (curr_qp + xdp_qp > max_qp) {
 		netdev_warn_once(dev, "XDP request %i queues but max is %i. XDP_TX and XDP_REDIRECT will operate in a slower locked tx mode.\n",
-				 curr_qp + xdp_qp, vi->max_queue_pairs);
+				 curr_qp + xdp_qp, max_qp);
 		xdp_qp = 0;
 	}
 
-- 
2.43.0

