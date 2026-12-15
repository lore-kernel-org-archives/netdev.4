Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797361690;
	b=Z4SnGAqGZBG+N/uBldM9vLAYvZf88K+mqu0fdrTTRhFW7hlgeBgvWMiI8YK+kEuoeyjK
	 S7P2KPt4X2/mI0D9+NjgXyRM6tjRvp8TGRTuwIZNyIHQuGJorOicILpwbjZYH7pzvVsm6
	 xP0g5SHM/OoL4414itb5/+4bUcCPPUPyPHGyGODjnyo4jVhSYG7H2QpQhnAgxMbagEVkG
	 VQ+IzJe12DR+nrVK/vUy21tEzjZ2vltXGok7NaJlnXr733tmWDsIjicUq6/eD+oGybfgg
	 FDBDQ38RE+zPER0GJM1rgJwhzqEXHy6unC00wsPL5h/nPstkZVdGgrJUtLY5H6UP6Xg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797361690;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=C0/Nk73mgs5BHz/+oqVXyabuDk8GcW76bRRcu0EgGS8=;
	b=KMUQAgeHpnVHD7h6MvmUrLTOfrYCie57MMwG3rtLn9kFwKsgCFFLwgajfG7OBQQI93hs
	 4NA7obFjA9wJAmgN9+M5K7/c0Pidn11i9UTJZ9XJsezH8qDKK1PQ4qtLUmsIIHln5+7o+
	 TTzUJ0CrXkVb++AudEK2A7lUMG0MOntA/Vrvqw3e0CdazXGYWaHq7MH06aUUj03ydoP71
	 ayxPbO9iCFKarQ9gVmW6S/bQ/CVcVh5ODyudotPb7IGfDmQttnS1JVpCeLlSvIqfX++on
	 QgNe1XuBPwP13UXZylZAdm8FWw70z9LVdbQsI0LQ0GaeJC6pzjIUioRAmpbzmQrGqGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=YwkDhhwm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AEA2606A321
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 19:08:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AEA2606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=YwkDhhwm
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8e8253e8cc1so691880b3a.1
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 11:08:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797361688; cv=none;
        d=google.com; s=arc-20260327;
        b=Ft5HJyRzWm+N1j9tCRYXQMiXPsEcpzTTRYNyQsOVXc2GljWHY9VsjJ21HeOGP3cD+v
         VwUXN8b48dT9SrMWym6I37H+nZV/55M2rQ5ubyPfqUpoQmlb3C/A6UijRoeZuJXOZL/7
         AsH68qDjdqKQkliRqvmLBImKJ/0LYX7lNDWadfSuvH7DGun+9bA1o8GrJNa+utEy3bt2
         qiU/7k50WYkcA4TkCYmSaQwCgg1pXJOEhRJBBbl6es5/VDeTHeWqxFJmJdk9kU+1vTCy
         j9Am7KkHP63O8gEhTVblGovcLuXACP91+3sTmbptNSNJp0Z9YB0VG1iQn3rMYe2BFcME
         g2KQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=C0/Nk73mgs5BHz/+oqVXyabuDk8GcW76bRRcu0EgGS8=;
        fh=LKz6V3w5++odm+sGqqX+yXEuNrtQ1rj5ZfQmxa/UCZY=;
        b=r9TEOzt/YsDxgxhnabnfzq+BWG6RjTAvZ/lDdiUNCryDF1Ti/n/rs1/rHCKR8I3D7a
         3lKSfhIctMc2oyhIinkUrJRo6tZ9+72LnxZWUNG4Ddsz27UzcVhqHewhs4g3f0hTRew6
         4d4xGk3NLRn+rxJF3ub+ceI8YTc/ZlVMNMs2sGJjgQjwz0n5eQURL53/ujsuQyR7en6K
         gOeEJDvxlync14wt39d0hi/lf58gmZwDQcP6lOn134hW2hldIvvkJ6Km4b3lw3COEENg
         fUUCbjO0VgdPY5dntpbim6GoFWaXj6yphoyG91S8n2ZOsh6TPW1s8KenBj21NguHMzQT
         ibFQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797361688; x=1797966488; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=C0/Nk73mgs5BHz/+oqVXyabuDk8GcW76bRRcu0EgGS8=;
        b=YwkDhhwm923UfxM0EglmvQEjx9FwXio608UhEbH2ggxLrxDqWvVusAQBqY6v0Ogvc5
         GzRqiXA2t9DY2PECH2a6V4iFjE/wRlvLSkff2BPWeijVPxcQrKcOIKWvuLMTEX8jFVDL
         nHnfIrOZZvsH1QrI6jR9ilQJXodHuVGdsr9JU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797361688; x=1797966488;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C0/Nk73mgs5BHz/+oqVXyabuDk8GcW76bRRcu0EgGS8=;
        b=xsjh5Zw+n1qrLw6xP03EaMBtPu+/Kgi9LZUbNabrGp/sj5zz0y4SRStoUIkRIBnxmk
         RpvwSLj2bnGCAW67kIqwAhwuzF/NrbFD+5nAvfYfKyohfWoSgGYpDPnxpU4RjE9Rlr7R
         Qc/7Zj0R538yy3YbCJoo2yIsky3r18Yz92jJkhHxOxKUxFPdY/ckVfXEMChcysR3GLXg
         qI+ShGS0/hXdswijhucp4wehgqDNF/sfbvmrS2gVQhHscufAm8fHWuwvjGMvXJZFXzFO
         3MLoJ31AKmOjPfRKKrcE8S93Y8B25RRcA9WONaHxt6ZR5zvZ+Wf0zoJUs448p2yvcblt
         Wv7g==
X-Gm-Message-State: AB4q+uEHGs9+MHC9eCZUZxFRBcshIURjy3q9OvmkDLPxVMph59dvylKo
	+1eMsYes5m8iwmqDA/O3QnRp4cf1dg+Pp3wJuE4EOwoPeknr3gm5rPoFzZG601mm2W/OeZ2XHfN
	1s0zX5MvD/tA4nNFTc9f7pM6C+P88+PWadMZlsDUP
X-Gm-Gg: AZFdTZe5lCtinNMk4OarzQ1Q8Z2csy2tJe9xk6EImcDC+p7MHoySbpul7LfklODzfgi
	2Go0laE42wTdWJ/oJ1tHBvx9SAdcl48wwZqQtINx+X6MSHcks8Neb20rEb3u07IEAQWjOYQ/3nq
	gQFseUHprNEpIwXVecQwGOiesf5lWfaNiFQKy/ZU3fkdZIlSsTVuiJjHVPU7b4sMOp97DA3jnGh
	5iZbXrzfy3uNial8/dKbsNLXOCOdRAHXab901w56s+fXErqr+RBjA4EEBX/xpkqNGmibgRPByCe
	gXvBTdaLttJk7OXhFDc+HNrCcypZE+owd8IrH8DckSNH5Ec4JmZOrsHOSi0fqvrltxri4eSxezt
	kYNDEKdUN1Xh6JkkcKYyZkTejjHfXnts+63oMCkECBttWx5q4vQX61wA6ufdpk1bmKERCTzE5ti
	j7E52EMWR/9hvl6UDnbFAV2WXRshBfbOpbQAKiLhmS1sgfD6jeym4wgPeD17KWkU7oAVPRzFz2D
	ku2lds=
X-Received: by 2002:a05:6a00:1886:b0:8e2:70c5:683 with SMTP id
 d2e1a72fcca58-8f08d3e6d29mr21473b3a.45.1797361688368; Tue, 15 Dec 2026
 11:08:08 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <QDISC-R0QC.v3.r0.20261214121019-1@mojatatu.com> <20261215180733.ntXzcWsr@linutronix.de>
In-Reply-To: <20261215180733.ntXzcWsr@linutronix.de>
From: Jamal Hadi Salim <jhs@mojatatu.com>
Date: Tue, 15 Dec 2026 14:07:55 -0500
X-Gm-Features: Aa3M54pze1O_epja5BtOmLDZtBtv7sJQiCBH8V8FV3LffgxHWVLGmflYwBqFDX8
Message-ID: <CAM0EoM=ftT_3kgc3ju7G3kDweckbncciG00UbXnVted31qaLow@mail.gmail.com>
Subject: Re: [PATCH net v3] net/sched: sch_frag: keep the fragment state off
 the per-CPU lock
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: netdev@vger.kernel.org, Jiri Pirko <jiri@resnulli.us>, 
	"David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	linux-rt-devel@lists.linux.dev, stable@vger.kernel.org, 
	Victor Nogueira <victor@mojatatu.com>, Sashiko <sashiko-bot@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 1:07=E2=80=AFPM Sebastian Andrzej Siewior
<bigeasy@linutronix.de> wrote:
>
> On 2026-12-14 12:33:14 [-0500], Jamal Hadi Salim wrote:
> =E2=80=A6
> > across ip_do_fragment()/ip6_fragment(). Their sch_frag_xmit() callback
> > calls data->xmit(), which is dev_queue_xmit() for a cascaded act_mirred
> > redirect and can re-enter TC egress on the same CPU:
> =E2=80=A6
> > - on non-RT the nested call overwrites the shared state, so the outer
> >   fragment loop resumes with the inner call's dst, cb and L2 header.
>
> Is this also an issue for non-RT? It overwrites the shared state, so
> matters or no?

It is real on non-RT too, but the ordering decides whether it bites =E2=80=
=A6
v3 removes the shared slot, so both cases are gone; i.e it was never
an RT-only concern.

Thanks for reproducing it and for the review.

Moving st to the top is a good cleanup; I'll integrate it if a v4
happens for other review reasons (sashiko always has something to say)
- 32 bytes is not worth churning the posting on its  own given i only
get feedback ~6-7 days after posting (and some are still on queue 10
days later).
But i will respin if something more shows up..
On the field order I kept the reverse-christmas-tree order; the 8
bytes are not worth breaking it here unless you prefer packing.

cheers,
jamal

> > The Fix:
> > Keep the state with the skb: sch_fragment() puts a sch_frag_state on it=
s
> > own stack, installs its embedded dst as the fake dst the fragment loop
> > already uses, and sch_frag_xmit() recovers it from skb_dst() with
> > container_of().  Nothing is shared, so re-entry and another task on the
> > same CPU both work, and no lock is held across dev_queue_xmit().
>
> So you move everything on-stack. Given that the largest part are the rt*
> structs which are already on-stack, these few bytes aren't that much.
>
> =E2=80=A6
> > Fixes: 20d677d389e7 ("net/sched: Use nested-BH locking for sch_frag_dat=
a_storage")
> > Reported-by: Sashiko (gemini) <sashiko-bot@kernel.org>
> > Closes: https://sashiko.dev/#/patchset/20260827092345.2301937-1-fouriez=
hang@tencent.com
> > Reported-by: Sashiko (nipa) <sashiko-bot@kernel.org>
> > Closes: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/QDISC-R0QC.=
v2.r0.20261210030600-1%40mojatatu.com
> > Link: https://lore.kernel.org/netdev/20260827092345.2301937-1-fouriezha=
ng@tencent.com/
> > Link: https://lore.kernel.org/netdev/179724002276.3136.1313627604135305=
2247@kernel.org/
> > Reviewed-by: Victor Nogueira <victor@mojatatu.com>
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>
>
> With the reproduction notes before I was able reproduce the splat on RT.
>
> Tested-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
> Reviewed-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
> =E2=80=A6
> > --- a/net/sched/sch_frag.c
> > +++ b/net/sched/sch_frag.c
> > @@ -8,68 +8,77 @@
> >  #include <net/ip6_fib.h>
> >  #include <net/ip6_route.h>
>
> The following isn't much, it is mostly micro optimisation
>
> > -struct sch_frag_data {
> > -     unsigned long dst;
> > +/* The state is embedded with the fake dst installed on the skb, so
> > + * sch_frag_xmit() can recover it from skb_dst().  The dst sits in a f=
ull
> > + * rtable or rt6_info because the fragment code casts it to one; dst_e=
ntry is
> > + * first in both, and the union is the first member.
> > + */
> > +struct sch_frag_state {
> > +     union {
> > +             struct rt6_info rt6;
> > +             struct rtable rt;
> > +     } u;
> > +     int (*xmit)(struct sk_buff *skb);
> > +     u8 l2_data[VLAN_ETH_HLEN];
> >       struct qdisc_skb_cb cb;
> > +     unsigned long orig_dst;
> >       __be16 inner_protocol;
> > -     u16 vlan_tci;
> > -     __be16 vlan_proto;
> >       unsigned int l2_len;
> > -     u8 l2_data[VLAN_ETH_HLEN];
> > -     int (*xmit)(struct sk_buff *skb);
> > -     local_lock_t bh_lock;
> > +     __be16 vlan_proto;
> > +     u16 vlan_tci;
> >  };
>
> on a x86-64 allmodconfig, if you re-order it slightly,
>
> --- a/net/sched/sch_frag.c
> +++ b/net/sched/sch_frag.c
> @@ -20,12 +20,12 @@ struct sch_frag_state {
>         } u;
>         int (*xmit)(struct sk_buff *skb);
>         u8 l2_data[VLAN_ETH_HLEN];
> -       struct qdisc_skb_cb cb;
> -       unsigned long orig_dst;
>         __be16 inner_protocol;
>         unsigned int l2_len;
>         __be16 vlan_proto;
>         u16 vlan_tci;
> +       unsigned long orig_dst;
> +       struct qdisc_skb_cb cb;
>  };
>
> you fill gaps and save 8 bytes. As I said, it isn't much.
>
> =E2=80=A6
> > @@ -97,40 +106,33 @@ static int sch_fragment(struct net *net, struct sk=
_buff *skb,
> >       }
> >
> >       if (skb_protocol(skb, true) =3D=3D htons(ETH_P_IP)) {
> > -             struct rtable sch_frag_rt =3D { 0 };
> > -             unsigned long orig_dst;
> > +             struct sch_frag_state st =3D { };
> > +             struct dst_entry *dst =3D &st.u.rt.dst;
> =E2=80=A6
> >       } else if (skb_protocol(skb, true) =3D=3D htons(ETH_P_IPV6)) {
> > -             unsigned long orig_dst;
> > -             struct rt6_info sch_frag_rt;
> > +             struct sch_frag_state st =3D { };
> > +             struct dst_entry *dst =3D &st.u.rt6.dst;
> =E2=80=A6
>
> The original (before the patch) stack consumption for sch_fragment() is
> 304 bytes. With this patch it is 368. If you move st
>
> diff --git a/net/sched/sch_frag.c b/net/sched/sch_frag.c
> index d4ce1e4961e3a..f53190a57eac4 100644
> --- a/net/sched/sch_frag.c
> +++ b/net/sched/sch_frag.c
> @@ -98,6 +98,7 @@ static struct dst_ops sch_frag_dst_ops =3D {
>  static int sch_fragment(struct net *net, struct sk_buff *skb,
>                         u16 mru, int (*xmit)(struct sk_buff *skb))
>  {
> +       struct sch_frag_state st =3D { };
>         int ret =3D -1;
>
>         if (skb_network_offset(skb) > VLAN_ETH_HLEN) {
> @@ -106,7 +107,6 @@ static int sch_fragment(struct net *net, struct sk_bu=
ff *skb,
>         }
>
>         if (skb_protocol(skb, true) =3D=3D htons(ETH_P_IP)) {
> -               struct sch_frag_state st =3D { };
>                 struct dst_entry *dst =3D &st.u.rt.dst;
>
>                 sch_frag_prepare_frag(skb, &st, xmit);
> @@ -120,7 +120,6 @@ static int sch_fragment(struct net *net, struct sk_bu=
ff *skb,
>                 ret =3D ip_do_fragment(net, skb->sk, skb, sch_frag_xmit);
>                 refdst_drop(st.orig_dst);
>         } else if (skb_protocol(skb, true) =3D=3D htons(ETH_P_IPV6)) {
> -               struct sch_frag_state st =3D { };
>                 struct dst_entry *dst =3D &st.u.rt6.dst;
>
>                 sch_frag_prepare_frag(skb, &st, xmit);
>
>
> you get down to 336 bytes (don't ask me why) plus you have now one
> memset() at the top instead one in each inner-if (so two in total) which
> makes the code a tiny bit more compact.
> Together with re-order it is 328 bytes stack usage which is +24 compared
> to before the patch.
>
> Sebastian
