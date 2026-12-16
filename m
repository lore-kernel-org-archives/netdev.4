Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797387571;
	b=JGDdZg6YcgQmG8PFZUmDWnUo+eK1jJrbd1yjXBXHbSniwjZxmuow8VjBzh7wdUf0Elgy
	 PL9aPz6JDnZ99vnEkH8FBgrHECXWiRySQcYVbe9DW5woJHtfW72mSNiVnuhuXh7mruaLR
	 Q2vZe2X7xiwY/YGE7+5HFunXsjLPS7CJDX84xEAsclA9cIqUhBclOqsSYcbXmMQkVzdfg
	 xnV1zcqLQLtlrQz2viDoAfj4Y2MDo5mqAQBmS/mevfiwzNJMZrlJyFXctpFS/LzS0R+lN
	 pCbWm5xQZAI8bAtqjqnso+DR68YAh1plRK4UbPrdYfy357FXrBWDyciwjA1cReEy9KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797387571;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=W7ahYQ3qIvJ1iiJ3AYQ9K+vLgrisy9/YqICteslMzsA=;
	b=BMm2lkEkx+bXV9Tr98f+bGZhDLmbLcQ3kCSigHv1rCTU/txU2RaTl3WDYAeMLzPKTyeO
	 GsuGcYP9gMHTLN7KNzqmqNX/3ELVOafcnCkon7rpmO+GDmCvQlTakIzUuXVlSLs1URRQw
	 Ud91Krprj8JDcy+/ZMpJbCoKUaJ0Wqp9zKK2m9QLIYTRDfMRr2XFW4luspzEAI9Ldg6pu
	 k3X0Ag/6sfwGbPdGTgmgV96ECOdNzdcv96QrBahXWti4peRsSnwf52jG60EpMQDIcGKdU
	 HLY8D749FGJLlbKwqr4n5DshWCgXbhVEV8nZj0qqXUH1qPiwQ6NIvY+TScUw2PvgOlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hOU6XiBx;
	arc=none smtp.remote-ip=209.85.222.199
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7143E606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 02:19:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7143E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hOU6XiBx
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94cfa3e3572so141920485a.3
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 18:19:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797387570; x=1797992370; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=W7ahYQ3qIvJ1iiJ3AYQ9K+vLgrisy9/YqICteslMzsA=;
        b=hOU6XiBxzq7SmlFQNHNgawyLJOojqY7H0eebHJ9CLopAcbj+RqQazLFVV3HBYWFsyN
         tRDk4bfe+ClWgIekZN7AX8zOsh1864EI/Mz8wIuV6nlpotJqQYFJmn1YkccA4CnoPFjf
         9VDJQpay3cD1ZV83AwX64mPbUn6Gnu18qsRSx3l/4AgJbyE89OhRUXznus6LjBGeA/3z
         SCfmA6Dif4exEVZu9mOyLdY4uqMUg0yfDenWdmSJVtPm15Uap9Wk9IoIq2i+rMNrMOjH
         9jEsMixvKtpRXqMeWVyLbAMoNoVjirQ1+RUv2iWEOJUgsGoHSxHcJM1qqHcoAHQmb3wQ
         goXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797387570; x=1797992370;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W7ahYQ3qIvJ1iiJ3AYQ9K+vLgrisy9/YqICteslMzsA=;
        b=1dT6Hv/X0rnTzHicUuzTKDlbp/RsbOPIcOb+UKfL0Wx4vpRq6+HhFfj2UMZB5C2Pmp
         95gG4ITbw9kmny8tqewL6ztQsjXBS18reNV606zlmWlIKpzwJQgRdeHt0jvRvqr1cotN
         Ls3Dacx8FCYFkTIGdvfVaoRWaMn8C83dSMSgiOC3/7FVXnkTcoypKQh6Q0p5CEur4yzb
         4O1+2IpBbqXY357N4AGMj+kzCbaAfo87b8KOhYoxlQLfrgrUI17TUxYxSqZgDy+qmj5D
         NS1CMsIVlvRmQTxlbtdqrtphUNM/GojA+PBUsbV1EL3kg/j6SH9UiRfxSD9qiHNRKPFQ
         ql3Q==
X-Forwarded-Encrypted: i=1; AL+hErHD8pqyDa0rtwVYr+AatgUb2kzZOV9Q7wiClTR53i0VKniBrdgymWPztHfKFDCGNrn8uUhIAo0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFmesiuzhvaV4ICT6PuF0ZeNg75Fl18I9T3h+NaTmiC8Vgipn9G
	kDvvqesVMv2LN+Ul6VEIDCMiXySbjqY2CacgG/39AsI9A7m60zeXrN3qiBGaqNARt3/18WLjhge
	BAhmYy1QZAA==
X-Received: from qkha13.prod.google.com ([2002:a05:620a:66d:b0:94c:91cf:5de6])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:2a05:b0:94a:7d11:f1d
 with SMTP id af79cd13be357-94d7f97745dmr118136585a.29.1797387570027; Tue, 15
 Dec 2026 18:19:30 -0800 (PST)
Date: Tue, 15 Dec 2026 21:19:29 -0500
In-Reply-To: <CAKxU2N8x7Tn8XNoghDGWjwk2XZ5E9UOpV=sN3FMeZYvG1a7dqg@mail.gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208225422.120694-1-rosenp@gmail.com> <179711679394.3136.2649760394069043582@kernel.org>
 <CAKxU2N8x7Tn8XNoghDGWjwk2XZ5E9UOpV=sN3FMeZYvG1a7dqg@mail.gmail.com>
Message-ID: <willemb.1d249a6e694f4@google.com>
Subject: Re: [PATCH net v8] net: bgmac: fix RX frame length check
From: Willem de Bruijn <willemb@google.com>
To: Rosen Penev <rosenp@gmail.com>, netdev-bot+sashiko@kernel.org, 
	florian.fainelli@broadcom.com
Cc: rafal@milecki.pl, andrew+netdev@lunn.ch, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, nbd@openwrt.org, 
	florian.fainelli@broadcom.com, horms@kernel.org, 
	bcm-kernel-feedback-list@broadcom.com, zajec5@gmail.com, 
	netdev@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Rosen Penev wrote:
> On Sat, Dec 12, 2026 at 3:06=E2=80=AFPM <netdev-bot+sashiko@kernel.org> w=
rote:
> >
> > Thank you for your contribution! Sashiko AI review found 4 potential
> > issue(s) to consider.
> >
> > Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 2 =C2=B7 Low: 2
> >
> > If you believe none of the issues are legitimate, please reply to each
> > issue of Medium severity or higher and explain why the AI is wrong.
> > If any of them are legitimate and you plan to respin, please let patchw=
ork
> > know by including "pw-bot: cr" as a separate line at the end of your re=
ply
> > (one such reply per series is enough).
> >
> > - [Medium] In bgmac_dma_rx_read()
> >   (drivers/net/ethernet/broadcom/bgmac.c), a completed RX slot whose=E2=
=80=A6
> > - [Medium] Two paths in bgmac_dma_rx_read() drop a slot on its own
> >   without setting ring->rx_skip.
> > - [Low] The subject "net: bgmac: fix RX frame length check" and the thr=
ee
> >   Fixes: tags describe a length-check fix.
> > - [Low] When bgmac_dma_rx_read() gives up on a slot with a poisoned
> >   header (done > BGMAC_RX_MAX_DESCS, lines 511-515), it hands the same=
=E2=80=A6
> >
> > --
> >
> > net: bgmac: fix RX frame length check
> >
> > The commit reworks the bgmac RX path. It now rejects RX lengths outside
> > ETH_HLEN + ETH_FCS_LEN .. BGMAC_RX_MAX_FRAME_SIZE, parses the error and
> > descriptor count flags in the RX header, and skips the continuation buf=
fers
> > of multi-descriptor frames. It also waits, with a NAPI repoll window, f=
or RX
> > headers that still hold the poison, maps RX buffers DMA_BIDIRECTIONAL,
> > programs UMAC_MAX_FRAME_LEN to 1536, lowers max_mtu to 1514 and removes
> > bgmac_change_mtu().
> >
> > > diff --git a/drivers/net/ethernet/broadcom/bgmac.c b/drivers/net/ethe=
rnet/broadcom/bgmac.c
> > > index 9ef7307edd41e..840e15c361156 100644
> > > --- a/drivers/net/ethernet/broadcom/bgmac.c
> > > +++ b/drivers/net/ethernet/broadcom/bgmac.c
> >
> > [ ... ]
> >
> > > @@ -427,78 +458,154 @@ static int bgmac_dma_rx_read(struct bgmac *bgm=
ac, struct bgmac_dma_ring *ring,
> >
> > [ ... ]
> >
> > > +             hdr =3D bgmac_dma_rx_read_header(dma_dev, slot);
> > > +             if (hdr =3D=3D BGMAC_RX_POISON) {
> > > +                     u32 done =3D (end_slot + BGMAC_RX_RING_SLOTS - =
ring->start) %
> > > +                                BGMAC_RX_RING_SLOTS;
> > > +
> >
> > [ ... ]
> >
> > > +                     /* The header is written when the frame ends, a=
fter
> > > +                      * the slot of a frame spanning several descrip=
tors is
> > > +                      * completed, and the end of the frame raises a=
nother
> > > +                      * RX interrupt. Some chips also complete a slo=
t before
> > > +                      * its header is written, bgmac_poll() keeps po=
lling
> > > +                      * for a while for those. Wait, unless more slo=
ts have
> > > +                      * been completed than one frame can use. Keep =
the
> > > +                      * buffer mapped either way, the header may sti=
ll be
> > > +                      * written.
> > > +                      */
> > > +                     if (done <=3D BGMAC_RX_MAX_DESCS) {
> > > +                             if (!ring->rx_hdr_wait) {
> > > +                                     ring->rx_hdr_wait =3D true;
> > > +                                     ring->rx_hdr_wait_end =3D
> > > +                                             ktime_add_us(ktime_get(=
),
> > > +                                                          BGMAC_RX_H=
DR_WAIT_US);
> > > +                             }
> > >                               break;
> > >                       }
> >
> > [Severity: Medium]
> > If the engine completes a slot and never writes its header, how long do=
 the
> > frames behind it stay in the ring?
> >
> > This break leaves ring->start on the poisoned slot. The slot is only gi=
ven up
> > once done exceeds BGMAC_RX_MAX_DESCS, which works out to
> > 1 + DIV_ROUND_UP(U16_MAX - 1536, 1566) =3D 42.
> >
> > The repoll window in bgmac_poll() is armed only once per stuck slot, be=
cause
> > rx_hdr_wait is cleared only at the next: label:
> >
> >         if (bgmac->rx_ring[0].rx_hdr_wait &&
> >             ktime_before(ktime_get(), bgmac->rx_ring[0].rx_hdr_wait_end=
))
> >                 return weight;
> >
> > After those 100 us, later polls on the same slot fall through to
> > napi_complete_done() and wait for the next RX interrupt. Each such inte=
rrupt
> > only raises done by one.
> >
> > That means frames already completed behind the slot are held until more=
 than
> > 42 slots have completed. On a quiet link (ARP, a TCP handshake and its
> > retransmits, keepalives), could that take a very long time, or never ha=
ppen?
> > The old code dropped such a slot and parsed the next one straight away.
> >
> > The commit message says:
> >
> >     If the header of a slot is never written, the frames behind it wait=
 for
> >     the next RX interrupt, where the driver used to drop the slot and p=
arse
> >     the next one.
> >
> > Is that accurate? The frames actually wait for about 42 slot completion=
s.
> >
> > The threshold is also sized for a 16 bit (64 KiB) length, while
> > UMAC_MAX_FRAME_LEN is now programmed to 1536.
> >
> > [ ... ]
> >
> > > +                     if (net_ratelimit())
> > > +                             netdev_err(net_dev, "Found poisoned pac=
ket at slot %d, DMA issue!\n",
> > > +                                        ring->start);
> > > +                     net_dev->stats.rx_errors++;
> > > +                     goto next;
> > > +             }
> >
> > [Severity: Low]
> > On this give-up path, the same buffer goes back to the engine through
> > bgmac_dma_rx_setup_desc() at the next: label. The comment above says th=
e
> > header may still be written.
> >
> > The late header write for the old frame could land after the descriptor=
 has
> > been re-posted. The poison in the buffer would then be replaced by a st=
ale
> > len/flags word that looks valid.
> >
> > When the slot is used again, the engine may complete it before writing =
the
> > new header. That is the late-header case the 100 us repoll is meant for=
.
> > Could bgmac_dma_rx_read() then take the stale length and flags as those=
 of
> > the new frame, and pass up truncated data or stale trailing bytes?
> >
> > On BCM47xx, cpu_needs_post_dma_flush() is false, so
> > dma_sync_single_for_cpu() in bgmac_dma_rx_read_header() does nothing he=
re and
> > nothing else would catch this. Re-poisoning at give-up time would not h=
elp
> > either, since the late write comes afterwards.
> >
> > [ ... ]
> >
> > > +             /* After the RX ring has run full, the engine completes=
 a slot
> > > +              * with only the length written, 0 or a bogus value, an=
d the
> > > +              * flags left unwritten. Drop that slot alone.
> > > +              */
> > > +             if (!len || flags =3D=3D upper_16_bits(BGMAC_RX_POISON)=
) {
> > > +                     net_dev->stats.rx_over_errors++;
> > > +                     goto drop;
> > > +             }
> > > +
> > > +             /* Do not parse the rest of the frame as frames */
> > > +             ring->rx_skip =3D bgmac_rx_cont_descs(len, flags);
> >
> > [Severity: Medium]
> > What happens if this slot is the first descriptor of a frame longer tha=
n 1536
> > bytes?
> >
> > The goto drop comes before ring->rx_skip is computed, so rx_skip stays =
0. The
> > next continuation buffer would then be parsed as a new frame, with its =
RX
> > header taken from bytes the sender controls.
> >
> > The commit message says the BCM4716 engine can write only the length ha=
lf of
> > the header. If so, the single 32 bit READ_ONCE() in
> > bgmac_dma_rx_read_header() does not guarantee an untorn header. A
> > multi-descriptor frame whose header is read after len is written, but w=
hile
> > flags still hold 0xbeef, would take this path.
> >
> > The give-up path for a poisoned header above (done > BGMAC_RX_MAX_DESCS=
) also
> > goes to next: without setting rx_skip. That path assumes no frame uses =
more
> > than 42 descriptors, a limit based only on the 16 bit length. CMD_RX_ER=
R_DISC
> > is cleared, so oversized frames do reach the host.
> >
> > In both cases, a forged continuation header with flags of 0 and a lengt=
h
> > between 18 and 1536 passes all of the new checks. The frame is then syn=
ced
> > with:
> >
> >                 dma_sync_single_for_cpu(dma_dev, dma_addr,
> >                                         BGMAC_RX_FRAME_OFFSET + len,
> >                                         BGMAC_RX_DMA_DIR);
> >
> > The part of the buffer the engine never wrote is then passed up through
> > napi_gro_receive(). For a buffer recycled in place that is an earlier f=
rame,
> > for a fresh buffer it is unzeroed netdev_alloc_frag() memory.
> >
> > Could this leak stale memory to the network, for example when a router
> > forwards the frame?
> >
> > [ ... ]
> >
> > > @@ -1263,14 +1381,6 @@ static int bgmac_set_mac_address(struct net_de=
vice *net_dev, void *addr)
> > >       return 0;
> > >  }
> > >
> > > -static int bgmac_change_mtu(struct net_device *net_dev, int mtu)
> > > -{
> > > -     struct bgmac *bgmac =3D netdev_priv(net_dev);
> > > -
> > > -     bgmac_umac_write(bgmac, UMAC_MAX_FRAME_LEN, 32 + mtu);
> > > -     return 0;
> > > -}
> > > -
> >
> > [ ... ]
> >
> > > @@ -1559,8 +1668,7 @@ int bgmac_enet_probe(struct bgmac *bgmac)
> > >       net_dev->hw_features =3D net_dev->features;
> > >       net_dev->vlan_features =3D net_dev->features;
> > >
> > > -     /* Omit FCS from max MTU size */
> > > -     net_dev->max_mtu =3D BGMAC_RX_MAX_FRAME_SIZE - ETH_FCS_LEN;
> > > +     net_dev->max_mtu =3D BGMAC_RX_MAX_MTU;
> >
> > [Severity: Low]
> > This isn't a bug, but the subject "net: bgmac: fix RX frame length chec=
k" and
> > the three Fixes: tags describe a length check fix. Through those tags, =
the
> > patch also brings several independent changes into stable trees:
> >
> >   - RX buffers are mapped DMA_BIDIRECTIONAL on all platforms
> >   - BGMAC_RX_BUF_OFFSET is rounded up to 4 bytes
> >   - the RX header is read first, with NAPI repolling for up to 100 us
> >   - RX flag parsing drops CRC, oversize and FIFO overflow frames
> >   - UMAC_MAX_FRAME_LEN goes from 1550 to 1536
> >   - max_mtu goes from 1532 to 1514, and ndo_change_mtu is removed
> >
> > The MTU change is visible to users. __netif_set_mtu() returns the resul=
t of
> > ndo_change_mtu() without writing dev->mtu. So "ip link set mtu" with a =
value
> > from 1515 to 1532 used to succeed as a no-op, and now fails with -EINVA=
L.
> > Values up to 1514 now really change dev->mtu.
> >
> > The commit message also says "no frame spanning several descriptors was
> > sent", yet the remote crash fix depends on the new rx_skip logic. BCM53=
01x,
> > NSP and Northstar 2 were not tested.
> >
> > Could a minimal length check and rx_skip fix be split out for stable, w=
ith
> > the DMA direction, NAPI polling and MTU changes sent separately?
> Nah. That was the initial approach and this thing still complained.
> I'm done here.
>=20
> Florian: feel free to ignore this.

Apologies that you ended up battling the bot on your own. Fair to be
frustrated and good to raise. These situations are rare, but evidently
do happen.

The one Medium issue would be worth fixing, but occurrence is rare
enough that we can leave too.

Florian, opinion on taking this as is?
