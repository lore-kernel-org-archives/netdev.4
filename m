Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796157101;
	b=x3kfbc36+x0xCCbJ1lbBMbYwNf35JrFvaZX6uYdUYjwiHSAmICtmsXguGNRv+p1OrCN9
	 IDXCYCb1WsyVwMiWzmQJuJsfZU+6+tA1bsh1Wp+ou0i7HUoUEhrgh5Zn24feWJqGsL0Py
	 q0qTJgs7mQYQdcfRPGDy7O2/gRkveHcRLCEym+AVFAri4D+w1+BSfd7vA0GWzQOlN+iuv
	 0yjSTaEx2k+FtuXtjpLCjAcUBjq/PW82PREkKyv42R+NvUlAtiMYVLSeOGqevg4aMAvyl
	 hF6g8v5QKrVUQHwpuS8ShvIqlzfQKYaWRCLVDrNczQLfsgUTfJPLVSCGasi01N01WcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796157101;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=B6fXLRHIr8upUNzCcZa7hjDIcaD2ZWw68JGIitT8GKM=;
	b=tJTMKAPWP+8S4EAlaxUnyjBMVV115wxoS4GpFZwUcH4DcPAoHrYsZs+nkjhyYXkUMjWn
	 Jbcs0B4QU5/pjJ2X3yu8OGJeVxt36R4uSsBiK0CWmRe9iIthE589LvNEZSWxdHPJguQmy
	 R4GFKbjazmqjiwo+rRVN0Lv3G4MNAAV2fNbJmHotqq7j0Rak9zEaSNn9Nlr3/ffG7zKH/
	 G0JY/BZh57dMz8Rbq5y7/PokPCh+ZAUipd55FhsvE7e3cwJHCcwoXmN4sAnKpNrms+CEA
	 BXwDgXdnMGZSGpa0jv1KxrJRF9BGexDmX74MXuNB0h+JqQ7NXwFTNaRjKj9sc0aMtAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QFkjgc0W;
	arc=none smtp.remote-ip=209.85.160.52
Received: from mail-oa1-f52.google.com (mail-oa1-f52.google.com [209.85.160.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79A15606A335
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 20:31:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79A15606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QFkjgc0W
Received: by mail-oa1-f52.google.com with SMTP id 586e51a60fabf-4adae3eb4d3so4748711fac.1
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 12:31:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796157100; x=1796761900; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B6fXLRHIr8upUNzCcZa7hjDIcaD2ZWw68JGIitT8GKM=;
        b=QFkjgc0W6Oz1M59ZTDzy0W5YKU6+jb288rL5/5R9eAnEp9EuVdpHE5uBi+WNmCFYTs
         u9xHYzo0n7rdeTpDOcSmFhC6DeN95pxeRHR6M0SLT5JxIjiEHmRwUz5WOCaD+Xg/u3/P
         WL3Gkwkfa1OCqvdSvULlh4BqA53K9G9MsBnB2wWCPdj5io0lCGdz6wrJ0xCTEfwvCkVq
         jnqi+mKVPwN1Oem3wYNXOnwXt+j8STJ5152AXH7QRfbnmEhB+uKWxgwk70sgvNIJ31PQ
         A/50dFPUKiVyMoWoeZglXvSQuS1z/n37xtmgbUUyvDn2VXvXHvXu9feu5WodD9zvuNrL
         Jrig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796157100; x=1796761900;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B6fXLRHIr8upUNzCcZa7hjDIcaD2ZWw68JGIitT8GKM=;
        b=In8Fq2AOSBOSeT5weO8J89V1g+TIH4JPheTRwy2Fs8CYeMRbQCQ2wQKJOntjlq+2uN
         YcA5MRmx/J2Ly4Jtlnb9nj6Fk89yayWIq/p6vzMdes4HDemaJ9SQOyYCoNwj15XmF8Em
         9woqevy1TQUWFQ0D4vz8FCiOsY+meCfK840Z6Nby4lRRP73L9iosssi5FAkc+YG+ozmM
         rj15LjLX8Jp37488JDOCxkRE72daHxSukHkeC7ku02b8Q8OGDn0JP1yMNomIKcutPvPu
         aVOaJ984p5mw35vVNaSg6NzBWp/szZhe8nIt/Oob4u4il6tw7KTRi6meTExMJlrnbz7w
         33iA==
X-Gm-Message-State: APuU4Z8AnyJxdUEFTImARvGiD1rrw5yrmHjqUrfJZgAN0JUSZYzCGEUH
	JSdimejgOMRcSndOQtLfQerregoVVjb+vQbQRA5UgcYlKn1pVvDawyvpiW6wFAbIbHkMVQ==
X-Gm-Gg: AZFdTZd0O6q5ej5+KB4jDi/ZBhS8tjWuLCaHyWzb4UM2qZpMx2k2EW3tIPV556cP+/N
	WWIMylbkSc189kYoAJLL1d3EncAMOgAqeArS2akKKXVXhrRuxG6BrcZqHqtCJC26oPVwOfgQlAC
	bCKMyjr29TDJ22ZLwMaiLKOqG2ci6EfA1K+1NLZFK5Q0lZfTXpm898b0R8/9HjaeiovmKOnylV0
	hJaHQSpcPezaAm7d+gEHIX5peGalTXsK4vhBdsaqZCxZSqjkZKWeDgbWaC86c8zWB6egq98AOGm
	+3gC61/dMqUVr2PNfHuLbX35UfTAYxvMjSqt2t5VNbAYIfg5nUvmFvQ6gG188X+5xt4zMWygVSv
	wol6k5zr5wwbP0pn7/2oo479hy79D4p6hB1qEvIkFwJUpeiaqZ1623jz8fpVAM0XHxeMicmRQic
	au3YhhQuo7sOWI+vqf8L5GixQ8ogmYr6TFL+m7VYl9QFJJ2XMFlpc+g502ZsO9shUQB/wEHrEVZ
	B9EWMGxVAYh8+t/uN//4x/OFqpbxE9rkcFkS2sfEk7QmMpzetDeYN4XVOASXY2KJ1FhdS47Q9Pc
	+BUKNX0voRKG8B06PjN515MRCBF2bZqz4czXc4FdIQIHKrQ4mEkdlLHhM3DrrRy4w3j9t9t0iD9
	HGB+bexjznnuOoyxcyjSuzkx9T0TVgg==
X-Received: by 2002:a05:687c:438f:20b0:4dd:fd92:72b7 with SMTP id 586e51a60fabf-4ddfd92a9d4mr71976fac.37.1796157100212;
        Tue, 01 Dec 2026 12:31:40 -0800 (PST)
Received: from antec.lan (184-17-118-137.bng01.lfyt.in.frontiernet.net. [184.17.118.137])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc60491337sm31860366fac.12.2026.12.01.12.31.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 12:31:39 -0800 (PST)
Sender: John-Michael Mulesa <thesaxophonist@gmail.com>
From: John-Michael Mulesa <jmulesa@gmail.com>
To: netdev@vger.kernel.org
Cc: Andrew Lunn <andrew@lunn.ch>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Markus Stockhausen <markus.stockhausen@gmx.de>,
	John-Michael Mulesa <jmulesa@gmail.com>
Subject: [PATCH net-next 1/2] net: phy: realtek: rename the 0x001cc862 PHY to RTL8251BE
Date: Tue,  1 Dec 2026 15:31:13 -0500
Message-ID: <20261201203114.1274260-2-jmulesa@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201203114.1274260-1-jmulesa@gmail.com>
References: <20261201203114.1274260-1-jmulesa@gmail.com>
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

Commit 5befa3728b85 ("net: phy: realtek: add support for
RTL8126A-integrated 5Gbps PHY") added the stand-alone PHY with ID
0x001cc862 as the RTL8251B. Realtek's own PHY driver, as shipped in
their SDK, names this ID RTL8251BE and marks it as an engineering
sample. The mass production RTL8251B reports 0x001cc86a instead.

Rename the define, the Clause 45 match function and the driver to
RTL8251BE, so that the RTL8251B name is free for the production part.
The RTL8126A-integrated PHY reports the same ID and is still matched by
the internal NBASE-T driver.

Apart from the driver name, there is no functional change.

The code and this changelog were drafted with the help of an AI coding
assistant (Claude, claude-opus-5-5).

Suggested-by: Markus Stockhausen <markus.stockhausen@gmx.de>
Signed-off-by: John-Michael Mulesa <jmulesa@gmail.com>
---
 drivers/net/phy/realtek/realtek_main.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/drivers/net/phy/realtek/realtek_main.c b/drivers/net/phy/realtek/realtek_main.c
index a39ad1838..ece327d3c 100644
--- a/drivers/net/phy/realtek/realtek_main.c
+++ b/drivers/net/phy/realtek/realtek_main.c
@@ -264,7 +264,7 @@
 #define RTL_8221B				0x001cc840
 #define RTL_8221B_VB_CG				0x001cc849
 #define RTL_8221B_VM_CG				0x001cc84a
-#define RTL_8251B				0x001cc862
+#define RTL_8251BE				0x001cc862
 #define RTL_8261C				0x001cc890
 #define RTL_8261C_CG				0x001cc898
 #define RTL_8261CE_CG				0x001cc899
@@ -2907,7 +2907,7 @@ static int rtl_internal_nbaset_match_phy_device(struct phy_device *phydev,
 	switch (phydev->phy_id) {
 	case RTL_GENERIC_PHYID:
 	case RTL_8221B:
-	case RTL_8251B:
+	case RTL_8251BE:
 	case RTL_8261C:
 	case 0x001cc841:
 		break;
@@ -2918,10 +2918,10 @@ static int rtl_internal_nbaset_match_phy_device(struct phy_device *phydev,
 	return rtlgen_supports_2_5gbps(phydev) && !rtlgen_supports_mmd(phydev);
 }
 
-static int rtl8251b_c45_match_phy_device(struct phy_device *phydev,
-					 const struct phy_driver *phydrv)
+static int rtl8251be_c45_match_phy_device(struct phy_device *phydev,
+					  const struct phy_driver *phydrv)
 {
-	return rtlgen_is_c45_match(phydev, RTL_8251B, true);
+	return rtlgen_is_c45_match(phydev, RTL_8251BE, true);
 }
 
 static int rtlgen_resume(struct phy_device *phydev)
@@ -3399,8 +3399,8 @@ static struct phy_driver realtek_drvs[] = {
 		.led_hw_control_get = rtl822xb_led_hw_control_get,
 		.led_hw_control_set = rtl822xb_led_hw_control_set,
 	}, {
-		.match_phy_device = rtl8251b_c45_match_phy_device,
-		.name		= "RTL8251B 5Gbps PHY",
+		.match_phy_device = rtl8251be_c45_match_phy_device,
+		.name		= "RTL8251BE 5Gbps PHY",
 		.probe		= rtl822x_probe,
 		.get_features	= rtl822x_get_features,
 		.config_aneg	= rtl822x_config_aneg,
-- 
2.56.1

