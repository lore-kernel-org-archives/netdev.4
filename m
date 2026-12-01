Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796099031;
	b=zOReS1vPuasH8vfLvCzevVJHdZ7T6LYXivplKgN2Gu3preTckCFxUi1BDza500hmcFRO
	 u0RDou8K8peZ7ktWBin/el3F6WYXodZ0ts0j1lySqbN1ZRncCNivXZWHTEm0D/f5rngWO
	 UfZIazR+vO0mCkcYH4gpX2V2XV8R2/ApFYS4NEbKc27ibRTMqYaJTYI1iEGTyTbaBQ1ln
	 Se7iLRc8+K85Kqxn7f/weWiWuFLeE6V8st/+6LDwVeVoqxu6gfu/VmFA7U8QANdfHVTur
	 TekdaOFelqR7bE1a3UQC0nGzjU9R9rwWiYj1VciQ5X7rhjFZDki1Jyx3eQm6n1z/8bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796099031;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=ZUrQ5Ua/nBG+lxB4ECO8ysxxfW5r+ErC4YHQkE9r4oA=;
	b=hWHGXd6swR0EGztvFsjU7qNQ/GAxUgVKWalsRIhIhE/HNH8odi6uvDZ5qF+HIAWKKecj
	 prphk445KVnCRLXyuKIJYPbDnl915kXbEN3bgDr3f5C2Qfb1kjI6WyqB+WHiwNgaUinHK
	 W/f5YUPcDp+ZM8Q/uO60KVNKYvfJ1I1Pix+NToGbIFdiIskv1YPLX3fjNEJW1Or+WR1Hc
	 WcQZxEZDpGF6OKeitavMCPMB7Djao8Pc0Bv6l12qultDXrSjPqoBmqi2evTlzSJHnewCG
	 eBQ6OwTmcEg0VccnyRbRitEGrINsvbEcf2b5xt2pFWu8jQr2gQVa54W1ke4mJb8D5Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ONSjffDl;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3946B606A32C
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 04:23:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3946B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ONSjffDl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=ZU
	rQ5Ua/nBG+lxB4ECO8ysxxfW5r+ErC4YHQkE9r4oA=; b=ONSjffDl1FHDNoucRq
	GJffCVWzX8DHyCxkdCvQscfXx3oyBPoBwT9C1HXnTaQySu7bOEjbmh9KXVE54sJY
	1QLZY8Yawlkijijy5Gf8sjnuGNuwBL+RudnDVmA1x8tpD8/ezEWODOcf0rk4ryQS
	sdC8PGoElPYI217UlyJjhngc4=
Received: from Precision-7960.. (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD3_yStSw5rwvW2Lg--.24528S3;
	Tue, 01 Dec 2026 12:23:16 +0800 (CST)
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
Subject: [PATCH v2 1/3] net: ethernet: lantiq_etop: propagate mdiobus_register() errors
Date: Tue,  1 Dec 2026 12:23:00 +0800
Message-ID: <20261201042302.846523-2-18255117159@163.com>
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
X-CM-TRANSID:_____wD3_yStSw5rwvW2Lg--.24528S3
X-Coremail-Antispam: 1Uf129KBjvdXoWrKFykXr4fWF1xurWDtF43KFg_yoWftFgE93
	9avr15Jr48KFn0kw4UGF43A34jvFZ29r1rWrWSga9rtwnFkr1UXw1kCFnxXrn5Wrs7AFyU
	XrnF9rW7K34fKjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sR_DGYJUUUUU==
X-CM-SenderInfo: rpryjkyvrrlimvzbiqqrwthudrp/xtbC6xReAmsOS7Tr+QAA3r

mdiobus_register() returns the actual error code.  Return it instead of
converting every failure to -ENXIO so the caller sees the real error.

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
-- 
2.43.0

