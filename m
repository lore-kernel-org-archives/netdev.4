Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359468;
	b=GUlTdYfDcHdl++AqJJRESc2MIvBziDhvE8y3yJA4JgMe8eazGDFLCMtnhWFBnn6nqqC/
	 IhWaH81KWamkaycN1wHZ+CH94UDNugnqAkxjhptls14wkJ+Etltmu3GHK8r6J/WWMeDox
	 uCdpPGxNikZcQddS2Zx5IF8Fe8YAgzW1vX8fLdGEteyCyQJW5YE0Ayuc7W3L6TDebF4zY
	 f0N+3svtE0H/p9ASVxCCntuRD0BNF4L/WPeN54uQkkjTh7JHh7qmOXlR3Qaj6uJYjiGK0
	 i7onW4j885Te5KmO+z6RIJkZRcz6lL23jv5UIYcatGEuo0akviZJix0k6QfQ6dekhWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359468;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=AtEOnr0G852F+RXeroDK6eIfDTAIdoM4MUdmwG1+USc=;
	b=EXhQaFdtLWZfGv9H6a742lN3fVVQDu3mTTyS+fmg9j+aszxDxN2o0dgo8ODxWMFHvMkC
	 uq/ZJUszlCoJwl/4VrtVVmlI199CMYKbd/v5h8iR1LQND4xoRt+feobjzHhjbpkcNT/Vt
	 4lkK72NoAMfSRcp08sM2TMesW9bESQ5Xv7hNtwsciSg0vhZNJSF4rmixIU2rW1+dxgK/H
	 tnxVaNR7QaqSnSqrZzRi3hGC4I1dCp0SGHA2OsTwrSnDZ6WcnNtJq2vTprr7MJOL+dEV2
	 J3NPqd3esSF0KfMz1MPGsckPzHC6BqKhorExTS6BVtIo/JKgB70Dm7sjfUO4V2p0dIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=noorZWfk;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E79D606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 18:31:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E79D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=noorZWfk
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id D11994E41899;
	Tue, 15 Dec 2026 18:31:06 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 9E82960498;
	Tue, 15 Dec 2026 18:31:06 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 36909103C1116;
	Tue, 15 Dec 2026 19:30:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797359461; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=AtEOnr0G852F+RXeroDK6eIfDTAIdoM4MUdmwG1+USc=;
	b=noorZWfkpVCLfYj/7XsHC3/pgNNpxgizE6W8UrqPJCY6t/voDBIeWtYMXZAdiM/AyvTWGI
	Rq0mKJsGmSVm0R1ERX0A9XfNBoc6tC9ENd1Ry9mhKUFTOB01cevE0LW3QAnld/KOzXiAXw
	vA0N+aPW9Apf93IuvvbzvsRzcdEhZAy3JQQT5pnbYyGmfgkScu9EiU8zPCNHBMZq1uAqOI
	FZdS7suCj/ZeAhzI+TRPkd6/9KwnrL/Vcp7Vw9+ZeUlSnhtFrrJy2TdtNgVftb5O7vtmWe
	VvonoRGzxMm6C9MhkO8L02xMYSia90SsNruuNFcFt8/GAG8atjp4deVQcTg3Aw==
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
Subject: [PATCH iwl-next v3 2/3] igb: report asymmetric pause as supported
Date: Tue, 15 Dec 2026 19:30:38 +0100
Message-ID: <20261215183039.529753-3-maxime.chevallier@bootlin.com>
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

