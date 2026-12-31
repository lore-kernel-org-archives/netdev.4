Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798690350;
	b=wVChs9wf2MmqqO2E4nWqrri6d5KrT0apRfqJ2Yz/S4Nez+WUvdq8c31vzNL+HtOQxiYD
	 KMttzdrPpjkZp1QWtuboaVkr3Z6hU2OVdJXdAWcUQ82TX2opCIxWh0lO3Qn/+I8L2nAIk
	 hTLb9f/p7Mk/7abotwRi/Wb87Wc+4f+YFOuHs4YlvRDOVFXqDu2hfyFdnara5QoEzz1MV
	 Waqb+fpALR99Q4ZK/20MY40ytPYE/vvVBUweXsEuKWIZLICKpei8pYR/vraljyj8R4L7m
	 sHcu1b5nVY7k3jTx1K1XAlEzrqxYeUCArOernQX4rHVawCk4RKF6gvElMjfWXbeuY7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798690350;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SSJIUPWbmRE/UUEblRlG2sDuxZsqZSqwzs9HgrM1FDg=;
	b=uNEuHcBy9ofwV1HR7bIj7IvdVhdW/N+eZ5nOyleZMLjmGZfs46xpmixagTKsBtK3WyY+
	 jCt9xgv1i12hxvtV0wJLsa0MJBbu1s4wXIEx13prW/GIrt8v8ww/gG16PTrqnK8flUAAF
	 SeoH+T1rLD3FAdomCeMP6EAyjsco0WQzApeC3nbv4SGISy8eQTxGTmV1sY2uPEJ4q8x3Y
	 Dsu+9Pb0yPdH0l/NaWBv2g/hfQDQSL7iSlhQ7tYScG8YkKNqAqNYRW43aY1VzLoJyt3p2
	 qOOlhFtHsZILWMLtJ5xNyunq3069kuXfbqUCSJTvsKFPmXnUcU4VPQ43vQkgj1En9PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0RJiR1sH;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E60D606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 04:12:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E60D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0RJiR1sH
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f8418cf993so21983185ad.0
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 20:12:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798690350; x=1799295150; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SSJIUPWbmRE/UUEblRlG2sDuxZsqZSqwzs9HgrM1FDg=;
        b=0RJiR1sHvWV5QeUj/VKEBC/Mfc4EHCcwt7oz8Ljl8/LWZf0LTADCH82jeQU9vVnjz/
         bASUFT5l3CQMWaAlSnB6tOczU2KqWEmza+AkUbeqbcXD7P80t5fTsOeAxYmdmhNKLpU4
         3joDHEnl3Bg/33jj3Lrb1QwcrNzuyeLdXU1NOx4lJyiOEJAbUmiFKdFqYzN+VW3uAp1Z
         imXUC/vypoqnot7KHFBFtAZQli5YkrFB2jmT57mnoY4Y5BFnlFJFowldjfr2by0ghqDk
         ACRWrybXlkG4mV6T0hXzzyDA6AbHIRy3E8ElyvMYRY92MI+j0PzVCBW6Id4s0Gam2yjv
         Al6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798690350; x=1799295150;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SSJIUPWbmRE/UUEblRlG2sDuxZsqZSqwzs9HgrM1FDg=;
        b=R8CMwJMXURpoqYvVIWlzidma/LwaZvNVrbuDnnDK+wUqDompNnyPvlLwPomtU4GI/m
         uNwUjf9d8MzMQjErUEceeZl05g7oJiOro4myrgV+kljwTblzY3wi91I0T7iE6pJEMZM4
         wskwAmFdRyh420VEj/+2mGtVwND9fPuDKltT6QYFzLB4mBtD5T52eZTpAiJEvSTDWfWI
         pvRqzEpuMny5B53VrNuzbIS0gouId9G4f2k7u5Dg5xswx0IoVo4QQKjRRWZIqJ+N++BH
         2jyYaR0MjLAyRZRK+4zcP3jMcjJLJzT++HNCTso/nLv6SCakwhsSt0CuNV9FjL76pGqN
         jkoA==
X-Forwarded-Encrypted: i=1; AL+hErF4t2ZmAqtkxS5XIS4NBxlN2W0G3ylyHDAGqnssaqRoglTbW+E3dOqLCxCc429ew+eFef/7HRA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGO4Jzt2fq70kXO430V1WV5js4qfa5JyliE+458o4q+eRZun/Kk
	MgGDkgO2soNxDLtnCvxlR7e8HKQgE9z29pa39dLi+quGGl1FyIg/5uh5
X-Gm-Gg: AZFdTZf8KmVZdcXi6WMqyS145b0Jw+1N9PWqP68KieTHiGVy4vFk68vSVZPvsN/3prQ
	N+9IFQ2HK9QcwLF1tEbGIXvn5DrE9O+bbAXni2lVHu9PTDG9WgtRsuDM9lKMqqFrPJk3FXMy6ww
	+As2tUFRLeYsTVY+rbiId2z9tMLdfzJPQUXKNg1CLdLehYOV0unvLjuxyBnapF3Y7KDaZdVFgFl
	VGlrOrl5ycqc4PqQaROmpkzPU9pk7hSineR3HPSrCinSt9ufUpuGQF9j7w+p0VhYv5nLKdSQtD7
	d4RNUhtXanohZEHr6+vXvXZ0nJNoLSw3rDSB7+JopvUZLDZvXGhPf45YXhOXHpfIlwgs7Lns/Ad
	MpQDwJ3QHbbnzIModCDYCBBw9zjmC6QDoMG3OT6gdkGPD3fi1LgRG30aBz8DeWdrk+JsFXJ638y
	FWpW5WtcOpr+NGeFXIoPuE4Pga9IMeMSOb5/I8rHr/xLkmxq+4/BOK3ljZ0CV3iFVXs0ZboXAmO
	M7Id1tT7dNTWI4z/IBjnJRUBF/RpbCF+UWJMD7xLCjpNHnP+igRjA+OYv16ivoD6TVfeCwYohZB
	haLtqXT8MELUsMWb5FDZ8QN6xiWzZ2d/MYWnU7IjIH6M/sQ4UYAhBL7izvBb+jq0
X-Received: by 2002:a17:903:1cb:b0:2f8:95bf:cac7 with SMTP id d9443c01a7336-2f895bfcf73mr9571955ad.50.1798690349919;
        Wed, 30 Dec 2026 20:12:29 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f72aa4b2aesm217437195ad.36.2026.12.30.20.12.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 20:12:29 -0800 (PST)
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
Date: Thu, 31 Dec 2026 13:12:22 +0900
Message-ID: <20261231041222.1193-1-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <c23ea81a-e34d-4934-b495-ca90ca5af7ac@lunn.ch>
References: <c23ea81a-e34d-4934-b495-ca90ca5af7ac@lunn.ch>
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

On Thu, Dec 31, 2026 at 01:03:21AM +0100, Andrew Lunn wrote:
> Where did such a packet come from?
> Is such a packet legitimate?

From a device without Ethernet header, for example a tun device or an
ip6gre tunnel. It is legitimate there, an IP packet simply starts with
the IP header. So that device can't drop it. The packet only becomes
wrong when it is moved to an Ethernet device.

> When a tunnel decapsulates the packet, does the decapsulated
> packet have a sensible number of bytes? etc.

For the devices that carry Ethernet frames, yes. I sent frames of 1 to
40 bytes into tap, vxlan, geneve, gretap, ip6gretap and L2TP, and all of
them drop everything that is shorter than an Ethernet header.

nft fwd, nft dup and mirred also put packets into an Ethernet device,
but they don't validate them. bpf_redirect() does it at that point.

> But it makes no sense to mirror an L3 device to an L2 device.

I agree, unless vlan push_eth adds a header first. Then the check can be
simpler than what I wrote: always drop the packet, and don't add an empty
header on ingress. I tried it, as a test only, it is about 30 lines.

It would break [1] and [2] from my last mail. They redirect from tun to
the ingress of eth0 and of lo, and today that works, because IP only
looks at the network header.

Is that OK for you and Jamal, or do these two have to keep working?

> It would make sense to pass a PPPoE
> packet to a qdisc, because it has an ethernet header, and the qdisc
> just processes it as normal.

Yes, that works. When I redirect the Ethernet device below ppp0 to ifb,
the qdisc gets the whole frame, and fq_codel still finds the flows behind
the PPPoE header. sqm-scripts on pppoe-wan redirects ppp0 itself, without
the header. ifb only queues the packet and gives it back, so both are
fine there and ifb doesn't need the check.

Thanks,
Minjun
