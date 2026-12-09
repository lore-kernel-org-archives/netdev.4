Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799004;
	b=i4j6MSURNN2+hWvBZbipp3lwEM1mplp4Es5/E0J5Q2ckc7w4qCtR41FY/cxKkW4X4YNH
	 JX94BUfe2WIDDVEuhVoUWfidDSci9AwSZhugrxSajPcbZVc0GUDYqc7S4LGIFbMFLOxXg
	 9sq38VayCEOoBhomduANW0X8mqWySuFX5AcJf0Pbh8+0HLmAY7e5ruqM9xI6Xr4RweT1t
	 FZi+cQ8QwEim45Iimoxn+RTa2gcPyY0zYYOb2VaBzle9Hxf2W6ph3iI048zC1xCJA0zuN
	 AY73e4TqvcHWofq3GTN18whboaZzciWsPP4tDqxLdEmu14Fm3xC814xNBl6KcmOLOPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799004;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=zurl3wBL2m448J3yF+IjBmZeL7fwtW18FtQsQaCaHT8=;
	b=PBjuMjH8wqJr/oB/Lfb4mHmOdAGycULpiQx577zREXlHo8T6ghyhG7bo5cVRUEb03s5n
	 cpV1f70G+DgYcwXpsXRN1vd26KqyIgJFEgLCiA74lKXuYoHu3BIDxyhm3QjJ3YpcrQK3Z
	 6hwbkgYd4/8A/8df+CvKVIKW0njCGLX/W7LaY4HMIakuIt9wsWT0m+w3XDAeqK4DjutsO
	 geoIqpRKGJwWAJG+4PDDirjYScnqRQTwnplTbLs/ZVdH4ZeDXh1oDS7Vn8mAEF1R6iDGw
	 GKr8dgADpanjgBL3+/7Ss2fVHbLOPc3IARJ0Isa7m1NlSf2zawHBaSxLQNOFPkr2Wew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="eSa4j/MG";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17B49606A33B
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 06:50:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eSa4j/MG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17FF41F0092B;
	Wed,  9 Dec 2026 06:50:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796799003;
	bh=zurl3wBL2m448J3yF+IjBmZeL7fwtW18FtQsQaCaHT8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=eSa4j/MGowdwhyoqaZDjR9CYwwXtIZGoNjlplzwu8hMidciysgsTh7xF8z+euYzws
	 8Fc4LI0Puvy0yJHZnUlGfAXDG4zsshsiHma7/qExkjUy8aCHVd0GsWg2Mz0voaFODV
	 4jw+vcu4saM9y47EwPTerxYIczFrn4bRgUtLCJMNtOq153oS8wHPNQMcA4WaYOc+rY
	 j8p/Wy/zf+QDdyE01fR8rGfPJoWo+uYtvB/nHK1p7IYYh4o3A+TZU3gdeiFpfpuYDX
	 G5iW+lzjgMQfpoT4g3ZkXjcIL30wVEzHuMagzlqICmD0vRDWCTxvG3D1tGqglQO8tZ
	 mNJL5CwrVpM+A==
Subject: Re: [PATCH net-next v10 02/14] net: ethernet: cortina: Keep ports
 bound for shared IRQ
From: netdev-bot+sashiko@kernel.org
To: linusw@kernel.org
Cc: ulli.kroll@googlemail.com, willemb@google.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 mirq-linux@rere.qmqm.pl, mhun512@gmail.com, edumazet@kernel.org,
 netdev@vger.kernel.org
Date: Wed, 09 Dec 2026 06:50:02 +0000
Message-ID: <179679900252.3148.1770590101373722622@kernel.org>
In-Reply-To: <20261205-gemini-ethernet-fixes-3-v10-2-9edd2057429c@kernel.org>
References: <20261205-gemini-ethernet-fixes-3-v10-2-9edd2057429c@kernel.org>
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

Critical: 0 · High: 0 · Medium: 2 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] gmac_setup_phy() returns -EPROBE_DEFER whenever
  of_phy_find_device(phy_np) returns NULL for the phy-handle node, and…
- [Medium] net: gemini: netdev registered before sibling port initializes
  shared queue
- [Low] The commit fixes a long-standing regression and a use-after-free,
  but it has no Fixes: tag and no Cc: stable.

--

net: ethernet: cortina: Keep ports bound for shared IRQ

This patch keeps the gemini ethernet port children bound as IRQ-only
ports when no PHY is described, or when PHY or netdev setup fails. This
way the shared software free queue interrupt routed through port 1 keeps
its handler. It also resolves phy-handle PHYs explicitly and defers probe
until they register, publishes ports to the parent under RTNL only after
setup completes, and makes geth_resize_freeq() refuse to run until both
ports are initialized.

> The software free queue interrupt is routed through port 1 even on
> boards which only connect a PHY to port 0. Since PHY setup was moved
> into probe, the PHY-less port fails to bind and releases the threaded
> handler needed by the shared queue.
>
> Publishing the port before PHY setup also leaves a dangling parent pointer
> when probe fails and devres frees the netdev private data. Opening the
> sibling can then dereference freed memory.

[Severity: Low]
This isn't a bug in the code, but should this patch carry a Fixes: tag
and Cc: stable?

The change that moved PHY setup into probe looks like commit 3e813d61401a
("net: gemini: Clean up phy registration") from 2020.

Before this patch, gemini_ethernet_port_probe() assigned geth->port1
before calling gmac_setup_phy(). On boards where ethernet-port@1 has no
phy-mode or phy-handle (gemini-dlink-dns-313, nas4210b, nas4220b, rut1xx,
wbd111), of_phy_get_and_connect() returns NULL and probe fails with
-ENODEV.

Devres then frees the netdev and the port private data with it, but
geth->port1 still points at that memory. Opening port 0 then goes
through:

gmac_open()
  geth_resize_freeq()
    other_netdev = geth->port1->netdev;

which reads freed memory.

Without something like:

Fixes: 3e813d61401a ("net: gemini: Clean up phy registration")

stable kernels that have carried this since 2020 may not pick up the fix.

> diff --git a/drivers/net/ethernet/cortina/gemini.c b/drivers/net/ethernet/cortina/gemini.c
> index 8f65097e284c5..71436051039b2 100644
> --- a/drivers/net/ethernet/cortina/gemini.c
> +++ b/drivers/net/ethernet/cortina/gemini.c

[ ... ]

> @@ -359,18 +361,51 @@ static void gmac_adjust_link(struct net_device *netdev)

[ ... ]

> +	} else {
> +		phy_np = of_parse_phandle(dev->of_node, "phy-handle", 0);
> +		if (!phy_np)
> +			return -ENODEV;
> +	}
> +
> +	phy = of_phy_find_device(phy_np);
> +	of_node_put(phy_np);
>  	if (!phy)
> -		return -ENODEV;
> +		return -EPROBE_DEFER;

[Severity: Medium]
Can userspace see a registered netdev here that it cannot open yet?

register_netdevice() makes the interface visible right away. Once RTNL
is dropped, NETDEV_REGISTER, the uevent and RTM_NEWLINK all go out.
gemini_port_publish() then calls gemini_ethernet_init(). If the sibling
port has not published yet, geth->initialized stays false.

Until the sibling finishes probe, gmac_open() calls
geth_resize_freeq(). The new check there:

	if (!geth->initialized || !geth->port0 || !geth->port1)
		return -ENODEV;

makes the call return -ENODEV. gmac_open() then fails with "could not
resize freeq". gmac_set_ringparam() hits the same check.

I can see two ways to hit this.

With CONFIG_GEMINI_ETHERNET=m, the first port registers eth0 while the
second port is still probing. It sleeps in usleep_range() after the
reset and then does MDIO accesses in gmac_setup_phy(). A network
manager or udev rule that reacts to RTM_NEWLINK can try to bring up eth0
in that window and fail. Nothing notifies userspace again when the
sibling later sets geth->initialized.

The new -EPROBE_DEFER from gmac_setup_phy() makes the window open ended.
On gemini-sl93512r and gemini-sq201, gmac0 has a phy-handle to a PHY on
mdio-gpio. gmac1 uses fixed-link and is the DSA conduit for the Vitesse
switch. If mdio-gpio probes late, or is built as a module, gmac0 defers
without publishing geth->port0, while gmac1 registers right away. DSA
then binds to gmac1 and creates lan1..lan4. But dsa_user_open() calls
dev_open() on the conduit, which gets -ENODEV until gmac0 probes again,
or forever if that PHY never shows up.

Nothing crashes, but from userspace the interface just fails to come
up. Later patches in the series do not seem to change this.

Would it work to hold off register_netdevice() until both ports have
published? One option is to register any pending netdevs once
gemini_ethernet_init() sets geth->initialized. Or is there a reason the
first port has to be visible before its sibling has probed?

[Severity: Medium]
Can this deferral go on forever when the MDIO bus has already registered
but the PHY that phy-handle points to never appears?

__of_mdiobus_register() in drivers/net/mdio/of_mdio.c treats -ENODEV from
of_mdiobus_register_phy() as a reason to keep scanning:

	if (rc == -ENODEV)
		dev_err(&mdio->dev,
			"MDIO device at address %d is missing.\n",
			addr);

So the bus probes fine without creating that phy_device. That can happen
if the PHY is not fitted on a board variant, is held in reset, or is
strapped to another address. After that, of_phy_find_device() keeps
returning NULL.

gemini_ethernet_port_probe() then returns before reaching the irq_only
path:

	if (ret == -EPROBE_DEFER)
		return ret;
	goto irq_only;

so gemini_port_publish() is never called for that port, and its handler
for the shared SWFQ interrupt is released again.

With only one port published, gemini_ethernet_init() never sets
geth->initialized. The new check in geth_resize_freeq():

	if (!geth->initialized || !geth->port0 || !geth->port1)
		return -ENODEV;

then makes gmac_open() fail on the healthy sibling too. Does this leave
the board with no working Ethernet on, for example, gemini-wbd222 or
gemini-ssi1328, where both ports have phy-handle?

The commit message says ports stay bound "when ... PHY setup or netdev
registration fails permanently, so an unusable interface does not disable
its sibling". A described PHY that is missing from a bus that has already
probed looks like a permanent failure, but here it is handled as a
deferral.

This also seems to stay the same later in the series. At the end of the
series, gmac_setup_phy() still returns -EPROBE_DEFER on !phy and probe
still returns early.

Could the deferral be bounded, for example with
driver_deferred_probe_check_state()? Another option would be to check
whether the PHY's MDIO bus has already bound before returning
-EPROBE_DEFER.

>  
> +	ret = phy_connect_direct(netdev, phy, gmac_adjust_link, interface);
> +	put_device(&phy->mdio.dev);
> +	if (ret)
> +		return ret;
>  	netdev->phydev = phy;

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261205-gemini-ethernet-fixes-3-v10-0-9edd2057429c%40kernel.org
