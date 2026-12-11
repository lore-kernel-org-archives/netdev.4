Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796977139;
	b=HyVn+I3CQ470ZIhRkC/5P9tao1NLdVyFqtGo1v3zT7FX87AnzuNQH8+i7IEvUwKVXZ/3
	 4idBFrCcaCGfdl1SVWlg/cgX7VovYABjCrM4IWSKaiCnmCux5Zmiabo5kWMeY/qanks3X
	 08IZy2QIet5peWCyZc8UgrV7K3huWBr8syk3ZZijr2tWUSjmYDuUPgiLHXrmgARNSepT8
	 bMbaOGy4BNOEaFqsAMH9SdFf6No/UhnWLZW37wRb7hHBKXAGHLErTSXQPvmdnl8rcgB5f
	 tjS0Se0Spdav16+1izdgqyQvuL8dq7aRzqB6ToMKLFqARKjRkM/02ZELnhDIfdHAFhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977139;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=QKO4dRiXp7WDY93yThc4z+SunoRLeFOPQNbksyv/ptk=;
	b=aN7X0DnIjX2JDhBh91niwwnH0K88tNsjO1mDAWQIP/sCJtLcIp04K2VuWieqpkTX56U8
	 Qef5NqtQJRdEdLJU04k+baQbz6Z+4S+nk9lwslZ3LWFlu+uAnftf7/4uX1Gjst6D//e+8
	 C1a0xXKDB73KNTvdNgKF79C/jkNxo+rGPnDu32w92IFjz2l2OvzyGKUjc1bVqcOihi7kM
	 mgSEwrzEAHwQZ6tv2Z4t7xt7QdCLVd1BDbecRt50eAcJUmdCicB7Q/MkuLXAY66EuvtpX
	 JpvUwDyX51qaqFb1cK2zuP8wGzbiJXj9mTP72sSD2ZPiRnTxs76BO66dvCOso1Mp56A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=mRmDb8Fr;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAF04606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 08:18:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAF04606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=mRmDb8Fr
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 1B20E4E41953;
	Fri, 11 Dec 2026 08:18:57 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id DC18F60223;
	Fri, 11 Dec 2026 08:18:56 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 5FFF811ED134A;
	Fri, 11 Dec 2026 09:18:54 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796977135; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=QKO4dRiXp7WDY93yThc4z+SunoRLeFOPQNbksyv/ptk=;
	b=mRmDb8FraeRYikJmVBD5LbB04Ski09d4XOzNe5GLqTOFJsh270EGYcI3yctnvIv7vxpBt8
	7mGMc6yodXDPyYayLYsh99EoB/6NbDutGhQoRe480bGhuai+3D2Y8mbvw5yVLcxTQncFa8
	PCGBXXZN5WV74a9ut3+v0bNiP8F/V5gpY/mXfQvkNMfCCH2fTkgRjJ5MGpdsynRaaHY9RH
	I23po9YTfmy753KjiFpH2+BRTx84ptC2FjhyK4AbDAugCfJSwznCEXzgCBX1swHIUM4X0K
	5bwoBOStP/aUptxdTujfW6llLJapbsROD9U8gTLz7dEMkIEuDnS26/jSdGYN9Q==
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
Subject: [PATCH iwl-next v2 2/2] igb: report the requested pause settings when pause autoneg is on
Date: Fri, 11 Dec 2026 09:18:43 +0100
Message-ID: <20261211081844.185011-3-maxime.chevallier@bootlin.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211081844.185011-1-maxime.chevallier@bootlin.com>
References: <20261211081844.185011-1-maxime.chevallier@bootlin.com>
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
 - We advertise Pause
 - The peer advertises Asym
 - We resolve to "rx on tx off"

 - User changes pause settings to RX on TX off
 -> this is what the HW already uses, we skip the reconfiguration, where
    we should actually have reconfigured as we need to update our
    advertisement to "Pause + Asym".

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

