Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796977918;
	b=AcTZMT3LCT08XgWvhKuOO1ciKC4wEVkUepPnD1kTV4rWkSEuJ2QmuP3L+JUWdEXAXySV
	 b10KyCDOxPindA6RfO67R5CBYuTWKzjOAoFAGdfl5Qwr3T0GzWZS6tXTs5msjqaM17nYk
	 7q5+ADnm2qUsH+A65g/19kxP5GHcOO+8f44w4a3MjGi1u09afs4z4U5QEgnscL4hKVSN5
	 2re0sDpn4tPK1N+DvFnfuSm5vcTk193A8hDw851H73/9lm2UhFNA+1Ey01QV/ZEkjOCqx
	 Eay3R9QIxZeXHEbCwXegip/qf5IDhnW+aOrGXsax17zod41hnaefEhRCABgWBAtjhmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977918;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=5+ab8Z8YJPuKTGhmW3ZOwlOD0Y0SSpUdGSKT+z49/n8=;
	b=wP+RWLe79tSpvzVhZnDiPFFcd6DVcosFts+OG0Oj+QfVXLdWE038zywLKpe8zXKC9sPw
	 X1sLRMfwDksqtcnjI9WdJgcW9zRLPRo0TdSkVW4nVUtPkBhDNTjqaZjY3yziX1n/QXF1N
	 uLaQ3skRb21bdmShWnyHhkm1k3mus7gVqePP1LLOPiW21dEsR9agNlWAI0nDPzklmqtkb
	 +mbsZImGxy9GGi8362d8OQ4HQjDkoLq0RmwEoaSVvz1ep9hLaveKrlO314cXphKjYnPt5
	 PqeOJZcmJy0V7AMFzXbRX3dwg92t20jOi0Qb7zefQ1Jm3erIr5iNL6CncKnmKw7x3Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=E9WU5txh;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52782606A325
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 08:31:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52782606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=E9WU5txh
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id B4084C01336;
	Fri, 11 Dec 2026 08:32:05 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id D786160223;
	Fri, 11 Dec 2026 08:31:50 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id BEDED11ED12B6;
	Fri, 11 Dec 2026 09:31:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796977909; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=5+ab8Z8YJPuKTGhmW3ZOwlOD0Y0SSpUdGSKT+z49/n8=;
	b=E9WU5txhuBOWl3VX4sbfA2xW9yMefjADMb/R190OzpExhaczEv6hICxFR1bN4ACPIlVsem
	Cr0rkuvrrnl/Y1vwyrmLW0OjQHUf2td7DQE0bSTJU90VYZyN/f8r+EHcpg9tYuBV+S5tN6
	BScjm2WCQ+gJslpeJMZMoCb7yjrQdLx77dFJK9u0b8kK0xdhQDEJk8EbpsOkhyh8ax6yQL
	Bz9qeQizpMTse0p3zpOMaS+/CSz2FAljwWkbBzu13B2NJpOw6Mz4jVq2k5IpwSnZhv7VWX
	+ds4ukAlJW39m4Jq/NqcOoL3v7DZvJgeeE5f04LgU9jGQ2rbYoFAlGy/eCh3ng==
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
Subject: [PATCH iwl-next v2 1/5] ixgbe: Take the user intent into account when pause autoneg is on
Date: Fri, 11 Dec 2026 09:31:37 +0100
Message-ID: <20261211083142.186032-2-maxime.chevallier@bootlin.com>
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

