Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744438;
	b=Ac5LkID4y+1FtZRV/mCoFmEotomqLBwZuEVtISR+RlnChVZ8g34DXc//iByKMBoPGs6C
	 oMIJDA//01ybc12zFjQt331poA+ghEEexeiQOZa52k/MmzZxb/ofE/HGrk29IziiqWGL6
	 UGCSWopB/Dxj6foOGhYeQKEyvjLkXf4hqFeelNn1sPHEo+IrYnhbNe/o0PDhqJbetNC9A
	 jbXuJF4OL1eO9JtqBpp9eedQVkukb550gn8xJIqbQ8omPg870qAmnDzyKzEQ3SxYSQBp3
	 Y+7aRs8CA/3l9dY93706CsKD/D3utrjI1Ln0ctroPGSBAVl2XfWKq6K92nt9ePUzL5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744438;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=1jiWbEy9HgHZuNI2XQO58PMS4Cv4OVetGFeCQ7aHJOk=;
	b=1gMyQHdjAdsK9TISsQ7UhmqLxL59UO576U8LmT02H8ppdfw5+ogvzTU/eDaSx3YKN8so
	 ntscnzsl7kqctWxaaIb0y4JUU0cOXHU4Vonmb94fEtQWZ8Q8XZq3sB7FVWjgrrRzi5EIf
	 LHB10quic5G4gN0sLSY08vdTibBMbzoN8cQQ1jLerQlw/MWVAiFWIdBdh+u1Wm/ff56qz
	 wpCOPrj5uAs9afWX19XeJzFCN5rXo9uXsGLWa8f4EyHpEGtdOU2O3KZ8xm2f9aN6Wi1iG
	 G0jKk/X83BWKC+qlAYbMs+JzzGROlsHJtqR23PVbZBBFRIeUjhuPhu1evWK5Ub6bqOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=p+CnXHfg;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8DAC606A68E
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 15:40:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8DAC606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=p+CnXHfg
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 20167C08C98;
	Tue,  8 Dec 2026 15:40:50 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 70C1C60259;
	Tue,  8 Dec 2026 15:40:36 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 5FD3E11EA1618;
	Tue, 08 Dec 2026 16:40:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796744435; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=1jiWbEy9HgHZuNI2XQO58PMS4Cv4OVetGFeCQ7aHJOk=;
	b=p+CnXHfgyLGVqSnt+ryteRCCVvBkRM4Fp9+pVFkqF52eNyWWQKT6Pln21a9cHsFlWZVo6z
	nkIeHySAicqFDAOPKtm6xwy8teDQyPWt8/2J4EBiKnT7hKydwRV8H697GneqM/jIu+Hs3S
	Z/NZV3VND7RMTylePh6atjalYshNCGNEjJ8apH/Mt5Tz9WDqnEJa4ZRLyykMX8/KYhs+gT
	yj8IyRwq81RDidAQHaUhNKxjAJLZBF/6fJlvOEd0wZsu/Vw+lZVtmRmJ78czkMQR5y5KU6
	PyfzyIB/JkovZRg8E325g2snjEdr0+ta/vHVqA/prmQ2kyjvd0r3IE2adFde5g==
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
Subject: [PATCH iwl-next 4/4] ixgbe: report the requested pause settings when pause autoneg is on
Date: Tue,  8 Dec 2026 16:40:17 +0100
Message-ID: <20261208154019.39592-5-maxime.chevallier@bootlin.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208154019.39592-1-maxime.chevallier@bootlin.com>
References: <20261208154019.39592-1-maxime.chevallier@bootlin.com>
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

This was found while using a 82599 (X520) as the link-partner for the Pause
kselftest. A similar issue was found on IGB, hence the similar commit
log.

Signed-off-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
---
 drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c
index f052da4c948c..5e5261dbf59c 100644
--- a/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c
@@ -551,18 +551,22 @@ static void ixgbe_get_pauseparam(struct net_device *netdev,
 {
 	struct ixgbe_adapter *adapter = ixgbe_from_netdev(netdev);
 	struct ixgbe_hw *hw = &adapter->hw;
+	enum ixgbe_fc_mode mode;
 
 	if (ixgbe_device_supports_autoneg_fc(hw) &&
-	    !hw->fc.disable_fc_autoneg)
+	    !hw->fc.disable_fc_autoneg) {
 		pause->autoneg = 1;
-	else
+		mode = hw->fc.requested_mode;
+	} else {
 		pause->autoneg = 0;
+		mode = hw->fc.current_mode;
+	}
 
-	if (hw->fc.current_mode == ixgbe_fc_rx_pause) {
+	if (mode == ixgbe_fc_rx_pause) {
 		pause->rx_pause = 1;
-	} else if (hw->fc.current_mode == ixgbe_fc_tx_pause) {
+	} else if (mode == ixgbe_fc_tx_pause) {
 		pause->tx_pause = 1;
-	} else if (hw->fc.current_mode == ixgbe_fc_full) {
+	} else if (mode == ixgbe_fc_full) {
 		pause->rx_pause = 1;
 		pause->tx_pause = 1;
 	}
-- 
2.56.1

