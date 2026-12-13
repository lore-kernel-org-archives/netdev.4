Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797188745;
	b=N5NkKJoj1hknkxIDkPuFfm0B6u6ic2MjopjARPCTL1lB9dO6Sa04vXt/pz1dLnjJDg0H
	 EQx72IfmVBPL4VouTd/WbOcLra+DMt9XZuigzhr+yuYO7d+5l1it4+hBqzRrmif0akXlb
	 e6ALfhjcZ8EgwRrcFxNq0AgkdC4jBccPl7Wt7FznKubijV3/kUE/1HuEzzOAYNisTgBS/
	 XqcnSO0/MaJykp8JQEmGFUaQ8OEfLi02Y8DMBswAqPmYty0yAAs0o/Xo6669qxZx86IMj
	 9+OZrqCiyJp1k7xFAh28N/O6oMCc2Zxrv+DpJI3oxTPDYPQKnE0kz31ahyNv5dG5I5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797188745;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-MIME-Autoconverted:Content-Type;
	bh=QbhEta7Rff6HxkNO20pAEokRgRqxB6+h4LH27Z4JpiM=;
	b=ZsZZdJonPQBwcp1t3hh0EjPrtgalFPLf2WHPQMuFu54uZ8OLY4RRCueOX+6OM5I+918W
	 bFxJJVg34lzBQRf8fHVRjwyJUKYo01t3ckk0VNf/ge/7DJ0PVYf8s5GT/R7S1B0thMLQR
	 NiAwUKUn2orYjMnCLJEq40HEfXKrQR3/EsiUNZnd/ZL/4aExWgQZnuB1RfIMPAFM9pmww
	 PcRw3DpLnyDPojpUmwx98+eCaYaehtfXFgkdCT/N5wPWonqEt37hmIvMcZHyCYqX3IqGf
	 d6Cyy1r/C58uu0pvxl1W6YScxcLxWoOjFIz3zSPbjyP155y8o3nEsqLZ1oKl/fPb6dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=c127.dev;
	spf=pass smtp.mailfrom=c127.dev;
	dkim=pass header.d=c127.dev header.i=@c127.dev header.a=rsa-sha256 header.s=purelymail2 header.b=g2lD1Y+7;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=0fxATFbw;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A600E606A32D
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 19:05:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A600E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=c127.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=c127.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=c127.dev header.i=@c127.dev header.a=rsa-sha256 header.s=purelymail2 header.b=g2lD1Y+7;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=0fxATFbw
DKIM-Signature: a=rsa-sha256; b=g2lD1Y+7P3CESP9Bu0rWEHEZKZPncYqRh/Sk5TGV4bEyZJyusNUTIYp3rRj82NoV/mdOAiAIamjfSFhTx6vqpBWlwOUnZc2O327eshLytBLe0RK2xYTBTGtXyOd4yYmhcp7ZeskknNfsIRPIgHOdAdTS4x6u8tc0oU1sPKtFG7YZFmrrsKK5W1W42f/nuinhEo8RaSUDVs5yo/inipxrBe5R4vQoU9vVnt0yxsRVs/0IkSqXpMslCBKKKprfpSwTXcNg0j4sis5hh8xnWdFEAK7BGvfhTfUCYEirJZRdBNX1ncuiBz9abvJ31OL92GrDXDZ5cRKEaXsTwVGcNgnI9A==; s=purelymail2; d=c127.dev; v=1; bh=QbhEta7Rff6HxkNO20pAEokRgRqxB6+h4LH27Z4JpiM=; h=Received:From:To:Subject:Date:Message-ID;
DKIM-Signature: a=rsa-sha256; b=0fxATFbwAkTgr5xqx6Jq8CWhFWIbqqvRc82gt3M8p33HiSEUW144SVA2WP2zhCKQs8V4QChHfCJmUW8n9qaVZcxE26WTk001T4r9dNtq5Aa5sQ47JHKzhkmfNeV00vXRQ8fR8/APdoz5ev7mjClGqy/aoS3d00dd3BPbf6D2SrxN1QaTngzpBvGOFTwjPN/8jtr9yfZJDK3IdL49szrt1G0myFAUtzX+mT5Sjgk3VwS2lOa/lXfqXFSpHVP0o5/KL2lcbqRdNRES8oWsaPloqmzuCgpFv9trzbzdu8b0s1yQT35wQ1YM0V6Qea5RjHyO+ZpyUQP7ICkgNvFRnoQUDQ==; s=purelymail2; d=purelymail.com; v=1; bh=QbhEta7Rff6HxkNO20pAEokRgRqxB6+h4LH27Z4JpiM=; h=Feedback-ID:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 1017243:43747:null:purelymail
X-Pm-Original-To: netdev@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 1771008619;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Sun, 13 Dec 2026 19:05:05 +0000 (UTC)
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
Subject: Re: [PATCH net-next v2 2/3] net: stmmac: add an opt-in MSI vector mask for NAPI
Date: Sun, 13 Dec 2026 14:04:44 -0500
Message-ID: <20261213190455.474704-2-contact@c127.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179697795458.3148.16732561185032363175@kernel.org>
References: <20261208173011.28240-3-contact@c127.dev> <179697795458.3148.16732561185032363175@kernel.org>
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

> Can this leave RIE cleared in DMA_CHAN_INTR_ENA permanently?

Yes, for RX and TX. v1 has the same fall-through.

> Should the already-masked case return without touching the DMA mask?

Yes. In v3, stmmac_napi_mask_irq() returns without touching the DMA mask
when the flag is set, and stmmac_tx_timer() masks the TX vector through
it. With the flag, no NAPI scheduler clears RIE or TIE.

> Is there a napi_disable()/napi_enable() cycle that this doesn't cover?

stmmac_setup_tc_block_cb() leaves RIE cleared the same way with the DMA
mask. The vector stays disabled where RIE stayed cleared before. It is
not introduced by this series.

> Can the TX coalesce timer still hit the YT6801 behaviour that the commit

Yes. With the flag, v3 masks the TX vector from stmmac_tx_timer() too.

> The shared-MSI path (DMA_DIR_RXTX in stmmac_napi_check(), used by the
> motorcomm single-MSI fallback) also keeps the DMA mask. A later patch in
> the series scopes that path out.

A single MSI has no per-channel vector to mask. Patch 3 covers that mode
with the moderation change only, in its own table.

> This isn't a bug, but could this define document when the flag is safe to

Only dwmac-motorcomm sets the flag, and it checks
CONFIG_HARDIRQS_SW_RESEND. dwmac-s32 and dwmac-socfpga do not set it.

pw-bot: cr
