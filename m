Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798450853;
	b=zv3K/QMHGEIhQXQcyLmlA3Y0PRVJfBFMAWCkztIFdvq/ebWwjMPrzvVuAsAa2HqWd6s8
	 x/+HRCpa1nFzQbDHDaLr6AN1kFcroDvt01X/5rewdt7VHkqEUSZqMewjt5psVFTuYJlEO
	 Bo/1Ay/KcFZfIIYlRMqPrIINIQJuA+BRhhECn5wSVNU1XkQMCrghMAxTf1869mx1/36Io
	 w7ZYIfhw5GNanqY03xY5Hqw1aaTrFJ4hmIX9G3a/WSqZJB2eR+13R7SjVhkQkXi1220Mt
	 ieaFuOMn7WPfLUYcyTBg5LM4XkxApMv9knfPnk/TE+NMAUbo1oImUfdZrTuiSIGJlWA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798450853;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=A5Ouf4sd2NiVhjkuYRr/Ahdi8x/lIizHnVcYJuqtZU4=;
	b=uVTZcIBAXbIrnxrO54ZCFxImqvLDnF1zxgd8tD8tiTabAlroNKXXSMvBEH7P0ms/wUFT
	 5O5Nl0mVYMCLp4HKuvLOyyE5n/jlus+dNSkhOFHowL9peWk5RSilRr5VGEInfCzhmjzzO
	 7ogYohaiwiliBeyFRUVyQ6w/S/422hnFEZ/qWo8cSEX85XXHsIt3Igvj/KiUJ8O/Xf/a1
	 7GtAojMc01ivz7c7ms7ZFmLDmxTNwW+o8CK5eDKT3Z4lmgWVOZhHw8NKN3bZw/INTnSY1
	 Qwi9JIlvkcQ6ExRssQNbyqDMPNTdVFPSUj/Yju9WN8CFtqu7GPqQFS5HCA40pfqin5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=et+hePQI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.52
Received: from mail-oa1-f52.google.com (mail-oa1-f52.google.com [209.85.160.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB944606A684
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 09:40:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB944606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=et+hePQI
Received: by mail-oa1-f52.google.com with SMTP id 586e51a60fabf-475920b9ca2so1500539fac.1
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 01:40:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798450852; cv=none;
        d=google.com; s=arc-20260327;
        b=XxO2/HV1ucTdylU0AWevZt6lR9u8ICVW3tAgPKO3+ZSGpvAPPPjiDdOeKeM62v+cq2
         LfXz7wVa5n8wGxj8OekqUGIM3We4D2MP3iXuh5AteEEF1br4JGG+8lBiCvnYNyXgBTPG
         u3LvdJIaWXZLcN9gDt9f+Wwnd5yDbVewUBfq5lcIQnjhG3ylcWGa3iFIT/JPCDLJYzZ7
         VzRhV7/SKJBGyA6nczXSBJvQ5z1vsdR+AE5mlEJCEEz4ju/MvZmOicYY9v8pSaWmigNU
         vCY8IgsYzQ556+aVInygTYdrIwTgKFoP3/kkeeBDO/DdO6ZhQDMvywEFGL4WvDOpae9k
         36TQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=A5Ouf4sd2NiVhjkuYRr/Ahdi8x/lIizHnVcYJuqtZU4=;
        fh=QnPsomVv79o8kBGDIU/SM/hWjalkFN5zcp8h0SeM5a4=;
        b=VX6akBhR1+oZy4J6WjAsqLi2i3DUGr2pMg1wH3YZDb14Eszc55iHl4o6M/IEJXcKGi
         oriIn5Ih+zSP3y0Ml62e14Yj8he13e/uFdPNaW2HLeFyXytqn3vmMvsmYtsLvofyrpyP
         so0q6LOm4WomgIVavUYyBYNZQiesqMUKFD7Y6hixXTfH7RbdQ7fbwdXc+FYjVjAe/biV
         PMtELl/qndvO0gqjY4QuUWV7+qGar1vI7Jx/wvvPI0BtihGwirtZ81BIYQoWkaPZk64a
         c5lI1vymRK1AbZz+HQEY3SVNPe12L1XdcsIvEVHdsJhqLqYJP0t5c7THjnfjdptc7Tcd
         qeWQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798450852; x=1799055652; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A5Ouf4sd2NiVhjkuYRr/Ahdi8x/lIizHnVcYJuqtZU4=;
        b=et+hePQIObhtERxqf+woO9O0pgaJ19nwGultGoWngAH3NN+hfTSPvSc+qrIjdTIzH2
         UfV+q3CwipNEJGVs6ulQbkHy+vtuA2idF1hNEUyyD+AMvnV5AQe83UQd9U2XC+62Bi1t
         51eGO+zjzXh01EZLzwPNI5KNASKH2bxN0Cubu8ice6/yFjixJa45kQFR/kcewa6kHrJB
         qrTkVImh/3GgAa92InTAkdhq65yhV/s+3Tovyc8ZHGnziA/DNuPJg6pGr+aRxnTraqf7
         LsnQhXWqSNtlhIbtS9WzXZtFTRqwG6haDvkSdLDLLgREqXTjOCMApzFMdjKO6tUhHvXV
         J8Yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798450852; x=1799055652;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=A5Ouf4sd2NiVhjkuYRr/Ahdi8x/lIizHnVcYJuqtZU4=;
        b=kCrrsokVbVAK4g049Az0ARainfWv7Grt5A7mf5Yp0q3nHgwLxzuvgDijDJsW9kEK+f
         Mzgnfi0AjNfY7iHt61iVsOI1LqdOzaXnbXpBMO3JQZN2fS5UzVCXEy0EM2ADc8nwW20f
         fkna088kXg5L7aGpKwMd3yld4B4GRalrVs/LH1BwDVl6F+vY6HPWQOlpzWU1NdXDrEob
         bRu+ZZss2Jz+PEioCftiwTEoQUx13tBgsudxH1EmrJwWoJOixazuw4e5QjzAlotPlx6n
         iBqnkZTXco8UaUwWP7CSlQlJai24WlEs4LLdmWq5CQejKDHE9W6izBVpQ8uEVCSOvgZ3
         0GPQ==
X-Forwarded-Encrypted: i=1; AL+hErHiOPyd6nRt9CdebxYhHaxesGWNdoxeRYXsFRcD1Zv7x7k0Ia1b47DTpW8uzalS5dzayHx4E4U=@vger.kernel.org
X-Gm-Message-State: AB4q+uFryFPwGIe+QRpMCVi+JeOhLpRVCYpgXl7TmRaIspOEY8+MjCZd
	tXjzrDhILh4aquPyhhfNGKFTUkkW87lNZVKYGQiuC631DE6E+QDwIVTbgz+FjxfEVL/U4+Y4WP8
	2UZmx2Y/RgCGxsE5bRzi1wjEjyvHcAzU=
X-Gm-Gg: AZFdTZeSb5XMs9xxqNV+1v2812an2sL3IV+RAAurFha7DrivfbgKuyfEXegRKwe0D65
	4JB0TvuiT0s/3btgBdT4fnDaWQJNhbM1ZMjuteRAGaUzi49xvQ6qOlEiGO00BrAauV/wLNfgr98
	qZRxGdzySduZozQQBNWA+mYR18Sl5xV4U8by8LiAJEqjkL6jsY1J63F93nXXBQNh2nYIxgtyVy2
	XhqLiYjidCnUMdjfdMLk2BzMqg/c8Shu2sCfQMgoSA6NPZOT5QvXlb6BQOmfzqtd/+BvW5kCfSj
	C8jYH0Qk+6w/VLibjiqxH1wmxXlGmonTa2yRnZZfbTsLJRgF2cGvcQyXUs86ypbGq+m9qtwIXhL
	gMM2wUlhwzhNHoZTQdIqXjiTV7l0aG8eHbkPKdPDSwOGLCZO1UIDeUEP0aw==
X-Received: by 2002:a05:6870:6b04:b0:4ad:9471:aaf9 with SMTP id
 586e51a60fabf-51a79795629mr16582414fac.62.1798450851700; Mon, 28 Dec 2026
 01:40:51 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223065811.94575-2-michele.dionisio@gmail.com>
 <179835678220.179043.5561526470899926072@kernel.org> <20261227132622.GA3963093@shredder>
In-Reply-To: <20261227132622.GA3963093@shredder>
From: Michele Dionisio <michele.dionisio@gmail.com>
Date: Mon, 28 Dec 2026 10:40:47 +0100
X-Gm-Features: Aa3M54qHoC9WTcIIkUOBax6WsfTB4GcEyFnB4sAFe_l5ff4qyMML5VBL0dHw5ho
Message-ID: <CAFwEtmozg0MGoWEAdm6JiMjak4b78byne02H=ssUONsO0CZBQg@mail.gmail.com>
Subject: Re: [PATCH net 1/2] net: arp: let broadcast replies to our requests
 confirm reachability
To: Ido Schimmel <idosch@nvidia.com>
Cc: netdev-bot+sashiko@kernel.org, netdev@vger.kernel.org, dsahern@kernel.org, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	willemb@google.com, horms@kernel.org
Content-Type: text/plain; charset="UTF-8"

> It's a new development, not a regression fix. It shouldn't be
> backported.

OK, the commit message in v2 will say so.

> Let's limit to link-local IPs which is consistent with RFC 3927 and
> limits the damage an attacker can cause given that the gateway address
> is usually not a link-local one.
>
> Please update the commit message and the selftest accordingly.

Will do. v2 checks that the sender IP address is link-local, and the
selftest has a new case: a broadcast reply from an address that is not
link-local must not confirm reachability.

> Makes more sense to update the confirmed timestamp when the sha matches
> the current one or when we're going to replace the current one. It's a
> separate change for net-next. Shouldn't be part of this series.

OK, I will leave it out of this series.

On the remaining points of the Sashiko review: in v2 the comments no
longer claim that a request was sent, and the commit message mentions
devices that share a hardware address. The pre-existing issue with
n->updated is outside the scope of this series.

Thanks,
Michele

Il giorno dom 27 dic 2026 alle ore 14:26 Ido Schimmel
<idosch@nvidia.com> ha scritto:
>
> On Sun, Dec 27, 2026 at 07:33:02AM +0000, netdev-bot+sashiko@kernel.org wrote:
> > [Severity: Low]
> > This isn't a code bug, but is this change meant as a fix or as an
> > improvement? The text describes a user-visible failure, with the entry
> > repeatedly reaching NUD_FAILED in neigh_timer_handler(), but there is no
> > Fixes: tag.
> >
> > Documentation/process/maintainer-netdev.rst says that for fixes the Fixes:
> > tag is required, regardless of the tree.
> >
> > The skb->pkt_type != PACKET_HOST condition in arp_process()
> > (net/ipv4/arp.c) dates from the initial git import, so a fix would carry:
> >
> > Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> >
> > If this is an improvement that should not be backported, could the commit
> > message say so?
>
> It's a new development, not a regression fix. It shouldn't be
> backported.
>
> > > This does not make cache poisoning easier: whoever can send us a
> > > broadcast reply with our hardware address as target can already send us
> > > the same reply as unicast.
> >
> > [Severity: Medium]
> > Does this hold on 802.11? An associated station that has the shared group key
> > can forge group-addressed frames that appear to come from the AP, but it
> > can't forge pairwise-encrypted unicast frames to another station. With client
> > isolation, it can't get a unicast reply to the victim through the AP either.
> >
> > ip_rcv_finish_core() in net/ipv4/ip_input.c already refers to this case:
> >
> >        * this is 802.11 protecting against cross-station spoofing (the
> >        * so-called "hole-196" attack) so do it for both.
> >
> > The DROP_UNICAST_IN_L2_MULTICAST check there doesn't cover arp_process().
> >
> > Suppose such a station broadcasts a reply with sip set to the gateway, sha
> > set to any MAC and tha set to the victim's MAC, and the entry was last
> > updated more than LOCKTIME ago.
> >
> > Before this patch, arp_process() in net/ipv4/arp.c replaced the lladdr but
> > set NUD_STALE, so the new address had to pass a unicast probe after its next
> > use. With the patch, can the same single frame replace the lladdr and also
> > set NUD_REACHABLE?
> >
> > Repeating the frame would also refresh neigh->confirmed and move the entry
> > out of NUD_PROBE, so can the failed probes that used to clear the bad entry
> > be held off indefinitely?
> >
> > Would one of these work?
> >
> >   - don't let a broadcast reply both change the lladdr and assert
> >     NUD_REACHABLE
> >   - require the entry to be in NUD_INCOMPLETE or NUD_PROBE
> >   - limit the check to link-local sender addresses
> >
> > If the behaviour stays as it is, could this paragraph be corrected?
>
> Let's limit to link-local IPs which is consistent with RFC 3927 and
> limits the damage an attacker can cause given that the gateway address
> is usually not a link-local one.
>
> Please update the commit message and the selftest accordingly.
>
> [...]
>
> > [Severity: Medium]
> > Can a broadcast reply from one address now confirm a different, cached
> > address? This looks possible in arp_process() (net/ipv4/arp.c) when sha
> > differs from the cached lladdr, tha matches dev->dev_addr, and the entry was
> > updated within LOCKTIME, so override is false.
> >
> > arp_process() then passes NUD_REACHABLE without NEIGH_UPDATE_F_OVERRIDE, and
> > __neigh_update() in net/core/neighbour.c refreshes the timestamp before it
> > rejects the new address:
> >
> >       if (new & NUD_CONNECTED)
> >               neigh->confirmed = jiffies;
> >       ...
> >               if (lladdr != neigh->ha && !(flags & NEIGH_UPDATE_F_OVERRIDE)) {
> >                       ...
> >                       } else
> >                               goto out;
> >
> > For an entry with cached address A, the sequence would be:
> >
> >   __neigh_event_send()
> >     NUD_STALE -> NUD_DELAY, neigh->updated = jiffies
> >
> >   non-gratuitous broadcast reply from address B within LOCKTIME
> >     arp_process()
> >       neigh_update(NUD_REACHABLE, no override)
> >         neigh->confirmed = jiffies, address B rejected
> >
> >   neigh_timer_handler()
> >     now <= neigh->confirmed + DELAY_PROBE_TIME
> >     NUD_DELAY -> NUD_REACHABLE, still with address A
> >
> > The unicast probe is skipped, and traffic keeps going to address A for
> > another reachable_time even though the reply came from address B.
> >
> > The reply would have to be unsolicited, delayed, or meant for another device
> > with the same MAC, since no request is normally outstanding in NUD_DELAY.
> >
> > The ordering in __neigh_update() is older and already affects unicast
> > replies. Before this patch, though, a broadcast reply passed NUD_STALE and
> > left neigh->confirmed alone.
> >
> > Should a broadcast reply assert NUD_REACHABLE only when sha matches the
> > cached address or override is set?
>
> No. A unicast reply with a different sha than the cached one also
> confirms the cached address.
>
> Makes more sense to update the confirmed timestamp when the sha matches
> the current one or when we're going to replace the current one. It's a
> separate change for net-next. Shouldn't be part of this series.
>
> diff --git a/net/core/neighbour.c b/net/core/neighbour.c
> --- a/net/core/neighbour.c
> +++ b/net/core/neighbour.c
> @@ -1455,7 +1455,9 @@ static int __neigh_update(struct neighbour *neigh, const u8 *lladdr,
>         /* Update confirmed timestamp for neighbour entry after we
>          * received ARP packet even if it doesn't change IP to MAC binding.
>          */
> -       if (new & NUD_CONNECTED)
> +       if (new & NUD_CONNECTED &&
> +           (!(old & NUD_VALID) || lladdr == neigh->ha ||
> +            flags & NEIGH_UPDATE_F_OVERRIDE))
>                 neigh->confirmed = jiffies;
>
>         /* If entry was valid and address is not changed,
