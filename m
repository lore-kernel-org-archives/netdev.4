Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743203;
	b=abTYYCdA8tQonbkbhzbaH3+Y+GdGZpwZyItE9NhYKQgc4n2RO+ra9NgND0Vz4+4Bh9cl
	 KRoDpa1N4lae/cYplzYGAPbBiuOmM7rGkIhn6M1K7ul7pVQpSakTS4wJ14xoxRFcmNq11
	 91I0UmLTQlP8TCC0xCqKGyxBko3ExwrvMmIbwUeIjDYpp57Cm+0kLy1c1pFKNb0WWu1R/
	 J2YcHqEG6fqhy34ZbaSUU0ZpWcLAQoSjTQve9FoxXL3ij5O6OLytB1PQAbXFKuOlE9xVZ
	 jGTvqQDozfzjuioCdlkOxwRaBk4VxZ8kXXalvDd6B2QmdBqx1lDjEm27idJTaNYMIHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743203;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=hsFelmSNOa70kvjeckjZfRuN1m8YWVmdGM+a2ATzeb4=;
	b=cok77Kcwn2rROf1K0NwLTuB9MUuM4Bi7GwU01YsmL1Qm5tM9MsjZmKIKrvlbUomBLTS1
	 VBvx3jmfio+He5R1qjy0LzKVXl3oPXeyLuP/Fmy2VvngQpwPEdtpltdKivqgQazF8H8j9
	 ZkwQ1bxdPsbjxDdhn9ae330u0YVJEaU/ABMWd/pv1dfWnFOHxxEAngfdBtwD2FpLUsFIs
	 1FffaI2QyIp+Zm6/l9bIobz27cYW25mP7UtAPY+jYti9FIDZEocqujlqwbXK8iymNjl1g
	 XjptXrlh+pPLjwscnS5fbzyj63cTDEJgXXmLXbIvgt39CAekGSadugBYiCK/cmCEg3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=NXrNFbvW;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85C6F606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 15:20:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85C6F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=NXrNFbvW
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id E94521A19CE;
	Tue,  8 Dec 2026 15:20:00 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id B222860259;
	Tue,  8 Dec 2026 15:20:00 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 93FCB11EA0CBE;
	Tue, 08 Dec 2026 16:19:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796743199; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=hsFelmSNOa70kvjeckjZfRuN1m8YWVmdGM+a2ATzeb4=;
	b=NXrNFbvWZ21i6ECBYrLCfnyXkejwPrfBgC4Ucg/N6vDACXTOuf/PhAxkPis148UXAMyOmu
	if1viVfVf5dr47B1jCCFgdIRTp4YTjt0f1ik8VFoLfAGeuOIa0ALkTrY7raO2yUZeLRPJ0
	4klBdj3yB5S+RJXLkwkTiE9ZyatAAQBbxDRxoLY3zz2wt0lwakK3jBrGEpN2M3KY4XMh/0
	ErRJuyJJTlY1mCNYvkxEXiZ6IavTllhbt9eTKWYfffi2ghUSWYIIstrA5LPUK4GWs6Reji
	g+z2/t3mdVWtUHcWVZCJ9tcScY9Xh8X6tXmVFXlD6LkihIhIymlXQ1qJ+CtACw==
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
Subject: [PATCH iwl-next 2/2] igb: report the requested pause settings when pause autoneg is on
Date: Tue,  8 Dec 2026 16:19:44 +0100
Message-ID: <20261208151945.33686-3-maxime.chevallier@bootlin.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208151945.33686-1-maxime.chevallier@bootlin.com>
References: <20261208151945.33686-1-maxime.chevallier@bootlin.com>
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

When pause autoneg is on, drivers are expected to report the user
intent, and not what the actual pause params are currently used by
the HW.

This is the behaviour phylink uses, and that the ethtool pause ops
expect, failing to report that cause the pause reconfiguration to be
skipped if the user asks for parameters that the driver is
currently using.

This may seem legit to report what the driver uses, but we have to keep
in mind that Pause autoneg doesn't always resolve to the user intent.

For example:

 - locally, user asks pause RX on TX on, autoneg on
 - We advertise Pause + Asym
 - The peer advertises Asym
 - We resolve to "rx on tx off"

 - User changes pause settings to RX on TX off
 -> this is what the HW already uses, we skip the reconfiguration, where
    we should actually have reconfigured as we need to update our
    advertisement to "Pause" only.

This was found while using a i350-T4 as the link-partner for the Pause
kselftest.

Signed-off-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
---
 drivers/net/ethernet/intel/igb/igb_ethtool.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/intel/igb/igb_ethtool.c b/drivers/net/ethernet/intel/igb/igb_ethtool.c
index 178807a89c36..61919292ac11 100644
--- a/drivers/net/ethernet/intel/igb/igb_ethtool.c
+++ b/drivers/net/ethernet/intel/igb/igb_ethtool.c
@@ -379,15 +379,21 @@ static void igb_get_pauseparam(struct net_device *netdev,
 {
 	struct igb_adapter *adapter = netdev_priv(netdev);
 	struct e1000_hw *hw = &adapter->hw;
+	enum e1000_fc_mode mode;
 
 	pause->autoneg =
 		(adapter->fc_autoneg ? AUTONEG_ENABLE : AUTONEG_DISABLE);
 
-	if (hw->fc.current_mode == e1000_fc_rx_pause)
+	if (adapter->fc_autoneg)
+		mode = hw->fc.requested_mode;
+	else
+		mode = hw->fc.current_mode;
+
+	if (mode == e1000_fc_rx_pause)
 		pause->rx_pause = 1;
-	else if (hw->fc.current_mode == e1000_fc_tx_pause)
+	else if (mode == e1000_fc_tx_pause)
 		pause->tx_pause = 1;
-	else if (hw->fc.current_mode == e1000_fc_full) {
+	else if (mode == e1000_fc_full) {
 		pause->rx_pause = 1;
 		pause->tx_pause = 1;
 	}
-- 
2.56.1

