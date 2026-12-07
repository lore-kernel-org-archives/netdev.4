Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.153.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636850;
	b=4dYPfNMLwyxFNCl4LV+wGC6+pwIVgg/9Bs0PRjA0xQUlK6MM5H4DDXS408Qcj6wXLLFo
	 5V6+aSj3X/xhEEQsGul2fNQCv4dLTDj6zm1JOkdmqy/XDJUNxvh3MMOf8UAL+x+tXOoEH
	 5HuJwb/fCD9gjKqfZvcTaV1xgOtmIhnHJgHpK+z81pPazqyvXQYPwGvesu8Jyq4dsqgWS
	 uI6YUV+In8x+/kgot7Y0KQ4X5Cpyx8CtEM+Il6KxXLJGerRKEN6gmzQ7SOj31PR8omstT
	 gLsiF39U70uyZgyyV1DNVFBV4OflQCffpSVo/A5jjhqrsM/YPqVCKKF3yeZ88QsNOQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636850;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:Date:From:To:CC:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=LA4OVS5S0v53krNI3SnF9VIrvKScYA2Wwczch7Rksag=;
	b=kPGpnhRWp/QcEb3Jx2si4To7ti5+n8boh7qFFOzmsKI/zgoVmEEMZdErJ19jhLwlJyHa
	 qrLZvsxXLqL19iFZGNQmwtO0Ipka7bPRxi0tgN9edLnWAthtDIvHCB2sRNuGzZJNfegfD
	 pzxIWbO1cuH7+jHyQY/AjZ1NFuTfL6yyv4i0rzrjX1iE3o7aYTpR7knzvoknA3nrgL0JU
	 jdMo+idRsnHrP5/6S1Pa7zVNPeneTxVc/4USv+OIOyOgqyPbuVdxJVkB1foNEQ/A5zxhl
	 c4J5+LzRyp+8W93PokxgxfujF5/XqvHxCiyXtdI1lS/dATxSK2Rqf2mOjVn8nupjcOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=bMhpnpkB;
	arc=none smtp.remote-ip=68.232.153.233
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.153.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE7A2606A333
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 09:47:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE7A2606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=bMhpnpkB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796636859; x=1828172859;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=FQVi7wzmrJi0z+iDcikyzM6zVdH4VQBBBPbHUsSTKDA=;
  b=bMhpnpkBHWqXTXy3xTr538R5FNmxLDTr38qzu1DiMGQMkwAptQCKNxMA
   R4Mi08dhGorcPaKtsjiqQ0OreYICvHhCjt70aKGO0StMif3zxQuUz3E8N
   R0Ke3ekJgVTb1o0xJ7cUDjyghxGwRWdoZro0HQihDxU3bkQIZE7k9/RXo
   RcwAgRWix7NtETVWopPaqnOttW0oQCMWx4/daD/uoMzPowNlsfF1Mo8f1
   DZvtVGcuQsyJgi3WRbV9efZQAaBAfdG7rS4YX5Zhcb/b7cA/tMgQgn/u8
   9oQOG331vaChJh0B2kBvrCgQpqev32OVu6gWHX2nq4WesPUrOjNLkslxO
   Q==;
X-CSE-ConnectionGUID: 7nsmQdbnQlug3KPM6GebEg==
X-CSE-MsgGUID: ZfkX0CXGS6mDYyALWAqFAg==
X-IronPort-AV: E=Sophos;i="6.29,83,1794898800"; 
   d="scan'208";a="298960564"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa5.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 07 Dec 2026 02:47:38 -0700
Received: from chn-vm-ex01.mchp-main.com (10.10.85.143) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Mon, 7 Dec 2026 02:47:28 -0700
Received: from DEN-DL-M70577 (10.10.85.11) by chn-vm-ex01.mchp-main.com
 (10.10.85.143) with Microsoft SMTP Server id 15.1.2507.58 via Frontend
 Transport; Mon, 7 Dec 2026 02:47:25 -0700
Date: Mon, 7 Dec 2026 10:47:25 +0100
From: Daniel Machon <daniel.machon@microchip.com>
To: <netdev-bot+sashiko@kernel.org>
CC: <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
	<kuba@kernel.org>, <pabeni@redhat.com>, <Steen.Hegelund@microchip.com>,
	<UNGLinuxDriver@microchip.com>, <casper.casan@gmail.com>,
	<netdev@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<haoxiang_li2024@163.com>
Subject: Re: [PATCH net v3] net: sparx5/lan969x: remove MDB entries on last
 bridge leave
Message-ID: <20261207094725.tikq63llzovrerew@DEN-DL-M70577>
References: <20261203-sparx5-mdb-bridge-leave-v3-1-835c752ef628@microchip.com>
 <179639723737.3146.2801107171885145585@kernel.org>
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
In-Reply-To: <179639723737.3146.2801107171885145585@kernel.org>

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 (1) · Medium: 1 · Low: 0 (1)
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] The patch flushes all MDB entries, host groups included, on
>   the last bridge leave (sparx5_port_bridge_leave(),…
> 
> Pre-existing issues:
> - [High] This problem wasn't introduced by this patch, but
>   sparx5_register_notifier_blocks() registers the atomic switchdev…
> - [Low] The new ctx filter in sparx5_handle_port_obj_add() (`if
>   (info->info.ctx && info->info.ctx != netdev_priv(dev)) return 0;`,…
> 
> --
> 
> net: sparx5/lan969x: remove MDB entries on last bridge leave
> 
> This patch flushes all MDB entries when the last sparx5 port leaves the
> bridge, before hw_bridge_dev is cleared. It also ignores MDB add/del while
> no bridge is offloaded. To restore host groups, it has the bridge replay
> its MDB on join and filters out replayed objects that belong to other
> ports.
> 
> > diff --git a/drivers/net/ethernet/microchip/sparx5/sparx5_switchdev.c b/drivers/net/ethernet/microchip/sparx5/sparx5_switchdev.c
> > index dac4dd833127a..5bd5d3474e54a 100644
> > --- a/drivers/net/ethernet/microchip/sparx5/sparx5_switchdev.c
> > +++ b/drivers/net/ethernet/microchip/sparx5/sparx5_switchdev.c
> 
> [ ... ]
> 
> > @@ -227,8 +256,10 @@ static void sparx5_port_bridge_leave(struct sparx5_port *port,
> >  	switchdev_bridge_port_unoffload(port->ndev, NULL, NULL, NULL);
> >  
> >  	clear_bit(port->portno, sparx5->bridge_mask);
> > -	if (bitmap_empty(sparx5->bridge_mask, SPX5_PORTS))
> > +	if (bitmap_empty(sparx5->bridge_mask, SPX5_PORTS)) {
> > +		sparx5_mdb_flush(sparx5);
> >  		sparx5->hw_bridge_dev = NULL;
> > +	}
> 
> [Severity: Medium]
> This flush also removes the host groups. The commit message relies on the
> MDB replay at the next join to bring them back. Is the replay guaranteed
> to happen?
> 
> br_switchdev_mdb_replay() returns early when multicast snooping is off:
> 
> net/bridge/br_switchdev.c:br_switchdev_mdb_replay() {
>     ...
> 	if (!br_opt_get(br, BROPT_MULTICAST_ENABLED))
> 		return 0;
>     ...
> }
> 
> Turning snooping back on in br_multicast_toggle() only calls
> br_multicast_open() and br_multicast_enable_all_ports(). Nothing replays
> the MDB to switchdev.
> 
> For example:
> 
>   bridge mdb add dev br0 port br0 grp 239.1.1.1 permanent
>   ip link set br0 type bridge mcast_snooping 0
>   ip link set <last sparx5 port> nomaster   -> sparx5_mdb_flush()
>   ip link set <port> master br0             -> replay skipped
>   ip link set br0 type bridge mcast_snooping 1
> 
> After this, the bridge MDB still has the host group, but the switch has no
> PGID/MAC entry and no CPU copy for it. sparx5_port_bridge_join() unsyncs
> the standalone mc list. Would the host then stop receiving this group's
> traffic from the sparx5 ports?
> 
> Before this patch, the host group's hardware entry was not touched on
> leave, so this sequence kept working.

This depends on disabling multicast snooping, which sparx5 does not handle. It
ignores SWITCHDEV_ATTR_ID_BRIDGE_MC_DISABLED, so the hardware is already out of
sync with the bridge while snooping is off.  Before this patch, the host entry
survived only because nothing was ever removed. The same entries leaked on every
bridge delete.

Toggling snooping will be handled properly once support for that is upstreamed.

