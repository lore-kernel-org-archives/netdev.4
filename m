Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796977920;
	b=F4AtpxZdVtbYR5J3bLesEoz179+MLzjCpPP9pNPezy1JT934NxgyE0yIXkglO4hwSzsY
	 KJIO5FTVcSTuNvftAOWbs48nm9VI8+pJf4CkiG6+8+ZpeVs0ZLg2JfQWjSc1yQD1TCxEc
	 2bIkv8noKWseM0Tg5njVQ8oYuGxH5AaSlkDDSvxlH4wziQsjV5AoZOTUb2S3MyF4dR9jh
	 daKfz2OgFkZ43Aqk/8IwazSH9lHwGq3lXjkTolMNEb75MBo4OcWoKcxarpTi15vF+fLfl
	 NI9QkEepLc6quVPaswePRapMbtg8QupJuBvICvYr5XGn7F/suEmLYF2/PKdpnKViuAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977920;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=D92vD2LXfJLRfbCs3m8YDljcwvlS9QQxFSbsTnZKu2U=;
	b=g8gBFiX0YtDUbuJgU3G2QA1Q8g1IUn2ASt7RKFzfqYYZjzMawQ34gbDRjaVbC215C1Gg
	 ssM+jAT/49pmRR/1IaAk4enXusPNYqingKrcmwIpliIAS69OPyicnOzWCBoJ3EgybzxNQ
	 +38pMIGfaUgPnjtww7aLPNIttrdMr92jxXnSeiIwZlGZfSPPRrAkZk029WLR9V50te5sT
	 /SpljjWVnKCbCIUjOnX28+kaCOtAveJNxhty6g03i721GnvG5FABdQZ6KCPhIDSW50lYK
	 vZJ8ABC1Yipl/xwxBCLQ3pndugIgLvoal7Q8xQp9xF2LLiixEccmP0SViEkwFKuSmcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=yf5FENFq;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C205606A32D
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 08:32:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C205606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=yf5FENFq
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 00B6F1A1A4B;
	Fri, 11 Dec 2026 08:31:59 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C1B2160223;
	Fri, 11 Dec 2026 08:31:58 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 2E91511ED13BF;
	Fri, 11 Dec 2026 09:31:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796977917; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=D92vD2LXfJLRfbCs3m8YDljcwvlS9QQxFSbsTnZKu2U=;
	b=yf5FENFqp6qkQ6rh8l/7z+2mupTpY76b1wdmw/OHl9r5N3QTvtNceU7rz2y99nnecLeIyy
	Gp2HmIdseEPZqQ3NqMlMTu/yIZXyDqK+IcDJowx2e/1bIufooZxCtdNgB3u2NYq37Hq0k9
	5SqwkAyPq9jiCHuCMzGkI3nWsmGgShwb79p7naT42MmOPN69SffwPwMGYVpxR+Zc+k2tZf
	F59sLd817Mr973ETLx3D4y0AEz2v9YIX0mIDhZYJupxKT0LS5O/wI7A//C7Ux7bez+WOeD
	/0bDVL6rfrQvr3lM5SMRp72iwIbWDW8GWzzMagj0w1s1Ue7mEKxAJ3a8fC7bgw==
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
Subject: [PATCH iwl-next v2 5/5] ixgbe: report the requested pause settings
Date: Fri, 11 Dec 2026 09:31:41 +0100
Message-ID: <20261211083142.186032-6-maxime.chevallier@bootlin.com>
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
 - We resolve to "rx off tx off"

 - User changes pause settings to RX off TX off
 -> this is what the HW already uses, we skip the reconfiguration, where
    we should actually have reconfigured as we need to stop
    advertising "Pause".

When pause autoneg is off, the requested mode is what gets applied as
well, but fc.current_mode is only updated once the link comes up, so
report the requested mode in both cases.

This was found while using a 82599 (X520) as the link-partner for the Pause
kselftest. A similar issue was found on IGB, hence the similar commit
log.

Signed-off-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
---
 drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c
index f052da4c948c..075b91fbbe1f 100644
--- a/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c
@@ -558,11 +558,11 @@ static void ixgbe_get_pauseparam(struct net_device *netdev,
 	else
 		pause->autoneg = 0;
 
-	if (hw->fc.current_mode == ixgbe_fc_rx_pause) {
+	if (hw->fc.requested_mode == ixgbe_fc_rx_pause) {
 		pause->rx_pause = 1;
-	} else if (hw->fc.current_mode == ixgbe_fc_tx_pause) {
+	} else if (hw->fc.requested_mode == ixgbe_fc_tx_pause) {
 		pause->tx_pause = 1;
-	} else if (hw->fc.current_mode == ixgbe_fc_full) {
+	} else if (hw->fc.requested_mode == ixgbe_fc_full) {
 		pause->rx_pause = 1;
 		pause->tx_pause = 1;
 	}
-- 
2.56.1

