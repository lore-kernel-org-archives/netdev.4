Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796006331;
	b=MOuCSQ5tjJ4uWUW6jMZSDUgX2bcs/2z8YdrDyt1kZSJjBxqDkngn1BZeort5oZKK6wNY
	 S6r5rLNIxOTbiwtJp+a/UUNqQvVKDuk3MOIgFdyPnvKcM1/t3855g58fKfixyBtzqeKIM
	 Cb9MpfLryqHHC0+gzwySP0Y8KgHmiINKxCgTLMLfEuCczq0642f1n4hrhDuKO9Lhi1GhQ
	 q6WDgRj/YYfY1H4dN9xx/rEgp6wcBd/I/j6Rltm5lbTf3n/5EKz6GMGeZ22yRL3CTye4J
	 ruD1r7ApUGPtYoRuksok3frYr46lSS/l8aUWmPGP+H9+q8loQ4qqzSA1M16+PQph1ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796006331;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=cvVCqY+CnTKPfP+nXBCBckkQkrgnjwiOCyvysGodOQY=;
	b=bK9ZRUK3KSylMLmA5StC2O+o9CbI0bl70Cba/K6tilY/TjLRgAo7rayC1pvh/CexnZwH
	 6TNiSChaB666AmOe8jPOkyF1t9jiEo1xJwW5CpG6MRLijJ9S4XLRnyH1eNcrUF5jlB4Jb
	 xWwgG3sxUT5fkEHjNzsSrSaxj1XsBqgRLkC71RyV6lWZplQMYdUs+WDaiG0couj5+UqdT
	 PQMvhlXrkVjcqlD07NTsHimgc4mW0iskzA0LNz0raQE79ZGdN83EXqq58nagY+TZC/moS
	 N+4d3hNO0YrljxvNjnYXRD3t430USORgbFaXd8sebSGAGYc4D6oiWpBaFMQQ0OSI96g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=KAaeoQ56;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F406606A33D
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 02:38:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F406606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=KAaeoQ56
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=cv
	VCqY+CnTKPfP+nXBCBckkQkrgnjwiOCyvysGodOQY=; b=KAaeoQ56cXQWXnMJbp
	9IFbd+YSE++gcfQ7Q6PUcbZIJMoVPcyJ+eQU9HOfSR7tnXGQPqKjZv+S1S1p2o2w
	hbm/TrBE9avUbVxaoY2FRqqtRAjXdvkQh5SxUZJNWBSJN17/rYBgHzhEz6HvYKQa
	GRwsrBglWSB2k2QLpxnYpz4OA=
Received: from Precision-7960.. (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wDH7wOH4Qxrij_ZLw--.6755S5;
	Mon, 30 Nov 2026 10:38:05 +0800 (CST)
From: Hans Zhang <18255117159@163.com>
To: andrew@lunn.ch,
	hkallweit1@gmail.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com
Cc: linux@armlinux.org.uk,
	netdev@vger.kernel.org,
	Hans Zhang <18255117159@163.com>
Subject: [PATCH 3/4] net: ethernet: smsc9420: propagate mdiobus_register() errors
Date: Mon, 30 Nov 2026 10:37:44 +0800
Message-ID: <20261130023745.820141-4-18255117159@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130023745.820141-1-18255117159@163.com>
References: <20261130023745.820141-1-18255117159@163.com>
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
X-CM-TRANSID:_____wDH7wOH4Qxrij_ZLw--.6755S5
X-Coremail-Antispam: 1Uf129KBjvdXoW7JFyxGrWkuw43Cr13ur48JFb_yoWfKrcE9a
	18Zr13JFZ5GF1Ykay0kr13Zr9F9F4kWr4fur1jg3y5Aa4293WUX3Z8ur1rAwn5ur1FyFZx
	A34aga9rA34xKjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7xRveHD5UUUUU==
X-CM-SenderInfo: rpryjkyvrrlimvzbiqqrwthudrp/xtbC7A15HWsM4Y0LGwAA3e

mdiobus_register() can return -EPROBE_DEFER.  Return that error instead
of converting every failure to the initial -ENXIO so the driver can
defer correctly when probed from async context.

Signed-off-by: Hans Zhang <18255117159@163.com>
---
 drivers/net/ethernet/smsc/smsc9420.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/smsc/smsc9420.c b/drivers/net/ethernet/smsc/smsc9420.c
index 0c97211b6254e..6b563b0c7cb06 100644
--- a/drivers/net/ethernet/smsc/smsc9420.c
+++ b/drivers/net/ethernet/smsc/smsc9420.c
@@ -1153,7 +1153,8 @@ static int smsc9420_mii_init(struct net_device *dev)
 	/* Mask all PHYs except ID 1 (internal) */
 	pd->mii_bus->phy_mask = ~(1 << 1);
 
-	if (mdiobus_register(pd->mii_bus)) {
+	err = mdiobus_register(pd->mii_bus);
+	if (err) {
 		netif_warn(pd, probe, pd->dev, "Error registering mii bus\n");
 		goto err_out_free_bus_2;
 	}
-- 
2.43.0

