Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418255;
	b=l39G7aMgdBxwRRPbjsw7YFK31QCJ9sgN0tTvVH7WbGyZWSMhfnlh50/8/4j10eJaYOPd
	 Rtbq9AUtLp0bLZZt58odod4eOQNHAgUBZ38M+GneGLco6MSAR1auirmRy29m0x0tgyn7d
	 bZ7F7ak/lfXqOPRt2kN9HaafqelkNHJekU/2KA1R9HPxR9E4Ln6UoDGRRrZYMVWlFuIa6
	 FhQ7yL4bocmr2CL9TSODmVTQgJDvNjTVDyVJbmiyM/Btfthbh2vodlW2yUkgvJgdThjAE
	 d+/Pf5J+dYxpQsq1VMlMSGuxtXDB5GNdfloF4QyUtfdftx/+IQQ/swzYCnHkp+Bw3UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418255;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=y9Tya8/Vcuct4BctQHMIwS+ZQXEBJm8MORwnwc1fjqE=;
	b=wVfC3ffTCHWajwFTjoweHshoLqQNlaq5kiBJAnA2T2pfypz1sQrJ7dk5T8+ToXGeH5nW
	 FNCFe524R8ov20wFoXbjFEpWR+/Ws6B5NQSXdkXhPmV4C3cbC1uCx3C0TIDPINEf19CoL
	 YU+q8XXdqnBn8AFha10WC3rw35Y/1eQ5Z186ThsOSV2fUHj8HigCw3QfhW7yOv6Djgrxf
	 PqdNF7DcBxsDjgL3GcIdm3NrgeFpHylKOg3FqWjHkVaP6/Xi64odArwF1/VEuNTqtJgPx
	 FxbHM29yEFWLwf2O7cynM+A0JrxQ5b0wB3EmDyJnim5XmRfQLGkFdSAl238KgJBXdZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ko7SyyzB;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18296606A31F
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 10:50:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18296606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ko7SyyzB
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id CC843C0728F;
	Wed, 16 Dec 2026 10:51:10 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id B9ED360887;
	Wed, 16 Dec 2026 10:50:53 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 50E24103C1EBD;
	Wed, 16 Dec 2026 11:50:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797418252; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=y9Tya8/Vcuct4BctQHMIwS+ZQXEBJm8MORwnwc1fjqE=;
	b=ko7SyyzBlAjNFIUbjrfJVozsDP4Pp7ay2Zx9/esbM8qnACLTif194mijJc8sSsEj+dr76L
	VxfaY86lfmWQ8DwlPv1RlL6qiqOrJ2dhVKXRg3jbb79KMmYlDeeFL0pwvjbljyYW56CqLr
	Vd214zhrKXwpKuoF2VqnYVY1rTFraUclxPr2zZ0Joi+P2guScb8pNm7L/z2mah9DkpztmE
	CrmsimZBNP2mbrrd4wRNEN+2pC5/NrUJYQs7zEEToFyUe+eAZE9uVta+mIuMkFVSVuH+ev
	sTaelGWj9ehUjTGvkyJba276sLlts03hXmE+sK2A0mCngzNHjYgMYvSjcqgq6g==
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
To: theo.lebrun@bootlin.com,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Conor Dooley <conor.dooley@microchip.com>,
	davem@davemloft.net,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Madalin Bucur <madalin.bucur@nxp.com>,
	Marcin Wojtas <marcin.s.wojtas@gmail.com>,
	Alexander Duyck <alexanderduyck@fb.com>,
	Vladimir Oltean <olteanv@gmail.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Russell King <linux@armlinux.org.uk>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	kernel-team@meta.com,
	Stanislav Fomichev <sdf.kernel@gmail.com>,
	Bobby Eshleman <bobbyeshleman@meta.com>,
	bjorn@kernel.org,
	Dimitri Daskalakis <dimitri.daskalakis1@gmail.com>,
	Daniel Zahka <daniel.zahka@gmail.com>,
	thomas.petazzoni@bootlin.com,
	alexis.lothore@bootlin.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next 5/5] eth: fbnic: Let phylink manage the carrier state
Date: Wed, 16 Dec 2026 11:50:14 +0100
Message-ID: <20261216105015.599270-6-maxime.chevallier@bootlin.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216105015.599270-1-maxime.chevallier@bootlin.com>
References: <20261216105015.599270-1-maxime.chevallier@bootlin.com>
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

Fbnic sets the carrier off manually right before calling
phylink_create(), which also does it. Let phylink handle it, this
shouldn't have a visible effect.

Signed-off-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
---
 drivers/net/ethernet/meta/fbnic/fbnic_netdev.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/net/ethernet/meta/fbnic/fbnic_netdev.c b/drivers/net/ethernet/meta/fbnic/fbnic_netdev.c
index 9f0d8c070d1c..263e551b3336 100644
--- a/drivers/net/ethernet/meta/fbnic/fbnic_netdev.c
+++ b/drivers/net/ethernet/meta/fbnic/fbnic_netdev.c
@@ -833,8 +833,6 @@ struct net_device *fbnic_netdev_alloc(struct fbnic_dev *fbd)
 	 */
 	netdev->ethtool->wol_enabled = true;
 
-	netif_carrier_off(netdev);
-
 	netif_tx_stop_all_queues(netdev);
 
 	if (fbnic_phylink_create(netdev)) {
-- 
2.56.1

