Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590952;
	b=F+HsYxH7w315PVd+zyT5mt2cbqUzX+XMJC17Ye9Jt6yDr+4WkaKHQeVn1cdjIVRqeItb
	 +YwOtii3f3jjZF1mWYG4Z/BoNnAq3DJHUQoVyDSQvu4+d62ut17Hudx8kDX4AOheo8jPZ
	 ed03x5cz7RdoAgLdXTcQBd6JhTZVbTEwUvPb7vw5z7E969vnZJOw/r2HHW8hFi+rB2Gpp
	 G7oWeLWLQl1hGBxGpYiQwafpk1hPdfRQJcCxskQVEaLNvWGMKxohk1P30/1Tq2l0viggK
	 XD2vFeE+HlN7VPYxAuhm8VjoGxNUs8MGvT4daEG2IJl4BY3TT1Qf+vMD76MIkeiDjaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590952;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=d2DUmqQCLzaFHLnQbglZUF2PWerBRrZ+y1V4J+mSxkw=;
	b=cpR/oHUtzS0/Np+M87g2O4aX35wAe4YCycCblJC/uXANM8KXn/JbLpew98Yfe7sFNbdn
	 yh/wt3aSB1AivbmhdjI0iFHm2wORn4UHkaU1ehNaN7u8/mqqnGw9b9mcSHjfazOMNlqxj
	 NJM79dlxeV5v+dJuWDMlEiKC0ow3yY7Wfzbh4zC+z/3ejIdUEsJgJW087CbQQ0Dtbm0Dk
	 VvN1x53nGzJXH/O88AG8zOJD9Ep29EOaEloWxZIyMaYdeHJJOn4G33SNcrZtKnB4e9nJH
	 0Rd1yB3fkYSXzn7PtbMGNueUxER6pDLg4UHT4V7Baz+sEw3n0B1ibDw/znEO1xF+8lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jzNnKWT9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4995F606A32E
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 10:49:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jzNnKWT9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 105F91F008B4
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 10:49:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797590952;
	bh=d2DUmqQCLzaFHLnQbglZUF2PWerBRrZ+y1V4J+mSxkw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=jzNnKWT9KCWPg4ns/R74p1SSVgFlX+GM2SVq0VTkIe1SQUfAme3xTpM+eQo6mFNjc
	 DWmRx1Fm7aLm7r/Os37x0HeL8kcRD1OUVnp19XN/dBd3h0SwSYe261+RViQIEN1QVv
	 MJWq5mXZKEfuN0s6VCjfE9vpHTMwBOPw29cNOCiPkGxxfU57myfGYLO+Mdcr3Ktkia
	 1TPf94nXzmReoBugbbcjQKk7wFe2lkU/ngsXf1fObJj4Otm6X0vtX8sg/JAA3I+dhq
	 tdA+Z3uKguQCXnwbUtzxQDCGeH6DWg0XXEo1eUzqpOwxKkDDvacpZLUzABhfX9iaLY
	 0sjPcXNtr5b1Q==
Received: by mail-oa1-f43.google.com with SMTP id 586e51a60fabf-475920b9ca2so612729fac.1
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 02:49:12 -0800 (PST)
X-Gm-Message-State: AB4q+uEf4gkcw74u++URtGqmuykyyBHZ4meQidJUlZlg3KGQDvWEFfUN
	oViPLLfi+Qc4nkHpSevSMbExmKDYeB1kCu/LMFXhcWky3be4VTgu4RYlx60czbvedooAU/O8cqJ
	Cp6H/MkpGqRPAN2ggh3ETpcaU6Ed0XXc=
X-Received: by 2002:a05:6870:c274:b0:4f3:6881:b728 with SMTP id
 586e51a60fabf-50c8f79a936mr3738164fac.45.1797590951350; Fri, 18 Dec 2026
 02:49:11 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <705ffcbcce062ca2ec3bdcdd5f12d2ddcaeaf137.1797582746.git.julius@bairaktaris.de>
 <CAL4Wiiq+z9rcCXUWyscc1=EJPaDwvHBNbXRbFunSurVy2wiuew@mail.gmail.com>
In-Reply-To: <CAL4Wiiq+z9rcCXUWyscc1=EJPaDwvHBNbXRbFunSurVy2wiuew@mail.gmail.com>
From: Eric Dumazet <edumazet@kernel.org>
Date: Fri, 18 Dec 2026 11:49:00 +0100
X-Gmail-Original-Message-ID: <CAL4WiirQrbZ5wWteK9gDTOv8WBsXd6SMrhxbPVgf8Z446E52Fw@mail.gmail.com>
X-Gm-Features: Aa3M54qEuuWdfInW_3vQRfM_CkIzhhsB3gJO6ycuLOpmw1aILARGrVlaUYhQek0
Message-ID: <CAL4WiirQrbZ5wWteK9gDTOv8WBsXd6SMrhxbPVgf8Z446E52Fw@mail.gmail.com>
Subject: Re: [PATCH net-next v8] ipmr: do not drop GSO packets that fit the
 MTU after segmentation
To: Julius Bairaktaris <julius@bairaktaris.de>
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org, 
	pabeni@redhat.com, horms@kernel.org, dsahern@kernel.org, idosch@nvidia.com, 
	willemb@google.com, willemdebruijn.kernel@gmail.com, kuniyu@google.com, 
	sdf.kernel@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le ven. 18 d=C3=A9c. 2026 =C3=A0 11:48, Eric Dumazet <edumazet@kernel.org> =
a =C3=A9crit :
>
> Le ven. 18 d=C3=A9c. 2026 =C3=A0 10:52, Julius Bairaktaris
> <julius@bairaktaris.de> a =C3=A9crit :
> >
> > ipmr_prepare_xmit() drops a packet with DF set when skb->len exceeds th=
e
> > route MTU, without checking whether it is a GSO packet. A UDP multicast
> > stream received with fraglist GRO or UDP GRO forwarding enabled is
> > aggregated into GSO packets, and every aggregate is dropped with
> > FragFails, while ip_forward() lets the same packets pass by checking
> > skb_gso_validate_network_len(). Do the same for multicast routing. ip6m=
r
> > has no such check and leaves GSO packets to ip6_output().
> >
> > Leave tunnel vifs (VIFF_TUNNEL) as they are: ip_encap() pushes the oute=
r
> > IPv4 header without setting up GSO state for it, so a GSO packet would =
not
> > be segmented correctly after encapsulation. DF GSO packets larger than
> > the MTU keep being dropped on them, as before.
> >
> > On an IPQ8074 router with fraglist GRO on, a 10 Mbit/s stream of
> > 1316-byte DF datagrams routed by igmpproxy loses 14.5 to 15.5% (n=3D3)
> > and 0% with this change.
> >
> > Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
> > ---
> > Changes in v8:
> > - Target net-next and drop the Fixes: tag (Ido Schimmel).
> > - Drop v7 patch 1 ("ipmr: set up GSO state for tunnel vifs") and do not
> >   apply the GSO exception to tunnel vifs, which keep today's behaviour
> >   (Ido Schimmel). The hosted Sashiko finding on v7 patch 1 (segmenting =
a
> >   cloned skb before skb_cow()) goes with it.
> > - Drop the Reviewed-by tags of Simon Horman and Eric Dumazet: the check
> >   changed.
> > - Rebase onto net-next, which now has "net: gso: segment length of
> >   encapsulated GSO packets" (merge 0c1ccbf272cd).
> > - Review: https://lore.kernel.org/netdev/20261201200302.GA2365323@shred=
der/
> > - v7: https://lore.kernel.org/netdev/cover.1795882892.git.julius@bairak=
taris.de/
> >
> > For encapsulated GSO packets, such as a VXLAN multicast stream
> > aggregated by GRO, this relies on skb_gso_validate_network_len()
> > returning the real segment length, which that series made true; without
> > it, the check passes such aggregates whose segments exceed the MTU.
> >
> > Tested in QEMU (KVM) on net-next (d3b2e59b37b1), 3 runs each: an MFC
> > entry to a plain and a tunnel vif, 4000 1316-byte datagrams per arm fro=
m
> > UDP_SEGMENT, fraglist GRO and UDP GRO forwarding, DF set and clear,
> > software and device segmentation. net-next delivers none of the 6 DF
> > arms on the plain vif; with this patch all 12 arms deliver all 4000
> > there, and the tunnel vif receives the same as on net-next in every
> > arm. VXLAN aggregates of TCP and UDP flows, forwarded unicast and
> > through an MFC entry over a 1400-byte route: net-next passes 24 of 34
> > cases and drops the 10 multicast cases whose segments fit; all 34 pass
> > with this patch. The forwarding/ipmr selftest passes the same 20 of 22
> > cases as on net-next.
> >
> > I used Claude (Anthropic) to help write these patches.
> >
> >  net/ipv4/ipmr.c | 6 +++++-
> >  1 file changed, 5 insertions(+), 1 deletion(-)
> >
> > diff --git a/net/ipv4/ipmr.c b/net/ipv4/ipmr.c
> > index 9acbf922c4b51..4a4419a472b71 100644
> > --- a/net/ipv4/ipmr.c
> > +++ b/net/ipv4/ipmr.c
> > @@ -1940,6 +1940,7 @@ static int ipmr_prepare_xmit(struct net *net, str=
uct mr_table *mrt,
> >         struct rtable *rt;
> >         struct flowi4 fl4;
> >         int    encap =3D 0;
> > +       unsigned int mtu;
> >
> >         vif_dev =3D vif_dev_read(vif);
> >         if (!vif_dev)
> > @@ -1972,7 +1973,10 @@ static int ipmr_prepare_xmit(struct net *net, st=
ruct mr_table *mrt,
> >                         return -1;
> >         }
> >
> > -       if (skb->len+encap > dst4_mtu(&rt->dst) && (ntohs(iph->frag_off=
) & IP_DF)) {
> > +       mtu =3D dst4_mtu(&rt->dst);
> > +       if (skb->len + encap > mtu && (ntohs(iph->frag_off) & IP_DF) &&
> > +           (encap || !skb_is_gso(skb) ||
> > +            !skb_gso_validate_network_len(skb, mtu))) {
> >                 /* Do not fragment multicasts. Alas, IPv4 does not
> >                  * allow to send ICMP, so that packets will disappear
> >                  * to blackhole.
>
> This matches what ip_exceeds_mtu() does for unicast, and
> ip_finish_output_gso() validates the segment length again on the
> way out, so the patch looks good to me.
>
> Reviewed-by: Eric Dumazet <edumazet@google.com>

Well, this is hard to get rid of an old habit :)

Reviewed-by: Eric Dumazet <edumazet@kernel.org>

>
> One question, not a blocker for this patch:
>
> A few lines below, ip_decrease_ttl() only touches the head skb.
>
> For SKB_GSO_FRAGLIST packets, skb_segment_list() only copies the
> mac header (and tunnel header) from the head to the other
> segments, and __udpv4_gso_segment_list_csum() only fixes
> addresses and ports. Unless I am missing something, all segments
> but the first one leave the router with their original TTL.
>
> This is not new: unicast forwarding and non-DF multicast have the
> same behavior today. But TTL matters more for multicast (vif
> thresholds, and it is the only thing stopping a forwarding loop),
> and this patch makes fraglist aggregates the common case for DF
> senders.
>
> Could you check the TTL of non-head segments on the wire in your
> IPQ8074 / fraglist GRO setup? If confirmed, this should be fixed
> in the fraglist segmentation path in a separate patch.
>
> A fraglist GRO case in tools/testing/selftests/net/forwarding/
> would also be nice as a follow-up, and could cover the TTL check.
