Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796607376;
	b=ZyuD0TEuwUUPdEOCkDOcrjMgJlGxKjPrqUOIEL8r0EsuTXB7idM/2gGefRGOzR0gik7L
	 KNPBz7I5gAUDQh42nijIZJJ+QoBkoPiKWKKC6WuWIC/kWF20h3fxoQjDiZj0JsoM5jout
	 nskO34S5NXaK8gLGV84MLQdWsJi0p++1c88WbdZl1fs98RflwoiNcwikJjRkVPUXJTLR4
	 JdP0xTy1CgC09dj984Vgs8HxtsHxC2PYJaFcjpzJ20BnpLEhZJgVto4Lk8J8GIWpr9Uea
	 AJfTNNM1b2n5VZCfcaCAfljxMaWIQI7lWKSA0eMM3JXet46jlPwSFZLIa7xy2JEhEkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796607376;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kjaGJ56GeHv95dC+DtYzUIw6odyh3qui1pEt4uJ/oos=;
	b=MfB78FxEvznsJH21w9MD9Bw0Gln+g1DLJTBBTemtMfHPLIxWLYL+2qt76TuCb/FON4XY
	 xglGv6Vl2XZ286hzi51KukcpPTu+GmddkIYSEUnYLGZeU7Uo3M+m3E8SeetHHiiLegeYL
	 BYq/Gypw/knb4IxIwGmKoVy2CE/YCOKjTf05ltgFOYoK9hZu3RXfonRrg7x4QMgkwHrGc
	 oe3uEnEtCxIXySzDM4t+OxaRcbB0iQw3kczSFPWV2h9c/l+2ylWRSyPB6DhirbOsIsrP/
	 7VLLmFGTdqS0t7saMCzDVZcNRXnsBUUVnOy7SCH9SXpHYlc7g7xhynvb5xtAhRr8qIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PgvvDHWq;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DBC0606A680
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 01:36:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DBC0606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PgvvDHWq
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-48e47347279so1950326f8f.1
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 17:36:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796607375; x=1797212175; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kjaGJ56GeHv95dC+DtYzUIw6odyh3qui1pEt4uJ/oos=;
        b=PgvvDHWq+UMaZI/oa3LF+i8ZvqN9c7VcgJV3/fOPsepUVqxwWiFpw1ZTK2qqTXAogO
         SX1j2sd+OSGqTlzMhXBIED5fwZEJEE3KMa0O6SZxpEfuFkHLjYj0ClhiDoP2DMqjgHX+
         /xNNBbKGef4HP+MQuDMFxxTsDARiQldszqJYlgSmEtrT6Ydj2giP6wxSOTD6j8UParlZ
         Pk3AFEchkbyalyxdSmksymEyy6FJKYcLM0Xnf3AOVsY4naiBiD2iSBGmc4EBuJTgoElH
         iL0CCS38oJGZZgv7JJlXuhThKocKDTXrwAmpTS410wC9J5L0BCQ4ZVRBessc7+UVxitf
         i3dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796607375; x=1797212175;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=kjaGJ56GeHv95dC+DtYzUIw6odyh3qui1pEt4uJ/oos=;
        b=Hp1bm3C6Y3uLZF7v32KrlrWfkdcyb3L/YmcbzA13hYJ+dceKCIlsh2IzbMqNX/9gIg
         DYtppffp4ruho5CSaTlAdSxjl+6u4ksu1xxRWFZWt5Ouku56FMtfgPVytey6TZeNKyWc
         d+Z0EC0f+ba6XFwHFzgAa7JR8kWR4S2A1AndX4Zep87g8J3Mas7fKD3oQ++rmHMriM+G
         hphffGeHLJ03AvVSVfcGYYNDC42W62Pr5/2SxXNpVStveVVX4jWQQ0FazyKGYzG5tBXy
         vMiUAL/WNwULvbvNgPFtoiZ1SelSGhFyjJN452pB5gbhSgGlik9bzQLg+2sum9q/DbXr
         vXtQ==
X-Forwarded-Encrypted: i=1; AL+hErFxdII1GkcEeosp3CmQfmwe1fK074EZxDzOdq4AED569g/vSaVgtO74YloScNjJaEX2aatKCAA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGG0H4agwd1YBJP9q/rOqlTrpj5jVxUnp7Wzmg/AOWwXZZhODPh
	jA7eK4yzrp/L/bQfvB2UmR5giaBbup3fcbIDfnEwAFrOomwECKuuz50E
X-Gm-Gg: AZFdTZdN4F2cTxHrH4dtIccHYgeXh53q3a0vbhm++zs2OiAb4zh1hiPLN0huwix8o/o
	phb0fVeIc5nyXzFNneZFBUlxfZ+t2twyHOoMWhMvc58d0oh6K7F6yyG6U9inBKPVqygGjmCkU1C
	M7j8jV8Ls6scA8OISLAHrSACgsSFLrKGXBdSApmRSao1Sm+X/8z36kMws8DAyPlxiHWAfVqiiu9
	kRfy5nC0+Chc5vI335eVS2MblBnTaoIzuuD7Xa+O4crGjCSvIPvuzO8v8/cn1gCC32jEspgCXn9
	rATJce00lKg18pTcwL2q6UggUGmFw2ZYWQr0+ZJ2hidk62O9sPU2IZZpnS+F6FR8qs6bKgkahUs
	f4qDpfi1EdFYwqw5GG3TaJiznM4F6YPbr/yapXH0AlqSmajUjUJN5IWB1CELFT9MkqNjjBM+w68
	PCswQpWTCLwekc7OvDV2XhD06n6QDqrjom0FU9BO/2uubSpk8C6+a75whU4K3w+xGmzsugvl8EK
	Nc7MkSR3D5q9BQsqzfMO7LT4/KBpIK0z2Ncr9wOzv3qa0ohplAMDVqwXtk4hwU+sja31HoY2wi5
	soKx7k9DNv/k/qIBiAbRqJXiVebJaD9WbtqaSX7Z13X3tjYOOyreIDgKJQL4vPl31dBbuFNgkeC
	QhIe+4hYIEJKdEup4mA==
X-Received: by 2002:a05:6000:4b1e:b0:4bb:ac0e:51df with SMTP id ffacd0b85a97d-4d1e9c1551emr16173295f8f.43.1796607374603;
        Sun, 06 Dec 2026 17:36:14 -0800 (PST)
Received: from Ansuel-XPS24 (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4d1723b8a92sm20367225f8f.19.2026.12.06.17.36.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:36:14 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Qingfang Deng <dqfext@gmail.com>,
	SkyLake Huang <SkyLake.Huang@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Joris Vaisvila <joey@tinyisr.com>,
	Ahmed Naseef <naseefkm@gmail.com>,
	linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH net-next v7 5/7] net: dsa: mt7530: mmio: Impl AIROHA_GE_SOC_PHY for Airoha SoC
Date: Mon,  7 Dec 2026 02:35:33 +0100
Message-ID: <20261207013537.329845-6-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261207013537.329845-1-ansuelsmth@gmail.com>
References: <20261207013537.329845-1-ansuelsmth@gmail.com>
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

Now that the Mediatek GE SoC PHY are split to their dedicated config for
Mediatek and Airoha, we need to imply also for this new Kernel config.

The correct config will be selected automatically based on the GE PHY SoC
depends rule.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/net/dsa/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/dsa/Kconfig b/drivers/net/dsa/Kconfig
index d62f0cccf13d..0283bbbb77d7 100644
--- a/drivers/net/dsa/Kconfig
+++ b/drivers/net/dsa/Kconfig
@@ -56,6 +56,7 @@ config NET_DSA_MT7530_MMIO
 	depends on NET_DSA_MT7530
 	depends on HAS_IOMEM
 	imply MEDIATEK_GE_SOC_PHY
+	imply AIROHA_GE_SOC_PHY
 	help
 	  This enables support for the built-in Ethernet switch found
 	  in the MediaTek MT7988 SoC.
-- 
2.55.0

