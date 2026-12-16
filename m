Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797404306;
	b=hjadauV2zs45lQzNRF7IrgQewrkq6WlqAuekGVH8qzhhmiYmHyQQicRlIYedc3pRzuRo
	 OrM5IjLPIEdAykUAFBUux5WTE7LPsqEa6lB3Dbu5bXHIZgx3KUPEhEwJyjYvzo4F2HN8B
	 6EUmN7QFWXzHSe9o3JSTMg77BzZ7jGVYDxVry8gCOxQP718FgB4U4T/jIAYwBXBWTAKGT
	 pxXTXOgpbRWB2/HPunW2Uv2o9VwcAgSfYiR6hZqR4tMq8CLuBnKlWiLvKP52EZimpFUJR
	 I5t0B9YcvLXa7ACtmvB2TcxKdL+JrVJFJOYTVIZ2gOUV1vFoRvliv/tOHucbLlikljA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797404306;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kHN/2mSyJLVzMG4IiCrQSn1f2cnCCP3IrwJXrvsgJlc=;
	b=e+eyyzQMOUHLYQUoTpEl9N+xepa4ZrEE2Sj0LeGAf4WnVgtfisKJeIKJoq2HfbS6LQxa
	 0EVxZ3/57dvT4oyZ4NOajtx8RY9KnEYm49MOGI+lVuOiXiz5BqmEgRQxka+qbQYdLI0tk
	 gbxCgamdwe86N1w4lu9H0TKn1MZb2ywvMedfvDeIMNyMWznCsJ6UezaaTbWx4VXK8rMg8
	 GAUmm4QOJYTlRQrEZztt3R+TjuUohk7jJMpUwlC5tPXwBC+K/uOvE3ZRVNjm6I4bKs6UU
	 6UZth2NzBuQEB5m0oQ599nSh3lMTjXVpKzpePkv3mMZc3pex4coJin4Y/lRahaPyPmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z95eeQek;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF058606A33B
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 06:58:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF058606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z95eeQek
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so8988985e9.3
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 22:58:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797404304; x=1798009104; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kHN/2mSyJLVzMG4IiCrQSn1f2cnCCP3IrwJXrvsgJlc=;
        b=z95eeQekCBJ+x+aJgmvJiYMiE26M0ee5SZTw7r4bcYxXbgKnc/LD8027E3PFKii6OI
         8EDqqScwr1t41GFWW4xb2+UveppTiHp/tKVceI6SHRefsVRuxDukdh0JgS5Mwn0v26c3
         GylfxfQj5jo5+iGHfWNKiG5Q4LlQ2VlL7+ePmKgjNphi/abQj2lRZd3mN6MVq8dtZkRY
         d2piZB9+mLfCKSBhqaaO+ivVRHE3Ffn0v3jkkNv7vSiUQ1kHPjlzs6H31sWl7ZabNc2D
         xP/jeoI1xpFv1RxHPuzD1/XI3R3Fw6JACJx9QrDTqEMAV5L+MZuieWyZ8CG0+woWPigO
         vnXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797404304; x=1798009104;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=kHN/2mSyJLVzMG4IiCrQSn1f2cnCCP3IrwJXrvsgJlc=;
        b=18NRiXS9PBfabJhDT1xBWEBBbrqesQn1nY0SHsuWpwMUN2cwrMlbAC8INIuNptB+Qf
         I+e3zhSV4uTtssZ3Ohfwun6du/nms3nRAUnX82zdDd6hH5kW5nyAztRLHCogNZCgDV24
         ovoZ05I0rZfeRr/gT2vZsSYAysHwC6cPZJf+xHaLzE+NvA4c3iBlpeYiKadH4Ku9ulzx
         1Jl1hZKrZICEHHZoi+8SgZFl9ROxAdzZzl1ePrJuIMsXNEE6hajWVUIxKHVbd55oW7Q0
         QsdREXH16XTfi+UbSlqT1UOvgzzt8p9uSRC3oHvxGeUXThulr6KS/Zf5KF/giQBCNggE
         SuLg==
X-Forwarded-Encrypted: i=1; AL+hErGmuF2nInaG5+RUBYA5dSthOly3pxAeWpEmA1xVS1a7cJZuHd8OdjY64R05lkRSaH5kMBwXx/k=@vger.kernel.org
X-Gm-Message-State: AB4q+uETmm1BMu79nSN3dUst0OCee0xcj87PWeIhdRavPOumGhN0j7/l
	zvOr9ExvxT1q6ze5gZRwzjn0xBdqJVW3Jc6FxUBMY61rHKPPDdWpgSUj
X-Gm-Gg: AZFdTZcYJuaPo0vfaM4SLaUmbzNRdx42mgCR8FJJZr6QPb3dDx/3ryPGl3sgAnT4Dy/
	X2AM7LjP7ky8cod08oUl5khM3oX0gTl/B375I9MZqFdnv4XOyU7GiM/g2AKDvl4SuNmRVbuX5E9
	LKgZHopxrayWobYYrcSWSCsxER3DC+57VIalezQ8KdDvnyInKCMq42Lz9VDkoi1HaSt81/Qz47A
	xUcs+okvwinK438Tee8MOFarm8coUcZPAF8Z144II7LpPEGltWFmWLrtxfFNAoasWevopYrcO8I
	bdJnWTBvrb2g0vymMpNk9gnxNZmiKVA3b+JUSTts+/9zoxAk6b6Q6nlJVVtzthlCUpw2DJdfRB8
	IAKeV7KXOLFrUEkiYMn3LwnTB7sP4NO/MypdLEPTKT+csg30I6Z89mC8LzVpDGwUF1YHyftblVi
	rAwxQLtD5nxgGsD64hMzpw8C18zgr/lbbLuPmbV6lc+5EYo6hiDNQKKWgMM9colBuObMp94ECda
	91ZJ0OyA7iNE/goOXjSSEd+zX3eVAjOEPyURwQ2nmahumtcQsKN9CSy+myW1UUQy5/aKGimuGNJ
	iSqwXNQfWNUI+srVNSgPoyE/ZL73rtpws46/ccw9Pey5gh/johzM2MB/mLhuZlfA34ihj6YVSCH
	q/nzY5/NjsDJxvENhFxeBGSBIjxC8B+PSazbFD/T63zaJb9wFAWrnees=
X-Received: by 2002:a05:600c:198f:b0:4bc:7c4:2348 with SMTP id 5b1f17b1804b1-4bd92d0a3camr30061735e9.15.1797404304088;
        Tue, 15 Dec 2026 22:58:24 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm177643475e9.15.2026.12.15.22.58.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:58:23 -0800 (PST)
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
Subject: [PATCH net-next v8 1/7] net: phy: mediatek: export __mtk_tr_write
Date: Wed, 16 Dec 2026 07:58:05 +0100
Message-ID: <20261216065812.1788737-2-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261216065812.1788737-1-ansuelsmth@gmail.com>
References: <20261216065812.1788737-1-ansuelsmth@gmail.com>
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

Export __mtk_tr_write to directly write to debug register.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
Reviewed-by: Andrew Lunn <andrew@lunn.ch>
---
 drivers/net/phy/mediatek/mtk-phy-lib.c | 5 +++--
 drivers/net/phy/mediatek/mtk.h         | 2 ++
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/net/phy/mediatek/mtk-phy-lib.c b/drivers/net/phy/mediatek/mtk-phy-lib.c
index 4c4eca870bde..3e4fb899a85b 100644
--- a/drivers/net/phy/mediatek/mtk-phy-lib.c
+++ b/drivers/net/phy/mediatek/mtk-phy-lib.c
@@ -36,8 +36,8 @@ static void __mtk_tr_read(struct phy_device *phydev, u8 ch_addr, u8 node_addr,
 		*tr_high, *tr_low);
 }
 
-static void __mtk_tr_write(struct phy_device *phydev, u8 ch_addr, u8 node_addr,
-			   u8 data_addr, u32 tr_data)
+void __mtk_tr_write(struct phy_device *phydev, u8 ch_addr, u8 node_addr,
+		    u8 data_addr, u32 tr_data)
 {
 	__phy_write(phydev, 0x11, tr_data & 0xffff);
 	__phy_write(phydev, 0x12, tr_data >> 16);
@@ -45,6 +45,7 @@ static void __mtk_tr_write(struct phy_device *phydev, u8 ch_addr, u8 node_addr,
 		tr_data >> 16, tr_data & 0xffff);
 	__mtk_tr_access(phydev, false, ch_addr, node_addr, data_addr);
 }
+EXPORT_SYMBOL_GPL(__mtk_tr_write);
 
 void __mtk_tr_modify(struct phy_device *phydev, u8 ch_addr, u8 node_addr,
 		     u8 data_addr, u32 mask, u32 set)
diff --git a/drivers/net/phy/mediatek/mtk.h b/drivers/net/phy/mediatek/mtk.h
index 79e09727b81b..3565e39b96a8 100644
--- a/drivers/net/phy/mediatek/mtk.h
+++ b/drivers/net/phy/mediatek/mtk.h
@@ -72,6 +72,8 @@ struct mtk_socphy_priv {
 	unsigned long		led_state;
 };
 
+void __mtk_tr_write(struct phy_device *phydev, u8 ch_addr, u8 node_addr,
+		    u8 data_addr, u32 tr_data);
 void __mtk_tr_modify(struct phy_device *phydev, u8 ch_addr, u8 node_addr,
 		     u8 data_addr, u32 mask, u32 set);
 void mtk_tr_modify(struct phy_device *phydev, u8 ch_addr, u8 node_addr,
-- 
2.55.0

