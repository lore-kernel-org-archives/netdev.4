Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798750535;
	b=VwWLldDFSdMn6htZ8AALUtzm6qtCctYMHaMndlfvn07sPpJY/5ILipcOw+mKqcceMEB/
	 vr9xHtOdGQLcyz1Ann+dWZ71Nnkmyukfs8iuhMXrB1Qyb1iMavxmZmnfWpS5Kwqr2GOOg
	 DM4VXeSM5XYmAk/SkvurxNCKxQ8V3t99u3FQiXbgEMKt76AcfacrxSPECrzuglsU794Iy
	 Zb0GkRZSAH1btKGPdQISBELH/hWp85EKwhBFSv6Ez9A9kHNxIXgb3T0T8U/A+Wmk6tRec
	 luAtC/vBRMN6lVO01/QypG6UezRVzUYi2aYUxtV/1uQfSxNotMLs72HyrbF9v/XBb/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798750535;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uNBORuDiGSVGuUOIXn7BbAu7MHN3Q5Zp2XhkKw3PhSM=;
	b=jK0bNMVsOx9/tlikbOYvGyEcWw7JOZLpjdRCJBKmHdm+m+zhPk8JSEI+PXu1rb8ajb3o
	 IIr9jVB1Qx2j/uOztv919sLfQPpJy6pOIXFLM5lkp1P59yG+kyF7WHAq0eYaFigLmsclD
	 liTpxK5VqueX2r8BdgdUS2HHf3b9SDC/CLiHzQH4SiSVsXXm9ImN4BAsprJFLDgaAo4Mh
	 bBUUSFI+COpNi+1rwWDEGcG047w3QAG02lWAf4w76VmOtVCLnfPvsD903DEeSTwPbtdTN
	 B2epJXbedmEfYdTHiq0kM2MjoMjTCiCZm2WeI83n57SLG1fOHHyVMemyrEJeCmn6Whw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MyjpXESb;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70316606A692
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 20:55:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70316606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MyjpXESb
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-387486ad5abso15935250eec.0
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 12:55:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798750534; x=1799355334; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uNBORuDiGSVGuUOIXn7BbAu7MHN3Q5Zp2XhkKw3PhSM=;
        b=MyjpXESbHJnrxCU44dqCy5Y5kQ6boVZZJwY0uQxJqTkVI6MHQPUQc89n7jGiAo7d8g
         v0o+gHrsd1nhh6vKiUfcvtDF/hXh654Ur9Jl2oZbuwLGbziwjIg7WpfhVZi67jkxU20S
         OmVqVnCM0t+rp1DmuiHoTGlZdCTd+yhOzKx+QgkmMyGgKJuNB4gd/tIqeu4/oybBZxAw
         9Qek69Vrn7k1hkpKDnu41N5ZUR3Up6ZqXBLw8uagWB+N77GxoAVikJf0wMfXsBGg3J+A
         haXYy0bZyqIV//aAjnjG8+h1VYI2pzO6rL4xn1kU3CkklhzwYZf+OivKCfTLTVDDjbt1
         nUkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798750534; x=1799355334;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uNBORuDiGSVGuUOIXn7BbAu7MHN3Q5Zp2XhkKw3PhSM=;
        b=gXOotDyRLSAawLXu8fghEQWWoesPooB2x2vfaVaviX7WPlV98fg8IgpNArQQIEF8v1
         E8ewc5fTXzQQpuIrSSRqQnj7mAX/A0+ibBnT+d5gzzcSfdps2yHeygMAMXTmB6LIhmrc
         OxhxOOnJok9BqH/mqk2A3MA7cuksMaWG48dzljWdcPnI/uJa+qAKtnrcQqMe21UrTOXc
         YNXq9kuJo21BJtqAISHyLeOh2r7eKE7ifHxtbqCYCu11hHp5iHFS4Y0yU9e0KHFH6uhp
         cHN3hpvkgee4SvZZPJPSqre6RrdA2879JaDy5s/gqvj36WwoaqV41TNvUIZiFYDpvRvq
         rh6Q==
X-Gm-Message-State: AB4q+uGW9RoR25LhY8LX6zJKKt6LY+K/Hl+gyxnJ/fjGMJLuY/VFeFQM
	utq3izN6nvdW89ZK+YIhE7ezPdEgaT0wi7GAfyZWRTojGmdjrrV2YtsyQFriOQ==
X-Gm-Gg: AZFdTZfZ7MTwoDnY0e5bsoImnek6SRNgDsmQZWJIxION627bNWk+xBGXDNNLYXeMPvZ
	NaJAiO5uQXTBmzgcJ1InvNUoB6DWlHbG86zmjMFOimbWb2mAs2lpN8Pf+E/Khotj8AjHkMuZ379
	vwDDCE7hAO87uAEFhmuRUwrrr5tsHmaVvJYvI8yVWOHF/GF3Vc4ry9vEusyBFJ0hoWVUSWtcIoe
	QGu3rYx/Y/WDRbzjDbEQFlkMns0LQ0fotWfYheAOgJMdIeBJ2M8CHiY2HNb8aJ+FF9/NAtPnXgW
	V1jElN3vptA+a2YoWHu14S/J7UOj7WwEcOkgBXqJC6kUk9nzAXKQvcz5jkY3BzMMD8mvMxBCqIg
	pFc/7D2fAu34JYeMugKC9QFQ+GGA04PZVNDhn/KP35XRfk2aFXdGu3CiM9MQZWNcVo7FkUNlEWK
	61hTxRC63pX5JCRqeILw+eiKumMmpSogaDjhhxTcX9RQLaQez/excA1UGQ/SLp+z9SWGWPSWUjU
	Ena0g7ua8fqq5u0Hkke2cxMRcoTi40D9nFfbnqn623PivUYpGtuXqBr10lE2bfOrHxdc3QEi+bi
	EwFPu3XDtWf6jV/wfJ77geOl1/DQvr7cd3whYlV9A2IBh78RXpg=
X-Received: by 2002:a05:7300:504:b0:38a:b962:e61a with SMTP id 5a478bee46e88-38b180cde8fmr44915652eec.4.1798750534600;
        Thu, 31 Dec 2026 12:55:34 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm86673377eec.11.2026.12.31.12.55.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:55:33 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Simon Horman <horms@kernel.org>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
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
	linux-mips@vger.kernel.org (open list:MIPS),
	linux-kernel@vger.kernel.org (open list),
	Manuel Lauss <manuel.lauss@gmail.com>
Subject: [PATCH net v9 01/15] net: au1000: recycle RX descriptors on allocation failure
Date: Thu, 31 Dec 2026 12:55:05 -0800
Message-ID: <20261231205519.1376908-2-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261231205519.1376908-1-f.fainelli@gmail.com>
References: <20261231205519.1376908-1-f.fainelli@gmail.com>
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

An skb allocation failure retries the same completed descriptor forever
in hard IRQ context. Return the buffer to DMA and advance the ring even
when the packet must be dropped.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
Reviewed-by: Simon Horman <horms@kernel.org>
---
 drivers/net/ethernet/amd/au1000_eth.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/amd/au1000_eth.c b/drivers/net/ethernet/amd/au1000_eth.c
index 8682323d693f..cd25248f4e3a 100644
--- a/drivers/net/ethernet/amd/au1000_eth.c
+++ b/drivers/net/ethernet/amd/au1000_eth.c
@@ -788,7 +788,7 @@ static int au1000_rx(struct net_device *dev)
 			skb = netdev_alloc_skb(dev, frmlen + 2);
 			if (!skb) {
 				dev->stats.rx_dropped++;
-				continue;
+				goto next;
 			}
 			skb_reserve(skb, 2);	/* 16 byte IP header align */
 			skb_copy_to_linear_data(skb,
@@ -820,6 +820,7 @@ static int au1000_rx(struct net_device *dev)
 				pr_cont("\n");
 			}
 		}
+next:
 		prxd->buff_stat = lower_32_bits(pDB->dma_addr) | RX_DMA_ENABLE;
 		aup->rx_head = (aup->rx_head + 1) & (NUM_RX_DMA - 1);
 		wmb(); /* drain writebuffer */
-- 
2.53.0

