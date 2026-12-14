Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245354;
	b=Lzh3IQu/QSyobb2L3vpYTm/KLWehGkEkPCpXKxufoTCDUT/a80pOg53afEN/rZvYvRdg
	 j7liO0VRXW6YkdDT4pXc7OtOC3HkV/SjXul4nLQL9NlKWgIwJGGDSWtCYiFEGd8ZLOnMJ
	 BCpev0Us/8yny03w1AeTsUnk0gkZhFRopWE/GMt19Guu4YZoZTZO6RiIWOkZNqONyaeR4
	 dJQhZXe/QnMZb5RC/71ibH+xpEnAKHauEC+964l6UdTk7cJoKm0B69Ouf+zG2Rn2Zq+04
	 CUG5Zn6jGUrtO50jr4SmvP+9gpaEvzaoM/tgq7tR718lvVkuyZD30c17J8wZZQWlY0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245354;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=HkfZakZTiSOy2HBEM9Fh+CUPozG+WuA89895yY/UkGg=;
	b=UVYcPFU/VPgK427QxVh2U8dkeDe3XI0jLOb55oZeGGRi5NOvPaLyIS2MnBUrUhmsAoXa
	 ZOtqmp+bSIW5dOVl+kSS3FwuQ1BbN6p8zFeqAcbia0cUf0QabstfELjnZIDQnwejp1TR8
	 TGx7SZj6hlWDWbnHUfdRiJSZ2PZq04xwg3XqgzJ9PwZmNpWY/sZprJbs/UiK0LY9U3t9e
	 S1A1RPqwWR5JYwNOD3W5vJckOuHEjS/+qkEPWL7VQEwSZEvo6wt08Fx5WcHI8dzYMDaaG
	 o5GzP0iZ0iPe4SN+QRJnaCSgAkgQ72Xwk/iknphhXhpXatqqGrq4Kw/vYPm8h+Yw/tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=wciA01V5;
	arc=none smtp.remote-ip=185.70.43.19
Received: from mail-4319.protonmail.ch (mail-4319.protonmail.ch [185.70.43.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6B94606A69E
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 10:49:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6B94606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=wciA01V5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797245351; x=1797504551;
	bh=HkfZakZTiSOy2HBEM9Fh+CUPozG+WuA89895yY/UkGg=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=wciA01V5lFUblXszgBH9eakEK+DaQ+jjpTUfbbt/LLsAspxURPeMpAOmr/JBpUDei
	 FtlRIirlQwlnYUclWy9sZuXW7u1WwmGRVEzCMrYmnVCptKWsem+38skW9es5KrK15p
	 LE9DNAe1Qd5YBfAdratd7jm6hIieYK3LdjYcJOQ78iUFl7cQZLFuBQpAVlcyF++AdC
	 ERHNSwvQuXjbmMTivnNCelMhwS6DeDeQ87+n6004QlEIHD0sjIESGR7fBsbAVQhN0U
	 yRrgKRIfO2kw4ErxWTwuu779GQwPc2n7KA0+TfYsvApfibuYoD81TMlVD35UiwJzOu
	 nxYb5vU2zYU4Q==
Date: Mon, 14 Dec 2026 10:49:06 +0000
To: netdev-bot+sashiko@kernel.org
From: James Sawyer <jamessawyer@protonmail.com>
Cc: james@jamessawyer.co.uk, dsahern@kernel.org, idosch@nvidia.com, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org, netdev@vger.kernel.org
Subject: Re: [PATCH net-next] ipv6: do not confirm the neighbour on ICMPv6 PMTU updates
Message-ID: <YW3rmCm5U2eRwmuUGuHRtXYmcXQqT6Z0wa1OUzzXVd5u66GZsIDKutT_JJKYhcmDVXfLBuyZdNN6gxjt4E7jVWmmTcpDSrSWdz9uoHIA5tw=@protonmail.com>
In-Reply-To: <179717771535.3136.17799827506059899204@kernel.org>
References: <20261212-ipv6-pmtu-no-neigh-confirm-v1-1-0f0806286b79@jamessawyer.co.uk> <179717771535.3136.17799827506059899204@kernel.org>
Feedback-ID: 659972:user:proton
X-Pm-Message-ID: 1e6b171319d4a0c91ce04b5d17289dbdcfdeb7f8
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

> This series looks like a fix, but its commit messages seem to be
> missing some information:
>  - How the issue was discovered

Found by reading the ICMPv6 error paths while looking at what an
off-path sender can influence with a forged Packet Too Big, with an
AI assistant helping with the code reading. It was then confirmed with
the two-router failover test described in the commit message (QEMU
guests, packets forged between network namespaces only).

Thanks,
James




Sent from ProtonMail, encrypted email based in Switzerland.

On Sunday, 13 December 2026 at 4:02 PM, netdev-bot+sashiko@kernel.org <netd=
ev-bot+sashiko@kernel.org> wrote:

> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
>=20
> Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 0 =C2=B7 Low: 1
>=20
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>=20
> - [High] The fix is incomplete.
> - [Low] The commit fixes a remotely triggerable, user-visible problem:
>   forged ICMPv6 PTBs from any host defeat NUD and delay default-router=
=E2=80=A6
>=20
> --
>=20
> ipv6: do not confirm the neighbour on ICMPv6 PMTU updates
>=20
> This patch makes ip6_update_pmtu() pass confirm_neigh =3D false to
> __ip6_rt_update_pmtu(). Without it, a forged ICMPv6 Packet Too Big
> refreshes the next-hop neighbour entry, which defeats NUD and default
> router failover. The commit message argues that a PTB anyone can forge
> is no evidence of two-way communication, and that TCP still confirms
> only after its sequence number check.
>=20
> > diff --git a/net/ipv6/route.c b/net/ipv6/route.c
> > index 7abf78b623384..cbfa3dbe3d8e4 100644
> > --- a/net/ipv6/route.c
> > +++ b/net/ipv6/route.c
> > @@ -3021,8 +3021,12 @@ void ip6_update_pmtu(struct sk_buff *skb, struct=
 net *net, __be32 mtu,
> >  =09};
> >
> >  =09dst =3D ip6_route_output(net, NULL, &fl6);
> > +=09/* The ICMPv6 error that got us here is not proof that the next hop
> > +=09 * received anything: its source is not verified, so do not confirm
> > +=09 * the neighbour.
> > +=09 */
> >  =09if (!dst->error)
> > -=09=09__ip6_rt_update_pmtu(dst, NULL, iph, ntohl(mtu), true);
> > +=09=09__ip6_rt_update_pmtu(dst, NULL, iph, ntohl(mtu), false);
>=20
> [Severity: High]
> Does a forged PTB still confirm the neighbour through the in-tree QUIC
> stack? quic_packet_rcv_err_pmtu() in net/quic/packet.c still passes
> true:
>=20
> net/quic/packet.c:quic_packet_rcv_err_pmtu() {
>     ...
> =09=09dst =3D __sk_dst_get(sk);
> =09=09if (dst) {
> =09=09=09dst->ops->update_pmtu(dst, sk, NULL, info, true);
>     ...
> }
>=20
> The only thing that ties the PTB to a connection is an address-based
> lookup on the quoted 4-tuple, with no connection ID, packet number or
> crypto check:
>=20
> net/quic/packet.c:quic_packet_rcv_err() {
>     ...
> =09 * reversed compared to incoming packets. Only address-based socket
> =09 * lookup is possible in this case.
> =09 */
> =09quic_get_msg_addrs(skb, &daddr, &saddr);
> =09sk =3D quic_sock_lookup(skb, &saddr, &daddr, sk, NULL);
> =09if (!sk)
> =09=09return -ENOENT;
>=20
> =09if (quic_get_mtu_info(skb, &info) || !quic_sk_accept_pmtu(sk, skb)) {
>     ...
> }
>=20
> As far as I can tell, paths->plpmtud_interval is never set anywhere in
> net/quic. That means this confirming branch is the one that always runs.
>=20
> The same PTB first goes through udpv6_err_update_exception() ->
> ip6_update_pmtu(), which this patch fixes. It then continues along:
>=20
> icmpv6_rcv()
>   udpv6_err()
>     __udp6_lib_err()
>       __udp6_lib_err_encap()
>         quic_udp_err()
>           quic_packet_rcv(sk, skb, true)
>             quic_packet_rcv_err()
>               quic_packet_rcv_err_pmtu()
>                 ip6_rt_update_pmtu(..., true)
>                   __ip6_rt_update_pmtu()
>                     dst_confirm_neigh()
>=20
> __ip6_rt_update_pmtu() calls dst_confirm_neigh() before the
> IPV6_MIN_MTU and dst6_mtu() early returns, so the MTU value does not
> matter here either.
>=20
> A QUIC peer, or anyone who knows or guesses the 4-tuple, could send one
> PTB per second through the working router, quoting victim:port ->
> attacker:port. Wouldn't that keep the dead preferred router REACHABLE,
> just as the commit message describes?
>=20
> Should quic_packet_rcv_err_pmtu() also pass false, either in this patch
> or in a follow-up?
>=20
> >  =09dst_release(dst);
> >  }
> >  EXPORT_SYMBOL_GPL(ip6_update_pmtu);
>=20
> [Severity: Low]
> This isn't a bug, but the commit has no Fixes: tag and doesn't say
> whether it is meant for net or net-next. The behaviour is remotely
> triggerable and user-visible.
>=20
> Commit bd085ef678b2 only kept the existing confirm by passing true from
> ip6_update_pmtu(). The unconditional confirm in the IPv6 PMTU path is
> older than that.
>=20
> Could a Fixes: tag be added that points at the commit which first added
> the neighbour confirm to the IPv6 PMTU update path?
>=20
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261212-ipv6-pmtu-no-neigh-confirm-v1-1-0f0806286b79%40jamessawyer.co.=
uk
> 
