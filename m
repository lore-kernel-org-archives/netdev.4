Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796579248;
	b=XxWDlcr4SFOIYK79hVHrYBSFtpkkyHbwWMZXTcPfgRXcv6VTWS3UA80iaJM6Hp6+Gve0
	 zEpeH2lrdN1DPJ//9EqRhkmtOz7w1Jus6yLhcBuGXwGbSbhVCLCzz+0PYo+ouu3hH4sB4
	 ZEW/9lMRLBj+2KasSKVdhJwlcM/QgenHj07Gqehr3JowYRcZXhX3Ckq6+q+anXRFUjSfx
	 n7tWWsA2DJEkiQnfqH8nF1JCjR32ar7KcqU938gc5dkIpFn4knFRP2Qd+qMN8YWRwRmko
	 0TwW7rTxneS4GoxsovVQg9tv+qH/dTYtbaxCgxVyESWRIj4hhQx//tInZ4DSlo107ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796579248;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-MIME-Autoconverted:Content-Type;
	bh=8iQv9LqUHNOdB3HQwb/c4ZDWGxhzYfKNqouUwJWMiuM=;
	b=2C96/CsxXIplHklxyi5dJus4midWDi84GY8gG0goyFYdGz95ZDnU62sZ2BTk8OxKvnWZ
	 guP2vB300/+DNNmtkie3eIxwLa3bTGN0xg+PVcq/1GKwar/90Zzyjf1QlkvPWGgXV813y
	 VJUWOvKlxNoraLzNhmrY2DZi2nX0Nwq4vCk2KvL/xxFilmk8fnzx5wEpkAVj3zQjLExLx
	 iN1YGVtEgsawBlsni0fRi1Lu6utVDmP7HcNMm5AeLDPb7o1kvORluWyhM0QZhJgzdvd7t
	 ExDa0bKeTySeDncGtOo01weraHM4FPKKW3TKJ27IWkbjZ2I5k2TbM0aoijzzKKPoEQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=c127.dev;
	spf=pass smtp.mailfrom=c127.dev;
	dkim=pass header.d=c127.dev header.i=@c127.dev header.a=rsa-sha256 header.s=purelymail1 header.b=W2zipdp9;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=VhgFgnLS;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3E4D606A321
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 17:47:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3E4D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=c127.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=c127.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=c127.dev header.i=@c127.dev header.a=rsa-sha256 header.s=purelymail1 header.b=W2zipdp9;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=VhgFgnLS
DKIM-Signature: a=rsa-sha256; b=W2zipdp9e2JOS6AJangtaURy/bXOqOeD9UUvBzthGN+Yar9Ob4+ArbO56BcNtf6uasXbLkmIkDH2RJJtFzG+CK3+Ei9B410dYJrjpoFYOHcVjLAPi64nSNKO8eWCYO+13isz3MK+MN0C7ihivi+tageHQLyoK5yjQYxBcdw+1R42fogIlAY3iRzaDY3KtrGj/kSMhX93FwBoNfxPKBih3Gy4xJLAjumsWlqoYin0ySbya935J9U82AvNMOMBEuvLGRncyLpm6fY54bN2edbC8s/nWfzlKmAOVqaoko3879ajPTtqwf33TSMp9ZgmRTlZ7uFolQxS1R0S8/1VJaLM6g==; s=purelymail1; d=c127.dev; v=1; bh=8iQv9LqUHNOdB3HQwb/c4ZDWGxhzYfKNqouUwJWMiuM=; h=Received:From:To:Subject:Date:Message-ID;
DKIM-Signature: a=rsa-sha256; b=VhgFgnLSJSr6Xr0aXW4Sg5czWsd8+k/g2RpGgLzqMOzGMHGyjTShZwRN1+9fehIN+5gpm8f0zSzVeOF5vBy7jkQP9UQCNntsRmEQa0fjD82IzqE4R+ElsHZfmqJZG1BnmL3Xi3BoMj2RcstiH0WNSrAO62zPdoDQ/2ImFDEKV74VZuTWZjFpw80/gZGqbJWyBK8vMRzlLr15mJF2tnfLXvXj9I+HNdbze8xADqyNqFuDK01DrzAI28dG+7kOjbDEs+wIZJX56WCkyR7f+sEUTCk1YxP0zzWv6m6TSWJ4iGOZdyNVjmNW0KGNq+jowYY/pLyXcCbvvANVnedr+bhA8Q==; s=purelymail1; d=purelymail.com; v=1; bh=8iQv9LqUHNOdB3HQwb/c4ZDWGxhzYfKNqouUwJWMiuM=; h=Feedback-ID:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 1017243:43747:null:purelymail
X-Pm-Original-To: netdev@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 194611009;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Sun, 06 Dec 2026 17:46:58 +0000 (UTC)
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
Subject: Re: [PATCH net-next 3/3] net: stmmac: motorcomm: mask the MSI vector during NAPI
Date: Sun,  6 Dec 2026 12:46:50 -0500
Message-ID: <20261206174651.210536-2-contact@c127.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179650307775.3148.9488581232461008381@kernel.org>
References: <20261204203130.287919-4-contact@c127.dev> <179650307775.3148.9488581232461008381@kernel.org>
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

> Can small-packet TX regress on single-MSI systems?

No. With a single MSI, 64-byte UDP TX was 71.9-78.9 kpps before and
76.4-78.9 kpps with the series (5 interleaved runs). v2 adds the row to
the single-MSI table and keeps INT_MODERATION at 0 with a single MSI.

> Does the vector mask depend on the IRQ core replaying an interrupt
> that arrives while the vector is disabled?
[...]
> This is related to the stmmac_tx_timer() comment above, but the
> outcome is worse. Can TIE end up cleared for good once the vector mask
> is in use?

Both fixed in v2, see my reply to 2/3.

> Does this cover every NAPI scheduler that masks the DMA channel
> interrupt?

Only stmmac_tx_timer() and the shared interrupt mask the DMA channel
interrupt when they schedule NAPI. The shared interrupt never uses the
vector mask.

> Could this account for the remaining "TX poll gaps per run ... 14-298"
> in the after column?

> With MULTI_MSI_EN and NAPI_MASK_MSI_VEC both set, could stmmac_tx_timer()
> call stmmac_napi_mask_irq(priv, chan, DMA_DIR_TX) instead?

No. With stmmac_tx_timer() using the vector mask, the gaps per run were
8-291, and 7-291 with the DMA mask (5 interleaved runs each). 64-byte
UDP TX and ping did not change. v2 keeps the DMA mask in
stmmac_tx_timer() and leaves TIE alone while the TX vector is masked.

Best regards,
Johan
