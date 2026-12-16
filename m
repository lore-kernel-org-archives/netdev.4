Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435951;
	b=IbQqbPdIJ+6nR+BRkszO3NncNTG9J5u/0+uwk1a2Lg1crwJulrq6lJ7HyB1TQ5SpSec2
	 vbJSFRI5r2qao5yBTtAEb371GJm/5tBM5VlcvTfz8EyCREXzE97I9Q7lzmMQZpyW980H+
	 XEatJsDSrWlQT+JFzxCJ2jGS2qajLMu27xdeB0Z6k9SvClhFhs2QZheX+5dmB2wB1nL8P
	 YQDRs3moD+zTCYfMcK/oTvW4DNFaHQHFKoGiSlEniIaNnVRAU4e7Kn284c5548I6vyVCm
	 bQOiLRICMM5qkr59cQeYXQNj6j0WhUCkASCOmeYyzBDp8GZ08cFIgvzcD9YU8HufLhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435951;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=dGlsLXMPsYBqek8TTAaI7qIdT6zlYF7sXpzaJaRxjII=;
	b=RVlN8GRsjTAiQ9ZjepF1oZ21X9d6HsTXFKQ9kRvCbsuIq0B9eBKtmrczTtIwEmN4V+QA
	 Z1QaeFL+7dKkcl/KW1oNjoDV6D52IvGfO5snt7rfcRT4zY+CGAmXezwVSU0WtijTtlGAs
	 30OdzXcgCYgRTH2ykO8tCaHlJI2wPaJhml5FdmN/pYKVf4QgA84XE37FTK/J2hVHnURLQ
	 sHV4PmjF1Nv6PD04S5bLetsp3c9uTDx/XY78jvjq6fzgj2tu15s2fy7qasFRnv/sqBY+6
	 RplXvHYzDViRLY0dmCHNsNqnuCYsC+L8sV4ElZAbip+D9bxl0X7lCKVOYyucS0DT+cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fcyz3y4K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFEE4606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 15:45:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fcyz3y4K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 298281F01566;
	Wed, 16 Dec 2026 15:45:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797435951;
	bh=dGlsLXMPsYBqek8TTAaI7qIdT6zlYF7sXpzaJaRxjII=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Fcyz3y4KVYduKBwUlKNsM5vwdQT+mz0/7pVnlAAzgEJ6R1/OHCFlgoHgc74T3p5o6
	 oWkSUJICv4ppKmEAF6vZ2kccla9mHyVo1e5w8K5IKdWWKQ2GB0nulHtG+9HJKri8yE
	 x6NSx9nfU4OgBtKUfnY6T8WNOiWkXrZpb8yaYWtN9Zh6Vh4BGmV6U86UAreBRSyLab
	 s6TGDOfvpuqY59lEuMzRVIZpRPY4vNFtnBwhQPZZy60EnLFnUHq0/cXkJQmz3VF8Io
	 vcSMYwDAcsA72vrqRXd1sb3HZuP9o6X8tIWaQ0xJRZxxedO12R36bHs0c4hxA5vyJw
	 mzCUPzis6EP7A==
Subject: Re: [PATCH net-next v8 2/6] net: dsa: motorcomm: Treat the whole LAG
 as a hairpin unit
From: netdev-bot+sashiko@kernel.org
To: mmyangfl@gmail.com
Cc: netdev@vger.kernel.org, andrew@lunn.ch, olteanv@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com
Date: Wed, 16 Dec 2026 15:45:50 +0000
Message-ID: <179743595072.3136.3291493616057795020@kernel.org>
In-Reply-To: <20261213094446.1963274-3-mmyangfl@gmail.com>
References: <20261213094446.1963274-3-mmyangfl@gmail.com>
X-sashiko-severity: High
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] net: dsa: motorcomm: NULL dereference of dp in yt921x_bridge()

--

> diff --git a/drivers/net/dsa/motorcomm/chip.c b/drivers/net/dsa/motorcomm/chip.c
> --- a/drivers/net/dsa/motorcomm/chip.c
> +++ b/drivers/net/dsa/motorcomm/chip.c
> @@ -1338,20 +1353,23 @@ static int yt921x_bridge(struct yt921x_priv *priv, u16 ports_mask)
>  			isolated_mask |= BIT(port);
>  	}
>  
> +	dp = dsa_to_port(ds, port);
> +
>  	/* Block from non-cpu bridge ports ... */
>  	for_each_set_bit(port, &targets_mask, YT921X_PORT_NUM) {
>  		struct yt921x_port *pp = &priv->ports[port];
> +		u32 lag_mask;
> +
> +		lag_mask = dp->lag ? dsa_lag_ports(ds, dp->lag) : BIT(port);
>  
>  		/* to non-bridge ports */
>  		ctrl = ~ports_mask;
>  		/* to isolated ports when isolated */
>  		if (pp->isolated)
>  			ctrl |= isolated_mask;
> -		/* to itself when non-hairpin */
> +		/* to itself (or LAG members) when non-hairpin */
>  		if (!pp->hairpin)
> -			ctrl |= BIT(port);
> -		else
> -			ctrl &= ~BIT(port);
> +			ctrl |= lag_mask;
>  
>  		res = yt921x_reg_write(priv, YT921X_PORTn_ISOLATION(port),
>  				       ctrl);

[Severity: High]
dp is looked up once, after the first for_each_set_bit() loop has
finished. At that point port has run past the last set bit and equals
YT921X_PORT_NUM. No dsa_port has that index, so dsa_to_port(ds, port)
returns NULL.

The second loop never reassigns dp, yet it reads dp->lag on every
iteration to compute lag_mask. So the first user port that joins a
bridge oopses with a NULL pointer dereference. That covers
yt921x_bridge_join() -> yt921x_bridge(). Toggling BR_HAIRPIN_MODE or
BR_ISOLATED on a bridged port hits it too, via yt921x_bridge_flags()
-> yt921x_bridge(). No special setup is needed; any non-empty
targets_mask triggers it.

Even if dp were non-NULL here, it would be a single port reused for
all targets. lag_mask has to be derived from each target port's own
dp->lag.

Shouldn't the dsa_to_port(ds, port) lookup move inside the second
loop, right before lag_mask is computed?

I see that a later patch in this series reworks this into
yt921x_isolation_calc_bridge() using
dsa_switch_for_each_user_port(), which makes the problem go away.
But this patch breaks bisection in the middle of the series. It also
carries a Fixes: tag, so it may be backported to stable on its own.
Please fix it in this patch.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213094446.1963274-1-mmyangfl%40gmail.com
