Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=171.64.64.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797449299;
	b=UsFYg40dcW5hYbFZiDKSqP1rlcB6ts1laJCMnR0TDSmvbN6ZGG9nvOZEF7cXiw+21luw
	 6VrFebSBBgXSqW/lG/aMDtesVLgcSHWNHyF68SdMI7Qd+UMy4T71K7xuZtG6ERA68EwgU
	 y9+jEIi61ysu4B5R71WZMo+3BaC4VNjOTyq2EfgjJPFhN12QdXHjfH3anP37wrcp5ZLUY
	 yy2ZAuLWY7h51kbS70jJANkHrkVckveY9cDa8BEqg+XSpt5Ft71A4rZzXC60NYE0gMddJ
	 eqDgeKD1dfUxReJ7NDZhxuiz8bYLAKMnNFAtVPqMgH8I21t32h8YCERKV6PggF4A8dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797449299;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-Gm-Message-State:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-Spam-Score:
	 X-Spam-Checker-Version:X-Scan-Signature;
	bh=iIZg+2gQpmP8dt7yqgWEXH6s5oxMq7BzVUaek6Qv6Is=;
	b=VuQIgE+qmMxUYyr/pS1pKvgjtH1sutieoyHcEvUPrxU8sQhpPxTBf45hSnB/Q3bjs5FA
	 I0B3WvcPIBBuaVhYLkN8Qe+oLlvXywmWVZoVNGIjtCbRJ6BJbRJH8EYY/Np4PdQ3F4LYh
	 H67WV6z2AZbpGTY7XeCyL2p2jO1zPwkDRNlNvHFy3KnssTz0BDibQydKFElYCMshqHver
	 FthrLDD6zIbHXnTEIATDZ8STH3aGrTllNzoqrT3DEeuTd1rlh579bFU3V0a+QEdf1P7tu
	 XCaaO89yPUzc5koEbsfHE8njdrH5Fm4FS0nlvoRcHErVo9cMaNe093hCaiecWs8e/8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cs.stanford.edu;
	spf=pass smtp.mailfrom=cs.stanford.edu;
	dkim=pass header.d=cs.stanford.edu header.i=@cs.stanford.edu header.a=rsa-sha256 header.s=cs2308 header.b="E/XFLQIt";
	arc=none smtp.remote-ip=171.64.64.25
Received: from smtp1.cs.Stanford.EDU (smtp1.cs.stanford.edu [171.64.64.25])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6BFD606A322
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 19:28:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6BFD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cs.stanford.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cs.stanford.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cs.stanford.edu header.i=@cs.stanford.edu header.a=rsa-sha256 header.s=cs2308 header.b=E/XFLQIt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=cs.stanford.edu; s=cs2308; h=Content-Transfer-Encoding:Content-Type:Cc:To:
	Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=iIZg+2gQpmP8dt7yqgWEXH6s5oxMq7BzVUaek6Qv6Is=; t=1797449298; x=1798313298; 
	b=E/XFLQItnxP0CoYPi+Mri7ljkMW9k8ukNKFTYrh+ssPe7EzjYdejkCW5WZXbPGpcrHqn3/oRXam
	vVKaQKIS9+mLvOZlDbu6i9dxRirUIMqduAEoKgh5TU87eD/SITmnUfQ3jV8opik6VIFn870x62foB
	e+mjykcs3blE/E/QBHGJfdWhZjKnn4tVcLS67UeKGBneqfpSaeYEvM8K7Ys08AZvtyFpsTTZ16Kng
	lNmGRtmK9WSWb6ayUjhqUT70rO9QLw8MR0P4kMRvInx3EBCJuXFDWa8CSTUcqH77IRacGjrlpZrcx
	yEAT/7m7yo9SHuNvPDZkLVLdKI9kvX4OIgrQ==;
Received: from mail-yw1-f178.google.com ([209.85.128.178]:60783)
	by smtp1.cs.Stanford.EDU with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.94.2)
	(envelope-from <ouster@cs.stanford.edu>)
	id 1xduff-0005DA-Ny
	for netdev@vger.kernel.org; Wed, 16 Dec 2026 11:28:18 -0800
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b7c4178744so10597497b3.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 11:28:15 -0800 (PST)
X-Gm-Message-State: AB4q+uGgmKEuIUUnOOFffI46yteGyu3P6PEKx1Cc+Nzq0NkTYAN6mecm
	67s4EFty1cSHWMUQ+XgFJlBFiMnCzPJqn01ZLJVoknuJcji0EZxvnIDMV2Q7j4xmIqi+ccP4apm
	kZMynaId3Kvj74VqDFRqTWxZXz3itX/Y=
X-Received: by 2002:a05:690c:c62f:b0:8b5:6a79:6290 with SMTP id
 00721157ae682-8b7bf103556mr6865907b3.36.1797449295066; Wed, 16 Dec 2026
 11:28:15 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215214635.67984-1-ouster@cs.stanford.edu>
 <20261215214635.67984-6-ouster@cs.stanford.edu> <3ef483e7-9403-4538-bcf2-a83e7a5678aa@kernel.org>
In-Reply-To: <3ef483e7-9403-4538-bcf2-a83e7a5678aa@kernel.org>
From: John Ousterhout <ouster@cs.stanford.edu>
Date: Wed, 16 Dec 2026 11:27:39 -0800
X-Gmail-Original-Message-ID: <CAGXJAmxHkH=X1afgUBCxyT9gVJC5JQJSSfhyEyefQ+2w6b=L1g@mail.gmail.com>
X-Gm-Features: Aa3M54onmBiHl3FoVE2rbs1VAjfIgRUFgRla9PPMIzrBZ2LMUrqAJbYQPc3VcQw
Message-ID: <CAGXJAmxHkH=X1afgUBCxyT9gVJC5JQJSSfhyEyefQ+2w6b=L1g@mail.gmail.com>
Subject: Re: [PATCH net-next v21 05/15] net: homa: create homa_peer.h and homa_peer.c
To: Matthieu Baerts <matttbe@kernel.org>
Cc: netdev@vger.kernel.org, pabeni@redhat.com, edumazet@google.com, 
	horms@kernel.org, kuba@kernel.org, skhan@linuxfoundation.org, 
	bagasdotme@gmail.com, linux-doc@vger.kernel.org, corbet@lwn.net
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Spam-Score: -1.0
X-Scan-Signature: 49896a3a751959820c06ecc920723d92

On Wed, Dec 16, 2026 at 12:11=E2=80=AFAM Matthieu Baerts <matttbe@kernel.or=
g> wrote:
>
> Hi John,
>
> On 15/12/2026 22:46, John Ousterhout wrote:
> > Homa needs to keep a small amount of information for each peer that
> > it has communicated with, including information about the peer itself
> > plus routing information to communicate with that peer. These files def=
ine
> > the peer-specific state and provide functions for storing and accessing=
 it.
>
> (...)
>
> > diff --git a/net/homa/homa_peer.c b/net/homa/homa_peer.c
> > new file mode 100644
> > index 00000000000..3cab50e0a40
> > --- /dev/null
> > +++ b/net/homa/homa_peer.c
> > @@ -0,0 +1,699 @@
>
> (...)
>
> > +/**
> > + * homa_route_get() - Returns a homa_route object that can be
> > + * used to communicate with a given host over a given socket. Indirect=
ly
> > + * provides access to a homa_peer object for @addr.
> > + * @hsk:        Socket where the peer will be used.
> > + * @addr:       Address of the desired host: IPv4 addresses are repres=
ented
> > + *              as IPv4-mapped IPv6 addresses.
> > + *
> > + * Return:      The homa_route associated with @addr, or a negative
> > + *              errno if an error occurred. On a successful return the
> > + *              reference count will be incremented for the returned o=
bject.
> > + *              The caller must eventually call homa_route_release to
> > + *              release the reference.
> > + */
> > +struct homa_route *homa_route_get(struct homa_sock *hsk,
> > +                               const struct in6_addr *addr)
> > +{
> > +     struct homa_peertab *peertab =3D hsk->homa->peertab;
> > +     struct homa_route *route, *other;
> > +     struct homa_route_key route_key;
> > +     struct homa_peer *peer;
> > +
> > +     /* See if we already have a suitable route cached. */
> > +     rcu_read_lock();
> > +     homa_route_key_init(&route_key, hsk, addr);
> > +     route =3D rhashtable_lookup(&peertab->route_ht, &route_key,
> > +                               route_ht_params);
> > +
> > +     /* Note: if the refcount is zero below we don't have to remove
> > +      * the entry from the table: the fact that the reference count
> > +      * is zero means the entry has already been removed from the
> > +      * table.
> > +      */
> > +     if (route && refcount_inc_not_zero(&route->refs)) {
> > +             /* Make sure the route is still valid. */
> > +             if (dst_check(rcu_dereference_protected(route->dst, 1),
> > +                           route->dst_cookie)) {
> > +                     /* jiffies advances every few ms; an unconditiona=
l
> > +                      * store here dirties the line ~1M times/s under =
load
> > +                      * for no extra freshness.
> > +                      */
> > +                     if (READ_ONCE(route->access_jiffies) !=3D jiffies=
)
> > +                             WRITE_ONCE(route->access_jiffies, jiffies=
);
> > +                     rcu_read_unlock();
> > +                     return route;
> > +             }
> > +
> > +             /* Drop the reference we just acquired above, then remove
> > +              * the entry from the table.
> > +              */
> > +             homa_route_release(route);
> > +             homa_route_remove(route, peertab);
> > +     }
> > +
> > +     /* No existing entry, so we have to create a new one. Switch from
> > +      * RCU to real locking for this.
> > +      */
> > +     rcu_read_unlock();
> > +     route =3D homa_route_alloc(hsk, &route_key);
> > +     if (IS_ERR(route))
> > +             return route;
> > +
> > +     spin_lock_bh(&peertab->lock);
> > +     peer =3D homa_peer_get(hsk, addr);
> > +     if (IS_ERR(peer)) {
> > +             spin_unlock_bh(&peertab->lock);
> > +             homa_route_free(&route->rcu_head);
> > +             route =3D ERR_PTR(PTR_ERR(peer));
>
> FYI, the CI spot a coccicheck issue with this patch, at this line:
>
>  net/homa/homa_peer.c:398:10-17: WARNING: ERR_CAST can be used with peer
>
> See: https://netdev-ctrl.bots.linux.dev/build/cocci/results/956509/

Ahah; I wasn't previously aware of ERR_CAST. This is fixed in my
sources now; thanks for the message.

-John-
