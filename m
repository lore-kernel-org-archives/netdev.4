Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.103
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797362392;
	b=1I5tH0qInzM/k7pHUg2YnQNPl4Z0/y7lCjEUPOeZ1CDIDh+hQZErx1omcd6tJho7z/kS
	 Ed9Ct9/49IayZGuGkBZbsSESHNMQVoUf+1lydtEJNweOJ9dDkjCXQ9eWSzT7LeWe0hDd8
	 pPE8q8PwUfXKzYaGLq7FgND+n27s2nkkZzjpDb3YKdIor1IMdCLn0D1U/Fcu59/j6NSvg
	 0TtOKUvIUwUi5bbUtTAVdgj6axrz/rBZ+96kGHWRUiHyqo780LaU7ua4MO7ukAAW5jHeY
	 7f2Oy79MzIJMxNVpvzL9zKvS4yB+haVDyOoZcs9v3NlgtOEdMFDFarojMV7C95F19Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797362392;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=GXX99WXrdn94q/9ie4V8FVffkV8v9pTEjFjed+HDJVI=;
	b=cNNWe7HcpU+P7R8gbwc0Qp7k/7w03G+xSWmj8jciXhIMQjCVY+HXz7S2IsV13l0Bg+je
	 1pOuyIdlNPAOiNlXo4ISQ4XkrYHZMty13NUlLChp5VSUs3qofHfWag6BO+LdKwZrgo2wj
	 l13YWD1ybjG2xE2GjJyJtLU0UUuS0FpClww/4r1f75ehbGt9FQ17ilr4fzGkxQ7trqVKQ
	 PHmdnDdSGQ1MJ2GL1avhwvFWYidlezNdZTbIGKISORhyOSIPBr8vL1EoTxProCnN2gpY/
	 bZlcNwyMck08DEKP0Kh8KHix9ETn8FCVW3b0ZiFn5Piv2IO+cl0rnIV4mRZcn2cvTVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=KWs3lGnQ;
	arc=none smtp.remote-ip=185.70.43.103
Received: from mail-43103.protonmail.ch (mail-43103.protonmail.ch [185.70.43.103])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 592C7606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 19:19:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 592C7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=KWs3lGnQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797362389; x=1797621589;
	bh=GXX99WXrdn94q/9ie4V8FVffkV8v9pTEjFjed+HDJVI=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=KWs3lGnQfhLpvGyt5aevVkxkd1INXO3bVLekidc5XIc1v/e6Cw8qcKaWrpaD/E8Ug
	 nzVgKgmpIezbjJ6/jLEzLiEBGcybAzo8iRruI9i2XPx6mtkddTzJt7zQfkkKP4lU0p
	 KSw1nGxxFan/o0NsNqhKZkDiweB+mU/lPCxpa3ItB/R2XEN24bSBX5/+QjAr7wvhQP
	 bxentEfDTd3GGvOazGhtAAlOAA2qfZUCkdKddT0Fgo0+3QnH3DBKSvemEzrh3vEVBK
	 isx0tJSP3PGLVpB3J1gyzsNOEtcpkdwkEokjc6Rft5fJhXfMDbeMGPLMrR88KQtJZn
	 FZpF3RANHoD2g==
Date: Tue, 15 Dec 2026 19:19:37 +0000
To: "swing.chen" <swing.chen@ugreen.com>
From: Richard DeFrese <richard.defrese@proton.me>
Cc: netdev@vger.kernel.org, Hanson Wang <hanson.wang@ugreen.com>, Heiner Kallweit <hkallweit1@gmail.com>, nic_swsd@realtek.com, Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Vlad Banea <montrealtango@gmail.com>
Subject: Re: [PATCH net v2] r8169: order TX completion reads after observing cur_tx
Message-ID: <20261215191921.3253298-1-richard.defrese@proton.me>
In-Reply-To: <20261215054141.1102872-1-swing.chen@ugreen.com>
References: <20261215054141.1102872-1-swing.chen@ugreen.com>
Feedback-ID: 216883557:user:proton
X-Pm-Message-ID: 085a492182eab5912f9089c2a29415bba6a6d0c1
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 01:41:41PM +0800, swing.chen wrote:
> Use smp_load_acquire() to read cur_tx in rtl_tx(). This pairs with
> the existing smp_wmb() in rtl8169_start_xmit() and also orders the
> subsequent reads of the skb and BQL state.

This code change is the "rtl_tx() hunk only" variant from my reply to
the RFC: the acquire load in rtl_tx() alone, with rtl8169_start_xmit()
and the BQL accounting unchanged. Only the comment text differs.

On the Orange Pi 5 Plus (RK3588, RTL8125B), Rockchip vendor 6.1
kernel, with the load and settings described in the commit message:
0 of 200 reads stalled with it, against 118 of 200 with the
unmodified driver, interleaved in one boot. These are the runs from
that reply, already quoted in the commit message; I have not rerun
v2 itself, since its code is the same. This covers the TX stall
only; I have never seen the DQL BUG on this board.

As in that reply, an AI coding agent ran the tests and drafted this
mail at my request; I checked both.

Tested-by: Richard DeFrese <richard.defrese@proton.me>

