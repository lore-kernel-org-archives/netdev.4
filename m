Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796977136;
	b=Htw9slAf9aVHL4acMt64pP3Fv8ypQM6Rtf6HsAB5lY1gatob0CPfPx/DC+YG5BWO0BPn
	 6siksihdxfOklHA9ZXyZ+8/nlnIZLy7HsnYheUbRNsQ/NKy0wd7Zxi7s1yU07qlCVmxNx
	 lmVJJTXxvA9EDa7R1Qx64NCgC3My6qgfem5BnXbhhTwX5qH0Jg3nQvyJLLcyRodwSTnYa
	 KK0DyCuv1K4J/i0Q4kWnRj0sgBmIwk2blkmgik2qqAONknjYnuhvDWYRBV5b/7JW2irFe
	 L9/H9HCyIHJbTizvQn0BxKqDYdK22xTcfuwAHPeehkkwpJSrNVOxzFRPBzglT6FNcfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977136;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=AtEOnr0G852F+RXeroDK6eIfDTAIdoM4MUdmwG1+USc=;
	b=FXAvrwWBew23+Z3kihQAr6V8gH1rTXg58CozOxiqmKzw7jIur/AjzCOQgBE4FSCUJwcg
	 ugz7N/4V8y50jBe1o43i7OH8qF1jEvIOF8dDdrVZxMS6itH1jRiQPT54tRUKAjwDxtkIf
	 VvB1tG3yyYmtzdAUb55m654JXEPyV/z5U6OfWI62K5r7e9WWiRwciyqXKtzcbatk9+rb6
	 eo2RoUx+1FAATo3l6LdZZAQHONgOSx/MwhJkTTJDoKhMeDvFf+VAmfNbpMsXWlvGDjirq
	 V47cRanZ0ShxnNgTw63n6k/s5D1RBKNikFEh82NKnl4BZfA4fGTmfYyt7KEtmFq7aZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=wYGbB15T;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75722606A331
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 08:18:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75722606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=wYGbB15T
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id A6D26C01336;
	Fri, 11 Dec 2026 08:19:09 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id CB68560223;
	Fri, 11 Dec 2026 08:18:54 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 4A24711ED13C6;
	Fri, 11 Dec 2026 09:18:52 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796977134; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=AtEOnr0G852F+RXeroDK6eIfDTAIdoM4MUdmwG1+USc=;
	b=wYGbB15T7glUU/ZUnkUYifXoQ2ZNl3iC9V0vtp6jIzLn+z8ODIIWf7XW+XCAmrFzQnLjSq
	+npFuMoSvj0QlF+TxH76gE6v/15wp0Q3bifYEbHikUyf0Cswd367gR8FsmtJw3HOL7+8d4
	tpPc6EnWhGWTEhSfnWGNffMGDw15Nvjj9jeK6YvjLM6TW/5zub2Fal0Mx0Hdv7bIWp0Khq
	NdUE6VBeJXttfX1wwCz1zOF96oySQA72NkTejygFK+zxdWVjvgPvZtWejwMqM2Dq86PNFz
	5pde87pFxr/vfG+OKI/SPdUP8//tvgSRjveLEuyAFYnQM8GEKKWYs+XLuWnUGg==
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
Subject: [PATCH iwl-next v2 1/2] igb: report asymmetric pause as supported
Date: Fri, 11 Dec 2026 09:18:42 +0100
Message-ID: <20261211081844.185011-2-maxime.chevallier@bootlin.com>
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

igb currently advertises Asym pause, but doesn't set it as supported.
Let's add it, the HW supports both Sym and Asym pause.

Signed-off-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
---
 drivers/net/ethernet/intel/igb/igb_ethtool.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/intel/igb/igb_ethtool.c b/drivers/net/ethernet/intel/igb/igb_ethtool.c
index d959007bbc32..178807a89c36 100644
--- a/drivers/net/ethernet/intel/igb/igb_ethtool.c
+++ b/drivers/net/ethernet/intel/igb/igb_ethtool.c
@@ -156,7 +156,8 @@ static int igb_get_link_ksettings(struct net_device *netdev,
 			     SUPPORTED_1000baseT_Full|
 			     SUPPORTED_Autoneg |
 			     SUPPORTED_TP |
-			     SUPPORTED_Pause);
+			     SUPPORTED_Pause |
+			     SUPPORTED_Asym_Pause);
 		advertising = ADVERTISED_TP;
 
 		if (hw->mac.autoneg == 1) {
@@ -171,7 +172,8 @@ static int igb_get_link_ksettings(struct net_device *netdev,
 		supported = (SUPPORTED_FIBRE |
 			     SUPPORTED_1000baseKX_Full |
 			     SUPPORTED_Autoneg |
-			     SUPPORTED_Pause);
+			     SUPPORTED_Pause |
+			     SUPPORTED_Asym_Pause);
 		advertising = (ADVERTISED_FIBRE |
 			       ADVERTISED_1000baseKX_Full);
 		if (hw->mac.type == e1000_i354) {
-- 
2.56.1

