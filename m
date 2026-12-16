Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418250;
	b=WlPdtdPLCFeJky4DWQztCdPGXZP5apoNeimk2bXIqsD33clRtR81c710dm8WkTuE7Am0
	 xlLXTlu41kh920SvNU/cB7A/fOGVuJkbf3TSjylipA/8eMYUvWhojYrZBmoAk31hqxMR0
	 1bxcTtcrQwiOnoLhVPxc4bXBrNYQWz+NkdTLJwHohNICHDXS28zHKJ9jRZCpZ/gf/ebFm
	 4+izaKITKAK7J1/+xaeR0Ps374jEEsTbBRpLymHm0mppDF6gpRkY552uNF3yKYiyQQqW2
	 rGPwCVCznKD0BNByFqK2q1eTxONA92yJBTNL7cmnpF5bk4BaY33XlMWRW7kwI6GYCMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418250;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=es3sGpAfOygTBY4XVDIKB2osYbq/iokU/KkJthqgy6A=;
	b=WLyYvJ6GcObam+OTeNg5zPckr4YpFDS4fIXm7k5MUi0cJbvIDe6ZYXthdAmJRm4bNSgY
	 ROiJY8zxvwAZCJZ+ozNS5LOKSl8uoqpWz6URJO5tIhEjfDkDgtW2jo6xJWjBz8oNVJJW5
	 XIxBs/IoWbsCGG/7dClyeNeKEWOGAI8JDReyBahVpTVxNBus2apB4Z2ACV8Kf6Ea4ZmqW
	 G3PEAtLWbmNdMGstyLjWIhKrGFEJKiQ1i/hvvcn2msPWyOvDlxO+SWaz1re8EgtEDBhby
	 Tv5OyD6cW8Jm9CjAbVE9SOGMyY7QcGa6/VLPwjvXlc9YiugMyklBR4b5S99vJ/ZuPrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=V4zkW28g;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D258606A31F
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 10:50:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D258606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=V4zkW28g
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 2724C1A1ADD;
	Wed, 16 Dec 2026 10:50:49 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id DEEC760887;
	Wed, 16 Dec 2026 10:50:48 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 25130103C0FE9;
	Wed, 16 Dec 2026 11:50:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797418246; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=es3sGpAfOygTBY4XVDIKB2osYbq/iokU/KkJthqgy6A=;
	b=V4zkW28ghM9gflzUrlxbe+dbHWrjM4HEhqPwlozifsAsfqIlm/ndUNdFH7qpnisTOhHoOm
	T4DO59og/p2jQL4+vVoWsLTTfX4zJIQ0JHPqCYU1JfgmXeTy/XjXpudH3ItgVMxHRO+6bt
	aVyFmGLSSoP5a1Ose8JzykVZUNt2kKHsxrMA4kZf3W/L/HnEgzwdYGZdWSbh7mi7K1OKGQ
	BvqApVNfa2dh/KbqccLAOSz1qF/u9X+7dsqy0jwZ7yMeOeKaV1kLkxewp2AMZAxYkw7uKT
	iU5pxNNFn2hEnd7owEdMS0uCLMrxpTXEWAQq6fGeguTAuLSKXp+Sbow/oWsPTA==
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
Subject: [PATCH net-next 4/5] net: dsa: Let phylink manage the carrier state for user ports
Date: Wed, 16 Dec 2026 11:50:13 +0100
Message-ID: <20261216105015.599270-5-maxime.chevallier@bootlin.com>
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

The carrier state is set to off on user ports, right before setting
phylink up for the port in question. phylink_create() will set the
carrier off too, so let it do so.

This should have no visible effect.

Signed-off-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
---
 net/dsa/user.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/net/dsa/user.c b/net/dsa/user.c
index 041f9060c8ef..d4c855271e9c 100644
--- a/net/dsa/user.c
+++ b/net/dsa/user.c
@@ -2816,8 +2816,6 @@ int dsa_user_create(struct dsa_port *port)
 	port->user = user_dev;
 	dsa_user_setup_tagger(user_dev);
 
-	netif_carrier_off(user_dev);
-
 	ret = dsa_user_phy_setup(user_dev);
 	if (ret) {
 		netdev_err(user_dev,
-- 
2.56.1

