Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796251813;
	b=rCRctL+Q+Yyo85A3zCRtPK36g+8GFcDYqTsE4oK9VSHlPCGE+A9wMlTtSEhpZ+D+pDeu
	 KIP0iMqdibAXjf9RcarmyErrMmwggKH/UHdG7cTdhP5PZt/Vdrnqj+WbVoDpkG9b0F6f7
	 SRZ6ZhgCucN/GiVQcQ66/7b8xv/dEJkMQL1UXR+anKcHbPAjHsJU32tQ65kUesjB40wsh
	 6EIUeKxNboXWq9AKvEGhZMRhGUDTQ+bZfS4o2vVTshSCYTSPX9eWQyVqu54MZYWne7KrA
	 As5q5HKO/EmZ3wQ3jDKWlIJl6nYk8zHRujMzqedlqZveRVI7Arx124nCE9bkW2fzS2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796251813;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1lLBA6BaxcKCWNCpqn1Ea1AvG0sQeIyUMuc4idnvsdA=;
	b=GCqWroIoaJV0hVBRWkwDiA2PmaRauSVNCKxAihSaqn0K6tsK3l5PXN9MxdDtIkxflxZY
	 rQtZIsYurZ3bIt4pRDIUPvDNzFiZ7yzJAR8iqEnfoYWuiGVOBaKyKFF67Bm+lf6QQ+qTy
	 PTsrS8w8vTqJYXI1WFU3xrpTPBtm4ObeuXJbxe/g0HwQjXbc1z01Oo5JDZtVkPHkvEuTb
	 SmjTa+IBg5ael9++VUSA9sncIFcVLBE0Mm3MSCJgy6q9EoqZULGqkaBSZNdrtMtCMQh7k
	 0RZNnKTBA0NJF4frRZOYO0xQhV6zXWBIrG9njtntWUxrLcq69YVYjor7hdjKZKW/Fcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pHODuw9g;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B4AF606A6BF
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 22:50:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B4AF606A6BF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pHODuw9g
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5bbedcdbeso4002326c88.0
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 14:50:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796251812; x=1796856612; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1lLBA6BaxcKCWNCpqn1Ea1AvG0sQeIyUMuc4idnvsdA=;
        b=pHODuw9grpGUjP+pzA7/axtKsyWn2n8FD8KWcCNZ7QZnP+xpwmUB3lTvsemlUnE2JX
         OOxhEIMRcoXk80Cw6h5yeMtcZO8hknqBuMiHC99CMHAYcgPKSW2u8GVlRw60NPPOJliC
         6St7RebbZl/x1WV9W8tuJatnZBvS86ALilrSUY3aaNNp3ACYgi+R05ASxYjhsY4QplME
         ktjX0GZW1LmBbq7Ud7fgDEiVbmrdOCpqPWHrp0Gr9p0kf2N1bQe2/85McdHcbdu1CpSq
         gr6QQBBl4vZ+qYx5KNolZwclwCCGortCEZPSZMb64tid4nXf3bADLe4zs2GylWvMDJnh
         VO/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796251812; x=1796856612;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1lLBA6BaxcKCWNCpqn1Ea1AvG0sQeIyUMuc4idnvsdA=;
        b=UZC1Iqyqj+1kiGr+oqdfZV/Err+LrzqJBz86HQPqNuh4Q0Av/oldUYVC5dGqQPqVQq
         ioyqrok30bGCF1wQeICDhISX0FTyzT445sO+3+YzWIPyGKR0rZu6zK/JE0tqskLJYsh9
         TLLFs/UeP4wpiD8GBL3n7XMysp449DOS2swoqnlJIEfTtZWzWt8XkvGIwGZFqT+BqG/Z
         Zn9yXOyoiBKxqpUksyLZffTQsA/JNnc54MdplHXCIYurG6dgaacIUwG/yvaH32ByJ/zE
         T0UC3ZCBocOjDZxgAnpFWVn1QG95JFDJuWDeOZbFwJzPpQKA6PE/SrVLcCUbaIxt43/3
         fLFg==
X-Gm-Message-State: APuU4Z+r3eoJspboaDG7FN5Fatfipmr+5gmHcQf0JYgYu5TrvdvHZzYP
	SMwUa/XJbM9HDNXqi80ggN/CybVlIHOKDIdkhcUkGN9DIiU4aRQ6Kkmsz4arYg==
X-Gm-Gg: AZFdTZfkNZfofKTPBE9jlElSfKMFsgmWucmYroqCPs+2BNnkjOKz5QhkudQnbML+Het
	TH8ZXLkUxkLje2cMKaQK6ir4otJ3Y5OqFm0EzALH8H5ANVIPDh5u71/GHG/Q/aaKXndyYN20qY+
	46eIjQzVrAvOZeBokYcTiC7dmCJ6M70U5rBAsi/GwaflmcRNg4T9Zy66z7Z2tiPMnDHqvANsM/u
	fcFyHfEVnT2AWbED/jmI1JTLLQksKH9DQAW9G/j3OF0ZBn9vnGRkTHuZet4B2dD3rx3o2QthLKe
	NELvny0Y4hIVJJmWrX39+asx4ChM3DKfqOtdPbmRs/JbhNpQ6CSyPITXFFMZajPCh2X4AULzcum
	hJPElDPKExX1UtchpZmh7Il4jtZimra3b957KpZTv/S1ykI9jbediKyZgalktieap21MaJ9UQqd
	wxSKaLIIbMaFhnm4R2FeDOvl1aqyEBGdOvIjHhWZZbhA6M3s3NcZO1gKo1l6IBNflLj4PdGQx3L
	kY9ra+twQcL4+b4f/JmN6HAnhov8uzXLwFBmcIVbzCnJm7S8JJxetJrBuqHPRleV+xHCyUuvCg6
	VND0cHfp3OdVco0lu/j/I/4l01o9SDRYcpXMV1ZSGLyNJev5Aw==
X-Received: by 2002:a05:7022:f509:b0:1a4:4194:fc04 with SMTP id a92af1059eb24-1b5568e4322mr43579476c88.28.1796251811607;
        Wed, 02 Dec 2026 14:50:11 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88:d294:66ff:fe95:a98e])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55684c85fsm151770048c88.14.2026.12.02.14.50.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 14:50:10 -0800 (PST)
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
Subject: [PATCH net v5 04/10] net: au1000: report MDIO transaction timeouts
Date: Wed,  2 Dec 2026 14:49:51 -0800
Message-ID: <20261202224957.3043478-5-f.fainelli@gmail.com>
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

The MDIO write callback reports success even if the controller stays
busy and no write is issued. Propagate timeout errors and wait for write
completion so failure of the final transaction is reported to phylib as
well. Return ETIMEDOUT for read timeouts too.

Use readl_poll_timeout() for write completion with a 20 microsecond sleep
interval and a 20 millisecond timeout. The MDIO callback runs in sleepable
context, so avoid adding millisecond busy-waits for completion.

Fixes: 0638dec01e89 ("[PATCH] net: au1000_eth: PHY framework conversion")
Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
Reviewed-by: Simon Horman <horms@kernel.org>
---
 drivers/net/ethernet/amd/au1000_eth.c | 22 +++++++++++++++-------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/drivers/net/ethernet/amd/au1000_eth.c b/drivers/net/ethernet/amd/au1000_eth.c
index 7063f9e5bc7c..1935b1d4b173 100644
--- a/drivers/net/ethernet/amd/au1000_eth.c
+++ b/drivers/net/ethernet/amd/au1000_eth.c
@@ -41,6 +41,7 @@
 #include <linux/platform_device.h>
 #include <linux/cpu.h>
 #include <linux/io.h>
+#include <linux/iopoll.h>
 
 #include <asm/mipsregs.h>
 #include <asm/irq.h>
@@ -278,7 +279,7 @@ static int au1000_mdio_read(struct net_device *dev, int phy_addr, int reg)
 		mdelay(1);
 		if (--timedout == 0) {
 			netdev_err(dev, "read_MII busy timeout!!\n");
-			return -1;
+			return -ETIMEDOUT;
 		}
 	}
 
@@ -292,26 +293,27 @@ static int au1000_mdio_read(struct net_device *dev, int phy_addr, int reg)
 		mdelay(1);
 		if (--timedout == 0) {
 			netdev_err(dev, "mdio_read busy timeout!!\n");
-			return -1;
+			return -ETIMEDOUT;
 		}
 	}
 	return readl(mii_data_reg);
 }
 
-static void au1000_mdio_write(struct net_device *dev, int phy_addr,
-			      int reg, u16 value)
+static int au1000_mdio_write(struct net_device *dev, int phy_addr,
+			     int reg, u16 value)
 {
 	struct au1000_private *aup = netdev_priv(dev);
 	u32 *const mii_control_reg = &aup->mac->mii_control;
 	u32 *const mii_data_reg = &aup->mac->mii_data;
 	u32 timedout = 20;
 	u32 mii_control;
+	int ret;
 
 	while (readl(mii_control_reg) & MAC_MII_BUSY) {
 		mdelay(1);
 		if (--timedout == 0) {
 			netdev_err(dev, "mdio_write busy timeout!!\n");
-			return;
+			return -ETIMEDOUT;
 		}
 	}
 
@@ -320,6 +322,13 @@ static void au1000_mdio_write(struct net_device *dev, int phy_addr,
 
 	writel(value, mii_data_reg);
 	writel(mii_control, mii_control_reg);
+
+	ret = readl_poll_timeout(mii_control_reg, mii_control,
+				 !(mii_control & MAC_MII_BUSY), 20, 20000);
+	if (ret)
+		netdev_err(dev, "mdio_write completion timeout\n");
+
+	return ret;
 }
 
 static int au1000_mdiobus_read(struct mii_bus *bus, int phy_addr, int regnum)
@@ -344,8 +353,7 @@ static int au1000_mdiobus_write(struct mii_bus *bus, int phy_addr, int regnum,
 	 */
 	au1000_enable_mac(dev, 0);
 
-	au1000_mdio_write(dev, phy_addr, regnum, value);
-	return 0;
+	return au1000_mdio_write(dev, phy_addr, regnum, value);
 }
 
 static int au1000_mdiobus_reset(struct mii_bus *bus)
-- 
2.53.0

