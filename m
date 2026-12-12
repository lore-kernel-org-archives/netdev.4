Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797112084;
	b=Pc2uPT/v2s+goOPYNasmjSp2gpnaThUHKJvvFxFptlr1OKHlRGO41V77jTmuWQdcnJfa
	 NO+rAN7ZX2whgJgbjqI40PievQ8ae8U6OAriD8kRGStUf/O+bVfhT/o26ZrQWBovmX1II
	 epaWJBh997epOgYq2K59pEVzpU5BssbH9qpfA4oraM3H0RI1nPSrWQR1bWMlp5mX45H7m
	 jzefr/145/gAkFvoQBstJEt6mnkZrj8W5Wi3oPxUEX0LgUR0J9tL0WKJdUQCQRh59lnMv
	 +frhcocT6EqA6ILVk6guO0bC0O3IZVqdM0HwySd2ZCN0d4jvIUrTXFcKZoFxnUTTLUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797112084;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=r/MxRA9nG71K1YwKp17LsTwpi9Uxktt5v6sOvNBwoa0=;
	b=o7aOBR0AzrrhBA6/KuhqqjtaviZ/rVDA8fcpspgL8M835Dd8JJrS+Pole664iV+I7VU9
	 t4Fxq6WlG5g6HM+Th9L/8Wp3XMirgo8S8nySVZ8nziCVGJxM1NlxobGlYn9W2Uo1QJcot
	 zHzqyh3VbEHQ92N0qonHUysWQQP8nh7OYuIqO6U+NByk09FPqqEQJ3nx7BagXbbSkPVU0
	 SZjNLQjZhSVUANTxs0IR30pDoSzorBe3pGFI5aUiBaMSYBWq/ev1WCOit8c98fVbJ0lhf
	 Jey3bupRnC6vtIQ0Nzx3XfTu9yOItN61B2i9Y1CqCkXEY4hhdXsuNm0IssjZA6hu7uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="And/n+mP";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F54C606A325
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 21:48:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=And/n+mP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F3491F00936;
	Sat, 12 Dec 2026 21:48:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797112083;
	bh=r/MxRA9nG71K1YwKp17LsTwpi9Uxktt5v6sOvNBwoa0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=And/n+mP8FqHDD/phD6Ef73/eYYy+HpaSBm8rQjqpE8YUk3rrRPMWLacs0hzOK6qI
	 lh7NWmlPa/L+N2TCrLzSU0FHMbPmfmMl1kmOHwxCiglxMS2cklx3cVufU/X9hyp+c4
	 /QNdbKGbkUa/1wU9+8k/yui6TUDX508+JHSev6n1jTnKHcydNipeaaYHqKs5EJjfzV
	 UBfx3EtmsX87wwdo5cC7ui0dR7CW4VJz1WZYrQyhbVc0FZS1CEfa9xc5z6dKZqIQ7t
	 uDd/5SNynZ4pZZmQIrBVpC2PUdkilDItljytH+d6Odg3JENc7auOC+eoLEAC7Gk5E7
	 gsmiIc7JLwVzw==
Subject: Re: [PATCH net-next v7 2/6] net: dsa: motorcomm: Do not block
 hairpins on standalone ports
From: netdev-bot+sashiko@kernel.org
To: mmyangfl@gmail.com
Cc: netdev@vger.kernel.org, andrew@lunn.ch, olteanv@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com
Date: Sat, 12 Dec 2026 21:48:02 +0000
Message-ID: <179711208295.3136.5516329023028058195@kernel.org>
In-Reply-To: <20261211213729.1433287-3-mmyangfl@gmail.com>
References: <20261211213729.1433287-3-mmyangfl@gmail.com>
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

Critical: 0 · High: 1 · Medium: 0 (1) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] yt921x_userport_standalone()
  (drivers/net/dsa/motorcomm/chip.c:1264) now writes…

Pre-existing issues:
- [Medium] At this commit, the FLOW_ACTION_REDIRECT handling in
  yt921x_acl_rule_ext_parse_flow_action()…

--

net: dsa: motorcomm: Do not block hairpins on standalone ports

This commit clears the port's own bit in the YT921X_PORTn_ISOLATION mask
on standalone user ports. The goal is to let an ACL rule that redirects a
frame back to its ingress port work on a standalone port, because port
isolation is applied after the REDIR decision.

> diff --git a/drivers/net/dsa/motorcomm/chip.c b/drivers/net/dsa/motorcomm/chip.c
> index c96512faeca25..6e57c9262c681 100644
> --- a/drivers/net/dsa/motorcomm/chip.c
> +++ b/drivers/net/dsa/motorcomm/chip.c
> @@ -1261,7 +1261,7 @@ static int yt921x_userport_standalone(struct yt921x_priv *priv, int port)
>  	u32 ctrl;
>  	int res;
>  
> -	ctrl = ~dsa_cpu_ports(ds);
> +	ctrl = ~(dsa_cpu_ports(ds) | BIT(port));
>  	res = yt921x_reg_write(priv, YT921X_PORTn_ISOLATION(port), ctrl);
>  	if (res)
>  		return res;

[Severity: High]
Does this turn on hairpin forwarding for all traffic on every standalone
port, and not only for frames that match a redirect-to-self ACL rule?

In this driver, hairpin mode is implemented by the self bit in the
isolation mask. yt921x_bridge() does:

		/* to itself when non-hairpin */
		if (!pp->hairpin)
			ctrl |= BIT(port);
		else
			ctrl &= ~BIT(port);

Standalone ports also don't appear to trap broadcast.
yt921x_chip_setup_dsa() programs TRAP only into YT921X_ACT_UNK_UCAST and
YT921X_ACT_UNK_MCAST. YT921X_FILTER_BCAST is never written, and
yt921x_bridge_flags() notes:

	/* BR_BCAST_FLOOD: we can filter bcast, but cannot trap them */

So the comment later in yt921x_userport_standalone() that says "all
packets are trapped" doesn't seem to hold for broadcast. The hardware
floods broadcast according to the isolation mask, and that mask now
includes the ingress port.

yt921x_port_setup() and the bridge leave path both call
yt921x_userport_standalone(). By default, then, would every standalone
port send a received broadcast, such as an ARP request, back out the port
it came in on?

An upstream switch would then learn the sender's MAC on its link toward
the yt921x port, and unicast replies to that host would go to the wrong
port. Two such standalone ports cabled together could also bounce a
broadcast between them indefinitely.

The problem still seems to be there at the end of the series. In
"net: dsa: motorcomm: Derive port isolation masks on the fly",
yt921x_isolation_calc() keeps this for ports that have no bridge:

	isolation_masks[port] = ~(BIT(port) | cpu_ports_mask);

Would it be better to clear the self bit only while a redirect-to-self
rule is installed on the port, or to contain broadcast some other way?

[Severity: Medium]
This is a pre-existing issue, not one introduced by this patch. The
commit message covers only the standalone redirect-to-self case. What
about the other redirect targets that isolation still blocks?

yt921x_acl_rule_ext_parse_flow_action() in
drivers/net/dsa/motorcomm/tc.c offloads FLOW_ACTION_REDIRECT to any
local port. This is the only check:

	to_dp = dsa_port_from_netdev(act->dev);
	if (IS_ERR(to_dp) || to_dp->ds != &priv->ds) {
		reason = "Redirect to non-local port";
		goto fallback;
	}

The source port's isolation mask is never consulted. Since isolation is
applied after REDIR, these offloaded redirects would still be dropped
silently after this change:

  - redirect-to-self on a bridged port with hairpin off
  - redirect from a standalone port to another user port
  - redirect from a bridged port to a non-bridge or isolated peer

Software mirred would deliver these frames.

Later patches in the series address most of this. "net: dsa: motorcomm:
Reject isolated redirect targets" adds an isolation check in tc.c.
"net: dsa: motorcomm: Reject bridge changes that break redirect rules"
vetoes bridge joins and hairpin or isolated flag changes.

One gap seems to remain after those patches:
yt921x_dsa_port_bridge_leave() can't be vetoed and doesn't re-check
installed rules. Suppose an A->B redirect was offloaded while A and B
were in the same bridge. Is that redirect blocked once A leaves the
bridge?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211213729.1433287-1-mmyangfl%40gmail.com
