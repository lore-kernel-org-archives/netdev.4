Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797961584;
	b=yICRSbwk9CmCM0fcW8+BHjWMMzvp4bFvcRaaIKbwVvjUDPXeUAiwkHGxCPHgEPjj7qTC
	 zvG12fpEszVNaiMZJPZWwHjM6RnnianBqPlFNOydGvQq4UViIie/yQlG1TgUVEWPMomHZ
	 kY6vdAPhu6ySDbgiRNES1WtPm5TazN1L/YuRibJBkyJJkIFHV2atzQM/PCiB3TooWek3O
	 XZJRFiTGDg+7HcEJ0bBjO/OxhqAymThdSGD54pALst0f7dDG+tKjrRmXC2B4Iuk9qP1bl
	 C+s6xsI+b15xUnNj3yQNt70wWaEJCWKqJPj7djIOi3qCDVewii0LQfY3B9MGMNnrY8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797961584;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JmOW9pmCMp1AAJlFh+Bv/5uiD5hzRnz/1qUXrZ2ohUA=;
	b=FrBGBVcTcNpSW4Qt8HZhoFiOoH9A8viuAASoe5/p1+TSAP6RhaKg8MLIvLgE7rzKY4g9
	 GR864Nig4hYHOhWv8ULXalCz/Wsi8kn/5VM/O1XlBf3gcsppOqI7auw/8xJ8i0zmH2U9d
	 Qiu6n0YHYcNUZA3K8KaVtBLvqVYbZ60ofrweYHS6AE/sA4ISlaseKHXbO3ujJNiIFskfS
	 Dw/jL593FQmySLhWOBwXQPp7tpDWn4TTTDvRC4Pu5Pqq1CkXmbgUdKnQRkhMhYv507lUf
	 or9zTavLIhXtWATC3lLGtmh+9QXj2QRgrkWtrC1jP2v0i49Noh2My4ShIVcEkWtwe7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j6R8wvr8;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21156606A334
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 17:46:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21156606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j6R8wvr8
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1aefd1bf74aso995768c88.1
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 09:46:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797961582; x=1798566382; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JmOW9pmCMp1AAJlFh+Bv/5uiD5hzRnz/1qUXrZ2ohUA=;
        b=j6R8wvr8+xFRGIoDp7yGsGb6jG9xdSDyQcwaGR/50kz2VHZMrypjAonyzB+tKsf6M/
         yOxf2ZT1ndoC6PnADFGPaaNIK8hnxE3HRcMuluJTZv2ZfxOQWDbKDk8u0xXt+5tMhadT
         BWz0L2h5JdZKV0YlmZTdQYeOXMLXHzBAeTHAlqrjcBstZImYAroHtdW8DH/prgYX2XLH
         C2EYFtt6X5jF4nSI3NV4g//6Mf364jCVn++SNRZa+JaA3++08IeTJzcxrpeCPiZioDkU
         Hw6QEMZ+BYwVTfTXZ2ZqHKtnEYCsM0aODIWLeCAbB53b3ZqZ4Px25KEW5+VRODsggfuj
         ngpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797961582; x=1798566382;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JmOW9pmCMp1AAJlFh+Bv/5uiD5hzRnz/1qUXrZ2ohUA=;
        b=yzep/WB+W1MlkvYxQmSkLTQBenpfg/o2D6KAGtwEexhkmZY3NaSBREyCljnMWrAZJm
         azJ7xQokD+hRT4nE88WmmMRXqK+4bCF0R4mnXZEkLlSVJs9jI1NWRm7n/BJAZDsWD9cz
         xBA0/jPoRMLpIyiFokg5x9BQssSAaXyrT3uFsadcJlm6Ha6NKkq3FqsxOZ4VZv/Yyzaw
         7MdtD4OmP+GKn7a9BakIq4DG9C8g2qHq448AtybiXuuBGpyw5wZd+qT/AWOxmqISNMAg
         mHs1TVvAv5MUvtnjVp3QXTM1dVo57fD326DBHQ/pVvxZZoOwlhiXrRQRzPcypqgcpNqO
         anlA==
X-Gm-Message-State: AB4q+uHROsxRcPGnN0n7ghpEuEkOzoms/CbFsIQXibo7aR3gTMg+Pnu5
	sY/fUvrqanaduoA/VauUr4mlbAk8nnFVyMePRwP0V/uTXoFG47ryyNIbEtuIIA==
X-Gm-Gg: AZFdTZfMXehmuKZHgzonmrmg8dqwGDY1D2C15E4ceXXacUIFCa5b0rE2fU3O8pIbN//
	wAqanFVD0+CAY+tmc4KfeQ9pUDfFcC30Ot3MhCS7+NJBG9OgHDypoPgF/hBEjyQew2i6xS4NcrH
	rJz/UQ03lGbTktLFq0Mf/c9julRmTuWHAMi/hploPp0ahqvqrYYMJYrM4vcm/M9eXyaJiWJqQwx
	FaVmvAx/68My0xsF5iJkNy2ofRgDhTupRpKdhrVv68aKgXlDqDwlIiMDNcEWaHAQWzuyzuY8zVL
	lAJ/yZwHLxN9tWOsG+2kksO8idKskiUaNp1RPJ7Ay2j8neYQ7RQRgT9560aAWsF7E1vRM5pXcst
	fc9UnhVz+sUnao7UoQw81BwE+xhmfHBeCNZaNVMn/83DFCHQIF4cJLTAaMzXEVUsHwuUzF7zFL1
	aDPDIhWTJrl/bgtX7ex/q1xGfnlJycBw0v20LC/72Dc7a7qlMdUUyPThrx032nE9A+ecbtwmg1k
	7u3vyKcz7wl6g9WfLcLG6jGKx7tfsg6GHt/t92UIv4+rVXyOKqO9006Bnc72PnisMctKRZH8eBr
	NpaLoncmgkwgTLXRJucXXzpSl4P7dM9tgM6uq5mS4f041BwIptA=
X-Received: by 2002:a05:701a:8155:20b0:1b5:d0f7:1ab3 with SMTP id a92af1059eb24-1c8aec7b1a9mr3968837c88.1.1797961582173;
        Tue, 22 Dec 2026 09:46:22 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm33569833c88.9.2026.12.22.09.46.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:46:13 -0800 (PST)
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
Subject: [PATCH net v8 12/12] net: au1000: reject frames larger than the TX bounce buffer
Date: Tue, 22 Dec 2026 09:41:33 -0800
Message-ID: <20261222174133.2885567-13-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222174133.2885567-1-f.fainelli@gmail.com>
References: <20261222174133.2885567-1-f.fainelli@gmail.com>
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
index 6d20cbe1645f..9ddca6740263 100644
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

