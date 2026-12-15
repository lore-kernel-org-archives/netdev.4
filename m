Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359474;
	b=F9D7vwmgd+Ddd4XZ+xStu+K51zeXQWX0uDLNDxw7CjzSF8MB5uP26lSAeGy7jyd93HeV
	 HNUIr7ygqqK6duu9MUs6TBm5lRkfv7Aroy3RnPezATbufDGw6jU0AxBdQESVfhk8Bn6BH
	 UT2gn6kfqCHB0gLJWKdUZhwFsvWC3UsBfzyUnRS/BL0vVnX5AGrgEmDsH3Xqz4QpjiYt5
	 3y7BHgKg2+G36yrAsy0wOAMEPpAfUxGfgyrmSw6gK/yivUr7ALPLOXk+oCk2875zap41p
	 k/GOX2ikPNfVu97eX26lM5o/mzgumtZFwMlLc6/1D3vdg2n84cbXOp1TxxcihL4ko9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359474;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=QKO4dRiXp7WDY93yThc4z+SunoRLeFOPQNbksyv/ptk=;
	b=WlwYIHmDiIUNan0zP0tsX6Ep16SOBHgaCSy6eZ0N32C9bBXTs3dXyxjvpRdKy8fCO18z
	 RlTvu1SBSerbMic2i9pJ866xTmuTnVrTAsOeMvwyPB24LjYvvJ/ycfFw8HLi9T3g31v+5
	 TvS20a/Wk+0GmIIThU+FytIMAl1ehxy9dMQwjbj4gVUYtUtkYtkfnnLgpYt2oQCeR0qyi
	 6RgbiQVzSByRcU9B1+vt/8pN1oTBJiZ2R05/K+Aelh2xqLvHMhv3+FGeApvlc6Hchhl5f
	 TIVWE+zsvdM8f9U6to4kZMcmNUgKX8eywXbBtlWV0qutb0KRAW5wU6W/Rc3G2YKvNWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=qbLroiUu;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 520E7606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 18:31:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 520E7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=qbLroiUu
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 07D6D1A1A20;
	Tue, 15 Dec 2026 18:31:13 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id D22F960498;
	Tue, 15 Dec 2026 18:31:12 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9CAE6103C116C;
	Tue, 15 Dec 2026 19:31:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797359467; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=QKO4dRiXp7WDY93yThc4z+SunoRLeFOPQNbksyv/ptk=;
	b=qbLroiUuz6PJRibi2Q51Tg1KeOppwKl0fvcFrZLlnBsWC+ZqXM7g333lbR9xiI+9y9BcXx
	cxXOsGx3mnN09eSyMYhI7Pvvtyk0ctG673kRCptbSP9DQ0jWc6mlArRsOsMqpDDQL7icvd
	rPiLhy96keBLc3I2EWe3/tFz37tJa/awg5egkOBByHExW/9mufdHCg3spmjd7tpAT4059G
	Zjq5+7WIUIuNSjM9H27f0PCNkSOQLky9OWDAr2tnGIhNVcINQVwdj4kpltQaXrBFQ1/wdZ
	Vn4kSPiJL1KMjeGRUMfVarEN8nCWdB8WwiSRc71ReLIEIYT81FeM+C5m5BHMlg==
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
Subject: [PATCH iwl-next v3 3/3] igb: report the requested pause settings when pause autoneg is on
Date: Tue, 15 Dec 2026 19:30:39 +0100
Message-ID: <20261215183039.529753-4-maxime.chevallier@bootlin.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215183039.529753-1-maxime.chevallier@bootlin.com>
References: <20261215183039.529753-1-maxime.chevallier@bootlin.com>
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

