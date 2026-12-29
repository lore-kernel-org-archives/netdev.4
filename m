Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798566684;
	b=h5OIhIdcwrdKDxyfWgesE7deITvWUfmj/qtnI5k7LRKcX2QFzXjp7ZjNZZzsmWyhpmlt
	 s9POzo455wTXsVP61Ju6r3U+kiJR/M8M7jDYHz5tfj7ZnKglqIHO4Esjs0ihTbQFoox4N
	 0QxXhRT9eRqh9SQPpteM9BZB1vVHjwi6aYwkAI0DU7i88NIfG5PoOGZnCCqHhS6NuQJsF
	 85mmnxldZPhrM2P9q0/sSjJD9gIKGCLQzv16X3nou/LFPDDJR3M9HGr688csjBvXvx8K6
	 /rYxyitFt4NasQVWCn3qQ5J9eN06ng+qV/AcuyrZ2JflAI4jd0j0J1koI37hlH3YA2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798566684;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=/h3uRwr7LAna6RsuuKS671sQIJ7c6XRkd6v0hX5tCfk=;
	b=XtNm/1mdfZa1Lxu1u3nPRNYSiHQkessraVtyVVKRgZ2+kWHa5V+nFB3IjeNcDZAj6zcu
	 w2NwweIf+WcoCPueLLvGn9VLoKDGuYBEj2qaRCVe64VskTe1S/ITo3jKSpHBktTG1XU6H
	 B/5yhl+CuoNVY1zvsBuPuoNULFKhxiVSZWBbRPME4BvidZ/DnhtMeTUxgWJ5JSNDdBslE
	 6BCi1wxyjpE1Fr2ESws2Xtq3uBT5Y3uPTxzw/4sxVddazxBXLuDANtUN438xbOyOp3ORt
	 /ftOhC/vxKC5dTQ8/XCIgN7RJp+5A0Z3f3jBR5AkssLQooXQcSL4u2mJyw3Bc3bjehg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rDSoigdm;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4493606A335
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 17:51:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4493606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rDSoigdm
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4f16c8604f0so1082728f8f.2
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 09:51:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798566682; x=1799171482; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/h3uRwr7LAna6RsuuKS671sQIJ7c6XRkd6v0hX5tCfk=;
        b=rDSoigdmzV2K8cNn2455g9UDBFJTzO989YGf/zn5nK5ViidFM0VFbOpe8dHedlbKWb
         QeeLnb2037AnEeAlgcHAiCrj1jDo8lZaITIxXN76RZXGZacLAXEMZ0LGUVtB0tQPrrzW
         2TPOqX3fnqrOh4gMF9bWOQFlzgTal33IXjkntBUNqCimu/Q+7TmH7HnznwZ1d+tftV0r
         g5+0OTGV3hkfK0o2u2g1F8zk5oYTWpiu6k3Nm8D3kvQLsd/5KFG98OZq0nS4CYhWju/5
         PqS+XnsV/5ioq3tT4Bmck0DMJ01LJr+erklXifVT2tlTXv/7PsjO9IgUX75taDGARg26
         /F3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798566682; x=1799171482;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/h3uRwr7LAna6RsuuKS671sQIJ7c6XRkd6v0hX5tCfk=;
        b=mjn/G4Bvym5Az8XJBv5z3IVloh8rTujKnZeF8ByqiufqsycB5EMe32PuEVM0/xR6AB
         8az8ympcHLZP95AeExXeI4ifrzUZWJYO48KA7wuUCBmv2OW6UMJ/mXd++fUZGBGAIW05
         tTiG+YJoHqSmdt9d7Gr07JK3IDICDaO7qaf61imV1HAxw3Li2H6/w5Kgo7FIjTfJGfGq
         A4H9+lt5UNO5FyQUmj2GzQTbdXp3qyxynTzsNmzwLwxstw9UAicD1QTMtEGmiH2DcRrw
         ClkMswOp7clMIQ7+bIaG7OMxpA1Ex2grDTU1Xr2Qwcuva2HbIKiuzdPTJQXH6qxqq2Zu
         ENsQ==
X-Forwarded-Encrypted: i=1; AL+hErEhlqyLETczQ0tXBIqgFJsrnGQnDCip0Nx2izrTJnj5FlgpKxNBHG4eCMwvX3s8dSr8GLVePnk=@vger.kernel.org
X-Gm-Message-State: AB4q+uE2q08m3UPWUET7GAbB3QkQdyTZf1r4CWL1037oHljpzut7xK9S
	xUS67mu6FtHe+dpNxHSyP1XWhStPrZ27vZAxiPn64IqaAvgTohGxz8pP
X-Gm-Gg: AZFdTZf5PIWummFkO/RzvUREjKWJbGI0VRIq9PB8kMj8BBgsV986lFz/I0wsexOx2et
	sPIkvgygnZev6gvjCqSVu5mbxTldko7i7IqqBUAheWrPBIJrVniagXQah+LbNB5rX1odNbui/Me
	0uhPCKgy1v/1iIYhwXzAJhGuh6IMZeR4O43FkpXo02m0cRdFOz2G8GIsVmxbnVKUBCIeP7UkZu0
	2dJXtPWgNeb2TAmVGUxAjAMv0+gsPBjNiTxi9nayh4Ary8+g1fAiWFw8uKwTf6x6/DKPrgdiVy0
	y3KVAyOgqZFUoqVZHDH7BDPdQqPro0HQNd/DonbjIrph8AzIOkcusbua/aRXqB7XVN8LIEc7duD
	M5iEAdi7TRqWx89ApYnJzdt60U/lwdIEkZt5KH+OLsgU8o9r6o8GXdoxIHaqzWjCCiolzpFDVkh
	P+ojZy0bWVmo0FnLl92wmzBcHZDCSdfsHgv85O1Rrh3qH1HQhg8BFXykP4jqV1d8iJsvVYMlsoa
	g/K1cyl0NGpb6VLTH+WyJOlDQQytSj4TFey4XuNJCvKUD89nNr57i3Q2pdwtVTa29bR5/kAtTpl
	fHnB0H8ZWt4P4acvnS+LyIWHOmPIiNT46wQXEUTOdE2gXD+L
X-Received: by 2002:a05:6000:2510:b0:4f1:6d65:c3c6 with SMTP id ffacd0b85a97d-4f16d65c7fdmr11885369f8f.50.1798566682176;
        Tue, 29 Dec 2026 09:51:22 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f16cdb738dsm13267393f8f.22.2026.12.29.09.51.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 09:51:21 -0800 (PST)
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
	Andrew Melnychenko <andrew@daynix.com>,
	netdev@vger.kernel.org,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org,
	Dust Li <dust.li@linux.alibaba.com>
Subject: [PATCH net v2 1/2] virtio_net: do not count XDP queues without VIRTIO_NET_F_MQ
Date: Tue, 29 Dec 2026 20:47:53 +0300
Message-ID: <20261229175058.577998-2-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229175058.577998-1-omermetekaya0@gmail.com>
References: <20261229175058.577998-1-omermetekaya0@gmail.com>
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
VIRTIO_NET_F_MQ. virtnet_set_queues() then returns 0 without changing
curr_queue_pairs, but virtnet_xdp_set() still sets xdp_queue_pairs.

is_xdp_raw_buffer_queue() then takes regular send queues for XDP queues.
They are not cleaned from the RX NAPI and stall: attaching XDP and sending
regular traffic triggers the netdev watchdog on queue 0. The next patch
selects the XDP send queue by xdp_queue_pairs and would then also skip the
tx lock or index sq[] out of bounds.

Share the regular queues if the number of queues cannot be changed.

Pointed out by Jiaming Fan and Sashiko in review. Reproduced in QEMU with
mq=off,rss=on, 8 queue pairs and 2 CPUs under XDP_TX, XDP_REDIRECT and
regular TX load: the watchdog fires without this patch and stays quiet
with it.

Fixes: c7114b1249fa ("drivers/net/virtio_net: Added basic RSS support.")
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
New in v2.

 drivers/net/virtio_net.c |   10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
index 5eef2c3159..8c805c1f3f 100644
--- a/drivers/net/virtio_net.c
+++ b/drivers/net/virtio_net.c
@@ -6110,7 +6110,7 @@ static int virtnet_xdp_set(struct net_device *dev, struct bpf_prog *prog,
 	unsigned int max_sz = PAGE_SIZE - room - ETH_HLEN;
 	struct virtnet_info *vi = netdev_priv(dev);
 	struct bpf_prog *old_prog;
-	u16 xdp_qp = 0, curr_qp;
+	u16 xdp_qp = 0, curr_qp, max_qp;
 	int i, err;
 
 	if (!virtio_has_feature(vi->vdev, VIRTIO_NET_F_CTRL_GUEST_OFFLOADS)
@@ -6140,10 +6140,14 @@ static int virtnet_xdp_set(struct net_device *dev, struct bpf_prog *prog,
 	if (prog)
 		xdp_qp = nr_cpu_ids;
 
+	/* virtnet_set_queues() cannot add queues without VIRTIO_NET_F_MQ */
+	max_qp = virtio_has_feature(vi->vdev, VIRTIO_NET_F_MQ) ?
+		 vi->max_queue_pairs : curr_qp;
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
