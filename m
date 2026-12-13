Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797140280;
	b=w/uOXCIfqdcUjwu5UPdasfI3+YaHRzkYSBOLeAVXVZWfPKvHwj/8NWBijZ4Q2D0PePpE
	 JEokWhzH97bCCeUppQmzIEZ2tCxeZd/kMwX3l1WJOA4XmfkZdyu1Cu1Zoy2zGxchqOhY5
	 atAbNrSgj7hJytfGHSAUZpzYM6VMn9YTO+AAzRbeBH3IW4wLz4t4cWu8auqXtcaroO3bX
	 Rcn5TAHm/4D4q5UBZqrlQwhqfY8MEC7bmaGNWcTl6RWcyru3JHP2LEHLIbIvEEdDawvgs
	 NybtggY8vP+rz54H/twmHEqHjjHuk+DcPcFoTtTMSAGuD4gmdsA8gSQpDl58fu0VSCg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797140280;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Sc7VToaJxf8qHbilfYNTXLud48Z/4GMjsT//sepRriI=;
	b=a0gB+4TUo9ZAxBubCN9ysblk5vWSXKLlzLejYKcgno7E1hXrBzT+s2IiUGTmX83Eo4l6
	 qPJJvzAoQYd2oaZkEIWF0zfn4FtxLSGDG38a+fkTKRmjqXB1DTou7OKa6exlFCgjTsuFM
	 u6sAoTsaX+Eml5tvuKEc62wVKeYV1h521SnTSEe8QOp5H9cSwYAxWZtxUefwrNVde2xER
	 iJqfWydEDtNmxP17wK0iQdj2Ivhu+b7Pdn4vMHsfrcKpniFPmVvHHYG0pm2ccwJGSpQyp
	 dSkAc9o1qbbi5+42Vy8yl+XcUE5gr3g6cQlBRoDbmiQ5ja5XqSSM6FSYPnH4Cd0Rd9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RGCsAhMk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDF45606A31D
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 05:37:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDF45606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RGCsAhMk
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b8a2518f7cso2407794a12.2
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 21:37:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797140278; cv=none;
        d=google.com; s=arc-20260327;
        b=AVHNNjpTIjDJmJDFK+VlEcbqsSejSUbbAExXsMzIyJP7gQQhHUenGzCMtwVYiRVCv0
         CwWiA6/QkMqimiLqZ8HkeKlvf0IxAE24pHwqWDFKL+wDt6xzY4NUVBThcN1gwFLK10sc
         0zSh3xwPJ5VbevSoxjHCm6a4Z0Dk5A3nTvE2N5EoC7wXVeFetoSnww6+uvNqXmmKxMPn
         m8g5uX7v5B0lOE1XZbpwneXNpY+uH7l4xPHWu35iyMzIFO8N2RzX8qUdZ3NmxYQX06+1
         t2uRI0NOBdqP+40eKEAWEYcjYu6KAwBGGR77GmY9IhN7EF7QGE4etXqQS6SliQrhvS36
         sgvg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Sc7VToaJxf8qHbilfYNTXLud48Z/4GMjsT//sepRriI=;
        fh=rUkEEBAtqCokbmblDX5jQMzAMgBOB8yy9WmopmXeF4M=;
        b=DLAnSdC7jinhkKaz/So5F+ccN6KGGUEA0fdvfXaLhlkzw90OPcl/Qbls11fOyxeKBn
         XiRPf5dQgpMFRd8ZwrAMVKvu/itePY3dy0OqaODaZK52jEBPL16wGssGxI9G6GWhPu7h
         pWodtcf0ciUDV+wTJ13xpekZgw23xcRrrMnm5MejCrugSO20T1Ilnwm9bRmY67pbj4cp
         +/EeYeM5fAKCk6as8TB1WhaaStMzbOPI887PU/No4k+13vm9pdkKRmEa9xCP1L3X/Jqn
         3jw9Nbl8aRD80jyFmR3lXOXUJRUOlFhyYt0CsapN8uiTzZ8H5v/a8l3ILHa1rm3SW8lo
         HxuA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797140278; x=1797745078; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Sc7VToaJxf8qHbilfYNTXLud48Z/4GMjsT//sepRriI=;
        b=RGCsAhMklVLtQerLL1IJefiPY9DVpil91+x8+G1z8BtbFiiU3SKglh6xAHdnKvtg6x
         y/CVp7lU+rbfrLV4v/QWqYl877FOtgKLC1zXKdxwt4YHBFgUfWpQLkaUfeSWHabgX1ES
         +82fOgEAWGLx9yU1coaBzzX6/CqWcz24uDKoh6CE77i43rWkKGmKQ7RtGtx8wp8XaZgV
         sP93dsLKjrr5FGR8fdWaKu6FS5+CrPgcTwyotZjm4IDhdBNcC8o7YJqBSDhco2qVTSul
         WklNn0MQKHIWIghNCGnFn+eVWjJwVbQhIpU5TwEGuogOBPsnRBmUk2wAM05eW5dE1NsN
         SaPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797140278; x=1797745078;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Sc7VToaJxf8qHbilfYNTXLud48Z/4GMjsT//sepRriI=;
        b=fJUmMuKcjdsUUnjXYpJp3iy2yISQYKPZ7I5KobixIf8PRKwsDK/ONBsgWnAKw9a1uo
         ThC6AVmr0vd5QgWb3aLoEQlzIzt7m3PQmeVl4kI/ZdaxmEGSEKjCB+NkihoHUp4JsO1f
         Ij8qkMFHoC7V9A+o+9rUsi2IM5rwuuUsjZXGc02dk65FufKLMGOKJtmFiwSWxdVe5eVx
         BuGnP9zpaUF/3oHeVkfPeo8t28odC/UHrc/87n2V4jWFwEfEBJC3VxcfQJqAMQgqRDp7
         o5hJnC7amYGV98R+uxY0vL2dz1MvJ7sPRthbqjWDLaBNs/ZlHR8eD9Rr4wvrLRERvive
         4j9Q==
X-Forwarded-Encrypted: i=1; AL+hErFM4PlGPaRb4qAVnRyMyIknH0gZfPq3/6BU0w1LSkrMpEOX9Ao7xEmmHpxr5TQjpGZr8rKl7vU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCTIG6a0sbc94acnaDqxUdHkROs6RhPoXTl4AHp6O/1+fQN6W6
	BldxqL23LGB3/FAGzjXpEI4F/nWdxmVTe2IFNw+ubTGo8AM2bc7GS+J/ZKCJXHe1kaXvBypf7t6
	XRABWFISAwZVtOJvUOl4NuGNz3rHEvOc=
X-Gm-Gg: AZFdTZcXNUbExRpXDMsZbYTGBrPkQgh6fZVwbxKvpZaXTx8b7JzhUi6TlTGXrEYwPCQ
	QuphGryV1AhAqVb2Bx1pu6btNxwEseVWTJYKmNFzroHLvUjskqV1WhgA04CpVtBlXzoQPeP2WCK
	yy68TSMf0KMfZngZ1AkxXLNNCYJ6p7XmM3fJfGS4yuyhmxT+frgKJyKMbi672SCzJLh9SIMv5XJ
	sn+lLc7lEiut6opRUFlt0n5aruUdst5Lg965jVDQf4NZeS4tUjwbeTUhGEHny0XHmd8p2ragnaL
	+6+q7gxHPztEwGxP2jKPCmabfiZRockySJL61BQ8Je0Fs7bjeehOhYqFPdwqpiSAK82TtAd75A+
	JxsR9FiSWRcWObyl9w+Wp10NnS+fj8HTLbhodQ4ztO+EvTUa4Cjz9huBLmAvinoV7V45C3DEqFl
	29l3rPoNHHraxZGndvO1ktogm2t4wG3mhvnxZaEuuyV2aTMUKr7lOX1VjHllXaltpL/up5AK104
	ZTicNKnP6yITakxeIEixQrXR9jo+kM9+3UDxWKrZV5omNJEsqTii7wS/SMu55i0LEKaH/OcgY1c
	17p9O5ev809cKYvGPpI8xYKHhAi4mJo=
X-Received: by 2002:a05:6402:274c:b0:6c2:2401:b54f with SMTP id
 4fb4d7f45d1cf-6c3c214cb00mr1267197a12.3.1797140278082; Sat, 12 Dec 2026
 21:37:58 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208225422.120694-1-rosenp@gmail.com> <179711679394.3136.2649760394069043582@kernel.org>
In-Reply-To: <179711679394.3136.2649760394069043582@kernel.org>
From: Rosen Penev <rosenp@gmail.com>
Date: Sat, 12 Dec 2026 21:37:47 -0800
X-Gm-Features: Aa3M54p2ndMVoMJ-1Ne2BFb1ICRegR1EdJ0NxG2HTbSNzexf4ptsHscJQFaNHCE
Message-ID: <CAKxU2N8x7Tn8XNoghDGWjwk2XZ5E9UOpV=sN3FMeZYvG1a7dqg@mail.gmail.com>
Subject: Re: [PATCH net v8] net: bgmac: fix RX frame length check
To: netdev-bot+sashiko@kernel.org
Cc: rafal@milecki.pl, andrew+netdev@lunn.ch, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, nbd@openwrt.org, 
	florian.fainelli@broadcom.com, horms@kernel.org, 
	bcm-kernel-feedback-list@broadcom.com, zajec5@gmail.com, 
	netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026 at 3:06=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wro=
te:
>
> Thank you for your contribution! Sashiko AI review found 4 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 2 =C2=B7 Low: 2
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] In bgmac_dma_rx_read()
>   (drivers/net/ethernet/broadcom/bgmac.c), a completed RX slot whose=E2=
=80=A6
> - [Medium] Two paths in bgmac_dma_rx_read() drop a slot on its own
>   without setting ring->rx_skip.
> - [Low] The subject "net: bgmac: fix RX frame length check" and the three
>   Fixes: tags describe a length-check fix.
> - [Low] When bgmac_dma_rx_read() gives up on a slot with a poisoned
>   header (done > BGMAC_RX_MAX_DESCS, lines 511-515), it hands the same=E2=
=80=A6
>
> --
>
> net: bgmac: fix RX frame length check
>
> The commit reworks the bgmac RX path. It now rejects RX lengths outside
> ETH_HLEN + ETH_FCS_LEN .. BGMAC_RX_MAX_FRAME_SIZE, parses the error and
> descriptor count flags in the RX header, and skips the continuation buffe=
rs
> of multi-descriptor frames. It also waits, with a NAPI repoll window, for=
 RX
> headers that still hold the poison, maps RX buffers DMA_BIDIRECTIONAL,
> programs UMAC_MAX_FRAME_LEN to 1536, lowers max_mtu to 1514 and removes
> bgmac_change_mtu().
>
> > diff --git a/drivers/net/ethernet/broadcom/bgmac.c b/drivers/net/ethern=
et/broadcom/bgmac.c
> > index 9ef7307edd41e..840e15c361156 100644
> > --- a/drivers/net/ethernet/broadcom/bgmac.c
> > +++ b/drivers/net/ethernet/broadcom/bgmac.c
>
> [ ... ]
>
> > @@ -427,78 +458,154 @@ static int bgmac_dma_rx_read(struct bgmac *bgmac=
, struct bgmac_dma_ring *ring,
>
> [ ... ]
>
> > +             hdr =3D bgmac_dma_rx_read_header(dma_dev, slot);
> > +             if (hdr =3D=3D BGMAC_RX_POISON) {
> > +                     u32 done =3D (end_slot + BGMAC_RX_RING_SLOTS - ri=
ng->start) %
> > +                                BGMAC_RX_RING_SLOTS;
> > +
>
> [ ... ]
>
> > +                     /* The header is written when the frame ends, aft=
er
> > +                      * the slot of a frame spanning several descripto=
rs is
> > +                      * completed, and the end of the frame raises ano=
ther
> > +                      * RX interrupt. Some chips also complete a slot =
before
> > +                      * its header is written, bgmac_poll() keeps poll=
ing
> > +                      * for a while for those. Wait, unless more slots=
 have
> > +                      * been completed than one frame can use. Keep th=
e
> > +                      * buffer mapped either way, the header may still=
 be
> > +                      * written.
> > +                      */
> > +                     if (done <=3D BGMAC_RX_MAX_DESCS) {
> > +                             if (!ring->rx_hdr_wait) {
> > +                                     ring->rx_hdr_wait =3D true;
> > +                                     ring->rx_hdr_wait_end =3D
> > +                                             ktime_add_us(ktime_get(),
> > +                                                          BGMAC_RX_HDR=
_WAIT_US);
> > +                             }
> >                               break;
> >                       }
>
> [Severity: Medium]
> If the engine completes a slot and never writes its header, how long do t=
he
> frames behind it stay in the ring?
>
> This break leaves ring->start on the poisoned slot. The slot is only give=
n up
> once done exceeds BGMAC_RX_MAX_DESCS, which works out to
> 1 + DIV_ROUND_UP(U16_MAX - 1536, 1566) =3D 42.
>
> The repoll window in bgmac_poll() is armed only once per stuck slot, beca=
use
> rx_hdr_wait is cleared only at the next: label:
>
>         if (bgmac->rx_ring[0].rx_hdr_wait &&
>             ktime_before(ktime_get(), bgmac->rx_ring[0].rx_hdr_wait_end))
>                 return weight;
>
> After those 100 us, later polls on the same slot fall through to
> napi_complete_done() and wait for the next RX interrupt. Each such interr=
upt
> only raises done by one.
>
> That means frames already completed behind the slot are held until more t=
han
> 42 slots have completed. On a quiet link (ARP, a TCP handshake and its
> retransmits, keepalives), could that take a very long time, or never happ=
en?
> The old code dropped such a slot and parsed the next one straight away.
>
> The commit message says:
>
>     If the header of a slot is never written, the frames behind it wait f=
or
>     the next RX interrupt, where the driver used to drop the slot and par=
se
>     the next one.
>
> Is that accurate? The frames actually wait for about 42 slot completions.
>
> The threshold is also sized for a 16 bit (64 KiB) length, while
> UMAC_MAX_FRAME_LEN is now programmed to 1536.
>
> [ ... ]
>
> > +                     if (net_ratelimit())
> > +                             netdev_err(net_dev, "Found poisoned packe=
t at slot %d, DMA issue!\n",
> > +                                        ring->start);
> > +                     net_dev->stats.rx_errors++;
> > +                     goto next;
> > +             }
>
> [Severity: Low]
> On this give-up path, the same buffer goes back to the engine through
> bgmac_dma_rx_setup_desc() at the next: label. The comment above says the
> header may still be written.
>
> The late header write for the old frame could land after the descriptor h=
as
> been re-posted. The poison in the buffer would then be replaced by a stal=
e
> len/flags word that looks valid.
>
> When the slot is used again, the engine may complete it before writing th=
e
> new header. That is the late-header case the 100 us repoll is meant for.
> Could bgmac_dma_rx_read() then take the stale length and flags as those o=
f
> the new frame, and pass up truncated data or stale trailing bytes?
>
> On BCM47xx, cpu_needs_post_dma_flush() is false, so
> dma_sync_single_for_cpu() in bgmac_dma_rx_read_header() does nothing here=
 and
> nothing else would catch this. Re-poisoning at give-up time would not hel=
p
> either, since the late write comes afterwards.
>
> [ ... ]
>
> > +             /* After the RX ring has run full, the engine completes a=
 slot
> > +              * with only the length written, 0 or a bogus value, and =
the
> > +              * flags left unwritten. Drop that slot alone.
> > +              */
> > +             if (!len || flags =3D=3D upper_16_bits(BGMAC_RX_POISON)) =
{
> > +                     net_dev->stats.rx_over_errors++;
> > +                     goto drop;
> > +             }
> > +
> > +             /* Do not parse the rest of the frame as frames */
> > +             ring->rx_skip =3D bgmac_rx_cont_descs(len, flags);
>
> [Severity: Medium]
> What happens if this slot is the first descriptor of a frame longer than =
1536
> bytes?
>
> The goto drop comes before ring->rx_skip is computed, so rx_skip stays 0.=
 The
> next continuation buffer would then be parsed as a new frame, with its RX
> header taken from bytes the sender controls.
>
> The commit message says the BCM4716 engine can write only the length half=
 of
> the header. If so, the single 32 bit READ_ONCE() in
> bgmac_dma_rx_read_header() does not guarantee an untorn header. A
> multi-descriptor frame whose header is read after len is written, but whi=
le
> flags still hold 0xbeef, would take this path.
>
> The give-up path for a poisoned header above (done > BGMAC_RX_MAX_DESCS) =
also
> goes to next: without setting rx_skip. That path assumes no frame uses mo=
re
> than 42 descriptors, a limit based only on the 16 bit length. CMD_RX_ERR_=
DISC
> is cleared, so oversized frames do reach the host.
>
> In both cases, a forged continuation header with flags of 0 and a length
> between 18 and 1536 passes all of the new checks. The frame is then synce=
d
> with:
>
>                 dma_sync_single_for_cpu(dma_dev, dma_addr,
>                                         BGMAC_RX_FRAME_OFFSET + len,
>                                         BGMAC_RX_DMA_DIR);
>
> The part of the buffer the engine never wrote is then passed up through
> napi_gro_receive(). For a buffer recycled in place that is an earlier fra=
me,
> for a fresh buffer it is unzeroed netdev_alloc_frag() memory.
>
> Could this leak stale memory to the network, for example when a router
> forwards the frame?
>
> [ ... ]
>
> > @@ -1263,14 +1381,6 @@ static int bgmac_set_mac_address(struct net_devi=
ce *net_dev, void *addr)
> >       return 0;
> >  }
> >
> > -static int bgmac_change_mtu(struct net_device *net_dev, int mtu)
> > -{
> > -     struct bgmac *bgmac =3D netdev_priv(net_dev);
> > -
> > -     bgmac_umac_write(bgmac, UMAC_MAX_FRAME_LEN, 32 + mtu);
> > -     return 0;
> > -}
> > -
>
> [ ... ]
>
> > @@ -1559,8 +1668,7 @@ int bgmac_enet_probe(struct bgmac *bgmac)
> >       net_dev->hw_features =3D net_dev->features;
> >       net_dev->vlan_features =3D net_dev->features;
> >
> > -     /* Omit FCS from max MTU size */
> > -     net_dev->max_mtu =3D BGMAC_RX_MAX_FRAME_SIZE - ETH_FCS_LEN;
> > +     net_dev->max_mtu =3D BGMAC_RX_MAX_MTU;
>
> [Severity: Low]
> This isn't a bug, but the subject "net: bgmac: fix RX frame length check"=
 and
> the three Fixes: tags describe a length check fix. Through those tags, th=
e
> patch also brings several independent changes into stable trees:
>
>   - RX buffers are mapped DMA_BIDIRECTIONAL on all platforms
>   - BGMAC_RX_BUF_OFFSET is rounded up to 4 bytes
>   - the RX header is read first, with NAPI repolling for up to 100 us
>   - RX flag parsing drops CRC, oversize and FIFO overflow frames
>   - UMAC_MAX_FRAME_LEN goes from 1550 to 1536
>   - max_mtu goes from 1532 to 1514, and ndo_change_mtu is removed
>
> The MTU change is visible to users. __netif_set_mtu() returns the result =
of
> ndo_change_mtu() without writing dev->mtu. So "ip link set mtu" with a va=
lue
> from 1515 to 1532 used to succeed as a no-op, and now fails with -EINVAL.
> Values up to 1514 now really change dev->mtu.
>
> The commit message also says "no frame spanning several descriptors was
> sent", yet the remote crash fix depends on the new rx_skip logic. BCM5301=
x,
> NSP and Northstar 2 were not tested.
>
> Could a minimal length check and rx_skip fix be split out for stable, wit=
h
> the DMA direction, NAPI polling and MTU changes sent separately?
Nah. That was the initial approach and this thing still complained.
I'm done here.

Florian: feel free to ignore this.
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261208225422.120694-1-rosenp%40gmail.com
