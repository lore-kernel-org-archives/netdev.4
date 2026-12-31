Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798746884;
	b=wxVbmVFIpUddSwpSSbO6ZnYUL2ssRv5w5mYNiKmkdxKnSpePynGnPAPaIL5KkGcFEFfC
	 73YIJmvm8PPYJI21Tdyz9OeM2KQGP5XKGB1+Ejs8bRuAmGilSoXAcauBRfWtg98FveyVq
	 LtL8ZI7t9AipknafesiRN8kKjYHKxebPmqmp2o6Vmen+9/7CyNujDK9DU2n2USN9ox0ni
	 CY8Dk7k5vTyze8zzzaXMnXakdEz2j4/Tptwb2tSwkWBRRRaOBRS99UZdgiSLvT5qykEYb
	 5NyZELFfck1Y4BPrfbSBs+OqYyhnp8Z4hbBU4o1j6LU2TQiBaavnlJDhGJSHpgub3Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798746884;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Xd+lMkM4GqYlnwu8+yONpOOR0f81ctYkRXq5VR9KqNQ=;
	b=jH3qaWuYgfcrfAZjU9Zzlcti0KCdPzIFmXsWoZvlwZNLJBZV7We+DMAqhPr0nub6Rw+X
	 g1APyYX94jiJz2rkH6dIS1ZBV80ZUWkN4WUhiZzRlEpgWqA615VsitpnL5MllNFSpwDRB
	 3xch7EDU1CnIajq93EBiD9e1GbGxbrqj81uwBRPNL1yQ9ZuG5kzj0pGqT2v885Yjwxsiz
	 XgHlkcQjeUovdP2ym6190WUjrAsnccWXFmmvltCz8BTwS3M30uEZQBcv4uk15S4l+UPX+
	 oavroKAE6FkwNLdDyNbhbYsjrvOeSP4YD64Yc67NceCLOXz28pXfsp2/LftyT/Kkk1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MSRC7Ukd;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E095A606A692
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 19:54:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E095A606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MSRC7Ukd
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so72333035e9.1
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 11:54:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798746882; x=1799351682; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Xd+lMkM4GqYlnwu8+yONpOOR0f81ctYkRXq5VR9KqNQ=;
        b=MSRC7UkdW6A0g53lbX/rhH0qS0bcyICFocpd4BuEWE4YDgOtj6+WZL4Q3l2ksjkjG8
         ObSNsmnWx1JI5FHziiuns+0cJQFGMurWRZkZDW+PkIDY9QcTUK3ps/t6o7EloF68nlW5
         +iapdW/CLg7vrHA4yhCCwzyvd1DTpzskOWEtRWKKpHK1eReBcg6o/3w/KiG6MnA6z/9X
         ElX3fHhDvqZ0LcXUEkk5Zef1I/GxGLcHd/nWdHh5cL6N3vAkdQfhDpcuIeq539ADAFwH
         mcH82eQeMQ/RhRc/vFZw/SLuIxIJK1FgKMmVde54rWKTZ5Qc2dllT2nfQ5JfI7ZJN6rU
         IgxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798746882; x=1799351682;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xd+lMkM4GqYlnwu8+yONpOOR0f81ctYkRXq5VR9KqNQ=;
        b=StR/EIjVjCuBAuF9z0ByMlUSH/vDi2/A56A9PwOPgv3xeNgA7Kdgev0mFwh4xNzlHS
         itv5gd5OWhNxbFDASkkHkMwPDk3Vu1vxXsnho0bmf1g4cJD1g1IY6Bs5wKmy3cFdtt4t
         Uk+WMWKjDey813lu4vqluYQGe1MeZj1/Nr1btlkr6bnmYGejlV8gF+phDELZXVvIFYrK
         oQxIoesk1qa/6zGcKKfCM1euHgRp+QDsXlCsLDncidzs4mSC2enGwfUWoGIELatpZ1FA
         IhgccfvoD4KMS5Wo/9LXY+eWfZPNUVM/UozNE7tfM70J37gQNPrzZiY8jjyIalc9Pu9O
         yTsg==
X-Forwarded-Encrypted: i=1; AL+hErFWEFSQf46GpQ3fAalGphNmNCAUYMx5eWtKgdzauAoK0jetqgn79b25CJ2BAoIZhJ16kVCplJw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHstf5MVouSCAWOJPydP8yyE4jxL1GFnTSSS3431gA5PxFojYyC
	Li6GYDfhowpGXHyQQXN5nDSsPXX6Yt0/uktFdWJP2NZbX8wL0KXutuA4
X-Gm-Gg: AZFdTZfk6A1a9nug6xrXgu+eok83j48nVPABkgIigOipJFi/KWC2s2yyVQRebg9hbLE
	FbDHvauhIyQCYPFUcHm04CuoWYDuN9i6kOQCDIFDsOiZM9E0dSxwVXroe03yrqoWLMeE29lFtzG
	DLiw+uQ04xBpXdSK5CwP0iWmZNkzh3HMLQ1F01fFhcouaEVAsOoz1667aO9nqaOXUwZ9XfKbkCc
	gi/qvQ1mGdJoP2IGrGbcY9BjD4JbR/9A1ETkGV9fm7j3tL47FwrgKxVlly66WDCBoDzcJ6JIRUw
	ST5NTyLULzmPhI1YRXu7JRopBNc5QOShBQFHNCaBcQYeLiQQ5VISUhWYFMulVw0keLL2o0iytYm
	49Ni9sNoJ5sKzxRGq8pjaWczDNO6/t0Smn9iHOVQYr/18y6mTVh7VN+5LuRrtTv3iKtO4/LyIHm
	UT7qyl68zzMg4ZUbVxsKcEdDpeBUPFCeNNnFoVPs1SWR0nVrsi0jqdB6epqd2jz20O1GdcLHm/L
	kxliP8Z+OWFIy56buHmd+BZBqxR+qLRFAOwDQhPVJVa4G1Rqn//FtYrBr2BLw7oAd3tDhvPuk6Q
	506HgLsrQC2yG2anTRAKznYFlmhbSCQ0LPDdsbq316MWeRt1
X-Received: by 2002:a05:600c:34d6:b0:4bf:4898:2f20 with SMTP id 5b1f17b1804b1-4bf4898306fmr46002865e9.0.1798746882169;
        Thu, 31 Dec 2026 11:54:42 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f01653ea71sm62134010f8f.13.2026.12.31.11.54.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 11:54:41 -0800 (PST)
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
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Andrew Melnychenko <andrew@daynix.com>,
	netdev@vger.kernel.org,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org,
	Dust Li <dust.li@linux.alibaba.com>
Subject: [PATCH net v3 3/3] virtio_net: fix out-of-bounds send queue index for XDP
Date: Thu, 31 Dec 2026 22:51:54 +0300
Message-ID: <20261231195354.463712-4-omermetekaya0@gmail.com>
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

When there are not enough queues for XDP, xdp_queue_pairs is 0 and XDP
has to share the regular send queues. virtnet_xdp_get_sq() instead
checks curr_queue_pairs > nr_cpu_ids, which can also be true in that
case. It then picks sq[curr_queue_pairs + cpu], past the end of the
array, and does so without the tx lock.

Test xdp_queue_pairs, which says whether dedicated queues exist.

Found by Sashiko. Reproduced in QEMU with 8 queue pairs, 2 CPUs and
XDP_TX: KASAN reports slab-out-of-bounds in __free_old_xmit() without this
patch. With it, XDP_TX works and KASAN is quiet.

Fixes: 97c2c69e1926 ("virtio-net: support XDP when not more queues")
Cc: stable@vger.kernel.org
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
No code change in v3 and v2.
v2: https://lore.kernel.org/netdev/20261229175058.577998-1-omermetekaya0@gmail.com/
v1: https://lore.kernel.org/netdev/20261228145343.299794-1-omermetekaya0@gmail.com/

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

