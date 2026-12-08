Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744433;
	b=4jBVsDWLqIEycS6G61By+xV0esHsKcU3KLRN51LzmjXmoK7OooIa/cI8mRg1Zu8qx/2W
	 IX96sLEXQqAznxHlBBP9rMW/54BaDzrA7GYucjhx51ccm8/RY/q0T9u/P0HqtDjU2dSKD
	 tKXkRHs7uH62U48ZegdnKo8paX4jKwNoWoEi+mFdDcQyYWMZ6v/cDyXBLrM0db7GUbxda
	 hw9xmHVhcxatXLjMsg9KjT/9itOLPQ45mIr8OpuW5oamMyjUQ+ZAPGc5Dqgg+GbsN5HO6
	 xjD7Ju8lemy24ud5N4xHHjOGxDoLr6fdtgTNxSLN79uPY0nW947MEVEXB0i1k5uLetw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744433;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=5+ab8Z8YJPuKTGhmW3ZOwlOD0Y0SSpUdGSKT+z49/n8=;
	b=zHD1n2p58OoxhPL10ev/WBL+QSalYD5OcWTul5rRr0ga0wmT7XfDdtrUDLTW4OWhE9Vt
	 7yo+uerupXsyPvi7aX9B3DjWKCiD9vRS1y0A+NXGJvmZsjvA6CWlzvLDBcEXyIhmPNrR7
	 YXaE2DZ6hedWUl2aFA2nD2bhHtV9DdSuWw/3FsaI6UqAmHVg6+AVq+cRTzLiM/3rkeAoR
	 38/dmai6uVgGRW68Hcv2CUE7ktV0rUmg87uiug3STW0bpwVbU6+jgXcyizFiGoKeAYy3o
	 k0iW/tbq02W6znxDYrMJXeuWt/Ly/iznV0GAQDY61TXVCTVWiBk0XSE917OprB8joPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=choUFx3X;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E067E606A334
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 15:40:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E067E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=choUFx3X
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id F0B521A19CF;
	Tue,  8 Dec 2026 15:40:30 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C404260259;
	Tue,  8 Dec 2026 15:40:30 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id A017D11EA0CBE;
	Tue, 08 Dec 2026 16:40:28 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796744430; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=5+ab8Z8YJPuKTGhmW3ZOwlOD0Y0SSpUdGSKT+z49/n8=;
	b=choUFx3XoShE11B/cbgReOWz0knw4IeUf1k33W93IwCRE2rxMsX679SutKQilw9QV0Ypy2
	aZVA2Ume4DqdYpqs0z/+08RIovW9zYstFn9BAQNLM2gYM/CdHCMYAYWthZEXN8MmDbpgoz
	r4Kle+9Vl6dOCLJY+RMcqdYxaL65eevtvQe32ObSS1OoKEQzkmfR595bWjMARc3Q+mFKFK
	61cc17pWS9bbxHjw6a9uk2yPoFEiN1XXOKDGsYf902sIrMtEq/aelDY5SzDXIsZBxO1zhx
	hB7ZIFc84GwCDEU53tPbkOCA7ak2zkBFiNzug7A1r9KzDcNXHM1tj9sRIenPgQ==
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
Subject: [PATCH iwl-next 1/4] ixgbe: Take the user intent into account when pause autoneg is on
Date: Tue,  8 Dec 2026 16:40:14 +0100
Message-ID: <20261208154019.39592-2-maxime.chevallier@bootlin.com>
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

When pause autoneg is on, we still need to account for what the user
requested, instead of using the "rx on tx on" values by default.

Signed-off-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
---
 drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c
index c98c440ccb20..3f406918203b 100644
--- a/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c
@@ -602,7 +602,7 @@ static int ixgbe_set_pauseparam(struct net_device *netdev,
 
 	fc.disable_fc_autoneg = (pause->autoneg != AUTONEG_ENABLE);
 
-	if ((pause->rx_pause && pause->tx_pause) || pause->autoneg)
+	if (pause->rx_pause && pause->tx_pause)
 		fc.requested_mode = ixgbe_fc_full;
 	else if (pause->rx_pause && !pause->tx_pause)
 		fc.requested_mode = ixgbe_fc_rx_pause;
-- 
2.56.1

