Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743200;
	b=OQ1bFJnaeKAnJHoT2jzg59R4CKjFxugv+O4+/gjibwSfZufbbPAMj9zqX1hy59grlEVk
	 ZYtDjuCRdA94d3Y5udZgv7CGPg+unM/znN49AUee3fdbHL2Ig3jnGWMYZuiNAoIv9m7Lq
	 MvswiNxN/f/DlySJh8X2dRfEDXcQS+a63NoCR93jiEZ/I9Z64X2BmXrFEZEZHq1Ikn77u
	 krM/4qOHWwBcSDQc/fIhussj70UgjssayZQgg4xyU7+T8t2MVJ8dXMIAnjc2qitTJLYoN
	 ui9HH3hGnWeuwe0Dpx04ZxyTbvY4Tz9wj66uDXOp9AOzM3D55VEIAG6PifUBWgZrdAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743200;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=AtEOnr0G852F+RXeroDK6eIfDTAIdoM4MUdmwG1+USc=;
	b=Lf5gIzFrs9RdwfD5Cm/tIPi9GDVqSKYaufu8glIEkyEJWk3HUXSWgeYVg0xCO6oqNNJJ
	 iAWw0cht4B+3N5Zllc8iEVCAustpAa1fDaUkcXpqcAK7Zi5rPpwsPMRIueKGhHKa5JVrb
	 3Z2pQVq4NPixPZq3QiWTKMYPrxiO+czf4K7RO25BXav9VC91ZtG5wco9OvV230e7mHX5E
	 SbrYqZWNjbyq/j5ht4vHKx6mZdzmdbOGarHFZnif5DyA3//kcEpbaWbWxnjAfshkVhNfb
	 u5/WDmYfEl8s1gY6JTIrEsZ8zEHqiD60Tl5Sx3PhwAaGoDnYJWtOy7v1sSxxwQ0ASmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=LwUyoYBS;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E21B5606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 15:19:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E21B5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=LwUyoYBS
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id E3043C08C98;
	Tue,  8 Dec 2026 15:20:11 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 3E3EE60259;
	Tue,  8 Dec 2026 15:19:58 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E71E711EA0861;
	Tue, 08 Dec 2026 16:19:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796743196; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=AtEOnr0G852F+RXeroDK6eIfDTAIdoM4MUdmwG1+USc=;
	b=LwUyoYBSaFpGNcOn3KfDUW7r0IegDR27vvUa1elmE2LNKaF0AwG6NXuR3o73ILmIricRg/
	JkevXtGpr7G3chu4ET8SMl6YQlPx5P32fZttqYSCmbFV859Xuer+5CnK2GMen8acTywldf
	+ak1/Jiy7b9c6mClkCHGt3L5XV2GV0UtS0aSkImRqVMVYBS7tu+MtyFFKpmTvd8cqovp3J
	A6sn6Ur1DHKtWH/TG+UpJd4CBUMUz+lG5NW13OGk+WBOzzbiCVrGR6PnweGyOvulkOIVzI
	k5RbZBKyhjfOK56MvBw4SWR7tVCHLZAj6P+Ob7WBrzlBH9KAvRZL0HwjlXiNOA==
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
Subject: [PATCH iwl-next 1/2] igb: report asymmetric pause as supported
Date: Tue,  8 Dec 2026 16:19:43 +0100
Message-ID: <20261208151945.33686-2-maxime.chevallier@bootlin.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208151945.33686-1-maxime.chevallier@bootlin.com>
References: <20261208151945.33686-1-maxime.chevallier@bootlin.com>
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

