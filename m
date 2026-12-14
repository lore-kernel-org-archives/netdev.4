Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797239828;
	b=HA+Tp8vb7FQ2lV2lB98CATvtDRQ0uXhjRcCmY/iv0qM5CU71hAvKbyUL4dg2poSQuVTs
	 JgkBC1/sdEDzAsqD5u5luca//XPy8BJKq/HEJ9lOXoMcUwu9L4UPjWlWO03F6ULXFzYwV
	 uWq6H52KD8eb9vvMHtwAKGHkLHaIXERPoLkQtKoiaWwd4U4jfKtK+JaJ5EmwZ6+KmSvKE
	 U7OhJMF6owjfJRf1AXnqBIyhdqo2sIB6wNoXvbdeIWT0Ql76t/TguKLiwQgJb/2++4Etc
	 fTp47SyG09UpuRgIggV6SWI0VIAXZ9A5/pMmYOFOuLTKcCCucDkoZ11ya1HOqRAbPig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239828;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zOJO5syCJc4sFgC3Lv+JhcR4OfVdrWjgHkiE3vhKdlE=;
	b=uU+qP7/CtlC9/Ow3ZHlJakGUh+DrwtzputCCRTsLTXLAemMXmg9bfem0ah/cXfMt5mG2
	 FgCFhK3hc36s0f3lxwdGxovBYqELALaOapZCCXHJCFPstkuxvqc14/Eiggle/j3RwuPcy
	 AMSHh/XYDRV4qq0PTbrwPQrYgNyLmS6g0ZfVQC9PH1L/B7H426jxgH7tK1rWlEtQaVqx5
	 eWL82Td/+mSS+gz3xKwTNntVEQayhBWkt3huoU/OBoQJ25qEykCk5qV+0PodrY3etpzAz
	 WBP42bzaTyHAevYp9Vxqrg1bvmITZSjnyuYSz/1ImBmdRFYva4tLC5aYbpyJqNt3JNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="jk/x6wTZ";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3F17606B5AE
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 09:17:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3F17606B5AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jk/x6wTZ
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cc4aa18f9afso1280289a12.3
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 01:17:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797239827; cv=none;
        d=google.com; s=arc-20260327;
        b=e/jbvGegi7Ky4dQHR+9M26zr09ycZnljnPfTqQkD5HJMNELzVF5/WfKGIDrA2hErx9
         zYnC03Nu0D4/kqvCGBa8s28XmNRLFkped4RrFZdwd2gvclEKJ/dQzeo6kqr/BjA8PFFP
         ByPapj3aKWEwAh9XYwD4f1Kv7HXzfTxvQGzipnT2QB58RwqkvcebwGW3oewkA7wMgAUR
         4VacdV5BRnxbak3xFsZ9O6XnocoMAgZZp6sHAV6PqTYjRC8lw6gD9CDAuhdibxuMy0Iy
         fj1j3UKJfHNAsLahZjBM7dbSwzcH397VHaCFg8iUKLHkfiO9O/+TD5FqKNBGTgZNDgM2
         3Kdg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zOJO5syCJc4sFgC3Lv+JhcR4OfVdrWjgHkiE3vhKdlE=;
        fh=M/8FLC0TARDNZgrmS10ii6bmfoe7cbdeYxT0gxe87HQ=;
        b=COf5sXgbLztbcVbaMOYy5dFGcv1aqzkDKbZlVHm2r3s+bSrNb/+EAp3F0Jy86jFxnH
         a3rgsjmDKSzI8iENzn67YrN81ui6705cgLGywvHHYC9so8ujxZJPtwsw4dLFRnKd8pWY
         HXqYcwmaBP3T8bjyktHJNdgyZKQ3+kYYEUpEZ9KEeKzLLLrz9eOfJ+JaujaqU07OSU2J
         GBZQb4CzOKOgExla6lIPz48l5/BUmm86+q1N99SrBoSMXvcbtRImSYJzgUfnl3SE0nGq
         YHgUyBaIwqLcaYiObI5284L1AvT3edtj8osnvSYUHylC4Ci0zkvJEu5J4Wy8bz0BzY1V
         qqoA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797239827; x=1797844627; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zOJO5syCJc4sFgC3Lv+JhcR4OfVdrWjgHkiE3vhKdlE=;
        b=jk/x6wTZgH5m2uG80qClbmlJvNDa6R6tQaEL5EQPrPcCVoY98E8qZPiLayg0cn0IM4
         3aW0ErTttfpEualxra8V28SNtwD6704QLaLfZcuGvAF9L3kOmumZb9y5aX1gurMSG8fx
         2e+2ZsuFMmq/kG/FmYuREJ+hSjyTYWeqnraQ3v3JtEI6fmC9kqdvQ1rLE3X0SGMyZDHK
         t7TpBeH68QL+/vjMYfEjrCFPQlbDYdzz3XdjeiPaeINujoloetZiUhOvj2SqL418tRTE
         1SxWVOdwkxbIMiLcp0hjqc/hIYFJzM44ZCVnkwC/bQV8kX5nMERK0/gJKmd7Pd+Lkz2q
         EVzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797239827; x=1797844627;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zOJO5syCJc4sFgC3Lv+JhcR4OfVdrWjgHkiE3vhKdlE=;
        b=wjoacNHCCzNaZwPgkg1WKwGPTDA2O0UQj1vwUr9KNzwOIu+xfY0OVFKwaIUCitppH3
         xRByl965hJWLeyxFWUSPLesfrrln6/yXKeoa7l9aT3iV+0DGCJKXh4Gz3JSM8VKVmmJt
         xcP8yPEiOBCH5hJZoeqmcrwXDXLYYljOOk4tQ/3ahS4YYkE4LKmY9IUofxeTjxArZgvg
         BxWIHsepkYU8kJ6rAcW/zhloyVdSrn/emLqkaxS3cABqPy4sHR1GstqP/J5JAMYBlTuN
         vvTQFsIYjAVtgm/68qBln6aJUQ1EkOgaTQy7LPGt3VFGR29573CY9SND7WBx0UBQyhTo
         GY+g==
X-Forwarded-Encrypted: i=1; AL+hErHu5fsyNQurE5AU2VOeqCHTv2+iUNErqLIGMvBEx7Yt92EUUrHsqq3UyMHxHaSzGvSTiyYqcf8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEsvtw2zZQOMhnFkru0ZRCffVGo/UOwj9NRuhViNPVMnFL9llKj
	wIPvwWPpS7nIOd7Wk4dyqSUYhXdCyn4lwjrYlOLfapjXmjqSs0bWwm1OocMYszBOYeHeILGAN31
	t6eu+tsyGS4s984+LiSKZwL4OCEQY7bU=
X-Gm-Gg: AZFdTZflyntYYkvDTQ9ZoeVpQ2IYRDe6lSFSSrspHX3PfEAXU17Lt+XclQmSwwj7NZw
	JKU+YCOx94sskQwFl459SdELPHPtab9RZtOQXFa0FgrL6YX661fVEDsRxdhV3iYPF+7IXbiTN0g
	6h81cmh5mzhKroJdUcjVxYqW/LsCKiuovP12wt7g9c8LDZT5psuMXj/XuqKYC2xjr8JlCSnlbJQ
	IIeq0xjb+Dt10Em5l4xPnbKkGCgQEf+ppBP8BISB5NPNCpdPgwgbBas3iqDRAX5zIp2Zx+/2Iv1
	zhq2mZKStLYoz0KMgyxwQChWqVL6lFx2JNDjqVvaB2N5vBp0PQMvkya/J+7E+blGQN1ayLZ1Lbi
	BFCv1R8q8/CvvTSTPH75SANB5cyiMRCn6/MEuL8eUrCarNsEr8k0Y5RZhq/wS
X-Received: by 2002:a17:90b:5604:b0:3b3:af45:6a6b with SMTP id
 98e67ed59e1d1-3b8e9d2bbefmr4162922a91.3.1797239827077; Mon, 14 Dec 2026
 01:17:07 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208120959.1194255-2-magnus.karlsson@intel.com> <179708829034.3148.10293275460123731686@kernel.org>
In-Reply-To: <179708829034.3148.10293275460123731686@kernel.org>
From: Magnus Karlsson <magnus.karlsson@gmail.com>
Date: Mon, 14 Dec 2026 10:16:54 +0100
X-Gm-Features: Aa3M54rDq30DdFLaSdwzAwiqBS8l5k-uZjso4dqkYnLarxF7_X64VSjWLfhOBWY
Message-ID: <CAJ8uoz1ZzY=Ms_xFg1RkSE9QHy8XudjXZwBdUR6MoLrSXevvjw@mail.gmail.com>
Subject: Re: [PATCH net-next v2 01/11] xsk: add USO support for skb path
To: netdev-bot+sashiko@kernel.org
Cc: magnus.karlsson@intel.com, netdev@vger.kernel.org, 
	maciej.fijalkowski@intel.com, sdf@fomichev.me, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, 
	bjorn@kernel.org, kerneljasonxing@gmail.com, intel-wired-lan@lists.osuosl.org, 
	anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com, 
	jacob.e.keller@intel.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, 12 Dec 2026 at 16:11, <netdev-bot+sashiko@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 3 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 (1) =C2=B7 Medium: 3 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] The new USO section of Documentation/networking/xsk-tx-
>   metadata.rst says: "Stacked devices such as VLAN, bonding, or macvlan=
=E2=80=A6
> - [Medium] xsk: unaligned 16-bit header loads in xsk_tx_uso_validate()
> - [Medium] xsk: copy-mode USO drops packets on gso_partial_features
>   devices
>
> Pre-existing issues:
> - [High] This problem wasn't introduced by this patch, but the patch
>   reaches it and adds the helper that would fix it.
>
> --
>
> xsk: add USO support for skb path
>
> This adds UDP segmentation offload to the AF_XDP Tx metadata interface
> for copy mode. A new XDP_TXMD_FLAGS_USO flag uses new segment_size and
> network_offset fields. The request is turned into an SKB_GSO_UDP_L4 skb
> that is validated and passed unsegmented to the bound device's driver.
>
> > diff --git a/Documentation/networking/xsk-tx-metadata.rst b/Documentati=
on/networking/xsk-tx-metadata.rst
> > index ac15e5fddc6bf..5a002ddbb1af0 100644
> > --- a/Documentation/networking/xsk-tx-metadata.rst
> > +++ b/Documentation/networking/xsk-tx-metadata.rst
>
> [ ... ]
>
> > +AF_XDP never segments the packet itself. In copy mode, a request that
> > +produces more than one datagram is rejected unless the bound device
> > +advertises UDP segmentation offload, and the packet is passed to its d=
river
> > +unsegmented. A request that fits in one datagram does not need the off=
load,
> > +so its success does not show that the device supports USO. As with
> > +``UDP_SEGMENT`` sockets, how the segmentation is carried out is up to =
the
> > +driver, which may build the per-datagram headers in software. Stacked
> > +devices such as VLAN, bonding, or macvlan advertise UDP segmentation
> > +regardless of the lower device and forward the packet through the lowe=
r
> > +device's qdisc, where it is segmented in software if the lower device =
lacks
> > +the offload.
>
> [Severity: Medium]
> Multi-datagram requests are only accepted if NETIF_F_GSO_UDP_L4 is
> still set in netif_skb_features(). gso_features_check() in
> net/core/dev.c does:
>
>         if (!(skb_shinfo(skb)->gso_type & SKB_GSO_PARTIAL))
>                 features &=3D ~dev->gso_partial_features;
>
> xsk_skb_metadata() sets gso_type to SKB_GSO_UDP_L4 alone. On devices
> that put NETIF_F_GSO_UDP_L4 in gso_partial_features, the bit is
> therefore always cleared here. mlx5e_build_nic_netdev() and
> aq_nic_ndev_init() do this for mlx5 and atlantic.
>
> netif_needs_gso() then returns true. Every multi-datagram request on
> those devices is dropped and counted in tx_invalid_descs.
>
> Those devices still report tx-udp-segmentation as on, which is what
> the new documentation tells users to check. ethtool does not show
> which features are only offloaded as GSO partial, so an application
> has no way to find out why its packets are counted as invalid.
>
> As far as I can tell, UDP_SEGMENT sockets work on these devices
> because __skb_gso_segment() falls back to GSO partial when the device
> supports it. __dev_direct_xmit() goes through the same
> validate_xmit_skb_list() path.
>
> Is rejecting these devices intended? If so, could the documentation
> and the commit message say that tx-udp-segmentation is not sufficient
> when the device implements USO only as GSO partial?
>
> [Severity: Medium]
> Is this accurate for bonding?
>
> bond_fix_features() starts from netdev_base_features(), which clears
> NETIF_F_ONE_FOR_ALL. That mask includes NETIF_F_GSO_SOFTWARE, so
> NETIF_F_GSO_UDP_L4 is cleared as well:
>
> drivers/net/bonding/bond_main.c:bond_fix_features() {
>     ...
>         features =3D netdev_base_features(features);
>
>         bond_for_each_slave(bond, slave, iter) {
>                 features =3D netdev_increment_features(features,
>                                                      slave->dev->features=
,
>                                                      mask);
>         }
>         features =3D netdev_add_tso_features(features, mask);
>     ...
> }
>
> The bit only comes back if a slave has it in dev->features.
> netdev_add_tso_features() only restores NETIF_F_ALL_TSO.
>
> A bond over slaves without hardware USO would then not advertise
> GSO_UDP_L4. In that case this check in xsk_skb_uso() rejects every
> multi-datagram request:
>
>         if (netif_needs_gso(skb, netif_skb_features(skb)))
>                 return -EOPNOTSUPP;
>
> The request is then dropped and only counted in tx_invalid_descs, rather
> than being segmented in software by the lower device as described here.
>
> The VLAN case looks fine, since vlan_dev_fix_features() keeps
> NETIF_F_GSO_SOFTWARE. Could bonding be dropped from this sentence, or the
> text say that a bond only advertises USO when one of its slaves does?

I will fix this one and the other issues that Sashiko came up with in
a v3. They are all valid.

pw-bot: cr

> [ ... ]
>
> > diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
> > index 48a835e535188..31658ab9d0240 100644
> > --- a/net/xdp/xsk.c
> > +++ b/net/xdp/xsk.c
>
> [ ... ]
>
> > @@ -1265,6 +1348,28 @@ static int __xsk_generic_xmit(struct sock *sk)
> >                       continue;
> >               }
> >
> > +             if (skb_shinfo(skb)->gso_type & SKB_GSO_UDP_L4) {
> > +                     err =3D xsk_skb_uso(skb);
> > +                     /* Descriptors already released to user space may=
 be
> > +                      * reused, so the packet can only be put back if =
none
> > +                      * of them has been released. Otherwise it is dro=
pped.
> > +                      */
> > +                     if (err =3D=3D -ENOMEM &&
> > +                         xskq_cons_nb_unreleased(xs->tx) >=3D
> > +                         xsk_get_num_desc(skb)) {
> > +                             /* Tell user-space to retry the send */
> > +                             xskq_cons_cancel_n(xs->tx, xsk_get_num_de=
sc(skb));
> > +                             xsk_consume_skb(skb);
> > +                             err =3D -EAGAIN;
> > +                             goto out;
> > +                     }
> > +                     if (err) {
> > +                             xsk_drop_skb(skb);
> > +                             err =3D 0;
> > +                             continue;
> > +                     }
> > +             }
> > +
>
> [Severity: High]
> This is a pre-existing issue and was not introduced by this patch. This
> patch adds the xskq_cons_nb_unreleased() guard for the new -ENOMEM rewind=
.
> Shouldn't the same guard also cover the NETDEV_TX_BUSY rewind a few lines
> further down in __xsk_generic_xmit()?
>
>                 err =3D __dev_direct_xmit(skb, xs->queue_id);
>                 if  (err =3D=3D NETDEV_TX_BUSY) {
>                         /* Tell user-space to retry the send */
>                         xskq_cons_cancel_n(xs->tx, xsk_get_num_desc(skb))=
;
>                         xsk_consume_skb(skb);
>                         err =3D -EAGAIN;
>                         goto out;
>                 }
>
> For a multi-buffer packet D1..Dn, ring->consumer can already have moved
> past D1..Dk before the packet is complete. One way is that
> xskq_cons_peek_desc() refreshes the ring:
>
>         if (q->cached_prod =3D=3D q->cached_cons)
>                 xskq_cons_get_entries(q);
>
> and xskq_cons_get_entries()->__xskq_cons_release() publishes cached_cons
> to ring->consumer.
>
> The other way is that an earlier sendmsg() leaves with xs->skb pending.
> That happens when max_tx_budget runs out or the completion queue is full
> mid-packet, and the out: label then calls __xsk_tx_release().
>
> If the driver queue is stopped at that point, can the TX_BUSY branch move
> cached_cons below ring->consumer? At out:, cached_cons no longer matches
> the value saved on entry, so __xsk_tx_release() would store the smaller
> value into ring->consumer, and the consumer index would go backwards.
>
> The kernel would then re-read Tx slots that user space has already
> refilled. Could it send frames built from a mix of old and new
> descriptors, and never complete the original D1..Dk buffers?
>
> The new SKB_GSO_UDP_L4 skbs reach this branch right after xsk_skb_uso()
> succeeds. They are likely to be large multi-buffer requests. The branch
> is unchanged at the end of the series.

I will send a separate fix to net for this one.

> [ ... ]
>
> > diff --git a/net/xdp/xsk_tx_uso.c b/net/xdp/xsk_tx_uso.c
> > --- /dev/null
> > +++ b/net/xdp/xsk_tx_uso.c
> > @@ -0,0 +1,79 @@
> > +// SPDX-License-Identifier: GPL-2.0
> > +#include <net/ip.h>
> > +#include <net/ipv6.h>
> > +#include <net/udp.h>
> > +#include <net/xsk_tx_uso.h>
> > +
> > +/**
> > + * xsk_tx_uso_validate - validate a kernel-owned plain UDP header
> > + * @header: kernel-owned buffer containing at least uso->header_len by=
tes
> > + * @uso: packet length and metadata offsets; receives protocol and seg=
ment count
> > + * @mtu: maximum output IP packet length
> > + *
> > + * The link-layer header is not parsed. The IP header starts at networ=
k_offset
> > + * and its version selects IPv4 or IPv6. The caller must provide a non=
zero
> > + * segment_size other than GSO_BY_FRAGS and header_len equal to transp=
ort_offset
> > + * plus the UDP header size.
> > + *
> > + * Return: zero on success or a negative error code.
> > + */
> > +int xsk_tx_uso_validate(const void *header, struct xsk_tx_uso_info *us=
o,
> > +                     u32 mtu)
> > +{
> > +     const struct xsk_tx_metadata *meta =3D &uso->metadata;
> > +     u32 nhoff =3D meta->request.network_offset;
> > +     u32 thoff =3D meta->request.csum_start;
> > +     u32 udp_len, payload_len, network_len;
> > +     const struct udphdr *uh;
> > +     __be16 protocol;
> > +
> > +     if (nhoff < ETH_HLEN || thoff <=3D nhoff || uso->header_len < tho=
ff ||
> > +         uso->len < uso->header_len)
> > +             return -EINVAL;
> > +
> > +     /* The UDP lengths only depend on the offsets, so check them firs=
t. */
> > +     udp_len =3D uso->len - thoff;
> > +     uh =3D header + thoff;
> > +     if (udp_len > U16_MAX || ntohs(uh->len) !=3D udp_len)
> > +             return -EINVAL;
> > +
> > +     network_len =3D uso->len - nhoff;
> > +     switch (((const struct iphdr *)(header + nhoff))->version) {
> > +     case 4: {
> > +             const struct iphdr *iph =3D header + nhoff;
> > +
> > +             if (thoff - nhoff < sizeof(*iph) ||
> > +                 iph->ihl < 5 || iph->ihl * 4 !=3D thoff - nhoff ||
> > +                 ip_is_fragment(iph) ||
> > +                 ntohs(iph->tot_len) !=3D network_len)
> > +                     return -EINVAL;
> > +             protocol =3D htons(ETH_P_IP);
> > +             uso->l4_protocol =3D iph->protocol;
> > +             break;
> > +     }
> > +     case 6: {
> > +             const struct ipv6hdr *ip6h =3D header + nhoff;
> > +
> > +             if (thoff - nhoff !=3D sizeof(*ip6h) ||
> > +                 ntohs(ip6h->payload_len) !=3D network_len - sizeof(*i=
p6h))
> > +                     return -EINVAL;
> > +             protocol =3D htons(ETH_P_IPV6);
> > +             uso->l4_protocol =3D ip6h->nexthdr;
> > +             break;
> > +     }
> > +     default:
> > +             return -EPROTONOSUPPORT;
> > +     }
> > +     uso->protocol =3D protocol;
> > +     if (uso->l4_protocol !=3D IPPROTO_UDP)
> > +             return -EINVAL;
> > +     payload_len =3D udp_len - sizeof(*uh);
> > +     if (payload_len > meta->request.segment_size * UDP_MAX_SEGMENTS |=
|
> > +         uso->header_len - nhoff +
> > +         min_t(u32, payload_len, meta->request.segment_size) > mtu)
> > +             return -EINVAL;
> > +
> > +     uso->gso_segs =3D max_t(u32, 1, DIV_ROUND_UP(payload_len,
> > +                                                meta->request.segment_=
size));
> > +     return 0;
> > +}
>
> [Severity: Medium]
> xsk_skb_metadata() takes network_offset and csum_start straight from
> the Tx metadata. It only checks their order and that the UDP header
> fits in desc->len. Nothing requires either offset to be even.
>
> The header passed in here is skb->data, which is aligned. With
> network_offset =3D 15 and csum_start =3D 35, for example, ntohs(uh->len)
> is a 16-bit load from an odd address. The same goes for iph->frag_off
> in ip_is_fragment(), iph->tot_len and ip6h->payload_len further down.
>
> Architectures without hardware unaligned access behave in one of two
> ways:
>
> - Some trap and emulate the load with a warning.
> - Some do not fix up unaligned kernel loads at all: OpenRISC, Hexagon,
>   ARC without CONFIG_ARC_USE_UNALIGNED_MEM_ACCESS, and Nios II without
>   CONFIG_NIOS2_ALIGNMENT_TRAP. There the load oopses or loops in the
>   fault handler.
>
> CONFIG_UBSAN_ALIGNMENT warns as well. CAP_NET_RAW in a user namespace
> is enough to create a veth, bind a copy-mode socket with 16 bytes of
> Tx metadata and send such a descriptor.
>
> xsk_skb_uso() calls xsk_tx_uso_validate() before __vlan_get_protocol()
> compares depth with network_offset. The Ethernet and VLAN headers
> always end at an even offset, so an odd network_offset would fail that
> check anyway. But that only happens after the loads here have been
> done.
>
> Could xsk_skb_metadata() reject odd network_offset and csum_start
> values? Or should xsk_tx_uso_validate() use get_unaligned_be16() for
> these fields? The zero-copy patch later in the series reuses this
> function without the VLAN check. xsk_tx_uso_parse() and
> xsk_tx_uso_prepare_headers() access the same headers, so the answer
> probably needs to cover those too.
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261208120959.1194255-1-magnus.karlsson%40intel.com
