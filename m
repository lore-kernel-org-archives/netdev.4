Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796036657;
	b=lRVKyIyKXYYEli+OxuiTl9h4avy4xvH2leqQUvpyQx3/iPb65ZGohIUvp0qpLQV8/Ly6
	 uVX5tV/t6ULww58u9JsvBRh6GrK6TM2FmYWu0C49c6SMzrKCITSSD0neIumxJyScRWVF0
	 qLxqiFWNeFevGYuIYiI8hoKUSOWzVDbaFfODXLntliT5z3dBZlqdo3aOSM/UAL+gyFIZD
	 D2TgoQF7TxcQk+KxWyZIydqIFKuPOWA/dq0lr4zTC7u/Uq4TJgZjEYmQk158sMHAH3uvc
	 rDaArNTAEoxceu/0HPYxs4XX18p2A6SUfJt5HD8nKi6/UC2JZ+PnXo6V0j1kmFPCp7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036657;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=AW6+OoT63HwPI6x9kmcPvSCijudaoUAMs/oNuA63vxY=;
	b=bpct0Fnm3ZeLSqMdMGBKiWDONDR1pIx8B9bEnD/9F237YUWr1lSNLkAvA2DpDG9EXOYJ
	 bUz2A1PJj4ifh15kbg0CayT1HbT+xlZAO3/m6Uou54/9mYXzzSfJkZNpiT5bJV/6n7XBY
	 jR3nYL1ye81NYMf4OMa9cnU5WxZR6SCZvd+HM601/Mk1aLUm8YgAUMiiOEvivPxJgDJHi
	 vg3w7GAmt/3dxM2QX8RGz9D8bExNL68vnzmKOdIf+a/24Mz73CLlxMw8wv+Xbnr8H6GLY
	 j4onhIbA0aog1BLQiNap06TAq6mkQu0jl8uO5SWEeDf4qV8hh3pfh3k/acN8c6xX6Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FVPw1pB2;
	arc=none smtp.remote-ip=209.85.221.170
Received: from mail-vk1-f170.google.com (mail-vk1-f170.google.com [209.85.221.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5C3D606A32C
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 11:04:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5C3D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FVPw1pB2
Received: by mail-vk1-f170.google.com with SMTP id 71dfb90a1353d-5eae1276409so3584262e0c.3
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 03:04:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796036655; x=1796641455; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AW6+OoT63HwPI6x9kmcPvSCijudaoUAMs/oNuA63vxY=;
        b=FVPw1pB2sNdi8vphHftxdYYEpRB+tSbFdAifegdJLs/6Vle1LNp0XhkVQGHyHX18uN
         qBtq8FC7Ec+S1kJVe5C3V1oo8zmfquqZ7JRMeru/biTTrmybQrOP3bMiHtjzTOLf8nvZ
         ik2IDrGZWlaFMJBCMkysD18th6pqaxXf+7QiyEsp63D9x1SLtt/+x6jsbvEClpIZIAI8
         MCNjikQscDq8xNIN+Dcjbl+tHzlgbpRnWkhEAPXaDYbYjRKu8c2+OQWGQhlkwOSmxMli
         0nYc1HJ7eHWTf65+Zb+qyWSLbsGwZr7H2DymsRiFbzBMSgaXeDXXonZ8zzOBMSC8uDWn
         m/Sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796036655; x=1796641455;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AW6+OoT63HwPI6x9kmcPvSCijudaoUAMs/oNuA63vxY=;
        b=sfGz9TZG+AY9bpv50qnv426hPnyxsDZ2EcazwVKX9v6P1ZpCTEuAOuhKnr5Mm+cU+U
         PBbupwS5Z0fCJzdrgENXVeoTpL+7RqQYwQkme4iWMdTx5jjDeMelZg6IEmxAyV+f0NEz
         nbM496m7D3aeCin4vpbL1wGBWO+qCUhMEiRGRmI6O9Z6Q/pe+oi+NJ7qv2kLYHKp1d2u
         QyuCVbFjyeyUXSFInAobc1S7/4NFZNlAMUA60y9AGExvPQJn7nCHpzggknzDnH4f+Q0Z
         w39tGsiroyuWeRoUV8RAIXU3LxY7pilbeQWjW/B/O7zM2ZOMA+HMSeWWPVnFE+qpRyA6
         wskg==
X-Forwarded-Encrypted: i=1; AL+hErGs2VBqZCXRcA4yDDOeDICYCsk7LuKtXsrcmPGPnxl2cNg3NACjanaucPmr+Qkyvkdy6hWDwpo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+AJ7jhGJa5Cli9sewGe0Y96igJxO1809qmeD7raFzyWJz6ew3P
	MYFibtOk9k+Wf0vDSx3T2XA2RKQuB1GNQ6tswdpDQJ/Qm6gTQm22aYX4
X-Gm-Gg: AZFdTZenNp/SJKDl+JrNO+AQX8tzAdjogBdzI6aewIh0NLVMAc3BgrchbDSSVY7RmG5
	ka9x395xKE61En2W68clbmZs9EvdRgF3MVOCjMC8O0t1kLRGeu2hT0vyfRri+/mGpKq5tRhaXbR
	7Kes6ltzzlrZ7lZWcH+ScQ+CdTktRgHFPSMJxtmlAJtCu8ot6JWrQMcgB+4/+Up5ontBjis7XFm
	spEhmgKdbGghJHIinI9HZZLxK63N0GMyEio7ZNXcCOp1L1B22tTmiSW3rIVMZSBhy2r3UbwLudp
	sNz2fVJQrg+35iuPE0OQ5NWTURC4V2AFmdR+Ojuqy43cM2/9EFu7WZo/6MHw9zOAqfKdBDmP90O
	fv0FupVvXmGnXP2WwvHy+ZviP2PsjoLqRdVDgkhLL8AmCkpMHoykavCjm4LP1e12abILI3K7Rwf
	Cm5aRjsQlD19ZVyGAbjwsjKz7kU1h1J5rV0iZmS1yRrltj4z6xlDM3jjiF8i8wxRTFz8VfOw+lz
	AmvBkEkkDAFY38HGHckQ6m1biJsOjoCZjzQ0xmCuqz5AySa9IHysVrMHC8GIH0unwCDsWWQmdfP
	zhqcb67rEKNUuJHLXHH+1Xy++2rRvTMaBaRAIvMut+FW62ydCGp2UssF
X-Received: by 2002:a05:6122:3116:b0:5ec:4a13:8aae with SMTP id 71dfb90a1353d-5ee8af3116bmr19855133e0c.17.1796036655386;
        Mon, 30 Nov 2026 03:04:15 -0800 (PST)
Received: from [127.0.1.1] ([2804:1b3:a700:1033:3e5f:a53d:1122:b984])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-99e6e0686b1sm34636961241.10.2026.11.30.03.04.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:04:15 -0800 (PST)
From: Leonardo Costa <leoreis.costa@gmail.com>
Date: Mon, 30 Nov 2026 08:02:43 -0300
Subject: [PATCH net-next 1/5] phy: ti: gmii-sel: Add 10GBASE-R mode for
 J784S4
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
Message-Id: <20261130-v1-aquila-am69-add-xfi-support-v1-1-d2a3ca4f284f@toradex.com>
References: <20261130-v1-aquila-am69-add-xfi-support-v1-0-d2a3ca4f284f@toradex.com>
In-Reply-To: <20261130-v1-aquila-am69-add-xfi-support-v1-0-d2a3ca4f284f@toradex.com>
To: Vinod Koul <vkoul@kernel.org>, Roger Quadros <rogerq@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Russell King <linux@armlinux.org.uk>, Chintan Vankar <c-vankar@ti.com>, 
 Siddharth Vadapalli <s-vadapalli@ti.com>, 
 Nora Schiffer <nora.schiffer@ew.tq-group.com>
Cc: Matheus Barbosa <matheus.barbosa@toradex.com>, 
 linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org, 
 netdev@vger.kernel.org, Leonardo Costa <leonardo.costa@toradex.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796036644; l=1425;
 i=leonardo.costa@toradex.com; s=20261001; h=from:subject:message-id;
 bh=j5fYEHLKrzQEeV3VUCyBVJ6qLBfNiJVYprGvPrZXULE=;
 b=Zvn7TT6TT3HSvriNV96mhoZTdBzMrZdKNpIW1Xc/hEY0UQnxhMfNxI0Dx6IAo/OlKZisVaQ5P
 4+lQ9H19MTCCE8NNHOUkRKPWuSsWHYQfTqprQkb9LDz2oshKNnNV+HX
X-Developer-Key: i=leonardo.costa@toradex.com; a=ed25519;
 pk=4xvoVLDt+NxIz9D8BJHhT0fD43Ig6XgSDw4jRN/gHzk=

From: Leonardo Costa <leonardo.costa@toradex.com>

The CPSW9G on J784S4 supports 10GBASE-R (XFI), which the TRM encodes in
CTRLMMR_ENETn_CTRL.PORT_MODE_SEL with the same value as USXGMII (0x5,
"USXGMII/XFI"). Accept 10GBASE-R with the same encoding as USXGMII and
enable it for J784S4.

Signed-off-by: Leonardo Costa <leonardo.costa@toradex.com>
---
 drivers/phy/ti/phy-gmii-sel.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/phy/ti/phy-gmii-sel.c b/drivers/phy/ti/phy-gmii-sel.c
index 3649dc75c2889..e3a167e45b7c1 100644
--- a/drivers/phy/ti/phy-gmii-sel.c
+++ b/drivers/phy/ti/phy-gmii-sel.c
@@ -118,7 +118,8 @@ static int phy_gmii_sel_mode(struct phy *phy, enum phy_mode mode, int submode)
 		break;
 
 	case PHY_INTERFACE_MODE_USXGMII:
-		if (!(soc_data->extra_modes & BIT(PHY_INTERFACE_MODE_USXGMII)))
+	case PHY_INTERFACE_MODE_10GBASER:
+		if (!(soc_data->extra_modes & BIT(submode)))
 			goto unsupported;
 		else
 			gmii_sel_mode = J72XX_GMII_SEL_MODE_USXGMII;
@@ -290,7 +291,7 @@ struct phy_gmii_sel_soc_data phy_gmii_sel_cpsw9g_soc_j784s4 = {
 		    BIT(PHY_GMII_SEL_FIXED_TX_DELAY),
 	.regfields = phy_gmii_sel_fields_am654,
 	.extra_modes = BIT(PHY_INTERFACE_MODE_QSGMII) | BIT(PHY_INTERFACE_MODE_SGMII) |
-		       BIT(PHY_INTERFACE_MODE_USXGMII),
+		       BIT(PHY_INTERFACE_MODE_USXGMII) | BIT(PHY_INTERFACE_MODE_10GBASER),
 	.num_ports = 8,
 	.num_qsgmii_main_ports = 2,
 };

-- 
2.43.0

