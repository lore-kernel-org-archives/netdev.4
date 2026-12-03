Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.153.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300920;
	b=hCu3JMYntsmceM7F71qDi3vT6OYKaJuP0/PevdZzYoUHq3frW8nLKCloomf+l5dvRJQH
	 5r2Gtd38oY/W7lAlCvkFut3hFLs1h/aJsy6ixttT0oR0TjsTWo6r9TOgXamkeQAe1XUQc
	 xzD4c3mzv37ir4CDAM76lQkiK5P/sWRKCBKyQXG7BXxFwTtvkC259OBR0Y5chPK2NptY4
	 HvW7yyOePjp2JsaphEYYCglmAr3tf1enSEfvYdrIDxu/YHoUMjw34gr0amP6QtpYoC61W
	 mtHIJ6ZT7Gctd6+nzEwP1GxpdfJQuKcoIBBZqZhseZXd5MiTU6fxd9LrFHbq1dz6l+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300920;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:Date:From:To:CC:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=j1xC0SE2l2Q6l5QSJM2z3v1BXLAO+y8DCX0w/U2qCvA=;
	b=UAy3gk8bDpoedw6bC/p/g5S8LvblP2NcLhCtDtyZSHrQ/IV4BeN/Ypb55ElhwfhE/qEH
	 U/406V3kyuziDSgyOtKnexxInEufk6LTrtYil8e/i1Iv9YwYNeIRnqANWZO8fxjC7Nrh/
	 p6zSb/NbTkHdSbOvyY1l4Tk+Gikc2p1S1IyHp+KTrkACiBjLD02uWxm+B/yhQ9CvHcqgM
	 L2YVD9KoPcYtxP5CU0LJzzk45hBROs/XjeKArlBcq7uyflqS7I8CAR08pZf9Ze97lPHyd
	 yo7D69lBcagPFyVyLHslDdZms3NZDKwuwfabpZrbZWxFjNr0pt916aFkuZw3uLpK6wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=gp38Vz48;
	arc=none smtp.remote-ip=68.232.153.233
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.153.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EC99606A32C
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 12:28:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EC99606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=gp38Vz48
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796300920; x=1827836920;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=BXyFvZ/nInRACGCMLu2GGBkdrQtqeHMA/wdOtDTbs/I=;
  b=gp38Vz48/2H48z3AbNFsRrbhmuHvG977s+kxIybJT3C1FcNdXiyCPrys
   OE08qYf9st62TGjZJ/G7/CjgffpicMhkFfpechwgiQZvj45LRI44VI3eE
   W0zHIEuF0ZOMtw4h6pF8lnZM9//m2i8LGPoggvjIJvWUuy/3raSSDxu9I
   0LhYz2wsN9bUwWd7kIEk2llOIVfX5y6ruwVA9ObIZxnp/88mf+EeRUXlO
   r5oXv0C6pNEm7LxhkwblAQt1zpysI/NgTmE1eoA1pejQKgI4TH42huFLZ
   qQc/4uIUDspY5YuE9ac41VhzqytJNqpQLXG+G/2Tv9yFhaKLrIWbqVt1F
   w==;
X-CSE-ConnectionGUID: ggBfFR+nQXK4MyKDbHLxrg==
X-CSE-MsgGUID: SOPZfu3aTcazKTRo3GXqcA==
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="67405263"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa3.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 05:28:39 -0700
Received: from chn-vm-ex02.mchp-main.com (10.10.87.72) by
 chn-vm-ex3.mchp-main.com (10.10.87.32) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Thu, 3 Dec 2026 05:28:38 -0700
Received: from DEN-DL-M70577 (10.10.85.11) by chn-vm-ex02.mchp-main.com
 (10.10.85.144) with Microsoft SMTP Server id 15.1.2507.58 via Frontend
 Transport; Thu, 3 Dec 2026 05:28:36 -0700
Date: Thu, 3 Dec 2026 13:28:35 +0100
From: Daniel Machon <daniel.machon@microchip.com>
To: <netdev-bot+sashiko@kernel.org>
CC: <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
	<kuba@kernel.org>, <pabeni@redhat.com>, <Steen.Hegelund@microchip.com>,
	<UNGLinuxDriver@microchip.com>, <casper.casan@gmail.com>,
	<netdev@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<haoxiang_li2024@163.com>
Subject: Re: [PATCH net v2] net: sparx5/lan969x: remove MDB entries on last
 bridge leave
Message-ID: <20261203122835.foqxipclrjatk2xb@DEN-DL-M70577>
References: <20261201-sparx5-mdb-bridge-leave-v2-1-127cacfcba6d@microchip.com>
 <179625482476.3146.10404666530979450675@kernel.org>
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
In-Reply-To: <179625482476.3146.10404666530979450675@kernel.org>

> EXTERNAL EMAIL: Do not click links or open attachments unless you know the content is safe
> 
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 1 · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] In sparx5_port_bridge_join(), the patch now passes
>   &sparx5->switchdev_blocking_nb as the blocking_nb argument to…
> 
> --
> 
> net: sparx5/lan969x: remove MDB entries on last bridge leave
> 
> When the last port leaves the bridge, this patch flushes all MDB entries
> before hw_bridge_dev is cleared. MDB adds and deletes are ignored while no
> bridge is offloaded. To get host groups offloaded again on rejoin, the
> bridge is now asked to replay its objects through the blocking switchdev
> notifier when a port joins.
> 
> > diff --git a/drivers/net/ethernet/microchip/sparx5/sparx5_switchdev.c b/drivers/net/ethernet/microchip/sparx5/sparx5_switchdev.c
> > index dac4dd833127a..e52e6a7fbe64e 100644
> > --- a/drivers/net/ethernet/microchip/sparx5/sparx5_switchdev.c
> > +++ b/drivers/net/ethernet/microchip/sparx5/sparx5_switchdev.c
> 
> [ ... ]
> 
> > @@ -193,7 +217,8 @@ static int sparx5_port_bridge_join(struct sparx5_port *port,
> >
> >       set_bit(port->portno, sparx5->bridge_mask);
> >
> > -     err = switchdev_bridge_port_offload(ndev, ndev, NULL, NULL, NULL,
> > +     err = switchdev_bridge_port_offload(ndev, ndev, port, NULL,
> > +                                         &sparx5->switchdev_blocking_nb,
> >                                           false, extack);
> 
> [Severity: Medium]
> Can this call through a NULL notifier_call during probe?
> 
> The bridge replay helpers do not go through the notifier chain. They call
> the nb passed here directly, and they only check that the nb pointer is
> non-NULL:
> 
> net/bridge/br_switchdev.c:br_switchdev_vlan_replay_one() {
>     ...
>         err = nb->notifier_call(nb, action, &obj_info);
>         return notifier_to_errno(err);
> }
> 
> In sparx5_start(), the port netdevs are registered before the notifier
> blocks are set up:
> 
>         err = sparx5_register_netdevs(sparx5);
>         ...
>         err = sparx5_register_notifier_blocks(sparx5);
> 
> Inside sparx5_register_notifier_blocks(), the netdevice notifier goes live
> before switchdev_blocking_nb.notifier_call is assigned:
> 
>         s5->netdevice_nb.notifier_call = sparx5_netdevice_event;
>         err = register_netdevice_notifier(&s5->netdevice_nb);
>         ...
>         s5->switchdev_nb.notifier_call = sparx5_switchdev_event;
>         err = register_switchdev_notifier(&s5->switchdev_nb);
>         ...
>         s5->switchdev_blocking_nb.notifier_call = sparx5_switchdev_blocking_event;
> 
> The sparx5 struct is zero-allocated, so notifier_call stays NULL until that
> last assignment. If something like udev or networkd enslaves a port during
> that window, after register_netdevice_notifier() has dropped rtnl, the path
> would be:
> 
> br_add_if()
>   sparx5_netdevice_event()  (NETDEV_CHANGEUPPER)
>     sparx5_port_changeupper()
>       sparx5_port_bridge_join()
>         switchdev_bridge_port_offload()
>           nbp_switchdev_sync_objs()
>             br_switchdev_vlan_replay()
>               br_switchdev_vlan_replay_one()
>                 nb->notifier_call(...)  <-- NULL
> 
> With CONFIG_BRIDGE_VLAN_FILTERING, the bridge always has its default VLAN 1
> entry, so this call is reached for any bridge. It would happen with rtnl
> held.
> 
> Before this patch, blocking_nb was NULL and every replay helper returned
> early. Would it make sense to assign the notifier_call fields before
> register_netdevice_notifier(), or to initialize them statically?

Yes, it would. Will do so in v3.

pw-bot: cr

> 
> >       if (err)
> >               goto err_switchdev_offload;
> 
> [ ... ]
> 
> --
> Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261201-sparx5-mdb-bridge-leave-v2-1-127cacfcba6d%40microchip.com
> 
