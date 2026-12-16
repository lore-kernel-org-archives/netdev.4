Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435952;
	b=xgDatSp9Q1UPOYg5ho3x0dZrf8/bM5ZcjAL3RtNmLmdkGibnOhYpki/B2pltQcG29q4h
	 peRM7EE3INVYLBXz2OuKXP/uYfHQOXNZvzXQU1X0jqVx9q9oe8vrsIgGkO6oK4u+3WLcn
	 9cGNSU9zNBOQbzikRR08MW3h3+F6vZXwj4E6oYbK/b171Jl+sIfDAYuFprZCr4EhJGXbp
	 8qHgPGcNdiHHpRejPVXJyPYo9VG3cCSVs+qKt9vuZGRobZs47qnL8l6ZAgyOky9LBB4mU
	 4/xo9NLKOiaGty7hW5OqMDqeT7f8f4cOq/o/Nfo3Zv5fKt3VVbuc3nBUMQa9KjI9KVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435952;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=TWZALxysTu3AcyBe7T6qREbJ8EcSn3C23EL2+ZX6N2o=;
	b=KZEEJlOveVDyjMDfhTedsH1YC9RyUXc41YWsoCMW0jk8EgNfDSNet0FfyujNOdVwtVCi
	 UPEx19Pa+6hbpA1i0ADqA+bFfcSqedXdMu2xu9it29tsml+wQqjTmzw55Y2D38iXQ8n9M
	 pzAqE3Jabhlu1fjS6rfitfyY4zapkt1wewUmPHfCkK19quxAbEqNFENGGnLzZLiJV7lbY
	 FoLH3mU7cDyALzd83QbNlOumuqiw2MLtMkh8ZyEsr9b+W0/yfs0SXInI2RagasMI6ym/M
	 y7uIbg+PJ817pS32M3qWGe0JI6+8G2rmrxwX280fVo+tNOQctlzUpZoBAUxaFy/dA/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=II1n6GLX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7EB4606A331
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 15:45:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=II1n6GLX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 232C91F01562;
	Wed, 16 Dec 2026 15:45:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797435952;
	bh=TWZALxysTu3AcyBe7T6qREbJ8EcSn3C23EL2+ZX6N2o=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=II1n6GLX+YRTLO7A2zxMx4GPUsYaEosYegLjK87zPDdhyTt1RveP+R6ShBsBzSVK6
	 jNoZPhNuU17YqhBkhpl/9vPIbUTziHSxHl7KVNzvx0b3eBV+25+Vc1nN8iLl6zVf/4
	 U+hon5967sMcRcHraNFD0YTIL+m7UD8XP/+aiG9jO4SubfvupmHG5roiFbGpRqX/ak
	 yfLQg+rH2JcZHDCwf+8mFJVdyumQ8MkffcuXg9kR6qiV9GvrbAZQ/hQ3hKvQxaokT/
	 hFGYqBlg7XUpPVawQtWu3MXEU32Oc9wGfMu2UEPYewsGFnyUoN1b2aaJcEz2OnZD2n
	 S9+aAWWkfRN+A==
Subject: Re: [PATCH net-next v8 3/6] net: dsa: motorcomm: Do not block
 hairpins on standalone ports
From: netdev-bot+sashiko@kernel.org
To: mmyangfl@gmail.com
Cc: netdev@vger.kernel.org, andrew@lunn.ch, olteanv@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com
Date: Wed, 16 Dec 2026 15:45:51 +0000
Message-ID: <179743595172.3136.279830097419632696@kernel.org>
In-Reply-To: <20261213094446.1963274-4-mmyangfl@gmail.com>
References: <20261213094446.1963274-4-mmyangfl@gmail.com>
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

- [High] In yt921x_userport_standalone()
  (drivers/net/dsa/motorcomm/chip.c:1264) the patch changes the…

--

net: dsa: motorcomm: Do not block hairpins on standalone ports

This commit clears the port's own bit in YT921X_PORTn_ISOLATION(port) for
standalone user ports. The goal is to let an ACL rule redirect a frame
back to its own ingress port, since port isolation is applied after the
REDIR decision.

> diff --git a/drivers/net/dsa/motorcomm/chip.c b/drivers/net/dsa/motorcomm/chip.c
> index 544464a89fc44..a8b85005a4309 100644
> --- a/drivers/net/dsa/motorcomm/chip.c
> +++ b/drivers/net/dsa/motorcomm/chip.c
> @@ -1261,7 +1261,7 @@ static int yt921x_userport_standalone(struct yt921x_priv *priv, int port)
>  	u32 ctrl;
>  	int res;
>
> -	ctrl = ~dsa_cpu_ports(ds);
> +	ctrl = ~(dsa_cpu_ports(ds) | BIT(port));

[Severity: High]
Does this make every standalone port hairpin all hardware-forwarded
traffic, and not only ACL redirect-to-self?

Elsewhere the driver uses the same register as the general per-port
forwarding mask, and the self bit is its only BR_HAIRPIN_MODE control.
In yt921x_bridge():

	/* to itself (or LAG members) when non-hairpin */
	if (!pp->hairpin)
		ctrl |= lag_mask;

yt921x_userport_standalone() is called for every port from
yt921x_port_setup(), and again from yt921x_bridge_leave(). So this is the
default state of all user ports.

yt921x_chip_setup_dsa() traps only unknown unicast and unknown multicast
to the CPU through YT921X_ACT_UNK_UCAST and YT921X_ACT_UNK_MCAST.
Broadcast is not trapped, as yt921x_bridge_flags() notes:

	/* BR_BCAST_FLOOD: we can filter bcast, but cannot trap them */

Before this patch, a broadcast received on a standalone port was flooded
only to the CPU. With the self bit cleared, would the switch also send
ARP and DHCP broadcasts back out the ingress port?

If so, an upstream learning switch could re-learn the sender's MAC on the
port facing this device and divert the sender's unicast traffic. Two
standalone ports in the same L2 domain, or two such devices facing each
other, could also end up in a broadcast loop.

This also looks unchanged at the end of the series. After "Derive port
isolation masks on the fly", yt921x_isolation_calc() still writes this
for unbridged ports:

	isolation_masks[port] = ~(BIT(port) | cpu_ports_mask);

Could the self bit stay blocked on standalone ports, with redirect-to-self
handled by the later "Reject isolated redirect targets" logic in tc.c?
yt921x_acl_rule_ext_parse_flow_action() already falls back to software,
or rejects the rule when skip_sw is set, for blocked redirect targets:

	if (yt921x_isolation_calc_port(priv, port) &
	    BIT(to_dp->index)) {
		if (cls->common.skip_sw) {
			if (to_dp->index == port)
				reason = "Redirect to self, which is not hairpinning";

>  	res = yt921x_reg_write(priv, YT921X_PORTn_ISOLATION(port), ctrl);
>  	if (res)
>  		return res;

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213094446.1963274-1-mmyangfl%40gmail.com
