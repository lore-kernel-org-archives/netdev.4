Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796934744;
	b=u4uGZCzkbcEGwykW8M4e58A9HT8cwc6StMqc8WoUhkG2t1MVHsQPLLDFL0cezlRqnZ92
	 TD1rtRJ+Q+uoI0R9+6uMiHqOv7ygktPe6NozuNDbOLMgofz/iQWPXHplMAZnAq69bkZ6f
	 wmo2ODlz/pDio32L7JhSr1EoAfIZ9S8hxAxoyL+douNKivQwZzT9f0tUsaYwybIY0k50n
	 KdEmHIhKoY/Rw/vYxTc96UivIee9FmKBd9AgYkJovUeUWU7pq89pGzj9pXrSaknQbuE5G
	 rPiiHF3HexPNDnCjGqI+1p3qNtA/8v/7XNnKiLgrdaV5OnDz4vSIs5vjtwdkipGuZ4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934744;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=pWQWpxHv+8GIv2RA75Ggpb6Ew4l7erndRaVjxp5NKuY=;
	b=39m1JptBFxM/js8RgCNm+5fYbCmq/+yMl5nPPlDQinZVrIftltVjuGqMQzRf5SAznNL6
	 lB2fJ/l6ircPmCSUhjuFKZzvNPUI6O9mWv0Oj1u1ztWfpZq12sZdWegvegQU8kvxI6wqy
	 /3f/PweAcVs5dD2y7Mq1oavTRlD4rKXlXh2z/15LKRDeTKQj39StMSXjT5LoF1a/X8WQ4
	 q45V0vVx/N2oq33zvSrkViInlP07L26xkj38w4j2oEozIQD76LuZMhIMoUY/IRnPCEbYf
	 RSgPp8/bEeYpT5hcwZWxfkuBZACa9+zL+XbPkuSwymgeDt8E4LnJefRxsdCHa0s11dA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="X/6dZhtH";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F03C3606A31D
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 20:32:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F03C3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=X/6dZhtH
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6ba4ce91e21so479a12.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 12:32:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796934742; cv=none;
        d=google.com; s=arc-20260327;
        b=raOHvzGOcncoYX5lihBJXLQgULU183qBYJd9HXaWuI2n257gMo+VDNWhcdsGHxW4Qo
         SkA+yr27Ivdcm6QfUzO0nf0RHe4CikER9VrCF1ZjLEz/K0kn8s1c1sf+iAsI49yV3cM+
         EQvXN+sAhPFJQ8SK+Z12js87CRTGoN94NLw4AHOQqAHuIV9AQRjcSOS3MG7SZsOtrsdb
         b5GmPz+MYZdqozvxKti5IGLU1TABmz+CHxjnFH6ssuArAWwba8mPIE3UMKBYEgTA/QJt
         Xf7tyS5nRB8PpWv7ulUgnyG1XYsjWGNuTtTLifd1MjET67bxsD0vMqBr+noIIY8L6g+3
         w/Yw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pWQWpxHv+8GIv2RA75Ggpb6Ew4l7erndRaVjxp5NKuY=;
        fh=yFCUxzMIvTkcpnw81la0sOxX9rTFivUFLVZSNrdmZ08=;
        b=RKJaGo0m/RN1av9M5xijuY3eih3xTC1M/eC/8q+RG0L/VGqyiQYcyIdcuJb4aRurdI
         oTlsxYMYcrGtj5495i3VJ1AH+mKxehxT8z56EPam5jW2mdgsOz9dW73cHAnLW3NNLsOD
         WRDZ/h1UW+wkiIWGf7O0jqX/OrsJVIjTx7d15gMVxysaQEILzqJ36ZOO3zhnhjvR8fFu
         tH5FTdfrvtLSM5/E9Kb4NHYOARI7KQs9ge9Q7pgnxeTW0md1By99U070EAq7fqqAOrig
         N8u3p37GBCjVALJuzom7zhR0cKP22dZO4aYiosOcbxflHBYv1jSyChvlJkqT7Ryw1Ecc
         IWnQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796934742; x=1797539542; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pWQWpxHv+8GIv2RA75Ggpb6Ew4l7erndRaVjxp5NKuY=;
        b=X/6dZhtH0rta9lJGga6QkoBF8MuguhPpRunrz/l0C+8/pebgi1FRBdtP758C9gvjgX
         caGCUkh6HfjQODsWlqvEnMxx0iUzDdsVOIm/9ZxYA9eDhQeG/4kc5SIX8OoNsOZT55dR
         sb4kHk4fybJwGuZ3tMjv/7ZAdV5XvFKtQyZ+0wMxqYScLBrJeCALHOfpACV5AwZvCK2Y
         /SnQDopKQ10A+NveS8g83HXvUECkelG+9EkD6D8vz5dfM+N7SGubYOE/uNPWt19xA5go
         ri6wUZyTpju+nBj/6p8OV83juNwRO3yoojzYr4BLeA0sskjtkvqIoHjtaoPzcn5lYSie
         9jTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796934742; x=1797539542;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pWQWpxHv+8GIv2RA75Ggpb6Ew4l7erndRaVjxp5NKuY=;
        b=JI3ZJBPWtk4EeM1FEKPjTD3Q04f87G9AWfeIOC9uLNUFSweI6wW1zGWtXMGZZR3bE/
         R+ZoHN127DmGqptJpQ/uFwMLGm1O1eTmJvWyX0OsCQJFeYgbcMAWiQJUWWfuIU8MRkb2
         XX9WuDnyHx3Ad/itJJwWeWnIKmQdYymi6MWMV0OwF0M2TJpCbbNMXI0hucQ3+lKJiUiw
         dfraRduy5Imxyor+DTrPESAmnbBZ4ckZaajBqmfMaYipNCtKj6V0LvODRfHFx3oKcukt
         wy2EX8wUFygD11H/yyqEXxQ/GBzSIeXFfrbvS1LlfljeOkTYtLFEo7NcXp8U09KtC6zE
         9wyw==
X-Gm-Message-State: AB4q+uH7I4TCH7vw0I7taNMH00Vo5Agwx1wq0ihvE80nQdJIh55STF0o
	fJIkULN8oPAgOevDU0NJMwUZ0MVS8zS/JG/d2OeJ/kVNvJDBHVA6l/2NBgcYZZtGfFv8qRaz3kq
	5+3Ai/AmeAsICZwAfcJ/Hb1p/vV9S/5QSxVWCOM4J
X-Gm-Gg: AZFdTZeONDvVkEJaKRm5gKitBCkSlTYseiLpV9wXiL9l+UCuE6/X7SvPJcVrgQGyKlW
	ZN4w/ePTLVbc94DZjYddATibYeqLjyCdhehWgVKkRDEWcvN0PDTVRBRI7KWuj/rn3bxPsR8cT34
	wUL2cwHRrEqD13MBkAfT0N5fM12xLR54UgrXlRuWXOSw6yHlHPA6Qoe9qqZvg72Yj+QvIMfus7q
	Yg2/65SJkdlVcZRriLRVkTLoE8K5Ify2QNk1+rVAajfkpjjLdSTFYEXMa41bkfohgOKBG84XkWd
	aYAODI7gzhqFJ8ld9b02M5rV5GpNlvS8qSsVtgPsQ8/0+5NiuuF+IdIwJUckhpIhndzu/Z/UPQK
	NvYZf26cStw/UjKIMp5yXm1ST0drHDeKMACNN5T6GX0K7s0NiyL87Ok+D/2iqJVh2ihcuuI9fcD
	21CbJWr7RWT+USqkfouWi5P4kDNrzJZ/NQzrmsEelNFO9WSC6HFZx91WwguIXcxrrLiMF2/w==
X-Received: by 2002:a05:6402:f:b0:6bc:c273:dbf7 with SMTP id
 4fb4d7f45d1cf-6c01419213bmr67009a12.33.1796934741779; Thu, 10 Dec 2026
 12:32:21 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796769075.git.tavip@google.com> <ee3dde496ad3c06ff12c36d822a7f04dc3ee4c71.1796769075.git.tavip@google.com>
In-Reply-To: <ee3dde496ad3c06ff12c36d822a7f04dc3ee4c71.1796769075.git.tavip@google.com>
From: Mina Almasry <almasrymina@google.com>
Date: Thu, 10 Dec 2026 12:32:10 -0800
X-Gm-Features: Aa3M54qgc_RcsI2C9YLj94bnspNgLALjgY-MI4LRj0Vmqsb0AOiP1q1l7Iccycs
Message-ID: <CAHS8izM_2_0gLsy4k8p_7mKjzi3OGsteafL6TDr8a4k8mOa8cQ@mail.gmail.com>
Subject: Re: [PATCH net v3 4/8] inet: frag: propagate unreadable flag during
 fragment reassembly
To: Octavian Purdila <tavip@google.com>
Cc: netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Narcisa Vasile <narcisav.kernel@gmail.com>, Stanislav Fomichev <sdf@fomichev.me>, 
	Kaiyuan Zhang <kaiyuanz@google.com>, David Ahern <dsahern@kernel.org>, 
	Ido Schimmel <idosch@nvidia.com>, John Fastabend <john.fastabend@gmail.com>, 
	Jakub Sitnicki <jakub@cloudflare.com>, Jiayuan Chen <jiayuan.chen@linux.dev>, 
	Sabrina Dubroca <sd@queasysnail.net>, Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
	Jesper Dangaard Brouer <hawk@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>, 
	Edward Cree <ecree.xilinx@gmail.com>, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 7:07=E2=80=AFPM Octavian Purdila <tavip@google.com> =
wrote:
>
> When IP fragment reassembly combines fragments that land on different RX
> queues (for example a readable first fragment followed by an unreadable
> net_iov fragment from a devmem or io_uring zcrx queue), the reassembled
> head skb keeps head->unreadable clear while chaining the unreadable
> fragment onto head->frag_list. Subsequent callers that check
> skb_frags_readable(head) before pulling or copying data -- notably
> __pskb_pull_tail() -- then hit BUG_ON(skb_copy_bits()) when reaching the
> unreadable frag_list member.
>
> Similarly, when inet_frag_reasm_prepare() wraps a first fragment that
> already carries an unreadable frag_list into a freshly allocated clone
> skb, clone->unreadable was left clear.
>
> Propagate fp->unreadable onto head->unreadable in
> inet_frag_reasm_finish() when chaining fp onto head->frag_list (after
> skb_try_coalesce() declines mismatched readability), and compute
> clone->unreadable from clone's frag_list in inet_frag_reasm_prepare().
> Unlike rejecting mixed-readability fragments outright, this preserves
> fragmented datagrams for consumers such as io_uring zcrx that handle
> readable and unreadable fragments individually.
>
> Because head->unreadable can now be set solely due to an unreadable
> frag_list member while head's own frags[] hold readable pages (or vice
> versa):
>
> - Recompute skb->unreadable via skb_recompute_unreadable() when
>   frag_list is detached in ip_fraglist_init() and ip6_fraglist_init(),
>   after trimming in ___pskb_trim(), and after carving in
>   pskb_carve_inside_nonlinear(). Otherwise a stale skb->unreadable bit
>   remains on a readable skb, causing spurious -EFAULT on trimmed or
>   extracted datagrams or allowing skb_try_coalesce() to mix readable
>   and unreadable frags.
> - Update validate_xmit_unreadable_skb() to validate all shinfo->frags[]
>   via skb_frag_net_iov() instead of unconditionally dereferencing
>   frags[0], and walk unreadable frag_list members as well.
>
> This issue was found by code inspection while developing per-socket
> devmem RX and reproduced and verified with the accompanying net_test
> KUnit tests.
>
> Fixes: 65249feb6b3d ("net: add support for skbs with unreadable frags")
> Signed-off-by: Octavian Purdila <tavip@google.com>
> ---
>  include/linux/skbuff.h   | 21 +++++++++++++++++++++
>  net/core/dev.c           | 40 +++++++++++++++++++++++++++++-----------
>  net/core/skbuff.c        |  4 ++--
>  net/ipv4/inet_fragment.c |  7 +++++++
>  net/ipv4/ip_output.c     |  1 +
>  net/ipv6/ip6_output.c    |  1 +
>  6 files changed, 61 insertions(+), 13 deletions(-)
>
> diff --git a/include/linux/skbuff.h b/include/linux/skbuff.h
> index cf6a8e64b4031..b7e0307a42c82 100644
> --- a/include/linux/skbuff.h
> +++ b/include/linux/skbuff.h
> @@ -4241,6 +4241,27 @@ static inline void skb_frag_list_init(struct sk_bu=
ff *skb)
>  #define skb_walk_frags(skb, iter)      \
>         for (iter =3D skb_shinfo(skb)->frag_list; iter; iter =3D iter->ne=
xt)
>

First, I think you're combining 2 unrelated fixes in 1 patch.
skb_recompute_unreadable and its fixes (for skb->unreadable
inconsistency) and the other for dev-xmit ok. Break them please.

> +static inline void skb_recompute_unreadable(struct sk_buff *skb)
> +{
> +       const struct skb_shared_info *shinfo;
> +       const struct sk_buff *iter;
> +       int i;
> +
> +       if (likely(skb_frags_readable(skb)))
> +               return;
> +
> +       shinfo =3D skb_shinfo(skb);
> +       for (i =3D 0; i < shinfo->nr_frags; i++)
> +               if (skb_frag_is_net_iov(&shinfo->frags[i]))

Lets stop using _is_net_iov as a readability check, especially with a
patch series that adds some readable net-iovs on list. Use
skb_frag_address_safe here. I think it should give the same info with
no more negative perf, I think.

> +                       return;
> +
> +       skb_walk_frags(skb, iter)
> +               if (!skb_frags_readable(iter))
> +                       return;
> +
> +       skb->unreadable =3D 0;
> +}
> +
>
>  int __skb_wait_for_more_packets(struct sock *sk, struct sk_buff_head *qu=
eue,
>                                 int *err, long *timeo_p,
> diff --git a/net/core/dev.c b/net/core/dev.c
> index 3202166848563..22990226848de 100644
> --- a/net/core/dev.c
> +++ b/net/core/dev.c
> @@ -4168,12 +4168,36 @@ static struct sk_buff *sk_validate_xmit_skb(struc=
t sk_buff *skb,
>         return skb;
>  }
>
> +static bool skb_devmem_xmit_dev_ok(const struct sk_buff *skb,
> +                                  const struct net_device *dev)
> +{
> +       const struct skb_shared_info *shinfo =3D skb_shinfo(skb);
> +       const struct sk_buff *iter;
> +       int i;
> +
> +       for (i =3D 0; i < shinfo->nr_frags; i++) {
> +               const struct net_iov *niov =3D
> +                       skb_frag_net_iov(&shinfo->frags[i]);
> +
> +               if (niov && net_is_devmem_iov(niov) &&
> +                   READ_ONCE(net_devmem_iov_binding(niov)->dev) !=3D dev=
)
> +                       return false;
> +       }
> +
> +       if (unlikely(skb_has_frag_list(skb))) {
> +               skb_walk_frags(skb, iter) {
> +                       if (!skb_frags_readable(iter) &&
> +                           !skb_devmem_xmit_dev_ok(iter, dev))
> +                               return false;
> +               }
> +       }
> +
> +       return true;
> +}
> +
>  static struct sk_buff *validate_xmit_unreadable_skb(struct sk_buff *skb,
>                                                     struct net_device *de=
v)
>  {
> -       struct skb_shared_info *shinfo;
> -       struct net_iov *niov;
> -
>         if (likely(skb_frags_readable(skb) ||
>                    dev->netmem_tx =3D=3D NETMEM_TX_NO_DMA))
>                 goto out;
> @@ -4181,14 +4205,8 @@ static struct sk_buff *validate_xmit_unreadable_sk=
b(struct sk_buff *skb,
>         if (dev->netmem_tx =3D=3D NETMEM_TX_NONE)
>                 goto out_free;
>
> -       shinfo =3D skb_shinfo(skb);
> -
> -       if (shinfo->nr_frags > 0) {
> -               niov =3D netmem_to_net_iov(skb_frag_netmem(&shinfo->frags=
[0]));
> -               if (net_is_devmem_iov(niov) &&
> -                   READ_ONCE(net_devmem_iov_binding(niov)->dev) !=3D dev=
)
> -                       goto out_free;
> -       }
> +       if (!skb_devmem_xmit_dev_ok(skb, dev))
> +               goto out_free;
>
>  out:
>         return skb;
> diff --git a/net/core/skbuff.c b/net/core/skbuff.c
> index 8ac7ad1378a12..c854bfa850f35 100644
> --- a/net/core/skbuff.c
> +++ b/net/core/skbuff.c
> @@ -2822,8 +2822,7 @@ int ___pskb_trim(struct sk_buff *skb, unsigned int =
len)
>                 skb->data_len  =3D 0;
>                 skb_set_tail_pointer(skb, len);
>         }
> -       if (!skb_shinfo(skb)->nr_frags && !skb_has_frag_list(skb))
> -               skb->unreadable =3D 0;
> +       skb_recompute_unreadable(skb);
>

So everytime we do any of these skb modifying funcitons, we do a full
skb list walk? Wow.

Also, what if the skb is on the skb->frag_list of a 'parent' skb.
Don't we need to go to the parent - and all the siblings - and make
them unreadable too?

I think we need something more efficient here. And before any of that
is done. I'm not completely sure this is not a hallunication. Is this
actually triggable with a real world scenario? The AI says it
reproduced it via kunit tests, but that doesn't necesarrily mean a
real world scenario is possible or likely, no?
