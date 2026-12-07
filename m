Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.153.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796637581;
	b=pf4ISW4DsGuTv/UocVudpDe3SaJlcQVBmnXqj1dfB/WACgoWbwE71AQ6/mmtkNpM5pmw
	 bbqEs4bP+/zlfpDXKShwrm9V6Ca0N51F4DlvtF1ENNIDbuVzHxJ1AOWZ0pYUlLH/WzIZZ
	 PT3hu96h1wJapoSb/ne6YDsQFfGFTgFoVKPeW0A61UkUCk2dPGLwZlHW/u2cbFaZze3lk
	 5hAuDr6VbhyJIlJjREmGRO36uxbiLrH8wlskXRfyySNYXy/zk8q+tF/6aLQMIAq57Bkkd
	 75vF1gp16Ss4wVL1kNFwbFu1K6hhlUaAV6Mt2qAV5VO0UnpI5pewqY0PA4Z5jYBCX6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796637581;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:Date:From:To:CC:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=hbQzSrR54L8kx3Y3lUb6FFrkzJ87wX8WKQXjziOTvaY=;
	b=2RPZ4aADr209ubz0BrmPZV9US6cT05eY+l3/UGRIqP2oSmP/T7DfimtM5BudAAsJ5NpB
	 S7HuGUP88+ovel4B2jzz6cHEYa9P4nzgHW8RT5QvOsfMjum/6WbKV+8stEahSKbLuSIBL
	 B3a8hYwUIbTOAdxblV+XmxjuKOSftBpwu64FVJ77oYXjzkkJFLLbmAKv3aX6EBf5oJmkR
	 L5K6ZECPWMpQ9CHSBUPmVacl6y/ipqZ9g0Lxvj1AyaxolD16N6UBdiuPbkeFj2zSr91fs
	 wRwytENUkaAyHWpRxem3RZO9GcN0NCce5dFeASBF4mE16sTS4ZGuMEQ6JrAaZ48w3gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=jcXWdrgc;
	arc=none smtp.remote-ip=68.232.153.233
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.153.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 551F7606A321
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 09:59:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 551F7606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=jcXWdrgc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796637582; x=1828173582;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=Ee+nUa9LGmgEgKtuxzI4z4idZY0rjkDe5GOktjg0928=;
  b=jcXWdrgcA7gAAPJYKGnKGNBwq8ebkUVP5YeZagEkGPSvhg6aqoW9nUes
   F8On1IzntcGsCKSaMNA5pNTSiehyDDlhDkbkio1eww/8N8gQqfJTucH9+
   GbXX0qYFSm2ZJwDaIe8BptwvgsALCWaHi29tGds4M3cYlrxV04eRq75xM
   xRyELG/dKIT1LIEEHYXOJCCyI0cQcmM/EN4+q3kDFbEcJPnW3kwnzrxpj
   bYjS7Tju+XU1uaROPTRd1YZLykXWKka9ORYQuq4u3KLq9fChqMwV7TA0f
   PNzpZHL+di/ar81rYGdWreLdVnJT5gVjvMOU9WgpBLHcZXVsmBLzdTwnt
   Q==;
X-CSE-ConnectionGUID: UczHZ/rDRKG2t0PzhR6FtQ==
X-CSE-MsgGUID: NhG5Q9XuRqOnIJBH7humxg==
X-IronPort-AV: E=Sophos;i="6.29,83,1794898800"; 
   d="scan'208";a="67552496"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa3.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 02:59:41 -0700
Received: from chn-vm-ex03.mchp-main.com (10.10.87.152) by
 chn-vm-ex1.mchp-main.com (10.10.87.30) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Mon, 7 Dec 2026 02:59:40 -0700
Received: from DEN-DL-M70577.microsemi.net (10.10.85.11) by
 chn-vm-ex03.mchp-main.com (10.10.85.151) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Mon, 7 Dec 2026 02:59:38 -0700
Date: Mon, 7 Dec 2026 10:59:37 +0100
From: Daniel Machon <daniel.machon@microchip.com>
To: <netdev-bot+sashiko@kernel.org>
CC: <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
	<kuba@kernel.org>, <pabeni@redhat.com>, <Steen.Hegelund@microchip.com>,
	<UNGLinuxDriver@microchip.com>, <netdev@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>
Subject: Re: [PATCH net-next] net: sparx5/lan969x: ignore attributes of other
 bridges
Message-ID: <20261207095937.dwrzpopg6b75obpg@DEN-DL-M70577.microsemi.net>
References: <20261204-sparx5-vlan-filtering-other-bridges-v1-1-b72e9562019f@microchip.com>
 <179647699367.3146.13735320739386424098@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179647699367.3146.13735320739386424098@kernel.org>

> Thank you for your contribution! Sashiko AI review found 3 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 1 · Low: 2
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] net: sparx5: BRIDGE_AGEING_TIME check drops br_init_port()
>   port orig_dev
> - [Low] The patch fixes a real, user-visible bug that dates back to
>   commit d6fce5141929 ("net: sparx5: add switching support"), but it has…
> - [Low] The new SWITCHDEV_ATTR_ID_BRIDGE_AGEING_TIME filter in
>   sparx5_port_attr_set() only checks `attr->orig_dev !=…
> 
> --
> 
> net: sparx5/lan969x: ignore attributes of other bridges
> 
> With this patch, sparx5_port_attr_set() applies port attributes only when
> attr->orig_dev is the port itself. It applies bridge attributes only when
> they come from the offloaded bridge. Attributes from other bridges, which
> arrive through a VLAN upper or a bond that is not offloaded, now return
> -EOPNOTSUPP.
> 
> > diff --git a/drivers/net/ethernet/microchip/sparx5/sparx5_switchdev.c b/drivers/net/ethernet/microchip/sparx5/sparx5_switchdev.c
> > index 322806fbfe2bb..9e85a746414c4 100644
> > --- a/drivers/net/ethernet/microchip/sparx5/sparx5_switchdev.c
> > +++ b/drivers/net/ethernet/microchip/sparx5/sparx5_switchdev.c
> > @@ -140,18 +140,39 @@ static int sparx5_port_attr_set(struct net_device *dev, const void *ctx,
> 
> [ ... ]
> 
> >  	case SWITCHDEV_ATTR_ID_PORT_STP_STATE:
> > +		/* Ignore it from a bridge port other than the port itself */
> > +		if (attr->orig_dev != dev)
> > +			return -EOPNOTSUPP;
> > +
> >  		sparx5_attr_stp_state_set(port, attr->u.stp_state);
> >  		break;
> 
> [Severity: Low]
> Should this have a Fixes: tag?
> 
> The commit message describes a user-visible bug. Removing a VLAN upper
> such as eth0.100 from a foreign bridge runs br_stp_disable_port(). That
> sends PORT_STP_STATE=DISABLED with orig_dev set to eth0.100.
> 
> __switchdev_handle_port_attr_set() then recurses into the lower eth0, and
> sparx5_attr_stp_state_set() clears eth0's bits in bridge_fwd_mask and
> bridge_lrn_mask. eth0 then stops forwarding in the offloaded bridge.
> 
> The unchecked STP state, bridge flags, ageing time and vlan_filtering
> cases look unchanged since commit d6fce5141929 ("net: sparx5: add
> switching support"). PORT_PRE_BRIDGE_FLAGS and PORT_MROUTER were added
> later and have the same gap.
> 
> The note below the --- line says:
> 
>   This does not fix a regression, so it is targeted at net-next.
> 
> Documentation/process/submitting-patches.rst asks for a Fixes: tag
> whenever a patch fixes a bug in a specific commit, not only for
> regressions. Without the tag, backport tooling will not pick up the fix.
> 
> >  	case SWITCHDEV_ATTR_ID_BRIDGE_AGEING_TIME:
> > +		/* Ignore it from a bridge the switch does not offload */
> > +		if (attr->orig_dev != port->sparx5->hw_bridge_dev)
> > +			return -EOPNOTSUPP;
> > +
> >  		sparx5_port_attr_ageing_set(port, attr->u.ageing_time);
> >  		break;
> 
> [Severity: Medium]
> Does this also drop the ageing time that the bridge sends when a port
> joins or comes up?

This one seems real. Let me fix that in v2.

pw-bot: cr

> 
> br_init_port() calls __set_ageing_time() with the bridge port, not the
> bridge:
> 
> net/bridge/br_stp_if.c:br_init_port() {
>     ...
> 	err = __set_ageing_time(p->dev, p->br->ageing_time);
>     ...
> }
> 
> __set_ageing_time() stores that device in attr.orig_dev. br_init_port()
> runs from new_nbp() in br_add_if() and from br_stp_enable_port(). For a
> sparx5 port, the attribute therefore arrives with orig_dev == dev, and
> that never equals hw_bridge_dev. The new check returns -EOPNOTSUPP, and
> SWITCHDEV_F_SKIP_EOPNOTSUPP hides the failure.
> 
> Only br_set_ageing_time() and __br_set_topology_change() send the
> attribute with br->dev as orig_dev. sparx5_port_bridge_join() does not
> apply br_get_ageing_time() itself, and sparx5_port_bridge_leave() does
> not restore the default. After this patch, nothing programs the
> hardware ageing when a port joins.
> 
> Two examples. First, create a bridge with ageing_time 30s and then add
> the sparx5 ports. The ageing_time change happened before any sparx5 port
> was a member, so the switch keeps the probe-time value from
> sparx5_mact_init(). Second, delete a bridge that used a short ageing
> time and create a new one. The hardware keeps the old value. In both
> cases the hardware FDB ages differently from the software bridge until
> userspace sets ageing_time again.
> 
> Would it work to also accept orig_dev == dev here, as long as the port
> is set in bridge_mask? That still ignores the br_init_port() event from
> a VLAN upper, and the one from a join that sparx5_port_bridge_join()
> rejected. Another option is for sparx5_port_bridge_join() to apply
> br_get_ageing_time(bridge) on join, the way
> dsa_port_switchdev_sync_attrs() does for DSA.
> 
> [Severity: Low]
> Can hw_bridge_dev point at a bridge that is not offloaded when this check
> runs?
> 
> sparx5_port_bridge_join() sets hw_bridge_dev on the first join. Its error
> path does not reset it:
> 
> drivers/net/ethernet/microchip/sparx5/sparx5_switchdev.c:sparx5_port_bridge_join() {
>     ...
> 	first = bitmap_empty(sparx5->bridge_mask, SPX5_PORTS);
> 	if (first)
> 		/* First bridged port */
> 		sparx5->hw_bridge_dev = bridge;
>     ...
> 	err = switchdev_bridge_port_offload(ndev, ndev, NULL, NULL, NULL,
> 					    false, extack);
> 	if (err)
> 		goto err_switchdev_offload;
>     ...
> err_switchdev_offload:
> 	clear_bit(port->portno, sparx5->bridge_mask);
> 	return err;
> }
> 
> Suppose switchdev_bridge_port_offload() fails on that first join, for
> example with -EBUSY from nbp_switchdev_hwdom_set(). Then bridge_mask is
> empty, but hw_bridge_dev still names that bridge.
> 
> Next, a sparx5 VLAN upper or a bond with sparx5 members joins the same
> bridge as a software port, and ageing_time is changed:
> 
> br_set_ageing_time()
>   __set_ageing_time(br->dev, t)
>     __switchdev_handle_port_attr_set()
>       sparx5_port_attr_set()
>         sparx5_port_attr_ageing_set()
> 
> orig_dev == hw_bridge_dev, so the new check passes. The global hardware
> ageing is then set from a bridge that the switch does not offload.
> 
> The VLAN_FILTERING case below avoids this because it also tests
> bridge_mask. Would it make sense to add a bridge_mask check here too?
> Another option is to reset hw_bridge_dev to NULL in the join error path
> when first is true.
> 
> >  	case SWITCHDEV_ATTR_ID_BRIDGE_VLAN_FILTERING:
> > +		/* Ignore it from a bridge the port is not offloaded in */
> > +		if (!test_bit(port->portno, port->sparx5->bridge_mask) ||
> > +		    attr->orig_dev != port->sparx5->hw_bridge_dev)
> > +			return -EOPNOTSUPP;
> > +
> 
> [ ... ]
> 
> -- 
> Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261204-sparx5-vlan-filtering-other-bridges-v1-1-b72e9562019f%40microchip.com
