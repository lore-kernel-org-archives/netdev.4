Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797404313;
	b=JDVqFP6sDXWsVPEBlpaLCizcuF9Td22ANRI03z0B7tmnD1QEiXEl6tJeR+obiujpEuWe
	 AASSXtHvC5H4Jdvo9/MnoqbiRlqDMpA9CpTGqhSZWN88mKhWg7OJCO+T0Dfrc46vfscJG
	 B9airPNHKrWC0pSfXuYNXxMEPTAMwlUtyHHFVnp6UfeUjR3LeN6eOVS2KNYss3XIC/45b
	 NQ7pZrM96XeGyuJrSjReySxTGPZxrgfEL9cWIzHbFSC8UwPLRkELkBHzOb5cfNP2NJ5p+
	 KoI+EW8bUzOTBEGsRUx3y2K2tX+wYjOZcEBJRTYpPLr8b24gXqGMOPx5W99lBEd1SnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797404313;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kjaGJ56GeHv95dC+DtYzUIw6odyh3qui1pEt4uJ/oos=;
	b=qE37BYu7MFcwV4ggbZNr3omaN0XPdQcnaQbqMR156so6T4u3Oe8XKT0hv/mPBvjNXEJv
	 cKYnaHzZBpCcLlbeYV9u4RTQAqRkPNAd4YF7/QaXU1RRIaFRkgUGNQX6Ec7oP60g3MC3d
	 EKk4JRd/Rdg+7VbQ89A+g+c+W5nuSlezXioizMUMS7VBKhdxtFm3/vfyT1/2hGTYKRkh7
	 /u7X6shjiM+ZnU3DHEF4FX8LZfhOksiL+4yK9LC/AHnlhzKlJdmyIuuBRzgoVa97PA4vV
	 nXeQo7rQQ2qUHxmQSZlduAWR3/GFAFN72x2paf0S/aripcTQp+8PPtZUWXB+/i0KCUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vTWGiaEv;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91B21606A33F
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 06:58:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91B21606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vTWGiaEv
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so13069765e9.1
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 22:58:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797404312; x=1798009112; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kjaGJ56GeHv95dC+DtYzUIw6odyh3qui1pEt4uJ/oos=;
        b=vTWGiaEvxyU2YE00S8HVaERw12Cwbix4ZnvwBKKGOyDmK1wssZWIAqolHYftV+KtGZ
         AY9gENRtyQhRf9DSVoOxVvYK9DxE7FXNHUU14xODsZYnZnboGOsOevuGap08acPNSlFe
         vY51bRBOMtXdPcLe0noGpW0gQOtwVniY6Tlbgq8/CD2t2uPeF/14ha5pE5UhQqpDNsU/
         aYhf36ICQign+wrRc6+ECJ4oxUEXVN6qO/5xKU3lkYwFIAUE9WF5qdgzw3Ymszbkcs6A
         RyIAUzO/ebZzR3GPTGJh13MFvauogvwWYbEM2B7jiE90DcA4kxHUI7BmYvIc2FaZhJYc
         vZ1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797404312; x=1798009112;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=kjaGJ56GeHv95dC+DtYzUIw6odyh3qui1pEt4uJ/oos=;
        b=uRjKDFX14V/RQ+rJ1gvX9IvD8AK464blFobh6ksRlB8l+9ZESESnWynTbGaFNUgMgl
         4Mh9xDCiAewwrLQjnAD40kECfLN9H21pqr87P2JtfUQtcLASFiritsb+vk95Nh/1oTyC
         dxXwY1rxz5z3l5AJRZjxuwsqCbqJr6qDGCWoWJqAu13qNoi0aWPXKPJqPH18kU+ClOjy
         lIAcqy78kBqgHrkRNEpZ0zK5buUGjWUkUD6palubx4lkefKtni0UA73vJPzG495GrBSK
         mER+FEYvG0FUSxaMwB5dANpT1CYFxafmy2E0iNV2bMh7qLgAOsKBhxyhP4KegA4OqBwF
         SywQ==
X-Forwarded-Encrypted: i=1; AL+hErFdw6gfwFZFMUWk61TEZhCm9V16ouj86cnuTvzCHOSu/ipi8LkXitQ1gskTek2hBP3OBGbdgeg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHMIUYTdac2X25UQYFluYkD/2owVvvEeKvZPt5YBh+Cp2wIMNl9
	dzlBk+Le9pVAXkhGR8BP8qm8ugUmWCk8S07pvdb9hmYQB+LYVQhNBb57
X-Gm-Gg: AZFdTZcw2pIEz28a9mHoq8WUK4QqYdh3vhFEa/TnDmPuZiW786i8Wl1pp50Xs6SAEfa
	qf8TrwgqSGwCT6yTagmvhc8UBxb6JhNbjObonbbEQAlDrAIPb8VhuxhfvG9nCddw2YrvC2lPY4n
	eyR6z/x58doRCRkut+xh1BXe96DHhNj8M8jDZUvfMBB7uK1DcrOINULun5A7RXNOpA8Wlhun1qt
	r9NiSHq/O9g9ki1r/wIYYGSExoeEmhWRPKAL3TPEXJxHxCOJ7o3dRAWKYfMF+aWPGey4tN+3/9I
	+f8bNLKBU/zYk/Y05E+B6g44+SML4pT9mj/1vLa59NueeQjmyurLTxoXES9PLph1m8PGNKXSJRu
	wKmVTz55iCMxIq1YcjmVEIzatUnfNW7DBIsUprCgPrT5ljZVzoDQL2Dpb+B/mj9NEBCEBlgQxad
	dqsdJZmKx59hr7nJfuyWAMo6uOxs1WSiVfhbqhVwxv6fzt1xuyTqmay4Kb6E9mIE+OcB5Hf38FA
	D5/lQWBFbmsoTgjaiG396VCewqO2y0L7/ljSAjP4/vTa6nUEK9EqX14RSn3o/1Qta48MKvbjhnG
	rSJLoTruzaoW23YP+wEAw9ryzm5wxT2gCvQEaT+6wwywiXFPP+a90OTh/WJy6Q3jBG+4XJsxSYq
	nULoLZVT08CrIBzNSJmYFw2ZUb/RtXg4jY+XGf8Aoc09yTrMz6LeohM4=
X-Received: by 2002:a05:600c:3b87:b0:4bd:9564:39bd with SMTP id 5b1f17b1804b1-4bd95643f03mr7696085e9.29.1797404311988;
        Tue, 15 Dec 2026 22:58:31 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm177643475e9.15.2026.12.15.22.58.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:58:31 -0800 (PST)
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
Subject: [PATCH net-next v8 5/7] net: dsa: mt7530: mmio: Impl AIROHA_GE_SOC_PHY for Airoha SoC
Date: Wed, 16 Dec 2026 07:58:09 +0100
Message-ID: <20261216065812.1788737-6-ansuelsmth@gmail.com>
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

