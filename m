Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798480587;
	b=LRj34BKr8AVI6cS9cSfcdTeN1xsTT2y5SWS35MUQSKX2bSDn5eoTaN0wkRYNhA0JUNV9
	 3Z2kKdrGrf2b+FLltnoqU0jkmiGqp2iNMoIvfCgJd8KZ2fbrY77LCw+9KFtmQzEujWm2J
	 vS0atczeMQFqMdq++0jflYjHTMNYd7sbUw8wJ/Q8cRCWfSgrU53h8MUOCFsEzJcHiiuKZ
	 9CVr3WjWU0Pqc5Hgh92VeYSF8luVVZ6TU9qI9AlGtJGb8oHdi7tX+YtI7GjTLMrOFSPtx
	 ifU9Ks14Si7rXgSiIEVbjiQYsbr20EpTt51n6lgH6QSy8cRlSBt86a7ppfsTW8QOMaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798480587;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=b4j8c7sjaEPjlSUnQsQr6P2FBfnaGn9WtwLq084acQA=;
	b=Y2OYM9pTxxggL2dT6V9ua2oTTDT9BRDsrZsjI3e1AZDF2c2Jv6v4QApA0BniAs4Zkhxw
	 98/eVNLxFvWA84c+AFCGhPpky9dBadYTLfgxgGWxuOhZZUV74H0AmvtDtUX2bCvJuOqGl
	 ErJv6m4/abSA8be7j6y52f7in3sQXD7poBIQxuQ7LjVER0GWLB8QfBo52zQXQrQiYer76
	 SAPXt5GjiSk9U3f3VPXdhyOfmNCfHqqTQHZbsO3zlQAGUBxpjQ9IevMlBA/x5B/CB82cB
	 4/RAnNqxcbBKPWfHqU1AxYq47rFuzCEuUZ+p5lm23jQ9agg8FR74nJsjt4oCCoaGtRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZqSbiTGU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDBD9606A335
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 17:56:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDBD9606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZqSbiTGU
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b8fcc245baso49171267b3.0
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 09:56:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798480586; cv=none;
        d=google.com; s=arc-20260327;
        b=U6Cv01JPONynszvGaW7k4pUyshdCN9ruRRng+QmoQ2m85TZ6XTCIcLeZaXMBuYiLBQ
         42K4NbsyvrZ5DvOkBzfvn8pIURUe0lfcPM1XG544ST2yCugEkS9GRMgepTDora62LOpK
         1iPR1EeiMUxlREmyI78wZiVRM4ZOIKeU9o8rK3nzGl+YHzfOh+vY5t73x3k+VLaP9otp
         5MskwKQYvKq87aLgpiXF20pR3zWbdI24R+5oNc+WktlMXJ45nx2S9Tchq2/9DWk23KP8
         FyxCyZHRWZR5yepCyYROvvifh65M868haZTS6fa2etzt8Ls1Dre6WozzAK0zoymPSjvg
         uKhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=b4j8c7sjaEPjlSUnQsQr6P2FBfnaGn9WtwLq084acQA=;
        fh=VOb3GowU6rfQd/h8T7gAa84jmQqA1Hvb3bzZxIFd8FY=;
        b=I+x3d0uHY04ppQRgAZfEtDK+zlYiooLgVL9st3GlYUNwmAnGuunWrYRBLLZO+A8pDm
         aTtpHcCT7T+H/A3dPwhpGSpJGkbfeNUGrI+UImUkIf+ccW09EyZqbgpFViRO8yArulF6
         pzSiqvQG+oO3sigus9rDXFMWLIS2PAjncXR1su+LZfbGS5vYJPjM4wJ6fjd4tlT5Oj59
         SRT61jKh859cu1OaWbia8QY3GqYUx9uUrSaRX28Nv/SHIAQ86PpPXn/a/L7MQoDE1pSK
         WZ1kqpSNdXfLidXeEpRMWOOo+MdzL4izVRdzFG9GOSYE6mbpPuP3joAQaQv91TxSzFf1
         wCFQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798480586; x=1799085386; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=b4j8c7sjaEPjlSUnQsQr6P2FBfnaGn9WtwLq084acQA=;
        b=ZqSbiTGUm9wziNjveUPkcpB0CQpPFY4RcdMkalS+AvQqLVD73Ru5WvXbjUWjUTx8Zt
         2YCDUEvy3laXtTEXA4mpL2GS7vNDYE3w6xoLG3h2UpUYBCiPjQsxQ0DMfv/0zWRf4oTk
         6JjhwjAdBpbTMJ5nsyoI9xBEU2Jf4aAK4SbyPCVWbWnYZ7uEi44yu4/DY2rMjG8mnxIn
         oB5JwoEwocS+OJi8+/jNf8/dNmWQnD4idVnCfTbWnA9uBRK9t3RF98ZNQ0ySOPhNEL/J
         DgtsXm0uOMMo7MkdOnH3gdDrHs+7qMfH1bLXuBvC9t4TPh2tJKeKmc1W6vmOMRM/hF8l
         +xPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798480586; x=1799085386;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b4j8c7sjaEPjlSUnQsQr6P2FBfnaGn9WtwLq084acQA=;
        b=frZP3hNcTDRxYjQ8eRrL3uNQ3YGbxJoXAu89zm8F/wlighCgFqptV4OAJ7nn6IXX6n
         rAJRLl2W0gk8S5OgYaCuVJR/OGlvof9rSkyd0dmnrM/F7uFzw13A6zK49mmpNMQqn4hO
         fjEZ4a2kdnFX0zDM6JTJMvPBCtPQWR+dH1b8A46W01T+8JtSQtMq1Pnkq2+KGCRaHcUc
         Ht7Mnns7iqIikm7a/CZDL0ZsApu2P7TOn9XnkpS7TWgBAdp0UtvlpPRDl1LkQD5KFURr
         raw5ZoZs5+ucp+bwAVSITJVwAyJT2uGv8pobjR5yIh9kXQg58jTIZ9yC0ZcgfnwsiezH
         yyEg==
X-Forwarded-Encrypted: i=1; AL+hErGnzKkODMLSZw877LeZGJhMfTw0pFLPcEBVNXdEAR/QHSa7PzQ5TdGdWnWirNe6BbOSRp/j7cc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEy1OoO1qKAYS4t6cPKQmYIHB5MoCq/sYq2MNu7mCjF2WwOMscJ
	+gM8ssdPaYz7WZPQR0rx9rksIK4q2iaXaM7uyF22k5WcyNGhrk96sZn2DiyJe9hSXjMZ48Uq0ir
	HRPIhMLf6JZDYcLSrth5jdw+LlBSC5tjjE+NEDfc=
X-Gm-Gg: AZFdTZfZp7/l4IBeFKGpLaQthr+pv4hhc8turQ68zh0P8QW0njKrfZzxUHl2+1iyZP+
	jo+KAiCSxm8McMdxBuCRAaCmVKWZS9+TFcvfL3oYQSC/KXdNUiFA/2hwWAmeskrlmLSyly6nbDH
	WCeJAqPBQZC5xUe2/mjH6L9x3cw0qhpb8hC7vAQflMiI4osU0KoVVhDMGS4yaej5afw/AElUbtD
	MXxnemAhu5swqBNaraUMkN3HvHKWsJz3RdAskKjWBniiOBBnF0C8u2H2jeKslq8+5LvL63Zfeuw
	JbJPZBLPmyxCnFs3ffDSxDGJAFk9DSqsaqf804eXLjXWbff5UmWkDU2vKTNHbGksfkdXHXPJljr
	IkcTPmB91Uts03zVM6kh6Fp2EE/BAaWYVYeYn5ZYdJh7mLU0hKHUp5j0/fHXtNDvyrqMl+4ufQE
	Cp9ia6Xs5HrQv1Qk0=
X-Received: by 2002:a05:690c:6e83:b0:8b8:f063:b9ef with SMTP id
 00721157ae682-8b919297de3mr69815217b3.47.1798480585689; Mon, 28 Dec 2026
 09:56:25 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223191903.2113888-3-bestswngs@gmail.com> <179840003731.179043.10983153048550509504@kernel.org>
In-Reply-To: <179840003731.179043.10983153048550509504@kernel.org>
From: Weiming Shi <bestswngs@gmail.com>
Date: Tue, 29 Dec 2026 01:55:49 +0800
X-Gm-Features: Aa3M54obTZe3qZYTcxSjVbDKwMC7Wxf2FDV799WG3D4D9rS23Kul4pTDoxgfZI8
Message-ID: <CANgPUi2CvvEib2fe87hJ9otRT0FvE3Zd2jeQWLGYL3LC+c=cow@mail.gmail.com>
Subject: Re: [PATCH net v2] net: mpls: keep transport offsets valid across
 label changes
To: netdev-bot+sashiko@kernel.org
Cc: davem@davemloft.net, edumazet@google.com, kuba@kernel.org, 
	pabeni@redhat.com, horms@kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, co+b3e1928dd33a1bd6@bugs.sh, xmei5@asu.edu, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 3:33=E2=80=AFAM <netdev-bot+sashiko@kernel.org> wro=
te:
>
> Thank you for your contribution! Sashiko AI review found 4 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 2 =C2=B7 Medium: 2 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [High] The patch rejects encapsulated GSO skbs in skb_mpls_pop() and
>   mpls_forward() because "simultaneous tunnel and MPLS GSO is=E2=80=A6
> - [High] The new skb->encapsulation && skb_is_gso(skb) check also matches
>   ordinary, non-tunnelled MPLS GSO skbs, so valid packets are dropped.
> - [Medium] The patch claims to "keep transport offsets valid", but
>   skb_mpls_push(), skb_mpls_pop() and mpls_forward() set a stale=E2=80=A6
> - [Medium] The patch moves a stale transport_header up to network_header
>   without ensuring that a TCP header is linear there.
>
> --
>
> net: mpls: keep transport offsets valid across label changes
>
> This commit moves a transport_header that sits at or before the network
> header along with network_header in skb_mpls_push(), skb_mpls_pop() and
> mpls_forward(). It also refreshes mac_len in skb_mpls_pop() and rejects
> encapsulated GSO skbs in skb_mpls_pop() and mpls_forward().
>
> > diff --git a/net/core/skbuff.c b/net/core/skbuff.c
> > index 5562950060c80..82f861f064cb2 100644
> > --- a/net/core/skbuff.c
> > +++ b/net/core/skbuff.c
>
> [ ... ]
>
> > @@ -7162,6 +7167,10 @@ int skb_mpls_pop(struct sk_buff *skb, __be16 nex=
t_proto, int mac_len,
> >       if (unlikely(!eth_p_mpls(skb->protocol)))
> >               return 0;
> >
> > +     /* Networking stack does not allow simultaneous Tunnel and MPLS G=
SO. */
> > +     if (unlikely(skb->encapsulation && skb_is_gso(skb)))
> > +             return -EINVAL;
> > +
>
> [Severity: High]
> Can this check in skb_mpls_pop() also match plain MPLS GSO skbs that were
> never tunnelled, and drop valid packets?
>
> The GSO unwind helper sets the encapsulation bit unconditionally:
>
> include/net/gso.h:skb_gso_error_unwind() {
>         skb->protocol =3D protocol;
>         skb->encapsulation =3D 1;
>     ...
> }
>
> and mpls_gso_segment() calls it for a successful NULL return as well as f=
or
> errors:
>
> net/mpls/mpls_gso.c:mpls_gso_segment() {
>     ...
>         segs =3D skb_mac_gso_segment(skb, mpls_features);
>         if (IS_ERR_OR_NULL(segs)) {
>                 skb_gso_error_unwind(skb, mpls_protocol, mpls_hlen, mac_o=
ffset,
>                                      mac_len);
>     ...
> }
>
> tcp_gso_segment() returns NULL when it only has to validate an SKB_GSO_DO=
DGY
> skb that the device can otherwise handle. For a TCP GSO skb from tap or
> virtio_net that gets a label pushed and is sent out a veth or netkit devi=
ce,
> the sequence looks like this:
>
> validate_xmit_skb()
>   __skb_gso_segment()
>     mpls_gso_segment()
>       tcp_gso_segment() returns NULL
>       skb_gso_error_unwind() sets skb->encapsulation =3D 1
>   the original skb is transmitted, still MPLS and still GSO
>
> peer device:
>   tcf_mpls_act()
>     skb_mpls_pop() returns -EINVAL
>   the action returns TC_ACT_SHOT
>
> Before this patch, skb_mpls_pop() accepted these skbs. The OVS pop_mpls()
> path reaches the same check, and mpls_forward() has the same condition.
>
> Would it be better to test the tunnel gso_type bits here, or to have
> skb_gso_error_unwind() restore the original encapsulation value?
>
> >       err =3D skb_ensure_writable(skb, mac_len + MPLS_HLEN);
> >       if (unlikely(err))
> >               return err;
> > @@ -7173,6 +7182,10 @@ int skb_mpls_pop(struct sk_buff *skb, __be16 nex=
t_proto, int mac_len,
> >       __skb_pull(skb, MPLS_HLEN);
> >       skb_reset_mac_header(skb);
> >       skb_set_network_header(skb, mac_len);
> > +     if (skb_transport_header_was_set(skb) &&
> > +         skb->transport_header <=3D skb->network_header)
> > +             skb->transport_header =3D skb->network_header;
>
> [Severity: Medium]
> The subject says this keeps transport offsets valid, but is the result a
> valid L4 offset?
>
> After this assignment in skb_mpls_pop(), transport_header points at the n=
ext
> label or at the IP header. The same assignment in skb_mpls_push() and
> mpls_forward() also leaves it on a label or an IP header.
>
> This stops the unsigned underflow, but for a non-encapsulated GSO skb wit=
h a
> stale transport_header, the two consumers named in the commit message sti=
ll
> seem to compute wrong lengths.
>
> In net/core/gso.c, skb_gso_network_seglen() now counts zero bytes of L3
> header:
>
>         unsigned int hdr_len =3D skb_transport_header(skb) -
>                                skb_network_header(skb);
>
>         return hdr_len + skb_gso_transport_seglen(skb);
>
> so when mpls_forward() calls mpls_pkt_too_big() on a GSO skb larger than =
the
> mtu, the segment size is underestimated by the length of the IP header.
>
> In net/core/dev.c, qdisc_pkt_len_segs_init() only rejects a negative offs=
et
> for TCP GSO:
>
>         if ((int)hdr_len < 0 ||
>             !pskb_may_pull(skb, hdr_len + sizeof(struct tcphdr)))
>                 return SKB_DROP_REASON_SKB_BAD_GSO;
>
>         th =3D (const struct tcphdr *)(skb->data + hdr_len);
>         tlen =3D __tcp_hdrlen(th);
>
> With transport_header on an IPv4 header, doff is taken from the first oct=
et
> of the source address. A 10.x source gives a length of 0 and a drop, whil=
e a
> 192.x source gives a 48 byte TCP header. skb_gso_transport_seglen() reads
> doff from the same place through tcp_hdrlen().
>
> Should the real L4 offset be recovered for these skbs, or could the commi=
t
> message at least describe this limitation?
>
> > +     skb_reset_mac_len(skb);
> >
> >       if (ethernet && mac_len >=3D ETH_HLEN) {
> >               struct ethhdr *hdr;
> > diff --git a/net/mpls/af_mpls.c b/net/mpls/af_mpls.c
> > index e2e5da8d757b8..7ea37016a3e11 100644
> > --- a/net/mpls/af_mpls.c
> > +++ b/net/mpls/af_mpls.c
> > @@ -400,6 +400,9 @@ static int mpls_forward(struct sk_buff *skb, struct=
 net_device *dev,
> >       if (skb->pkt_type !=3D PACKET_HOST)
> >               goto err;
> >
> > +     if (unlikely(skb->encapsulation && skb_is_gso(skb)))
> > +             goto err;
> > +
>
> [Severity: High]
> Does mpls_xmit() in net/mpls/mpls_iptunnel.c need handling for encapsulat=
ed
> GSO skbs as well?
>
> It is the lwtunnel MPLS push path. It has no check for
> skb->encapsulation && skb_is_gso(skb), and it overwrites the inner metada=
ta
> that the tunnel set up:
>
> net/mpls/mpls_iptunnel.c:mpls_xmit() {
>     ...
>         skb_set_inner_protocol(skb, skb->protocol);
>         skb_reset_inner_network_header(skb);
>
>         skb_push(skb, new_header_size);
>     ...
> }
>
> If the route to a VXLAN remote uses encap mpls, a TCP GSO skb gets there
> through:
>
> iptunnel_handle_offloads() sets skb->encapsulation =3D 1
> ip_finish_output2()
>   lwtunnel_xmit()
>     mpls_xmit()
>
> When the output device's mpls_features lack UDP tunnel GSO, as on veth,
> netkit or mlx5, software segmentation then runs:
>
> mpls_gso_segment()
>   inet_gso_segment()
>     skb_udp_tunnel_segment()
>       __skb_udp_tunnel_segment()
>
> That last function pulls to the inner mac header and does:
>
>         skb->mac_len =3D skb_inner_network_offset(skb);
>
> inner_network_header now refers to the outer IP header, so for VXLAN over
> IPv4 the offset is -36, which is stored in the u16 mac_len as 65500.
> skb_mac_gso_segment() then uses that as its pull depth, segmentation retu=
rns
> -EINVAL for skbs shorter than that, and validate_xmit_skb() drops the pac=
ket.
>
> mpls_xmit() isn't touched by this patch, but commit 48d2ab609b6b from the
> Fixes: tags is the one that added these assignments there. The commit mes=
sage
> doesn't mention this path.
>
> The segmentation failure was only confirmed for UDP tunnels. ipip skbs, f=
or
> example from ipip_tunnel_xmit(), don't use the overwritten fields in the =
same
> way and may still segment correctly, so a plain rejection in mpls_xmit()
> could regress them.
>
> Would segmenting before the label push be an option here?
>
> >       if ((skb =3D skb_share_check(skb, GFP_ATOMIC)) =3D=3D NULL)
> >               goto err;
> >
> > @@ -425,6 +428,9 @@ static int mpls_forward(struct sk_buff *skb, struct=
 net_device *dev,
> >       /* Pop the label */
> >       skb_pull(skb, sizeof(*hdr));
> >       skb_reset_network_header(skb);
> > +     if (skb_transport_header_was_set(skb) &&
> > +         skb->transport_header <=3D skb->network_header)
> > +             skb->transport_header =3D skb->network_header;
>
> [Severity: Medium]
> Can moving transport_header forward here in mpls_forward() cause a read p=
ast
> the linear data?
>
> Only the 4 byte label has been pulled at this point. For a non-encapsulat=
ed
> TCP GSO skb with skb->len > mtu, the MTU check that follows reads doff at
> transport_header + 12 without a length check:
>
> mpls_pkt_too_big()
>   skb_gso_validate_network_len()
>     skb_gso_network_seglen()
>       skb_gso_transport_seglen()
>         thlen =3D tcp_hdrlen(skb);
>
> As an example, take a tap user sending an MPLS frame larger than a page w=
ith
> a virtio_net_hdr using gso_type TCPV4, NEEDS_CSUM, hdr_len 40 and
> csum_start 20. That guarantees 40 linear bytes, and the label stack start=
s at
> offset 14.
>
> If act_mpls pops three labels and mpls_forward() pops a fourth,
> network_header is at offset 30. skb_mpls_pop() only ensures
> mac_len + MPLS_HLEN bytes for each pop, so nothing extends the linear are=
a
> along the way.
>
> Before the patch, transport_header stayed at offset 20 and doff was read =
at
> offset 32, inside the linear area. With the patch, transport_header becom=
es 30
> and doff is read at offset 42, in uninitialized skb head memory. The valu=
e
> then feeds the MTU decision.
>
> Should this path make sure the TCP header is linear, for example with
> pskb_may_pull(), before mpls_pkt_too_big() is called?
>
> >
> >       skb_orphan(skb);
> >
>
> [ ... ]
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261223191903.2113888-3-bestswngs%40gmail.com

I will send v3 to address them.

pw-bot: cr
