Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797307519;
	b=MTgvOad4ftfleMH95A4imxXxb/UOOU9StLGyhMi1DrzZIsTYgOW5YYLcUYPNMupMygZl
	 EavfiwcZIRooRxpNuX1V0LqslwGCM5onO1kxyg6OMza3zjopYTw7K7nAkh3i0AImS9Odu
	 ijZqNhJeFW1Xf6yXHkheaikzjBe2C03hk2TitJJjq3MWa+COLTIGHMrH434QwNv9HURtV
	 3AzfSaHlkQRGQdz/gwk+w763bu6E8pA6nkK6AHPzGhQXUFUYQyXtVpW0RTecmfntxgd8z
	 p55G5l1Hqn21Zn03bBBbmlebFKTMF0pe07GSgQnDcyYnOciyHZ05jqs6SsiD2vvKvBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797307519;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fKk9YqM4COexNOJQfPa3vdzCEwZDojRo97Oyl/RVr8I=;
	b=Yih0X9wCjMx6hhHJoBt//5O2bKSOSORONLUN84xnDkszIK80aNaBm48qLXnPJrl/hvBk
	 VYYF7IPbNep1fOn2slZ9u0u+k/HfjvyTEkCq0PKBqUT+dOIgWRsvDmnkayyw3thuBEU66
	 ERZhOg3w7M1rx07AlzGsaIsnIdIBEs5o2QP6uLpzcL6DdQOu2DYpXf8B5HNGrR42gwv05
	 us6oDIHWCFV1rXHcKi6Ufw2ZkdYsHVsX66MltPx5IE5DmnH4fK0qAsuj/lq/BtGraANlN
	 /gU2v33c/fCd7JaCteb3Y2drk0mb30suRlyMWQ/dgG20BDZAs5W38IvGGzOJxJ572MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t1Z60ZQC;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C29AB606A6B0
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 04:05:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C29AB606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t1Z60ZQC
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38692f62b22so548713eec.0
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 20:05:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797307518; x=1797912318; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fKk9YqM4COexNOJQfPa3vdzCEwZDojRo97Oyl/RVr8I=;
        b=t1Z60ZQCIqCLXDa7e0bU6hEpxhDOyUm3Mac3Bsv1VqjdOduBK6kxTDakvG5T2rSH4P
         c26YPv6VufjsH3J5K30wng00nClb2o0EoOca/e9opxGmHlxKh5i9BZr0wT4jr+DHnfZo
         /FXmiNlv7rj874FOIUT6r2sT+QDM38Nu8Cz4yz/V0zEoQdvJJg0Aa01jVAGOwumbLUvD
         ASopP80jqK5KSlsBv0AyXgCKzUcXxzq8CFrw+Y3fupAulin//XOSvOITDJJ5WkWZgICR
         6i9kmQLtfq/oblGvzYo7o4DDayDLMK+/A+KRA41denVt9R0zD7zFRz88RYTtTG8wxjlK
         56og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797307518; x=1797912318;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fKk9YqM4COexNOJQfPa3vdzCEwZDojRo97Oyl/RVr8I=;
        b=EUu1F2ZPdFqHE9gByM3WQMyDxffDzuW/S1jww+4HHc7si1hKVgOWKn1Cm5zzn7rEiB
         WcE6+EHhEpjaDR8rork3/vU0dhASbz98okV3ZjD9qjebJ7kr42D01+t8ylpYCf1BXxTA
         g6M+lrAEhTOkynWZVY8bGuHqa/D3FE6/MvNrp4yMoS2YxZf1M83Cx6LNNy8+LYylMILr
         rB9eYYfa8PQfJHOYBDwsHCCVqFA8FbLK+70bj7hl0wg2I17KzcPr2haFC9O5cwkgaXtq
         pqGbo0hrMSYvU50SPDuWOsQgSJNnqP0qoicNPmF0Ndw7Z7IHs/vTefxvvJv5REj5QPEX
         kixA==
X-Gm-Message-State: AB4q+uEbbQ0gIsZvgvBpLxPbBiYUMo7/zreB8P36mb+LAp/X5WTS6s8f
	j9vFIKE9HKTpuzDwXOXyoyJrB/lMCSnmIHCy8uwWoNeN6+tOt4rsvireBQ5fpg==
X-Gm-Gg: AZFdTZc3rVnX/6VP0HQ5uFIcyHDXkWVW2eEklpzz39Ml36cWw0lSoTZw57RKlKhQVnv
	9L1cCDDWFrv3dLPJ647n9FVyT3qQrk2BOdifCb3Ik6Yjz/cToHM/QO7J4AUYvE3hbT2ZG4MLXGs
	M+yh668+xoVA48U8Gsu9A3sKerirx2aC5pGbznzUGlxis6eAsikL7NblyhcpS99LPADJipBGMQg
	SE3wwVBonjDheP697GROhVwHyv5wGk+kCJpH9v4iqNPFBKvDJS6YvClvjlhnHdm2WouiMtm039v
	OWzOhuq1c8bGW+m4GtfIH164VY1e0KhMBEBRLDoOrMQBBjXRTO/3dq9IkNKj8fDgfT3keTP0nk6
	97y4KCSiu6mrBenl4imEmBnPmmYMCMItCCr4G12I1BwqGIJYoRvxoonOxInQktkbMbqYe5Y7FAe
	tW+6O9L6emn/1wTEb+bcYQ2u3r6Zmgi56S/0W5qeQzez81JT2SEEiG3Gdvvq5JXxllCvkoNwxH8
	YB14AqJYd6PZQiB9qQJwjAycu7kgET/abR3FIObBgy3URdG/dIOJZeV3IJz6VYb2hH+h+70+IzR
	ZNUSQeUdfTdNdnK+I+0nCBieE8BvKw==
X-Received: by 2002:a05:7300:f68d:b0:386:b089:3520 with SMTP id 5a478bee46e88-38a40ac2db5mr1149680eec.19.1797307517993;
        Mon, 14 Dec 2026 20:05:17 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1d4fsm1823932eec.1.2026.12.14.20.05.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 20:05:16 -0800 (PST)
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
Subject: [PATCH net v7 10/10] net: au1000: reject frames larger than the TX bounce buffer
Date: Mon, 14 Dec 2026 20:04:55 -0800
Message-ID: <20261215040455.33732-11-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215040455.33732-1-f.fainelli@gmail.com>
References: <20261215040455.33732-1-f.fainelli@gmail.com>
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
index 7aaf2b7f6189..9862d5b085dd 100644
--- a/drivers/net/ethernet/amd/au1000_eth.c
+++ b/drivers/net/ethernet/amd/au1000_eth.c
@@ -1100,6 +1100,12 @@ static netdev_tx_t au1000_tx(struct sk_buff *skb, struct net_device *dev)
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

