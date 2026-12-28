Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798458166;
	b=R7b5ytGJIPVVac+Bx4liUZM7aBAXw182h449mCzw1/yBkNe9HmcIkf8fV7lDhARo7O9z
	 ryLp/waWoe9IieJ8X5GUE3RAzFO6Pb/wabNFwunbJKZOC7X91oSIt40KsbkcgMpMVPUa3
	 1jIVB8+6WEuYSgP4SvhA/pUEWe3LiGxYR+qhd5ypT5gDYo5P3oex7fRbTzbgFypNcrQKG
	 AdG5mJkfN0UNwr3H/aOh7TmqT4YP+zNDVhTnm/x6dE+9kQUVCSbQR1P4uV1+SUdHmmLMO
	 v9OT2aE1CA2pOuotpqi6d5ZzzMUyB+2dvbhl+miEyWTnh26bh0n2s02qbxv1D4CEzNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798458166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=jAZXVMfAFAlNYw7hbRKRJzS0XW4Vc4sD4c84T2nMQhM=;
	b=bQQCBaQlKIP6uGue7Lv6XlRBZWUOqGU8ltB+5WKJCNAFyODwczN2LbeEbGw7ut2XJqRJ
	 0+Vm8uOFueCMekOrutkztx+JaEyb7tv6h+1rwzhrg8oWMmsRIzIi/ZeLx6r+0X//oFyVI
	 oDEIaVNxFyvXE1EhUickLMpR9rJcXODA7acYh9+GhPAzLJ33xeG28xtd+X7ZV+S7KjSpM
	 IXuQVuJuLTNcCS5Qv4O/AGk0jHcw994duj/T3CDDrhpMT3byOLbrRg+Y8zdAtEXtPhD3P
	 vzlx5wWN29pi5sKEDKtgnL/TCcQK4ETIkkXLpa+BxD3NphVX6CgGKGIxl2UfxBdu6mw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m5i+kNg6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.174
Received: from mail-oi1-f174.google.com (mail-oi1-f174.google.com [209.85.167.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94D36606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 11:42:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94D36606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m5i+kNg6
Received: by mail-oi1-f174.google.com with SMTP id 5614622812f47-588b90147f1so2863497b6e.1
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 03:42:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798458164; cv=none;
        d=google.com; s=arc-20260327;
        b=mB9yE+D6d/qfdN3Hlyim8nIX0WaMn2fkg07/tU548A1YJ/YIbRHLJzNd8y1N7+146l
         BV44Uv3pucJpm5gwLyEnvqh/moL3qebfMa4KillZgmQFn/ZUMUD98YdlGBgt7NY1XJFD
         KzZYBaNrznsxs4JGXsOhJjhzU44o8VAKMEcH25ZJYDqfkuyOvPKp1CcqrHgW1M74z3WZ
         gYfrbvPQDLtzvLz2RZZYy9bmdwQ6p6yEIpWDJMNXBZraSNw+fm/t0lnVRSXfHmDvz9ng
         15GW8xWN9BJApNrTsnRZ4VMwCGkxYn0iGcUDqgutyEG9QL8NyNCzhQgrQGdhnYtK5MC3
         gecw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=jAZXVMfAFAlNYw7hbRKRJzS0XW4Vc4sD4c84T2nMQhM=;
        fh=FzbyDSzzdLbpbGIJpL2Bzd/p30YIggZJmpz/MR4LRiY=;
        b=De9UznzWdHCR5lFUcNidyqyhR1n+avbi3v3WuG2swOp4JdUX2XCTGX0BjBnTFUN2Mh
         FHkcpRz1unmIzVqbyx3GBnNmQnv0DdvsADPBo97hoTujyUVZW8cLhBoR9B4JpjplEcH4
         sbRwHPNVQ/xzBk+D6tKcYlgmHlBwaIiYFsoizWklpGKchHIH6bwbLbcQ22Y+2j9Z9Vau
         wmix210UX3KSadDMD/o8IIDzJo3Gwyaz5tFz5oGFUwfLlky5UEJO7hDJWQmfA3mNqlww
         KY4o5zliKWx09fb2cCyS2JYQs7wemQKYWbU7PemJQ9LJkDzQz7dSEM2OKuUHYTluJX0b
         cp3A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798458164; x=1799062964; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jAZXVMfAFAlNYw7hbRKRJzS0XW4Vc4sD4c84T2nMQhM=;
        b=m5i+kNg6Oh/49wdlMXr5RJHv63TeM0Vdn7N/khDKbHh/cp9hIg7wE1ZGf5/TsgZL6Q
         YfSrJ/1lr0MPMs6StSbqQqHSx8swqDZheJAVejtS7Ld7AxRzfBH8IcxhyxuUoeYfC2x2
         YDbStzUMnF/ISPDzAnF852Tbb5YJWoRXDJmGMrb5nN4u8T16Mq8gL+A0fVrQZO5inBtC
         Rdwv08c2dh4RooC9Ljr9gGD9JbEuJ1CDzlhTTAhmljlcumEdNnUZaKq8n6WYL2x0iBZ0
         k5RNN0/NMwn429leQHrL/nJHLBwQ/eMyTVnHsheuT5xFBvrN0GFwGgTJzroZ5GkIsPiK
         89kA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798458164; x=1799062964;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jAZXVMfAFAlNYw7hbRKRJzS0XW4Vc4sD4c84T2nMQhM=;
        b=TgimsjXVs7357J65sF8bSkpd74Vw2o0rL+lcdpkEiCll4Fpe5YxxnuYMr0gtnqglLv
         SGbVCK+vgT6UImq++0dm/2vBHXPFPIZoT2qabfFE7sExCUtBgQgYrZ4AMszyFARii1mt
         rfVdIeswPLQ92KM3WBzoGPH9Q2p1/JZK8LYDQz8ByWbqeR1uX3IuRJG7ZHV1sto3Ed3N
         v8IWUChxEkxf1BAFsYdgfGrAaxD4JopvPdLsZ5Q49I65GJsL3ih0ohgKEgUoF/cDtw3b
         8UUQ1ogFn8LhOWR83dGqaMvtHGxxr0hGfNxVNjhcHpZtkQ/npII6dmOxDxf1/1jib9Ot
         EQ9Q==
X-Gm-Message-State: AB4q+uFLAH2aDUdRJak9g566vHwhuhKmsGCVqdVWVz46bL5lCtbLK7KE
	9cLZqnQG2k5plg0I+tzVZ2IIAVdwDjFKo8j5bmuVUq7jxU45ceGO/CurLZz75HyJJ3n530WGM33
	D7Qtsxxfm4wzjASiWKeYacRx/4FM933M=
X-Gm-Gg: AZFdTZcwhZojMpAnvpWGz5IYlT84SLvLaD11hCsuRpoPocDrhR2Cjyyhoa8FsGCYc0u
	3Eq5Y0eC02lWA+tKR5YRyj7abfxPXZVHDPkvxgrEFzbN7+Zll+pZSIHCN2ZHI0BLAC6Spm6dkct
	bTjn8JnVhBhRqph2W6F+WK5VGVeYwkuThcyonaVQACSaRo93nNdpj29RIxp8sI3t0FCBztZk+Dd
	UeHMy6z9dz3gTbcvuC4Zu+vq0lupdYNvfy2V79GTIxygAQ9vg5ywojwmzdkUbsutKHPz0rWWWz+
	38h2mtIEUsOZsZlCiZX9OwzKMjnxulPxSLQAHBr7GYVzOJWMIKeIDPuNGf1NLALBzGJ3d8dgtNU
	FDeAGLFgA4ReN6pPRshsym3DqULS5r2W7RBfsXCLI6XwLLtoMwe9/xWMduQ==
X-Received: by 2002:a05:6808:6705:b0:580:42d8:c514 with SMTP id
 5614622812f47-589a549dfcfmr16527228b6e.64.1798458164378; Mon, 28 Dec 2026
 03:42:44 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223065811.94575-1-michele.dionisio@gmail.com>
 <20261223065811.94575-2-michele.dionisio@gmail.com> <20261226123109.GA3435677@shredder>
 <CAFwEtmqWtShTzyC+e5qg8gNv9+3zXTrvwS+06iP0uynRvV-ZuQ@mail.gmail.com>
In-Reply-To: <CAFwEtmqWtShTzyC+e5qg8gNv9+3zXTrvwS+06iP0uynRvV-ZuQ@mail.gmail.com>
From: Michele Dionisio <michele.dionisio@gmail.com>
Date: Mon, 28 Dec 2026 12:42:31 +0100
X-Gm-Features: Aa3M54pXQQlquwTC_e4BDqrSIeeGGLhDt_VFbzYMqffZKz8K9OzeSnKtj8toKUE
Message-ID: <CAFwEtmq4_MMmn43nAbrcS2WL58GCeXyd6=XxwfNivuM=5ONf+Q@mail.gmail.com>
Subject: Re: [PATCH net 1/2] net: arp: let broadcast replies to our requests
 confirm reachability
To: Ido Schimmel <idosch@nvidia.com>
Cc: netdev@vger.kernel.org, David Ahern <dsahern@kernel.org>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
Content-Type: text/plain; charset="UTF-8"

> Let's limit to link-local IPs which is consistent with RFC 3927 and
> limits the damage an attacker can cause given that the gateway address
> is usually not a link-local one.

I answered too quickly in my previous mail, sorry. I agree with the limit,
but I would like to check with you how to tell that an address is
link-local.

I have a v2 ready that adds ipv4_is_linklocal_169() to the check:

return skb->pkt_type == PACKET_BROADCAST &&
      ipv4_is_linklocal_169(sip) && tha &&
      !memcmp(tha, dev->dev_addr, dev->addr_len);

It works, but I don't like having the address range hardcoded here. I
would prefer a slightly more complex check, based on how the receiving
device is configured: the sender IP address must be in the subnet of an
address with scope link on that device. Instead of
ipv4_is_linklocal_169(sip), it would be:

in_dev_for_each_ifa_rcu(ifa, in_dev)
if (ifa->ifa_scope == RT_SCOPE_LINK &&
   inet_ifa_match(sip, ifa))
return true;

A gateway outside that subnet stays protected, as with the prefix, even if
the device has both a routable and a link-local address. The check also
covers subnets that the administrator configured as link-local in another
range, and it is consistent with the sysctl of my RFC series [1], which
uses the scope to decide when to broadcast a reply.

The drawback is that it does not cover a host whose 169.254 address was
added without scope link, or that has only a routable address. Accepting
either the prefix or the scope would cover these too.

Which one do you prefer: the scope, the prefix, or both? If it is the
prefix only, v2 is ready as it is.

[1] https://lore.kernel.org/netdev/20261211074049.10123-1-michele.dionisio@gmail.com/

Thanks,
Michele

Il giorno lun 28 dic 2026 alle ore 10:39 Michele Dionisio
<michele.dionisio@gmail.com> ha scritto:
>
> > This is not accurate. On Wi-Fi with client isolation a station can inject
> > broadcast frames using the group key, but not unicast ones. Please reword.
>
> You are right, thanks. In v2 the paragraph will say that in this case a
> spoofed reply becomes more effective: today it can replace the lladdr but
> the entry goes to NUD_STALE, with this patch it goes to NUD_REACHABLE
> without a unicast probe. With the limit you asked for in your other mail,
> this only concerns link-local neighbours.
>
> > This tag can be removed. See commit 1e035297ffda ("docs: remove
> > Assisted-by references").
>
> Will do, on both patches. The cover letter keeps the description of how
> the tool was used.
>
> > The diff LGTM, but the subject prefix should be "PATCH net-next" ("PATCH
> > net-next v2" in the next version) given that this is not a regression
> > fix / security issue.
>
> OK, I will repost as "PATCH net-next v2" when net-next opens.
>
> Thanks for the review,
> Michele
>
> Il giorno sab 26 dic 2026 alle ore 13:31 Ido Schimmel
> <idosch@nvidia.com> ha scritto:
> >
> > On Wed, Dec 23, 2026 at 07:58:06AM +0100, Michele Dionisio wrote:
> > > When an ARP reply is received as link-layer broadcast, arp_process()
> > > sets the neighbour entry to NUD_STALE instead of NUD_REACHABLE, whatever
> > > the sender IP address is: such a reply may answer the request of another
> > > host, so it does not show that the sender receives our packets.
> > >
> > > RFC 3927 section 2.5 requires ARP replies for link-local addresses to be
> > > sent as link-layer broadcast, and implementations that follow it do
> > > that.  A Linux host talking to one of them never gets a confirmation
> > > from ARP: the entry goes STALE -> DELAY -> PROBE, the unicast probes are
> > > answered with broadcast replies that are ignored in PROBE state (an
> > > update to STALE with an unchanged lladdr keeps the current state), and
> > > the entry ends up FAILED and is resolved again.  Without confirmations
> > > from upper layers this repeats every few seconds, with extra ARP
> > > traffic.  This was observed with a Linux 7.0 host pinging an embedded
> > > device that broadcasts its replies: the capture shows the unicast probe
> > > 5 seconds after the resolution.
> > >
> > > The target hardware address of a reply is copied from the sender
> > > hardware address of the request, so it tells whether the broadcast
> > > reply answers a request sent from the receiving device.  Let such a
> > > reply confirm reachability as a unicast reply does.  Broadcast replies
> > > whose target hardware address is not ours, e.g. the answers to the
> > > requests of other hosts, which everybody on the link receives, still
> > > only set NUD_STALE.
> > >
> > > The check is deliberately not limited to link-local addresses.  RFC 3927
> > > is the reason why such replies are sent, but what shows that the sender
> > > receives our packets is the target hardware address, and that holds for
> > > any IP address.
> > >
> > > A pending request (entry in INCOMPLETE or PROBE state) is not required,
> > > because it is not required for a unicast reply either.
> > >
> > > The target protocol address is not checked: with the default
> > > arp_announce=0 the request can carry a sender IP address configured on
> > > another interface, and the hardware address is enough to tell that the
> > > request was sent from this device.  Devices whose ARP packets have no
> > > target hardware address (IEEE 1394) are not affected.
> > >
> > > This does not make cache poisoning easier: whoever can send us a
> > > broadcast reply with our hardware address as target can already send us
> > > the same reply as unicast.
> >
> > This is not accurate. On Wi-Fi with client isolation a station can inject
> > broadcast frames using the group key, but not unicast ones. Please reword.
> > See:
> >
> > https://lore.kernel.org/netdev/20261217063105.1117356-1-starchang@google.com/
> >
> > >
> > > Assisted-by: Claude:claude-opus-5-5
> >
> > This tag can be removed. See commit 1e035297ffda ("docs: remove
> > Assisted-by references").
> >
> > > Signed-off-by: Michele Dionisio <michele.dionisio@gmail.com>
> >
> > The diff LGTM, but the subject prefix should be "PATCH net-next" ("PATCH
> > net-next v2" in the next version) given that this is not a regression
> > fix / security issue. See ("So please, people, the ..."):
> >
> > https://lore.kernel.org/all/alpine.LFD.2.21.999.1806242116240.20621@xps13.linux-foundation.org/
> >
> > net-next is currently closed, please repost when it opens:
> >
> > https://netdev.bots.linux.dev/net-next.html
> >
> > Please also read:
> >
> > https://docs.kernel.org/next/process/maintainer-netdev.html
> >
> > pw-bot: defer
