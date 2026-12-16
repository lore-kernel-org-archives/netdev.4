Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797457995;
	b=WHh0dCYX8MUM9TWis+ZTh7uvW5GaVEZLx0/uk8dTk8FwttgUKDykZ6e6/t+DZdaVhPRZ
	 yaFPmRgVBI8GYEcIhIwlCiL15yIk/ObCwnHfGggqNmSO0tS7LIA5Tm2Jf9uS9QYwl6jzc
	 7bb1usen7ieg/VGAlxBtcaeeVgZVwwHVhEMCuaU4o2DQKpHx+Jot/UOluNfnXPicJ8ppP
	 y6Nk5SOdpLoxt1w0ovW3uNPfWTDDjiLSjdezIlr8AT6DcnWR/yOGlq14+lsOlmL/5JvBD
	 89CoVJ+jqIoFNwUTBGKajmZkLAuN2lDrDsvwy4/M5pjIad8RKXM2eEjDP7CTgw1S8qQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457995;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Mjxrpsg8PMkpfAaTCcfEdecnbP1qh7zWgPo8pUxz6cc=;
	b=wZjqjEMl+gzkxNIHFvApS0mVkno6ur2kRtBElgVAZ0f0LpsX9A30OGNp9MV4XB+OWtJM
	 8WRh2nW/8Rknvf+llg0hFsimjiHUcAj1GqXa2YzxcDEeN/cJVfMWePb3RKyZlri0ql2ax
	 06RYUZdmQlYz+Ai2p5HHsUsrqZDgCjUO9jtvLgwz3J0jEBKrHitgqJToQY2qTMttvIbJZ
	 6VWdWN+XCeisPrBZqzdo7kb4UcF7Um74vyTrr0kVX1KpF7+5+eQr2H+ytxNFeGLI8HKtR
	 XWXxhHQT8ZB8Ywjk4qjdQXMK8lzTWS2/yxcVXtDn8hy4TD54hXqFzBIlSiyojYchjuQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=I73eAuMY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.48
Received: from mail-ua1-f48.google.com (mail-ua1-f48.google.com [209.85.222.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7240F606A337
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 21:53:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7240F606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=I73eAuMY
Received: by mail-ua1-f48.google.com with SMTP id a1e0cc1a2514c-9a1861ba29dso375162241.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 13:53:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797457991; cv=none;
        d=google.com; s=arc-20260327;
        b=K0REAUsiw0fpf8oipkzLxTHel5UhNSwM2OcINkrylBrDJO8atNUAg9xDQvjfjR1HKv
         Fn5xkRpRI7QrA5NlGSnaqtwrrBSVQtHmZAhGAsSHL9DzX95d3AoR2d0/5jkYT24XT6mx
         0zp5x7yyuJpHE5n66iqUm/9HawK3+jBUJsAAQIvzCDtpClGSp8xH4nIKafdtQ+zLhbRy
         RGPWJh4qGbSXF5VS27YAlN9MOIBmhb4v2JKN9ntjXmWW9GnJn+31rC5uBvkBER62we34
         ahU2WnBF0eioqc16fYFn0htGIHj4sL0fwp1dQyj9QpnohLVjHIstpMuRAbqKKOuS/R2f
         qGHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Mjxrpsg8PMkpfAaTCcfEdecnbP1qh7zWgPo8pUxz6cc=;
        fh=OK+zpul97wxrN9QQxxZzTlR4YkfetZP7Od8GWe1ujDY=;
        b=P8iYlLhDewygv5GEuRlDok7AdEOaa5ODD6Bbh73r2pAXMQ+/mn2YpTzJ6uzPOy6ivE
         VBfsie8jdbvakwD8leHNLG0+VBp7VjeRrFcOyHhcTi45IR/OmImtvd7JlQnAIge0gsbZ
         h6DddpwLXYbntY1RK3wpQsXOsP1fkL1oub4YLI0AadcPPVfxKpRNxH+uF8lD9Slu85u6
         D3P32MOrCjrXSuKW5KiMpkUuswR7baizNazu1ML7pYObwOIq+YYH5ug57iZPs02wSNp5
         U4mFV6YC+0fzxa6WlPiY0xfLblKf1i+7g0BhB9y59yV5NrhZ0hdM6FjKOwfYOhx5E7L6
         hAhQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1797457991; x=1798062791; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Mjxrpsg8PMkpfAaTCcfEdecnbP1qh7zWgPo8pUxz6cc=;
        b=I73eAuMY572FZFsD84rg13lS9Vr1MWTI1vlm+lwnS25rUlPYAueYfx5pU94EvXxpTN
         FK1lEyyiRihQsUu/GdeveBd/0IGnjSpXzwsj+7jio/IK/ucpL+94WnLoTZ/huF5nWgi6
         8ieDwZxgxj+3LExXfV7S4Go1Ix4FX44EfQVSvmcU9HMpABQ2QdRVEJkE8A/1ykU/ej1l
         0SgzLBiqZ640a7pgCfgyYFsanEMwzls0Rwpu10YgyLh9g7mv/uijIPHdCg8f49Y/cryX
         zemxppeBT3RmzFDMiFcsssaLWkKv0AxjDh7BvdzT8/AuvNGIlZymM6B/qYZhXcyfQbS2
         2AnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797457991; x=1798062791;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Mjxrpsg8PMkpfAaTCcfEdecnbP1qh7zWgPo8pUxz6cc=;
        b=SkmjkIYpALXdXC7RvTDXEA+aGGjLDBTbprF7HZ3ezNd9ftAZbu2fD992kC5zlvc7Ub
         uY1CbEOjbcQv3k5ZjVgqff82vjfaoN7nhShYR9Zmu7uI/lFK+spLOqS4P+E8RUSFq3Wg
         pOIcQh31HBseoBMZGhv1Cr9f9NUoQ07fF+y1EoCAgQW6xD+HlAeQm7pt+i6YKo1p6Qlc
         rZX7xHN3e2n23gzK+5CAGcz78H/wvbEN14gVC1nDgprGffMZa2ppkKwSUaQHWGtdUYkr
         2K+rYA+gSGmtweb63a+M30/OvpANjZfbL5KIpX7bXAOiMIgtlP5LLnFHa7pQ/R7nQTjV
         T+tA==
X-Gm-Message-State: AB4q+uHgTrpB3tbpb0QsXQMvxklzbC/qpg7kI4qvlt6QlDcGAsvX2Fej
	aCQLKH4qdgHiFBOmADdPi8l6FJhS8rvu1XaF6Z8N6h5Ilf/Sb6xuieA0+AYC4ryBhF+QhS1PwKs
	H8OuDKVJyBuom2inW0vind0Ct4ddIZAV4qL62aOQVmA==
X-Gm-Gg: AZFdTZdvurWrMKqyRcFIY8nDRkbgbSq7va9AOVWOrui7o6yWUVylNAowZf+fmuiQIay
	4KIHXrwUxBUextipBKhRfx4XLyW2VFBPx7m8RMyxVy6xGssiDGSRoTykpgfWfOnIsYTwwC9FuHV
	KVdIVhJ3OmU9O3PijVgjyiK0rHwQi547ldHSPCacxtpabSrbLc+RNalc5rUaKg5JkIvOM9fLr0l
	sjmVMnvaj1CuoNB8Ul8DRE4LTdrUZVOcp/JJ0HS7bZTH5e0yoiWLReqvQ6aRbN2ytI2dYcuTkoj
	tu8B+UDF2JvKN3r77ekUUYso0HtmuVZAk81aunQj60xbh/dDgr7KzMLhEWWgR3fLEgWb7l2JTXE
	ZEFGHT6zkMRN05U4iIJg/LUw3QpUEA8Aeqe+Jrmzc0KcMMT9N39SKwCMGerL9SujmElYygW9Qw1
	3Znj4n9mWlRX47mn5a1AbI1Fn5+tdDGtWfwNNCJ4a0t1QytK3dS+yIao5q9U8q1IYaIce8y7Beg
	bxMNIIrvTOXkj6Bq6BMFtOKI2Focatu2qvmS3nr7nXARIV6BvgsI0BHeFJtdXM6VGI=
X-Received: by 2002:a05:6102:3f45:b0:7db:7ff1:e2ec with SMTP id
 ada2fe7eead31-7dd5fbd8ac5mr595615137.34.1797457991221; Wed, 16 Dec 2026
 13:53:11 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210184843.1791918-4-rjethwani@purestorage.com> <179727713389.3136.7102682377466809800@kernel.org>
In-Reply-To: <179727713389.3136.7102682377466809800@kernel.org>
From: Rishikesh Jethwani <rjethwani@everpuredata.com>
Date: Wed, 16 Dec 2026 13:52:59 -0800
X-Gm-Features: Aa3M54q7ter9a-P7Ao5h6FEJ_Z6Q_yu80KPg44opxpI7PfsqtFa9isaveP3V_XY
Message-ID: <CAKaoeS2icTVikEutA+1dj8XMYf46Fvriw4h3hjOCwcijaAHgHg@mail.gmail.com>
Subject: Re: [PATCH net v5 3/8] tls: device: don't let the NIC encrypt
 fallback output again
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, kuba@kernel.org, sd@queasysnail.net, 
	john.fastabend@gmail.com, davem@davemloft.net, edumazet@kernel.org, 
	pabeni@redhat.com, horms@kernel.org, andrew+netdev@lunn.ch, 
	willemb@google.com, tariqt@nvidia.com, skhan@linuxfoundation.org, 
	corbet@lwn.net, sdf@fomichev.me, joe@dama.to, alice.kernel@fastmail.im, 
	rdunlap@infradead.org, linux-kselftest@vger.kernel.org, 
	linux-doc@vger.kernel.org, shuah@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 11:38=E2=80=AFAM <netdev-bot+sashiko@kernel.org> wr=
ote:
>
> Thank you for your contribution! Sashiko AI review found more severe
> issue(s) in other patches of this series. This mail is only an FYI, in ca=
se
> you want to address the nit picks below when you respin.
>
> Low priority / nit picks for your consideration:
>
> - [Low] Since this patch, tls_is_skb_tx_device_offloaded() in
>   include/net/tls.h returns true only when skb_is_decrypted(skb) is set.
> - [Low] Bonding and cxgb4 used to steer all packets of an offloaded
>   socket the same way.
>
> --
>
> tls: device: don't let the NIC encrypt fallback output again
>
> This commit adds a skb_is_decrypted() check to
> tls_is_skb_tx_device_offloaded(). With it, drivers no longer apply TLS
> offload to software fallback output or to pre-offload data on an
> offloaded socket. The tls-offload documentation and the comment in
> tls_set_device_offload() are updated to match.
>
> > diff --git a/Documentation/networking/tls-offload.rst b/Documentation/n=
etworking/tls-offload.rst
> > index cf0e599c06a12..1c4becb6d3ea3 100644
> > --- a/Documentation/networking/tls-offload.rst
> > +++ b/Documentation/networking/tls-offload.rst
> > @@ -138,6 +138,10 @@ through the driver and which belong to the offload=
ed socket will be after
> >  the expected sequence number and will have kernel record information.
> >  In particular, already encrypted data may have been queued to the sock=
et
> >  before installing the connection state in the kernel.
> > +Such segments do not have ``skb->decrypted`` set, and
> > +``tls_is_skb_tx_device_offloaded()`` returns false for them, as it doe=
s for
> > +the output of the software fallback. Drivers must not apply TLS offloa=
d to
> > +them.
>
> [Severity: Low]
>
> tls_is_skb_tx_device_offloaded() now requires skb_is_decrypted(). Can the
> driver branches that were written for these non-decrypted segments still
> be reached?
>
> In mlx5, mlx5e_accel_tx_begin() calls mlx5e_ktls_handle_tx_skb() only whe=
n
> the helper returns true. The SKIP_NO_DATA case there does:
>
> drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_tx.c:mlx5e_ktls_han=
dle_tx_skb() {
>     ...
>                 case MLX5E_KTLS_SYNC_SKIP_NO_DATA:
>                         stats->tls_skip_no_sync_data++;
>                         if (likely(!skb->decrypted))
>                                 goto out;
>                         WARN_ON_ONCE(1);
>                         goto err_out;
>     ...
> }
>
> The likely() path now looks dead. Any skb that still hits SKIP_NO_DATA
> would take the WARN_ON_ONCE() and be dropped.
>
> chcr_ktls_xmit() is reached through the same helper from the cxgb4 sge.c
> path. Its start marker branch was written to send pre-offload bytes as
> plaintext:
>
> drivers/net/ethernet/chelsio/inline_crypto/ch_ktls/chcr_ktls.c:chcr_ktls_=
xmit() {
>     ...
>                 if (unlikely(tls_record_is_start_marker(record))) {
>                         atomic64_inc(&port_stats->ktls_tx_skip_no_sync_da=
ta);
>     ...
> }
>
> A decrypted skb should always start at or after the offload start
> sequence, so this branch also appears to be dead now.

Agreed, both are dead now. The start marker is a zero-length record
ending at the offload start sequence. A marked skb can't start before
it: only offloaded sends set the mark, "tcp: don't add TLS offload data
to an unmarked skb" keeps them out of unmarked skbs, and TCP split,
collapse and shift preserve or compare the mark.

So mlx5's SKIP_NO_DATA can only be reached by a marked skb that breaks
that invariant. That skb would hold plaintext, so the WARN plus drop is
the right outcome there.

I'd rather not touch mlx5 or chcr in a stable fix. I'll remove the dead
branches in a net-next follow-up, along with the start-marker bypass in
tls_sw_fallback().

> The statistics section of tls-offload.rst still describes the counter
> like this:
>
>  * ``tx_tls_skip_no_sync_data`` - number of TX packets which were part of
>    a TLS stream and arrived out-of-order, but skipped the HW offload rout=
ine
>    and went to the regular transmit flow as they were retransmissions of =
the
>    connection handshake.
>
> The mlx5 counters.rst description of tx[i]_tls_skip_no_sync_data is
> similar. These packets no longer reach the driver. Won't the counter then
> stay at 0 for exactly the case it documents?

Yes. v6 states this in the commit message, and the net-next follow-up
will update tls-offload.rst and the mlx5 counters.rst entry.

> Should the statistics documentation and these mlx5 and chcr branches be
> updated to match the new contract described in this hunk?
>
> [ ... ]
>
> > diff --git a/include/net/tls.h b/include/net/tls.h
> > index 0b001b8ab1c3b..9998b55820919 100644
> > --- a/include/net/tls.h
> > +++ b/include/net/tls.h
> > @@ -365,7 +365,8 @@ static inline bool tls_is_skb_tx_device_offloaded(c=
onst struct sk_buff *skb)
> >
> >       return sk && sk_fullsock(sk) &&
> >              (smp_load_acquire(&sk->sk_validate_xmit_skb) =3D=3D
> > -            &tls_validate_xmit_skb);
> > +            &tls_validate_xmit_skb) &&
> > +            skb_is_decrypted(skb);
>
> [Severity: Low]
>
> Bonding and cxgb4 use this helper to pick a slave or a queue. Now that th=
e
> check is per skb instead of per socket, can one TCP connection be split
> across two links or two queue classes?
>
> In __bond_start_xmit():
>
>         if (tls_is_skb_tx_device_offloaded(skb))
>                 return bond_tls_device_xmit(bond, skb, dev);
>
> Only decrypted skbs now go to the tls_netdev that __bond_sk_get_lower_dev=
()
> chose at offload time. That choice is bond_sk_hash_l34(sk) % count over t=
he
> usable_slaves array as it was then.
>
> Other segments from the same socket fall through to bond_3ad_xor_xmit().
> That includes pure ACKs, FIN-only segments, pre-offload retransmits and
> fallback output. bond_3ad_xor_xmit() rehashes with bond_xmit_hash(skb) ov=
er
> the current usable_slaves array.
>
> In steady state both hashes pick the same slave. The array can change
> after offload while tls_netdev is still enslaved, for example when anothe=
r
> slave gains or loses carrier, or a new slave is added. Could TLS record
> data then keep leaving on tls_netdev while the ACKs and FIN leave on a
> different link?
>
> With TC-MQPRIO configured, cxgb_select_queue() does:
>
>                 if (xfrm_offload(skb) || is_ptp_enabled(skb, dev) ||
>                     skb->encapsulation ||
>                     tls_is_skb_tx_device_offloaded(skb) ||
>                     (proto !=3D IPPROTO_TCP && proto !=3D IPPROTO_UDP))
>                         txq =3D txq % pi->nqsets;
>
> Only decrypted skbs are now forced into the regular queues. Suppose
> netdev_pick_tx() returned a queue >=3D nqsets. The non-decrypted segments=
 of
> the flow would then go t4_start_xmit()->cxgb4_ethofld_xmit() into the
> rate-limited ETHOFLD queues, while the TLS data uses the normal queues.
>
> Documentation/networking/tls-offload.rst says "pure ACK packets should no=
t
> be reordered with respect to data segments". The commit message says thes=
e
> packets "take the normal TX path", but it doesn't mention that the flow
> can be split.
>
> Would it make sense to keep a socket-level check for the bond and cxgb4
> selection paths? The lower driver xmit checks, such as
> mlx5e_accel_tx_begin() and the ktls tx_handler check in cxgb4 sge.c, woul=
d
> still require skb->decrypted. The double encryption fix would therefore
> stay in place.

I looked at this, but a socket-level check in bonding breaks the case
this series fixes. tls_validate_xmit_skb() passes skbs unchanged on a
bond master and runs the software fallback on any other device.

Take a socket offloaded through bond0 and rerouted to a VLAN or macvlan
over bond1. The fallback encrypts at the upper device, and its output
keeps skb->sk. With a socket-level check, bond1 then sends it to
bond_tls_device_xmit(). tls_netdev isn't a slave of bond1, so the skb is
dropped, along with the ACKs and pre-offload retransmits. With the
per-skb check, that output follows bond1's normal transmit hash.

On the split you describe: offload over a bond requires 802.3ad or XOR
with layer3+4. __bond_sk_get_lower_dev() and the normal transmit hash
both use the layer3+4 hash over usable_slaves, so they agree until the
slave set changes. After that, unmarked segments rehash like any other
TCP flow. The packets affected are ACKs, FINs, pre-offload retransmits
and fallback ciphertext. None of them needs the device's crypto state,
and the drivers' TLS paths skip zero-payload skbs.

So the cost is reordering on another link after a slave change. TCP
tolerates that, and a socket-level check would drop those packets
instead. The "Out of order" text in tls-offload.rst is about NIC crypto
processing reordering packets, not about bond slave choice.

For cxgb4, marked skbs are still kept below nqsets, which is all
chcr_ktls_xmit() needs. With mqprio, unmarked segments of the socket
are now shaped like any other TCP flow in their class. A socket-level
check would be safe there, but I've kept one rule for every caller.

v6 adds the slave-rehash note to the commit message.

I also added the backport prerequisites to the commit message. This
patch only works together with the two earlier patches in the series.

> [ ... ]
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261210184843.1791918-1-rjethwani%40purestorage.com
