Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797188744;
	b=NDCQB5AsO+p/m8c9vPf/qBBZn0Wi1jsFaXtUdtEsuoSC1kyDYKxDBJT5dMws6lzT5ChZ
	 oZdI8KBtMHhnIIBIR2KAjqdaFJV3XebjfuUf74GBidMVLCa+tHsbWCHoCkEekLh7KxFHj
	 hYKSikWGSygqTbZM0tUrcArlyeoNjrFWMu8WG9A6QlhRh9ilSN1x7d2gQ9s0DKHQCooGL
	 qSL/9InKULBwteGK1xs8Sy28EdzcTGmv+S+giMvjUzx8SOFGVoJ5+ZdlhA6RnVBpfGHsG
	 OQTqcDP68DGDmq5es92J/K7+9P+ITExdERB0tVRziImVxMIBshxN1u9ntNhL7zufcyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797188744;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-MIME-Autoconverted:Content-Type;
	bh=0eAReDFvu4FrqlWW4Hg6iEXI5M8rxfQhko/vaMTxXP8=;
	b=leUaNce/pBxSKUNY5Io1b2dU11ubwDjpef3bHpvCWWyzFxmSFLe5xy74ckEIUfufurOj
	 GfFXSLidje0o3i0KhlUQaoqxZrv14Cc2/XlKLs+6tvLOfh2PzmI2hExvUutJ4EjhBHpj0
	 MZL9FhekfjbwYaq8Azr2y6SNqPdR5a55cRm+0yFzrJVV1VLg4yeAANJarp13f7Qwpugmp
	 VyKgDacUubJVk83FlInGmjsT01RfAB3sbfdqO5AdvHtCYe4X3w0cvqsj/zp2pnCFDRHZe
	 un/2u9sciD0HMeRtKgECRSpClzjRJ/fjkZL/oZpOHBA3V69pQHq9jmdv+zYhcmQuzyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=c127.dev;
	spf=pass smtp.mailfrom=c127.dev;
	dkim=pass header.d=c127.dev header.i=@c127.dev header.a=rsa-sha256 header.s=purelymail2 header.b=nh5qnszm;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=BuDjzIfu;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD55D606A31D
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 19:05:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD55D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=c127.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=c127.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=c127.dev header.i=@c127.dev header.a=rsa-sha256 header.s=purelymail2 header.b=nh5qnszm;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=BuDjzIfu
DKIM-Signature: a=rsa-sha256; b=nh5qnszmSl2cjhPXeDSIUl/J/Z/dxPQkQMo1QHOpnt8dJwG1cgBac5yR/jKTBbrkkvYGyP8UdK++bZMfrSn70T1SnMI4eD9mkpVMR7YU0O9faVDXvBFp4xxIj0k7YY/7+sQd36WTtAyWGqs3x0UXPeSZstkdvQy9FN8G2mad0NWOFEXL85ZBrcs4bU4OZ3Qrx1z2siB37KDgjjmtFdxodDZOBNAxR1CjCYHDPwzbLQ49V+VsiSTfAc+Jvrd5T5B/81o8BxID3ksRhGZm6IMchxj2KJ/MSEZoW2WPraX/LzZWeuhUWFnx84zIJHTDaRvXEkv5UEyIDfUlW5UtNd3FdQ==; s=purelymail2; d=c127.dev; v=1; bh=0eAReDFvu4FrqlWW4Hg6iEXI5M8rxfQhko/vaMTxXP8=; h=Received:From:To:Subject:Date:Message-ID;
DKIM-Signature: a=rsa-sha256; b=BuDjzIfuVp8xCbCQyCQzOJpzXVVC0YTr56C4EqR1NA27cahm3/0guYJERawNmMEfEY9wIIm7G04HSSJvhC6dcjyX+sKrw8ZFXJf9k2gnMZdaFEJfb8gTSMV36KbhSYpS6/aEYHBF20FOU17TkJBBLu6zsnfzux52tG9/OrJ3YKrNmgMi3o49oDx1SKP/ZFxE2wLMBUyDzSs/y/3lU6yE9yd7XCfb7c/sicL1sZJ3yz9XgUzD7kQo33WK4cd0sNMlIfdoYAr4A8ZaYWwoIOyCw78bBCghebh0on9S+44jLap3JOGJ0IL6QTFkQXSLIF0sG9Mnj6ZsRGaBnQI6BWfMzA==; s=purelymail2; d=purelymail.com; v=1; bh=0eAReDFvu4FrqlWW4Hg6iEXI5M8rxfQhko/vaMTxXP8=; h=Feedback-ID:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 1017243:43747:null:purelymail
X-Pm-Original-To: netdev@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -1866217988;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Sun, 13 Dec 2026 19:05:03 +0000 (UTC)
From: Johan Alvarado <contact@c127.dev>
To: netdev-bot+sashiko@kernel.org
Cc: kuba@kernel.org,
	pabeni@redhat.com,
	edumazet@kernel.org,
	davem@davemloft.net,
	andrew+netdev@lunn.ch,
	maxime.chevallier@bootlin.com,
	me@ziyao.cc,
	mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com,
	netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	zhangfeionline@gmail.com
Subject: Re: [PATCH net-next v2 1/3] net: stmmac: dwmac4: do not treat TBU as a TX event
Date: Sun, 13 Dec 2026 14:04:43 -0500
Message-ID: <20261213190455.474704-1-contact@c127.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179697795306.3148.7699832858397649768@kernel.org>
References: <20261208173011.28240-2-contact@c127.dev> <179697795306.3148.7699832858397649768@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by Purelymail
Content-Type: text/plain; charset=UTF-8

> Should this carry a Fixes: tag?

No. On its own the change has no measured effect, and the series goes
to net-next.

> The message for 1103d3a5531c said "In my tests with GMAC5 this increased
> performance." Could this commit message address that claim?

1103d3a5531c gives no data for that claim, and I have no GMAC4 or GMAC5
hardware to repeat it. TI and the TX coalesce timer still schedule TX
completion.

> Now that TBU no longer adds handle_tx, can dwmac4_dma_interrupt() return
> exactly tx_hard_error because of a latched TPS bit?

Yes, the YT6801 shows it. After an XDP program attach and detach,
DMA_CHAN_STATUS reads 0x0406, with TPS and TBU set. With this patch,
10 attach and detach cycles made 12 stmmac_tx_err() calls from the TX
MSI handler.

> Could the latched TPS be handled here as well? For example, TXSE could
> be enabled, or a stale TPS could be kept from being reported as

v3 counts TPS without returning tx_hard_error. FBE still returns it.
The same test makes no stmmac_tx_err() call.
