Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826140;
	b=zofM3Mc0M4/5IxWRi1H6xnCOIGO4Pr+Y6joL+ZXBs0pYuS39ggWxqrGbV1EBfiNL0ZfP
	 c2juQSTqlRN8iUULwFnnnhtXIClKzPZdWGHgzS9CnWCdERWjHKOgxxTeEFg5DsgDlWMP/
	 cNEnMwMrXneJxcXwbE0O1QPuixK4sCsvX80YT+DrF/aB1oRw8uakMHn0cyWL+i7BIg0K8
	 sgOQIATP/5MnaXrvOLB+YbbfRTMncNo8SUoM2OXiF8X8ZaiMouxQ8F8/pKKRDfn+1SGyC
	 8DOxoSuZ8ZJzJvF+rOXig97MitX+0bjF0SXBaoxRoCSYEUSbmxaDGGAUasCClnY3qVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826140;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=8DBQdJdLNRh21nEZziVYg31iHD6OGSzZOUZq/N6+EXA=;
	b=GwSvZclwcgEUdkzb+pIsTcJpC8RpNNTzLPOyWUsAr3QMygKqOMSx4WS0SUwg1iNzyKnI
	 oZQ5pTMGIF7DE9AlSJcbizcmzsbVgdGIt2BAesLDgGD6ARhXLlezlfZMLx5ro01Nrtqn8
	 RWUkgVeYuNH8wg7TIH0/lIzwBkIAsi4nJikXQ8d/EqHoHGeuI5rUa4jVWDb6W+Nyg7TyT
	 c4OizMoQRQrvtKCmOycWwVy7/+ftZsapyzmpbHXSVr6Kr9dXzhBEAkJKjPmjbodaLP7Q5
	 +eYYVIa9JdADEKNMlvDwks5OjX8VAGC8iUsaq7tNqarJ6aunCoJe88H7zCvBXMonrZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=U7qMpEgf;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="A5cSR/Bb";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA3A5606A69A
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 14:22:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA3A5606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=U7qMpEgf;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=A5cSR/Bb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796826138;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=8DBQdJdLNRh21nEZziVYg31iHD6OGSzZOUZq/N6+EXA=;
	b=U7qMpEgf3MMUsmWcpTyQIfX5iO2iFXn2hkCRuajNjWqpc3rgs5t/TdLP68jpIjfF0/ho7p
	r6GiQmhs5Zwe6A4v0VALOj8ISiDbuqRiT57wVRWrzxNSN1KbN4+lyGYnyAxl/XcQtaHBQX
	ahsz43CvoStk8YsWFIugFT0UN//hGVM=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-467-NPiUGKjNMfiRlWSoZ5eDmg-1; Wed, 9 Dec 2026 14:22:16 +0000
X-MC-Unique: NPiUGKjNMfiRlWSoZ5eDmg-1
X-Mimecast-MFC-AGG-ID: NPiUGKjNMfiRlWSoZ5eDmg_1796826135
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4a4654add56so6028765e9.2
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 06:22:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796826135; x=1797430935; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8DBQdJdLNRh21nEZziVYg31iHD6OGSzZOUZq/N6+EXA=;
        b=A5cSR/Bb+dL2qdWiQb6XzLuBQajC2OFnDAEHyrP2CdYaH5pz/BMn+vZGF2PPN8KmFQ
         n4suNveCAMMEPGDWNqv/J2u+8mWJVOtTjz9y32Kt9Z+JjECDX+7bbKqDkr25hussrAKt
         +hMjw1E4cSjj+ZA3fs+7fBPfsasjV/WHHyK21YYRg3UyPQH19812iowmrqbLv1hq3GfO
         D/l71xnk78AoqOu+O2fxdxrzERGdZeN2o7I8zHiAYteDtAjBkJv1HchQUdqVgR1HYA38
         co1j8HMuL410dZIXmwUmEg3VWgx1xPdL/hzXvrqVGdDqtGBC90hmcwKW3KGiwIEqLcA6
         djLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826135; x=1797430935;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8DBQdJdLNRh21nEZziVYg31iHD6OGSzZOUZq/N6+EXA=;
        b=HFtuYhInp7RlPVI0D/H2AnhDIig9RxVEgXkUHAxT25Tl5wpz9+n3qRMuZsNE7OCIck
         Tqr0Od4qUkV3cmDGfR5ZkX8v6yUHyH0+Zm5AYDeycvFeiyfyIPzej5WTmuw1YJgjdy7i
         DemD6RdxqoBCHzqlMQ0iur2p5VVdxwMP/nNM9lJzHCoLMqD1BRQNGMMb1024C8yCiSUv
         Fdlx1saLZAN7sn8wlkqbhycJ2+kxeTY5igMXQTRSOsofy3B7U+crvXShv9sa+y+Zy4wI
         bZpcNLHvD+FIWGDcBbBgoYtwOH0ciPc9hCIwq4VA0cYOLdaTj/GDvqbYAtdZSu458T8x
         LWMA==
X-Gm-Message-State: APuU4Z9NlzyPZ6cVvdaejENIAqaMQx/As56+23lNdxVBcYVATtYoMgSE
	s0f/daRDdLFh4+RXWBPsCLHDKQXECdZr3wHyILHJYmUFAWDy7HxfPBdP5fqYyuokJ2LLhYr0zge
	XyH6wQI/as6b18QJ8cw03wtzShGWAMcA09gvNfxWelsAi0h1nq+IqmhNpGA==
X-Gm-Gg: AZFdTZcUmrFTuIWOFejNJ0io33T5rZ8x+6fC5O2tSAbKrRhVa+QA8rPIMLvXk7XbslD
	tR5qd1eeqS4oqud1tgD0g+RWawq66eO1e6YTxCHrgVvVs0yHY0wHZ3Talg8VOBFW8fxWAvVh2aM
	I/Uk3Wa/a2eGA6QvAJVzpn62bD8+7X3sL6AaLgN5IbiBG5Q4IhppLs6hHdGgn1Zrjj+dqagWF7P
	OZQSD5FvQndSmJXjjwy+EBW6XsYMtjrgao7so5qpepRCxKeSGSqhabZCuk3EJJkdGiYDhU4NqT7
	Ra3WRzyjIatfOFGv3DkEYyJuURNY0i4LpZTqsXd6xi2C/TbN76WWgILqgUe8JPUGE2M2croLDGX
	JZPQP6/lX6efM32CFC29dHrm3ytpKOn8cyO4hapSdFxpaKU/1FRJVLJPUQVjJaTYhoNqEf6l1rG
	FzFSAfN79iBo4wMTGxwMoXJKE/4wLrzvDloi156yT6xaY=
X-Received: by 2002:a05:600c:3e14:b0:4bb:be79:27 with SMTP id 5b1f17b1804b1-4bc0ed28b63mr53661875e9.29.1796826135483;
        Wed, 09 Dec 2026 06:22:15 -0800 (PST)
X-Received: by 2002:a05:600c:3e14:b0:4bb:be79:27 with SMTP id 5b1f17b1804b1-4bc0ed28b63mr53661475e9.29.1796826135099;
        Wed, 09 Dec 2026 06:22:15 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11d3ee92sm42233675e9.1.2026.12.09.06.22.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:22:14 -0800 (PST)
Message-ID: <9e9fb1b2-0b0b-4c06-93ab-5acc2a26dbfa@redhat.com>
Date: Wed, 9 Dec 2026 15:22:13 +0100
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v3] net: sparx5/lan969x: remove MDB entries on last
 bridge leave
To: Daniel Machon <daniel.machon@microchip.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>,
 Steen Hegelund <Steen.Hegelund@microchip.com>, UNGLinuxDriver@microchip.com,
 Casper Andersson <casper.casan@gmail.com>
Cc: netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 Haoxiang Li <haoxiang_li2024@163.com>
References: <20261203-sparx5-mdb-bridge-leave-v3-1-835c752ef628@microchip.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261203-sparx5-mdb-bridge-leave-v3-1-835c752ef628@microchip.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/3/26 15:11, Daniel Machon wrote:
> sparx5_port_bridge_leave() clears hw_bridge_dev when the last port
> leaves the bridge. The bridge deletes the permanent MDB entries of a
> port only after the port has left it, in br_multicast_del_port(), and
> the deletes reach the driver from the switchdev deferred work.
> 
> Before this patch, sparx5_handle_port_mdb_del() then calls
> br_vlan_enabled() on the NULL hw_bridge_dev, so deleting a bridge with a
> permanent MDB entry on one of its ports crashes the kernel:
> 
>   Unable to handle kernel NULL pointer dereference at virtual address 0000000000000c10
>   Workqueue: events switchdev_deferred_process_work
>   pc : br_vlan_enabled+0x0/0xc
> 
> Remove all MDB entries when the last port leaves the bridge, before
> hw_bridge_dev is cleared, and ignore MDB adds and deletes while no
> bridge is offloaded. Disable the CPU copy of a host group before its
> PGID is freed, as sparx5_pgid_alloc_mcast() does not reset it for the
> next group.
> 
> The flush also removes the host groups, which the bridge keeps. Have the
> bridge replay its MDB when a port joins, so they are offloaded again,
> and ignore replayed objects of other ports. Flush again if the first
> port fails to join, as the bridge does not undo a partial replay. As
> the replay calls the blocking notifier block directly, set it up before
> a port can join.
> 
> Found by an internal test. Reproduced on a lan9698 EV board by deleting
> a bridge with a permanent group on a single port:
> 
>    ip link add br0 type bridge
>    ip link set <port> master br0
>    ip link set br0 up
>    ip link set <port> up
>    bridge mdb add dev br0 port <port> grp 239.1.1.1 permanent
>    ip link del br0
> 
> Fixes: 3bacfccdcb2d ("net: sparx5: Add mdb handlers")
> Signed-off-by: Daniel Machon <daniel.machon@microchip.com>
> ---
> This is fine to take through net-next instead, if preferred.

It's preferred :) Reason for such choice: broken from day-1, very
late in the cycle, reasonably rare corner-case, relatively invasive
patch.

/P
