Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796789366;
	b=UcIpmXx0fQ/8Tbdw956BhdN09/i3+MBbrwrMBeWUrj5OHunpsssbHzZLM2t4fz1RUV6n
	 zLgH+wdpAcynp3KXuWQvZy7pHqAfMk0+TYXc9Q8PfQA3Xv4RKeZh0dRORLm1kAOGy86LH
	 JZZivFNeHt3dH81mLXF5qJvu/nUFPBr7Zvl0gHJzAncHGCkJPEJv/5fkMpwj0FYXtWemo
	 0ysZ1o0VcXtAIaIQ4PNlvBXuVKwoYs7IQW1LbwV/LZuMfEMTP5AMX7rgaA+DKAv0mqf8l
	 +hvM3FgrZayB4V8+ITc24VRL3OUyXrHROvyD//6pFPVkBlQ/2Hg2D01xutRuZ/zHG/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796789366;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=Vp3owxVY3kd1hAKGUJU2qr56fmqTnWtosh3TK0+Zwdg=;
	b=ToxxHG3MsV92vAySDR35dNgc/Me8w2geDdTUe3FIQNZ3xe0z6UAig+4G3kX/w5/hwwnG
	 CpdISzMQJABV/kUN0bP+Qid7/fY67SCFLmHLju7goy4qM3zTi2g4haEAPjUscel5777Xe
	 YlEnd7hyJD+WACgDZHhJQAT/NRJe5UcQ4X4NsaBlCjT6sHo1QMG1ks/kUruiYUeqfBfNY
	 Dp+J5b8yWY9fUAdPggLF7zWVV5eHWI93oKFoXwXVxvLkU7PPytXUlQGYON38WufL7cUz5
	 uKUtvMVwop5Sd/54l0d0v0//0nXeehgnshG47OW07GHhEEnjS29JyJcXYvFruaDuu9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=Ps2zyeFy;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 952A1606A69C;
	Wed,  9 Dec 2026 04:09:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 952A1606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=Ps2zyeFy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796789364;
	bh=BzwUyfie8R5G2yIDfGhUgeSr/+AM3COKNCbUo59q/zU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=Ps2zyeFyeGy5WgPZmiMmyTrV6Ej6IbyoYb3dVaZajm6nvXELvWwynjJZgjfWxeGA5
	 9/Adpq7AuwgNlCQlwQK/g14vvpwXYQ/o14lk+ALyy9D+5kqPa+BzQHEzptBHlY8xTF
	 0Txe7asnItgEmKkihPvJuXUvwqtyhJp+MsehrN/d7nN2dUIwC15aaBYalDxNfy2oJa
	 X8Qx8VE0ra9wN2a6d+JHrRKgc35ZR1RGHODZNgZKU19UVjAU9I/CyQ+f3NUMT+eapn
	 rzkg6fCkYjNSQuxWbsszWQhCQduRnwpVyZ18/mgZQmu77yBM6WXMcEDEp5/rXmrlYg
	 1KT8v9vDQITuA==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 12BB717E0C9E;
	Wed, 09 Dec 2026 05:09:24 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Wed, 09 Dec 2026 06:09:10 +0200
Subject: [PATCH net-next 09/23] net: phy: as21xxx: Constify
 led_supported_pattern array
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
Message-Id: <20261209-as21xxx-gen2-v1-9-f38c790f65bb@collabora.com>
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

as21xxx_led_supported_pattern is a lookup table that maps LED trigger
rules to hardware event values.  It is only ever read, by
as21xxx_led_hw_is_supported(), as21xxx_led_hw_control_get() and
as21xxx_led_hw_control_set(), and is never modified at runtime.

Mark the array as const so it is placed in read-only memory and cannot
be modified accidentally.

Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/net/phy/as21xxx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/phy/as21xxx.c b/drivers/net/phy/as21xxx.c
index deaca666028a..3ba123a252e6 100644
--- a/drivers/net/phy/as21xxx.c
+++ b/drivers/net/phy/as21xxx.c
@@ -205,7 +205,7 @@ struct as21xxx_priv {
 	u16 led_cfg[AEON_MAX_LEDS];
 };
 
-static struct as21xxx_led_pattern_info as21xxx_led_supported_pattern[] = {
+static const struct as21xxx_led_pattern_info as21xxx_led_supported_pattern[] = {
 	{
 		.pattern = BIT(TRIGGER_NETDEV_LINK_10),
 		.val = VEND1_LED_REG_A_EVENT_ON_10

-- 
2.56.0

