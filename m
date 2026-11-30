Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796006331;
	b=msnmzvTqoHLX8qfuqm/71oSYqD/TU9o8IvBgts8LUBqjBjcCvfQ6sXu0hfYgbRKu+0P0
	 Xovp1JbDe+mssgTN2VeFZlbU0xdeRTnHGowlEYMguNSRF8m+LjGVRG03+0xjX7yt12xdv
	 u6lEnCSdpXbA1H2f193Oe4fZfEmj0Ief7+ebRXt5YmY4EH5gDQnQB3vS6t8UhwekSSTS1
	 El20frJXWOwcuVeLz2dOoUKWqEmICmgQlyNZ4EQTgd7jI1YSNwG++30VSwxwskfa9Rc9r
	 EbYt0xjBy4S8Des80N1Vq3LcXDjJHFf2yavm/buiO6xyXmZAP+bh7EhpLSw5xEtN9YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796006331;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=rT+DG9NYbu4WBdgLSHkRzfutW2StodD9qfyd7Ut+EkA=;
	b=ZvinzdlytYxrBDA3KR3LRzDWJK5kpFktMdoSmoleFfg96k8oYnv/pFsl2Pu9AuBJLnwk
	 nBmWk5yUFq3Q8URjgWmYUxGJot9aHXWNoM6UgIXVMZwz/n31//tKP5i58oqYL7EVQ/COS
	 MMeDow9NppklnMIAlhkLOJya2TDsWDHE3omRwSCrJUdercKTkpdsavq2sutqqBVRbNeew
	 qVAhmMOiNYfYUS7BJZ3fyWKlV5pajY0XoZcZMK0i9KbTfPpt4MB43LVlW5y1Ac0h/gcht
	 GkldUVNtGNDFk2idkrBDulcxJhiuwqc/hmMhvYCn9+UK3gXuZIfHJcNUVnqMag5tSxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=IkYXLUF4;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AB55606A33C
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 02:38:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AB55606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=IkYXLUF4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=rT
	+DG9NYbu4WBdgLSHkRzfutW2StodD9qfyd7Ut+EkA=; b=IkYXLUF47VIhLwp0sV
	dY6T72u4vhtRi6M+Kff3J8NXPHTVMnQSVo6eTfbRB2e40+/vkwFYTD+kDX7MCBIg
	20i7hNc14TlARcZFgDSIAMI5Fo4bypszWuzGKAluxyYH2xpHFg2eKuvuq0/9YkIU
	LmZgDjBH7YNRce7vby3izrbjI=
Received: from Precision-7960.. (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wDH7wOH4Qxrij_ZLw--.6755S3;
	Mon, 30 Nov 2026 10:38:03 +0800 (CST)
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
Subject: [PATCH 1/4] net: ethernet: lantiq_etop: propagate mdiobus_register() errors
Date: Mon, 30 Nov 2026 10:37:42 +0800
Message-ID: <20261130023745.820141-2-18255117159@163.com>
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
X-CM-TRANSID:_____wDH7wOH4Qxrij_ZLw--.6755S3
X-Coremail-Antispam: 1Uf129KBjvdXoW7JFyxJw1fWr1UuFWkCF1UAwb_yoWDZwcE93
	9Fqr13Gw48KFn09w4UGr43Z34jyFs29r1rWrWSg39rJ3Z7Kr1UWw1kCrn3Zrn5Wrn2kFyU
	XrnFkrW2y34fKjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sR_VyIUUUUUU==
X-CM-SenderInfo: rpryjkyvrrlimvzbiqqrwthudrp/xtbC6wx5HWsM4YwGKAAA3n

mdiobus_register() can return -EPROBE_DEFER.  Return that error instead
of converting every failure to -ENXIO so the driver can defer correctly
when probed from async context.

Signed-off-by: Hans Zhang <18255117159@163.com>
---
 drivers/net/ethernet/lantiq_etop.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/lantiq_etop.c b/drivers/net/ethernet/lantiq_etop.c
index 83ce3bfefa5c2..8c64687c3fd85 100644
--- a/drivers/net/ethernet/lantiq_etop.c
+++ b/drivers/net/ethernet/lantiq_etop.c
@@ -400,10 +400,9 @@ ltq_etop_mdio_init(struct net_device *dev)
 	priv->mii_bus->name = "ltq_mii";
 	snprintf(priv->mii_bus->id, MII_BUS_ID_SIZE, "%s-%x",
 		 priv->pdev->name, priv->pdev->id);
-	if (mdiobus_register(priv->mii_bus)) {
-		err = -ENXIO;
+	err = mdiobus_register(priv->mii_bus);
+	if (err)
 		goto err_out_free_mdiobus;
-	}
 
 	if (ltq_etop_mdio_probe(dev)) {
 		err = -ENXIO;

base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
-- 
2.43.0

