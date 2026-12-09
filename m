Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796786604;
	b=14maDWHIPLDVn60kelG+/HSjhrLj/HyeiylydIgJkruofG/rOfntQ4KIZHy5eRPuXz/w
	 SCAhu4VE6h3q3jeFgXSKur8sRBGuFO9YSL5dNxCh6a2AvDvx/O34YuLD+Qnz4kIgcptSw
	 hYPtKrxiuSAf0VBZnDNpEnS2ZDWPOrljcVUMNnuafGVU4d3ErtUsYO6nEq31lsChMPdma
	 u/YJ5sFpRnl4hrFkUWr8v7e4Rybf6Q6iGpoHQwTWdSb4N6nhspQa/5hoSnNfaoDKBdFhP
	 XI3R50/T8EVIX6qzcyh1dEZNMKvv3olzq6yRMHvvQHeIYOuGdKJz5+tPtL7Sl7alTJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796786604;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=w5YSIKZUpIp62AAsXVdWSx86NJ7mxx40F1eAujI9o+o=;
	b=F0G1FwZlI0kPfOHzkl0axxKh0P/ztdp8ZVgsPd78dTz28vLDtTwgpRwvL5KIo1fHKIVv
	 6pojNeV9NYovlENnILspp8rJYbRN3aNvqspiXz9dsXWIDCDcH2Ng3X613+YKMKXua4nfk
	 1E/EAuWOKlPujo0L6F0ykINy4JaBMPMPp5LuYFqsrSm0aKcfswQ8I/Gx+Ky7JxxpxLDKw
	 jWORE3QjQeXIMVrsa7Ch76uBGEBn6Ni6GKfydiswR2zRCtGyo647IUs062lKX6CVOq1qj
	 4f6W3in4/g9KnOb4I+eHScdTAIU060zGK8YHMisPxj5mdVc0UpelcvGxqB+cmP/cLYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=ilO8Fxex;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92544606A330
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 03:23:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92544606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=ilO8Fxex
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796786602;
	bh=eye9jv5EAAlOzAPrSaRgaIipxrnoRa+smslJvFq8I5w=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=ilO8FxexfDr+CHtGEuIXMFvroIwTfwOCsw3rHVs+4wuZw7JdyMvIRySvLA1kPSlDg
	 xSPvn5XhhXxcITLxJRs55ihrqR3O+8mUk+5TnImHLxF20qpvQjHc403SJe60vtm+Ha
	 CEqghjVZDZ8y9M4QJLWit5idtsvZg0b/TTxBjGOzaYR5dJ7YAIyjQi9t/lKAtQw2Qt
	 uKLCxqC7fcarXGEMghM+lepSJIJ96Xj+MFB6mO+JC2ktdUP8W/9FcL0ovCqLHGn7XA
	 oFYLy7NFkVVBUkUllQaPdjhXyz9imKpybdqXga1uTmbZk6utBCqHlBravg9OXlvb0j
	 ZsaQLMK6SdaTw==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id DAFB417E3B04;
	Wed, 09 Dec 2026 04:23:21 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Wed, 09 Dec 2026 05:22:50 +0200
Subject: [PATCH net v2 04/11] net: phy: as21xxx: Correct the 10M speed
 status value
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
Message-Id: <20261209-as21xxx-fixes-v2-4-a867366a7806@collabora.com>
References: <20261209-as21xxx-fixes-v2-0-a867366a7806@collabora.com>
In-Reply-To: <20261209-as21xxx-fixes-v2-0-a867366a7806@collabora.com>
To: Christian Marangi <ansuelsmth@gmail.com>, Andrew Lunn <andrew@lunn.ch>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: kernel@collabora.com, netdev@vger.kernel.org
X-Mailer: b4 0.15.2

The speed status register reports 0x40 for a 10M link, not 0x0 as
VEND1_SPEED_10 describes.

This bug was hidden because as21xxx_read_status() masked the status with
VEND1_SPEED_STATUS (the register address) instead of VEND1_SPEED_MASK.
0x40 & 0x4002 evaluates to 0, which happened to match the wrong
VEND1_SPEED_10 value, so 10M links were still reported correctly.

Once the status is masked with VEND1_SPEED_MASK, as done by the
preceding patch "net: phy: as21xxx: Use the correct mask for the speed
status", the bad definition is exposed: forcing a 10M link matches no
case of the switch in as21xxx_read_status() and fails with -EINVAL,
generating the following splat:

[  740.903011] _phy_start_aneg+0x0/0x98: returned: -22
[  740.907932] WARNING: CPU: 0 PID: 6774 at _phy_state_machine+0x60/0x2dc
[...]
[  741.192990] Call trace:
[  741.195429]  _phy_state_machine+0x60/0x2dc
[  741.199526]  phy_state_machine+0x28/0x80
[  741.203449]  process_one_work+0x174/0x300
[...]

Describe the value the PHY actually reports.

Fixes: 830877d89edc ("net: phy: Add support for Aeonsemi AS21xxx PHYs")
Reviewed-by: Andrew Lunn <andrew@lunn.ch>
Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/net/phy/as21xxx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/phy/as21xxx.c b/drivers/net/phy/as21xxx.c
index 05071ef040fa..80557bfc0001 100644
--- a/drivers/net/phy/as21xxx.c
+++ b/drivers/net/phy/as21xxx.c
@@ -47,7 +47,7 @@
 #define   VEND1_SPEED_2500		FIELD_PREP_CONST(VEND1_SPEED_MASK, 0x9)
 #define   VEND1_SPEED_1000		FIELD_PREP_CONST(VEND1_SPEED_MASK, 0x10)
 #define   VEND1_SPEED_100		FIELD_PREP_CONST(VEND1_SPEED_MASK, 0x20)
-#define   VEND1_SPEED_10		FIELD_PREP_CONST(VEND1_SPEED_MASK, 0x0)
+#define   VEND1_SPEED_10		FIELD_PREP_CONST(VEND1_SPEED_MASK, 0x40)
 
 #define VEND1_IPC_CMD			0x5801
 #define   AEON_IPC_CMD_PARITY		BIT(15)

-- 
2.56.0

