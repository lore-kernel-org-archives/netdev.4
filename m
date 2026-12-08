Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743196;
	b=EM4raSVyU4G0pBUTpyXttc5b40C0KKRZBie1285qGbNLiPgaSkWUzbdsiAcPZNAvhKjP
	 h23jlLShJA7GeHngT5qKKxvCX78AFAXTORNcEbFnqpiBwvC8+QfPLQgUgFRHUbSBBSfdw
	 7Y+jyL53Y6LWgUFVV1Dhs5GbGnvEMOx6bH/+MzDqywG0PUIHI5oDuu8L6vRtKSCzbfepQ
	 pnAiR32e0mctJ/SLjDyn09QucAXgiOklzRdxYX65Y17/SUmvq7gnkfjkqTXGbOxnCB/XO
	 GJm6zL/Igb/3zm5ZBTa1NKKkYoN8YfkctF4DFVT/vDrbGXbu9a8sPLkFyb8V58ziwVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743196;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=1AY/EEQEZINsLn4bcmQWID92wRIh4hzyR4PiM2EZcbo=;
	b=KE2uIQ7uYD494adQ5HTD/6gqiuZQP5lnIJky6KPygPvlgMbceFg4TZ3mGuOhYwgNg7Uf
	 qHIBg0IjmnyB+2ZuqBBqwDW05oHhjfH/IKVELM3RtfrQ+MEBtKfDqIAA1k0aP5n8GUt1a
	 hj7J0t2xKWeCi0CvkD5HG8XMxM4xU9nhSDBtzhc7wmyQ9v1c0DUbKyyMU4uU61z4c/YRA
	 V5FoE2zKb55J+OFg7XlkAkR5FFQJgWLJMmlKDuBEQMPjHDg/hTNHOzqgidPqEuz+4wSKv
	 w0CsK1JOgQdTtFp0JeXXKVS0bbVZ20ZRprJ4BkfkDefwgTc04UXfFVhNDPaLDfN4MEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Gns8W8nt;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 656CA606A32F
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 15:19:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 656CA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Gns8W8nt
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 943694E41905;
	Tue,  8 Dec 2026 15:19:54 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 6711E60259;
	Tue,  8 Dec 2026 15:19:54 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id CBA6111EA0CBE;
	Tue, 08 Dec 2026 16:19:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796743193; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=1AY/EEQEZINsLn4bcmQWID92wRIh4hzyR4PiM2EZcbo=;
	b=Gns8W8nt8DKgeWSWiNX3u8NaLu+hXJ6/XQG5iFCAOx5aSmKZpvsizc80426p8xTMKVZHno
	MU4ZrlJCTaBcysJXZwyv+3AI10rXQ7/LdNnh2sMt2YLBK5MHYXmL+9jqpaeHFFgoSMnELD
	nas2zzty1niLDdp+LNFZCiKUB9e6QFr3Q7yyNWItqypztefLl1Ad0WyuslTkBJIEmJxLCU
	ffh95cVrZ0Awx9ThQUuKS69yxzRJjE0/8bVM4La5DZvjS2WgPIcrIa0wLFhHnnADxXMuUM
	yEXgK1yvsVKhjT9OtdZvrIMle2MBFDxBKLKqbTI/FUZP5XduogWi1u2ZUL8Elg==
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
Subject: [PATCH iwl-next 0/2] igb: more Pause support and reporting fixes
Date: Tue,  8 Dec 2026 16:19:42 +0100
Message-ID: <20261208151945.33686-1-maxime.chevallier@bootlin.com>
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

Hi everyone,

These 2 patches address some more IGB Pause related issues that were
found while using an i.350-t4 in the NetdevCI (not the DUT, but the peer
used for the stmmac kselftests).

2 more discrepancies were found:
 - IGB doesn't reported Asym Pause as supported, while it does support
   it,
 - IGB reports its pause params incorrectly when pause autoneg is on.

Similar issues were found on ixgbe, a dedicated series will be sent.

None of the patches carry a fixes tag, this is a user-visible change to
a behaviour that's been there from the get go, so we target -next

Thanks,

Maxime

Maxime Chevallier (2):
  igb: report asymmetric pause as supported
  igb: report the requested pause settings when pause autoneg is on

 drivers/net/ethernet/intel/igb/igb_ethtool.c | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

-- 
2.56.1

