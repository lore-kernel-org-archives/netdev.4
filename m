Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797425091;
	b=w/Q1BQQulqKUT5ay/82vTd9ph50AO3m50KY+ThFsYpo0BHIo7DXB3CmOEeEHw8/OXPe0
	 XiIJvYelXXk+xlvDHAaKbH+59avUu4+pu3MPhR1HhDZFsGEqNNZwvpYoQRMmxc8ySR5D6
	 0cfR/ZUv7xmEuAYyWzg2QnL9enLaScPeatNy9wqYm1ZDpmjkViUyOLhzWIFOb1eVSnDp8
	 f5gwcr/7M41RRTkbxj3cBWbQeOQHelqPOptdRRDSX/UqxZCTPK4aKm71zACj1XobcZELI
	 JHHUZWMD55oeMVJiL9FXnPgj3B94430M6V2pmCT06XY527tGfna/VnIbIxJf306F4zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425091;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ooO1XBApOuFOVrxjQVUmRNyDzpfk8XIh7iu3CtxcPK4=;
	b=uVaTNyJIr/gB893BclNPJ4NobsGITQRZaqDAUcF55iS0xxZZAQ+0EJJWK1rPjFyxdO8u
	 EvmteFI8DXLHDtWNmI9OLv9HOsUIBOpWbkcomIlWN3PAKdi3Xr10jGnqHQxVWvpDDcVic
	 cRtcg7adtu5TOrz0qjaZyVj8QZVcCF+ioxGCUirnPPR/0vlgG23RxE9V4bBlMG77B6l7o
	 fRD56OapnCQiLZoFa/2haHm/jjxoYS6mQemMeqsKxZADrxXJY+SqOXd9Dq0IGwXmoHjiM
	 zpVyxw/TyZDHIZPSNuiMmbWOGEy/rocFkzimb/Ly7ALzlH/TjUswcBkhq/m4s/odVjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f9ojMC8A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C552606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 12:44:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f9ojMC8A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F4A81F00936;
	Wed, 16 Dec 2026 12:44:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797425090;
	bh=ooO1XBApOuFOVrxjQVUmRNyDzpfk8XIh7iu3CtxcPK4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=f9ojMC8A388BBMXc1sTkQyEnFLJgWoVNzin12eycfKT66p/EJ4OsVecjccT5e4JBH
	 MWMZSI4D2yBMgPuidS3ZK6ShSgqZKeTqOx4PpNU4wlJrqwZX2TaSYMl2sl2PHJyvr8
	 6J63erN6at9fpjDgjfjVRnMYHeyY00BxoY7ImP6rMUyaeY0sAt1qqcllRx+NQKiBbg
	 bK/Ki9v/6gFoaBAV07Vs38cjLK7QZT4SwlU48hjfL/SGZwRVKvMIfPGSz1riqfc0CD
	 +DSxzMzWiS3N1OpvYPO9IjMdC40rxbIexZWHXEOGQH7cJwnvJQkJ7onzZm16pTNdhb
	 Pe3gUoec81jbw==
Subject: Re: [PATCH net 1/6] net: mscc: ocelot: skip the lowers of a LAG that
 do not offload it
From: netdev-bot+sashiko@kernel.org
To: koralilgun@gmail.com
Cc: vladimir.oltean@nxp.com, UNGLinuxDriver@microchip.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 andrew+netdev@lunn.ch, alexandre.belloni@bootlin.com, ioana.ciornei@nxp.com,
 netdev@vger.kernel.org, koral.ilgun@adtran.com
Date: Wed, 16 Dec 2026 12:44:49 +0000
Message-ID: <179742508970.3136.8718096024787650628@kernel.org>
In-Reply-To: <20261213194301.3216915-2-koralilgun@gmail.com>
References: <20261213194301.3216915-2-koralilgun@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] net: mscc: ocelot: patch ordering exposes mixed-LAG notifier
  and hwdom bugs

--

> diff --git a/drivers/net/ethernet/mscc/ocelot_net.c b/drivers/net/ethernet/mscc/ocelot_net.c
> --- a/drivers/net/ethernet/mscc/ocelot_net.c
> +++ b/drivers/net/ethernet/mscc/ocelot_net.c
> @@ -1556,10 +1556,13 @@ ocelot_netdevice_lag_changeupper(struct net_device *dev,
>  	int err = NOTIFY_DONE;
>  
>  	netdev_for_each_lower_dev(dev, lower, iter) {
> -		struct ocelot_port_private *priv = netdev_priv(lower);
> -		struct ocelot_port *ocelot_port = &priv->port;
> +		struct ocelot_port_private *priv;
>  
> -		if (ocelot_port->bond != dev)
> +		if (!ocelot_netdevice_dev_check(lower))
> +			continue;
> +
> +		priv = netdev_priv(lower);
> +		if (priv->port.bond != dev)
>  			return NOTIFY_OK;
>  
>  		err = ocelot_netdevice_changeupper(lower, dev, info);

[Severity: Medium]
This patch has three Fixes: tags and will likely go to stable on its
own. By itself, though, it sends mixed LAGs into two bugs that only
later patches of this series fix.

With the foreign lower skipped, a LAG of a foreign port and an ocelot
port, in that order, now reaches ocelot_netdevice_changeupper() for the
ocelot port. That function already returns notifier_from_errno(err),
so it gives NOTIFY_OK on success. The loop then passes this non-zero
value through notifier_from_errno() a second time.

On success the result is NOTIFY_STOP_MASK. So every NETDEV_CHANGEUPPER
of such a LAG now stops netdev_chain at ocelot. That covers a bridge,
but also a VLAN, macvlan or VRF upper.

On failure, notifier_from_errno() of notifier_from_errno(-EBUSY) is
0xfffffff0, which notifier_to_errno() decodes as 0. So an -EBUSY from
nbp_switchdev_add() is lost. The port is left with
priv->port.bond == dev but not in the bridge.

On the leave side, ocelot_netdevice_lag_prechangeupper() now also
reaches ocelot_netdevice_prechangeupper(dev, lower, info) for the
ocelot port, with the LAG and the port swapped. This patch makes the
ocelot port of such a LAG join the bridge and offload it. Leaving the
bridge then skips the bridge port unoffload for that port, which leaks
the hwdom bit in br->busy_hwdoms and the offloaded switchdev objects.

Both are fixed later in the series, by "net: mscc: ocelot: walk all
ports of a bridged LAG and pass on errors" and "net: mscc: ocelot:
unoffload a LAG only for the ports that offload it". Could those two
go before this patch, or be folded into it? Then a bisect or a stable
backport of this patch alone would not expose mixed LAGs to them.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213194301.3216915-1-koralilgun%40gmail.com
