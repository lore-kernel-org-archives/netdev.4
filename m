Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727431;
	b=uXPx26VWaLNnqIin9hDPTXgwZ30vGmWBbhqWYw70m2LxxAKYgeOtliOY4gLpczAHbe44
	 7TrBW6r2vIDE4sGA5wHwHYG7C4aJqbT65/WoxvDA5QkoALLFCZU+TwrsH0AvE3Jm5FnsU
	 d+vQluuDI2b+lgh1umXz0acKLm7cB2cgug9caEhh+rsnohC4VDy6Vk9JoeqTsCZ7UrFxX
	 U+g0iKg1PyJCqbdDKn1/qvKMxe6kky4VWn+Fet7UxYreRLRgSKrC12BLQnpgGlvfJSgT4
	 8E/FUc/xv+xfKVAO8CvO99FACI57frG/3eEmlt3iK14eFjG0Z9BDYrZw47l05p/vk5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727431;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ZeItmwHpgq1UWqLr2QOjMlMitkBnRbUDPa3ro2c/7Ik=;
	b=SjlDccv/aTzJtAunqW9Our3lc/l7FTxecJHhCG4h/6cX1r8bkcJ+ZHI0EzJxBu6Zh+Fx
	 i3alTbUWQQOcuKYukf6P2UtCGkRJW97mPiC0nL59E2OrOL+rz0ur7La9sGLqhfCmiLOJY
	 v7s6cLk1zAzZQ1+sSMkQ6drrDo/HjsaGQBpwRUASq0KNYRh2X/jWLMazpFaaYlPCfR4SM
	 gbcS94k50euVMraRSDQazDov9uzJcVWk1rGtxdGY1D/0xDAVQFkmtYx5UTAvNARtqjWzt
	 bpfQumuFUblCiVSj4gGPAK1VV80mVeBB0iYHQG8KzphxZXRcNX98UJoJn5hDqb0STUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J1MaWcHJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 682B5606A33C
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 00:43:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J1MaWcHJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70BE71F000DA;
	Sun, 20 Dec 2026 00:43:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727431;
	bh=ZeItmwHpgq1UWqLr2QOjMlMitkBnRbUDPa3ro2c/7Ik=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=J1MaWcHJxeFNfCGsrBFIoO49e0shdIiNWsRju4jtagK2K9e/I/GTTmyvANMkc40KX
	 L8o/cm8tFZvreNYvGr5oOyNrrg+L+Fa//vx7kaToBNjnI+wzn3/FDJl33AqWkpokPc
	 XJFlL3eRcAruh+0T1lYtiVUlTrgp7pRqueEJTeKAvVcSM1QQddSTggN63VqGGpQN+z
	 Gb2cNB8d2CfOMIFCyXS2+X3f+Bd8Oe7VJxtziNEZ5s/Ra9RNB0nFwRBJiTYQsAbfnB
	 qQ0Plcw+V2RItotkFMpve0RCU108IlgbXAWK+aq1kAiAWxDZxOgp9BfqYyf/c5loQO
	 p+kczHK96DqSw==
Subject: Re: [PATCH net-next v12 02/14] net: ethernet: cortina: Keep ports
 bound for shared IRQ
From: netdev-bot+sashiko@kernel.org
To: linusw@kernel.org
Cc: ulli.kroll@googlemail.com, willemb@google.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 mirq-linux@rere.qmqm.pl, mhun512@gmail.com, edumazet@kernel.org,
 netdev@vger.kernel.org
Date: Sun, 20 Dec 2026 00:43:49 +0000
Message-ID: <179772742998.3147.11457170377814843593@kernel.org>
In-Reply-To: <20261217-gemini-ethernet-fixes-3-v12-2-5734fa072481@kernel.org>
References: <20261217-gemini-ethernet-fixes-3-v12-2-5734fa072481@kernel.org>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] When of_phy_find_device() returns NULL, gmac_setup_phy()
  returns `driver_deferred_probe_check_state(dev)` (gemini.c:405).
- [Low] This patch fixes a real use-after-free and lost-IRQ bug that
  affects many in-tree boards, but its commit message has no Fixes: tag…
- [Low] After this patch, netdev registration is gated on both ports
  being published, and nothing is logged when the sibling never arrives.

--

net: ethernet: cortina: Keep ports bound for shared IRQ

This patch keeps Gemini ethernet port children bound as IRQ-only ports
when no PHY is described or when PHY setup fails permanently. That keeps
the port 1 threaded handler for the shared free queue available. It also
publishes ports under RTNL and defers netdev registration until both
ports are ready, and adds a removing flag for parent teardown.

> The software free queue interrupt is routed through port 1 even on
> boards which only connect a PHY to port 0. Since PHY setup was moved
> into probe, the PHY-less port fails to bind and releases the threaded
> handler needed by the shared queue.
>
> Publishing the port before PHY setup also leaves a dangling parent pointer
> when probe fails and devres frees the netdev private data. Opening the
> sibling can then dereference freed memory.

[Severity: Low]
Should this have a Fixes: tag and a stable Cc?

Several in-tree boards can hit the use-after-free described here, because
ethernet-port@1 has no PHY on them: dlink-dir-685, dlink-dns-313,
nas4210b, nas4220b, rut1xx and wbd111.

On those boards, gemini_ethernet_port_probe() sets geth->port1 before
gmac_setup_phy() fails with -ENODEV, and devres then frees the netdev.
Opening eth0 later reaches this line in geth_resize_freeq():

	other_netdev = geth->port1->netdev;

The "PHY setup was moved into probe" change appears to be this commit:

Fixes: 3e813d61401a ("net: gemini: Clean up phy registration")

No later patch in the series adds the tag. Without it, stable trees may
not pick up the fix.

> diff --git a/drivers/net/ethernet/cortina/gemini.c b/drivers/net/ethernet/cortina/gemini.c
> index 8f65097e284c5..71930aa94ccaf 100644
> --- a/drivers/net/ethernet/cortina/gemini.c
> +++ b/drivers/net/ethernet/cortina/gemini.c

[ ... ]

> @@ -359,18 +363,51 @@ static void gmac_adjust_link(struct net_device *netdev)
>  	gmac_enable_tx_rx(netdev);
>  }

[ ... ]

> +	} else {
> +		phy_np = of_parse_phandle(dev->of_node, "phy-handle", 0);
> +		if (!phy_np)
> +			return -ENODEV;
> +	}
>  
> -	phy = of_phy_get_and_connect(netdev,
> -				     dev->of_node,
> -				     gmac_adjust_link);
> +	phy = of_phy_find_device(phy_np);
> +	of_node_put(phy_np);
>  	if (!phy)
> -		return -ENODEV;
> +		return driver_deferred_probe_check_state(dev);

[Severity: Medium]
What happens here if gemini is loaded after the deferred probe timeout
has already expired?

With CONFIG_MODULES=y, deferred_probe_timeout_work_func() sets
driver_deferred_probe_timeout to 0. Once that has happened and
initcalls_done is set, the first call already returns -ETIMEDOUT:

drivers/base/dd.c:driver_deferred_probe_check_state() {
    ...
	if (!driver_deferred_probe_timeout && initcalls_done) {
		dev_warn(dev, "deferred probe timeout, ignoring dependency\n");
		return -ETIMEDOUT;
	}
    ...
}

gemini_ethernet_port_probe() treats any error other than -EPROBE_DEFER as
permanent. It jumps to irq_only and sets port->netdev to NULL. Then
gemini_port_publish() returns 0, so the port device stays bound.

Suppose the PHY's MDIO bus driver registers after that, for example a
separately loaded mdio-gpio. Nothing re-probes the bound port, and
.suppress_bind_attrs = true in gemini_ethernet_port_driver rules out a
manual unbind and bind. A port with a valid phy-handle then has no
netdev until gemini is reloaded or the system reboots.

The commit message says:

  This avoids permanently binding a port IRQ-only just because its MDIO
  bus has not probed yet.

Does that only hold while the deferred probe window is still open? The
later patches in the series do not change this behavior.

[ ... ]

> @@ -2441,10 +2506,53 @@ static void gemini_ethernet_init(struct gemini_ethernet *geth)

[ ... ]

> +static int gemini_port_publish(struct gemini_ethernet_port *port)
> +{
> +	struct gemini_ethernet *geth = port->geth;
> +
> +	rtnl_lock();
> +	if (geth->removing) {
> +		rtnl_unlock();
> +		if (port->netdev)
> +			phy_disconnect(port->netdev->phydev);
> +		return -ENODEV;
> +	}
> +
> +	if (!port->id)
> +		geth->port0 = port;
> +	else
> +		geth->port1 = port;
> +	gemini_ethernet_init(geth);
> +	if (geth->initialized && geth->port0 && geth->port1) {
> +		gemini_port_register(geth->port0);
> +		gemini_port_register(geth->port1);
> +	}

[Severity: Low]
What happens to the healthy port if its sibling is never published?

Netdev registration here only happens once geth->port0 and geth->port1
are both set. gemini_ethernet_init() has the same requirement.

Neither the parent probe nor the binding requires both children.
gemini_ethernet_probe() walks the available children and only fails on
!clocks. cortina,gemini-ethernet.yaml matches the ports through
patternProperties and requires neither of them.

Consider a DT with only one available ethernet-port child. Or consider a
sibling that fails permanently on a mandatory resource (ioremap,
platform_get_irq, PCLK, reset). In both cases the remaining port probes
successfully and returns 0. Its netdev stays in NETREG_UNINITIALIZED, and
nothing is logged to say why the interface is missing.

The baseline oopsed on open in these configurations, so this is an
improvement. Could a message be printed when registration is waiting on
the sibling, though?

This also seems to partly conflict with the commit message's goal that
an unusable interface should not disable its sibling. The same gate is
still there at the end of the series.

> +	rtnl_unlock();
> +
> +	return 0;
>  }

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217-gemini-ethernet-fixes-3-v12-0-5734fa072481%40kernel.org
