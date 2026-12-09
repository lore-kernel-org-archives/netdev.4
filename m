Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796788706;
	b=x6Q+w5JqFpxc1k0/1MAaEFyNqim12EiGEgsK2Nif1alqmmGKxxIh7+r4Lo07OFs5Hj/J
	 FzZanLCXCHkHwb0IAwi1fFEwgFI16FQ/Gwy6ixqpYOwGvUmRU0+7foo5Xh7ODJJK0Euwg
	 cNPR0mgqFYp1LAkoI11XpttIUa4BknwqpppjMlH3Wm/0GIv4fBCSV9DEH2JMMiudy+++P
	 bCFvLY/ucIDhXYFOfyNEBSxDRVho2fFip+1htaedmkVz1Gy45q+C6zkWUuWLY7fQI4v/J
	 EiHfpq+3nmZl1p5f9NbREzo9PJugzDvbr0T3utQQkkQoYs0VWAQGRscjALkh365qQOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796788706;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Uuh61yilqbOfv5mkingf/GSZLfsX/TQ6N82UYEzJqik=;
	b=PGb93x7l4dY7MbuWGSect5zZbqrAy2RFresW5n7iyPH3oa1H/fzeU4qruSa/O51dsy+0
	 ZxSgB4RfXtJ3HjnOV6ET2Dl58nVJkH7Y0R2f0iOUNBoiwDhJKYFu50CnxGGW5lbKalA8p
	 qBEdKDe6BYGuME/D7rxiYG1QthZqFjsmAtohAhbZR+KIiX5nSBKhtL/9yPRd+rkHSWwCH
	 /hVx1lV567k/m7WyMG8Bh0TG4Y1AfCJjSeteO65tvDQgvAcmDQl2WCSmkXe+6/wh/oYxT
	 t68ET4hkAh5tVVNG5yXYNX8Gt+vQRFMmavH2JXcnn+28itVnoASVsQtuLOUmMnp3rKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BR1kANvP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C288C606A330
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 03:58:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C288C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BR1kANvP
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3ae7d1ce1bfso4098881fa.1
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 19:58:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796788704; cv=none;
        d=google.com; s=arc-20260327;
        b=KgRkxvl34HTbH/TaglZO3TLGZ6Qr+pl3WTfnQFZvbFjHsJOxg3FVnsXxtDIvf9SCcR
         suMi6+Y7mwGpkADgsANqW3zy8mYrFuR68VxFa0cd0EHt7GUAMWkn9+cdr4q+8yB2UENl
         rJP/LePcafpk9Xk3SqwnYmCp3dlJpxSjQxj2Sfh5jtIUBpfNpdnwqoW4iTnI386rQB9B
         oHr/PWxeJYdQ/g+M6uv/xh2azpFfbZSgc7yEBzN9+2cQ5Ccok2Fm9qofGKDaJpZIFV8O
         AmmOTcxSs7TWjkoenuEmgT0nNXrb5iBut2nCLdSPjBaZnJ+v3ibA/cJW3bwbdqEy3DZ8
         dSOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Uuh61yilqbOfv5mkingf/GSZLfsX/TQ6N82UYEzJqik=;
        fh=nShBaXjTHaLHDj3J7rURLkFucIy8myopRYqz3jTL7Jc=;
        b=b/DCsIOkql51sNEEX6PajBxuwVTQgkusOcASuLpss9zPoC6g4vyD0RiqOEU0Xb3q04
         IzdNhZcSDSSwNHL9OHKpPhqTk47k6+KkZJuxLew/K+T2S8Wd2hXGFwwSXlN4kAkJPbgc
         Qfpyqmmef5ppEsJ0RkcdjRbnTwbpq2x5g6/qzcL+8W5uOuzgyzWwWzfi4rCTe3H2YTlb
         3K0V7Q2u3JiV2lTbiQgNzx7bJw54rFOO9javT2T2vWLO6bFLVELoSAXBqwp5chXe2uN6
         D3o7aBkVE7shPjNyZRCUrBC7p0n8KO2XKCpAZjzjpqfU/5AGfDPWWj8hLch8d8ewJGE5
         nvig==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796788704; x=1797393504; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Uuh61yilqbOfv5mkingf/GSZLfsX/TQ6N82UYEzJqik=;
        b=BR1kANvPtT/+29zPT+urgN/XDOh0FGMBkMBj4iPjZkMnRGtmuOq88B1Nu/P2bQl8wY
         smqISuTdKhJmu2UcZxH8RgR5ckXE9hcMU+qB+LvX+gjlypzVBxiJzCM5QLWwM3sVYWPs
         i/lcAqy62XJ0NjLgaQvt3iH1gRWz1bfz7vplkhmfN0mLPq+RgoZRLXJXgFE2wV2doIV3
         TTQf+eKNm+c5btIlj/lRjq/E0uP4eAnMNaiN8avDBmg0Z+6yNyUmaGvudiYwCwenUItL
         WPfhvXNcWMWX6yQ3v88ao4Ta3ve1jY3p/L++WuA0Qy6UoNPRRMRbvrUGjjTQtPpFChGP
         Qp6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796788704; x=1797393504;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Uuh61yilqbOfv5mkingf/GSZLfsX/TQ6N82UYEzJqik=;
        b=1Tsm8BMq9VZ2ned/HlbPZAsor/rlye/8til66RybyIOzFX2o4zJYoc00jBMFEGfO5m
         n2pa3DYvZz4SNFwfRixjZju4Km4mOhBG747q4+9vykmuS0CSEGpEDJQj6B4zuEsaVrSo
         9HH1W6AYu2i3LxuGmE7RY/Sxjcukn60Gm+6dlW2RKKk3wa0kLdGTW6kWqJlgALT0OdRq
         epDgzpMckTj51yO+cx8T2Pie/mw5un89SDe7YtsqpRsIH6CQlH9/QLnSIwki3IzxEqU/
         oASV/Bv6C7vtNzYpNATOxwF/8w7iYqgdlXetsIty++i1FX8EGUhkG82WSjCWAiBBICKU
         4FPw==
X-Forwarded-Encrypted: i=1; AL+hErF09oOgvRIUixfi/Z8vzg7tYxoZerzfhBCVjx83G03lqY9uVc+dQlDDus3DsktFsjgGOZLAciA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGBSS/nWFOVlEqsYsglcDFjtrUG2idhY8gAxtLJeGxTJBYXR6NJ
	BKHW/WF6F2mhoEvrtJzRHM5QjChNHXTJcAzbDukSKyrjgikqi3W+BlNpCzULdeLjnsJ7hmK6Qsy
	bMfrS9lkFlUK/A13uP1IhFSxZaYQCgrj6ewjS/yhH
X-Gm-Gg: AZFdTZcBrK34Kf5vNb3kk5dMwfnwwYnEoIrv6dKm87kR8o0J5ZrKtGwKkivavRdtGuL
	CvClcwN6DluSH/kELrsN9uO3NTJmFd7+reIPT9nHZXkUMCHyb6m4Ojuzt5nQ4zXKD0w3yzJlHec
	9oqA+SJxZX7X7yZ+xrGihNjsgJlj+4fvQwZTTAk7UPqMwpsktp5c9KjmJokBxz9AP6N2AzvJ18X
	iGx6k3h0iQITWHm3K6R9MvT7OAleu+HhJsFBOzLum84Pg8Xc2hh6y8BsovLqSg1ifizUuogKKDs
	WEn395isGfwUnFoVIl4ZBwnknOfQmTiwobpox8+JKPf9uonHEFyPldhkUNg4/rJbbW/9WBHF4Va
	EDuZIrzwXRQqE66HrUgefKeIBZ+eHoUayyU3bBfb0qzfZLTAKXML+Wto80rdQs8yaosyvdjIdOc
	XEQsdm/dMdgnoRrb/K6TQs5PUtGxRlulOc6SOTylW/L648ICeI0kY0ChKRcfR+aajaUvZHZFudH
	Lf4foO2ybg9pUl53QAl/I96RiLTAId95bT++w==
X-Received: by 2002:a05:6512:2215:b0:5c3:9e8c:3f7e with SMTP id
 2adb3069b0e04-5c3b4bb2d7cmr366474e87.22.1796788703648; Tue, 08 Dec 2026
 19:58:23 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201031146.56825-1-alex000young@gmail.com> <179632168593.3146.17576515938905468722@kernel.org>
In-Reply-To: <179632168593.3146.17576515938905468722@kernel.org>
From: Willem de Bruijn <willemb@google.com>
Date: Tue, 8 Dec 2026 22:57:46 -0500
X-Gm-Features: Aa3M54qU-9_OBZKMohwDoiiI43mTc1DdRsng4CPnObQobEtN2HcX-JCwlYWONOQ
Message-ID: <CA+FuTSdt9szaVMYi9zz308HGZunToRZdb5g1YP2qLUGUw_kosg@mail.gmail.com>
Subject: Re: [PATCH net] net: ipv4: reject invalid fragment ranges
To: netdev-bot+sashiko@kernel.org
Cc: alex000young@gmail.com, dsahern@kernel.org, idosch@nvidia.com, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 1:14=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wrot=
e:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 0 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [High] The patch does not close the bug it says it fixes.
>
> --
>
> net: ipv4: reject invalid fragment ranges
>
> This patch adds an end <=3D offset check to inet_frag_queue_insert(). The
> check rejects invalid fragment ranges that nf_ct_frag6_queue() can produc=
e
> when payload_len underflows below the extension header length. The goal i=
s
> to keep the rbtree ordered, which avoids the inet_frag_reasm_prepare()
> WARN_ON() and the one-byte out-of-bounds write in nf_ct_frag6_reasm().
>
> > diff --git a/net/ipv4/inet_fragment.c b/net/ipv4/inet_fragment.c
> > index f330d0a398233..9f3b632f57536 100644
> > --- a/net/ipv4/inet_fragment.c
> > +++ b/net/ipv4/inet_fragment.c
> > @@ -444,6 +444,9 @@ int inet_frag_queue_insert(struct inet_frag_queue *=
q, struct sk_buff *skb,
> >  {
> >       struct sk_buff *last =3D q->fragments_tail;
> >
> > +     if (end <=3D offset)
> > +             return IPFRAG_OVERLAP;
> > +
>
> [Severity: High]
> Does this check fully close the one-byte out-of-bounds write in
> nf_ct_frag6_reasm() that the commit message describes?
>
> It catches the case where payload_len underflows. But nf_ct_frag6_queue()
> still takes end from payload_len and never checks it against the bytes th=
e
> skb actually holds:
>
> net/ipv6/netfilter/nf_conntrack_reasm.c:nf_ct_frag6_queue() {
>     ...
>         end =3D offset + (payload_len -
>                         ((u8 *)(fhdr + 1) - (u8 *)(ipv6_hdr(skb) + 1)));
>     ...
>         if (pskb_trim_rcsum(skb, end - offset)) {
>     ...
> }
>
> pskb_trim_rcsum() returns 0 and does nothing when len >=3D skb->len. An s=
kb
> that holds less data than its payload_len claims is therefore queued with
> the range [offset, end), even though its skb->len is smaller and can be 0=
.
>
> In the act_ct path, defragmentation runs first:
>
> tcf_ct_act()->tcf_ct_handle_fragments()->nf_ct_handle_fragments()->
> nf_ct_frag6_gather()
>
> nf_ct_skb_network_trim() only runs after that, and it hits the same early
> return. Nothing rejects these short skbs before they reach the defrag
> queue. The native ip6_frag_queue() path is not affected, because
> ip6_rcv_core() has already checked skb->len against payload_len.
>
> inet_frag_queue_insert() detects overlaps with the real last->len and
> frag_run_len, not the claimed end. Consider this sequence of fragments,
> all with the same frag id, saddr and daddr:
>
> 1) Fragment Z has an IPv6 header and a fragment header with nexthdr set t=
o
>    NEXTHDR_NONE, frag_off 0 and IP6_MF set. Its payload_len is 16 and it
>    carries no data (48 bytes total).
>
>    ipv6frag_thdr_truncated() returns false, because ipv6_skip_exthdr()
>    returns -1 on NEXTHDR_NONE. end is 8, but skb->len is 0 after
>    pskb_pull(), so pskb_trim_rcsum(skb, 8) does nothing.
>
>    The new end <=3D offset check passes. fragrun_create() makes a run wit=
h
>    frag_run_len 0, and fq->nhoffset is set to 6.
>
> 2) Fragment D has offset 0, IP6_MF set, and 8 bytes of data behind about
>    1KB of hop-by-hop and destination options headers, so nhoff is about
>    1064. In inet_frag_queue_insert():
>
>         else if (FRAG_CB(last)->ip_defrag_offset + last->len < end) {
>                 ...
>                 if (offset =3D=3D FRAG_CB(last)->ip_defrag_offset + last-=
>len)
>                         fragrun_append_to_last(q, skb);
>
>    Since 0 + 0 < 8, D takes the tail branch. offset =3D=3D 0, so D is
>    appended instead of returning IPFRAG_DUP or IPFRAG_OVERLAP. Then
>    nf_ct_frag6_queue() overwrites nhoffset with D's value:
>
>         if (offset =3D=3D 0) {
>                 fq->nhoffset =3D nhoff;
>
> 3) The last fragment covers [8, 16). meat reaches 16, which equals q.len,
>    so nf_ct_frag6_reasm() runs.
>
>    The head is rb_first, which is Z at offset 0, so the WARN_ON() in
>    inet_frag_reasm_prepare() never fires. But nhoffset came from D:
>
>         skb_network_header(skb)[fq->nhoffset] =3D skb_transport_header(sk=
b)[0];
>
> Wouldn't this write an attacker-chosen byte about 1KB past the end of Z's
> 48-byte header area? That would land in the tailroom, in skb_shared_info,
> or past the allocation. The end <=3D offset check never fires here, becau=
se
> end (8) is greater than offset (0).
>
> An exact claimed-vs-real length check probably can't go into the shared
> helper, since lowpan_frag_queue() passes end =3D d_size (the whole datagr=
am
> size).
>
> Would it work better to validate in nf_ct_frag6_queue() or
> nf_ct_frag6_gather()? Some options:
>
>   - reject a payload_len that is smaller than the extension header length
>   - reject skb->len < end - offset after pskb_pull()
>   - have act_ct check and trim the skb against payload_len before
>     defragmentation
>
> The check added here could stay as hardening.
>
> >       /* The reassembled skb keeps the first fragment's secpath. */
> >       if (last && !secpath_equal(last, skb))
> >               return IPFRAG_MIXED_SECPATH;

Please respond to this comment.

As sashiko suggests, it is preferable to address such issues at the
source (nf_ct_frag6_queue and nf_ct_frag6_gather).
