Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796006332;
	b=Aiyi+iW3s2IwSSi5wsQR22TEncT/Up1uYfixISOiR+QArASoj7IwGOllc8/U2Os8buTa
	 N/bBHYr504iZkxuDa/JP1TkQ8BLZap8G3svTLZHIPC6wTKiluuWAih1I1xMK959f4vxrv
	 jdj64j0amVohXsXFxM4OIN3zNz8aHpsuVzLNcPP8WbM9wUPNCVeCMj90JjaSKjeYERK2Z
	 A2c8fK/OEFitiFdNhq2JEL6UykWOHadz+/wa6+d5aRq7kGgZWEwZeqfMbjeG3fgfxzIcy
	 plhW8AaOYsmhr0VTJyaVAXrw4Wdq1mRD5BydpAtKSMNqqB+BQzcX+Lmo8QCUQtK1HmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796006332;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=zMZHS2xMAgcl1tqjt6V/ezPY/C4ZReyDtZHPLsB3wZg=;
	b=vQGfxa1Tydih0Ns89wBonSlnUbc30PgdAMAgQDu+XfI+oIkfUz94MTuWrkzjpcixx0X8
	 /qj50PvDBqyOrbZBmVNZW2mpOmcKOVXPoSbneFOJ6S0sna5UKIHCBld2ccaQ1W4ISSwvv
	 joHv0pwyA8ul1D9F/YWRC0TqeMeoZGIa2Yrih+1D0OqDcKZ/TWvdsR5TxAoGWvaeRCT98
	 2PSdPq+c4Vjc4POZ8M9uQqTyEeLdIGTb3iCGP85NJG7khZGuemsIe+er6Ts9rTcC0wotf
	 dDPGjFeBfZC48blzouZylMM+2UFblZ7oDBQULKVLaOEXVx/70V9tflnjBylHQ3bItXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=LT0zHHS8;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C347606A33A
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 02:38:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C347606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=LT0zHHS8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=zM
	ZHS2xMAgcl1tqjt6V/ezPY/C4ZReyDtZHPLsB3wZg=; b=LT0zHHS8h+KHwPso6A
	2bQhXXTS90NNJCGM0eFZb14OgmsltgzFohuyxM/FODq+K1nEErPxhyFoBiKq0Mj8
	cRA/oYYabCvIKpoWp6GXOBMZfBR/8sIVbZKmzF/PZmcD4DiMOJ9Xy16vE1H07sOT
	uy9KdUxiypkLvle7FtCNgoNUU=
Received: from Precision-7960.. (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wDH7wOH4Qxrij_ZLw--.6755S4;
	Mon, 30 Nov 2026 10:38:04 +0800 (CST)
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
Subject: [PATCH 2/4] net: ethernet: smsc911x: propagate mdiobus_register() errors
Date: Mon, 30 Nov 2026 10:37:43 +0800
Message-ID: <20261130023745.820141-3-18255117159@163.com>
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
X-CM-TRANSID:_____wDH7wOH4Qxrij_ZLw--.6755S4
X-Coremail-Antispam: 1Uf129KBjvdXoW7JFyxGrWkuw43Cr1fXF4ruFg_yoWfZFcE9F
	45ZryfGFW8WF9Ikw40kr1avr9FvF1DWrs5Wr1Fq3yrt3s7ur1UXr4DZFyrJwn5ur18AFZx
	J34agFyxA347KjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sR_5Ef7UUUUU==
X-CM-SenderInfo: rpryjkyvrrlimvzbiqqrwthudrp/xtbC7Ax5HWsM4YwK7gAA3q

mdiobus_register() can return -EPROBE_DEFER.  Return that error instead
of converting every failure to the initial -ENXIO so the driver can
defer correctly when probed from async context.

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

