Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727593;
	b=2dnurGH3EBWt8JnfODoZuHLl0W0Icy2aoeVkJ+TrQ7jkB8l9iP393AhFjLALeKZzu6ny
	 XhQoLHgGKxcnycZEQ2jm0hBlY0eCl9wQI0LgwYrY3t1iPBHpDo9uSLKRLSyk+lk6GWbQK
	 0BP0eFtlmzamcisx9wCJm1AixINQKinheGo1fwH5v7a5rkp2DFSmfbg4GG4GB4etHWfoF
	 KnAYil5Aj8IOKrnxgSL1GihD03qlr06P442xEmow93FLNg1uoNxxRq8K0eb/pwM5UpVJj
	 xn8G/0BIemkyZF2buWvTlmzEnEzlQ2SkN/UDQbL6mgc7s5gvGxhUnQegH3c1GaOwztQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727593;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=HFM/O9d+TgPiWK4dnbOYCLAHG/PN54/DAegNJBoKY3M=;
	b=tLGUOGWdiXG6P1pb2LV2DXDZ62cCQjzCve1gBoOD8t/1OYMgx+TWos/Worn0e4SF7ZK0
	 EQEmGCOBzw9kLEKo7+QennAY9+bGZF7b7ZLWmqwJiHIxm0QscNmkyN+XgGGXQHTAYI6+K
	 abc7fAZhlr71deQWL+ULIaayhQZCNS8VHpGUauVLM8uXYSp4e1leIWPAXIZ2eKIue7ovq
	 Upgaw+L+v+hqGtHUQGvr96K0cmNFc7XMGsHfdKm4u1laqcGCau4ayWYngxmOnaztIeHRv
	 Zha239N0+Fr6TGwVxb4YPUf5iBvSqHiBYCGQtWbegN3P6qPQBORYVkGkmtlqHORxKkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gZ6ZLdrf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB14B606A32F
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 00:46:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gZ6ZLdrf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 07C241F000D9;
	Sun, 20 Dec 2026 00:46:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727592;
	bh=HFM/O9d+TgPiWK4dnbOYCLAHG/PN54/DAegNJBoKY3M=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=gZ6ZLdrffSpJ3Yt5AWBF9mNroxH+zVTLoG0oGUTQLcs4WTsN7Yd+xzk2+eUdj1FxF
	 aH4U/uUh8tNkpmAwIcrK5xIRefQLYoqWTWYvXypQdpzlxs01CNOBDvDhD8eVxmRBQ/
	 5bE1pZUcqMzPjlHiIkMrD+c2iUbb39cwbfV1hiJSUmv4+p6gKE/PuqUQOVvRlwP00Q
	 iafWKFC88O6XCWkcJsH5HXttN/EI/aJpVbXm1JmcTcppDSEG0uhgvysgUhhFQnFS4D
	 5wECZWttxB1EQ0SpVrOurU9DtlMJ29u9OJV16yMsC75UmBJDTXhtbSS78gw9nRw9bu
	 uXUy9qN1s0GYQ==
Subject: Re: [PATCH net-next v9 2/6] net: dsa: motorcomm: Treat the whole LAG
 as a hairpin unit
From: netdev-bot+sashiko@kernel.org
To: mmyangfl@gmail.com
Cc: netdev@vger.kernel.org, andrew@lunn.ch, olteanv@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com
Date: Sun, 20 Dec 2026 00:46:31 +0000
Message-ID: <179772759155.3147.8101386774926306876@kernel.org>
In-Reply-To: <20261217180916.3472398-3-mmyangfl@gmail.com>
References: <20261217180916.3472398-3-mmyangfl@gmail.com>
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

- [Low] The patch silently changes behaviour for ports that are both
  isolated and in hairpin mode, and this applies to plain ports as well…
- [Low] net: dsa: motorcomm: driver-local dsa_lag_ports() collides with
  DSA namespace

--

net: dsa: motorcomm: Treat the whole LAG as a hairpin unit

This patch makes yt921x_bridge() treat all local members of an offloaded
LAG as one unit when hairpin is off. A port can then no longer forward a
frame back out through any member of its own LAG. A new helper,
dsa_lag_ports(), builds the LAG member mask.

> diff --git a/drivers/net/dsa/motorcomm/chip.c b/drivers/net/dsa/motorcomm/chip.c
> index c96512faeca25..409ff5305a935 100644
> --- a/drivers/net/dsa/motorcomm/chip.c
> +++ b/drivers/net/dsa/motorcomm/chip.c

[ ... ]

> @@ -1341,17 +1355,19 @@ static int yt921x_bridge(struct yt921x_priv *priv, u16 ports_mask)
>  	/* Block from non-cpu bridge ports ... */
>  	for_each_set_bit(port, &targets_mask, YT921X_PORT_NUM) {
>  		struct yt921x_port *pp = &priv->ports[port];
> +		struct dsa_port *dp = dsa_to_port(ds, port);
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

[Severity: Low]
Removing the else branch also changes behaviour for ports that are both
isolated and in hairpin mode, including ports that are not in a LAG. Is
that intended?

ctrl starts as ~ports_mask, so the port's own bit is clear. Then, for an
isolated port, isolated_mask sets it again, because isolated_mask
includes the port itself:

	if (pp->isolated)
		ctrl |= isolated_mask;

Before this patch, the else branch cleared BIT(port) again for a hairpin
port. An isolated port with hairpin on could therefore still reflect
frames out of its ingress port.

Now nothing clears that bit. So YT921X_PORTn_ISOLATION for an isolated
hairpin port (or an isolated LAG with hairpin on) blocks egress to the
port itself.

The new result seems to match the software bridge. In
net/bridge/br_forward.c, should_deliver() checks !br_skb_isolated(p, skb),
which blocks delivery between isolated ports even when hairpin is set. So
the code change itself looks correct.

The commit message only describes blocking non-hairpin frames from
looping back through other LAG members. Could it also mention that
isolated plus hairpin forwarding changes for non-LAG ports, to align
with bridge isolation semantics? That would help reviewers and stable
backporters.

The later patch "net: dsa: motorcomm: Derive port isolation masks on the
fly" keeps the same logic in yt921x_isolation_calc_bridge(). It does not
clear the self or LAG bits for hairpin ports either, so this change
remains at the end of the series.

>  
>  		res = yt921x_reg_write(priv, YT921X_PORTn_ISOLATION(port),
>  				       ctrl);

[ ... ]

> @@ -1319,12 +1319,26 @@ static int yt921x_isolate(struct yt921x_priv *priv, int port)
>  	return 0;
>  }
>  
> +static u32
> +dsa_lag_ports(struct dsa_switch *ds, const struct dsa_lag *lag)
> +{
> +	struct dsa_port *dp;
> +	u32 mask = 0;
> +
> +	dsa_lag_foreach_port(dp, ds->dst, lag)
> +		if (dp->ds == ds)
> +			mask |= BIT(dp->index);
> +
> +	return mask;
> +}
> +
>  /* Make sure to include the CPU port in ports_mask, or your bridge will
>   * not have it.
>   */
>  static int yt921x_bridge(struct yt921x_priv *priv, u16 ports_mask)
>  {
>  	unsigned long targets_mask = ports_mask & ~dsa_cpu_ports(&priv->ds);
> +	struct dsa_switch *ds = &priv->ds;
>  	u32 isolated_mask;
>  	u32 ctrl;
>  	int port;

[Severity: Low]
This helper is static to chip.c, but its name sits in the core DSA
namespace. include/net/dsa.h already provides dsa_user_ports(),
dsa_cpu_ports() and dsa_bridge_ports(), all with the same
dsa_<group>_ports(ds, ...) shape.

If a generic dsa_lag_ports() is ever added to include/net/dsa.h,
chip.c will stop building because of the conflicting static
declaration. Every other local helper in this file uses the yt921x_
prefix, so this one stands out.

The same LAG member mask is also open-coded with
dsa_lag_foreach_port() in yt921x_dsa_port_lag_join() and
yt921x_dsa_port_lag_leave().

Would it make sense to rename this to something like
yt921x_lag_ports() and reuse it in those two callbacks? If you think
other drivers would want it, you could instead propose it as a generic
helper in include/net/dsa.h next to dsa_bridge_ports().

There is no runtime impact. The name is still unchanged at the end of
the series, where yt921x_isolation_calc_bridge() keeps calling it.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217180916.3472398-1-mmyangfl%40gmail.com
