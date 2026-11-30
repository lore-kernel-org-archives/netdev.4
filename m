Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796000143;
	b=gruDWVA6czddRl+7VHGdXci2MX1Tu2A7d69t464vbeNPv9CKco35ZItT+qni5JxhviUN
	 s0fIaR7DgqkwmUEAgN5iELnt8PHie8qfAx/uQOwWSPyyFM/03sAh/BXTwTrMPUb/4CMMR
	 ebpgZE79oqWjRSA+inbiCAiCiH3qLHaHVh5m8blTNR6aAt39+m6stwvyYWmZGmbHcLdpu
	 34A4LFS1Y2lQClg1pfONJr4VJOj96O9SC00Zlnfug+jX80WdtOX4ypQvkuSsTqoNJedNP
	 7HXqnJrT8eITHMJJi/yNIyr5kmJEQ34ZC2xyS9/5E5g5XKxKIEXJQIIdMlDpMfIGZHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796000143;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=SqP1Ph5lkKtTwhswzxmKA0bSzw9j9zI6GH1VhPWY0I0=;
	b=zG8gIXKF9CC45nOx1J2WNlgcO28EBpOmyHVDYHRhGkyUS43ec6jq56budKrq/PBYzk3C
	 CWRSepZBVXUxlhKNe/LUHq/KXTgkoKZmNP83MfnW2E67yXtoYiREedCd/jIssfNEDcyD/
	 mtBYbGL+rU7TPPmt9y8dGNgFcfgb7dOIfT8Y5V5HWofaMZweRUZCi3NsgAqFKaCpv6HT5
	 Z2W799qRP00c0wjTucU65AWjaDbMFusAKiX1SxMLfRkbMf/FzwQ/OukP8OaX8/1QE9nsP
	 YD2GKybo98BcorKBO8WClMGaDDHKQI7ZYw90apKSyKS0ZxXpZX2WSQlveAkqdmUlC+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=DndqixGM;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 389D8606A331
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 00:55:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 389D8606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=DndqixGM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796000136;
	bh=bJnSp3h9vx3Ca0i+rVpcftxdJN+rzPM9yQF82GYizKA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=DndqixGM/luhaq12UzmR+o6TcQ22a67syGo1dqVqHdkaSyqkqEGC+ugABl+NtnKrL
	 0kLr7rOA4/m/ZnMKAU19rP2mc9/U6OoVmWELF/39G1fWmhQ4uVcMVmVpdXePpW1MN8
	 u6UZioFU0cb7WxlvgK2Lmk3McrhfEn10gJd+MpNcUmMX4d2iVYFBW+d0a66YrbJuZn
	 DffPJGXbdC+bEC8vDHhBqmI4Ze3n2KVQKKrd1+ept7JkzqcTEcclYITyA/MeIEb1hi
	 h1d867Hcq8vvbZwrfChp+IdTLAhriS3krTjb9DR3nIjnF2pqakjP/hUU6K3vPtnLTI
	 KsrxPhnw6FKdw==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 62D8417E0FD3;
	Mon, 30 Nov 2026 01:55:36 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Mon, 30 Nov 2026 02:55:12 +0200
Subject: [PATCH net 05/14] net: phy: as21xxx: Correct the 10M speed status
 value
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
Message-Id: <20261130-as21xxx-fixes-v1-5-1bd2eae6ccbc@collabora.com>
References: <20261130-as21xxx-fixes-v1-0-1bd2eae6ccbc@collabora.com>
In-Reply-To: <20261130-as21xxx-fixes-v1-0-1bd2eae6ccbc@collabora.com>
To: Christian Marangi <ansuelsmth@gmail.com>, Andrew Lunn <andrew@lunn.ch>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: kernel@collabora.com, netdev@vger.kernel.org
X-Mailer: b4 0.15.2

The speed status register reports 0x40 for a 10M link, not 0x0 as
VEND1_SPEED_10 describes.

Attempting to force a 10M link would therefore match no case of the
switch in aeon_read_status() and make it fail with -EINVAL, generating
the following splat:

[  740.903011] _phy_start_aneg+0x0/0x98: returned: -22
[  740.907932] WARNING: CPU: 0 PID: 6774 at _phy_state_machine+0x60/0x2dc
[...]
[  741.192990] Call trace:
[  741.195429]  _phy_state_machine+0x60/0x2dc
[  741.199526]  phy_state_machine+0x28/0x80
[  741.203449]  process_one_work+0x174/0x300
[...]

The bug was hidden because the status was masked with VEND1_SPEED_STATUS
(the register address) instead of VEND1_SPEED_MASK.  0x40 & 0x4002
evaluates to 0, which happened to match the wrong VEND1_SPEED_10 value,
so 10M links were still reported correctly.  Fixing the mask exposes the
bad definition.

Describe the value the PHY actually reports.

Fixes: 830877d89edc ("net: phy: Add support for Aeonsemi AS21xxx PHYs")
Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/net/phy/as21xxx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/phy/as21xxx.c b/drivers/net/phy/as21xxx.c
index ff6c2005c442..8d46fdfc279a 100644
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

