Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797961546;
	b=2xkKb/t1j3PfYN7aTXZBBoFFGOp/juBNZXgOhzMrlat1vOTodXExilmD195IyKYSIsX5
	 CFkHvN+/co56x9XzU4Xl8mkrcQpUHlC+DCGhLoiGvmtilBCPCczNvGiBgtjy7XRj4fwH/
	 ccv4htJUmvWWlu1s3XLK3sbXc5+cG8mQcdxbSU5wOLVNWfxF3wLWe/wUTUyCKvIA059UR
	 QpivPa7Y9fFG2iAWFWsGmrr6qr24SGwODtuZoNx0V2lwKnvJS1EeUK5yA0ZSUCKwhQTWX
	 9il+ozDqPepse0/1HkJpnXp+JiqBaxRHnCpqpOap3UHRCpoTGjkK18ldSh8nP6Dr4sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797961546;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1lLBA6BaxcKCWNCpqn1Ea1AvG0sQeIyUMuc4idnvsdA=;
	b=z6s4zNRW0gX6d9NFmt7AGBMGJzir37u49Wuc6HlsfXtXeeYSEPQfHmPtzO7XI84Hiz2q
	 bXwrCGD+1QYDjwnMeGOyNuisz0vo4bUH5O5CWu9Atq78jBQmVHmrM5zmnadcNOOkDbz30
	 7qlqF9Da5tXraACC1IlcN3/DrAxy+qj3RIY4wTWp/g4BS8I8ehySGd/djaNr7EmttVzGB
	 1rweUhvAK9p8JhVga7K/3FbPfNVeqxwq9Pm2JR4Q+sgDRwiWbBPB+fka8PIaHgvx24dMT
	 5k8L6fLHEirbyW4N0NiATT4OlIrDtu4jHXh5A8aLRCzwiXpVsQ5VUhxcIGLW+/kmyZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=narnLB1V;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF0C6606A693
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 17:45:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF0C6606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=narnLB1V
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so808492c88.1
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 09:45:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797961545; x=1798566345; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1lLBA6BaxcKCWNCpqn1Ea1AvG0sQeIyUMuc4idnvsdA=;
        b=narnLB1V35Y6azc8H5sYBbUfka5wlKSfZh9HXXrOIHjn0PQNOW3WZ+c3SSvqwNrkX0
         PdRRReTVcvmJgSrXbu9jmW8zy6MKR0JqxGL5gdj/rIlDrlfZrlQm6rXxVPbwZ89rOsO4
         drNm29HhLRFSSZteesEQdzvLQKXATJv5k36Mro/mHw3IjZbu+P10wUARqQMCtmC2oHtH
         m5PTW6kV/D8NvqND2dM+3cM+/Cqb3oRFKWGS7TdcPkT75fB57H/xrYOR8lxL6AEX9+7n
         /wR4Wc32n0C8COaXO0DohR+YAkEErUzJ/ZS68l13siVQPeqX/JHv5Ip0C4hzlbgWQyrV
         OojQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797961545; x=1798566345;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1lLBA6BaxcKCWNCpqn1Ea1AvG0sQeIyUMuc4idnvsdA=;
        b=Bj/MsulMkpmV3HQ8WaPyn7K+/rvr0hz+iEA0g4fR92uaDshEbixZSRIjPjvuD/j620
         L/6Kmo8hV1MUrrvBmNgnkZQin+0su36GloBinXFXUc3q5yqtrrw6R3RXPvGAlXN3H/iJ
         MCh+LY1I84fYvNPl0R6PjaFs9Hm9gOqJgj2SoNfc/64SgUkNP8AAmLnuj8k9zFDldvUi
         bQN1BxSrB+37aqEdXH4d/oj1afhTno9gFrayn9gvPgUQthKg9ZtdBNLlekBGpuNLQzXe
         H5/jTVgHyeKEpprt1ozMIZs70adFRCpmnoSPBLrp9AWRGJJdW8efJBw2EF6KauPFc0In
         W6Rg==
X-Gm-Message-State: AB4q+uENDojYGEXaC0IQjcRfZ7avY0QYwonLyWIeWFIrD5g56rERzGSe
	LQCJDor12naZIAupyUq48+z2eJiLKKUD88BD+SuvgODasMq+/0Seb40GqjIH7Q==
X-Gm-Gg: AZFdTZeP1q18PzVddv85HS8SBNUcanTaDmNi+O4+c7180ZB7wvPqKh6ArEiPXUYVceA
	VC/RyHPkdBhl6KZPJDBTybw5symwQS8/6MWwMPRmmKZDz8vQxj96KqSVmntcuj0Am+suUOZ0Nt1
	02Im6vv0UX1C5Si7I3JTafI1XUkcXLqUheIAjA74yOtk0idFqlorLGXl9ZV5YUf5rxwhGAucziF
	4ZgXVnRQ0k15ZiUMBBHQpbT5pZVnfygbGBBd2P3LjIzxAAtwh1yL411mfreG4nUmWLYaGdPc+6V
	hDJIwwCk/fDdjJjZntke33HU4YYMiFYF3O45vcuS8zhMv49hme63T2RtCycBY4Fg2zRRHqVxWT9
	R1PfF6KmsCbjSnL0w5Hmi9bnVOSMG20lGQ7uaQt9OA5cZ0NL+q8VWtWDqXDF57pnQA58jd5pQDp
	26Wbls3t9abkX5q3yzyWpv+TMGdlJ0UpOz1NhMVUjvrrjMFTzksFXCdpbwXhaHvTbmfBR6/KPFP
	mMI61Axv12VUUXvwR1S0wKNA1qXLgJA0gBe60UTCL/Ida2mOZTLmq6OAnm3tJfRbpdEQV+1qSUO
	DkVUElc6i/ngPcBLCKoT9r5wEj2wag==
X-Received: by 2002:a05:701a:cc4b:20b0:1b3:bae1:f5f3 with SMTP id a92af1059eb24-1c9b75feff6mr2415822c88.6.1797961544721;
        Tue, 22 Dec 2026 09:45:44 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm33569833c88.9.2026.12.22.09.45.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:45:43 -0800 (PST)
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
Subject: [PATCH net v8 04/12] net: au1000: report MDIO transaction timeouts
Date: Tue, 22 Dec 2026 09:41:25 -0800
Message-ID: <20261222174133.2885567-5-f.fainelli@gmail.com>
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

