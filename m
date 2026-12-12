Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797112087;
	b=rSOBBKwV/+rm1NX1HIjCQWCVIZB1gEqt118z3Jk6y8aq4lU4xmRaghVUHGxLxIhsBG3Y
	 qNEsUDZ9XUoxBlnGeCkwAiolciGw7J9z3GDMSQHYajV832tUWMmFFlBxWA+CrpLJFf9vV
	 RUZ58YKgg/05ky63GWxMe4s/PEhHKQeCRf3KaTEXdHeis2GdvKDfoa//ckV1TUjME9WFC
	 ttK8RZhcUBTPkJIN9oZ0pPVL6hP42ewFTYe8jW4nP7KbsTaV1AUG0KVP5KULlFJTAsY3x
	 dEcoU1/+nOwM9DIUND9n32Kw/43zZ0F+knoQcCc5RZk6DDFlWjwJCLK7D7effG9R8Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797112087;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=j37dJ19x/GRHxdrYWgbX3VQnK7PBh7xemJWnp+zwGIA=;
	b=kUgxobe7juTRNQeFIsMWscJPzlV/WKl92VKXAcB2abAjS5CCAX8AbC149F3bYYwHMpar
	 r4O2yv+xKGTNm99LV37FF7R3unRbxDJLn/IeqZUln23tUzkdhtj9n1RuWnK2Z/RG7lVR2
	 pa6rsSyOju0GxhFH4nazZuO0sfuidohOHp1MVX1db/vSpLT2NgceyYnRCYmYSmhx/MyxO
	 gq0F8s+9Fp8SdgHnSBSvE9IkBCHTBx4YdlQUQWL01Ca8s81ZHsTRnyY/yW1XiXsAHHLWr
	 J2m+r8awLyn4JcqoVgnY4vvjZJCoqLIhBoUYko/1RG2GC4Uo3gXBo6TaJZr3hXVGHVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EGEHmltD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D983606A327
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 21:48:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EGEHmltD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D7981F01565;
	Sat, 12 Dec 2026 21:48:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797112087;
	bh=j37dJ19x/GRHxdrYWgbX3VQnK7PBh7xemJWnp+zwGIA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=EGEHmltDrQiABqbjZF04NEjs8OqaSXUnQIJDPaPh2G41dTOOIFJeZE907QBYa10Pp
	 apg4jpq+pS2Inwn5HBzuk86G8ySoyvDd6ThR/PG53ERJ+SJXi7hrJnGKN+4S9Ss6bO
	 1pcQ3Fzmc5LdUGMhZgXkl8e6j1NzwLBNvGs4wBaHX62eqjEf91DU4Oeioqo2HUQ4Ko
	 hfmpkcq+oVEQYlexkalo9ZSXGIfyJqBMAiqlTXt0jOiUldAx38oLiBETQ0d6AETg4x
	 nRQ0gT/RMcI0zoX/PzVtyw7HWKrDuN7MbRz/4+2ssUoGOPH7GiMRG1+oL2S0sEXZcn
	 QWQmVU35HB46A==
Subject: Re: [PATCH net-next v7 5/6] net: dsa: motorcomm: Treat the whole LAG
 as a hairpin unit
From: netdev-bot+sashiko@kernel.org
To: mmyangfl@gmail.com
Cc: netdev@vger.kernel.org, andrew@lunn.ch, olteanv@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com
Date: Sat, 12 Dec 2026 21:48:06 +0000
Message-ID: <179711208613.3136.7704404659260623932@kernel.org>
In-Reply-To: <20261211213729.1433287-6-mmyangfl@gmail.com>
References: <20261211213729.1433287-6-mmyangfl@gmail.com>
X-sashiko-severity: Medium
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In yt921x_isolation_calc_bridge(), hairpin overrides port
  isolation, but the software bridge gives isolation priority.
- [Medium] net: dsa: motorcomm: hairpin else branch overrides BR_ISOLATED
  on LAGs
- [Low] The Fixes: tag blames 186623f4aa72 ("net: dsa: yt921x: Add
  support for Motorcomm YT921x"), but that commit never offloaded a LAG.
- [Low] This patch carries a Fixes: tag but only changes
  yt921x_isolation_calc_bridge() and its hairpin_mask local.

--

net: dsa: motorcomm: Treat the whole LAG as a hairpin unit

This patch changes yt921x_isolation_calc_bridge() so the hairpin decision
covers every local member of a LAG instead of just the ingress port. With
hairpin off, all LAG peers are blocked. With hairpin on, all of them are
unblocked.

> The bridge port of a LAG member is the whole LAG, so with hairpin off a
> frame must not loop back through any member of the group.
>
> Fixes: 186623f4aa72 ("net: dsa: yt921x: Add support for Motorcomm YT921x")

[Severity: Low]
Is this the right commit for the Fixes: tag?

At 186623f4aa72 the driver had no .port_lag_join or .port_lag_leave, so
dsa_switch_lag_join() returned -EOPNOTSUPP:

net/dsa/switch.c:dsa_switch_lag_join() {
	if (info->dp->ds == ds && ds->ops->port_lag_join)
		return ds->ops->port_lag_join(...);
	...
	return -EOPNOTSUPP;
}

dsa_port_lag_join() then calls dsa_port_lag_destroy(). That leaves dp->lag
NULL, and the members run as a software LAG. In that setup the hardware
never forwards between LAG members as one group, so the loop back case
described here can't happen.

The hardware LAG grouping (ds->num_lag_ids, yt921x_dsa_port_lag_join())
arrived in:

0b42aeb46873 ("net: dsa: yt921x: Add LAG offloading support")

Should the tag point at that commit instead? As written, stable tooling
would queue this for trees that have the driver but not LAG offload, and
there the patch does nothing.

> diff --git a/drivers/net/dsa/motorcomm/chip.c b/drivers/net/dsa/motorcomm/chip.c
> index ed4dd55ef74c6..c92051c2717f4 100644
> --- a/drivers/net/dsa/motorcomm/chip.c
> +++ b/drivers/net/dsa/motorcomm/chip.c
> @@ -1351,21 +1351,29 @@ yt921x_isolation_calc_bridge(struct yt921x_priv *priv, u16 ports_mask,

[Severity: Low]
This patch has a Fixes: tag, but yt921x_isolation_calc_bridge() and its
hairpin_mask local don't exist at the base of this series. They come from
the earlier patch "net: dsa: motorcomm: Derive port isolation masks on the
fly", which has no Fixes: tag.

Before that refactor, yt921x_bridge() computed the per-port mask from the
cached pp->hairpin:

		if (!pp->hairpin)
			ctrl |= BIT(port);
		else
			ctrl &= ~BIT(port);

Can this fix be backported on its own? It looks like it would need the
refactor as well, or a rewrite against the pp->hairpin code. Should the
commit message mention that dependency?

>  
>  	/* Block from non-cpu bridge ports ... */
>  	dsa_switch_for_each_user_port(dp, ds) {
> +		struct dsa_port *other_dp;
>  		int port = dp->index;
> +		u32 lag_mask;
>  
>  		if (!(ports_mask & BIT(port)))
>  			continue;
>  
> +		lag_mask = BIT(port);
> +		if (dp->lag)
> +			dsa_lag_foreach_port(other_dp, ds->dst, dp->lag)
> +				if (other_dp->ds == ds)
> +					lag_mask |= BIT(other_dp->index);
> +
>  		/* to non-bridge ports */
>  		ctrl = ~ports_mask;
>  		/* to isolated ports when isolated */
>  		if (isolated_mask & BIT(port))
>  			ctrl |= isolated_mask;
> -		/* to itself when non-hairpin */
> +		/* to itself (or LAG members) when non-hairpin */
>  		if (!(hairpin_mask & BIT(port)))
> -			ctrl |= BIT(port);
> +			ctrl |= lag_mask;
>  		else
> -			ctrl &= ~BIT(port);
> +			ctrl &= ~lag_mask;

[Severity: Medium]
With hairpin on, can this else branch ever do anything useful now?

ctrl starts out as ~ports_mask, so every bridged port, including all
bridged LAG members, already has its block bit clear. The only bits
that ctrl &= ~lag_mask can actually clear are bits that were set by
ctrl |= isolated_mask, or bits set by ~ports_mask itself.

The first case lets hairpin override BR_ISOLATED for the whole LAG.
Every member resolves to the bond through dsa_port_to_bridge_port(),
so isolated_mask and hairpin_mask both contain all members. The
software bridge gives isolation precedence: should_deliver() still
requires !br_skb_isolated(p, skb) when BR_HAIRPIN_MODE is set, so a
frame from an isolated bond is never sent back into it. The isolation
mask written for member A would now allow A->B in hardware.

The second case happens because lag_mask is not limited to ports_mask.
The loop picks up every same-switch port with dp->lag set, whether or
not that port is currently in this bridge. A member can be outside
ports_mask while bond members leave the bridge one at a time. It can
also happen if dsa_port_change_conduit() calls dsa_port_bridge_leave()
and the rejoin fails while dp->lag stays set. In either case the
hairpin branch clears the ~ports_mask block for that port, and the
switch can forward from the bridge into a port that is not bridged.

Could the else branch simply be dropped, since ~ports_mask already
allows forwarding to bridged LAG peers? If this hardware needs the
self bit cleared explicitly, could the clearing at least be limited to
lag_mask & ports_mask and skipped when the port is isolated?

[Severity: Medium]
Does this let hairpin override port isolation for the other LAG members?

For an isolated bridge port, ctrl |= isolated_mask first blocks every
isolated port. If BR_HAIRPIN_MODE is also set, ctrl &= ~lag_mask then
clears those bits again. That now applies to every local LAG member, not
just the ingress port.

dsa_port_to_bridge_port() returns dp->lag->dev for all members, so they
all share the bond's BR_ISOLATED and BR_HAIRPIN_MODE flags. That means
isolated_mask and hairpin_mask both contain every member.

In the software bridge, isolation wins over hairpin:

net/bridge/br_forward.c:should_deliver() {
	return (test_bit(BR_HAIRPIN_MODE_BIT, &p->flags) || skb->dev != p->dev) &&
		... &&
		!br_skb_isolated(p, skb);
}

net/bridge/br_private.h:br_skb_isolated() {
	return BR_INPUT_SKB_CB(skb)->src_port_isolated &&
	       (to->flags & BR_ISOLATED);
}

So with "bridge link set dev bondX isolated on hairpin on", the software
bridge drops frames that would loop back into the bond.

Before this patch, isolated_mask still blocked LAG peer B for ingress
member A. After it, ctrl &= ~lag_mask unblocks B, so the hardware forwards
A->B where the software bridge would drop the frame.

The single-port self-bit override was already there, but this patch
extends it to the whole LAG. Should the hairpin clearing be skipped when
the port is isolated?

>  
>  		isolation_masks[port] = ctrl;
>  	}

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211213729.1433287-1-mmyangfl%40gmail.com
