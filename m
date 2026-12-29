Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798583007;
	b=pgifKN5IpfK7D7pczXbkqhRJQVjOQFCRHKi/tYWaiIvXqoJSsFQAWY30E6KcvzmDemZ0
	 dhCsHi1WkZ8xL2Nd3QEKDi5SjIMfd+CGAkb+x+OaL+hG6U0vYv2gzgnVu6bKSGUnIHFPh
	 u2lJSU5KICGRYhjby1fxyDpOrGhZr3GXg9KoJcDt9RtjmWkLLYW5prPeBKM9rxwe3+nKk
	 1Rwf8Ehzc36ni30iDu1CvMNY5+yqwzP+Bkecp3DC4buJ+OQcpsOIp5pVTZGhP2p5ca2LJ
	 LMBAU0Zy+OrvZruRcsNkLRFVEIckRZqLKFKWA/NPM1vVXWTDy0z3DKR2Axf18KoDnwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798583007;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fjAjuap2V40aNNI/yiELbzd6wtdyTWMNkg0jEfCni6o=;
	b=p6POWvX1cxl/RjPogH+pk5NPew0QtQwngbUjfiNFnM0FCDnN/4UqhqX5iZfAZNomSkjW
	 LIS0Qdkzdmm8nuzVpHvBKTH2pY6fLgS8VNhP/ojGxr/eGGGWOL0qFLUdzrhjkfwbC9V4F
	 ysssovM7SzxBF+XvTsjJg2YEk+o4SXUUZSY1ntDFrTOfNHjaUfGoCKPXcAOiVT6tcYJXS
	 u8kWh7Y74Asv9ZV5Psh7X/htiLaxhDSpuR5FJEDMj4b9IZKx2JtYD8LLT2lE3xpZkoh+t
	 R/0tjB0bF17Drop9wY0QZJRCCkiEDhtY3PSJ0900w4lbzwI5hsMVsltyxcQKkon8saQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cwNLRtT8;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28ADC606A682
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 22:23:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28ADC606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cwNLRtT8
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce1a838a5b6so3684734a12.1
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 14:23:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798583005; x=1799187805; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fjAjuap2V40aNNI/yiELbzd6wtdyTWMNkg0jEfCni6o=;
        b=cwNLRtT8Wo9DlychBJVGZNtvSAzX0RHcGzLrH4zTIAG6NMj3KYl+ZRQiSzxzIv2oGR
         xHRUvf6LX+srDUJRem12p8oXV1sl8Mn6DjWRl4o63inrx6L+C3eM6nwitfGNj9hMDV4T
         ASkSU6KXT37m+DT6UPGI2/PzQ2LMZMsQ7pkGS/+U8I/t0VVOls1BgWfg6FryIEmOnhV9
         uqlYT4VfMZvQhh7xGJOvlnna1x0GOytCaJ9OssQiEgUTkfNxvyZiEfhf0u0NOwc0YnJQ
         snfSXQej0u9dnjTjhoxx1W/5+UNOOXnJZZ2M0R9+TO4XuGp9Ehzqn0fo9El3L2Vr5mHA
         mh5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798583005; x=1799187805;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fjAjuap2V40aNNI/yiELbzd6wtdyTWMNkg0jEfCni6o=;
        b=TKlB9XiBSOsF5ZMShOvbxxvlLovigYx3z7i9G7B0hwKUeZyG1a4dWI78yZ5sAeESdi
         ne3dP7loCHV1veNO48Gn0xQw5RqoXX/2n3f0k0W5iGGRpnvpW4CMTlxFJlu8GGUY3gjM
         hIdXEyeIz2KxD1ON+v2EoaXKCWqyYY02oAGxQO+ilIA4LV+ig+ewDxCE6ljM4FUclwSH
         WbIq0T9NGmxew6tO2GqRVQ5otEo+lejuHADipk6KAur12NBqWhTg32sHXJwUcK326H6y
         OT9V/1lf/VU/5IcWjpCUSYgpDPak1mCs+ffT1lIjZnQ4YoV5hRmujeNhUTS1rE5+3g5G
         qEFQ==
X-Forwarded-Encrypted: i=1; AL+hErGPPGdhvA2esCd4PUMNuD4ILU+Z1cut/7vSV47nV1JLP+fup9VQk3FFHC+IwfqhulhO9Ovi1l0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZliDzW2TL5nNPmNriqghC7fV9ekXDjSvTuSREZJD+b7rDcpAU
	IcWenJ/Rv1VYoOr2t5b9IHYHZfLs5Kq9mhUAN9zQ5fhaeUJ9IaTbBr+1
X-Gm-Gg: AZFdTZfv0f6ynATABppa7Ly8I9BwzKTizFlDDIvJWycCr+vg8avU4CURnoeDfnn7DEi
	5x9wYXEAF/cdSwzeK0p6MhdmJgHqfEjrSz+lX0TSAaN8rVN57aGcVXKZUzglH+sW0cmgI2Q+VY2
	Rr2Lg7D1X4C7YT7ggYgFQHtXQEfDBNzFFc5UIdilzWFIh0qmhKK9gzG9KN5zABFPYfG55RhvnWY
	3W6BFbssa8YRWIcRiGFLydx3B7qDxNXqmeY9zzzHanlcH+9iIwnyazdRdQdh9bmeCjjEfEzMD4b
	ebIcz+Ueqwa5p2dmxL+R9oHKjWE4crxqsSzycBlW35w0/Is+V/WgLxjwX+ALbpSAYnpcCZqrCDi
	lsuMkMThPfEsA1DLi0k+dWxA4p0smdtWPaB4lD3ZoX4fVl8V4T1/4DP8JY2Hnl8KK+dudQnfOgH
	dKiHqkMbQxT1C2uEFXzv4XhtZSGJYVhRU1YxQaB8+0rgON4/91CdTIALEMgbSQqaB+a8T5F0rBQ
	uYCuJq6nOdxA89/8ONqBlCLwpmtcZ7MYMRxSbL00ncVGElMGxSZTuJLQACIJ0ZcrSGtDFzkEr0u
	oWdpkwQe45kCmJotmLnMZQE5Wai3cNTpIXLFSA+WnIvixQnOfLbyWMcFQOIWdiue
X-Received: by 2002:a17:90b:2f07:b0:3bc:95d5:61a4 with SMTP id 98e67ed59e1d1-3bc95d56551mr5204274a91.48.1798583005310;
        Tue, 29 Dec 2026 14:23:25 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6afbecfesm51441712a91.17.2026.12.29.14.23.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 14:23:24 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>
Cc: Ido Schimmel <idosch@nvidia.com>,
	Jay Vosburgh <jv@jvosburgh.net>,
	Hangbin Liu <hangbin.liu@linux.dev>,
	Shmulik Ladkani <shmulik.ladkani@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	bridge@lists.linux.dev,
	bpf@vger.kernel.org
Subject: Re: [PATCH net v2] net/sched: act_mirred: add an Ethernet header for Ethernet devices
Date: Wed, 30 Dec 2026 07:23:17 +0900
Message-ID: <20261229222317.472-1-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <36937802-dad2-4386-abd3-ae6bda254f4d@lunn.ch>
References: <36937802-dad2-4386-abd3-ae6bda254f4d@lunn.ch>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Tue, Dec 29, 2026 at 10:21:20PM +0100, Andrew Lunn wrote:
> A one time check in the control
> path vs a hot path check for every packet.

I tried it, as a test only: when a filter is added, compare the device types,
follow pop_eth and push_eth, and allow ifb. It is cheap and stops the simple
setups.

It can't be the only fix, because the bug is not only in one place and
act_mirred is only one way to it. The same packet breaks the bridge
(ebt_snat), bonding on receive and on transmit, and macsec on transmit. As an
unprivileged user in a new user and network namespace:

                                                      with the check
 mirred from a tunnel to a bridge port or a bond      rejected
 pop_eth on the bridge port or on the bond itself     rejected
 nft fwd from a tunnel to a bond (no act_mirred)      still crashes
 mirred to a bridge port, filter in a shared block    still crashes
 mirred to ifb, and from there to a bridge port       still crashes

nft fwd reads the target from a register, so it is not known when the rule is
added. A shared block has no device yet when the filter is added. With 2a)
none of these crash.

> Are the use cases you quote valid?

ifb: I think so. The packet only goes through its qdisc, and then back to the
device it came from. sqm-scripts, which OpenWrt uses, does this [1], for
example on pppoe-wan.

dummy: no, that was a bad example. tc-mirred(8) mirrors to a dummy to look at
the packets with tcpdump, but from an Ethernet device, and the check allows
that. I don't know a real use for what I tested.

> How does the ifb driver differentiate between a frame with an ethernet
> header and without an ethernet?

It doesn't, it never looks at the header. There is also no generic test for
devices that take both. dev_is_mac_header_xmit() is the closest, but it goes
by dev->type, and ifb is Ethernet there. My test compares the link kind with
"ifb", a real check would need a new flag.

One correction to my last mail: 2a) also needs the length check in sch_teql.
It sends to its slaves without validate_xmit_skb(), so a bond as slave still
writes behind the packet. That setup needs real root. With the check it stops.

Should I look further into the one time check, as an addition to 2a)?

[1] https://github.com/tohojo/sqm-scripts/blob/main/src/simple.qos

Thanks,
Minjun
