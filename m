Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.71.231
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796443269;
	b=ElnurKl52KYOjNU6lmuTRysC41D15EWKCEFGxDOWQQDMsF3NOg8SXYVUNDvT8jt7xW/a
	 M7P2TcT7Ib+epqG26ERsOoeyEEXJg/Nm4H7qO3vevSyF+nOWWQ6TnVAxuc79xvemI9d/3
	 gdWAvE70Gtib9hDxbqiJZY1FGuSt9TlCTJMCgEs6D63iJXCexKRyb/5XUc3ulVkyLEUVI
	 d4G/zIJcsYU9YiUzQaSpwLqfpQh4bll9jqowrJnobVlY0wxDcwc2lcvNzuXwu7+Uv2cBu
	 83ZFcOkItSt6vxS/FnmT+4fHVQeZ9eRKPbKbQCr5tsGj8a6LlhkwKPDFxQPahWXADHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796443269;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Report-Abuse:Feedback-ID:X-smtpcorp-track;
	bh=QPxotJNxbTRI3uyDxXm3+G+y2+NBpoWUPz/+G1Xk5ms=;
	b=bi1Cw3rgXjNCcF4d50qBy5lN8zAxCILO6rlttp/akd5WACVAwaGGSgbeA5l3WW1fDQ8p
	 rvBwhRrYskysuKp417RCrneJTR0FPj4Dp8qnyQSaH8LGOo5EEX55l7ytkjhCE2Jt+IviX
	 Z84KoQ2HMnrr+IH/aHflVwh1iG0xaXZJyDPPNdbF5XeEPhSkuRWJMLznpgTGXCknDSWgt
	 lvZq2mBuFpEJFGcgEwLgpUBatGzFzTYcUEOni08SV3u0phTYGTwoYojNpI9bv0OVeBTgm
	 CNaqfCKPhOMstcsOxxYrsbHHQEOg0rd18Cp7x53Cnw/Wfz/dsnIxjt7/mXzicvIRp6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dilluti0n.com;
	spf=pass smtp.mailfrom=em840244.dilluti0n.com;
	dkim=pass header.d=dilluti0n.com header.i=@dilluti0n.com header.a=rsa-sha256 header.s=s840244 header.b=RhOfDspm;
	arc=none smtp.remote-ip=170.10.71.231
Received: from a5i231.smtp2go.com (a5i231.smtp2go.com [170.10.71.231])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 243A9606A32D
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 04:01:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 243A9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dilluti0n.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em840244.dilluti0n.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dilluti0n.com header.i=@dilluti0n.com header.a=rsa-sha256 header.s=s840244 header.b=RhOfDspm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dilluti0n.com;
 i=@dilluti0n.com; q=dns/txt; s=s840244; t=1796443262; h=from : subject
 : to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=QPxotJNxbTRI3uyDxXm3+G+y2+NBpoWUPz/+G1Xk5ms=;
 b=RhOfDspmqLZnyO9zMC0+Jcy5TX3CfNSzykNolXTiisLesipZEAwU7IICY5VIONKVkbi8X
 fVlLbidtzqkQ5cPD9Ct/r6hNLTAZhSSUOLTRRKICR6Xk1mM9M0g5U+r8mswDfmIa8XrkkDv
 iqWvmV5aNyJtGF+HwErDzR/nGvcHwhu/l5AfhQUpb3GzE1h3EUknY3V/ndoySNtXSdzBRMG
 BU9M4ksiABAJ6fBQgMez1Hcqx4hZaaHiHhIha9eAPbqNxUkm5BLakImPW4avbz6JWUQ21sk
 E9ZQNWgCodCYg8u2SYPCO4Vs8KB3+/WishvCxfE3iPDXYgyKzBaNf0jU3RsA==
Received: from [10.40.244.132] (helo=dilluti0n.com)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:X25519)
	(Exim 4.100.1)
	(envelope-from <hskim@dilluti0n.com>)
	id 1xZgxF-AIkwcC8mars-7qdj;
	Sat, 05 Dec 2026 04:00:58 +0000
Received: from localhost (<unknown> [10.42.0.2])
	by dilluti0n.com (OpenSMTPD) with ESMTP id 964a76f8;
	Sat, 5 Dec 2026 04:00:48 +0000 (UTC)
From: Hee-Suk Kim <hskim@dilluti0n.com>
Date: Sat, 05 Dec 2026 13:00:36 +0900
Subject: [PATCH net-next v2 1/4] net: ethtool: add 500baseT2 link mode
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
Message-Id: <20261205-giga-lite-v2-1-5b84410edb9f@dilluti0n.com>
References: <20261205-giga-lite-v2-0-5b84410edb9f@dilluti0n.com>
In-Reply-To: <20261205-giga-lite-v2-0-5b84410edb9f@dilluti0n.com>
To: netdev@vger.kernel.org
Cc: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Daniel Golle <daniel@makrotopia.org>, nic_swsd@realtek.com, 
 Andrew Lunn <andrew+netdev@lunn.ch>, linux-kernel@vger.kernel.org, 
 javen <javen_xu@realsil.com.cn>, 
 =?utf-8?q?Bj=C3=B6rn_T=C3=B6pel?= <bjorn@kernel.org>, 
 Hee-Suk Kim <hskim@dilluti0n.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=5185; i=hskim@dilluti0n.com;
 h=from:subject:message-id; bh=phMvw7GzARoBkQyIw/zMgBtv4mI/B1I+L/5v9oLCDrg=;
 b=owGbwMvMwCncbZ4x63W37CbG02pJDNnCPbluzLGKlxaX+jxVeyT9XrBwFvusmMKC/h+SF6xeG
 3Ntfju1YyMLgzAng6WYIstN/9n/09W9z03NnuEEM4eVCWSItEgDAxCwMPDlJuaVGukY6ZlqG+oZ
 Ahk6RgxcnAIw1Q7OjA0n9rLMZfif8/LDlbcdb/PTNz5s+dehVNW0Wo6tR2rzvas3TBZOmPt8nev
 NE1wNOt/+8sYw1lndXpKpst92VdHq5r/cx1daLeavPVurOd85/ULouYb7zb3X+pwbHkYpbWEIUT
 FNuMSyBAA=
X-Developer-Key: i=hskim@dilluti0n.com; a=openpgp;
 fpr=3D4686CAC75A49A69E49692099A8DC6DA49AB13C
X-Report-Abuse: Please forward a copy of this message, including all headers, to <abuse-report@smtp2go.com>
Feedback-ID: 840244m:840244atORciv:840244sWb9eRqeg0
X-smtpcorp-track: RwZdLUS22qb7.RPYVG_Aet05Q.pkYRPQKPc_t

Add ETHTOOL_LINK_MODE_500baseT2_Full_BIT and SPEED_500 for 500 Mbps
over two pairs, together with the matching phylib link capability.

Signed-off-by: Hee-Suk Kim <hskim@dilluti0n.com>
---
 drivers/net/phy/phy-caps.h   | 1 +
 drivers/net/phy/phy-core.c   | 4 +++-
 drivers/net/phy/phy_caps.c   | 7 +++++++
 include/uapi/linux/ethtool.h | 2 ++
 net/ethtool/common.c         | 3 +++
 5 files changed, 16 insertions(+), 1 deletion(-)

diff --git a/drivers/net/phy/phy-caps.h b/drivers/net/phy/phy-caps.h
index ec3d39a0ae06..0b39e0e7aca9 100644
--- a/drivers/net/phy/phy-caps.h
+++ b/drivers/net/phy/phy-caps.h
@@ -15,6 +15,7 @@ enum {
 	LINK_CAPA_10FD,
 	LINK_CAPA_100HD,
 	LINK_CAPA_100FD,
+	LINK_CAPA_500FD,
 	LINK_CAPA_1000HD,
 	LINK_CAPA_1000FD,
 	LINK_CAPA_2500FD,
diff --git a/drivers/net/phy/phy-core.c b/drivers/net/phy/phy-core.c
index d7a4a977fc8a..0c464e0d971e 100644
--- a/drivers/net/phy/phy-core.c
+++ b/drivers/net/phy/phy-core.c
@@ -18,7 +18,7 @@
  */
 const char *phy_speed_to_str(int speed)
 {
-	BUILD_BUG_ON_MSG(__ETHTOOL_LINK_MODE_MASK_NBITS != 125,
+	BUILD_BUG_ON_MSG(__ETHTOOL_LINK_MODE_MASK_NBITS != 126,
 		"Enum ethtool_link_mode_bit_indices and phylib are out of sync. "
 		"If a speed or mode has been added please update phy_speed_to_str "
 		"and the PHY settings array.\n");
@@ -28,6 +28,8 @@ const char *phy_speed_to_str(int speed)
 		return "10Mbps";
 	case SPEED_100:
 		return "100Mbps";
+	case SPEED_500:
+		return "500Mbps";
 	case SPEED_1000:
 		return "1Gbps";
 	case SPEED_2500:
diff --git a/drivers/net/phy/phy_caps.c b/drivers/net/phy/phy_caps.c
index 558e4df4d63c..3112e9034566 100644
--- a/drivers/net/phy/phy_caps.c
+++ b/drivers/net/phy/phy_caps.c
@@ -11,6 +11,7 @@ static struct link_capabilities link_caps[__LINK_CAPA_MAX] __ro_after_init = {
 	{ SPEED_10, DUPLEX_FULL, {0} }, /* LINK_CAPA_10FD */
 	{ SPEED_100, DUPLEX_HALF, {0} }, /* LINK_CAPA_100HD */
 	{ SPEED_100, DUPLEX_FULL, {0} }, /* LINK_CAPA_100FD */
+	{ SPEED_500, DUPLEX_FULL, {0} }, /* LINK_CAPA_500FD */
 	{ SPEED_1000, DUPLEX_HALF, {0} }, /* LINK_CAPA_1000HD */
 	{ SPEED_1000, DUPLEX_FULL, {0} }, /* LINK_CAPA_1000FD */
 	{ SPEED_2500, DUPLEX_FULL, {0} }, /* LINK_CAPA_2500FD */
@@ -40,6 +41,8 @@ static int speed_duplex_to_capa(int speed, unsigned int duplex)
 			      LINK_CAPA_10FD : LINK_CAPA_10HD;
 	case SPEED_100: return duplex == DUPLEX_FULL ?
 			       LINK_CAPA_100FD : LINK_CAPA_100HD;
+	case SPEED_500: return duplex == DUPLEX_FULL ?
+			       LINK_CAPA_500FD : -EINVAL;
 	case SPEED_1000: return duplex == DUPLEX_FULL ?
 				LINK_CAPA_1000FD : LINK_CAPA_1000HD;
 	case SPEED_2500: return LINK_CAPA_2500FD;
@@ -295,6 +298,10 @@ unsigned long phy_caps_from_interface(phy_interface_t interface)
 {
 	unsigned long link_caps = 0;
 
+	/* The only PHYs known to support 500baseT2 are attached over GMII */
+	if (interface == PHY_INTERFACE_MODE_GMII)
+		link_caps |= BIT(LINK_CAPA_500FD);
+
 	switch (interface) {
 	case PHY_INTERFACE_MODE_USXGMII:
 		link_caps |= BIT(LINK_CAPA_10000FD) | BIT(LINK_CAPA_5000FD);
diff --git a/include/uapi/linux/ethtool.h b/include/uapi/linux/ethtool.h
index 9e60c17b48c8..aa978de7390a 100644
--- a/include/uapi/linux/ethtool.h
+++ b/include/uapi/linux/ethtool.h
@@ -2105,6 +2105,7 @@ enum ethtool_link_mode_bit_indices {
 	ETHTOOL_LINK_MODE_1600000baseKR8_Full_BIT	 = 122,
 	ETHTOOL_LINK_MODE_1600000baseDR8_Full_BIT	 = 123,
 	ETHTOOL_LINK_MODE_1600000baseDR8_2_Full_BIT	 = 124,
+	ETHTOOL_LINK_MODE_500baseT2_Full_BIT		 = 125,
 
 	/* must be last entry */
 	__ETHTOOL_LINK_MODE_MASK_NBITS
@@ -2204,6 +2205,7 @@ enum ethtool_link_mode_bit_indices {
  */
 #define SPEED_10		10
 #define SPEED_100		100
+#define SPEED_500		500
 #define SPEED_1000		1000
 #define SPEED_2500		2500
 #define SPEED_5000		5000
diff --git a/net/ethtool/common.c b/net/ethtool/common.c
index ec67fbd6bb86..f8fc67e1f3a2 100644
--- a/net/ethtool/common.c
+++ b/net/ethtool/common.c
@@ -242,6 +242,7 @@ const char link_mode_names[][ETH_GSTRING_LEN] = {
 	__DEFINE_LINK_MODE_NAME(1600000, KR8, Full),
 	__DEFINE_LINK_MODE_NAME(1600000, DR8, Full),
 	__DEFINE_LINK_MODE_NAME(1600000, DR8_2, Full),
+	__DEFINE_LINK_MODE_NAME(500, T2, Full),
 };
 static_assert(ARRAY_SIZE(link_mode_names) == __ETHTOOL_LINK_MODE_MASK_NBITS);
 
@@ -289,6 +290,7 @@ static_assert(ARRAY_SIZE(link_mode_names) == __ETHTOOL_LINK_MODE_MASK_NBITS);
 #define __LINK_MODE_LANES_VR8		8
 #define __LINK_MODE_LANES_DR8_2		8
 #define __LINK_MODE_LANES_T1BRR		1
+#define __LINK_MODE_LANES_T2		1
 
 #define __DEFINE_LINK_MODE_PARAMS_PAIRS(_speed, _type, _min_pairs, _pairs, _duplex, _medium) \
 	[ETHTOOL_LINK_MODE(_speed, _type, _duplex)] = {		\
@@ -469,6 +471,7 @@ const struct link_mode_info link_mode_params[] = {
 	__DEFINE_LINK_MODE_PARAMS(1600000, KR8, Full, K),
 	__DEFINE_LINK_MODE_PARAMS(1600000, DR8, Full, D),
 	__DEFINE_LINK_MODE_PARAMS(1600000, DR8_2, Full, D),
+	__DEFINE_LINK_MODE_PARAMS_PAIRS(500, T2, 2, 2, Full, T),
 };
 static_assert(ARRAY_SIZE(link_mode_params) == __ETHTOOL_LINK_MODE_MASK_NBITS);
 EXPORT_SYMBOL_GPL(link_mode_params);

-- 
2.56.1

