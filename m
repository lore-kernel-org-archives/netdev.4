Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796099045;
	b=K5reRDN7+TgXhxwKCZmYYDzAnML05kp+SvDtmwewETCDbM6GgblFlZg1TQRxhWCxcK+B
	 lPQ13Ka5pg9+pxc3hKnStvc6K41uKZwwr57FKH52VJe6mlh7QiFsKcb4YAshZV1zOrZj4
	 dIkVhXDtIKEr2rFJ5pCKCFVRbJfqJY75glpfZtnzWov+8aF/2xgQb7i/v96mR0LUtiYJZ
	 8P1QAJWD/NgVYSFeRzSwWWJTb0z+18h30x+ul1MmsUeQ/DfBR21wEUSuQTLMi26A4WMw5
	 mFMPxkwfNHDXRtwpdWDZOHTPUKoSUWw7/uHRUA1dmcfwCOLaljTNIkAxjwUO13iGBNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796099045;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=vlcQpqAdNW9upQlarXFi1HxpSqD1aoYSnhoqp87fmOQ=;
	b=dKMSTei0EauT2W0hvaUI3w5+wvqk6dWFkI+IMZg9fQqtcZR3/yHNjRqvrDVoHT4XpK2c
	 pSXxAMFU6iA6iwYdjuM+yhHIVi74KlMbM75g6bizHYP6yqFeOsANt7KaJpalOZU9KEDaM
	 kg+y1IMN/Pi27bPw21yl0RrAuoVeXdoX/0N74bGR5cOcOwti9j2c+4yMYkT2g+5k3GFUP
	 YCCvvzsb8G7gKQ2YxIbxcBxUlP7jzFya3itQKRIs5Q8RxTcl/WGQRCmcmXH4RQuU/VRKH
	 W5lu/EgseBoqi5r59spl4jwpbMvGYqz45sAEEnQ1MSidGvuQ///PXHHPCgWT/30fTFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jC8N+Pz2;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BFC5606A325
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 04:24:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BFC5606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jC8N+Pz2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=vl
	cQpqAdNW9upQlarXFi1HxpSqD1aoYSnhoqp87fmOQ=; b=jC8N+Pz2lQtZZoonSb
	DWPkOjJHkAD/H0uN2/E2lSmmkE/u83C/ZflglJAfM+3W9RZwMRLkKAWUBspGaAcM
	adOrCY6z8HzJIu/H8zcFwo8EV6E4V6KIWwityKPzArdgOyZO6C/BITOxWKarS9Ar
	STMadyP960VoULs/O+emlsr/Q=
Received: from Precision-7960.. (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD3_yStSw5rwvW2Lg--.24528S4;
	Tue, 01 Dec 2026 12:23:17 +0800 (CST)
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
Subject: [PATCH v2 2/3] net: ethernet: smsc911x: propagate mdiobus_register() errors
Date: Tue,  1 Dec 2026 12:23:01 +0800
Message-ID: <20261201042302.846523-3-18255117159@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201042302.846523-1-18255117159@163.com>
References: <20261201042302.846523-1-18255117159@163.com>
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
X-CM-TRANSID:_____wD3_yStSw5rwvW2Lg--.24528S4
X-Coremail-Antispam: 1Uf129KBjvdXoWrKFykXry5Ar45WF13KryDZFb_yoWDGFXE9F
	15uryfGFWUWFyakw48tr4ayr9FkF1DWrs5WrnYq3yft347ur45Xw1DZFyrJ3WkGr48AFWD
	A3sIgFyxA347KjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sR_co2UUUUUU==
X-CM-SenderInfo: rpryjkyvrrlimvzbiqqrwthudrp/xtbC7BVeAmsOS7XvwgAA3T

mdiobus_register() returns the actual error code.  Return it instead of
converting every failure to the initial -ENXIO so the caller sees the
real error and can handle -EPROBE_DEFER in board-file or out-of-tree
setups that provide a reset GPIO lookup.

Signed-off-by: Hans Zhang <18255117159@163.com>
---
 drivers/net/ethernet/smsc/smsc911x.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/smsc/smsc911x.c b/drivers/net/ethernet/smsc/smsc911x.c
index 3ebd0664c697f..0d6d64b7c5010 100644
--- a/drivers/net/ethernet/smsc/smsc911x.c
+++ b/drivers/net/ethernet/smsc/smsc911x.c
@@ -1101,7 +1101,8 @@ static int smsc911x_mii_init(struct platform_device *pdev,
 		pdata->mii_bus->phy_mask = ~(1 << 1);
 	}
 
-	if (mdiobus_register(pdata->mii_bus)) {
+	err = mdiobus_register(pdata->mii_bus);
+	if (err) {
 		SMSC_WARN(pdata, probe, "Error registering mii bus");
 		goto err_out_free_bus_2;
 	}
-- 
2.43.0

