Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797112085;
	b=d7EhCcotscXXvOH++jv7J7k1hO+2uzufDx/mqcHV/UsdEhGzxawuCFGZjSugIaa1W4hY
	 3wmSr020o6pqD/1CXSLwoSHJy32GBAad/HZHSzfKxs0V9OJOE5fK7zYPe2gW9xp3e0N7H
	 hZChXlBDskhUN3G9NyyV5kxZxIOtm+pLQFOzNYnHbES1MA7FmsywxopNRUWkgCd+JJWXU
	 gDq8DOkx7GGMB+d1A1Cs81ZfisJ9UhGwVCZyJnJOs1+u/YbLDGEFoXY5aGN3AE3ylR2wa
	 fszGIOvMITfa9xLrVOCYNqOsl7XTqM1TUKFuf2tdipLP9q9EHztpxJiI09XmqjfOe7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797112085;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=JtdZubCJHsgZTNMw4LnUAjN3S4OxH+k4EV6UTFO6ETs=;
	b=GBEIHN4DVvfmVr6LJUyfIDjtCu3Tgv053MsfcroqelRfzVlvj1SpfilKIF1UYCpcB9oV
	 mh0xVIOeWzSog/oCl2jhKgYpPPsOONT+4hgLIJlMADGdQJz+3LMNmZMOjqJKVDn9pVbXc
	 RzMIYI1r+vClZAqg6pxUwkrVMQ8X4ST7W7/jLW63eQAMnvFSmD8ZdtYCFDpzySJ5Co38F
	 ywzCROaoLzE3YoNMTCX42/mq9fHfwS9S6s+TDtFLGY+xcE5wtcQ6J1vzX0Kmo0SSQRL4H
	 dBGTcQPn6gyXjKw3VtJVCdBdOLjUEBUlGuNuIcmESbz8bJZzg1D3oVcLbGCN5hPqsMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oe7Pi8ua;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 124BD606A32E
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 21:48:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oe7Pi8ua
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7ABA31F00936;
	Sat, 12 Dec 2026 21:48:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797112084;
	bh=JtdZubCJHsgZTNMw4LnUAjN3S4OxH+k4EV6UTFO6ETs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Oe7Pi8uaNc5W6rcV3YZL2EcMi44+bj4wkD9ltffXC6vzu1rI93tFpDw2F/j4mJDuL
	 T+mQZ2pslbxrrfW20hzP2wZPS3h9V6EuP72vWi3cEfYi4qPoR+D6IvtR3R9GTdohME
	 QMdEa1ZMkfvAEH/D6jhBRlUIhXbZMd1OMq4MjUZXHiapdn75xGyOQaQq5A/kIKw7WS
	 6Y6DOWgWReSqMjekeGpB5vGI9KZJgbLhLnJBZfrufUlaNow/cUMdbISX2krOGxiz0p
	 FUT+u/M8D64JmXWCW9rpgVfsOxg516R3Gj3qS5FbGpOjdS0AleNx7sMtsVfOW4GU1w
	 3RBDGN+xsapsw==
Subject: Re: [PATCH net-next v7 3/6] net: dsa: motorcomm: Derive port
 isolation masks on the fly
From: netdev-bot+sashiko@kernel.org
To: mmyangfl@gmail.com
Cc: netdev@vger.kernel.org, andrew@lunn.ch, olteanv@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com
Date: Sat, 12 Dec 2026 21:48:04 +0000
Message-ID: <179711208404.3136.16598057039256481600@kernel.org>
In-Reply-To: <20261211213729.1433287-4-mmyangfl@gmail.com>
References: <20261211213729.1433287-4-mmyangfl@gmail.com>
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

- [Low] This patch changes the value written to the upper half of the
  32-bit YT921X_PORTn_ISOLATION register for bridged ports.

--

net: dsa: motorcomm: Derive port isolation masks on the fly

This commit removes the cached per-port hairpin and isolated flags. In
their place are helpers that work out the PORTn_ISOLATION masks from the
bridge port flags each time they are needed. Bridge join and bridge flag
changes now call yt921x_isolation_refresh(), which computes the masks
into a u16 array and writes them to the registers.

> diff --git a/drivers/net/dsa/motorcomm/chip.c b/drivers/net/dsa/motorcomm/chip.c
> index 6e57c9262c681..f2de7ef857290 100644
> --- a/drivers/net/dsa/motorcomm/chip.c
> +++ b/drivers/net/dsa/motorcomm/chip.c
> @@ -1322,39 +1322,120 @@ static int yt921x_isolate(struct yt921x_priv *priv, int port)
>  /* Make sure to include the CPU port in ports_mask, or your bridge will
>   * not have it.
>   */
> -static int yt921x_bridge(struct yt921x_priv *priv, u16 ports_mask)
> +static void
> +yt921x_isolation_calc_bridge(struct yt921x_priv *priv, u16 ports_mask,
> +			     u16 *isolation_masks)
>  {

[ ... ]

>  	/* Block from non-cpu bridge ports ... */
> -	for_each_set_bit(port, &targets_mask, YT921X_PORT_NUM) {
> -		struct yt921x_port *pp = &priv->ports[port];
> +	dsa_switch_for_each_user_port(dp, ds) {
> +		int port = dp->index;
> +
> +		if (!(ports_mask & BIT(port)))
> +			continue;
>  
>  		/* to non-bridge ports */
>  		ctrl = ~ports_mask;
>  		/* to isolated ports when isolated */
> -		if (pp->isolated)
> +		if (isolated_mask & BIT(port))
>  			ctrl |= isolated_mask;
>  		/* to itself when non-hairpin */
> -		if (!pp->hairpin)
> +		if (!(hairpin_mask & BIT(port)))
>  			ctrl |= BIT(port);
>  		else
>  			ctrl &= ~BIT(port);
>  
> +		isolation_masks[port] = ctrl;

[Severity: Low]
Is it intended that this changes what gets written to the upper half of
YT921X_PORTn_ISOLATION(port)?

ctrl is a u32, so ~ports_mask sets bits 16-31. The old yt921x_bridge()
wrote that value to the register as is.

Here it is stored in the u16 isolation_masks[] array, which truncates it.
yt921x_isolation_commit() then writes the zero-extended value. As a
result, bits 16-31 are now written as 0 on every bridge join and on every
BR_HAIRPIN_MODE or BR_ISOLATED change:

yt921x_dsa_port_bridge_join()->yt921x_bridge_join()->yt921x_isolation_refresh()
yt921x_bridge_flags()->yt921x_isolation_refresh()

The standalone branch in yt921x_isolation_calc() truncates in the same
way:

    isolation_masks[port] = ~(BIT(port) | cpu_ports_mask);

The unchanged writers still set the upper bits. yt921x_userport_standalone()
writes the full u32:

    ctrl = ~(dsa_cpu_ports(ds) | BIT(port));
    res = yt921x_reg_write(priv, YT921X_PORTn_ISOLATION(port), ctrl);

The CPU port setup writes ~(u32)0.

So the same logical state is stored as either 0xffffxxxx or 0x0000xxxx,
depending on which path wrote the register last.

Bits 0-15 are the same as before, so blocking between ports 0-10 does not
change. Nothing seems to read the upper bits back either: yt921x_isolate()
uses yt921x_reg_set_bits(), and the later users of
yt921x_isolation_calc_port() only test bits below YT921X_PORT_NUM.

The truncation is still there at the end of the series, in
yt921x_isolation_calc_bridge(), yt921x_isolation_calc(),
yt921x_isolation_calc_port() and yt921x_isolation_refresh().

Could isolation_masks[] be made u32 in these helpers so every writer uses
the same register encoding?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211213729.1433287-1-mmyangfl%40gmail.com
