Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797302248;
	b=M+M5qovDbhmdBAM8MAI35c2mbKSf5KsqXKphfy/som7kU9/7j1yGt1PHxP2ULcsZEar0
	 MikbLsOyYxemM3MEncJVcN1zcQUq5CiKQLqsIS0QZDevcDFpTwgd3GTDyZ10PpxoA/i/9
	 rGEHWYVMWDar8AhZ/EnxJliEC8atLXoBK3rtfAk4v/jbwuSyS2njtOe2PW4S6WirqspjV
	 UbxLPENknMzCDk5mY2fKOhx62QuOPeeTNzGTNnfUfO4jW9pqXU0tfRCeUEdIj6sHn/ETt
	 EgEeXupkYvKdnEXlJH+ZaP2pceNDNOWlbYEc/IVcKglDxg9Ga5oZ5YucfBYjU2hSVEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797302248;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=Z7Jp4PSqFt0Nuad40e93m7zr+tND4mrjgirRyetJIO4=;
	b=RSwPaL4tnofcG4cwosPRX5OGvfkYC0N0qDK0/uHVxCTFtSuD+FmyOZ6IZWXAImMncZTg
	 7wvnmxPLvCPbXmDWUZ2mEAVImtQ4NLV+xLITSaqWuoPVUcKKil4FHDyPDE3ktkvyW6VyX
	 9EN87C0/h5olarxXU25Ew/B+YVjUmMi9Q3UQDELDEzuF7CLNaNrU99KWUIA/LX+2SO/0e
	 BEz9pkjx0ZLVPmK+NOI8dd+uwMlxscCzKUFJakvTKXQnntM0g54QKJG9Vy0JyFx8SpiVB
	 t7EV9YoDnT4My86riibK6Mpenoi+6m3cm3xjo7lxgKuIoePdRwjYXwTK5f8U6ajORdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Mb1aMXpd;
	arc=none smtp.remote-ip=209.85.222.199
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 561B3606A31F
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 02:37:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 561B3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Mb1aMXpd
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94b075c37aeso72616685a.0
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 18:37:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797302246; x=1797907046; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Z7Jp4PSqFt0Nuad40e93m7zr+tND4mrjgirRyetJIO4=;
        b=Mb1aMXpdbODNDbj39uCYTdbiBdiGJ4IKqmPhjVXC/gH69t/cDq2r5fLGGrwQXo7qG3
         B4tCvU5IDs9J92cllbPOAV+cn6QMm4afNeMg3hJGontReE87CCQ6wMgA2uOfdxzud90C
         UcLPzWa1UsvkL4RWmUSJnHIMkSu0rq+ldYbhSJfbRAm60JH/ogP9GVTmjp/sqcXWLgKs
         +HJhWAAe0WMLAfA2rimXiIwvm8ZZGGPhz3sDSvgJvrrmVcz5n6EzosJ/gvMkQ1QxXyrz
         Ihp7ppecuBT6B52HwErMplimng/Eqym//CNGBbNza2w5Q8vOQ+m4dAqtk8+kkvs/ZQCS
         4pPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797302246; x=1797907046;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z7Jp4PSqFt0Nuad40e93m7zr+tND4mrjgirRyetJIO4=;
        b=CZ0JpoU0rBKFBEN2EHdurSJMZ40sNoewQOMcglTdecLCBFMheGIwbbIQPFBfdWz5sl
         GtvqNykYO6PEJ2fDciIuvi2yow5UWSQfUb0txMsk12mMXb32jEtKosLwWee7kMFeG6We
         WtzOMHOASqxerifa596B5YoyPUaKEVMgEU6Ehp9ckfdfg7SuYtbVXtouVKeDCFOKgtCi
         Mx1FBx6TRrUcz7M1+T+QTVeA2Pj+ufubUA17VCZyw4UN/Dy1nIstxPOvO5HC/NsR20yq
         HNmkhkMJ524jYb2F4Y4cLdJND/WZPErEfeVMryrunl63XXkJbxDM4LnDf/rC8RI7tf6x
         KviA==
X-Forwarded-Encrypted: i=1; AL+hErGfOhbjb0CA8294aLUoQE7V2wKhmQrgaEBQezbEfJqXQkn4u9m/WkoSZL4dWtl8vwFH5RqE0gk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+DHHEcQmisFOLPaODWQ0MRriQ0XwN1Nf5U8ZmeoGjv1CJWXPD+
	zrfhJBS38XI9shU+rdtWlJOHDH9B5GFubwifCQJDArWFvPuzEnJm1L/Ez544njVZik5i/7gbkMO
	0hW6shG91bw==
X-Received: from qknos3.prod.google.com ([2002:a05:620a:8103:b0:94a:d366:d955])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:a7d5:10b0:94c:9193:af25
 with SMTP id af79cd13be357-94cae9ed85emr108877785a.24.1797302246098; Mon, 14
 Dec 2026 18:37:26 -0800 (PST)
Date: Mon, 14 Dec 2026 21:37:25 -0500
In-Reply-To: <179686241175.3148.9713262205629675693@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261206092438.95580-4-julius@bairaktaris.de> <179686241175.3148.9713262205629675693@kernel.org>
Message-ID: <willemb.1cd99436bd20c@google.com>
Subject: Re: [PATCH net v4 3/3] net: dsa: forward a marked frame only while
 its port is in a bridge
From: Willem de Bruijn <willemb@google.com>
To: netdev-bot+sashiko@kernel.org, julius@bairaktaris.de
Cc: andrew@lunn.ch, olteanv@gmail.com, netdev@vger.kernel.org, 
	bridge@lists.linux.dev, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
	razor@blackwall.org, idosch@nvidia.com, alvin.sipraga@analog.com, 
	f.fainelli@gmail.com, tobias@waldekranz.com, linusw@kernel.org, 
	paweldembicki@gmail.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

netdev-bot+sashiko@ wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>=20
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 0
>=20
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>=20
> - [Medium] On some mv88e6xxx topologies, this patch stops the host's
>   flooded bridge traffic (broadcast, multicast, unknown unicast) from=E2=
=80=A6
>=20
> --
>=20
> net: dsa: forward a marked frame only while its port is in a bridge
>=20
> This patch changes three taggers: tag_dsa, tag_sja1105 and
> tag_vsc73xx_8021q. Each now reads dp->bridge once and builds a
> bridge-domain forwarding tag only when the skb carries offload_fwd_mark
> and the port is in a bridge with a non-zero number. The check is done by =
a
> new helper, dsa_xmit_fwd_offload(). Otherwise the frame takes the unmarke=
d
> path to the port the stack chose.
>=20
> Link: https://lore.kernel.org/all/20261121185821.1471559-1-julius@bairakt=
aris.de/ [1]
>=20
> > diff --git a/net/dsa/tag.h b/net/dsa/tag.h
> > index 0e1be1da4537e..b092c5605bdf8 100644
> > --- a/net/dsa/tag.h
> > +++ b/net/dsa/tag.h
> > @@ -241,6 +241,22 @@ static inline void dsa_default_offload_fwd_mark(st=
ruct sk_buff *skb)
> >  	skb->offload_fwd_mark =3D !!READ_ONCE(dp->bridge);
> >  }
> > =20
> > +/* Whether the switch is to forward @skb on behalf of @bridge, the bri=
dge of
> > + * the user port as the tagger read it, once: only when the frame is m=
arked
> > + * and the port is in a bridge that has a number. Besides the bridge's=
 mark for
> > + * TX forwarding offload, the frame can carry one set before its port =
left the
> > + * bridge, or one set on reception and kept by a redirect. A frame tha=
t is not
> > + * forwarded on behalf of the bridge goes to the port the stack chose.=
 This
> > + * does not cover a driver that grants TX forwarding offload for a bri=
dge
> > + * without a number: the bridge sends one marked copy for all of the t=
ree's
> > + * ports in that bridge, and it reaches only this port.
> > + */
> > +static inline bool dsa_xmit_fwd_offload(const struct sk_buff *skb,
> > +					const struct dsa_bridge *bridge)
> > +{
> > +	return skb->offload_fwd_mark && bridge && bridge->num;
> > +}
>=20
> [Severity: Medium]
> On some mv88e6xxx topologies, can this new bridge->num check stop the
> host's flooded traffic from reaching all but one port of a bridge?
>=20
> mv88e6xxx_port_bridge_join() still grants TX forwarding offload whenever
> the chip has a PVT. It does not look at bridge.num:
>=20
> drivers/net/dsa/mv88e6xxx/chip.c:mv88e6xxx_port_bridge_join() {
>     ...
> 	if (mv88e6xxx_has_pvt(chip)) {
> 		err =3D mv88e6xxx_map_virtual_bridge_to_pvt(ds, bridge.num);
> 		if (err)
> 			goto unlock;
>=20
> 		*tx_fwd_offload =3D true;
> 	}
>     ...
> }
>=20
> dsa_port_bridge_join() then passes the grant to the bridge without
> checking dp->bridge->num:
>=20
> 	dp->bridge->tx_fwd_offload =3D info.tx_fwd_offload;
>=20
> There are two cases where bridge->num is 0 while offload is granted:
>=20
> - last_switch =3D=3D 31. Here mv88e6xxx_setup() computes
>   ds->max_num_bridges =3D MV88E6XXX_MAX_PVT_SWITCHES - last_switch - 1,
>   which is 0, so dsa_bridge_num_get() returns 0.
>=20
> - A tree that mixes chips with and without a PVT, where the bridge was
>   first created from a chip without one. dsa_port_bridge_create() reuses
>   the existing dsa_bridge for later joiners. Its rejection check only run=
s
>   when the bridge is created:
>=20
> 	if (ds->max_num_bridges && !bridge->num) {
>=20
> When offload is granted, the bridge sends one marked skb per hardware
> domain and does not clone it for the other ports in that domain. All
> ports of a DSA tree share one domain.
>=20
> With this patch, dsa_xmit_fwd_offload() returns false for that skb, so
> dsa_xmit_ll() takes the unmarked branch:
>=20
> 	} else {
> 		cmd =3D DSA_CMD_FROM_CPU;
> 		tag_dev =3D dp->ds->index;
> 		tag_port =3D dp->index;
> 	}
>=20
> The single copy then goes only to the port the bridge picked. Would the
> other ports of the bridge stop getting the host's broadcast, multicast
> and unknown unicast frames, such as ARP requests and IPv6 ND?
>=20
> The old FORWARD tag for bridge 0 did not always reach the bridge's ports.
> mv88e6xxx_map_virtual_bridge_to_pvt(ds, 0) rewrites the PVT entry for
> source (last_switch, port 0). mv88e6xxx_port_vlan() builds that entry fro=
m
> the role of physical port 0 on the last switch, not from the bridge.
>=20
> Even so, the old path did flood the bridge's ports in some
> configurations, such as port 0 being a CPU or DSA port, or port 0 being i=
n
> the same bridge. In those setups this change turns working delivery into
> delivery to a single port.
>=20
> The commit message says:
>=20
>     A grant of TX forwarding offload for a bridge without a number is a
>     driver matter outside what this change covers.
>=20
> This patch carries Fixes: tags and is likely to be backported. Could the
> companion change be part of the same series? It would grant TX forwarding
> offload only when bridge.num !=3D 0, either in mv88e6xxx_port_bridge_join=
()
> or in dsa_port_bridge_join().

Please respond to this Sashiko finding.

> The bridge would then send one copy per port, and the new FROM_CPU path
> delivers each copy to its port.
