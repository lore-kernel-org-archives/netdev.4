Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796977911;
	b=coW2jFy+oGMUO4Q1X8cGOAije85TKm+92cVItFMtXzwQkZDVCVSZGhs2GuvPddx//iaH
	 px4DVml33eRjxVBr8s9tT5ljroRY7xtFDI2Chw8b5rhvwhjv1RnJgSNcGUL5p+ov+xhwZ
	 MPKtnGdpbigbjvrdpyNdFYlDO9neCGYnYAUxlSQIubMaWDf5c4AnXmla30LWQxyHRA4Ka
	 E+WmCzieu2CF5a6YBkp/PNftOMTYKiB/NVU8+zRFnWX3ZE9WMvTVd8l2EMnMm9i/2bbgO
	 L1dsNk9gOm6RaVr0t14haVRKm1cmi6IJDuNtGAVjmPyfezUrHWnQzRM3yhJOpVIolpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977911;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=3FAh9X7LhfJJV9ClxxEBrk2fuLxdC80WSP6l3iTm5M4=;
	b=dDtoEA4MO5t64Yw7tdZvQy80/qYJeUJ/j5XcDdi1OUU3soepJKqek37XkgzCk1NNZk5/
	 jjiALmTCq2BAfxYcYq0b/nYUQKS4Klpee3bXCQgp+hTAYYDoRg9HLNi9QuCvRWRJefUT2
	 /H2WqH2G+XHaCvH+XEv1N89DPe2MRo1vvzFD9HxRYOD8fl+102oReeOphBEkicX2A77a0
	 beTzvbHAl5AkaBUiBSUyALQLxthn8eOfsfynkfSB15jtfoTdGwhcQmQOuR/7mCH+f5bww
	 veoZUfnaVMGwxrR3AvMSFR+Smvjw/AZE0Nn6zWR5Si5h2sjnDUTAVZTtIGJItLAWNpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=NRHAjJ3L;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D2E0606A325
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 08:31:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D2E0606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=NRHAjJ3L
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 943371A1A4B;
	Fri, 11 Dec 2026 08:31:48 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 673A360223;
	Fri, 11 Dec 2026 08:31:48 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id A64C411ED13A8;
	Fri, 11 Dec 2026 09:31:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796977907; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=3FAh9X7LhfJJV9ClxxEBrk2fuLxdC80WSP6l3iTm5M4=;
	b=NRHAjJ3Ln3+C9i87u15KpMvU+wRFr/9YdpveRnGBpbJ3GUTBPlUehwUb8pvVRE4xsEcsNM
	q/B5YxLwKkKNCb+Vx0YfaPdPHkJpRsfvM4AocZzy4lTS1pLQgtOHCr6ck612sBl7lbUR4a
	kzfdnLsZznMezE3nDpTNaUpyp1Vmj8YazYuB6zOa80y195OeJTp7Cq+VB3k0QyEnvnjX+K
	+kff1lT0A+RwMkY0IxE4KLNFGzL9LEm9L8lcbvAXt+vUTAsD7DpflgAoaHafINM7o6DdjG
	JsvSBNrl4x5qbYwwGCu4sD7ZsQg+iR3HqYdkwrdZ5qTq1bz+WkpFfZU7qr34Nw==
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
Subject: [PATCH iwl-next v2 0/5] ixgbe: Align the Pause behaviour
Date: Fri, 11 Dec 2026 09:31:36 +0100
Message-ID: <20261211083142.186032-1-maxime.chevallier@bootlin.com>
X-Mailer: git-send-email 2.56.1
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

Hi,

This is V2 of a series to make ixgbe behave consistently with ethtool's
expectations w.r.t. the Pause configuration and behaviour. Similarly to
what's done for IGB, IXGBE doesn't report all the modes as supported,
reports the Pause HW setting instead of the user intent, and doesn't
implement pause negotiation correctly.

This V2 adds the x550 support too, but was only compile tested.

Thanks,

Maxime

V2:
 - Add the x550 corrections
 - Update patch 5's commit log
 - Remove a stale comment in patch 2
 - In patch 5, make sure we don't report a stale mode, reported by
   sashiko

V1: https://lore.kernel.org/netdev/20261208154019.39592-1-maxime.chevallier@bootlin.com/


Maxime Chevallier (5):
  ixgbe: Take the user intent into account when pause autoneg is on
  ixgbe: advertise symmetric pause only for full flow control
  ixgbe: x550em: advertise symmetric pause only for full flow control
  ixgbe: report asymmetric pause as supported
  ixgbe: report the requested pause settings

 .../net/ethernet/intel/ixgbe/ixgbe_common.c   | 17 +++++++++++++----
 .../net/ethernet/intel/ixgbe/ixgbe_ethtool.c  |  9 +++++----
 drivers/net/ethernet/intel/ixgbe/ixgbe_x550.c | 19 +++++++++++--------
 3 files changed, 29 insertions(+), 16 deletions(-)

-- 
2.56.1

