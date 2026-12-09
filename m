Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796786603;
	b=2w3oaA//z9sDGlFM+tNSu2MjwIJ4itQVUsn76ryQrci1n66CH3iIVNoSFY6vxYH9359w
	 PtaN+Brwk28O4RPhsiOe8NiKQGwdV0XQnPz/t6Da/qoGfHMzG6TVQlwqkRHjiNr9RgqGC
	 rxKndM+5Ymwd6Yn/xzYVtob4QR4uD6zrwJ4aM4RqNA4a/Atdk4g9AR9nlaXRMcCqV/5CH
	 mvtkdTkSJJVcG6hkymeEzr1P3lnAXeRfBXEQpMMNa6rOBKI9QVMZs+XTUq2n/wrJOvWPT
	 v/Y2LIWi3g4p9Bgg0b6qP+MlO5TvfhCNDRDpFIhroc2pT/c+YSJNpVHiP0HH7A/vXGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796786603;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=v7jL6sYqnyISK4/eXKxEXs8d+cc4rmzaXdImlm+VVdQ=;
	b=tBhSBbrWZI6xdHJIoKCv+TWzeQhVE1cW67SVBi0CovufNkzfY79gj1WLMWipEyKItkMA
	 aRN5k1VuDzKOc/XmIW6yud2TZod7BnBe9tqMBDT9qS4dnfLMAM1CrcyqNXqppMtNBuTjn
	 Nysh9fYtFvMlS57hMiquULa6Ews9QkuSvxB0jwTqvWWEyrM290ftb846OvkAW+y2vXUPY
	 JUIzcmzhNX55qCEoOsB2PbECQyrv9RdZO7tP+hFY4lI1K2SXp77FnAjQiIuWhm+Cy+C1F
	 oMaUoa7no2MLwG7U/rhE51Wd61N1xpPO7hG21zlpHm0SgED/TjuHYRRJmvy5kRMeOPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=n3nzGLZt;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C471B606A334
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 03:23:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C471B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=n3nzGLZt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796786601;
	bh=ZxlARHk6AMYW2lMmFGpQtc6FW2EIC+nnJdlMKRyBL/U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=n3nzGLZtEJoZpp381P4eruVGOz0mHWfStxYNFxthauWFUCQR3pD2pSRFH1JYnX8gu
	 XgdqeUoLexa2itUD0sJ+pWSdU0JpcKDwhWAgTezHJKsoI9Aa/1Sjiue1wyf9JrTmk+
	 pVQVh32jlczBJORiSnmjVKTqEupgYpakmAmORj7uvpJfl02d3EjwBRY8eQqnRBkLAT
	 ZNWpz4nao52TrYKu12mhwMQsIzBrHuKKKhdKfBM+5qSeTreu6rH1iTo+tWMSweWPbu
	 d0hIDF1vsmPMEdMNylSOahgqJxM5jCXoPmAgyffg/Km40xbGhQfMOy4kuMB6z1dseW
	 uCs+Ur8PgMmVw==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 1C19717E3AD4;
	Wed, 09 Dec 2026 04:23:21 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Wed, 09 Dec 2026 05:22:49 +0200
Subject: [PATCH net v2 03/11] net: phy: as21xxx: Use the correct mask for
 the speed status
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-as21xxx-fixes-v2-3-a867366a7806@collabora.com>
References: <20261209-as21xxx-fixes-v2-0-a867366a7806@collabora.com>
In-Reply-To: <20261209-as21xxx-fixes-v2-0-a867366a7806@collabora.com>
To: Christian Marangi <ansuelsmth@gmail.com>, Andrew Lunn <andrew@lunn.ch>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: kernel@collabora.com, netdev@vger.kernel.org
X-Mailer: b4 0.15.2

as21xxx_read_status() masks the speed status with VEND1_SPEED_STATUS,
the address of the register it just read, instead of VEND1_SPEED_MASK,
which is the field mask the speed values are built with.

This affects the path taken when auto-negotiation is disabled.  For
example, after setting "speed 100 duplex full autoneg off", ethtool
would incorrectly report "Speed: 10Mb/s" instead of "Speed: 100Mb/s".

Switch to the correct field mask so the speed is decoded properly.

Fixes: 830877d89edc ("net: phy: Add support for Aeonsemi AS21xxx PHYs")
Reviewed-by: Andrew Lunn <andrew@lunn.ch>
Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/net/phy/as21xxx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/phy/as21xxx.c b/drivers/net/phy/as21xxx.c
index 5fb06cd765cf..05071ef040fa 100644
--- a/drivers/net/phy/as21xxx.c
+++ b/drivers/net/phy/as21xxx.c
@@ -740,7 +740,7 @@ static int as21xxx_read_status(struct phy_device *phydev)
 		if (speed < 0)
 			return speed;
 
-		switch (speed & VEND1_SPEED_STATUS) {
+		switch (speed & VEND1_SPEED_MASK) {
 		case VEND1_SPEED_10000:
 			phydev->speed = SPEED_10000;
 			phydev->duplex = DUPLEX_FULL;

-- 
2.56.0

