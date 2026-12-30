Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798589752;
	b=D2GZqbDqKc65jeHtAGstMA7A92KYq1RYoy5ArB8Mee0Lyx6gGAjSLD6P0jRBTId+vvSF
	 dtBbUhjIYdhtAY1ybbvyfmkgZTPAxeCsfg5u2wFKdn5z8E3WkGvPj7xRCI2h85MTSro9z
	 tjF8T0xsqaS1jEeR0FqqVQTeyIgje+08mGl1OKxFKnt1Oem5QAwjfimFsQzntBWb5B1qo
	 il+4/PlGFyZKV8DGvpCn4lx/IcDpEmNxGYm73X517eBzXW63hdGb+XRYZ4Dm1u0ZrVYUz
	 kBfSdBP0+aHbtyF60PdXIdSU2v/TKaxiEt3IFKbSCGkpTrYyzUMmMBfieGolI0lAWnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798589752;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=yVQlKfr94ueFqS+0sLeYDrzstqG3bv9vJCDyH8jTUgY=;
	b=tEBJGXtAlh50gafHJvOoz/Xsz+QR5IED4tMzVvIpy/oXhUSspbH12FR/tximlMIE+1fr
	 BwvZDb4yYUZGujfNKWQRcRuNueFLOSipiYSoaVucHHyPBBiy8NcSmFX50oPFriv/OWqdE
	 lB+Bey79LTurU7GaW/XdT7URXyf19XQnWHWsL14kaYt0EzLL9FNy/97Jdt0QUB0jQ+tF9
	 hY04FeCusK81kpwqpSKtKfcmMXpyKcR8wCSirlqJHRYh8cTsfK6jbp+9A2cLcnHIjvTpC
	 C2eFb/bqb0/y6hBRa4wysGBWjGzQzGih3cVCGLIAUR6u870b0+DQz7EqGW5KSYjrlOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VGKAaUSA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E8FD606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 00:15:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VGKAaUSA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65EF31F000D9;
	Wed, 30 Dec 2026 00:15:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798589751;
	bh=yVQlKfr94ueFqS+0sLeYDrzstqG3bv9vJCDyH8jTUgY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=VGKAaUSAYNPA7hHOXBe0Sm2gwSj8SAeQQ3KaaIAgdKrZgett/Ee9Exj38n1rwCNSP
	 tVmuseMOqIky+dZQtYd8CoupeRPk1Wl1Ej57bakkJHnqvrx8CVVIkHrf+EndfZC7m2
	 wCdCE92dGE2ZT+HdE5StXht04UmuQ6cf80J+2fzpG3e9P5OrI47shrAJzZdudAT18t
	 2xj6OxSP6YSdT/ZZH7iRysFH0xCZd1J6DFm9s+tb2AHLRXw8hexYxSG5Oh86xtbQZH
	 TctvUHb1eSV4VGoUrcEC+lnbOroU9KkuHFaEywqYdBDjO/UKihD061sDWdX3ooG1TS
	 ejgR8dRWTg+5g==
Date: Tue, 29 Dec 2026 16:15:50 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Beyonme Devnak <devnakx@gmail.com>
Cc: Toke =?UTF-8?B?SMO4aWxhbmQtSsO4cmdlbnNlbg==?= <toke@toke.dk>, Jamal Hadi
 Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>, "David S . Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon Horman
 <horms@kernel.org>, netdev@vger.kernel.org, cake@lists.bufferbloat.net
Subject: Re: [PATCH net v2] net/sched: sch_cake: ensure cobalt waits a full
 interval before first drop
Message-ID: <20261229161550.22730252@kernel.org>
In-Reply-To: <20261220153535.1192-1-devnakx@gmail.com>
References: <20261220153535.1192-1-devnakx@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sun, 20 Dec 2026 23:35:35 +0800 Beyonme Devnak wrote:
> Fresh or idle CAKE flow buckets can trigger a premature drop or ECN mark
> on the second over-target packet without waiting for p->interval, due to
> two issues in COBALT:

Looks like this is not ultra urgent and Toke may be distracted
with holidays (or is it work that distracts us from holidays..)

Please repost after ~Jan 11th or after you see Toke active on
the lists again?

> 1. cobalt_vars_init() clears struct cobalt_vars with memset(), leaving
>    vars->rec_inv_sqrt set to 0 instead of inv_sqrt_cache[0] (~0U). As
>    noted in the comment above cobalt_should_drop(), entries 0 and 1 of
>    inv_sqrt_cache[] are ~0U (~1.0 in Q0.32 fixed-point) so the first
>    over-target packet schedules vars->drop_next at now + p->interval.
>    With vars->rec_inv_sqrt == 0 on a fresh bucket, cobalt_control()
>    computes now + 0 = now instead.
> 
> 2. In cobalt_should_drop(), schedule is computed from the previous
>    vars->drop_next before the over_target && !vars->dropping branch
>    updates vars->drop_next, and is not recomputed afterwards. If the
>    bucket is fresh (drop_next == 0) or has been idle longer than
>    p->interval (drop_next in the past) when an over-target packet
>    arrives, schedule remains > 0 while count becomes 1 and reason stays
>    QDISC_DROP_UNSPEC, so the activity timeout tail overwrites the newly
>    scheduled vars->drop_next back to now.
> 
> In both cases, on the very next over-target packet, count is 1 and
> now >= vars->drop_next, causing an immediate drop or CE mark instead of
> waiting a full p->interval.
> 
> This was hit in a home OpenWrt router setup (Linux 6.12.122 x86_64,
> 2.5 Gbps LAN to 65 Mbit non-ECN CAKE on PPPoE WAN, ~166 ms RTT remote
> host), reproduced with simultaneous LAN/WAN packet captures (packet

Since you have to repost - I assume you mean "reproduced [on net/main]"
let's add the implicit part to the commit message if thats correct?
We get a lot of OpenWRT patches that never gotten tested on net/main :(

> dropped 0.18 ms after sojourn first crossed the 5 ms target, cutting
> single-stream CUBIC to ~8.4-9.6 Mbps), and traced in sch_cake.c with
> AI-assisted code inspection. Rebuilding sch_cake.ko with the rec_inv_sqrt
> fix eliminated the first-second premature drop and raised 15s single-stream
> CUBIC upload from 8.39 to 38.2 Mbps (Linux 6.6 client) and 9.58 to
> 36.4 Mbps (Windows 11 client) at the default rtt 100ms.
-- 
pw-bot: defer
