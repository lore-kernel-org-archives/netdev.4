Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796847136;
	b=TI9ObYieYItDPxypfldZmVwnqjebpe6P+f1zFK3biWlNtvMXYVnY/TZ6xw7c9UZcrQmH
	 l3pHuGo9AwfpJjep+GGLcCBFnA4SAHJZ8CIHIPbxdmNoTBZZ0f0SORtFquVIn0YdJneon
	 5CWbDeD8BgC5emqZ80WbDnlV2xUKKm+Zsb5BS0KzKeq99GR/YYvsJ7FEsKsqt2EdKhBPT
	 Z1YmL4CeUK4Ud87z1YLvmx1tkGn9aA8GAutmUhWDGVlox0kdGyeOko4CgoxnOaX5XlpnU
	 YyaYEYtGws9LF57XLm7lhVy7GM+a9VJZGFBoF957sGJZ6yUCycLVzA5Ts20MCju8HUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796847136;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:Mail-Followup-To:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=9EW06oZkJ0F5LDkiHO3XbTkzjn9xj4NW1Ko5woo3R5Q=;
	b=qxyJI3meAgUkDwwM3//jU3S0E+g+rSHQE9yxxCMhTr4YvZuZWPhZpauF+FI7FD37A2KD
	 VBSYNm8Crr4azoTZQFWsOTMhGXLP+B+8199w8/dxdIR90L1+CMXJ+OgB+gFXUIupIlBqR
	 4qVmCnc9eSVG2Z5x0BlR6UXPHbeWBpu4O5vRiKG9jknMvWSTDpBHvjW39tPVB6SJ/9/p3
	 8v0n7qwWrRkjXEuJ8KaIg0+gP63MyC7zplqrDtqoe1odf1ltKLc9+Syhw3WVJtsUe7KqK
	 mG81BHuxl/oaCXOzDqp5124+JycVZ9dW9gKz32Z1CfQzJ5/nVuwSXkJICVVe4oylUjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dama.to;
	spf=none smtp.mailfrom=dama.to;
	dkim=pass header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=XPPgP07O;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FE42606A31A
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 20:12:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FE42606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dama.to
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=dama.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=XPPgP07O
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b44bdcea8aso140230a91.1
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 12:12:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dama-to.20260707.gappssmtp.com; s=20260707; t=1796847136; x=1797451936; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:mail-followup-to:message-id
         :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9EW06oZkJ0F5LDkiHO3XbTkzjn9xj4NW1Ko5woo3R5Q=;
        b=XPPgP07O1dveE2tu797MRKhO0C1VjKyS2Brfc9qa/FZlb0rkGNXcpWqHw9zq+b7AgE
         RTt+mj9q71ct1UrJ04b0yI9fscIJa44bQNLz70wVifcvbQ3zF2Psv52GxZ4Y13oL3+a7
         xbZOcUGv0vhfomsEdkZsQPOsLl5mhN9CEsDhSrkpEgGyKMUsWZ15PtocQzhY9+s9IXi/
         V30EDJY8hyhoh+zCsdp2iQot9N9SYcOy8xym0tzmNSKDGr8bBgOBScHu5gd13oXipcy8
         afaG8kcTZRVzy4j9Otr0kMnGIIZiHOC0kz1XaYJgX7127XSPJXO+kcYk3qZuUhjOkQSo
         57WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796847136; x=1797451936;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:mail-followup-to:message-id
         :subject:cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9EW06oZkJ0F5LDkiHO3XbTkzjn9xj4NW1Ko5woo3R5Q=;
        b=Zdyz7figX4L3SvxUhFFD5LjeT3MjgmatEsgmw3ZpN3urMhtJV0/ZvG2Pj5G9XvOVLl
         seB2VfYHfqbXltmf8C7RQ6tMi4Oa1PdX89rTF5CDrl7G2w7wVmLz5lD2k17HjgA9Saru
         w5UeZumIby6Ciu+9mL9EOmohjKuk9t3MWy0VK8eqQFR+twbG30FmsW9235Ne9wsFruHB
         3imRyUdikh9sb5WICKgKZjArzUiNh4o77pZxqiUUBKgrQHLyUDmGtXfHvvgQ9kqZBl0V
         XQGAVpTCBn2/KZnQF2wFV6ZrVMOgzNRRrOsXAmNHNVdIYAN9uV9o8NtNorQDRGM+GdcV
         c3bg==
X-Gm-Message-State: AB4q+uGvGFjxfG37XCqrvbxy7vAT2tgFZF2elhdXtP8DQ4pMKUtOlwZl
	nxoCGdGDuP2vI/3ZJi1L1vm9WAs31RlDPFYsMfBwjDWva7IOPkRDjNxHGn/4Z4jF6Uc=
X-Gm-Gg: AZFdTZeti//JidY27ZtI1Uqf7pUPmoK9WcPkpIDWssU3bKOXXxOyk05tvfzGRVAq+bA
	S9YP/Z+zEuvUYl5jJweiz4EIE4dAjUUB+f4P+s8dZupgepzDfXXt2P1yEpT5e4KXk1bd9fPiKgD
	Rc/y8PlwZkb5U1MSe3SDzdetpHSY8rA38XVsOR92Leyr8cb6Ylgi6bSSmW1rzDhZHeq3c0H9Wjg
	Ds3ZWpQH7qd3MNILwS8lsRp+2k579tdztQtw4H8TCDxUynqiMYJpHGlimDH6PSFuU8ScvSls7HQ
	PerIOGd62JQOh0FXK6K4Q6DUsk8GcZM2uumoyRYKwaXY41NjkcFXvyZ8QF9jrQODj7eqHN8eBSA
	27wB+XkDlwYutTZ5PGHDgBX5mKuJXIJmAH/ns0AXqaqQJf4LNwvNC0IFRKgKFcx5h/caBemOsRr
	vmzPNo/ZXDGInVIpMIQHbO5wuQ4RVfzmSdaFZ0jXHAZKX9A/f5O7AT82AWPz9F75IN399aSm4yq
	8uyivAR8JUSx9AYoA6uk0NwZCkNOitxcygjbcAieUjCYz+KDkouASZ/ddMSPcIzszTZip8RDXge
	l1EXRRFaIynWcXgd78AbCQcz1NJd0HIHe8TdAvg/sw==
X-Received: by 2002:a17:90b:3e8a:b0:3b4:f093:f83e with SMTP id 98e67ed59e1d1-3b89d240484mr316947a91.33.1796847135603;
        Wed, 09 Dec 2026 12:12:15 -0800 (PST)
Received: from localhost ([2a03:2880:2ff:4f::])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fc17cc5esm2366759b3a.36.2026.12.09.12.12.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:12:14 -0800 (PST)
Date: Wed, 9 Dec 2026 12:12:13 -0800
From: Joe Damato <joe@dama.to>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
	shuah@kernel.org, leitao@debian.org, matttbe@kernel.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net-next 2/2] selftests: drv-net: netpoll_basic: check
 traffic still flows after netpoll
Message-ID: <axm2HT+wqurKdvy4@devvm20253.cco0.facebook.com>
Mail-Followup-To: Joe Damato <joe@dama.to>, netdev-bot+sashiko@kernel.org,
	netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
	shuah@kernel.org, leitao@debian.org, matttbe@kernel.org,
	linux-kselftest@vger.kernel.org
References: <20261208192840.2808568-3-joe@dama.to>
 <179684460436.3148.7414116316120804613@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179684460436.3148.7414116316120804613@kernel.org>

On Wed, Dec 09, 2026 at 07:30:04PM +0000, netdev-bot+sashiko@kernel.org wrote:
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
> - [Medium] check_traffic_flows() in
>   tools/testing/selftests/drivers/net/netpoll_basic.py (lines 359-364)…
> - [Low] The module docstring in
>   tools/testing/selftests/drivers/net/netpoll_basic.py (lines 14-16)…
> - [Low] The TX-timeout assertion in check_traffic_flows()
>   (netpoll_basic.py:365-366) is unlikely to catch a TX stall in this…
> 
> --
> 
> selftests: drv-net: netpoll_basic: check traffic still flows after netpoll
> 
> After the netconsole messages are sent, netpoll_basic.py now deletes the
> netconsole target and waits longer than the usual TX watchdog timeout. It
> then checks that the device still receives traffic and that no TX queue
> timed out. The target is drivers that leave their IRQ masked after a
> zero-budget netpoll NAPI poll.
> 
> > diff --git a/tools/testing/selftests/drivers/net/netpoll_basic.py b/tools/testing/selftests/drivers/net/netpoll_basic.py
> > index 331cdf46edca6..cebd5fba10d3b 100755
> > --- a/tools/testing/selftests/drivers/net/netpoll_basic.py
> > +++ b/tools/testing/selftests/drivers/net/netpoll_basic.py
> 
> [ ... ]
> 
> > @@ -62,6 +64,10 @@ MAPS: dict[str, int] = {}
> >  BPF_THREAD: Optional[threading.Thread] = None
> >  # Time bpftrace will be running in parallel.
> >  BPFTRACE_TIMEOUT: int = 10
> > +# Longer than the 5 s TX watchdog timeout most drivers use
> > +TX_WATCHDOG_WAIT: int = 6
> > +# Minimum packets received in 1 s once netpoll is idle
> > +MIN_RX_PKTS: int = 1000
> 
> [ ... ]
> 
> > +def check_traffic_flows(ifname: str, tx_timeouts: int) -> None:
> > +    """
> > +    netpoll polls NAPI with a budget of 0. A driver that leaves its IRQ
> > +    masked after such a poll stops receiving once netpoll is idle, and its
> > +    TX queue times out.
> > +    """
> > +    time.sleep(TX_WATCHDOG_WAIT)
> > +    start = rx_packet_count(ifname)
> > +    time.sleep(1)
> > +    rx_pkts = rx_packet_count(ifname) - start
> > +    if rx_pkts < MIN_RX_PKTS:
> > +        raise KsftFailEx(f"Received {rx_pkts} packets in 1 s after netpoll")
> 
> [Severity: Medium]
> Can this fail on a healthy device whose rtnl RX counters only update about
> once per second?

i think this is real and cfg.wait_hw_stats_settle should fix this, so I'll
send a v2 that addresses.

[...]

> [Severity: Low]
> This isn't a bug, but should the module docstring be updated to match? It
> still says:
> 
>  In parallel, bpftrace is used to detect if netpoll_poll_dev() was called. If
>  so, the test passes, otherwise it will be skipped.
> 
> check_traffic_flows() now runs after a netpoll_poll_dev() hit. The test can
> therefore fail on the RX rate or TX timeout checks even when the poll was
> hit.
> 
> The "skipped" wording was already inaccurate before this patch, because the
> miss path raises KsftXfailEx.

OK i'll fix the docstring since i'm gonna fix the issue above anyway

---
pw-bot: cr
