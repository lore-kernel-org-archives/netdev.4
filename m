Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636767;
	b=zkAgvdtLfS63xHNnE6/pmpk0dgveGGyL/m5ybqf6X1Wn0Q/GVLncjQ2s6VE5fkA2kuNV
	 o8ubC7uj+yb9xIwyS5dX43wbX+8A4Iz00Uf7/QYwBVWVW5CYtnwbRnjCZ08KCEHb2kr4z
	 keWvYjyBnfCnE+25ogcA+rtx+I7JwQI6Sxhm14w9T0h/6vmNHpw2bMKbWh9kwsLYOvOyb
	 6uH4DELkmePQLr7pHOh1bqzMAx9OJVWEuFMmAL+mPQDGn7RQBv/Tibcye1Fuowm5VyXLT
	 eNZe/SViLYSgqIPlFG0hh17USVDejMQQSNCsHSAr8g9A2GT6shfZqrUz9eBV2XEy46w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636767;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JJtsmfsPw/T83jxZbpmNYV0ed4zHs+KhI+Nmmn09hXU=;
	b=iMl3Mm3lCoRsjVFNeh/soh9zqnDLahwEkB8yp6TyI4OyrWbkhAuDiMWCPrFOBMjHMXxw
	 Qc6GcC8e3H4Zl4IPCI+PUsNIbKz0Q1PHYRgajfWODHsXzjgSk13p9QYBif1jNqhdNw9Ou
	 FiBuNIVBsc+mtXW0ITlWXvmyz4GnRjSY7hI+zYWqMtbbrja75wBPZPIImSVR/MznNoPVa
	 GlgxOmVGn11lOjPxgBnnCnQ69H160M8m6pbfrvQmYHvDFZTEXnvtJv1iZEggjBGWu99Ha
	 e9H72wwe31AOkq5KZPwHXVWNc3oyZbOfF0xn1yDaiVmnRhNs80OD8HV3Vv96JiRjsow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ffroot.co.za;
	spf=pass smtp.mailfrom=ffroot.co.za;
	dkim=pass header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="j7SP/O1M";
	arc=none smtp.remote-ip=209.85.167.176
Received: from mail-oi1-f176.google.com (mail-oi1-f176.google.com [209.85.167.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A395E606A68D
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 13:19:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A395E606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ffroot.co.za
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ffroot.co.za
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=j7SP/O1M
Received: by mail-oi1-f176.google.com with SMTP id 5614622812f47-53dbe9b8d6eso5077935b6e.1
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 05:19:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ffroot-co-za.20260707.gappssmtp.com; s=20260707; t=1798636765; x=1799241565; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JJtsmfsPw/T83jxZbpmNYV0ed4zHs+KhI+Nmmn09hXU=;
        b=j7SP/O1MBoaj7qoI9Gjq0FmceMIkEOK3N9lQ+0Jq74oxPFyZCsv4u1MveEopm+hDAK
         oUBr74RRJkpYvFJRFzGw+CxHJO9QB27/q3wT1DN3HUg52bHv1TSemQZv1a3Az19Sgy07
         foypQDJudrm4A5HZZGtWYDLIFkO7M+VRMjAqn3CN3FMk1p+4A1l4X2QQuB3Mge5YSimr
         6c9sb6lBPnHlDRLxlTBvgRf+8PJMUI9kye5rb4YiGTM1j1uSFf0gqvjr/Vkd3ZNyKXrV
         dflCkdXwsKunc7/HAXwJsvBHBIulkD1HDIHYqo1TBd1rQDe+KhTLswWyKv3NxnVy/RLa
         sKPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798636765; x=1799241565;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JJtsmfsPw/T83jxZbpmNYV0ed4zHs+KhI+Nmmn09hXU=;
        b=m5Vz+DlwdjbaFJT+H0xCPMxOiJfCOozZp+thqN7y+ttO13YJK/EsQlHoybHVyMmesD
         EpT+1dNAgypcU32QBkOeeRnVNV4AypIEb+Lv571UMSatC59mNXDu1Btj2v33FotVm0gQ
         sj9FpZvbfO0qteoszmXgFiouAxrZ1zK2lrFdezXdxFR5ZcuKpIjVFauQn5IzgrAvB7uj
         Jvl083KbbYXgI73qMgj92GrB4bemfUX1XrddtE+rxw9R6PtBVQb5zVyO1mk4H8zDna3E
         GrfCYhJv6qX4UWGbSRjbJBfrNwgZGQfPZd0ItMrjyi5M6+EM9Hjw87Ihph1VLv6Gocr6
         tYSQ==
X-Forwarded-Encrypted: i=1; AL+hErGe0UN7lZ6CzisFZwUFD0z+VsMeziODR2B2L+FdIPY4w4l116GsAToc4jyo8JwMg2f7cbFwavc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEgboqL2TSTSaGtsGsq+g8MFGCCUHWpNQbnMW7OCHES2OPKITng
	x1Wu9GMhlYWKwc/23uJhS2P3kwEXYA8OifZetnfCt57JdHLHjAZeLStD9WrHDm66FIc=
X-Gm-Gg: AZFdTZdogs7GLW1DV8ZKuYSLfAYNf26zLASE/stoJwlcnQ7r8fjcaqUtDNSfF5UTjYt
	8phiWT4pqEASoXqiFGZeTJiMndaDOIORKoykY2j2UXo17NsUqLiFcexMMWysvZPPRKDn5FMlyGA
	xaoD/2awd6yxrzs3uG7fVGXMf5rsmom7p/cjYoNBNsxe73LFQyHWjeFaE5wTKWTqbU/czM6exfC
	nnDV9Z5Ls2HfNAYkN+JSTzSFSxlc1SN4/YokoQVU44Zvd0Vuhi53/ysFBZ6YPc2SeCYSaiTvWIe
	kAUrwmOmNJc7Ydk68N5Kf1nUqjr/dBxzsw53jTO421aSdLDE3cICcXvhaRhqWutx3Ql4qRxJXuK
	ORiK8g0PEpOuCdspaTaX68qgRr9Vt/ahKBEygVheLBTwepuKxeNRa+ePTfNw3Fxsi2tCq6rkmHA
	pVmYscqqObtj2NnoAKxtEeSlChoXAXwmSR2wdD5SzhigkXzFTyhb1TPSbxVX8+m7342qf0ddHp5
	i0k7cdSY/6qsby757CWGjCuJYsAlYA0BKgPWZoOGg8K8p/OR3xNKIHJ1YSJyxU09BqsN914oaFB
	z3NUreQoxqBOeWFewfoqDL5aYBpmTL4Qx0K8/u9FkYQlL52hSYrY11JIrz0SlXg2ctL1V5KqEz6
	RhQlR
X-Received: by 2002:a05:6808:1903:b0:586:73a8:c8bc with SMTP id 5614622812f47-589a334e2bfmr16644810b6e.25.1798636765485;
        Wed, 30 Dec 2026 05:19:25 -0800 (PST)
Received: from localhost ([102.33.165.38])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58942ed8d15sm19120122b6e.10.2026.12.30.05.19.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:19:24 -0800 (PST)
From: Andrew Gaylard <ag@ffroot.co.za>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org
Cc: Wells Lu <wellslutw@gmail.com>,
	Daniel Machon <daniel.machon@microchip.com>,
	Willem de Bruijn <willemb@google.com>,
	Qin Jian <qinjian@cqplus1.com>,
	Qin Jian <qinjian@sunmedia.com.cn>,
	Andrew Gaylard <ag@ffroot.co.za>
Subject: [PATCH net 4/4] net: sunplus: stop the interfaces before disconnecting the PHYs
Date: Wed, 30 Dec 2026 15:18:28 +0200
Message-ID: <20261230131828.532340-5-ag@ffroot.co.za>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230131828.532340-1-ag@ffroot.co.za>
References: <20261230131828.532340-1-ag@ffroot.co.za>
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

spl2sw_remove() disconnects the PHYs before it unregisters the net
devices. If an interface is up, unregister_netdev() then closes it, and
spl2sw_ethernet_stop() calls phy_stop() with the NULL phydev that
phy_disconnect() left behind:

  Unable to handle kernel NULL pointer dereference at virtual address 000002b4
  PC is at phy_stop+0x3/0x8c
  LR is at spl2sw_ethernet_stop+0x24/0x2e

Disconnecting the PHYs after unregister_netdev() is no better:
phy_detach() then removes the "phydev" sysfs link from a net device
directory that no longer exists, and warns.

Close the interfaces first, while their PHYs are still attached, and
detach them so that they cannot be opened again. Then disconnect the
PHYs and unregister the net devices.

Tested on Tibbo LTPP3G2 and Figment Design HW84 boards.

Fixes: fd3040b9394c ("net: ethernet: Add driver for Sunplus SP7021")
Signed-off-by: Andrew Gaylard <ag@ffroot.co.za>
---
 drivers/net/ethernet/sunplus/spl2sw_driver.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/net/ethernet/sunplus/spl2sw_driver.c b/drivers/net/ethernet/sunplus/spl2sw_driver.c
index e4dc3ef9e549..e9639758348e 100644
--- a/drivers/net/ethernet/sunplus/spl2sw_driver.c
+++ b/drivers/net/ethernet/sunplus/spl2sw_driver.c
@@ -556,6 +556,16 @@ static void spl2sw_remove(struct platform_device *pdev)
 
 	comm = platform_get_drvdata(pdev);
 
+	/* Stop the interfaces while their PHYs are still attached. */
+	rtnl_lock();
+	for (i = 0; i < MAX_NETDEV_NUM; i++) {
+		if (comm->ndev[i]) {
+			netif_device_detach(comm->ndev[i]);
+			dev_close(comm->ndev[i]);
+		}
+	}
+	rtnl_unlock();
+
 	spl2sw_phy_remove(comm);
 
 	/* Unregister and free net device. */
-- 
2.53.0

