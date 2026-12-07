Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796607368;
	b=EhGluqFArnVNVEm57VB9Tyerg6uFhYvSRwppDh1fapMN/keO+HN0Epqg5Svc9Qw7voo3
	 vnA/MU4RX36fqVk10w0p+yUyl1GarNatlR1W77N2i//14UNYGWpwpGSs18us+KsIWyqa0
	 tsLRSmJWdm9y6xbK+UK/Sl7d6sq91cAFDeow0vvpguAL7V4V0z0SMs0/UBszcNtd2/Wuo
	 0tGPZTKFowLowa143B8yiNtfMgCnhAgAkJXNR27QTjqotvABbuClBh49QSVNI4aJ680HX
	 LzgdGAmbtEwhYemfvTPuHLYDbbAfBohhDX6bn+yKCnxZfMxP0MFizS+wsy51wC6KOeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796607368;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kHN/2mSyJLVzMG4IiCrQSn1f2cnCCP3IrwJXrvsgJlc=;
	b=WBYqa+O0vIZT4QKob01C8ke86onr+6sXrzeH9dRJvYsayFddI1d9Y0wMe3RxcU9YQXkR
	 65xJ2gFjoJdOOW+1Ug96yEYUzH/PNxk0XZMTFpuf2IppJmXYL0UOVyjWE2nqepzyGbBud
	 dZqPvHANwrKpqzyvfYuWdqXH8T0BvJlE3E9Lrjw2KNnGk93lNj95EFuTMmOZZ8cs7QRtF
	 GehQ5q8I4cRac+i1g4DhHg7uYnGpLZqx4yKsvareNLEWxmQG2kHAiwaRJEjI/fFCkpoVr
	 mWLpIJmbmPgyNUsSxGRFtPsav21go+dnLsd6l1y5Ry4jDoUrv+5OhKqK+jE8aiDcLtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="IDd1iIH/";
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9A0B606A33F
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 01:36:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9A0B606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IDd1iIH/
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso24709005e9.1
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 17:36:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796607366; x=1797212166; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kHN/2mSyJLVzMG4IiCrQSn1f2cnCCP3IrwJXrvsgJlc=;
        b=IDd1iIH/kvDBocYAtwIslNgekimzy4vzXFZmSsFINanIcaGzpqw382TyuxcbdsAm49
         QBuTLp4uf+JGRcl0YTa5GZRU7FIsrn9ETKdrU61MRkNNkw9a+ZnvDL1cIyUoWUXft9YF
         mYkztvTOpz8KwE5ZgyGhI/aFYLyDH/Lmfnd4RZccjZqj0KAlVGfEf4ZZ48JoNaAVsd0K
         CnZX/pwW0c6GH765ofntv53Jp34EuQQ6klI5abubJL+dTZaHkp0HGFo4dACoJVcCiYlc
         7qSRrIIzCFi/gkISWsGi0jcpcfPJAHS4NAse6r5O6Slo4hxoOpq6g32tzYyL/Fq6vn2h
         L8Mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796607366; x=1797212166;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=kHN/2mSyJLVzMG4IiCrQSn1f2cnCCP3IrwJXrvsgJlc=;
        b=fYotzL2XHOGTUjcVD8y7u2Ifc+Zs4Q3r3kODAZcnwUlt2tmxCm8YY4ORet25hHGazx
         kJsMhWo4lLs+o/X18rSqIsnwhN7cDUlWImG/icE57WZtSfJI69crOM51HFMy0HAyEzqr
         z92WdheI5YQOMMEB6jCyV1mBGG4G0ef9yERy1XK8/nrxOOKMaCXajcCAMcgp3Wt2RW8I
         iSs0fAU4S2iWUF99YmDw0MA4PyUwY26tFE8TgR16pgr8EWQVtzacEua6+EZNAKo0sI27
         wLOTEeq3AWT/vrc1ZuM45OAnqdK77mg+TqGBuePi0JVBiwopMqEdvHkDytsYj4Rw9GSL
         wM/Q==
X-Forwarded-Encrypted: i=1; AL+hErHuZ4hdRWLJaSohBRMOf4XZQMWBxew1RsXLvbG2QWbsRcjyygVF59RethofkCRcnGUwVgh/llQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+o14gk0318BHoSaDN7KXPML3l6klIidiUfC8tcSBe+fdhGa4AT
	KUkXKdRjZUVdEIj/7WBE0YBT8jmrzp/rKbAO3H4Fto3Dd0b79VlwRqC/
X-Gm-Gg: AZFdTZdHqIlzzzl5F/Do7nGoyxglyP2ETyUKrw97Dq1M1di45DEIT1R8/QBklfKnyxD
	teiPRaEBqGLBJ9DaKkRcDyLf3Tu0ou0XZI69YyfpWiQWVFNt0V4CSxIt/gnfNcN2kqLSr90o3xC
	ab96Qh5xLCSLh1sa6O0kc6dzK6HRwMDwt4TpGrPEhZdWZzhnuHTMaWjgt9+bj06l/Kxs/2u4KM6
	dQwzAhMQIxD55k5oCb1effBYJkSlRptLTlgBn9e8kLWySMVei1gbcfpqCqnJP14ZO1bXMHEcGk7
	JzQo/6yR84k1ffOoKQ+Ui8+JqNhh0IqXGiiG/0o4YAStXutLbJE+Bca4qbzzL38r6iGFt3HIHhw
	WUEQzAmI0IIwfKrGWKwQJOmEp4Zgvnrwr0h6COUWplVyj5bKLajLrYd83LooIwy/3Inwb2SYrzX
	3zx6KZCx6JluSIUMtrbyyts+KI8hSWsgX3yWXrpbzbh5S1JdeRWIOVzKp5ThhCCqxDj/UMuQ7ol
	m388uS1NAZAAjPZAEbqhUN2JV5H+uNDCwjkmQWlhBxCFa8WjbWaKJwqOb57cRweaLqRxlmeGlEJ
	aYM5lwQWretPDrZApEhV+i/pb8gdMheQyCaGeWCkiBFdd2FdAvYJ2W5ojANRVWduZNW1gwoa20f
	NB4oe9i52TiNpHy6EBg==
X-Received: by 2002:a05:600c:1da5:b0:4a6:4d6b:a840 with SMTP id 5b1f17b1804b1-4bbeb8c8ccdmr204398435e9.31.1796607366016;
        Sun, 06 Dec 2026 17:36:06 -0800 (PST)
Received: from Ansuel-XPS24 (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4d1723b8a92sm20367225f8f.19.2026.12.06.17.36.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:36:05 -0800 (PST)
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
Subject: [PATCH net-next v7 1/7] net: phy: mediatek: export __mtk_tr_write
Date: Mon,  7 Dec 2026 02:35:29 +0100
Message-ID: <20261207013537.329845-2-ansuelsmth@gmail.com>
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

