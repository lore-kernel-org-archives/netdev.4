Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797307508;
	b=sO4YshblRS+Sukmve2FJlgdAXcfaK/a4ufVgmAmF4hUTdzv+aLJ0mv211fO5p1M5+m8T
	 P1bD1UvOUmrtHnRKdT7gECvCCUzJHsjtaDbQoOBlbJtEphaYCJTok0gSqOJx7HKLbvO/b
	 FHaYGA/ACvRfQDPGrMaCkFW4KKLopcngHmyteZy5y0ZhEpEH2QomWzSFKMQHC9ciZvWu3
	 k6i3cWnFKNfpADfH/FkDP50cqzNMF2lwMnCcLWrrJACM1QILlmkgXwt96bbWCoRSTXeFw
	 0MHpa/v9CIzSjSlQ4LOOPKnBNrlCj8sVD8Zw8ClQRDlakYqqgXVo8dx+ZLL4R0CXoSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797307508;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1lLBA6BaxcKCWNCpqn1Ea1AvG0sQeIyUMuc4idnvsdA=;
	b=ZogTRJpenC0AjyobO4F1AQ1Lcm7s2UgbA/GOo+BTkl15LkM/nbgz7LpGyYzcjqkf2Ooc
	 J5OoYsA62QbXwDWnN1CMGEpGyV5t+GYHvZ0OWl66WGdXatcklQN4Iba0ygSLJjF6G0zVG
	 I5UpQ/53v08i0ddJYOmlYV/fbFrN9YCQn9TS8Y8Dy0U6ZWb2Ex16LDKVYnw0HbDltGl2C
	 ShC5gy2eZGhKeex1J5irPzCykS6T5sn99KlBTa/v5deGAszFXWh4rDdY6TucfpQFroR0M
	 El0gji6d8kCjgWxtzOPitTu3mPLvmAMoiXGPyznirceEnBRmTeMAf19zbNjxyzjQbwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qp40yVV1;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39522606A6B8
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 04:05:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39522606A6B8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qp40yVV1
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38a2dca7d39so452450eec.0
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 20:05:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797307507; x=1797912307; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1lLBA6BaxcKCWNCpqn1Ea1AvG0sQeIyUMuc4idnvsdA=;
        b=qp40yVV1xj7Igfd9FF5kxDgkikkiggw6ib11Vuxreg5q58j88fAzI1XYre7tMggUPy
         iVorIRyPVaFMwu8l+FnCD+V7bIpBhxJcGk5BeBiSIJa+GjUx+EWb71vJbHul5Rk50lTP
         d78RkO+3C5VftIcy/wPHZj0xEOM2G5AjvdA02JFVocC2cwwGYziwzmzgEVGQL5XufTGp
         fMTjouiIX33Hnt2fy7lmmXPO7Zr2n+sf+Ga8nrI4YzaaNuNh5qkG+R3C6kvg+z/+mq6G
         ty9s0a7Cg1R406TsJm/aUX+6Jno0g5PrneOU47a2Kfs0ts/0FflVjqF8BhpqwBwiu5cg
         WlzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797307507; x=1797912307;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1lLBA6BaxcKCWNCpqn1Ea1AvG0sQeIyUMuc4idnvsdA=;
        b=jU6xqHyVRRruGhfCsLCWaMYEdCB0RK8E7vusKZQ02voywTKKOoHprQPfhRAGAgr3kw
         XuWUU/dCkAeY1QntqlGo+LAxGr2AxrAuA3dVLsRi+otmv+w5xHDNq9jVa/ErnLd2vxmy
         3wBakYkjUEN42VM9tRH60f77CSZ3OiKE8IFjKASK5BsMP0qulp5C208LdTNme+N5Gtu8
         /VIIz9hN1a8u60hqueQCyDnNdjUbZszRvVbAOw4wpGXQo+h/O+kPwcLDNZLaItO3nWhW
         D1YaikgTO/aj1TuiFAtKnH2/+/qGlyaiJVSDv+cMzX9t7fmw7fUKxPI4zYbFArkpLkP5
         3tkQ==
X-Gm-Message-State: AB4q+uHYtGkhxJVoKvWr10+oYiP5rw2bdfeaaYyLnouri38CjBtUeM//
	oHPHxo5t4OVuyK1Wcx2mG/BB/oj2C3U2OUKT3VjyHC9b+WnpuZkYmsaWE5IpYw==
X-Gm-Gg: AZFdTZdYBgiqdgtyTZOiFMgJi1O5R2w/UKPYYKhk3m5++Rjv78Z5sqPmLNGa6wxxQCn
	2ztEXCmCia8HC+8xPPOf9FDU3F0eD93ao5Kt/X7I3DswEQ8Se6dF7eCzP/Yg3wKJUkjkJLo03nX
	OVndgw3jdnsmY/hs5UDDtT/6P65sdzgs+1SPTHMqsUhHzbHcqGm6MscuhtLQBq6AuXQKwGUp3Ik
	1RgelzOymMej3SLFXsoy1q6zLfHTCpOy4K/GXAJ0Iia9Oa0fJuSMitLtz/Tj8+dHCPMqVq8EHiK
	Y0dBOIDsv13v2Zrk6PnzaIVWqoR7RsIpf6+p2eBMBL8GvIYMfLxnecPi03sO4IhTZM0HW4QKRqd
	yEs+nJqypp8J+QaxoZjkplcnCAJBH+yvyaWkc396IYP0j4M7oJKmfdISLXoonRCKeZSFi56RYAF
	K8kGTF28GJSOcZ5nBcvqnKF0hxy5/4JgAv1bb+q/BG5VDK53Da//vYWb4t8agnQYSlC/NC4yYCz
	RY1R5Om7PUwAqX/PR38UvQ6ACz1ReoE1qeUt2OXrgcE9kdS+7q6tyBwGR7kKP5Nu3Z3jdIusmEA
	QssiHHQA
X-Received: by 2002:a05:7301:1f01:b0:375:e4de:96d3 with SMTP id 5a478bee46e88-389fc98a52fmr9708630eec.31.1797307507162;
        Mon, 14 Dec 2026 20:05:07 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1d4fsm1823932eec.1.2026.12.14.20.05.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 20:05:06 -0800 (PST)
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
Subject: [PATCH net v7 04/10] net: au1000: report MDIO transaction timeouts
Date: Mon, 14 Dec 2026 20:04:49 -0800
Message-ID: <20261215040455.33732-5-f.fainelli@gmail.com>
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

