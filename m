Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.153.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796977224;
	b=DGd57WJcZ3OaPKvek34jsj5FFuIlg6RM8dLAACwtQ4lXBZEtoAnot8QW+UYDQD8Vu0cr
	 n6qLn3uLDcyvbNHsfF6zjL0t1qvMCTdj4dqCxvseQ3HxbiYnPKsDoYmx4zkk7CdVuwA7P
	 dDRIg6OVje3ZuUemLGrtRcb9WQ0eMvYhk9VZEl6k5nIX1OnLTD+qpoMaX8eYg7VTERtTU
	 HRuMbowpF0AowqZZzeLUoqq2cXD7Yt8bNPLImuEnePOcEosdmpYwcIgjWrabx+xhuw4Uv
	 LKZe1YP3a9ZerhKszMgDKiK5AjL2t4z0oJGceGZAIuwxzRAOOB9Bm2eaExS4SueLAOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977224;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:Date:From:To:CC:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=7JqkP0kZVbONklKsQoBn/+Smg9ijOEpYqp53rx3uWEU=;
	b=W/OBtEcDXAz7Toi4e8eXueOcq94YT3F4d+HRMktuixl37WcwQDftSsQ0NLrG2dAKpk1V
	 JzkDetqfEAHMHpUDkWUEJSkbTalwWpDVSOE7cENAJxtw3EEk8K+YFe/qOMURQx3DVCeCy
	 OH9IcDuEUpqlEphPdpwa66rI+K7O5pLGFubz8txeY7dhzoDRRGhaRFiVIsAnuytwguSQL
	 QmEAjCLxUI8te4xm9Rm3xh6zbnNFs9yCPJQaNmieuLDKDc4rhvS59sI0Q0Yl+sPSLhnnk
	 dE3cwvi4wQjUs5jfeXAXOAo/HbGs/RkjOB7BiWm6KlxKUH18ZrInjQRTWkSeieSfFHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=F5xo8owI;
	arc=none smtp.remote-ip=68.232.153.233
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.153.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6634B606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 08:20:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6634B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=F5xo8owI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796977224; x=1828513224;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=osn02EzjjKE8sCUylIJzaSTAZG4o2J8HPebzReZLSoE=;
  b=F5xo8owIjnRpkXw3G047dVoERObsP+Z/38uOO7CytjRm5UqKcqHfQicU
   Xk9Rp8eUdmsbv0O+tDHKOqR9eNK8G7+VbC7fNFIwxfBL0M83ucK760TIt
   RuA184vy6BuE4EzMLjRvoj3Hxw0TncJuaoNMxaidi+iP6qEbs/m2Aah8S
   CWAnbqi1BK1FOs9g+6boAsRQw1JBxJD2X8T39hUi3krpY39zMqjSwpqsZ
   6MW4gICzVrlqJtyTaq05QDLGNuX5mawAhGhfwVDXO9tIvpNsngxuGzv7e
   0kDxOQ2wLbZL/omYpTZRPv/1Nvgq+9weBxosQLXBB0vKYdTEvh9a7/6Mx
   w==;
X-CSE-ConnectionGUID: u0Co+uoKS8epyX/PyEQQOQ==
X-CSE-MsgGUID: 2b9krUQjRbyMD8/fFuu46g==
X-IronPort-AV: E=Sophos;i="6.29,91,1794898800"; 
   d="scan'208";a="299184516"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa5.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 01:20:23 -0700
Received: from chn-vm-ex03.mchp-main.com (10.10.87.152) by
 chn-vm-ex2.mchp-main.com (10.10.87.31) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Fri, 11 Dec 2026 01:20:21 -0700
Received: from DEN-DL-M70577.microsemi.net (10.10.85.11) by
 chn-vm-ex03.mchp-main.com (10.10.85.151) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Fri, 11 Dec 2026 01:20:19 -0700
Date: Fri, 11 Dec 2026 09:20:18 +0100
From: Daniel Machon <daniel.machon@microchip.com>
To: <netdev-bot+sashiko@kernel.org>
CC: <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
	<kuba@kernel.org>, <pabeni@redhat.com>, <Steen.Hegelund@microchip.com>,
	<UNGLinuxDriver@microchip.com>, <casper.casan@gmail.com>,
	<netdev@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<haoxiang_li2024@163.com>, <jensemil.schulzostergaard@microchip.com>
Subject: Re: [PATCH net-next v4] net: sparx5/lan969x: remove MDB entries on
 last bridge leave
Message-ID: <20261211082018.7m6jej7tu4eh6t5a@DEN-DL-M70577.microsemi.net>
References: <20261209-sparx5-mdb-bridge-leave-v4-1-baadb8a6d645@microchip.com>
 <179695044522.3148.5053502698543541570@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="iso-8859-1"
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179695044522.3148.5053502698543541570@kernel.org>

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
> 
> Critical: 0 � High: 1 � Medium: 0 � Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [High] Joining a sparx5/lan969x port to a bridge can now fail when the
>   multicast PGID table is full.
> 
> --
> 
> net: sparx5/lan969x: remove MDB entries on last bridge leave
> 
> This patch flushes all driver MDB entries when the last port leaves the
> bridge. It also ignores MDB adds and deletes while no bridge is offloaded,
> which fixes a NULL dereference of hw_bridge_dev in
> sparx5_handle_port_mdb_del(). To restore host groups after the flush, it
> passes the blocking notifier block to switchdev_bridge_port_offload(), so
> the bridge replays its MDB when a port joins.
> 
> > diff --git a/drivers/net/ethernet/microchip/sparx5/sparx5_switchdev.c b/drivers/net/ethernet/microchip/sparx5/sparx5_switchdev.c
> > index 322806fbfe2bb..b63117d7a9805 100644
> > --- a/drivers/net/ethernet/microchip/sparx5/sparx5_switchdev.c
> > +++ b/drivers/net/ethernet/microchip/sparx5/sparx5_switchdev.c
> 
> [ ... ]
> 
> > @@ -207,7 +231,8 @@ static int sparx5_port_bridge_join(struct sparx5_port *port,
> >  
> >  	set_bit(port->portno, sparx5->bridge_mask);
> >  
> > -	err = switchdev_bridge_port_offload(ndev, ndev, NULL, NULL, NULL,
> > +	err = switchdev_bridge_port_offload(ndev, ndev, port, NULL,
> > +					    &sparx5->switchdev_blocking_nb,
> >  					    false, extack);
> >  	if (err)
> >  		goto err_switchdev_offload;
> 
> [Severity: High]
> Can a port now fail to join the bridge because the multicast PGID area is
> full?
> 
> With blocking_nb set, the bridge replays its MDB into the driver
> synchronously during the join:
> 
> sparx5_port_bridge_join()
>   switchdev_bridge_port_offload()
>     br_switchdev_port_offload()
>       nbp_switchdev_sync_objs()
>         br_switchdev_mdb_replay()
>           sparx5_switchdev_blocking_event()
>             sparx5_handle_port_obj_add()
>               sparx5_handle_port_mdb_add()
>                 sparx5_alloc_mdb_entry()
>                   sparx5_pgid_alloc_mcast()
> 
> Each replayed host group that has no sparx5_mdb_entry yet needs a PGID.
> sparx5_pgid_alloc_mcast() returns -EBUSY once every PGID between
> PGID_MCAST_START and n_pgids is in use. n_pgids is 2113 on sparx5 and 1054
> on lan969x. The entry allocation can also return -ENOMEM.
> 
> br_switchdev_mdb_replay() only filters out -EOPNOTSUPP:
> 
> net/bridge/br_switchdev.c:br_switchdev_mdb_replay() {
>     ...
> 		err = br_switchdev_mdb_replay_one(nb, dev,
> 						  SWITCHDEV_OBJ_PORT_MDB(obj),
> 						  action, ctx, extack);
> 		if (err == -EOPNOTSUPP)
> 			err = 0;
> 		if (err)
> 			goto out_free_mdb;
>     ...
> }
> 
> So nbp_switchdev_sync_objs() returns the error and
> br_switchdev_port_offload() undoes the offload. sparx5_port_bridge_join()
> then fails, and so does "ip link set <port> master br0".
> 
> Before this patch blocking_nb was NULL, so br_switchdev_mdb_replay()
> returned 0 right away. Running out of PGIDs then only made some deferred
> MDB adds fail. It never blocked a port join.
> 
> There are a couple of ways to hit this:
> 
> - After sparx5_mdb_flush() runs on the last leave, the first port to
>   rejoin needs a new PGID for every host group the bridge kept. The
>   bridge allows up to hash_max groups (4096 by default), which is more
>   than the PGID area can hold.
> 
> - If the PGID area is full and the bridge holds even one host group that
>   the driver could not offload earlier, every later port join would get
>   -EBUSY on that group.
> 
> Host-joined groups are created from local IGMP/MLD reports sent through
> br0 (br_dev_xmit() -> br_multicast_rcv()). With snooping enabled, which is
> the default, an unprivileged user joining multicast groups on br0 could
> fill the table and stop switch ports from being added to the bridge.
> 
> Should the replayed host group adds tolerate PGID or memory exhaustion, so
> that the join itself is not blocked? The commit message describes the
> replay only as a way to restore the flushed host groups. Could it also
> mention that a bridge join can now fail when MDB offload resources run
> out?

This is intended.

lan966x and DSA also fail the join when a replayed MDB entry cannot be
offloaded, so sparx5 now does the same.  This also needs the multicast PGIDs to
be exhausted already, at which point new groups fail to offload anyway. A failed
join leaves the driver clean.

> 
> [ ... ]
> 
> -- 
> Sashiko AI review � https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209-sparx5-mdb-bridge-leave-v4-1-baadb8a6d645%40microchip.com
