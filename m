Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466011;
	b=PM7z9wwlX8JNPQDVA4GAoaZLGAPeZIvN4ELXqwDbvcmu4MysEKRjRYbdUZZ/SnLWwQAu
	 NQ5RRLbAetUklVvOuXQ7bSxK824QtNYhlQ7OdE9Q94MzXlYQkX4xUgC7J7ttfRjt5+p9e
	 sCjYIRfGsqeZ+PqsRhTgsgmrOrxmWauG4cDpUBLMGVdH94X77SD/twi/UtJODPft8Q0BG
	 v89T8i3s0HqwE508e5OKJhXKTbgkn99eGjqrCngcFKAOYTx95J4kuIFzr9rCu56BMciaJ
	 cNRB1kyW+YOul+3gGnGEWaMCqSAb5e0h+BN0D4aYN+RyM/LMVroCyqbn79Ylpqk3bgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466011;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=YyON05adU/4D3iupeZiWK5Ro4jQckPWg7YONryQn1sU=;
	b=NYc5vxLwAy1xC3cYckaldQpbRM5qH7EAkIMsV2esd6E8MA2CCVIWpyqTnNjx4VN1Upcr
	 G9QFWgCg90XtbKZSitrKo4HIlY9kWrB6A2hdx2Jj32RXsd6zZGY529rzusFze6yzn9wBx
	 faqCyq9x+GiZZP4ivQ8xlaHUG9nKPA5uCqQv/+PXlxTgzLME1Bx+U2Ej8GjdmL3x4Zv9q
	 047XL10c45PxwG2MxMnuw2pAFjRUEVSzyulXKlmvcisDXEXH2IswxEGxNFbc46uD82Qda
	 V43o630TDc5R4qVKwEGOb7rVAl/2+AnoO0BEzqGtA+oLwVe7FVUpHEHQJ3/qtP9oByg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=P31Zq9CJ;
	arc=none smtp.remote-ip=209.85.160.198
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73063606A320
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 00:06:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73063606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=P31Zq9CJ
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55e8d663d7aso5085221cf.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 16:06:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797466009; x=1798070809; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YyON05adU/4D3iupeZiWK5Ro4jQckPWg7YONryQn1sU=;
        b=P31Zq9CJxAyceZC2Hpnc31dB0oYT4vA75n891IWvYGl5f2pNZRKdL2l0lovP/CO/m5
         VP1bAGgF8p9iySQdy251Ox7w9Dw6bh3p9DCTrYfn/4mQJNXOcNxsOOcHhb4Mt13bWiG6
         giWZXxHfn7wtFjC2JCaS5x33tKsC5FNyqJkhjSKgVmhTCwzh2REQEFyR0oHvtMY/+JlE
         W6kjQspAkx1ddidbmFunDv4HpauiD9FxRzZbMcRCmoeJVTcMIyXb+sTusEQTrzVaLkLZ
         gfLRpKts8TAHzTUhy+2jqO+wN6FWEJtjNp879LGyJmCe4Y72o1qUeM4v/CG1sTlVhCEQ
         3dww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466009; x=1798070809;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YyON05adU/4D3iupeZiWK5Ro4jQckPWg7YONryQn1sU=;
        b=gKGsJvdaQgHaJdyrIjnUe8atkT8nZ3JN4iGTRmVTqnlNO/NKNUN3Cvpqq/lt9makWM
         UdiyCog4z78HwqseSD9MJsMtJA4FlVfT/eSJ7gcGC2P8nUCNMFu7IFeavXV9Pp/Fg3LW
         C4OMzL/o+h7tzGeoAj4vN+QO0gslzMF3AcnhgtAWYt6p+ALWii+53d/LLXo6UabpZ+zK
         d5vNmhHLGs4kh545aOCv6cDxTfhmqHlQDShUNAeczr4LyOZYh2VF0u9kTGSqXEqmd9Cg
         6vymFgUBNGJHlekG4eZoHSvxHYw/kN2aiGDLHDImg5frAuVlpfKpf79VJ6rBCZcdrCng
         yXpA==
X-Forwarded-Encrypted: i=1; AL+hErG8xqKz/3UN/ILv1HI0spLsz+ceWnLryuCyHY86JSWHriHIc3dDCTzbXY6UgA3m5uBdJwpHS+Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uHTAA9cVP7W78NWWGrpWUEFPNI0Z7LBMqJvX9KJ/JRJdKeTFPpT
	z4XaqHUkrrv4vr2BpcgN2TWyVfNwOCz6Qs36tMco1UlKj9fngs8ADpCVcUUfhKXjNzTqqgvgP0O
	PY01brKLrFw==
X-Received: from qtcqg26.prod.google.com ([2002:a05:622b:25a:b0:538:3ce0:ecd2])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:ac8:5a09:0:b0:560:21ec:18e1
 with SMTP id d75a77b69052e-5603fd759e2mr58337461cf.9.1797466009035; Wed, 16
 Dec 2026 16:06:49 -0800 (PST)
Date: Wed, 16 Dec 2026 19:06:48 -0500
In-Reply-To: <1ccaa146-c980-43a7-83ae-e7a69af18ce9@broadcom.com>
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
 <willemb.1d249a6e694f4@google.com> <1ccaa146-c980-43a7-83ae-e7a69af18ce9@broadcom.com>
Message-ID: <willemb.188cb6b9604c7@google.com>
Subject: Re: [PATCH net v8] net: bgmac: fix RX frame length check
From: Willem de Bruijn <willemb@google.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>, Willem de Bruijn <willemb@google.com>, 
	Rosen Penev <rosenp@gmail.com>, netdev-bot+sashiko@kernel.org
Cc: rafal@milecki.pl, andrew+netdev@lunn.ch, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, nbd@openwrt.org, 
	horms@kernel.org, bcm-kernel-feedback-list@broadcom.com, zajec5@gmail.com, 
	netdev@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Florian Fainelli wrote:
> On 12/15/26 18:19, Willem de Bruijn wrote:
> > Rosen Penev wrote:
> >> On Sat, Dec 12, 2026 at 3:06=E2=80=AFPM <netdev-bot+sashiko@kernel.org=
> wrote:
> >>>
> >>> Thank you for your contribution! Sashiko AI review found 4 potential
> >>> issue(s) to consider.
> >>>
> >>> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 2 =C2=B7 Low: 2
> >>>
> >>> If you believe none of the issues are legitimate, please reply to eac=
h
> >>> issue of Medium severity or higher and explain why the AI is wrong.
> >>> If any of them are legitimate and you plan to respin, please let patc=
hwork
> >>> know by including "pw-bot: cr" as a separate line at the end of your =
reply
> >>> (one such reply per series is enough).
> >>>
> >>> - [Medium] In bgmac_dma_rx_read()
> >>>    (drivers/net/ethernet/broadcom/bgmac.c), a completed RX slot whose=
=E2=80=A6
> >>> - [Medium] Two paths in bgmac_dma_rx_read() drop a slot on its own
> >>>    without setting ring->rx_skip.
> >>> - [Low] The subject "net: bgmac: fix RX frame length check" and the t=
hree
> >>>    Fixes: tags describe a length-check fix.
> >>> - [Low] When bgmac_dma_rx_read() gives up on a slot with a poisoned
> >>>    header (done > BGMAC_RX_MAX_DESCS, lines 511-515), it hands the sa=
me=E2=80=A6
> >>>
> >>> --
> >>>
> >>> net: bgmac: fix RX frame length check
> >>>
> >>> The commit reworks the bgmac RX path. It now rejects RX lengths outsi=
de
> >>> ETH_HLEN + ETH_FCS_LEN .. BGMAC_RX_MAX_FRAME_SIZE, parses the error a=
nd
> >>> descriptor count flags in the RX header, and skips the continuation b=
uffers
> >>> of multi-descriptor frames. It also waits, with a NAPI repoll window,=
 for RX
> >>> headers that still hold the poison, maps RX buffers DMA_BIDIRECTIONAL=
,
> >>> programs UMAC_MAX_FRAME_LEN to 1536, lowers max_mtu to 1514 and remov=
es
> >>> bgmac_change_mtu().
> >>>
> >>>> diff --git a/drivers/net/ethernet/broadcom/bgmac.c b/drivers/net/eth=
ernet/broadcom/bgmac.c
> >>>> index 9ef7307edd41e..840e15c361156 100644
> >>>> --- a/drivers/net/ethernet/broadcom/bgmac.c
> >>>> +++ b/drivers/net/ethernet/broadcom/bgmac.c
> >>>
> >>> [ ... ]
> >>>
> >>>> @@ -427,78 +458,154 @@ static int bgmac_dma_rx_read(struct bgmac *bg=
mac, struct bgmac_dma_ring *ring,
> >>>
> >>> [ ... ]
> >>>
> >>>> +             hdr =3D bgmac_dma_rx_read_header(dma_dev, slot);
> >>>> +             if (hdr =3D=3D BGMAC_RX_POISON) {
> >>>> +                     u32 done =3D (end_slot + BGMAC_RX_RING_SLOTS -=
 ring->start) %
> >>>> +                                BGMAC_RX_RING_SLOTS;
> >>>> +
> >>>
> >>> [ ... ]
> >>>
> >>>> +                     /* The header is written when the frame ends, =
after
> >>>> +                      * the slot of a frame spanning several descri=
ptors is
> >>>> +                      * completed, and the end of the frame raises =
another
> >>>> +                      * RX interrupt. Some chips also complete a sl=
ot before
> >>>> +                      * its header is written, bgmac_poll() keeps p=
olling
> >>>> +                      * for a while for those. Wait, unless more sl=
ots have
> >>>> +                      * been completed than one frame can use. Keep=
 the
> >>>> +                      * buffer mapped either way, the header may st=
ill be
> >>>> +                      * written.
> >>>> +                      */
> >>>> +                     if (done <=3D BGMAC_RX_MAX_DESCS) {
> >>>> +                             if (!ring->rx_hdr_wait) {
> >>>> +                                     ring->rx_hdr_wait =3D true;
> >>>> +                                     ring->rx_hdr_wait_end =3D
> >>>> +                                             ktime_add_us(ktime_get=
(),
> >>>> +                                                          BGMAC_RX_=
HDR_WAIT_US);
> >>>> +                             }
> >>>>                                break;
> >>>>                        }
> >>>
> >>> [Severity: Medium]
> >>> If the engine completes a slot and never writes its header, how long =
do the
> >>> frames behind it stay in the ring?
> >>>
> >>> This break leaves ring->start on the poisoned slot. The slot is only =
given up
> >>> once done exceeds BGMAC_RX_MAX_DESCS, which works out to
> >>> 1 + DIV_ROUND_UP(U16_MAX - 1536, 1566) =3D 42.
> >>>
> >>> The repoll window in bgmac_poll() is armed only once per stuck slot, =
because
> >>> rx_hdr_wait is cleared only at the next: label:
> >>>
> >>>          if (bgmac->rx_ring[0].rx_hdr_wait &&
> >>>              ktime_before(ktime_get(), bgmac->rx_ring[0].rx_hdr_wait_=
end))
> >>>                  return weight;
> >>>
> >>> After those 100 us, later polls on the same slot fall through to
> >>> napi_complete_done() and wait for the next RX interrupt. Each such in=
terrupt
> >>> only raises done by one.
> >>>
> >>> That means frames already completed behind the slot are held until mo=
re than
> >>> 42 slots have completed. On a quiet link (ARP, a TCP handshake and it=
s
> >>> retransmits, keepalives), could that take a very long time, or never =
happen?
> >>> The old code dropped such a slot and parsed the next one straight awa=
y.
> >>>
> >>> The commit message says:
> >>>
> >>>      If the header of a slot is never written, the frames behind it w=
ait for
> >>>      the next RX interrupt, where the driver used to drop the slot an=
d parse
> >>>      the next one.
> >>>
> >>> Is that accurate? The frames actually wait for about 42 slot completi=
ons.
> >>>
> >>> The threshold is also sized for a 16 bit (64 KiB) length, while
> >>> UMAC_MAX_FRAME_LEN is now programmed to 1536.
> >>>
> >>> [ ... ]
> >>>
> >>>> +                     if (net_ratelimit())
> >>>> +                             netdev_err(net_dev, "Found poisoned pa=
cket at slot %d, DMA issue!\n",
> >>>> +                                        ring->start);
> >>>> +                     net_dev->stats.rx_errors++;
> >>>> +                     goto next;
> >>>> +             }
> >>>
> >>> [Severity: Low]
> >>> On this give-up path, the same buffer goes back to the engine through
> >>> bgmac_dma_rx_setup_desc() at the next: label. The comment above says =
the
> >>> header may still be written.
> >>>
> >>> The late header write for the old frame could land after the descript=
or has
> >>> been re-posted. The poison in the buffer would then be replaced by a =
stale
> >>> len/flags word that looks valid.
> >>>
> >>> When the slot is used again, the engine may complete it before writin=
g the
> >>> new header. That is the late-header case the 100 us repoll is meant f=
or.
> >>> Could bgmac_dma_rx_read() then take the stale length and flags as tho=
se of
> >>> the new frame, and pass up truncated data or stale trailing bytes?
> >>>
> >>> On BCM47xx, cpu_needs_post_dma_flush() is false, so
> >>> dma_sync_single_for_cpu() in bgmac_dma_rx_read_header() does nothing =
here and
> >>> nothing else would catch this. Re-poisoning at give-up time would not=
 help
> >>> either, since the late write comes afterwards.
> >>>
> >>> [ ... ]
> >>>
> >>>> +             /* After the RX ring has run full, the engine complete=
s a slot
> >>>> +              * with only the length written, 0 or a bogus value, a=
nd the
> >>>> +              * flags left unwritten. Drop that slot alone.
> >>>> +              */
> >>>> +             if (!len || flags =3D=3D upper_16_bits(BGMAC_RX_POISON=
)) {
> >>>> +                     net_dev->stats.rx_over_errors++;
> >>>> +                     goto drop;
> >>>> +             }
> >>>> +
> >>>> +             /* Do not parse the rest of the frame as frames */
> >>>> +             ring->rx_skip =3D bgmac_rx_cont_descs(len, flags);
> >>>
> >>> [Severity: Medium]
> >>> What happens if this slot is the first descriptor of a frame longer t=
han 1536
> >>> bytes?
> >>>
> >>> The goto drop comes before ring->rx_skip is computed, so rx_skip stay=
s 0. The
> >>> next continuation buffer would then be parsed as a new frame, with it=
s RX
> >>> header taken from bytes the sender controls.
> >>>
> >>> The commit message says the BCM4716 engine can write only the length =
half of
> >>> the header. If so, the single 32 bit READ_ONCE() in
> >>> bgmac_dma_rx_read_header() does not guarantee an untorn header. A
> >>> multi-descriptor frame whose header is read after len is written, but=
 while
> >>> flags still hold 0xbeef, would take this path.
> >>>
> >>> The give-up path for a poisoned header above (done > BGMAC_RX_MAX_DES=
CS) also
> >>> goes to next: without setting rx_skip. That path assumes no frame use=
s more
> >>> than 42 descriptors, a limit based only on the 16 bit length. CMD_RX_=
ERR_DISC
> >>> is cleared, so oversized frames do reach the host.
> >>>
> >>> In both cases, a forged continuation header with flags of 0 and a len=
gth
> >>> between 18 and 1536 passes all of the new checks. The frame is then s=
ynced
> >>> with:
> >>>
> >>>                  dma_sync_single_for_cpu(dma_dev, dma_addr,
> >>>                                          BGMAC_RX_FRAME_OFFSET + len,
> >>>                                          BGMAC_RX_DMA_DIR);
> >>>
> >>> The part of the buffer the engine never wrote is then passed up throu=
gh
> >>> napi_gro_receive(). For a buffer recycled in place that is an earlier=
 frame,
> >>> for a fresh buffer it is unzeroed netdev_alloc_frag() memory.
> >>>
> >>> Could this leak stale memory to the network, for example when a route=
r
> >>> forwards the frame?
> >>>
> >>> [ ... ]
> >>>
> >>>> @@ -1263,14 +1381,6 @@ static int bgmac_set_mac_address(struct net_d=
evice *net_dev, void *addr)
> >>>>        return 0;
> >>>>   }
> >>>>
> >>>> -static int bgmac_change_mtu(struct net_device *net_dev, int mtu)
> >>>> -{
> >>>> -     struct bgmac *bgmac =3D netdev_priv(net_dev);
> >>>> -
> >>>> -     bgmac_umac_write(bgmac, UMAC_MAX_FRAME_LEN, 32 + mtu);
> >>>> -     return 0;
> >>>> -}
> >>>> -
> >>>
> >>> [ ... ]
> >>>
> >>>> @@ -1559,8 +1668,7 @@ int bgmac_enet_probe(struct bgmac *bgmac)
> >>>>        net_dev->hw_features =3D net_dev->features;
> >>>>        net_dev->vlan_features =3D net_dev->features;
> >>>>
> >>>> -     /* Omit FCS from max MTU size */
> >>>> -     net_dev->max_mtu =3D BGMAC_RX_MAX_FRAME_SIZE - ETH_FCS_LEN;
> >>>> +     net_dev->max_mtu =3D BGMAC_RX_MAX_MTU;
> >>>
> >>> [Severity: Low]
> >>> This isn't a bug, but the subject "net: bgmac: fix RX frame length ch=
eck" and
> >>> the three Fixes: tags describe a length check fix. Through those tags=
, the
> >>> patch also brings several independent changes into stable trees:
> >>>
> >>>    - RX buffers are mapped DMA_BIDIRECTIONAL on all platforms
> >>>    - BGMAC_RX_BUF_OFFSET is rounded up to 4 bytes
> >>>    - the RX header is read first, with NAPI repolling for up to 100 u=
s
> >>>    - RX flag parsing drops CRC, oversize and FIFO overflow frames
> >>>    - UMAC_MAX_FRAME_LEN goes from 1550 to 1536
> >>>    - max_mtu goes from 1532 to 1514, and ndo_change_mtu is removed
> >>>
> >>> The MTU change is visible to users. __netif_set_mtu() returns the res=
ult of
> >>> ndo_change_mtu() without writing dev->mtu. So "ip link set mtu" with =
a value
> >>> from 1515 to 1532 used to succeed as a no-op, and now fails with -EIN=
VAL.
> >>> Values up to 1514 now really change dev->mtu.
> >>>
> >>> The commit message also says "no frame spanning several descriptors w=
as
> >>> sent", yet the remote crash fix depends on the new rx_skip logic. BCM=
5301x,
> >>> NSP and Northstar 2 were not tested.
> >>>
> >>> Could a minimal length check and rx_skip fix be split out for stable,=
 with
> >>> the DMA direction, NAPI polling and MTU changes sent separately?
> >> Nah. That was the initial approach and this thing still complained.
> >> I'm done here.
> >>
> >> Florian: feel free to ignore this.
> >=20
> > Apologies that you ended up battling the bot on your own. Fair to be
> > frustrated and good to raise. These situations are rare, but evidently
> > do happen.
> >=20
> > The one Medium issue would be worth fixing, but occurrence is rare
> > enough that we can leave too.
> >=20
> > Florian, opinion on taking this as is?
>=20
> I am really appreciative of the 8 iterations that got into that patch, I=
=20
> do feel like it's a bit much for a fix and would have probably tried to=
=20
> split things up, fixing one of the Sashiko reported issues at a time.
>=20
> Since this will eventually become a prerequisite for the Flow=20
> Accelerator patch set, I dont' mind taking it from there.

Sounds good.

A third option is that we apply v3 as a fix and leave the rest
for that series.
