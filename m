Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796977135;
	b=WVnAALmVEdTIInlMElrousOx710DCXlx0RZ6l8WMDLBBQQgjOB/y1A/4bVhMUOvYn8IA
	 1GaPgyJKvl0MBWAwB/aVL4cBdyMI/tHj76i/z4j1ER9Genq3jrBdraSKwdW3HQww/CXLo
	 55Fsw/5h1K6619IDgzymEW2A/6zNqbGHl4YLMhR4KUumhuE6IDbqkmjyu2lE7tjIzyc8R
	 xtoz5Dk4kixRaEwJ+IMiRYPwQ+wzbEGwGBnt0lqJZg467ZfVDkEobmeNg9+CPH2Re38j3
	 Pi8KLgCQm0yTuFrEGwMgUFRSDxluNvxdSd3k63oqFhdiQDcrIJ1GxuN6IijjnLyp/7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977135;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=NbnhU/9kZU/+g5qHdF2d5dIK7xO94FqJ75hZdNrqQ4Q=;
	b=EJ/5UKrwn1zgPi4h48i8MnW3QPy7C0KtUudHgDNsSl4Z6keh1gGMA9l1YS9FUUfoIb3c
	 ULWf7keGeT5ShJ1kAUMAhhDojuSPATfB2btxobnT5p8Sz7EdCgft1m7G6IyzIhGz44esq
	 QXo8UZgAqnD9uXDhJFz0cGSSWkik0agmHb7hOOhQKqJyItQOM4UraigxNiKZRMo3psTbz
	 HE9M5FBCwpCxc3VKUdUuZkaH2BlXM+q62GaLd0tRwcYIbNhISyfswhfPLGocllSx84CLe
	 oxx/zNTM0u+FGyjD3Uj1SbHTF+yMj8b7jKCWeI6qbq4x4/ijM/Y5EwMT7ceaaaVqxUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Hcx81Vd0;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA04A606A31D
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 08:18:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA04A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Hcx81Vd0
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id B2A03C01306;
	Fri, 11 Dec 2026 08:19:07 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C716860223;
	Fri, 11 Dec 2026 08:18:52 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 5EE5B11ED1253;
	Fri, 11 Dec 2026 09:18:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796977131; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=NbnhU/9kZU/+g5qHdF2d5dIK7xO94FqJ75hZdNrqQ4Q=;
	b=Hcx81Vd0VENIm7vkGV99XuCEx+gYdLYHCT7rO5nNM1dr5qmpm4dZ4HE9bbiudI7GDoCgR9
	B0c6byM6Zprt1g8d4jG7Yn3u+6WmwJM5DFgi8RnPJP3SQt4wrF4kLRc9VQcey3J3/4Z8yL
	VA+aV06zK1cMwVi5IzpEOwo7vTsu9eUHAjRqA0hgE6xpraPBoXjxOuzyfEE/AJ74nI/onV
	q7Rpx77a3A2mjatJd1ynXLcEJLXylNNilem3Q+8Mukm5d4FyoXqh5ftCRNvqhIkNMawhR7
	W1Lw5+ZsYkEiBofVpbUB4VNDYVnkTjCsbJlSwKrFRSYWko3ms4vTzW1PjyGTQw==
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
Subject: [PATCH iwl-next v2 0/2] igb: more Pause support and reporting fixes
Date: Fri, 11 Dec 2026 09:18:41 +0100
Message-ID: <20261211081844.185011-1-maxime.chevallier@bootlin.com>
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

This is V2 for some more flow control updates on what IGB reports
through the ethtool pause API, found while maintaining the stmmac CI
setup.

V1: https://lore.kernel.org/netdev/20261208151945.33686-1-maxime.chevallier@bootlin.com/
 - rebase on net-next
 - Reword commit log for patch 2, no other change

Maxime Chevallier (2):
  igb: report asymmetric pause as supported
  igb: report the requested pause settings when pause autoneg is on

 drivers/net/ethernet/intel/igb/igb_ethtool.c | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

-- 
2.56.1

