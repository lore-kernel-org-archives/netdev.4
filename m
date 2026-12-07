Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.153.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796637476;
	b=eLAc9Q4wwVfEm+/4un8HnXVuRy1gbrCkNzJtwFPYG0y0fwCnv3bKCYCHxD8Ync6R8yUE
	 NxEw/I4RESQS37mspPSfrbbx4gYt20LwhyYyHpceSr5F8HwFlXBXYtRp4mW5zNOVeEOCx
	 f8xOp6nZEx+in2QWxA2sQutsqGHxM/pJ3L2vqgEC5KEbzegHtc5nmmMkt0MVLPNWUETuH
	 llxI0s+H9qbcYPrO2i/9oHvd6f+SA7gAeB6ybIy29EZ9vU2hTdzBlGqpWAGXF1qusZPMl
	 zz2OPq4HK1Goa3cEXvugr5MPqo6Cap6rKRRdKBrRhsoCoQR5kHBfDD1Mjhpp9dC5UDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796637476;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:Date:From:To:CC:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=8rrhqQdkGKT/zojqfQ8TDYKCvE5nW+qZZuBuZ8FkJs4=;
	b=GkIF9+oZ3bfBtqhjCe640MNmCJvs2Zu+gUVPLSHZ+iuJuz1Ws8MaXOSUGjE5RiNMj0Bi
	 TD0IC8ioZFqhNpZIkN5qJNZXUH0spwvpeKfohQpBIKubj/SWT1Ut/EpDgupJA215AXyua
	 d0TAgWxzd6FQS36s3vyCDAqlJR/OL/oCJSy/W++AmjU//k5VISbHVPTd7aI/SYOn35NAs
	 45gNuTiFZ9dn2TZPVh3ipFmH2/o4+EoTjcWvysKdRG1Ann4s/L3p9vbhXM4nahctWVA7W
	 hUyvDHystnZKwMg8d7ofL6Zj5nGuCH6YMZTYbLkRxAXAy9VWjqHuFX8tKXcorPdsU5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=olBAK7D4;
	arc=none smtp.remote-ip=68.232.153.233
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.153.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9C1A606A31D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 09:57:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9C1A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=olBAK7D4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796637475; x=1828173475;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=UFSkaNGiT3xYTXTf8M5/w+xJYhX2o4YGASmPKHoiUtM=;
  b=olBAK7D4q32OtDrb8GamoOyRpLyld4ETPctVSbG5WTOzgyFgL//YJb3z
   GQ96duxXVA0432iVpzTDePtZy1mQTduY7yK7hoR7/w2E6HcJcsWrarzxU
   Ye6skndjjWUil+t+sCgC9ObhxSspxjEks+oC7IyUZLO6nleZqO+b4oHta
   WMxf+9vXhcU6Ey1zxzhaEsSBkd6Y02S3PSKe9mwkfuSf4V4vrfzM3MF9Y
   VPPVd0ss9ao82HsjfIGtyJrMYPPkra/ZkahB+EHUse7IZthtNExInxPgz
   /3FI0YPNR6g7dJdKnk8+CVdnWpHNTnkSNNWbj58VxPfnNjzYfHDnpKkU0
   Q==;
X-CSE-ConnectionGUID: wKzs98iCQMK8WjiV5ZDr/A==
X-CSE-MsgGUID: QqbNivwsT725x3Lj18YXrw==
X-IronPort-AV: E=Sophos;i="6.29,83,1794898800"; 
   d="scan'208";a="78471957"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa1.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 07 Dec 2026 02:57:55 -0700
Received: from chn-vm-ex03.mchp-main.com (10.10.85.151) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Mon, 7 Dec 2026 02:57:54 -0700
Received: from DEN-DL-M70577.microsemi.net (10.10.85.11) by
 chn-vm-ex03.mchp-main.com (10.10.85.151) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Mon, 7 Dec 2026 02:57:52 -0700
Date: Mon, 7 Dec 2026 10:57:51 +0100
From: Daniel Machon <daniel.machon@microchip.com>
To: <netdev-bot+sashiko@kernel.org>
CC: <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
	<kuba@kernel.org>, <pabeni@redhat.com>, <Steen.Hegelund@microchip.com>,
	<UNGLinuxDriver@microchip.com>, <netdev@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <kees+treewide@kernel.org>
Subject: Re: [PATCH net-next] net: sparx5/lan969x: hold mact_lock while using
 a MAC table entry
Message-ID: <20261207095751.u67ytggvgzu5l5sz@DEN-DL-M70577.microsemi.net>
References: <20261204-sparx5-mact-entry-lock-v1-1-2a438292ba56@microchip.com>
 <179647570400.3146.1153202833157638420@kernel.org>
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
In-Reply-To: <179647570400.3146.1153202833157638420@kernel.org>

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
> 
> Critical: 0 � High: 0 � Medium: 1 � Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] The patch fixes a real memory-safety bug, but its routing
>   understates that.
> 
> --
> 
> net: sparx5/lan969x: hold mact_lock while using a MAC table entry
> 
> This patch keeps mact_lock held in sparx5_add_mact_entry() and
> sparx5_mact_handle_entry() for as long as they use a software MAC table
> entry. find_mact_entry() no longer takes the lock itself and now asserts
> that the caller holds it.
> 
> > In the first gap, the MAC table pull can reap the entry as aged,
> > because MAC_ENT_LOCK is not set yet. In the second, the FDB work can
> > delete it through sparx5_del_mact_entry(). For a host entry, whose port
> > is a PGID, the reap also indexes sparx5->ports[] out of bounds.
> 
> [ ... ]
> 
> > This is in preparation for LAG support, which follows in a later
> > series.
> 
> [ ... ]
> 
> > This does not fix a regression, so it is targeted at net-next.
> 
> [Severity: Medium]
> The code change itself looks correct. Should this go to net with Fixes:
> tags instead of net-next, though?
> 
> The gaps described above look like use-after-free bugs in the existing
> code, but the commit message doesn't say so.
> 
> sparx5_add_mact_entry() is called from the FDB work on sparx5_owq.
> sparx5_mact_pull_work() runs on sparx5->mact_queue. These are different
> workqueues, so the two can run at the same time. Before this patch, the
> add path could race with the reap like this:
> 
> CPU1 (FDB work)
> sparx5_add_mact_entry()
>     list_add_tail(&mact_entry->list, &sparx5->mact_entries);
>     mutex_unlock(&sparx5->mact_lock);
>     sparx5_mact_learn(...);
> 
> CPU2 (MAC table pull)
> sparx5_mact_pull_work()
>     /* flags == 0, neither MAC_ENT_ALIVE nor MAC_ENT_LOCK set */
>     sparx5_fdb_call_notifiers(SWITCHDEV_FDB_DEL_TO_BRIDGE,
>                               mact_entry->mac, mact_entry->vid,
>                               sparx5->ports[mact_entry->port]->ndev,
>                               true);
>     list_del(&mact_entry->list);
>     devm_kfree(sparx5->dev, mact_entry);
> 
> CPU1
>     if (mact_entry->flags == 0) {
>         mact_entry->flags |= MAC_ENT_LOCK;
> 
> The final read and write of mact_entry->flags then touch freed memory.
> 
> Host entries are added from sparx5_switchdev_bridge_fdb_event_work() with
> sparx5_get_pgid(sparx5, PGID_CPU) as the port. For those, the reap also
> reads past the end of sparx5->ports[] before the free.
> 
> The pull path has the same problem. sparx5_mact_handle_entry() read
> mact_entry->flags & MAC_ENT_MOVED after dropping mact_lock. By then,
> sparx5_del_mact_entry() in the FDB work could already have done list_del()
> and devm_kfree() on that entry.
> 
> Normal FDB add and ageing activity can reach both paths. Would it make
> sense to describe them as use-after-free and add tags like these, so that
> stable kernels get the fix even though the LAG series also builds on it?
> 
> Fixes: b37a1bae742f ("net: sparx5: add mactable support")
> Fixes: 9f01cfbf2922 ("net: sparx5: Use Switchdev fdb events for managing fdb entries")

It has never been reported or hit in practice, only triggered by injecting a
delay, so I routed it to net-next as part of the LAG preparation.

Apparently my contest check failed me and it conflicts with another pending
patch ("net: sparx5/lan969x: don't report host FDB entries to the bridge"), so I
will rebase and resend once that fix lands in net-next.

pw-bot: cr

> 
> -- 
> Sashiko AI review � https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261204-sparx5-mact-entry-lock-v1-1-2a438292ba56%40microchip.com
