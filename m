Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797816545;
	b=oZ/mVKQkWzSv9uYU6ZHk/xcVyjvJHL+93ET1CMvp/RRyPLbpu1IL0iKPMV6IDt5CnQ2I
	 31Y8l5Oe2BVgApMmiXCk0RgnNoRrnbDMhRd7hIl0lWg6qP7GwsR0EQgBDQXui1TiBd7j4
	 Myg/z3efzEN1MFfn1IgJPPIPwgk9WFlYTZwH6YXtd1pftL0lSrI/4lz0ISRSor680d19c
	 /OxPMqV0YfivsFwEoM0z1kMpydx+dvMjs1/dodWQ9qGIfCrXx4MbRrbZ/0YxbxxB7d0KM
	 SyEmFkYo+IfEvQzbJ37wnYa6fPhRDwK199xl1OluhhlTQSbikgMhz0HMqhw8GWTNAgA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797816545;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=NuQ5JkE81VmnSmCCy263Ra+RHTXpEvXjKkMcRRz59c4=;
	b=s4UfcJwz8eHQIq2ydtkgebxgHErVA9kPXFLphx+ibyGDiblJiYIZc22XIHGKrV0Ia3xq
	 nahQV9o5YquBd//DNXPI3hDE7z09qXAsBs/3hx+4UjCdLlatpOpZHzoFeyGT7exfGz0Wt
	 uczl9g3LSGzmiBveYMRbOtwmJcrp7+xsE/qPhcjZ9TWQJrJbQdDrzzFUobzbQqfQIJzB5
	 Q55Xtn6salNOzrwsJRTx7nFh6fWssSgKFRThwK0G61VC1fQQ3cDh/tUQ3kgMEUflpBQnw
	 HqEEcZ72RWU6CNP1LZf+0YxQkAnWmuP5EQCkFyNg/DkTyL+/QvNxk1dun5L8C3pdQQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="d/1iXjSE";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.51
Received: from mail-oa1-f51.google.com (mail-oa1-f51.google.com [209.85.160.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BFC6606A31A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 01:29:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BFC6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d/1iXjSE
Received: by mail-oa1-f51.google.com with SMTP id 586e51a60fabf-50a3033c316so2285523fac.0
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 17:29:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797816544; cv=none;
        d=google.com; s=arc-20260327;
        b=bfggOMvU+wowHk7M+6NKVCahGWyNohDbdWMdqAQY/MBNAdz6AL/e53HsEVwkr+tzq8
         zkSn4JgOSTEBUCpmN6hpvOJRN9QCJgneKgjAZzcp4kqJ5hYIxqIkJIQT7lVVRNzgZybw
         0auo+CvgfVsx/TNC321vK7DYJpYPStYrEqd8xNCgZpqIyAP9P9wZHiXLp9qq7172Sg0M
         K3gVc6mWl7EOlM+JIyocRlsN1lbxiP/aPpy8aoZQHxM3HKDsqg439k/fcP1UaUc5hBLw
         IUafP8eIZXp91XHCYWsz7edFsRv4nBWkGGNf9pLdBL/GOzpJqC+N/WWsHTHXcAsSsV3c
         Vg3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NuQ5JkE81VmnSmCCy263Ra+RHTXpEvXjKkMcRRz59c4=;
        fh=g3XTi2tzGPN9XgzMzblK1UaakrSOUePuo9Ts8HafOLY=;
        b=Irbs9TkBBpmoLjb3bxJRen0FgGkn+K4nLwSurn7sP7b8eu6OjGxB1OjKHUo+7nbpRr
         +84V1PyCVDLpFumE2pkBNT/dimowqGzvMh7/2cLQjDkXwXU5P2xpTD/XoNY+2gHnEfKA
         BzoO9bhYPstwsSVHCAWZ8IAg4FfPY1Yo5GotBxSbBEB7TUQcDZrmyhnP0cM0UWuA/3fl
         n4Xo4TkoBMDWsvyqeOFS/rQCnqNBbaRKlZwGVoSeKZQlWakm0Rw5vED7JtMKlRLkRYpD
         /50K1oV1pfMKzSc63Ue9qtkosES4xJx1Iff8IH1CCPcJz1D6hjbJWHtWeqR1rDNo1OmX
         bDxQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797816544; x=1798421344; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NuQ5JkE81VmnSmCCy263Ra+RHTXpEvXjKkMcRRz59c4=;
        b=d/1iXjSEG1H4aZAPCC/C1R09z3cRHDYy485O9d6R3xuyHw7foAWPbdHHGoU7YpTdkF
         /na0WrYdrDnxP8iFCNJ1nVn2UNB6jo4N+oNO3gM1VP5TQfCoKZ6L2HNGOb4B53I+H9iN
         iPGRQNkqZcZJR667IX9jzSWysoBot5p8YrU2LWTDBy5SfYaswZGZav1GwYAszXJtR9zL
         Ti/uGyEu+z9P0R0zPH6ldGyFWjeX1fAPDF7frUk2/tc/0cCQIM1iSw7RwZ47sG2NRDo0
         vIJUclGmK9N/zowBXLcsZ6/AvExjyc8zL/SuKI8PE/8fF95yi7yQ02X3UAbcXslQRmKt
         EcOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797816544; x=1798421344;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NuQ5JkE81VmnSmCCy263Ra+RHTXpEvXjKkMcRRz59c4=;
        b=Dg5rtAqp/Or+eMOjynjcH+uLajGkdQp9Ol0bN9b7LYA1T91URk8Q1Szvfc7pdDwR1n
         cUK414P7yfARl1Of7S5Q5sURQT5C6QJRYcFQk8Tbq23j1uRcGrLgaE55vnjSHE8ItFmC
         yYor6+UHrY2mFpPd6Xo7zyZSmxwmspE+ABtoOdtv75hiQBpO4Ui5U/6giJ3no0ZOSdil
         vDKSdrOTPrriNN0ZfaC6Llsff5uHCHBpVUdB+s/6g9VjIgJLEE1QHr+uKTTZ2w+Tnd4y
         j/c5xVLnWqJ3ptWKl/B/XudaR3HBkXy/ewkBVBWFyxF1nyeuKI/H9SZlJTQqsYFIWTqK
         I/Bw==
X-Gm-Message-State: AB4q+uFJHdBDaOgElxjR7XPvdi2UlHgw4hgGlYYl6DqQraqG3ZZ13MgF
	7oVaaNxzGBbWax619PxOisdsYO7KeudwW0Cee+iXaA5joXP1dr5I/NgebY41LMl+TusgM7EzEaV
	MCpt6brAojJm7uEDPOi+A7thS4CvE/po=
X-Gm-Gg: AZFdTZc5uaRhRlec8+Oh6Ef8mT79Auz7VtMWVoHDbcmXZctSVOJCWL7b54zTiQrs/gw
	PGlQQq+28YUzrbzK29iNzY/+r710vJgcD5dmKsk8EGWGTy+tr4WhBsbW0crWoPz6+GljmF+OOFz
	ylIC/Bw6pOaFDZ0Abddmcliceit4D2CtvY6gseN51RB+52GwR+Nm7GOWe1bdGPcoYWnKP2mHUOI
	C7PZSP8EoB397zLCRuZMVwohW30dWVoeQ2CscdYKsCWdB9gg4YJK73SkgoVCgLfWDXE108PHZ2H
	k4oO3uvL70TOvE3uuzBbpJNIhome6ek2+ilwjApTT193DTCqYedSRhi7VaB2OTCJTQWyKnNd75j
	kbcM1+/h7mlAd4LYkSuZkYBgTRIfryACUmW5OKdcQZCoXXbm8qtR8MZQuCqQgsn9W/VRMdi+GHk
	/ppGxCviIhaGQm7wtruF8FoC/dcHkmOt/kad7KI1HqCi3OUrJzJi9MFxzfQt+D5Qag4QuNH/slo
	pZJTARZ2FgNUkGUqehQ9sg+eqMEhKx4oWvE6LA=
X-Received: by 2002:a05:6871:d207:b0:4fc:f70c:c4ad with SMTP id
 586e51a60fabf-5121f3f30efmr4955299fac.30.1797816544045; Sun, 20 Dec 2026
 17:29:04 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <QDISC-BA27.v20.r0.20261220192157@mojatatu.com> <QDISC-BA27.v20.r0.20261220192157-2@mojatatu.com>
In-Reply-To: <QDISC-BA27.v20.r0.20261220192157-2@mojatatu.com>
From: dave seddon <dave.seddon.ca@gmail.com>
Date: Sun, 20 Dec 2026 17:28:52 -0800
X-Gm-Features: Aa3M54oqxyD4V01qhC66BxDliJByiZ_x7RJ9znbNycZOl-4BdqKQ8wrVtCLTBbs
Message-ID: <CANypexQ+ckDZQaQk4j+1968kzrh4FrJQRhYqPWdTUj3yBjW-jg@mail.gmail.com>
Subject: Re: [Cake] [PATCH net-next v20 2/4] net/sched: cake: use a dedicated
 split-GSO list iterator
To: Jamal Hadi Salim <jhs@mojatatu.com>
Cc: netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, Jiri Pirko <jiri@resnulli.us>, 
	Willem de Bruijn <willemb@google.com>, =?UTF-8?B?VG9rZSBIw7hpbGFuZC1Kw7hyZ2Vuc2Vu?= <toke@toke.dk>, 
	cake@lists.bufferbloat.net, Victor Nogueira <victor@mojatatu.com>, 
	Stephen Hemminger <stephen@networkplumber.org>, 
	Vinicius Costa Gomes <vinicius.gomes@intel.com>, Sashiko <sashiko-bot@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Dear Jamal - Goes without saying, but I'm going to say it anyway.
Thanks for all the hard work!  I thought you were going to rage quit
at ~ v10, but you're still powering on!  Great stuff!  The kernel is
going to be better for it


On Sun, Dec 20, 2026 at 4:24=E2=80=AFPM Jamal Hadi Salim <jhs@mojatatu.com>=
 wrote:
>
> skb_list_walk_safe(segs, segs, nskb) reuses the list head as the walk
> cursor, so segs no longer names the segment list once the walk finishes.
> Use a separate seg cursor to keep the head and the walker distinct. No
> behaviour change.
>
> Reviewed-by: Victor Nogueira <victor@mojatatu.com>
> Acked-by: Toke H=C3=B8iland-J=C3=B8rgensen <toke@toke.dk>
> Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>
> ---
>  net/sched/sch_cake.c | 22 +++++++++++-----------
>  1 file changed, 11 insertions(+), 11 deletions(-)
>
> diff --git a/net/sched/sch_cake.c b/net/sched/sch_cake.c
> index 694d1c2f0293..7b34107b0f13 100644
> --- a/net/sched/sch_cake.c
> +++ b/net/sched/sch_cake.c
> @@ -1814,7 +1814,7 @@ static s32 cake_enqueue(struct sk_buff *skb, struct=
 Qdisc *sch,
>                 WRITE_ONCE(b->max_skblen, len);
>
>         if (qdisc_pkt_segs(skb) > 1 && q->config->rate_flags & CAKE_FLAG_=
SPLIT_GSO) {
> -               struct sk_buff *segs, *nskb;
> +               struct sk_buff *segs, *nskb, *seg;
>                 netdev_features_t features =3D netif_skb_features(skb);
>                 unsigned int slen =3D 0, numsegs =3D 0;
>
> @@ -1822,19 +1822,19 @@ static s32 cake_enqueue(struct sk_buff *skb, stru=
ct Qdisc *sch,
>                 if (IS_ERR_OR_NULL(segs))
>                         return qdisc_drop(skb, sch, to_free);
>
> -               skb_list_walk_safe(segs, segs, nskb) {
> -                       skb_mark_not_on_list(segs);
> -                       qdisc_skb_cb(segs)->pkt_len =3D segs->len;
> -                       qdisc_skb_cb(segs)->pkt_segs =3D 1;
> -                       cobalt_set_enqueue_time(segs, now);
> -                       get_cobalt_cb(segs)->adjusted_len =3D cake_overhe=
ad(q,
> -                                                                        =
 segs);
> -                       flow_queue_add(flow, segs);
> +               skb_list_walk_safe(segs, seg, nskb) {
> +                       skb_mark_not_on_list(seg);
> +                       qdisc_skb_cb(seg)->pkt_len =3D seg->len;
> +                       qdisc_skb_cb(seg)->pkt_segs =3D 1;
> +                       cobalt_set_enqueue_time(seg, now);
> +                       get_cobalt_cb(seg)->adjusted_len =3D cake_overhea=
d(q,
> +                                                                        =
seg);
> +                       flow_queue_add(flow, seg);
>
>                         qdisc_qlen_inc(sch);
>                         numsegs++;
> -                       slen +=3D segs->len;
> -                       q->buffer_used +=3D segs->truesize;
> +                       q->buffer_used +=3D seg->truesize;
> +                       slen +=3D seg->len;
>                         WRITE_ONCE(b->packets, b->packets + 1);
>                 }
>
> --
> 2.43.0
>
> _______________________________________________
> Cake mailing list -- cake@lists.bufferbloat.net
> To unsubscribe send an email to cake-leave@lists.bufferbloat.net



--=20
Regards,
Dave Seddon
+1 415 857 5102
