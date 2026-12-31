Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798761058;
	b=b7OLxDKTdhMpq1FiX0OZ98LItQBgZhbMdwUXF4wIt89U2BF0FeWbSHVK719x1BH7FrOW
	 WawD0KVox8Eos0kwcVeo/FSAygD6oUE9gvpY3b63Rw/uDAzi8Y6evWqVXoN2nf3HNXsC/
	 WdVaBhrgRDB8//oIeiPk+o5swfJCPTUwFGOsOLPc+xV1p4e0TxZlx2gOb1XRAiRzfszna
	 456RPah9vTN6LcuGoZNtnmjirnGmBGLoY2Dzu4HdufhVkmCOABmCVCRfp5zgTpOpbdpBM
	 EE8tKLF63GNKgwHT1VcYV40S2ZAi3Dt5KZYEbNnqa9EoSEcHVT9b/ZYec+r4Fee0gtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798761058;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=jvRwJHps2k9dPzPFki1g4tx8qnwoo2c3rDAyT9KIxVE=;
	b=hYWhtuF/By26FELNbgyJevXpRw7IpHQPI6OiHrvRgyGFQn9brRJJ4Pj+9icZq2Xmc2CW
	 usLuyXY3iZurLA7KHvvwZ8m8vyZ10B8I06DG/By/yj1vxkfJ+AbpsIxB/QQQzhEXEVCA3
	 B1W1KRxCCxbQ9rtsx17BbuoGUxLN4kzKOkrWL8lDM+6tfr44ffvblczd6Ivp7dwwPBg4r
	 8japj9mUSV8QWOr7qL6NXbgGZ5YQi/QvHNjkrgmgRYLpYm4J7OuRqiWw8cROVL6AC+HR1
	 agUDHzFXeUosGA2ukaeSz7nDJW1kz78rnGouWWtydGZDCPBteCTolRdBTBmCuKTNvAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KqUoamOv;
	arc=none smtp.remote-ip=209.85.219.69
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C467606A697
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 23:50:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C467606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KqUoamOv
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-9265f099838so106008486d6.0
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 15:50:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798761055; x=1799365855; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jvRwJHps2k9dPzPFki1g4tx8qnwoo2c3rDAyT9KIxVE=;
        b=KqUoamOvpzZSSxfWLAiq+pRPOSqskYSyZJ+A2v7GJYCRQhqd4R7bdlY9TQIhwRqijP
         RCeoV5BHk7Qg9PpAtqY5pnw5QqrQ6qHldguSgZ9JUAEXS+4IrXNHk0j3kFk+Djlmme9t
         NO7QkcN+sUtyPgBhVdHynRduV1QLuR1SdvsEGNOiWg5LQCwZsvBAJiZuZRF5ReC4j6D5
         CtwKfi3tNucfW3sgAdbjZGFP7UjmKPFPRuIEfG2Ljkr/PRhPDx8COMZZFm/nxWmiMcIA
         Ncd+XKKQaRSCueWnflvliCPQKevTvC4b/P0hMAOPJRYe38MgB94mbHr776rOn1tCdvps
         orCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798761055; x=1799365855;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jvRwJHps2k9dPzPFki1g4tx8qnwoo2c3rDAyT9KIxVE=;
        b=ETOwpTdfKRbfRS87sLVkAoaIUvytXvOVoKjxXdUgqST29KXoqVtmZLLSrkL2YkYITr
         LMWuHvrAjMhh0NfBU0tdPReNZAEJrcHj8d1CLMowfwKxwSoBveqgokNljVr3jlAIKD+W
         yg76d84FHc2/dz+go+eYHpVNIyDfo7top5o2LMtwxibmH2nXCiFY1IQRn7LM7Ewg/pkw
         TW+CDv0rqwpVYkBCsciM3wfoLQP00b+HiP4+oZ9eZ5HSu65rs1kj3s58U0rhQEeQTBBv
         09pp5pjXwmPv7VpzhWbFjDmYvL8vLRygit8m+ONtPI0zxiLMGAxdS/n6+nRmvo6SWmLo
         MT1g==
X-Forwarded-Encrypted: i=1; AL+hErFchpkQOt93gY77ZphJse5unsR0zoCneZVzCH3F3z+ljC4R86gZmtvncH7zkahiCwIond1zN4A=@vger.kernel.org
X-Gm-Message-State: AB4q+uGPA78IbnwQhXFCO+sBAtrqV39WjDXOnadWb+v74/GQ2vRtrxIu
	SFSl9L/FAveGio7iceAGnc+Z+vV4G2fNo/RZRWquJh6Yc9B7JEHAAUVo9hd3PzP0sU28VRyeWYt
	82di3tzLtbA==
X-Received: from qvpk11.prod.google.com ([2002:ad4:420b:0:b0:924:7ebd:4fc4])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:c25:b0:924:8db4:2244
 with SMTP id 6a1803df08f44-9249fe7ce99mr568121556d6.44.1798761054911; Thu, 31
 Dec 2026 15:50:54 -0800 (PST)
Date: Thu, 31 Dec 2026 18:50:54 -0500
In-Reply-To: <179845822092.179043.813218919917208472@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261224113636.647440-1-zong.carry@gmail.com> <179845822092.179043.813218919917208472@kernel.org>
Message-ID: <willemb.174310ec4af69@google.com>
Subject: Re: [PATCH net] openvswitch: check key->eth.type in execute_dec_ttl()
From: Willem de Bruijn <willemb@google.com>
To: netdev-bot+sashiko@kernel.org, zong.carry@gmail.com
Cc: aconole@ovn.org, echaudron@ovn.org, i.maximets@ovn.org, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	willemb@google.com, horms@kernel.org, netdev@vger.kernel.org, 
	dev@openvswitch.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

netdev-bot+sashiko@ wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
>=20
> Critical: 0 =C2=B7 High: 1 (1) =C2=B7 Medium: 1 (2) =C2=B7 Low: 0 (1)
>=20
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>=20
> - [High] The new is_flow_key_valid() check before execute_dec_ttl() in
>   do_execute_actions() (net/openvswitch/actions.c:1480) assumes that a=E2=
=80=A6
> - [Medium] The new ovs_flow_key_update() call before execute_dec_ttl()
>   (net/openvswitch/actions.c:1481) moves a correct network_header to the=
=E2=80=A6
>=20
> Pre-existing issues:
> - [High] This problem wasn't introduced by this patch, but the stale
>   network_header hazard that the commit message describes for dec_ttl is=
=E2=80=A6
> - [Medium] This problem wasn't introduced by this patch, but the IPv6
>   branch of execute_dec_ttl() (net/openvswitch/actions.c:1232)=E2=80=A6
> - [Medium] This problem wasn't introduced by this patch, but
>   test_dec_ttl() in=E2=80=A6
> - [Low] This problem wasn't introduced by this patch, but the kernel-doc
>   for key_extract() (net/openvswitch/flow.c:921-922) says skb->protocol=
=E2=80=A6
>=20
> --
>=20
> openvswitch: check key->eth.type in execute_dec_ttl()
>=20
> This commit makes execute_dec_ttl() dispatch on key->eth.type instead of
> skb->protocol, so that double-tagged IPv4 and IPv6 packets have their TTL=
 or
> hop limit decremented. It also refreshes the flow key with
> ovs_flow_key_update() before dec_ttl when the key has been invalidated by=
 an
> earlier action.
>=20
> > diff --git a/net/openvswitch/actions.c b/net/openvswitch/actions.c
> > index c8503901c953a..ab4be79395a08 100644
> > --- a/net/openvswitch/actions.c
> > +++ b/net/openvswitch/actions.c
> > @@ -1216,7 +1216,7 @@ static int execute_dec_ttl(struct sk_buff *skb, s=
truct sw_flow_key *key)
> >  {
> >  	int err;
> > =20
> > -	if (skb->protocol =3D=3D htons(ETH_P_IPV6)) {
> > +	if (key->eth.type =3D=3D htons(ETH_P_IPV6)) {
>=20
> [Severity: Low]
> This isn't a bug introduced by this patch, but could the kernel-doc for
> key_extract() in net/openvswitch/flow.c be corrected as well? It says:
>=20
>  *    - skb->protocol: the type of the data starting at skb->network_head=
er.
>  *      Equals to key->eth.type.
>=20
> That doesn't hold for packets with an inner VLAN tag, where key_extract()
> does:
>=20
> 	if (key->eth.cvlan.tci & htons(VLAN_CFI_MASK))
> 		skb->protocol =3D key->eth.cvlan.tpid;
> 	else
> 		skb->protocol =3D key->eth.type;
>=20
> The new dispatch in execute_dec_ttl() relies on these two values being
> different for double-tagged packets.
>=20
> >  		struct ipv6hdr *nh;
> > =20
> >  		err =3D skb_ensure_writable(skb, skb_network_offset(skb) +
> > @@ -1230,7 +1230,7 @@ static int execute_dec_ttl(struct sk_buff *skb, s=
truct sw_flow_key *key)
> >  			return -EHOSTUNREACH;
> > =20
> >  		key->ip.ttl =3D --nh->hop_limit;
>=20
> [Severity: Medium]
> This is a pre-existing issue, but should the IPv6 branch of execute_dec_t=
tl()
> in net/openvswitch/actions.c also adjust skb->csum when skb->ip_summed is
> CHECKSUM_COMPLETE?
>=20
> IPv6 has no header checksum to cancel out the hop_limit change, so skb->c=
sum
> is stale after the decrement. set_ipv6_ttl() in the same file handles thi=
s:
>=20
> 	if (skb->ip_summed =3D=3D CHECKSUM_COMPLETE)
> 		csum_replace(&skb->csum, (__force __wsum)(nh->hop_limit << 8),
> 			     (__force __wsum)(new_ttl << 8));
> 	nh->hop_limit =3D new_ttl;
>=20
> If a NIC delivers an IPv6 packet with CHECKSUM_COMPLETE and it goes throu=
gh
> dec_ttl to an internal port, internal_dev_recv() only adjusts for the
> Ethernet header. Validation against skb->csum would then fail,
> __skb_checksum_complete() would fall back to a software sum, and
> netdev_rx_csum_fault() would report a hardware checksum failure.
>=20
> Untagged and single-tagged IPv6 are already affected. With the new condit=
ion,
> double-tagged IPv6 packets reach this line too, where previously they ski=
pped
> the branch and kept a valid skb->csum.
>=20
> > -	} else if (skb->protocol =3D=3D htons(ETH_P_IP)) {
> > +	} else if (key->eth.type =3D=3D htons(ETH_P_IP)) {
>=20
> [Severity: Medium]
> This isn't a bug introduced by this patch, but would it make sense to ext=
end
> test_dec_ttl() in tools/testing/selftests/net/openvswitch/openvswitch.sh =
to
> cover this change?
>=20
> The test is described as "dec_ttl decrements IP TTL", but it only require=
s
> one default-TTL ping to succeed and one ping with -t 1 to fail. Both chec=
ks
> would still pass if execute_dec_ttl() kept its ttl <=3D 1 check and stopp=
ed
> decrementing the TTL.
>=20
> The flows it installs are untagged eth_type(0x0800), where skb->protocol =
and
> key->eth.type are equal, so the result is the same with and without this
> patch. There is no QinQ or IPv6 variant.
>=20
> >  		struct iphdr *nh;
> >  		u8 old_ttl;
> > =20
> > @@ -1477,6 +1477,11 @@ static int do_execute_actions(struct datapath *d=
p, struct sk_buff *skb,
> >  		}
> > =20
> >  		case OVS_ACTION_ATTR_DEC_TTL:
> > +			if (!is_flow_key_valid(key)) {
>=20
> [Severity: High]
> Can the key be marked valid here in do_execute_actions()
> (net/openvswitch/actions.c) while this skb's network_header is still stal=
e?
>=20
> Consider an untagged IPv4 packet with these actions:
>=20
>     push_vlan(30), push_vlan(20), sample(100%, recirc(X)), dec_ttl, outpu=
t
>=20
> actions_may_change_flow() treats OVS_ACTION_ATTR_RECIRC as not changing t=
he
> flow, so validate_and_copy_sample() sets arg.exec and sample() passes
> clone_flow_key =3D false. The skb is then cloned but the key is shared:
>=20
> push_vlan(20)
>     invalidate_flow_key(key)
>     skb_vlan_push()
>         skb->network_header -=3D VLAN_HLEN;
>=20
> sample()
>     clone_execute()
>         skb =3D last ? skb : skb_clone(skb, GFP_ATOMIC);
>         clone =3D clone_flow_key ? clone_key(key) : key;
>         do_execute_actions(clone skb, shared key)
>             execute_recirc()
>                 ovs_flow_key_update()    <- fixes the cloned skb and clea=
rs
>                                             SW_FLOW_KEY_INVALID in the
>                                             shared key
>=20
> dec_ttl
>     is_flow_key_valid(key) is true, so no refresh
>     execute_dec_ttl(original skb)
>=20
> The original skb's network_header still points at the in-band VLAN TCI, 4
> bytes before the IP header, but key->eth.type is ETH_P_IP so the IPv4 bra=
nch
> is taken.
>=20
> Would nh->ttl-- then decrement the high byte of the real IP ID, and
> csum_replace2() rewrite the real frag_off? If the high byte of the ID is =
0 or
> 1, it looks like -EHOSTUNREACH is returned for a packet whose TTL has not
> expired. For IPv6, hop_limit would alias the low byte of the flow label.
>=20
> Before this patch the same sequence was a no-op, because the original
> skb->protocol was still the VLAN TPID. The same question applies after
> pop_nsh or pop_mpls to an Ethernet payload, and to a non-last clone() or
> check_pkt_len() containing only recirc.
>=20
> Could the key be cloned when it is invalid, so that a nested recirc can't
> clear the invalid bit for the caller's skb?
>=20
> > +				err =3D ovs_flow_key_update(skb, key);
>=20

Looks correct.

Please rebut Sashiko medium and higher findings or address them in a next v=
ersion.

pw-bot: cr
