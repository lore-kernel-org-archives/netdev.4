Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796064656;
	b=nMZGpojXrXpRhuuqF5w7dMaXr8jtWmgTXuYP5HeL2Lor+Kv/apE0X+F3avS8ZvWQ2Gex
	 SQ3bp36rP/GwieENFipz8CA+Jsy1KNI5Qb0UmMd3A3pOQh7+PruYQfgqtz9BdBD9tMA7V
	 p6mxA6WA6CNgMHDJ1injlERcsWWJHN6fK/+WFkePpJVAqmtxknGKDvYYg5yn1t+ayS0/r
	 l89CG2Ex9ueO/Qf4C9kbHH9kyqInOb1hPlPQce7MMXgZhI73w1RP1JZhC9498kFQATR6N
	 nWUOLqX7iH8R8gPUnJ0H6XOmLRkg0MeYACGtFq0sxI6Dqo7jQczKAu6kMUNHcHVj3MQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796064656;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:
	 In-Reply-To:References:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=s5F7evdn2RhbgABgka3Y5qN0gdm1HEO++qUszW2GC2s=;
	b=iHy4T3B8x2zR0njmDASJd3qQNRcKAzVYgSAySiD4MlMQzAe5wFgxtuYP1hHnBJKYgw8Q
	 mB4NEr8fqRnIPeQfYqryuZefaTx4D7BItRFK3uKx1SEHuxlJZ0k5NR0+tnPZEmhdTZs7m
	 e24Ih1E+9NB38sEW2vJZ5jfDQxvFinLT/UPsDoByMCusZC36belnW9sZ8gmC+hto+kpvq
	 J7vKMfWeCpbsm2mBnNtvx/nhNlZpb9g3kCEUcfk75Y0wvLMhhjHwC6oD2GlY7YkFuWYpJ
	 AGtQok3ryvRG0X1oX3BsYatE1IevQEDWQirywz4BkGdUDiKLq20/+1nj4vVo9Hg0wAQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=certik.com;
	spf=pass smtp.mailfrom=certik.com;
	dkim=pass header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=boiFZeqW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D18BC606A33A
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 18:50:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D18BC606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=certik.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=certik.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=boiFZeqW
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-67db3a48dc6so13081882d50.3
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 10:50:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796064653; cv=none;
        d=google.com; s=arc-20260327;
        b=EzQ+7raiLQCdP0Rz6NMKD2XJ+TbggKE8Rk3U9AGzIXjytGVp9r/QG7pAwtFeyRzL9m
         vibLTbd9DwOkYm5mgh3shAV+J8d9JT5dl83QSe/hARpafzN4use3mYjgICMWCF5rqnm1
         x8DJhUh1YfKZiPspje5kxeZXs0Gm4La+BbuWxQ5mH8jSMYesW/CgToxKi5wVbv2QdMOL
         i7y/QKV5eL+pcJTBW8mH7Bd2HF3FJJ3oGjHmKJpwf8hYAHk+fKdalyCJDhBx80RKPBJl
         36Ugqcy5QT3zbyuJ1Gy1uAoon8VDB23CuMStz5OI2gj6QyHAdpKkx8vktPBu270BjZ7K
         +9JQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=s5F7evdn2RhbgABgka3Y5qN0gdm1HEO++qUszW2GC2s=;
        fh=iItBB4lZBy7FFCtkWc3RLorAa4gszHOfO/+/bJNI4rI=;
        b=r/6+GKFVbdIhzWpjss4+ZPygbWFDHl325HZnUQh0HnIoXuzvDsW4PbndEJXC42onTS
         2z14qh6FpOel8WDvMmkvpmM7Y6nnJZ/CfKsSFOL9v+UfvaINDbsDTS5q986kICZVeZ8Q
         hXjHh1vYqwTGpiIzXB+y8uUO5S1NZX0r4qfDANk8ezGPelfMYkvN8sCqb1/Pt/Fe4hL5
         B9rsCVaq55Jsw+xKtvvm1sfucs0MUstr9GgkPsz1olAHExtEVpXGXnHERHPuS85IRh4C
         0ByrQKhGu94TjSCCZ/k/HabvMD2YtAYeCGO8JF+xX5t8JK9MAFkGTqhcrEGKN2kNRE4Z
         x+eQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=certik.com; s=google; t=1796064653; x=1796669453; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=s5F7evdn2RhbgABgka3Y5qN0gdm1HEO++qUszW2GC2s=;
        b=boiFZeqWwd5jHk5m502zIA5ol8BdHuApxgvcRHc136xYeu5tklZvrBPvs3qNgdsPXi
         Z5x3SkJFkd3vzkjyo+1BhjcmCxhZX0Aw+CLrOebvtZiXFgdShWNfWZYhmOKe0Kt/KUKY
         TR9jumoPKkEWI7Hy1T1D6IMYmUGq/rAbIxj0Q=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796064653; x=1796669453;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=s5F7evdn2RhbgABgka3Y5qN0gdm1HEO++qUszW2GC2s=;
        b=eH+awJFc7poGPrf/NWVzs+mwxVxdKsAD4EcZHK9V8foVEs9yKgCeqXSqLxJWR2P1JC
         kGiscuED9SdesWdZuLGkIa8AkKKbxdShcGUWUV5BNnyjrgM3qz/eIC5/BOUhTcVZWF3p
         vW0HioMLHgb5Cwuz+FMzS2shfGZhfvNsEyc63FyzFhFSMouo6pXZQnWtxAwQRbe1X/kr
         KlzB0U5+UZEuSiUi9QHyHtqTPJp1IGmuuZJ+7PpE5F3K126QePNQlmAKCq69e8is+2qz
         eyl8ppfTMoB1/klupNIbR/kcOK3DYHUJJvahVLSxkjNh5sCaBmOg7kcrX3lBJGT2XZW+
         9Wew==
X-Gm-Message-State: APuU4Z8FJVUzl86IWDU/bxpQATI9cs5KbeBiuIRtIRHNy5YZwsuPPcKZ
	PQzNEj9CRigWVSLztLrwyQclo0CnOPx1SYe862cdpdDAO4FFOILS/KnIz5zXDsQEhvS1I2dyJ0M
	Fo7wIR8gcB2AtcSqv+mT6lMSLLWKrRltcWtir1DI7Mg==
X-Gm-Gg: AZFdTZfMsMgZWqm5Q8zial8Eq+i0mPgzU81fHExvGoEivoutWPK7ghFXQ9y/y4CvF/0
	PpW5z+Gk1C0d8yHrZ71+UUE0LXAcBHB1TnmLaAFVKRG0YPbj14jqtfulwb1bda+BtOmOgpVCDz0
	2tNcE0vgfSqEydTD40Y5KbpBTfjmrlS0Q5joSAi7Er0GDhtDU5i7HJliKJL9q/Rt8t41NgyjLBn
	0cjSP2eSl37RiCFr6aYXByUj4fHSexl0Ge/JhiOIBu6XlIu2d5vQ8ixyZ1538PwmCwsXMMiKdcN
	V35tk+I5oEQmUi1YqSq56d58xMK2AJ3ruc17wDU0kdpoRd+H0lxouGWJ08o9QeQ6Xd0ezu5sl8A
	kIv1OUp1DFtFWGR4p0Fw2ydq7swNGgRUuS8jLaHYdrWHR1TVpsltTmipExgHI/ELRYBAmPgdq70
	KHnaq8Y985gto9+Z6+0yo0D4CAhhEYOXqvRgrDHBjLP8n48xD9AQBUUiSgRMwHZ0vjHp2sFlv21
	mx3QwfUgX95Wk5RxGAi3Q4AyWP6rOyqTRNKIhaz6kgW8NW0094RsEsvdg==
X-Received: by 2002:a05:690e:400c:b0:67e:4603:e7c9 with SMTP id
 956f58d0204a3-67e4603edcfmr7029213d50.74.1796064652928; Mon, 30 Nov 2026
 10:50:52 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 30 Nov 2026 10:50:51 -0800
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <aw2iz0w3zt_6uHmJ@krikkit>
References: <20261127-ktls-net-v1-1-a047fdb54612@certik.com> <aw2iz0w3zt_6uHmJ@krikkit>
From: Dickson Wu <dickson.wu@certik.com>
Date: Mon, 30 Nov 2026 10:50:51 -0800
X-Gm-Features: Aa3M54ruy4C-z73qpagk2NkXuAC4RUf2KNdWYpfGD6wobpzQBJZrNmblPI5OnyM
Message-ID: <CAFaZ9eroBsmPCpF7gXgRDtWqQOvUsMYAvL4Qs=AnM5to1xyWwA@mail.gmail.com>
Subject: Re: [PATCH net] tls: rx: fix skb extension reference leak
To: Sabrina Dubroca <sd@queasysnail.net>
Cc: netdev@vger.kernel.org, John Fastabend <john.fastabend@gmail.com>, 
	Jakub Kicinski <kuba@kernel.org>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Mon, Nov 30, 2026 at 04:22 PM, Sabrina Dubroca wrote:
> Once we have
> https://lore.kernel.org/all/bd169df0-f88c-417b-91aa-c9b0f11a28b8@mid.andrii.net/
> tls_strp will not receive skbs with any extensions (MPTCP and PSP
> combined with TLS should not be valid [1]), and it's the only case
> where we would still have extensions?

As far as I can see, yes. With that patch the data skbs that end up on
sk_receive_queue all go through tcp_cleanup_skb() first: in
tcp_data_queue() before the in-order/ofo split, in the
tcp_rcv_established() fast path, and in tcp_fastopen_add_skb(). The
backlog only drops the secpath, but those skbs get the full cleanup
when they're processed. So only MPTCP and PSP keep theirs, and the two
I reproduced with, TC_SKB_EXT and SKB_EXT_BRIDGE_NF, would be gone
before TLS sees the skb.

> If we go with this, I think it would make more sense to do it as soon
> as we're done with the current record, instead of waiting until we
> start working on the new one.

> And probably a DEBUG_NET_WARN_ON_ONCE(skb->active_extensions) in
> __copy_skb_header() to help avoid this mistake.

Makes sense. If Andrii's patch goes in, I'm fine dropping this one. If
you'd still like the TLS side covered, I can send a v2 that resets the
anchor's extensions once the current record is done, with the
DEBUG_NET_WARN_ON_ONCE() as a separate patch. Your call.

Thanks,
Dickson


On Mon, 30 Nov 2026 17:22:39 +0100, Sabrina Dubroca <sd@queasysnail.net> wrote:
> (dropped security@ since this is public)
>
> 2026-11-27, 08:47:22 +0000, Dickson Wu via B4 Relay wrote:
> > From: Dickson Wu <dickson.wu@certik.com>
> >
> > tls_strp_load_anchor_with_queue() reuses strp->anchor for every record
> > and calls skb_copy_header() to copy the header of the first queued skb
> > onto it. skb_copy_header() goes through __copy_skb_header(), which uses
> > __skb_ext_copy(): it takes a reference on the source skb's extensions
> > and overwrites the anchor's extension pointer without dropping the
> > reference the anchor already held. When the received skbs carry
> > extensions, for example TC_SKB_EXT set by tc or SKB_EXT_BRIDGE_NF set
> > by br_netfilter, every reload of the anchor leaks one skb_ext.
>
> Once we have
> https://lore.kernel.org/all/bd169df0-f88c-417b-91aa-c9b0f11a28b8@mid.andrii.net/
> tls_strp will not receive skbs with any extensions (MPTCP and PSP
> combined with TLS should not be valid [1]), and it's the only case
> where we would still have extensions?
>
> [1] well, for now at least
> https://lore.kernel.org/all/cover.1782123118.git.tanggeliang@kylinos.cn/
> but keeping the MPTCP extension that late after MPTCP doesn't make
> sense so MPTCP should also drop them before the skb reaches TLS.
>
> > skbuff_ext_cache is not charged to the memory cgroup, so the leaked
> > objects also escape memcg limits.
> >
> > Drop the anchor's extensions with skb_ext_reset() before copying the
> > new header.
>
> If we go with this, I think it would make more sense to do it as soon
> as we're done with the current record, instead of waiting until we
> start working on the new one.
>
> > diff --git a/net/tls/tls_strp.c b/net/tls/tls_strp.c
> > index 53d3256d0..8ad7f339d 100644
> > --- a/net/tls/tls_strp.c
> > +++ b/net/tls/tls_strp.c
> > @@ -475,6 +475,7 @@ static void tls_strp_load_anchor_with_queue(struct tls_strparser *strp, int len)
> >
> >  	skb_shinfo(strp->anchor)->frag_list = first;
> >
> > +	skb_ext_reset(strp->anchor);
> >  	skb_copy_header(strp->anchor, first);
>
> And probably a DEBUG_NET_WARN_ON_ONCE(skb->active_extensions) in
> __copy_skb_header() to help avoid this mistake.
>
> --
> Sabrina
