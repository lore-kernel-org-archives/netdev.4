Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469658;
	b=QOEq+ARm7T32ag773+Wn0MI0ZIEKMAqlzOYOusqh6HAs88jIf50B7I5Are7Eua4Sqhvy
	 w2JSbz4REcVjfKJJ4OeUz30bLPeI7/EXElt+3ZFd8uhlothJsua3cnWXXy+xX1207SdLp
	 utCevnqY6RFRM3Q2seClaFyKBP00hlywpvf4b8A+/4J58zPAfUEwYegGyV4l8nmHbHKjH
	 jBNttCkdliYjHL683tXqWyQkMgwKxTgpYk+7n4YyERYwg7i1VfqwaIfwbi/cRPtuCI/NV
	 osPbimQqt7it0p/MKth979RbFYbwURNKzecZPYFD3w8QuoQsMDHBXI4K6JhzfDFepSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469658;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=oUd0hL3wUJoJFf4qSfEIaBOFOok27O0ZKAHHO6ItlrA=;
	b=1llBve33QP7q1xBmr1gshxgzN8wJGt2JAeZODO/kZCofMgnjtS9mvvOJOuYb2/Frq4+6
	 5yElyQeoJIfA2X/OFwFPlgFZWY5/Kb7OV9k5IYdYf7au9KkQoi8+VtR6VbVhWmJCbI3El
	 S2PAORwyzc9H3OpRu5cGMaKAIvmkWlKKlBPQoJH4FacbGqIwF0/yosiLgGe4XrMiBQmyG
	 slN2cFSBMOpvfgm0D2DEqCB2ooL4YOmR8wBHBYzHaYWjgpJLJ6tKfIsuYiI82sIW6K14B
	 bZ4Od7wuXi9cj4PWWMJxRX08Am2dMt2EGUEwZruYhcUHTwuhhLOralp+IDWs3SM+vqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KtSJNpnT;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DA4B606A684
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 14:54:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DA4B606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KtSJNpnT
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so42254585e9.1
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 06:54:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798469656; x=1799074456; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oUd0hL3wUJoJFf4qSfEIaBOFOok27O0ZKAHHO6ItlrA=;
        b=KtSJNpnTFNS4khx7l4bp5G9oiN6uQRth68JjLOJ7Q5B83Po64h52/0mI5g5IQ6xUty
         rgWD6HXysIJVoHnUm8QDoNWB9xzQL+Nkkt6xyQpC9hYtgp7YjajkT+CbF3sYOEcRCGTz
         9Gs0OwZI0chcQg6KXgRTgnLoPyzl7xAgs3CO28EbrKJZeAWM2Ulz8Kug+8WL+eQkNcoJ
         t8/W76tG2P8hNBn9KtTFrvGJEe3q9A5djEKFa6lxdeG8iHf7afUXRG8IgFRmp9xc85Wi
         UMMOCEpuA6dg+AIz8otXyrjgK88gblFq4+MUoCEVOqdnXmPOBNiGDjlhpgnz/uo5qOLH
         n9CA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798469656; x=1799074456;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oUd0hL3wUJoJFf4qSfEIaBOFOok27O0ZKAHHO6ItlrA=;
        b=zVnLBQi/oA0th7eqdsZ8xK6VQ7Py0SDPYwg9QkqKpLRT6PdO0xWoGNm4qb5Kwx5yst
         12q1FM1z46YrtJn4INwmMwOSyvADFnJPFzRA0YQvhPRCDJJrKt+awnrfOIM431bPw3I5
         5eLwtlJp9rveiMTapTQMJYgPhmMc8pq0HJkL6XflY3VKNlJfr+n91CpZj/IeuYr5k82q
         My1njG6jUKL9lifE06FHS34BVAOCZhrXRm2Qb3llSMhEmPhBMBskxdHe83O1s3cE6TId
         DqFfJh84p3RoYbMUN9+Bn733BwDa1XT3OXqmqLVouCd2eMeQ+TBenPUxtDfaaMvG3W+A
         jdRw==
X-Forwarded-Encrypted: i=1; AL+hErFkteQEbx3FQ6S+k1XwmBKJhwp5OZnDkGDgCr1tsUp6iYTDl3NSLtURDdjR5dMNRdCBVY54ykE=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+BKVIRU1iSZM94flZVMn7MRFA0bKaHvyMuM9frlvvMcQH58tZ
	5pFgE/8PofCH5SiPRES2Epx1lQTONgEhLu0nIRFE4Kyz+FlIdmBt+8DZ
X-Gm-Gg: AZFdTZfB3ZQ6gMFD2yXNI9V7mxknMDEVpesQcyCqg592mOCF3bUBTRPmN+Q5KFzRz8p
	rvklJxPzwl6JWvkT2t3i96h8UVVX4Q9b5EokgQWTCIJNJ9S+aKlc2/Y4MUVPaYl/k6V0JWHeR1d
	9jQru1MjprrKK0/GTx0a3qqctr3fYlGVG6vHWpTz6duygN8WmsAzd0aE+geEFl+K9xntUyYvnup
	6nkIC5iDinegGWB519aENCZVlvSOe0o5QTORXXVbR2r/lvEvRj5JTjYmNhN5MlOoYZDYjk6Zlqi
	gJG6SooJ7vPd79ZN3Y/jJt/aiPiEEleqrOHyLIWE8qI8g5sXGV+jlHyw2WxmkMCr78qOSmryczZ
	gCuzqT+8+iAbjJer3LGln8dpJYVdZiKFlzA8MGegEFd3oTwIdUH5vC75TusdW05ZCVxQU+q3GY2
	1cB9O7JHWsgLwjsGCCEFcApycBXyvReW35iphdrXEbZM9y/uvCkdOP/sD27ZT/f4jp1H20Z/PWW
	4no6i1eIHjhmlVhlTNF+swH31ZUTGOYurx1I7yawwsDF0ycRDzFo4MlEQeQTkQAVMyDlxr0Zx72
	bK6skApIyprotiUY1lkZwOMV5Z22vBbrUDvnU/Ex7ydE6MrXqeMVEdYFRTWF4tUvzdYB/ds=
X-Received: by 2002:a05:600c:8708:b0:4bd:ac38:3db8 with SMTP id 5b1f17b1804b1-4bdcf8d62e6mr322090185e9.24.1798469655858;
        Mon, 28 Dec 2026 06:54:15 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4edd25sm706914785e9.11.2026.12.28.06.54.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:54:15 -0800 (PST)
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
	Dust Li <dust.li@linux.alibaba.com>,
	netdev@vger.kernel.org,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org
Subject: [PATCH net] virtio_net: fix out-of-bounds send queue index for XDP
Date: Mon, 28 Dec 2026 17:25:29 +0300
Message-ID: <20261228145343.299794-1-omermetekaya0@gmail.com>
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

When there are not enough queues for XDP, xdp_queue_pairs is 0 and XDP
has to share the regular send queues. virtnet_xdp_get_sq() instead
checks curr_queue_pairs > nr_cpu_ids, which can also be true in that
case. It then picks sq[curr_queue_pairs + cpu], past the end of the
array, and does so without the tx lock.

Test xdp_queue_pairs, which says whether dedicated queues exist.

Found by Sashiko. Reproduced in QEMU with 8 queue
pairs, 2 CPUs and XDP_TX: KASAN reports slab-out-of-bounds in
__free_old_xmit() without this patch. With it, XDP_TX works and KASAN
is quiet.

Fixes: 97c2c69e1926 ("virtio-net: support XDP when not more queues")
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
 drivers/net/virtio_net.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
index 2b58b7e4f059..ac87a87574ef 100644
--- a/drivers/net/virtio_net.c
+++ b/drivers/net/virtio_net.c
@@ -1589,7 +1589,7 @@ static int __virtnet_xdp_xmit_one(struct virtnet_info *vi,
 	return 0;
 }
 
-/* when vi->curr_queue_pairs > nr_cpu_ids, the txq/sq is only used for xdp tx on
+/* when vi->xdp_queue_pairs is not zero, the txq/sq is only used for xdp tx on
  * the current cpu, so it does not need to be locked.
  *
  * Here we use marco instead of inline functions because we have to deal with
@@ -1603,7 +1603,7 @@ static int __virtnet_xdp_xmit_one(struct virtnet_info *vi,
 	typeof(vi) v = (vi);                                            \
 	unsigned int qp;                                                \
 									\
-	if (v->curr_queue_pairs > nr_cpu_ids) {                         \
+	if (v->xdp_queue_pairs) {                                       \
 		qp = v->curr_queue_pairs - v->xdp_queue_pairs;          \
 		qp += cpu;                                              \
 		txq = netdev_get_tx_queue(v->dev, qp);                  \
@@ -1621,7 +1621,7 @@ static int __virtnet_xdp_xmit_one(struct virtnet_info *vi,
 	typeof(vi) v = (vi);                                            \
 									\
 	txq = netdev_get_tx_queue(v->dev, (q) - v->sq);                 \
-	if (v->curr_queue_pairs > nr_cpu_ids)                           \
+	if (v->xdp_queue_pairs)                                         \
 		__netif_tx_release(txq);                                \
 	else                                                            \
 		__netif_tx_unlock(txq);                                 \
-- 
2.43.0

