Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796251816;
	b=i9aDV9P7t0/wNs1SZBMtEsluRiQQTitXbTHVos9/bw2k2SXjOq8jcughhxZSDob2Rp3S
	 gmvrqivQlAld8TcUWjh9ot8rJjaTG/pSV+snI2yIpuvPunoaFEb71wDs4lcvX4+V4f39T
	 IbhKl0d20lg/Jqy3B21itzPENGhLMbC6OfC0jWdxGrm+HDom8PkBRYZSKuSqhrKopSEch
	 +BFHek51d06dwg2RSY/RREjY99AmDg6hR2QFxImhO0lHPqcgRXq7/Thxi5pWhpyppgI+a
	 TjL8lZG4qgkmv7JC7Ch+2hAR9NkxeBUOcGTodBl3PJiRzDO7dkUXWeAes8aGwwBR97w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796251816;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hGJdMR7/prdDGwy2qJZdEsDwbD/aKVL0ljvyB8VYs2A=;
	b=ujM8W53TS3wveNQhD6PXZYiwaAXojFh87a7vSjDZMboNNxy5FZ4qpmMlrhF4zVC1+AxF
	 XOb/Ain1w4nnT7gqeu2WYYSsRiXyi3O2PCCY5fP6XHwrzOjD0u0rVGARuMCIIQfOyIR3O
	 uZFrl3RecKH/u5P4hgXCOQW/rO9DFOrAhAvfP6L5prJwMkXBbSxqD86RTMXQH39JGQi1+
	 x7ZHq/v9nQPTxPY+F/tDRt46w5FoB45qWDJeRiYmyEHNyWtud3x1XV00vZ5u/+boR8n7S
	 fbZEDf/g4ARhxvxcDZeUPasS5jY6c01Q1xc0SQTiCxNFNL5CfYxjuI0zleUVGCvHd4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dMWvbJ3F;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA6C360A2621
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 22:50:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA6C360A2621
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dMWvbJ3F
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5b910c838so4221593c88.1
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 14:50:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796251815; x=1796856615; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hGJdMR7/prdDGwy2qJZdEsDwbD/aKVL0ljvyB8VYs2A=;
        b=dMWvbJ3FbfaNqWKCNVXQqPHpBB3sscyaTIKL7Me5mhdme3LLq4nMC/BfjyNLm4G+Ym
         UpdfgUSioK3TFSH4DAy4nVrcTgMfeUfIF6mTQ731agfOTcGlzahnBAL+QiaZukV719o7
         9ETM/1lwf03evy2QorvciG6E+V2yv20HRES9xXYxfHQqYlL6YO0osyvlfSAagEm0X/r6
         whYpdv+AhhOHGYakIY2Zk5tN672gYTHIwTC4JyyYSB1ioc436dIbROITPNxEqb3hfRw7
         6A7niDWX+x5AHeSMzxGPjITSyqsVlOSK5czqom7wLZ2m6VrDD6bkGkroNea/ujdqKyeY
         wjpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796251815; x=1796856615;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hGJdMR7/prdDGwy2qJZdEsDwbD/aKVL0ljvyB8VYs2A=;
        b=YiN1xmRUuMgOgnke9VAF6Lpe35GEuwSkq2w0yTyTxMPf9U4E24om+SKTgNTBK9n55G
         thu1syhuAdm7SxqwqoWbVGKUw8dn1Jq+4rCcgGILev4m0SiMDpBYvJkWQxnIveUzIlBU
         kH3NtgB8BlSboB9MVPScd0DdwSAUvp+9dgAi02GvEvx7YoUeFcI+HFZdTbhrjn+DDJAE
         hNuyMyiD+tS6gv9XiBd/mknRPlwrfuE55bHvFHMOVFDXl8swEaxptPmQzjGYoMeNxnCG
         gKGPZRtzs45ORBjDQyTkvF5x7VuMC8uI4+HuS423/CPkkZei15Yk13OHK0Y7Hh1cjZFv
         7FgQ==
X-Gm-Message-State: APuU4Z9TG7eddUR+ZJb+LdV3gAtACQdw9k1W0uQcsxgjiSF81ExnQX+T
	9EHv6Oh/Z4wN5pRQDndGakq3UwD2QVe59LEgEdBVZYd8pnMWJU5z/Bp9tXgcWg==
X-Gm-Gg: AZFdTZfTTGy2yP7kzz7ZSyIUP5JzJoNzu4mJGXtwVRsi6OELVp8xs8b2ge1FFejWmmQ
	8b7Uaj/MBC1fHtVoK/Kj8WRj24ojkwSq8qHaczLepZMXO49+x1VBkMaMHtlAycoPQtHJ1rjicQZ
	FVdP7rBLa0vhPJfqsgTq+kIyA0u/dRCmwqOLVivebNUBknckEf3BJmnTDZnQH/xW7YTb8GLYdJa
	TiVvrp7JWOjKASIBB7zZZ2Y3ZHlq3fNWps8BMJyLEgeI3Vf3EoMXoLaTC63TI7pITtJhSJPigVi
	bJN7qnSRNPLutTIYaT8Tcq9Dn1kY6gIk0+IwJBdr5lhoh/osW0WwolBMgRBqpB6RGKc7KNOgVnA
	gwM7UiQabMr4Knn5nWkXCdfS0K537FuVjHREELLTtQDgR2Xo+JXugJLCFk0gIcObNanAzhjWNK+
	/2dWaZCKzHlu8/OJxlP1ByQu8F2+cLO/HlFmVJtsByx5W9gC6YhV7w8ngp22WVF0Awoz8tJPoPL
	P65UmzLyJGXmiOGmbPIHYJgq6L5OzBsSBLU+zAuzvla2m5SmdZu2gKEk+1oq2Ykw7gsMysrr1RJ
	Q93TQFR0qlob0zmjKkACEENSCgSF
X-Received: by 2002:a05:701a:cccb:20b0:1b2:3448:840f with SMTP id a92af1059eb24-1b55686ffd7mr35877701c88.7.1796251814640;
        Wed, 02 Dec 2026 14:50:14 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88:d294:66ff:fe95:a98e])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55684c85fsm151770048c88.14.2026.12.02.14.50.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 14:50:13 -0800 (PST)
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
Subject: [PATCH net v5 06/10] net: au1000: restore receive filtering before enabling RX
Date: Wed,  2 Dec 2026 14:49:53 -0800
Message-ID: <20261202224957.3043478-7-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202224957.3043478-1-f.fainelli@gmail.com>
References: <20261202224957.3043478-1-f.fainelli@gmail.com>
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

MAC initialization overwrites the receive mode, dropping promiscuous and
multicast settings after a watchdog reset without notifying the network
stack. Restore the requested filtering before the control write that
enables RX, avoiding a window with the wrong filter.

Factor receive-mode programming into a helper shared by initialization
and the receive-mode callback. Hold the address-list lock before the
device lock through initialization so the filter snapshot stays current.
Protect callback control-register updates with the device lock as well.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
Reviewed-by: Simon Horman <horms@kernel.org>
---
 drivers/net/ethernet/amd/au1000_eth.c | 23 ++++++++++++++++++++---
 1 file changed, 20 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/amd/au1000_eth.c b/drivers/net/ethernet/amd/au1000_eth.c
index 60631f0dce18..ea2766343d51 100644
--- a/drivers/net/ethernet/amd/au1000_eth.c
+++ b/drivers/net/ethernet/amd/au1000_eth.c
@@ -685,6 +685,8 @@ static const struct ethtool_ops au1000_ethtool_ops = {
 	.set_link_ksettings = phy_ethtool_set_link_ksettings,
 };
 
+static u32 au1000_rx_mode(struct net_device *dev, u32 reg);
+
 /*
  * Initialize the interface.
  *
@@ -706,6 +708,7 @@ static int au1000_init(struct net_device *dev)
 	/* bring the device out of reset */
 	au1000_enable_mac(dev, 1);
 
+	netif_addr_lock_bh(dev);
 	spin_lock_irqsave(&aup->lock, flags);
 
 	writel(0, &aup->mac->control);
@@ -738,11 +741,14 @@ static int au1000_init(struct net_device *dev)
 		control |= MAC_FULL_DUPLEX;
 	}
 
+	control = au1000_rx_mode(dev, control);
+
 	writel(control, &aup->mac->control);
 	writel(0x8100, &aup->mac->vlan1_tag); /* activate vlan support */
 	wmb(); /* drain writebuffer */
 
 	spin_unlock_irqrestore(&aup->lock, flags);
+	netif_addr_unlock_bh(dev);
 	return 0;
 }
 
@@ -1041,13 +1047,12 @@ static void au1000_tx_timeout(struct net_device *dev, unsigned int txqueue)
 	netif_wake_queue(dev);
 }
 
-static void au1000_multicast_list(struct net_device *dev)
+/* Caller holds the address-list lock and aup->lock. */
+static u32 au1000_rx_mode(struct net_device *dev, u32 reg)
 {
 	struct au1000_private *aup = netdev_priv(dev);
-	u32 reg;
 
 	netif_dbg(aup, drv, dev, "%s: flags=%x\n", __func__, dev->flags);
-	reg = readl(&aup->mac->control);
 	if (dev->flags & IFF_PROMISC) {			/* Set promiscuous. */
 		reg |= MAC_PROMISCUOUS;
 	} else if ((dev->flags & IFF_ALLMULTI)  ||
@@ -1068,7 +1073,19 @@ static void au1000_multicast_list(struct net_device *dev)
 		reg &= ~(MAC_PROMISCUOUS | MAC_PASS_ALL_MULTI);
 		reg |= MAC_HASH_MODE;
 	}
+	return reg;
+}
+
+static void au1000_multicast_list(struct net_device *dev)
+{
+	struct au1000_private *aup = netdev_priv(dev);
+	unsigned long flags;
+	u32 reg;
+
+	spin_lock_irqsave(&aup->lock, flags);
+	reg = au1000_rx_mode(dev, readl(&aup->mac->control));
 	writel(reg, &aup->mac->control);
+	spin_unlock_irqrestore(&aup->lock, flags);
 }
 
 static const struct net_device_ops au1000_netdev_ops = {
-- 
2.53.0

