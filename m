Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798048530;
	b=R+q4sod6YX/MnE5v7rQqD8jjOvZnaUO583heDIvMCWvmmW2/rNaBSnapfEBFM3lTP5io
	 /b04m9alAHe/r4KiAcA7omjBafNveE1lWMZelpk+YPX0aPgB2U/pUUs3dj0MGisykOlXQ
	 zZ4Dqtmjk2vjAHreiTjaRBKoJsw9nVFTg5ylN4rL3oOXQ7xDpGn+EozD1ZezTdSX457Cs
	 nUeY2dwIlYiV/LRPgy0BeOEmZ85aHhAG4VTQ0HlrvuLAauWQNf1ftUT7ERlDgC3YhWHJ8
	 Tn0fTtevXTbwunqqNajOQbWq/KEUzzBI14shqxtAxHsYZHEefYqQJMg8FbkCDP7CH0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798048530;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=06gOyjQbwudqzO25EldDWjYuS5NhJE5uPfpuCXGQh3A=;
	b=en9bI+x/Dw/yvWvhm/s0ECVH7IpzyrW3AGad+a9Y05nxqAIsrA9XNFCQNJZ8D2voqek5
	 lwFip+HHzwH8OEx6Vh+HEJh7QK9SqLj0oCFNSHNq5d8X3IFqw18kyMj9TDlcKTrEggMSR
	 zEf8GpEOKOYNG1HB2h1v+gC+O0bDFJQR9LjUKfeiekFikhCz4QjrJ/am8WSVrQB5pA01S
	 DVVJe8nsRZP9TyPO3kwHaODsC/XsouMZssfotTsE7N39SYvQVpOhXBHoRBPmhIzBvyPCY
	 XGw4SOiF2PtEf4bClEK7CwzGJyIINOcPaVyTGY6ENgsVIPbikG6S3BfTQ//KQrvOVAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dama.to;
	spf=none smtp.mailfrom=dama.to;
	dkim=pass header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=E1VILKim;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47075606A31A
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 17:55:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47075606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dama.to
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=dama.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=E1VILKim
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8dfd7870927so1228411b3a.1
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 09:55:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dama-to.20260707.gappssmtp.com; s=20260707; t=1798048529; x=1798653329; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=06gOyjQbwudqzO25EldDWjYuS5NhJE5uPfpuCXGQh3A=;
        b=E1VILKim8bRNnnpmCvOOT6AsLpifhlCs9QRFYxoeHmXBVym7J4P/h1RN6CYBr9pnQK
         7QHLWiIHm+WQBsFa4ZU5jUcibqOy08Xa45Y0BEdYSbkv2J9BwTU9HgFYTKt2aC5Ogo8K
         y44APXhxyVxZtz29rkYxpm+I92sBPvPGlq8n+fq/UoLGzZ9LawI6EFnUBLbLmcxcnopa
         66sM5x1AvmGnFu4Yf02WqseloZ9xHX5fUkgN5yhYDYZgncXseoE1f+6EOXE6oGphaP1c
         YVOvX3j86bWN0TYzHw+VVDMfqzMrcO4+h7Ic4LWAFb//Y4qEQj3J56S7GlLMIkGAzrqD
         vhCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798048529; x=1798653329;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=06gOyjQbwudqzO25EldDWjYuS5NhJE5uPfpuCXGQh3A=;
        b=i7D9ZZSj9SOUlzRzc256f/XbFh0rK43I7DqriaUwILg451zGiCvyL341jKSJtSo0nl
         vMab6x5LxxE40SYFo33xyjTMDq5Z3j2ZrFvLs2ZR8QkAykLiyWgZ+/4hWwhL3lzgKPSJ
         8StbiJLQNlwiMAQtxuZ4aL06HcraI1ZBK6Zj1gAk88NYeGpP1aQMo53K52AKA5TkaRDw
         Qu0UDMBeGZ4eI4B//0eixlVzg+r75K0HwxXPkwnCZd7bjiLPMRiAT+i+YKgkPLoaOUfu
         xQx9u55ZwaWtkG3IiGbZJSMd5CFCGJhdvj9823kF5d2sYk2R3zx/hWDc1RaGeIbLEj7K
         Tbyw==
X-Forwarded-Encrypted: i=1; AL+hErHgy6qPzM9Dak9PZrOi1TK7UfkgXw5ErRYhjD7ESIfs9Mz1yRIPs0/zZWXZB6FZdRo3mIdsnNI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEFKnPis7k0l+Kx9bFfj1FihBz7ucTbpTzEExkALJzijO2kb7hJ
	T/vGq4TR47pycfZe+64V+ewJIBpAJJoy+5FQopFJXk6nwhjGEk9mCI/1J5BS3P8YufQ=
X-Gm-Gg: AZFdTZfYG8bLQAz0rDRt+ecLzzEyikph6a/L9+58E5vV/dUQP5Lv4i1DkoeytBwl11h
	13oRXg7ybS4KrF5Rd+8u5hzKZkAqXutTedLvYJd789obKG8b8AF/TVa8+BdddyInSJYRI6eCPFc
	cwoYmeE3ouyFrNUIlVvXg+xg2DaH6v7ep/DOe2h1miSfuLV74Vr1obBXulG6nV8D+xWi6kQK6Uq
	Ob45GhazREWH1Ag/0HbaD2eiIfScGSqVGyaryutBE1PC+j9SZGBQ+0nV3TkBTW3wh3UfX7juLmq
	vb1xyFHFkHv3zdtNZmL8l8Baumyw6pCcLJqexa3GFO2dEoWYMEPBM1hMWX14haPw2ObNoSevGzJ
	EqOIYp7D4yrf6IPl/FqPcxOnXBIksg1/2/qoLkE/yE5PibLILz0T0KdfiHkqE34bWrqToZhulBy
	hXiiMWkyoqjJ7M39f1RN6E+nV3b6trb/qs2rqOE4ECNk/X5XO9KopPQy8Qig+7y/e5afjtWVB0H
	2Qz7XrXzlFMvBaaIYB+M7eBIIw3m2GnsNARLPv/UrCnzssXcuc0QEh4ynjex3FGnjcPcAs68zA8
	ALW128pQusTB5l5+cxWXrtk+ZZJv6yA2qcR6q9+XbyB32+aLwvahSlbtdIsM+5Wa
X-Received: by 2002:a17:90b:2809:b0:3b4:fcba:8f7d with SMTP id 98e67ed59e1d1-3bbbb485b25mr5480505a91.29.1798048529454;
        Wed, 23 Dec 2026 09:55:29 -0800 (PST)
Received: from localhost ([2a03:2880:2ff:56::])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097ed7sm11328471b3a.7.2026.12.23.09.55.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 09:55:28 -0800 (PST)
Date: Wed, 23 Dec 2026 09:55:27 -0800
From: Joe Damato <joe@dama.to>
To: Jakub Kicinski <kuba@kernel.org>
Cc: davem@davemloft.net, netdev@vger.kernel.org, edumazet@google.com,
	pabeni@redhat.com, andrew+netdev@lunn.ch, horms@kernel.org,
	willemb@google.com, razor@blackwall.org, daniel@iogearbox.net,
	sdf.kernel@gmail.com, bobbyeshleman@meta.com,
	xuanzhuo@linux.alibaba.com, amritha.nambiar@intel.com,
	michael.chan@broadcom.com
Subject: Re: [PATCH net 1/4] netdev: qstats: check netif_device_present()
Message-ID: <aywLD4SQpqraxi00@devvm20253.cco0.facebook.com>
Mail-Followup-To: Joe Damato <joe@dama.to>,
	Jakub Kicinski <kuba@kernel.org>, davem@davemloft.net,
	netdev@vger.kernel.org, edumazet@google.com, pabeni@redhat.com,
	andrew+netdev@lunn.ch, horms@kernel.org, willemb@google.com,
	razor@blackwall.org, daniel@iogearbox.net, sdf.kernel@gmail.com,
	bobbyeshleman@meta.com, xuanzhuo@linux.alibaba.com,
	amritha.nambiar@intel.com, michael.chan@broadcom.com
References: <20261222163753.84577-1-kuba@kernel.org>
 <20261222163753.84577-2-kuba@kernel.org>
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
In-Reply-To: <20261222163753.84577-2-kuba@kernel.org>

On Tue, Dec 22, 2026 at 08:37:50AM -0800, Jakub Kicinski wrote:
> Switching the mlx5 eswitch mode re-inits the registered uplink netdev.
> Neither rtnl nor the instance lock are held the entire time, so
> a user request may hit a half-initialized device. The expectation
> appears to be that detaching the netdev blocks any user request.
> Check netif_device_present() in qstats.
> 
> We've seen the following crash during development when monitoring
> system tried to poll qstats while something else was changing eswitch
> mode:
> 
>   BUG: kernel NULL pointer dereference, address: 0000000000000368
>   RIP: 0010:mlx5e_is_uplink_rep+0xc/0x40
>   Call Trace:
>    mlx5e_get_queue_stats_rx+0x1d/0xb0
>    netdev_nl_stats_queue+0x248/0x2c0
>    netdev_nl_qstats_get_dump_one+0x2cb/0x360
>    netdev_nl_qstats_get_dumpit+0xae/0x220
>    genl_dumpit+0x3e/0x60
>    netlink_dump+0x24e/0x510
>    __netlink_dump_start+0x27d/0x340
>    genl_family_rcv_msg_dumpit+0x9c/0xc0
>    genl_rcv_msg+0x156/0x200
>    netlink_rcv_skb+0x129/0x170
>    genl_rcv+0x24/0x40
>    netlink_unicast+0x291/0x3c0
>    netlink_sendmsg+0x308/0x3a0
>    __sys_sendto+0x143/0x1b0
> 
> Same crash was reproduced on net-next. Let's block requests to detached
> devices like most of rtnl, ethtool etc already do.
> 
> A small refactor is needed because we want to make sure the user requests
> which ask for a specific ifindex get a -ENODEV, while full dump quietly
> skips over such devices.
> 
> Tested on CX7 HW.
> 
> Fixes: af7b3b4adda5 ("eth: bnxt: support per-queue statistics")
> Signed-off-by: Jakub Kicinski <kuba@kernel.org>
> ---
> CC: willemb@google.com
> CC: razor@blackwall.org
> CC: daniel@iogearbox.net
> CC: sdf.kernel@gmail.com
> CC: bobbyeshleman@meta.com
> CC: xuanzhuo@linux.alibaba.com
> CC: amritha.nambiar@intel.com
> CC: michael.chan@broadcom.com
> ---
>  net/core/netdev-genl.c | 30 +++++++++++++++++-------------
>  1 file changed, 17 insertions(+), 13 deletions(-)

Reviewed-by: Joe Damato <joe@dama.to>
