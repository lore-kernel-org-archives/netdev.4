Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796786606;
	b=h5OGn3XSxxf4RL0t6ntsSFtIKtPkpOf9axRoYqCdU9w7LwJoziLgChI5Qfluk6ECsC1C
	 aPyoFD9hbhFMwu8J24FGBjmpPJa2DMLY8pKvk5qrvi2COJixhpiid9X1kfR/+9oRnQvEM
	 ON2+wUpwgFY1IRkKm6hZZqk9ln4xWRbcN/ncyJAka868JOuZYuyTiOHvk5wWjOrNqG2PC
	 ESOPw1eUGMFRcTXn1WIN05E9fWcGhWFrnReHjSuFPVhpPXzW53KxjrAkY6aGnnOHFZiHG
	 t6UNqLrifdt4Yr/nCvPwjgOw+lZ7nBPlb5h6tEqq6Scm6yhEbFGQGBbz+xAjglDQIyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796786606;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=4eroj5T/UV6DYa8Mw2VZUJbyCIbJIVXh4N3c6NSFgJI=;
	b=tAmPpoUxD870hhdcGItaoBSdmpIIeR0lW7I4/A8nTYQS2AG832fqkD4gjBZYslTqlRWJ
	 aqr+0dAbACw1Egd5thI/pnJAmV5VgiQin1JgZx9Ph8ESlZBSx3gaUv2odTucrpNa4cvmG
	 LBWFp+Mxj6b6Db85TTTYcAnI8wHYidEKS6HM3CgISOp6Cma4Ob+M7LZ1R+M5kux/Mam0O
	 fyxdl/Ik97F4UqUEaozolhi0m9qk8iZoEp0JlaTX7o5QVKC//I+jKtC6finIfGgUZto7E
	 6gmZbWnvoAoyNbg1qT3DyN+a5cU4WkM0XOCBBThMOk3a02AQjE60V6c0zXzxGHqT07g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=g4XqwseY;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0878606A330
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 03:23:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0878606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=g4XqwseY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796786604;
	bh=2RjkR6zkTWhJv1GaSjA0Bi+1BAdczIr7Y9Lh9rTv42s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=g4XqwseYH0FpgR6CB0sb6dbEdeoG58i0dr/7YtXhgwWyl3vTsgh8ed3BCxLKmA3Xe
	 /A3nBnUTppMGgNvEcLSf/H/Q4DOK/94bKdK/LKXgNCTyF5rg9621i4pCZlJz5Y6CuH
	 EOoAnH+iGFJ3iH6lVoJfThXoh/Gh9LbhM1ubkfXMKSi/Lqq2sNIUghB50nMmSfpU1R
	 zl2/8HEt7RVNHEd53Nq5Pgs+Nm4pSH7kYe4+fFRZ8WsBuYtOdXMlmyEhlJKx5jxw2A
	 MOyCU6Kf9quY+aU5q1QUgSDc7hzOBCplKABj0fiubRaelhKzPlw1mB423E02kAsIEf
	 j1+OW0mhF9jpg==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 39DB817E3B0C;
	Wed, 09 Dec 2026 04:23:24 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Wed, 09 Dec 2026 05:22:53 +0200
Subject: [PATCH net v2 07/11] net: phy: as21xxx: Add LED patterns not
 relying on 10M link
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
Message-Id: <20261209-as21xxx-fixes-v2-7-a867366a7806@collabora.com>
References: <20261209-as21xxx-fixes-v2-0-a867366a7806@collabora.com>
In-Reply-To: <20261209-as21xxx-fixes-v2-0-a867366a7806@collabora.com>
To: Christian Marangi <ansuelsmth@gmail.com>, Andrew Lunn <andrew@lunn.ch>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: kernel@collabora.com, netdev@vger.kernel.org
X-Mailer: b4 0.15.2

The LED patterns for being on with a link of any speed while blinking on
activity, or on reception only, list every link speed rule from 10M to
10G, while those for being on with a 10M, 100M or 1G link, optionally
blinking on activity, list the 10M, 100M and 1G rules.  The netdev
trigger only exposes the rules of the speeds the device supports,
though, so once 10M is dropped from the supported link modes, those
patterns can never be selected from userspace, and the trigger falls
back to blinking the LED in software instead.

Add the equivalent patterns based on the link rule for the former, and
without the 10M rule for the latter.  Place them before their
counterparts, so that they get reported when reading the hardware
control state back.

This is a prerequisite for removing the 10baseT link modes, which are
never advertised by the firmware.

Fixes: 830877d89edc ("net: phy: Add support for Aeonsemi AS21xxx PHYs")
Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/net/phy/as21xxx.c | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/drivers/net/phy/as21xxx.c b/drivers/net/phy/as21xxx.c
index 9edd0e932565..735957ec9e06 100644
--- a/drivers/net/phy/as21xxx.c
+++ b/drivers/net/phy/as21xxx.c
@@ -217,6 +217,11 @@ static struct as21xxx_led_pattern_info as21xxx_led_supported_pattern[] = {
 		.pattern = BIT(TRIGGER_NETDEV_LINK),
 		.val = VEND1_LED_REG_A_EVENT_ON_LINK
 	},
+	{
+		.pattern = BIT(TRIGGER_NETDEV_LINK_100) |
+			   BIT(TRIGGER_NETDEV_LINK_1000),
+		.val = VEND1_LED_REG_A_EVENT_ON_FE_GE
+	},
 	{
 		.pattern = BIT(TRIGGER_NETDEV_LINK_10) |
 			   BIT(TRIGGER_NETDEV_LINK_100) |
@@ -246,6 +251,17 @@ static struct as21xxx_led_pattern_info as21xxx_led_supported_pattern[] = {
 			   BIT(TRIGGER_NETDEV_RX),
 		.val = VEND1_LED_REG_A_EVENT_BLINK_ACT
 	},
+	{
+		.pattern = BIT(TRIGGER_NETDEV_LINK) |
+			   BIT(TRIGGER_NETDEV_TX) |
+			   BIT(TRIGGER_NETDEV_RX),
+		.val = VEND1_LED_REG_A_EVENT_ON_LINK_BLINK_ACT
+	},
+	{
+		.pattern = BIT(TRIGGER_NETDEV_LINK) |
+			   BIT(TRIGGER_NETDEV_RX),
+		.val = VEND1_LED_REG_A_EVENT_ON_LINK_BLINK_RX
+	},
 	{
 		.pattern = BIT(TRIGGER_NETDEV_LINK_10) |
 			   BIT(TRIGGER_NETDEV_LINK_100) |
@@ -276,6 +292,13 @@ static struct as21xxx_led_pattern_info as21xxx_led_supported_pattern[] = {
 			   BIT(TRIGGER_NETDEV_RX),
 		.val = VEND1_LED_REG_A_EVENT_ON_LINK_BLINK_RX
 	},
+	{
+		.pattern = BIT(TRIGGER_NETDEV_LINK_100) |
+			   BIT(TRIGGER_NETDEV_LINK_1000) |
+			   BIT(TRIGGER_NETDEV_TX) |
+			   BIT(TRIGGER_NETDEV_RX),
+		.val = VEND1_LED_REG_A_EVENT_ON_FE_GE_BLINK_ACT
+	},
 	{
 		.pattern = BIT(TRIGGER_NETDEV_LINK_10) |
 			   BIT(TRIGGER_NETDEV_LINK_100) |

-- 
2.56.0

