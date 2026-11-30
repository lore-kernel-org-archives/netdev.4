Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796000142;
	b=OiNICnRNSrhyDwwti/yaeeUroaPQKjekJsUIJ9CVGLa+qOsKENKFOi28HNLAzkBA+T1T
	 l1NLxxDCUSRFnM89DSeIJ91rn7s9bdUNRBfSRs8Sx5Lzj53f/QVdirYRfN/YybEP+9adN
	 l8p83f8LyjUw2AubV9Dtjb50WUsa7bxnVlkbnEr7nRBPAVqxznk2miAnbU+1uQhqbdxb5
	 WRo2eb7MPYwTp2Md0DJnZOPTjZ3WyCqSsGwzphhtKiKrupi7HE2N4956qteyuS7qgm6Mc
	 dnJ3V51y6MCBAAy3Ise5ahd0bZ/jCPlXXJHwwAuZLjVd1Ua+57nQMojA3vA1xkegRqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796000142;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=v+QlDXsGBzoKdex2MmC9ob8/M2jk7/Fw1VRz7L3h0Ew=;
	b=tHH9Mp4yIdV+9qCDYlWrarMYWz1ErBw4Th315ppfwi3UMTEofktyJ5RGaYAH/p6c38ju
	 NyLrQslEOtwtm+QU/Y8kWO1MBzVjK9fG+AQhu5qg/YelD9fC7MOhZpOz8x5/jxtXh2KeP
	 bxGXTcmgiu+tJJBfrUrpqaNyx00dClEAvw3pJ1wGlXPT3pIkZOgGthMmlIeK1G3TcYtQU
	 u6CgEG6Vgeo5Q8PT/qVff9AqpO1YYTvgih52ziwdWjUxSZNhFqfKEzPI3N7GvWn+d0lQI
	 L1orsSBUgsURY9YHvBlxEKKyfZH7ymodRWtzVjNbne910jHdsM2oCb3MJqGhKB6PJ4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=KjcQAwlx;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8381A606A327
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 00:55:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8381A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=KjcQAwlx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796000134;
	bh=ZFhq9h1q1Cv/ye9I80bjIYBE3Ez7F3bAI3DJBTcQHiE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=KjcQAwlxrwRt0cQGwuzJhWvxMx5XxBPPaXWy3od5y0390P06Q6vQZfp7jMhsmptGt
	 z2WaVZh3YQdsqe8bW9LXgly76GazfPjW/9Yro8HART3hyWc/8mLyJ2VdBg+GHSh54A
	 Vr26vPSmugTtSsoHJXqMrO0LXjHH+V0mznhWTnQg6YeOvTJbW9wWnGIBdYSv5odLbZ
	 SMY4OcZJdqGU/Gx3SjPVnXj1J/NIbO0HRDCzk1Mg31ncQ4PaZ+nzFraFROpC36KYkY
	 JLQCB4HTVD2N6oAgvodpFdTzxHVgt5npkyqt/x3ijhjebBO95Ws8evU1WiMDSa7D8z
	 83t8OGBrywP5A==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 0901617E09ED;
	Mon, 30 Nov 2026 01:55:34 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Mon, 30 Nov 2026 02:55:09 +0200
Subject: [PATCH net 02/14] net: phy: as21xxx: handle odd firmware on
 loading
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
Message-Id: <20261130-as21xxx-fixes-v1-2-1bd2eae6ccbc@collabora.com>
References: <20261130-as21xxx-fixes-v1-0-1bd2eae6ccbc@collabora.com>
In-Reply-To: <20261130-as21xxx-fixes-v1-0-1bd2eae6ccbc@collabora.com>
To: Christian Marangi <ansuelsmth@gmail.com>, Andrew Lunn <andrew@lunn.ch>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: kernel@collabora.com, netdev@vger.kernel.org
X-Mailer: b4 0.15.2

From: Christian Marangi <ansuelsmth@gmail.com>

Even if firmware for AS21xxx should be always u16 aligned, we can't assume
this will be the same forever. Better address this by simply validate the
index before reading out of bound from the data buffer.

A zero padded buffer will be passed to the AS21xxx mailbox in such case.

Fixes: 830877d89edc ("net: phy: Add support for Aeonsemi AS21xxx PHYs")
Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/net/phy/as21xxx.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/net/phy/as21xxx.c b/drivers/net/phy/as21xxx.c
index 3db455314b67..5fb06cd765cf 100644
--- a/drivers/net/phy/as21xxx.c
+++ b/drivers/net/phy/as21xxx.c
@@ -323,9 +323,11 @@ static int aeon_firmware_boot(struct phy_device *phydev, const u8 *data,
 		return -EINVAL;
 	}
 
-	/* Firmware is always aligned to u16 */
+	/* Firmware should be u16 aligned, zero-pad a trailing odd byte */
 	for (i = 0; i < size; i += 2) {
-		val = data[i + 1] << 8 | data[i];
+		val = data[i];
+		if (i + 1 < size)
+			val |= data[i + 1] << 8;
 
 		ret = phy_write_mmd(phydev, MDIO_MMD_VEND1,
 				    VEND1_GLB_REG_MDIO_INDIRECT_LOAD, val);

-- 
2.56.0

