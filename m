Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796460330;
	b=pK4coOYe1l2g2WiZFuLUzyRF8SDOx+I1ZgYQJcnWoyjLKsJ3hZfe6MOISqsc4GsJD9L/
	 2XCrXVCd8MWoBTogsGZoO7pgG5mr9ZGPA2ubtQhxO5tSVzB4lhcbcv2Jskxm1LkBcr5DI
	 yLcCWjkzX0MtKldZ6KBKzp/PC+9Ka1eavFKdsGmGCy2oA5t0Y6XAxxtwlwXz33j5Y4ZbV
	 DFoNK2hZRYCk3gvx93Cdd+hYBzsE+Vp7KpuWsR3u4+PrCJtHIVghrU3LKX+vvH0jrpFza
	 qUiipi2aopYk1zS53A4gicqVfl00FL8Tso981OT/0FDussUpRcgvSfj1N9m4pFYsXBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796460330;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kjvQVWL5V/tmRvLkqx4eAg641tOc1Mq9RrPcYrNNckk=;
	b=IxiNsonb1boStQwypmLl7J4i9G+RE13OVSKNRtXN190KOV4lZlDUbHnS2qXiRGjFKjap
	 nXrhkEIl6ym7Gj6Y29iFlPhA/7asuHrwl+V1vdyMSIdZ/7OqieMagQCII4VIvzOSZGLnD
	 Gm8cDRDNQaKqDtCcC2QfYD49op4jCx2cygOR9cmJbDYG4yFvvlezIOchwDv1ptYHTxMIA
	 FMzYcPsZffK6iNsV8qyBUK8zckkbm8pZfSALz3h5VoEDtX/Ej9JrEpGGjUy4cX9Nb7Gt6
	 /XcPH4N2KahykvGMEaIu4dH/4t3nwiDs9XywFsgxxRARbq9IOk2OgaHJTIrIDwWsrcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F77Gz+0A;
	arc=none smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E5C2606A32F
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 08:45:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E5C2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F77Gz+0A
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3acef9307c7so14880401fa.2
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 00:45:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796460328; x=1797065128; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kjvQVWL5V/tmRvLkqx4eAg641tOc1Mq9RrPcYrNNckk=;
        b=F77Gz+0AxFE9z0D0fdxNe7pDYRi5dEPAPb6Z6n1oZAk6EQmTYqfTcq1FbdVgWFzh3Y
         aiz20NRfnQeUvSjSj3Vo3FuDIiOxH8E6ZTiJNQVNYX2n6dy46bYcZsWOI1xQEC3nIvGu
         ecxJ4VWZaz5rbtDh3bnXqVA/26vmG5AJDGIlGpS9fcwKiadr17Z7EfFcoH19XNpQ0mo+
         y2tMUbccg+V+NeDgU2VmNmayo80WMJAi60Wva8Tk8YgJfBQcjMjarNAGxAst3xIiXaCM
         UMj+wVReLes24ZeitbQrf04HHmkKkzgKAzjwMxw3SK5D/q3Bk6EI6rb/3lLw5f7bj5Sh
         mf6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796460328; x=1797065128;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kjvQVWL5V/tmRvLkqx4eAg641tOc1Mq9RrPcYrNNckk=;
        b=Rcs+xV7GQ+kpjobamg/9N+vjorDX6OEg4epPivdf+FDbsQEC1UtAS12olOm71ANQY3
         eX7y49pSOdGQMZ6I/cGitoFSPHwGGMadtswFAddhjqGVbjXis4R2pzX2EWFW0TxTEDBW
         3pGyQ1ii3K9rc4FgIdrfUpe8NeRZwLrtY8hg4+yXG3sJQH5h5iGt8Q3NSptDhSofAyqd
         3TVhplTdahjswnatxoCwA9S6EnAd41hHRQAw4EmhqIEs4FurSlWD74JVLVu8vwXfuSlN
         Ku1AtVAYEjERFgVrge5bxETC15fJ36KzK7Mnqt8hMuIpaYGih7x313E/m+/KX2ONuE9Y
         +XtQ==
X-Forwarded-Encrypted: i=1; AL+hErGKET/9y2LO+wy39+YH9Fo8zn5D70nkwIce0PhQEQzrHNAS75c8wd6IovCdZSk5ipwSg4XOZf0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEFp4036uSck+zdwWlXrNSuSo+F04yDXvZUVg8UC71y7h/3g5is
	4n/2sg+78TjAQl/i06FFiHKZ3LpI19rt2gLrK8Ruc/fsChuS7ESp3f4NQSnZZQ==
X-Gm-Gg: AZFdTZeIPtIsOlWytkrXJwj2ECkbSvc7ZGFfINuyz4tAp5Wr+2qXAnAoPx8UXTbQSTr
	fp+hHikpnjhN6hjqbieJxoudq0CBV7NPJWGQooD6ZUj9nmEZPEkL1hpH/uw1WfSDOUnjApVdrnp
	9zjLpdSoMM++/eTNNxXjH8LnyNhuNewIM07T242QXg2CqYA48h+oOsTg6zvdnRLsva+YY0Ebxdq
	u23fo1/6rGBJjnBrC0AftbXAxdgW0DWPRUfeVVCfZV5o0YW9fG/4+pjQWgBc0UQIB8zP1ub2oCp
	yQ1veYjEGrufIUb5pBuvKfPAinH8vV5a8gMNupfnFo8KmNwpBePBTzPgAXYJB4HyYRaD+HSzvb0
	gqU4l2FPsDysxMjNhnT92/5vq3tVVqEi7UEbY1msF2UVQqFoy8BGitj5c49ENzREc92fXZUKQNH
	IXweBXJUAmELrSRfreB1kzpt2BQDHy7XRSqpv6dxPl2lR7xTgYZcJUYaXXe2VCwW9MGxjbBKy0E
	DkF9/3qyjsZG8rajzs5qE/2cY060nyXEuryqBUupVMFvtZXwC2btdOMj/rWQH4aEoRPlAB6jyAd
	B8eviA1ps3pTw62egaZyqlsRUVwebnsgk35m0tH0URQ=
X-Received: by 2002:a05:651c:41d4:b0:3ab:3b73:4560 with SMTP id 38308e7fff4ca-3b0043fbb1emr10829351fa.11.1796460327944;
        Sat, 05 Dec 2026 00:45:27 -0800 (PST)
Received: from NB-6746.corp.yadro.com ([188.243.183.76])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b0037deb88sm15706571fa.36.2026.12.05.00.45.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 00:45:27 -0800 (PST)
From: Artem Shimko <a.shimko.dev@gmail.com>
X-Google-Original-From: Artem Shimko <a.shimko@yadro.com>
To: andrew@lunn.ch,
	hkallweit1@gmail.com,
	linux@armlinux.org.uk,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com
Cc: Artem Shimko <a.shimko@yadro.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next] net: phy: convert mdio_bus_phy_pm_ops to DEFINE_SIMPLE_DEV_PM_OPS()
Date: Sat,  5 Dec 2026 11:45:21 +0300
Message-ID: <20261205084523.3241005-1-a.shimko@yadro.com>
X-Mailer: git-send-email 2.43.0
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

Use DEFINE_SIMPLE_DEV_PM_OPS() and pm_sleep_ptr() instead of the
deprecated SIMPLE_DEV_PM_OPS() and pm_ptr() macros for
mdio_bus_phy_pm_ops.

This allows the compiler to drop mdio_bus_phy_suspend(),
mdio_bus_phy_resume() and mdio_bus_phy_pm_ops when CONFIG_PM_SLEEP is
disabled, without needing __maybe_unused annotations.

Signed-off-by: Artem Shimko <a.shimko@yadro.com>
---
Hello,

Compile-tested with CONFIG_PM_SLEEP=y and CONFIG_PM_SLEEP=n.

Now after compilation the .pm struct will look like NULL field
one in case of CONFIG_PM_SLEEP=n and we can remove __maybe_unused
from mdio_bus_phy_suspend() and mdio_bus_phy_resume().

Thank you.

Best regards,
artem

 drivers/net/phy/phy_device.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/net/phy/phy_device.c b/drivers/net/phy/phy_device.c
index 60440b62e6c7..4730105b15f1 100644
--- a/drivers/net/phy/phy_device.c
+++ b/drivers/net/phy/phy_device.c
@@ -332,7 +332,7 @@ static bool mdio_bus_phy_may_suspend(struct phy_device *phydev)
 	return !phydev->suspended;
 }
 
-static __maybe_unused int mdio_bus_phy_suspend(struct device *dev)
+static int mdio_bus_phy_suspend(struct device *dev)
 {
 	struct phy_device *phydev = to_phy_device(dev);
 
@@ -364,7 +364,7 @@ static __maybe_unused int mdio_bus_phy_suspend(struct device *dev)
 	return phy_suspend(phydev);
 }
 
-static __maybe_unused int mdio_bus_phy_resume(struct device *dev)
+static int mdio_bus_phy_resume(struct device *dev)
 {
 	struct phy_device *phydev = to_phy_device(dev);
 	int ret;
@@ -413,7 +413,7 @@ static __maybe_unused int mdio_bus_phy_resume(struct device *dev)
 	return 0;
 }
 
-static SIMPLE_DEV_PM_OPS(mdio_bus_phy_pm_ops, mdio_bus_phy_suspend,
+static DEFINE_SIMPLE_DEV_PM_OPS(mdio_bus_phy_pm_ops, mdio_bus_phy_suspend,
 			 mdio_bus_phy_resume);
 
 /**
@@ -632,7 +632,7 @@ static const struct device_type mdio_bus_phy_type = {
 	.name = "PHY",
 	.groups = phy_device_groups,
 	.release = phy_device_release,
-	.pm = pm_ptr(&mdio_bus_phy_pm_ops),
+	.pm = pm_sleep_ptr(&mdio_bus_phy_pm_ops),
 };
 
 static int phy_request_driver_module(struct phy_device *dev, u32 phy_id)
-- 
2.43.0

