Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796691909;
	b=mmXOXQcOKfkzfFC00pyE07btpWVr+Hw3ty+0X8tWlaoT0rD4sJvrX+8S7lQa14avx181
	 kWp3Bx0fCBJ9Fky8Rj/xKQHFXVQdjPBPqWEw3JgmNnJkUmwWtpxwjps2Rph0htgPr8MPV
	 PnRQbOPY80lfcQHFln6ALKSRRGk1tpvm1UxkmMmmjXVXzGXIkH23gPdU/jlpLhu6+DHV6
	 bxARdSgw5N0ZNaT9rgf0gyuoHJA4ICLqw4nNfA4ypDO2/tKwrMjwSJHcmJFrKmxv5nNqj
	 0c5u+y8ZPOepOTL7Iiz3jhxM31+nW9+VdNuQjN9TFjQUMC+3LCT535CUc2AVvxd9DJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796691909;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rJ6nVqibP2GsB3VzeYu+q+XmpALzw5CugLXGqVgxwuQ=;
	b=4V+aBcwRohVt7+Dw54lOkrNaWDsA3ik2wgzfQc5RP3U7WzjT7S/MZD1IGKVnsAAT4ZRq
	 x0eBmDs8Ol7nyJmE3+HTs7OgfXgb2JAMDcIVL8uhkmyzwfgup80vIbjWHypM+b0VKpY1h
	 j89YfsdBOQklF9ynxxIsICqqF6VWRElQVkFwl0KJgE+LwKaPegHrZ4QRE2Eob5V3rx6J6
	 1j5jiPgQvPXIII1x4jGSg/xXaEoKR2ThxZ8Hi1ASANNkv5zBtTb6hwweW8qANWZoDB1/1
	 vzD//Hc7ntk6pd3ckgEm1DXtoqpAQ445iL0sIfPqfSQPo0g6jHIp1V9CAaGJjZuCT9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RjI4qN5b;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6241C606A32D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 01:05:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6241C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RjI4qN5b
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-33fb4680717so4639744eec.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 17:05:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796691908; x=1797296708; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rJ6nVqibP2GsB3VzeYu+q+XmpALzw5CugLXGqVgxwuQ=;
        b=RjI4qN5b8/fMQTrDaH68z4fYnCBURNf6f7wisRM2wJjIu1DdRCxZkAD22FTAuxleGT
         Na2CBNIabMNAdIgbSNXGsCBIFEToLJc8npRpolaQGZk6jOGVY4kQIyOg1gBuGOtgoS0d
         Fo0vG00p0b/ayBe7Pi/zSP4neC+hYQokTONh81bS7OVabmbS2CGlgtArInAS9XbrHlni
         Ze61rrl+f6aYHryQ/KRFHfBGpOKzNnDCPyCW5iPYnzWCb88ZihtfP8UnXq870SaMfBsB
         2g0FEfhycUzSaWVyIjxFN+8EBafYHwRcGadbg0mAFFU8wG5rDHdsA6emRyGyg/OvgRfC
         QP4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796691908; x=1797296708;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rJ6nVqibP2GsB3VzeYu+q+XmpALzw5CugLXGqVgxwuQ=;
        b=YHyz3oF/37uEKQDVbWho7NL7U5Wus3QHHKezRp9e0TvKUiR7iN/rgnVOcuTY9IsyRh
         1Yf8fHxZoDaAwHDyNQR0/ixIijAAcQskOiDIeXohjf9nZsxUrpOQPK7+0BPfGgC+6qUz
         Lf15YnXpsQjI8jqsa+F4WqUfL42nV1SmyOtAfC1na0WFVQGadPhWV+RQs2uBN+o0oISX
         EedYsHeuVNFTmHPgcnpItE55qwdCaupzqN+nikcsDC0fulgLK09y4IEKaQQ19O2cuhfK
         5MFvzOXhtEc0vC6FCdTps+kf+O0lL35fBkaDCEs/mVli1kaGaN1giKH2gH7WzIilDYga
         3FqQ==
X-Gm-Message-State: APuU4Z+Wm2jFLbIgFuoAWiOA11oSE3NEdOBMqmgO0dTYrKnaMo8gk6YY
	nRYErr7ck/ASpzKAQi/stVU9kSrUXAUBGyC2nZJDpAWAKOQYIeEiTCsmPhiAWA==
X-Gm-Gg: AZFdTZeRwDyMTMxsW33fGmH28Z+64YwjVm22qWt4DItIBNH4wt2Elh/2fWjc/hgrgwQ
	uha1FIxhOLH/BRddAZOIIGhXUuBItHiGuQRohvNU1ZwWceRKkEuM/tbdWhpmQszVnmOUo9yexRh
	kqd80t4qptfBy+el8yITtRuU3nanI423xzghvbUs8Jy6L3LoLgMuhf6MbZ9/AcIo0jM155mA5YQ
	OE8BdFjDwc9YBu1qAOsNYrw+nru9v33C60OWn2DRaR9WC8h74K7taslMnixyU0/DnSS9Gzci9du
	lDRB4oQVIgKj9lGXnB8eeuQ28h6tUOvq+rGCraKB6aIhlm9naoDjGPn5whpFFPCJPakqjZKGPOG
	d7YdbYvVvqXxGgYCdKz4otbMme6QHtcjiPs99HtMZmxGYsx8Oafj4QFoRMD4+2wLlttL7REdWvG
	/r19kb9tUXncxMGkLeFMPcJsZpZ6iA3PnHFzIB+A1cBPdiffgUIAsxPsOKhZSORv+gmpGFy5kUK
	po/TtnV1akODdADQiZ55/tjUDQLrlbTbFbwFD8jNkOAaHy7UV0sB29IYmJqDMwXIV2XbNxekEdI
	QCj4LjNP
X-Received: by 2002:a05:7300:dd04:b0:386:a5d0:15d9 with SMTP id 5a478bee46e88-38752199c01mr11549680eec.37.1796691908260;
        Mon, 07 Dec 2026 17:05:08 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm47846271eec.8.2026.12.07.17.05.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 17:05:07 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Simon Horman <horms@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Jijie Shao <shaojijie@huawei.com>,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	David Yang <mmyangfl@gmail.com>,
	Herbert Valerio Riedel <hvr@gnu.org>,
	Danny Kukawka <danny.kukawka@bisect.de>,
	Mugunthan V N <mugunthanvnm@ti.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	linux-kernel@vger.kernel.org (open list),
	Manuel Lauss <manuel.lauss@gmail.com>
Subject: [PATCH net v6 10/10] net: au1000: reject frames larger than the TX bounce buffer
Date: Mon,  7 Dec 2026 17:04:48 -0800
Message-ID: <20261208010448.2916600-11-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208010448.2916600-1-f.fainelli@gmail.com>
References: <20261208010448.2916600-1-f.fainelli@gmail.com>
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

au1000_tx() copies skb->len bytes into a MAX_BUF_SIZE coherent buffer
without checking the length. The copy can corrupt neighboring DMA
buffers or run beyond the coherent allocation.

AF_PACKET with PACKET_VNET_HDR can deliver oversized frames through
both plain sendmsg() and PACKET_TX_RING. In packet_snd(), a nonzero
virtio GSO type bypasses the MTU checks, even when the supplied gso_size
is large enough that virtio_net_hdr_to_skb() leaves the skb non-GSO.
Genuine GSO packets can also reach the driver as oversized frames:
au1000 has no TSO, and software segmentation using a user-supplied
gso_size can produce segments larger than MAX_BUF_SIZE.

Drop oversized packets before touching the ring or copying any data,
and account them in tx_dropped. Use an IRQ-safe skb free for netpoll.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
Reviewed-by: Simon Horman <horms@kernel.org>
---
 drivers/net/ethernet/amd/au1000_eth.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/net/ethernet/amd/au1000_eth.c b/drivers/net/ethernet/amd/au1000_eth.c
index 8e769e469fd1..2fca2683b6a1 100644
--- a/drivers/net/ethernet/amd/au1000_eth.c
+++ b/drivers/net/ethernet/amd/au1000_eth.c
@@ -1116,6 +1116,12 @@ static netdev_tx_t au1000_tx(struct sk_buff *skb, struct net_device *dev)
 	int i;
 	unsigned long flags;
 
+	if (unlikely(skb->len > MAX_BUF_SIZE)) {
+		dev->stats.tx_dropped++;
+		dev_kfree_skb_any(skb);
+		return NETDEV_TX_OK;
+	}
+
 	netif_dbg(aup, tx_queued, dev, "tx: aup %x len=%d, data=%p, head %d\n",
 				(unsigned)aup, skb->len,
 				skb->data, aup->tx_head);
-- 
2.53.0

