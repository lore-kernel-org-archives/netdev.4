Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796789377;
	b=rdlTPae8x5lL0BJAuVOhm8VcDY/4Hu7ltmymr2nW7iBJOCFPRBgBWgqYX3HjjPrFbJJj
	 guWoGUDP+uBTpjg8DnvS8P7L5a9lH02fCh28gU68U1RZVW71317YNBP3IBrwtqSm+9GG5
	 TvspAq8vbscKKBKHb/zPjo2x6U/katnj2Tq5/+4/p861OZpVvy5WdMZk8dLSA7ZlMgKWQ
	 4cUfrZh6NI4lnvXyFIdcqf1JUu9Ly3F7xGYd2EYHQal/rw8ZFgRkIOaMI2xIRrKhzwSFa
	 COOnkyFS/avPawXWD6ZjLA02Xf0/oVRuSeT9yZ0dQUCBA/kFMWmO+SPHSGs4fBl0xkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796789377;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=C9VEjQDpznncq0dZa77+BwMwkLBywz4Lr1qgm1rxAFg=;
	b=iPO3l6Yfj5ycSVRAwSp2JszmIfTVrtWNIzFZCGDPKT7UAqWF4+yKjufdRZ2gR2GHYEbw
	 tINaPP6oaUggXDjv5ns5Zm+KdF/c0s7vCyhI7hnvjf1S7SShi7jl839ZMuJIgbAB6Az3m
	 CKUhzhOgthqOuOs5w4Dp4ZN7HB/JNC76bS7OvDWxxMOl/B2X+O0OYBz/brzF2l5wAt4f+
	 OJ7/07WMN33fNOvFIIIHHXsf1s+VArnf96OzWBC75Rh3Q0t90Q8C+vWyJYEE77BbqRz2v
	 pRCbi0zSWfqtuUFWaIUG6ylEIrAbbOr4f3Ot21AHROh6s9oWwOXfgNEugYVlvBCtb+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=CtRmUt8k;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BA1B60A2607;
	Wed,  9 Dec 2026 04:09:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BA1B60A2607
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=CtRmUt8k
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796789375;
	bh=qGN/X00AUc04ydlywjZOJLyC/E0QF5+u5rDXhgui43s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=CtRmUt8kOm05pi3uf/5ag7cAZqrlEX0+f/AoQOIu4TghHjT67Wj+6rVbkUoNzgilv
	 cIOoOtWRvp01qDf7Ig43ax8MVxJacD+HEzW1wZ/fcMbafaoMhT8sk9ZD7POCsA3Brr
	 BXNNYfR2xfV/ZHIlelkzNTJCY386H6iCaXr8AEGYyoRhZJHuJp24RYfvVFd1wZ6gNq
	 gfdF0gAVLEN8WjDsLPhUlC/kSOVfSW9Dy2u227IPhZRgACN157IebjvEM3MlKsrcwX
	 N6MoXLKBF0/hltmPWlvMWH3l726ZjCVjLvvCv8mS/wUVQU40jxCpFRONXF/Ig/Op4S
	 8++xNddGzH/Nw==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id EF68817E0A07;
	Wed, 09 Dec 2026 05:09:34 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Wed, 09 Dec 2026 06:09:24 +0200
Subject: [PATCH RFC net-next 23/23] net: phy: as21xxx: Avoid firmware reset
 on phy_detach()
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
Message-Id: <20261209-as21xxx-gen2-v1-23-f38c790f65bb@collabora.com>
References: <20261209-as21xxx-gen2-v1-0-f38c790f65bb@collabora.com>
In-Reply-To: <20261209-as21xxx-gen2-v1-0-f38c790f65bb@collabora.com>
To: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Christian Marangi <ansuelsmth@gmail.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: kernel@collabora.com, netdev@vger.kernel.org, 
 devicetree@vger.kernel.org
X-Mailer: b4 0.15.2

When a GPIO reset pin is defined in the device tree, phy_detach()
triggers a hardware reset of the PHY, which also resets the loaded
firmware.  This leaves the PHY non-functional until the firmware is
reloaded, and prevents it from resuming normal operation when it is
later reattached.

Set the PHY_DETACH_NO_HW_RESET flag to skip the hardware reset on
detach, so the firmware state is preserved and the PHY keeps working
across teardown/reattach cycles.

Co-developed-by: Christian Marangi <ansuelsmth@gmail.com>
Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/net/phy/as21xxx.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/phy/as21xxx.c b/drivers/net/phy/as21xxx.c
index 97e6cc86ecb5..770fbe1b47ef 100644
--- a/drivers/net/phy/as21xxx.c
+++ b/drivers/net/phy/as21xxx.c
@@ -1810,6 +1810,7 @@ static const struct aeon_phy_data as22xxx_data = {
 		.led_hw_control_set	= aeon_led_hw_control_set,	\
 		.led_hw_control_get	= aeon_led_hw_control_get,	\
 		.led_polarity_set	= aeon_led_polarity_set,	\
+		.flags			= PHY_DETACH_NO_HW_RESET,	\
 	}
 
 static struct phy_driver aeon_drivers[] = {

-- 
2.56.0

