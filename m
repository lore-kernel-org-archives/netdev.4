Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796000144;
	b=M4kXKS2c+1Lo9g2vYxI2FB7fzh9zWHpibx+1ZXIDXoNnnxwKQHtc3prNGvfGqYf+cWw0
	 lOQagA5qV++hmwPJL2l2Sih8BuphSNGTUuyY77jLtldD47N7CnY/0DSdFGnL8lfWK0+c5
	 siduM6+VoXNWt93axkf5lwBx9h1HxnBji8AjRDP9I5zkYTA8GkWo8jygQuNeIA2EGfepO
	 tgPYIniufLIH15qkDnYtytwMa/xg6pr9mH4a04Ak7ySE95SbpsXZmsQae7GTiy6fTNeTd
	 7qSxPgZCKBgdtKNZBROKhH1QhVy+VUzMZaszPcplXrVRmozVZ9om9qDQRzH0W4D45eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796000144;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=IRinNhoskdOVeDgqXnUVZl6k2M2BYgEvnCMeD/w80dE=;
	b=ogIbO0ywxyNM3jPC7C2uvUxi7evfMB0hihRtCofvMkuRvrRb2t2HhSIgGU8a7CQAixfC
	 G0Ryu+yKMRCwCoL7k3o0pZyBaVUj5SEk3fvNea23sBE6X7RVY2WVF56rjXAYNMXMHdfZ/
	 XRZUyhXi/q2I3nADmAhbPi1MzUU0VMdvjuME3QOrWgFG+zpryL0PSkKnnC0nPdi2rJYq2
	 5hpIcHyKDs8YbgQxVFCJcvgf6nrm/QNx/YQWJQJWCr+BYeb6+i2ItgXwyIHbo51qkXgrN
	 eM3pMtdiQwvBNs2ssRHEgob6UL9wRQRFHp9bOqa4UpF884hjp8qwWb3xf7wfhmf9dYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=bsezjCwt;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37F80606A32D
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 00:55:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37F80606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=bsezjCwt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796000135;
	bh=QKkJC1cazjojZvF2XZkfHGwMRtAnqMcnY88JFoz9KGg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=bsezjCwtZDvaKNUYVN3/JicGiZP5mhhHXDDqwEfN0WxcVZWqzifgfwF91oWAMWGTQ
	 v/j/1xG0qKZnAfRgp4Qt9Nrp7pabpcO9b1jXSs7Sc1wt3qOnjTYvHjACW4EmvfvE6a
	 92srH0q2bGBgFCBYVlwUPbR+iPTKg1o2DsVyXreKT5/VULMVXl0Sm7c5yYRiAXzyOx
	 QwhGsA0vC5lQe/D1aX31rFNBll5iZs2VsD2KvLvFhHSAJ7fs1i+0AbWTthS0HrKgtQ
	 2TEHZAqTiwicLCRsv8q7HoqTr1sxf9f2Qj8Ovxc/BGlKQ2G+r8xEiMTzuN4j63RWYp
	 V9YGTe0V3++cw==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 9598A17E0E01;
	Mon, 30 Nov 2026 01:55:35 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Mon, 30 Nov 2026 02:55:11 +0200
Subject: [PATCH net 04/14] net: phy: as21xxx: Use the correct mask for the
 speed status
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
Message-Id: <20261130-as21xxx-fixes-v1-4-1bd2eae6ccbc@collabora.com>
References: <20261130-as21xxx-fixes-v1-0-1bd2eae6ccbc@collabora.com>
In-Reply-To: <20261130-as21xxx-fixes-v1-0-1bd2eae6ccbc@collabora.com>
To: Christian Marangi <ansuelsmth@gmail.com>, Andrew Lunn <andrew@lunn.ch>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: kernel@collabora.com, netdev@vger.kernel.org
X-Mailer: b4 0.15.2

as21xxx_read_status() masks the speed status with VEND1_SPEED_STATUS,
the address of the register it just read, instead of VEND1_SPEED_MASK,
which is the field mask the speed values are built with.

This affects the path taken when auto-negotiation is disabled.  For
example, after setting "speed 100 duplex full autoneg off", ethtool
would incorrectly report "Speed: 10Mb/s" instead of "Speed: 100Mb/s".

Switch to the correct field mask so the speed is decoded properly.

Fixes: 830877d89edc ("net: phy: Add support for Aeonsemi AS21xxx PHYs")
Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/net/phy/as21xxx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/phy/as21xxx.c b/drivers/net/phy/as21xxx.c
index 5b38c641329a..ff6c2005c442 100644
--- a/drivers/net/phy/as21xxx.c
+++ b/drivers/net/phy/as21xxx.c
@@ -740,7 +740,7 @@ static int as21xxx_read_status(struct phy_device *phydev)
 		if (speed < 0)
 			return speed;
 
-		switch (speed & VEND1_SPEED_STATUS) {
+		switch (speed & VEND1_SPEED_MASK) {
 		case VEND1_SPEED_10000:
 			phydev->speed = SPEED_10000;
 			phydev->duplex = DUPLEX_FULL;

-- 
2.56.0

