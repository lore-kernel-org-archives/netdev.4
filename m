Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796577604;
	b=VoDfP4/6oQKV7cWLni2a+4hldhd67xuLnjpEA/jqhYvwix4xSTzDU/+X796pELSAUPI3
	 34S8bv/zif2BRirvtQgscxoOdjN9Krc63rXgJMgHAK6wZ92XE1yWMWkNiA87Yn9LgVIoN
	 BJEkVzBq5wuU9xYuci8AvY8t6kkG2ERUv3p8/qHbU/+l5837o4mslUoV0a+gpG/tgm4QG
	 unUpgubf+6zb4bJk+fsjyn9ZHqoJUWDH7d3DCbJ7ibMMSPXrGd08l5sudC1F69+I5fJfW
	 EIHh+xNIkhg2Nn4ZksyPV62AlS49VR1qClaFIZdSueqQYTuPgH1LSUnlLsLKyXFBIuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796577604;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=XMwy2wK3hdhHQGQsNpcVh/ornpn27+KpaiBrU0E/Dfo=;
	b=NjjRKuS5LPKMZBYk7Sn5sN4JYcxeiz4c40O98JdeW88Tkw6LGOOqzz6e9aw2g9azTsGn
	 o01wQUtpNoKZ2QcMTyzxt79coJXXk+58mGuA4miJLyhs63C5dkduODhcmXsBpAvUyhrJQ
	 5/g3p9nKec7GUGFvHObxpSm6n2qGhxI+B9q/GTchV3VSi5y2/pdIh7S652dr7bGGr50s3
	 Bz+H1OugsKRh5rd9vOPPHk+RAu54yrTTLtsbe/VQnXnMvMJaU2ZWTs1BUeEymq9BcssBd
	 VVsjCTxrFKRcUdKvYCW5ZcNBHX0rD40DgXx/fHE8y+Td2CG/Ggcysxo9Z0qxcwkshSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UQR6nk9o;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D90E6606A31F
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 17:20:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D90E6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UQR6nk9o
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb72b6e1b2so2018955e9.2
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 09:20:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796577602; x=1797182402; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XMwy2wK3hdhHQGQsNpcVh/ornpn27+KpaiBrU0E/Dfo=;
        b=UQR6nk9otPslLLsoQiRsDYGpjgCkFSVRVzjp7Fax7zEcA0GYLKkhEIWRhF/nxZ9wPj
         /9FUfCALI97bLhlgsrAIeODlmum+BveHvRO2RaiNuBYTCLvRc3RdwrfrPLj4QWnld1ts
         LLhmG4TNbB7gVVLYoU6/ryfncvSDBrmg7R3q5F7HHLpvlRF49xUod8WsZLwwKKerpdN7
         7wa4RALLc5dFlJSlWnkmFa/75m6NdRZFjzjWEtarHgLEV3xlXhN6Q1PrH/Rv/HVCtbEB
         PfF+wF1aRAn+pyX/H2W1qLfR8Q1AmK3b83gcX1vgq7+iwEi/rQE3fpTtxMOCzLYIMyx8
         DCnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796577602; x=1797182402;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XMwy2wK3hdhHQGQsNpcVh/ornpn27+KpaiBrU0E/Dfo=;
        b=O+/KsunihFl7AzDOiJpn7nCn5xhufhrdMn+IFB/iMM19kf939wLAPSkhdvH/oVGRN0
         eaqEFIle50A5FwE7/9eNNjbzppB916CGS9Gv7rfOWuHczVqrdDwOzu2imzXQGLQz1ZxD
         jkiIsVnC1VLgOo5FJBOB1gDtsxsVpm6aGh5s2kVTOK5cverZLbgKiNU8piG1owrAu/2+
         tiW6SvJyzV8AHvMn7Q208Y4mTGpsNqYhO9ctqcGK3NBj5EIsGlnOBtWp6lrX8tPxhD0U
         WGSrQbJgAqKNZW9Cfb1WuvvYUbK4UnkLXvLeOP6i7qqoeHJJtLmc3aMRf9aoCX27TQYI
         tEuw==
X-Forwarded-Encrypted: i=1; AL+hErHMJGucjKyy1V75noUDsNzDLUblIJjpCzinMO9umLgJtQBjgMPJlBEOiX/ECbm9ZbVE/os2Y3s=@vger.kernel.org
X-Gm-Message-State: APuU4Z/RN0x6Rq2fvqOJ0G97cwrcKj9hTN0eJRyS+vJss6/XSWBDixQ1
	5v5ZIDC2dCC5rojSg2jrwOmga5YCG2WL2tIIskZWupU4xz3zn+FMPcjE
X-Gm-Gg: AZFdTZeQHVRdC9qtc1AjVIpXEr88uAkA0Yy+iFwZaRU1vV9TI2zhGJg04um0Q/y/YDu
	pKjPProsr1clqisG5tsMbim5LoCCiilUd53R3GtRBLxzTQoZ3tEfMjxZADX9kP88OD+JiXA6eZT
	Sw5hOCF37jMmCttCFS8e5BfJLJHiJwSz8o7SWV3hqlFveQuVNpPyLM+uZKn9cF3TIeQF6uaXKQ6
	ar0JVxnG2RfeJUfuLjZ3UWBKjU5q+ZpIx+oo2jdRkA7ohtmnvWl+JPupwZq4RHy8kTbZ6k0m6id
	Y3kOZ1dMs8w4k70Bmre1S4Gm+wmNyYeffpgCkwIT3xcwfoilWrMCVw0KsaMkCGNTzP8vRJnZrmk
	CERDrC9qTJjhZsV2XFHxlLoTtnX2SX90AjitcP19lzD0L0bZQXtFp1IfNtzbWwwaUQN45pP4y5R
	mQelhOaos7JurDILpAQiptBphmT+THEqggZLfQm9pkY9kGtBuhzYNvuctlWmEMr04dWHBdPUS4u
	tvahguHzTy72pmrTF/TbCtcGBBIapqw7dmVPQZOHeKE/EMENfYo01FvaUcY3pOKNCsM2rbouXHc
	YcCxX4DHWKDV4kp4kw9RK+kojZr5iWs4EsuWIPpsDP4=
X-Received: by 2002:a05:600c:5d2:b0:4bb:b20d:bc4f with SMTP id 5b1f17b1804b1-4bbf109ba7dmr78567295e9.1.1796577602122;
        Sun, 06 Dec 2026 09:20:02 -0800 (PST)
Received: from skbuf ([2a02:2f04:d204:2901:9a7e:f3cf:f681:8e3a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17b54f3sm83598345e9.2.2026.12.06.09.19.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 09:20:00 -0800 (PST)
Date: Sun, 6 Dec 2026 19:19:57 +0200
From: Vladimir Oltean <olteanv@gmail.com>
To: Julius Bairaktaris <julius@bairaktaris.de>
Cc: Andrew Lunn <andrew@lunn.ch>, netdev@vger.kernel.org, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Alvin =?utf-8?Q?=C5=A0ipraga?= <alvin.sipraga@analog.com>, Stanislav Fomichev <sdf.kernel@gmail.com>, 
	Linus Walleij <linusw@kernel.org>, Florian Fainelli <florian.fainelli@broadcom.com>, 
	Florian Fainelli <f.fainelli@gmail.com>, Pawel Dembicki <paweldembicki@gmail.com>, 
	Tobias Waldekranz <tobias@waldekranz.com>, Daniel Golle <daniel@makrotopia.org>, 
	Russell King <linux@armlinux.org.uk>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2 0/7] net: dsa: bridge numbers across switches
Message-ID: <axWZAlNxFFH4Vko6@skbuf>
References: <20261206100504.1409651-1-julius@bairaktaris.de>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261206100504.1409651-1-julius@bairaktaris.de>

Hi Julius,

On Sun, Dec 06, 2026 at 11:04:57AM +0100, Julius Bairaktaris wrote:
> This is the bridge-number half of v1, split off at Willem de Bruijn's
> request. Patches 1-3 of v1 (offload_fwd_mark at xmit) are superseded by
> "net: dsa: FDB events and tagging after a port left its bridge" v4:
> https://lore.kernel.org/all/20261206092438.95580-1-julius@bairaktaris.de/
> v1: https://lore.kernel.org/all/20261128165206.3248835-1-julius@bairaktaris.de/
> 
> DSA hands out bridge numbers across all trees; a bridge with ports in
> several trees has one number, and each switch has a limit
> (max_num_bridges).
> 
> 1. dsa_bridge_num_find() returns 0 from a tree that offloads the bridge
>    without a number, and a later tree then takes a second number for
>    the same bridge.
> 2. A switch that joins a bridge another switch numbered gets the number
>    without a check against its own limit.
> 3. On 32-bit, mxl862xx can take number 32, past the end of the bitmap.
> 4. A bridge loses its number when its last port in one tree leaves
>    while another tree still uses it.
> 5. Every join overwrites the tx_fwd_offload of the shared struct
>    dsa_bridge, and mv88e6xxx then skips the PVT remap on leave.
> 6. A failed join is undone with dp->bridge still set and the bridge as
>    it was before the join, so mv88e6xxx keeps the port in the bridge's
>    port VLAN maps, and the port keeps the bridge's learning, STP state
>    and VLAN filtering.
> 7. Trees, ports and switch notifiers are added and removed under
>    dsa2_mutex only, while bridge code walks them under rtnl_lock().
> 
> 2-4 were found by an LLM review (Claude), 1, 5, 6 and 7 by the reviews
> of v1 and of this version. Tested in QEMU (x86_64, KASAN, lockdep) with
> dsa_loop changed for the test (switches in up to three trees,
> per-switch bridge limits and ageing limit, a sleep in its cross-chip
> bridge callbacks and teardown; not part of this series), on veth
> conduits, one run each:
> - three trees, the middle one without numbers, a bridge with a port in
>   each, the port of the first tree taken out, a new bridge created
>   there: on net the new bridge gets the number the third tree still
>   uses; with the series the next free one (1 and 4);
> - the bridge numbered by the third tree, then joined by the second and
>   the first: on net the first tree gets a second number (2 against 1);
>   with the series the third tree's (1);
> - two trees with limits 31 and 1: on net the second is handed bridge
>   number 2; with the series its port is bridged in software with "Range
>   of offloadable bridges exceeded" (2);
> - a join to a VLAN-aware bridge that fails in
>   dsa_port_switchdev_sync_attrs() (bridge ageing time below the
>   switch's minimum): on net the driver's leave callback runs with
>   dp->bridge still set, and the port is left learning, in STP state
>   disabled and VLAN filtering; with the series the callback runs with
>   dp->bridge NULL, as on a normal leave, and the port is back to no
>   learning, forwarding and no VLAN filtering (6);
> - unbind/bind of one switch against bridge join/leave on the other
>   tree, 20 ms sleeps in the cross-chip callbacks and teardown: on net a
>   general protection fault in notifier_call_chain() from dsa_broadcast(),
>   calling through the freed switch's memory, within the first seconds; with the series 704 unbind/bind and 944 join/leave cycles in
>   150 s, no splat (7).
> 3 and 5 are from reading: dsa_loop has too few ports for 32 bridges and
> no PVT.
> 
> I used Claude (Anthropic) to help write these patches.

What problem are you really trying to solve here? What made you write
these patches?
