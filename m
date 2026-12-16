Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797403051;
	b=u2DC2JSWKtNz5pvwtEy3VsggAZs/DF4Ygd543H6KeOOrRwtmtjPVsnDiuo7Iz2btCLL9
	 xe4MB3OUVW2ixmR9zyMJJspdxVYVqacyZKZvl0vYjYHO2dhx0KvcY0N7a8Hp1rjH1Omto
	 upZkb73EPc9HIdQh7yhR28M7h3AsXK5QV1FvOLLDxJMSuo5SJAakwtFyA4fvryiPfhC9r
	 RoxMhXIFbCJ4LsS2DxcgnRKqrp8Yasr54P2/DEVEsNkQ2OqvxXq8aUu+7/bcDylpZLXBH
	 q3zIjG/uxg0E8HW+p/c9BD7LiBAkOCJmMNqIOp0t+ZqibETjpH9NSgvMPqFK8VrMWrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797403051;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=RNyjxGns9ZmUoUrg/d5cgwY55c4oB4TvifHPRimKK0A=;
	b=STHSDp1S9+yFnqTKivbdACNCHt/AY9O2BYKGrRyAG/Q2y+8adyxsJsJN/xP1kKKnfUAe
	 2PRegEjAM2WlSrOqEVW8zb+mx+OAIkwXJHJdq3sAvn/D3kXbFSObxByLfk6OeeStkO+w+
	 PEYTBc9PD9rF3buEROvCEEsfwKdBdLNBRauAZELunrUKJg6BICe6sFafS0ObBBfyO63wT
	 VlTfVdhiShd3OSHn2xG7cXGLQw0jnPtaw7CmJh7DHB/dUcjUz/VIyuZQ0q+wXvelFw/ZU
	 V+n6Q005frrE6g9byS4996Nf3IXf52A3FCKQtXMjU4xrJXPL1ruKYOir8Nrbehhmpng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bKdR8n17;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D887606A687
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 06:37:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bKdR8n17
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C65991F0156E;
	Wed, 16 Dec 2026 06:37:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797403051;
	bh=RNyjxGns9ZmUoUrg/d5cgwY55c4oB4TvifHPRimKK0A=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=bKdR8n17IeNm/crSmUE8sB5m1kT5yQHVdEg7nLJ1yQA7v5TTABTnL9luTgulJbWy4
	 uavS/ll+z5kC6TXJ0lcymfOtKfKBd68Hz4j9aX7/O+duf8+Zr49NrRAQp1dz/x1QjF
	 WIUZB3SDCXb0DNAL983+tIIBuEYEOEEyzeF9NmT4xBVNYcHOFxgmYWo5d3FPkT6qlk
	 PKq75DcJA6S28wPuHyOF7UfSRX990hQljngf34C6XkPdT32xiuPIx4BE2Dt4LQoxlB
	 pnbW04Vo5Ne0TE+vi11WF7MzTOwEgbLGhCFtE7Hgfri5J2tHvXMeXrFA0pQpxhKQyb
	 UMHhyucmF6iwQ==
Subject: Re: [PATCH net-next v11 12/14] net: ethernet: cortina: Account RX
 buffer size in truesize
From: netdev-bot+sashiko@kernel.org
To: linusw@kernel.org
Cc: ulli.kroll@googlemail.com, willemb@google.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 mirq-linux@rere.qmqm.pl, mhun512@gmail.com, edumazet@kernel.org,
 netdev@vger.kernel.org
Date: Wed, 16 Dec 2026 06:37:30 +0000
Message-ID: <179740305033.3136.4780570006689932754@kernel.org>
In-Reply-To: <20261213-gemini-ethernet-fixes-3-v11-12-ecc01681f695@kernel.org>
References: <20261213-gemini-ethernet-fixes-3-v11-12-ecc01681f695@kernel.org>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] This commit fixes a long-standing skb->truesize under-accounting
  bug in gmac_rx() (drivers/net/ethernet/cortina/gemini.c), but it has…

--

net: ethernet: cortina: Account RX buffer size in truesize

gmac_rx() used to charge only the received payload length to
skb->truesize for each page fragment it attached. Each fragment pins a
whole free queue DMA buffer, so this change charges the full posted
fragment size instead.

> diff --git a/drivers/net/ethernet/cortina/gemini.c b/drivers/net/ethernet/cortina/gemini.c
> index 42f1355f2cbc8..4162570f8b399 100644
> --- a/drivers/net/ethernet/cortina/gemini.c
> +++ b/drivers/net/ethernet/cortina/gemini.c
> @@ -1917,7 +1917,7 @@ static unsigned int gmac_rx(struct net_device *netdev, unsigned int budget,
>  		skb_fill_page_desc(skb, frag_nr, page, page_offs, frag_len);
>  		skb->len += frag_len;
>  		skb->data_len += frag_len;
> -		skb->truesize += frag_len;
> +		skb->truesize += freeq_frag_len;

[Severity: Low]
The code change looks correct to me. Should the commit also carry a
Fixes: tag, though?

The removed line came in with the driver itself:

  4d5ae32f5e1e ("net: ethernet: Add a driver for Gemini gigabit ethernet")

Since then, each attached fragment has been charged only its payload
length, while it pins a buffer of 1 << geth->freeq_frag_order bytes
(2048 by default). A short frame was charged about 62 bytes for a
2 KiB buffer.

The commit message describes this as a fix:

  The issue was found by reviewing the RX fragment accounting.

But nothing in it points stable trees at the change. Would it make sense
to add:

  Fixes: 4d5ae32f5e1e ("net: ethernet: Add a driver for Gemini gigabit ethernet")

>  		frag_nr++;
>  
>  		if (!(word3.bits32 & EOF_BIT))

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213-gemini-ethernet-fixes-3-v11-0-ecc01681f695%40kernel.org
