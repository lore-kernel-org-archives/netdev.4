Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796977915;
	b=VdgV31WTfNa4C6yscAWUoXx+6U+hAbw2TkqAYY4AcVFLWJFHpqIyRZliQYPze5jCIp7F
	 QWfSzpWGCy8XAHCgeFrbRM2p7HyJBJ8o+CyhonUl4jB/UqlnltCjsMZRF0EOtZetZzPSg
	 x5p/fabIaVsdz8ak172iCwUzwEyDM/ZYmftyCPy0V5Wg+rl9+qb2bkmpAnDdMvY3lWUqG
	 apqJsNdv7IWiWuy4FBZ0uhihkO1+9fXLwA/BGVFLUGU4g99zrSllWN3RAg0F14KpeVh/m
	 P/XqIZXsPdYIc1PmBgTQlqU0xnL3bXD+7yYGOinCyuM/EyT6KlKXh1o6XijiTI5C6hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977915;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=oKEWVlDbdVXPP9mV/EGY1Lqy55k8d6BaTVzWJx2/+7c=;
	b=iQt+8defkpKBya81Ch2Po1fowYGoYBL4CALdDTCcZAvJFAn+ffldyhxBgsueq3Mzi4P0
	 nJTp8+enrBDJHomjPRMr8L/NpnCx7sKbtH3JT914U4HiyU4RLZUEyZhMyxbMNHoYZyQBm
	 dVl7KlEzRYg9WmE1A3Ic6mPIXeqCset/ma+LBbgNJWn00xzrk0Rj+N2KYujnwngaziVyY
	 MWHOl+pLwCbSzlajdWampgIew0z1B3PAxoexSzWoxSbyiia7dF8/4U95dxRpm0i+PAOBr
	 jYq0cakL/wFo2uFmDoqLFweRZxkuBrbBCSM1/ccwFrWZOdEQ7xTMr2K4HxiAahKVtGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=YpclfQ6z;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FDC8606A31D
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 08:31:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FDC8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=YpclfQ6z
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id BBDAF4E41953;
	Fri, 11 Dec 2026 08:31:52 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 8807760223;
	Fri, 11 Dec 2026 08:31:52 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 1F91911ED13BF;
	Fri, 11 Dec 2026 09:31:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796977911; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=oKEWVlDbdVXPP9mV/EGY1Lqy55k8d6BaTVzWJx2/+7c=;
	b=YpclfQ6zyXsRZSHAQUHOAhLfzbhk5NEBY68Irt1nw787MgKoX/ObBUbvkfcyb5EnJhsgc5
	G5RQxIFJbWn4FY9kY51AtgnIjUmyW9r8eIK7OmJlvgJG2l2xA/XkisdYZcx1LpOy+E12mZ
	7oBwQs35SEpRwNswU2ioE7nkM6rhLUV2+NjqnaSxhxmWFyPjW63lEWqh2kJBKStmMUO8MB
	JN2hL0QGlMmJf9rV7TuheWRu+Pj5JjgwEyXT1565bcoVEY/S0eWzZnwz7kVMyti4eB6yyk
	u2hcWr8I6e2NvyR3zJ4X0LFef4R3qpWrvtt7O1Ff+rt334mRZTv1N5R+qTitIA==
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	matttbe@kernel.org,
	intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org,
	thomas.petazzoni@bootlin.com
Subject: [PATCH iwl-next v2 2/5] ixgbe: advertise symmetric pause only for full flow control
Date: Fri, 11 Dec 2026 09:31:38 +0100
Message-ID: <20261211083142.186032-3-maxime.chevallier@bootlin.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211083142.186032-1-maxime.chevallier@bootlin.com>
References: <20261211083142.186032-1-maxime.chevallier@bootlin.com>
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
X-Last-TLS-Session-Version: TLSv1.3

When doing full flow control (i.e. rx + tx), we must advertise Pause and
not Pause + Asym. This allows differentiating rx only (Pause + Asym)
from rx+tx (Pause).

This follows the resolution done in linkmode_set_pause().

Signed-off-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
---
 drivers/net/ethernet/intel/ixgbe/ixgbe_common.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_common.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_common.c
index 3ea6765f9c5d..61f509352c8c 100644
--- a/drivers/net/ethernet/intel/ixgbe/ixgbe_common.c
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_common.c
@@ -203,12 +203,9 @@ int ixgbe_setup_fc_generic(struct ixgbe_hw *hw)
 		 * disabled by software override. Since there really
 		 * isn't a way to advertise that we are capable of RX
 		 * Pause ONLY, we will advertise that we support both
-		 * symmetric and asymmetric Rx PAUSE, as such we fall
-		 * through to the fc_full statement.  Later, we will
+		 * symmetric and asymmetric Rx PAUSE.  Later, we will
 		 * disable the adapter's ability to send PAUSE frames.
 		 */
-	case ixgbe_fc_full:
-		/* Flow control (both Rx and Tx) is enabled by SW override. */
 		reg |= IXGBE_PCS1GANA_SYM_PAUSE | IXGBE_PCS1GANA_ASM_PAUSE;
 		if (hw->phy.media_type == ixgbe_media_type_backplane)
 			reg_bp |= IXGBE_AUTOC_SYM_PAUSE |
@@ -216,6 +213,18 @@ int ixgbe_setup_fc_generic(struct ixgbe_hw *hw)
 		else if (hw->phy.media_type == ixgbe_media_type_copper)
 			reg_cu |= IXGBE_TAF_SYM_PAUSE | IXGBE_TAF_ASM_PAUSE;
 		break;
+	case ixgbe_fc_full:
+		/* Flow control (both Rx and Tx) is enabled by SW override. */
+		reg |= IXGBE_PCS1GANA_SYM_PAUSE;
+		reg &= ~IXGBE_PCS1GANA_ASM_PAUSE;
+		if (hw->phy.media_type == ixgbe_media_type_backplane) {
+			reg_bp |= IXGBE_AUTOC_SYM_PAUSE;
+			reg_bp &= ~IXGBE_AUTOC_ASM_PAUSE;
+		} else if (hw->phy.media_type == ixgbe_media_type_copper) {
+			reg_cu |= IXGBE_TAF_SYM_PAUSE;
+			reg_cu &= ~IXGBE_TAF_ASM_PAUSE;
+		}
+		break;
 	default:
 		hw_dbg(hw, "Flow control param set incorrectly\n");
 		return -EIO;
-- 
2.56.1

