Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796977919;
	b=qyrKIKjUr74gtwC9TYto0dWpxbeYoYA8UzZhhGysgVJM/R73GM7u6pgKIAapINmDarjn
	 wq3KgSpSIvzGNDDMVA0FN3lvuQJMoQlOwNwSQ0QSUDfkAWTHv0OSXM8eYwrN4jXxfRGmO
	 Vf7RsZk8V9w7uW3vSLH7Ac28HdJ0OcqsqxWOixAdvFkrcT5raLV88FTk2ie62g41zKdlI
	 NqtDqD45sepGkVd5z2L79khXpOdetpcgnp2Ikz7fwydUKqQM/Z/qt0BIWTvEpQkhEzQr4
	 T9EwcELqiyNLOvj3CO6QA25o9d3yVxFAXjNRHLpndULhH0U66sOtTkRDEfLll+3n+1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977919;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=L2cGL/WrHx3qK/5fsaWP44P96Bp6jCIpZr7nbYuZ8k4=;
	b=J8g0qTUiaDEPTvqYAtHzlPaKJfMJ7wRiZZ9P+GsE4yaWnAvWSPJCLhdNTaoFExURH4Sf
	 WHxEt3J+kvz2F3HYyNmhohqMyMEGAUBs2a8eCk78KetuOrovziQ0pI3MhenB+52c+3F5I
	 qfpQEQU9axQYNgpZG3TivCN6RpMUhX3VHsxr5FOYFr3tnuXhoq2YTB3a6vt3BoHuZxxIf
	 pLragT6pYQxcYwszWgWuhKmlJ/O2WxTHwmbs7d57B6t25zpc01HG+IDAzNOII13cP1RP8
	 P0NfXS22SDvUI2bfiMV78B3tf5yerX8zIj8ggMzizUOoxmzhl/ppctROCRtqTM80tsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=u0OdQUTL;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 526AB606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 08:31:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 526AB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=u0OdQUTL
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id AA879C0133A;
	Fri, 11 Dec 2026 08:32:11 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id CC7B660223;
	Fri, 11 Dec 2026 08:31:56 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 18EB111ED12B6;
	Fri, 11 Dec 2026 09:31:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796977915; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=L2cGL/WrHx3qK/5fsaWP44P96Bp6jCIpZr7nbYuZ8k4=;
	b=u0OdQUTLs7CuQ0SV4SXXwGoO/SWnZ4EhQmRxldy34EE1w01ebTHaQXeL4hKkUPGnFwKAXD
	aegI5MNnCulDNpISU6NPlVcCFW6Igt60TpkFh3T/wglffYC5dNmOUZySuJFzwShR4PnDiE
	VElgvblxZaIW0Mld7nDlPcjhnYLN3EP2JPs7nI6S08I5TnmYzOgKfmsdkIf7f9d9z02PCY
	noCXQ0Bbw6z729WRRRdhyZAJyYNPp0rq+pftE9uXdqCIk60E1xTHcOsHiwfTZGbbU1Pxje
	dKERzNVyKVU/yfXofdtWzLOuoxfa5ZynnDVSjsLOkvGxjlgAUfRkgKK/3LPWVw==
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
Subject: [PATCH iwl-next v2 4/5] ixgbe: report asymmetric pause as supported
Date: Fri, 11 Dec 2026 09:31:40 +0100
Message-ID: <20261211083142.186032-5-maxime.chevallier@bootlin.com>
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

ixgbe actually supports Asym pause, let's report it. We already
advertise it, which make it even more inconsistent.

Signed-off-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
---
 drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c
index 3f406918203b..f052da4c948c 100644
--- a/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c
@@ -406,6 +406,7 @@ static int ixgbe_get_link_ksettings(struct net_device *netdev,
 
 	/* Indicate pause support */
 	ethtool_link_ksettings_add_link_mode(cmd, supported, Pause);
+	ethtool_link_ksettings_add_link_mode(cmd, supported, Asym_Pause);
 
 	switch (hw->fc.requested_mode) {
 	case ixgbe_fc_full:
-- 
2.56.1

