Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491385;
	b=ZzUe3JiPSdT2Sg7foqEFHsUjw0thhiTC+xgsbrigF5gBWPTo02Xe+JTXr2iCgh0bgniI
	 RMo5sP+v146YBTqpT84vexwPxTrhW9T8O41y3jM12DLoZtwS8JMU7HANS7M+QNKkZGK+S
	 ltIk3LWegDdqKqMxzdmVde841cEMjiy6mTuXHZrGrGP6Ugb4XfBbxhd02RfQxvEDtWZDu
	 m617gpIPTs+YEZTS9ivv2haRWB3st3tEHKUmuqZQpuhqv2n/dN9+lLRlU9XCuGYJFuepb
	 dCfGr0o60qTg7pah2vqVx4a+N5zr6m/v1CZgprRZO8lEH0BH0nd4N0XZCY1OQHsEUtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491385;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=i1f/eqiapC6FaCxlbIXAinhVFtSF8bCaT9ztiEnhz+s=;
	b=4lNroh5wxhn5mZQsi+pp54UgTn/GAIIxuUyoV8ptAgS5QjGas/2zQFg6Z4WlKEB8fO5v
	 xTAjrMTTyTySW8fxU0cM66hJK9siRQp2iRG6aYziBXJnvt+uPbxA+xlIU//Fs1lD6LXzy
	 Z6UUuKt3W8ymAO/IKY+wnb7hxPI3W93IMmU4bBsLJ+WehkqtTn3cBl8qKPs6Liz6Jahe0
	 ly2bFL3Nn41EhG/IIyOR7bMYriE5JwOU++lSi8LMV0jzrZ23J33wfglZxNBh3z06GLWM4
	 JsmObruzaz9TJk6VIsgF8HcvCFb/2sfniKSHu5X8+xKyQRkQLZ2Ar9aD10/aKNuPDlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x03hqSsE;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6F1B606A332
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 17:23:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6F1B606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x03hqSsE
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f03f3631b2so13260325ad.2
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 09:23:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796491384; x=1797096184; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i1f/eqiapC6FaCxlbIXAinhVFtSF8bCaT9ztiEnhz+s=;
        b=x03hqSsE7oyO4/GIW5ZzsUNga2PMcdFxEauoiaCTV/7kjB0Zteu8PPfUEt8J8jXVBU
         Dzgwzu+KexBG/CYoQSWGDS1FoEr1rZAdaC9E/iMaUEcQNu/WQjHYzqfd12bk9jaZVu1I
         hjwQmTY6lJBoaMCxksF30WNZZ9kq0vwMTeAjVf7kgoXtpGWqqMYcc3IgN1ouY55yDsud
         v+eJV1+BcVO63IMqzhcpQpsA2XL8cUNE0Lsj2FQo4CQtnARccZ0nJc8y4SJ+MCGCECuo
         0q20eihMEzjVgU7YiwPYpV/oXb3z7JEMHV5sHEPeurSa1WOF71GWnHJgtIQiyEV06JXx
         wZXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491384; x=1797096184;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i1f/eqiapC6FaCxlbIXAinhVFtSF8bCaT9ztiEnhz+s=;
        b=u4RkQiBx/8o6v9oiTs+KLy6YgLamMLrwppIctjyTvOPMKqSJsdfmx+TN0p0jIdtys6
         9+Y2244C6NcCHR92I3j39SnmZek4x8jxaokvSgdRaK6gDQBLC/luU33PrUQfVMihpIDG
         nc/Jr3s9mcxZsi7rGK3DatOudJCRY1swmvdgGa5bAyVDT42R1JyjiPUpxPgKEDSKNqAd
         u54SeNjzREKAK5ez8pbLIH1jrXjndyggoRLELmBD1focBR38O117bPsZdwQhJs9chCrv
         NAQlzLuw0I+UAy51hi04d5VGEvYRcuaIKqqY6438+pWSpROPL8SBWjX2XY5rEdTJLOiz
         bmog==
X-Gm-Message-State: AB4q+uGLmv2yhoX3ujWfFjnXR7jEfujiSSoto09myjb5NAR1DAnUr5/N
	mfEZAAV/QWYxRRBUSGLp4IALwA4rghNIdkM2yP67s+nEN/hhZ8fdYXce
X-Gm-Gg: AZFdTZfVzt0cdLySdvcbJjdfLTOY7juosFVIloaWR9+/NZEF47RVF9ynPvgPqo90tww
	KRG1DT8+J5Qb7ZT8dhbiAkCgTo4Symbgs11L0j6+mYACe9ALIJ6i0ZDj5Jp7w5kgwlOtUU+ZKT7
	ktfqUTZ72uv9pkdVl8YWC3lUUM1ZeMfFFYw438La890G5rYSaMUnSPWgECTDjyBrn1NItK6VEbH
	6eIS8wBw/YgPbMvGdp40hubLa/x78NDyG+/ZAWlXEKdUx/1K8+uLZJuBglHfVn5gIXup6r6gHSx
	7N05Qt5YUsKegE7SvnSMnXzop1xHTrxDHJIP04M11DT0lpe56kycLxYRcNMvNGInu6pGMyG7rO7
	hnAgP9hH+7d8AkgLIa2Wrx58FdJkcu7DH6IO+8P9ltBT0JK0uu4+WOqNB/1fIOYGv37CGEbbqa3
	jSC2xJUqOSdaHZxllYq/XzW4FC6scyj2MaA0+NNEvDTp2c5ePfYb1/by/dC93ot6xhX0gN0zVu2
	+Oi9eWmo5wB4GG190heK99FHXDSzmAj0JBp5HYAMuDw/CkaywloUuHEVPtfQgqtxQO6eZhhlhku
	1m8CHxzRoZQ+hvATvmC+5HMbjMv2L23dRW2ltdx0OEMY1krMEeuFw+xL8wsSw1j0RoMu25tfgZf
	4CTE3afQXe9qo8kU/aA5iUJqDtgG0fx8vO1JDVyhqqLSa
X-Received: by 2002:a17:90b:4d8a:b0:3b5:cf2c:bec with SMTP id 98e67ed59e1d1-3b5e0639774mr3296345a91.44.1796491384317;
        Sat, 05 Dec 2026 09:23:04 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f48e:f199:3436:a1e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm14863602a91.0.2026.12.05.09.22.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:23:04 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	Gleb Pesin <dormancygrace@gmail.com>,
	Ho Jie Feng <hjf3108@gmail.com>
Subject: [PATCH net-next 09/13] net: ethernet: mtk_eth_soc: allow building for RT5350
Date: Sun,  6 Dec 2026 01:21:48 +0800
Message-ID: <20261205172152.3142989-10-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205172152.3142989-1-hjf3108@gmail.com>
References: <20261205172152.3142989-1-hjf3108@gmail.com>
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

The driver supports the RT5350 frame engine through ralink,rt5350-eth,
but NET_VENDOR_MEDIATEK can't be enabled for RT5350, which is under
SOC_RT305X, so the support is only reachable on MT7628.

Allow SOC_RT305X.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/net/ethernet/mediatek/Kconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/mediatek/Kconfig b/drivers/net/ethernet/mediatek/Kconfig
index 0f9fd3659b..15a6468c57 100644
--- a/drivers/net/ethernet/mediatek/Kconfig
+++ b/drivers/net/ethernet/mediatek/Kconfig
@@ -2,7 +2,7 @@
 config NET_VENDOR_MEDIATEK
 	bool "MediaTek devices"
 	depends on ARCH_MEDIATEK || ARCH_AIROHA || SOC_MT7621 || SOC_MT7620 || \
-		   SOC_RT3883 || COMPILE_TEST
+		   SOC_RT3883 || SOC_RT305X || COMPILE_TEST
 	help
 	  If you have a Mediatek SoC with ethernet, say Y.
 
-- 
2.53.0

