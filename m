Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797908854;
	b=D+fE1RepbgX4giZoOwjm/356vFow3nCIkAUx3O3YBWMl24Leorv5LcumMXB5nVEzmhk9
	 R2A59QXN1oYNfjE6gFCQi4cgn1yVF+IS16o64juA37S1SDXj3Csx/tq+B+Ueo4IgkqP6Q
	 4K/gw/VLP++X3VaiwAhdvaYxz7sEOteltLyHWBIjxTIz/eg5bHpxinS94mmqz3W/vj9Od
	 mmZBIvVbMH38xf30etieNfSw/O1USmHI83uO9nWkeV5WDvuAsuGgz2woNgAqOEZv9/YNO
	 gnpN5IV8RkcMg05m2AEe/UUI/VqTPU278+4bDedd14dpNXZN4bdetfCTrhJczb9QxQQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797908854;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4Nlv+c0Gm5jBKP00xFdpUeyubQ9VK+kIaeMxd4a0bYo=;
	b=p7+N1xMCqNdO9905nYEP9+WbOLWZtA8YaxHe0p4wqkPuuBrD1O+E1+ZeE9OfB8oL50Gi
	 YuubIM4JSzjEJi9csFCXav74mysgLPbt5qgHdA3JNGRuqHHmFM1Z18k7FGyX9vd5ogtAz
	 0rdNtGwbt46PnQmVeZpIx/bbqv3IXPR5RBNWl1DW88Un+/kgOJdUgchPntbRIs8KgvwvE
	 /gUpC4z/qrgxYFKf0wO65X5ATHD6ox+kAFNtPuco0JufiTkt12xVPVt2DMMI5myt5w1iw
	 RahtnOQI/bHRy4sDScC9X2bfa3wtKNSqTHZ2t9/D1tC+UIbl4yJjcbbcKiG0xYp1meA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=presceralabs.ai;
	spf=pass smtp.mailfrom=presceralabs.ai;
	dkim=pass header.d=presceralabs.ai header.i=@presceralabs.ai header.a=rsa-sha256 header.s=google header.b=mJgp7ZKm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AF5F606A31A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 03:07:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AF5F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=presceralabs.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=presceralabs.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=presceralabs.ai header.i=@presceralabs.ai header.a=rsa-sha256 header.s=google header.b=mJgp7ZKm
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b7ccbd5fb2so3390927b3.2
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 19:07:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797908853; cv=none;
        d=google.com; s=arc-20260327;
        b=PI14bZ+Py1rWvzeJc3rasmg5bFcVxbJ+3rr2NHFwrZrVo7zPql/lDgNtzJb937Zesm
         NVgct4pjoDKq/vmS0lr7LMZKUEpfLzVFX2+03kkO9/yEXUhl/akUJQywAzS4VVvyrLxk
         PTaweU7diu+UwXb4P9S/ooqwL8fO17jtYO09yTNo6OXk9a/PAmz2u8ndOnyLaVSHpc76
         pARjC/888DhA8Kxm9PZKrqmfgspou8f68rDSCDqJFqi1GE4kBrWB+2bOV/DdXz/ROT3O
         LNCXtWUtCytLDldjZReMk22aynzRcZCb1uDL+WkuPT1z9ObA0ofTC42AJaSu1fK72/A3
         uwkA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4Nlv+c0Gm5jBKP00xFdpUeyubQ9VK+kIaeMxd4a0bYo=;
        fh=dbJOPYkKPDg1a2P2H6fUiulsXHTZB0YyBc0UUnuUhRA=;
        b=q5uL2wY8KEfKRjkYkkJMDvAZGfklR31bU69+EZo5CISH4XPDRDnEW2q0eLRv67qTRG
         maLLOmjBni/yvNeibb6fIGfFIQQwygdVMcWejdGuAyen7UaMuTCXSsWLXCmK4qdo1Ygc
         l/MQEsuTjD/T5lX39efNkB7oPsmwriOfTB8gBsDZZW7obNTLvloVOYQih8q9gsOm3HSr
         TLpKr2Fk8yWpzRave0E11wslG5pockYvJBh5qmE+px7eiJOavTaNEaOZezL55cH6u3m7
         7Zj9QDKY1Ulpgn2LODMLwj93ciZuQRVn82KhFE+Z2vvBLxduwx56Rw3YADPD1lMKBszc
         ekcQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=presceralabs.ai; s=google; t=1797908853; x=1798513653; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4Nlv+c0Gm5jBKP00xFdpUeyubQ9VK+kIaeMxd4a0bYo=;
        b=mJgp7ZKmhzIGPLC7/Zq8V172Bd16R7p/JazfbIFJiAIgB1CUe2j5HKnfkz5woeB+KH
         9TZPMwI7Dwh151Dua1KQp4q5ZoSa5H7IHB/sD+Fh0OXDQZ7oeL6J+Z/U7TVM+Fac3NNq
         CqQdPp8+ZYlILa2xamHjNjUJNEE2jvu2d3DGxSJaR2YMo1mMl3EVuEhPdN5bE/UmjTBu
         9LL3oBQq9UtppC+NJGk/RXlb5dsT63mCkUQkzFUfzJ9DAYO69udsGSk/dGfCNGV4UyBv
         CAroAxM6vCJm9BPbItVtlPQc/D8uCRM0+WtQLFxMzZnXEkUxXenub49FRFbs4XW3405e
         E09Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797908853; x=1798513653;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4Nlv+c0Gm5jBKP00xFdpUeyubQ9VK+kIaeMxd4a0bYo=;
        b=QeskyouKdioWNy6RZMX9Fzh4Zdxo/rRHhFeKwiHj3v8ZbNyG2/igZHB1PYrEjsqJ1I
         SYDpuqiBfxdQaTI1o2uowVRYbhTvFNC8A4DVE3N1400X9iFqtKNyX/THniFy0+LAUT7K
         ufbS6gnTQWPCwPt2WEUgH58YusY/TuE4QGlojQ1TPC1LEwvY8pJZCNUBNbg0IRdpAeGZ
         CtXiUcS61twKrE/XV/U6Ziv8R2mbblmPwguC99Qc5cgkCK/H1iy9ICWFyc7PufPxjpp0
         nXq3lXh2egsD5zI/DmxSt5R4daZOjQrsK/MEukgrTJU8KTqinNLvEWAxYkTH+9DfS72m
         g/bg==
X-Forwarded-Encrypted: i=1; AL+hErE7hF2CdA+pl0Vun3Tbvv1Kp3kUNGpWkUxjZjChmN5lNgBAWNcIWml+43qcuiaan0zgzmvZ3rY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFrHpT9a5w4M+lXBhZrwUlZxQWD8Ftkcmzs5QInJBNA8MCWHPCJ
	zZbKMiKd0btYu0MD3pKsernGgel9QDiwn2mO3KXwe46zkZXpccY3vwrC9WaJYKmWMirR9OEtYo9
	amOa972hS0AWV635uYJ9dZ3jbsO+dYkBT7pWlJsdQ+/8=
X-Gm-Gg: AZFdTZfDkb7106coHj7hPGulDC18zKyvb1zQmZwluRLec0LqSM4gdr0riJDwImOfvF3
	CS5cTAefXdCa9jbhMyAClMSqRJa1VTMneA33hxH6oEp83WZ4mLBbZ6bVt8q2ZCBw+m7MVVHL/78
	NTU++6B2MCPcVzrnnQBmvvxItf7lSSPKXCy4QSavQQDj/G+gD0NXkkolIRA8gAF7AG9kH+EaOYC
	Yb8s0jq4lqT9FWtYAk2qT8VldIkGv55KmodLN5/HCVX9+koMjUTWWH7TbtGLHC+7mDbrpb2+1bZ
	mejcNKzM2WvzEOkgyy3td/dz441LMFUC6bBpZIPO6XsudzdWhlh8aay4oXHmNMX4Vat+6Bb0Jhl
	kxPDen/HQMvioP+DK5DNQC50A3NwxMR9Akevlq1SZ083zHoBhRQQvC4p9Rwc=
X-Received: by 2002:a05:690e:488d:20b0:681:e188:ee8 with SMTP id
 956f58d0204a3-6820eb91f8amr178639d50.61.1797908853101; Mon, 21 Dec 2026
 19:07:33 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217093204.1095823-1-piyus@presceralabs.ai> <179784952802.3147.13595120127758329537@kernel.org>
In-Reply-To: <179784952802.3147.13595120127758329537@kernel.org>
From: Piyus Kedia <piyus@presceralabs.ai>
Date: Tue, 22 Dec 2026 08:37:23 +0530
X-Gm-Features: Aa3M54qm25eZMPGyaiL4IRgIOodyce6Gg98Kpk1Lzh3QKU0Al7FFN9s9_DTW73A
Message-ID: <CAEWgk+WeaDBBCvq0__R8TSVi_Ksv9a6AWH=GwfALt8NWifO-Xg@mail.gmail.com>
Subject: Re: [PATCH net] net: fix KASAN out-of-bounds read of
 alloc_skb_for_msg() headers
To: netdev-bot+sashiko@kernel.org
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, willemb@google.com, netdev@vger.kernel.org, 
	horms@kernel.org, linux-kernel@vger.kernel.org, kapil@presceralabs.ai, 
	sd@queasysnail.net
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Sashiko wrote:
> Does the wrapper also need first->mac_len?

Yes.  With v1 the wrapper reached the xfrm decap code with its mac
header set and mac_len 0.  Over loopback, an ESP-in-TCP message that
started in a reassembled segment lost its Ethernet header after
tunnel-mode decap, and with an IP-TFS SA the inner source address came
out as 8.0.0.2 instead of 10.88.0.2, in 2 of 2 runs each.  v2 copies
mac_len next to __copy_skb_header(), as __skb_clone() does, and both
then arrive as they do through strparser's usual clone.  That is enough
for this path, so v2 does not change IP-TFS.

> Would it be better to keep the truesize that alloc_skb() computed and add
> the child's to it, something like:
>
>     n->truesize +=3D first->truesize;

Yes, v2 does that.

https://lore.kernel.org/all/20261222030252.588102-1-piyus@presceralabs.ai/

pw-bot: cr

On Mon, Dec 21, 2026 at 4:08=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wro=
te:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 0 =C2=B7 Low: 1
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [High] net: alloc_skb_for_msg() omits mac_len, breaking XFRM decap and
>   IP-TFS
> - [Low] In net/core/skbuff.c, alloc_skb_for_msg() now allocates a real
>   head buffer for the wrapper skb (`alloc_skb(headroom, GFP_ATOMIC)`,=E2=
=80=A6
>
> --
>
> net: fix KASAN out-of-bounds read of alloc_skb_for_msg() headers
>
> When strparser wraps a frag_list skb with alloc_skb_for_msg(), the header
> offsets copied by __copy_skb_header() point into a head that does not
> contain those headers. This lets espintcp hand stream data to xfrm as an
> IPv4 header, which can end in an out-of-bounds memmove(). The patch
> allocates the wrapper with the first skb's headroom and copies that
> headroom in, so the copied offsets point to the real headers.
>
> > diff --git a/net/core/skbuff.c b/net/core/skbuff.c
> > index 8ac7ad1378a12..9891b22769d06 100644
> > --- a/net/core/skbuff.c
> > +++ b/net/core/skbuff.c
> > @@ -1642,12 +1642,20 @@ static struct sk_buff *__skb_clone(struct sk_bu=
ff *n, struct sk_buff *skb)
> >   */
> >  struct sk_buff *alloc_skb_for_msg(struct sk_buff *first)
> >  {
> > +     unsigned int headroom =3D skb_headroom(first);
> >       struct sk_buff *n;
> >
> > -     n =3D alloc_skb(0, GFP_ATOMIC);
> > +     n =3D alloc_skb(headroom, GFP_ATOMIC);
> >       if (!n)
> >               return NULL;
> >
> > +     /* __copy_skb_header() copies the header offsets of @first, which
> > +      * point into its headroom.  Copy the headroom as well, so that t=
he
> > +      * offsets still lead to its headers.
> > +      */
> > +     skb_reserve(n, headroom);
> > +     memcpy(n->head, first->head, headroom);
> > +
> >       n->len =3D first->len;
> >       n->data_len =3D first->len;
> >       n->truesize =3D first->truesize;
>
> [Severity: High]
> Does the wrapper also need first->mac_len?
>
> __copy_skb_header() copies mac_header along with the other offsets in
> the headers group, but mac_len lives outside that group and is not
> copied. __skb_clone() handles this with C(mac_len) right after its own
> __copy_skb_header() call, but alloc_skb_for_msg() leaves n->mac_len at
> 0. With this patch the wrapper therefore has skb_mac_header_was_set(n)
> true, a real copy of the Ethernet header in its headroom, and
> mac_len =3D=3D 0.
>
> Before this patch that did not matter much for espintcp, because the
> wrapped message carried a bogus IPv4 header and was dropped at SA
> lookup. Now it is decrypted and reaches the inner mode decap code,
> which trusts mac_len.
>
> In IP-TFS mode, __input_process_payload() in net/xfrm/xfrm_iptfs.c
> saves old_mac from the outer skb. For each inner packet it builds with
> iptfs_pskb_extract_seq(), it then does:
>
>     skb_set_mac_header(skb, -first_skb->mac_len);
>     memcpy(skb_mac_header(skb), old_mac, first_skb->mac_len);
>     eth_hdr(skb)->h_proto =3D skb->protocol;
>
> With mac_len =3D=3D 0 the mac header lands on skb->data and nothing is
> copied. The h_proto store then writes ETH_P_IP or ETH_P_IPV6 into
> bytes 12 and 13 of the decrypted inner IP header. Those are the first
> two bytes of the IPv4 saddr, or bytes 4 and 5 of the IPv6 saddr, so
> authenticated traffic is silently rewritten after decryption.
>
> In tunnel and BEET mode, xfrm4_remove_tunnel_encap(),
> xfrm6_remove_tunnel_encap() and the beet helpers call
> skb_mac_header_rebuild(). With mac_len =3D=3D 0 that moves mac_header ont=
o
> the network header and copies 0 bytes, and the h_proto update is
> skipped. The decapsulated packet loses its L2 header, unlike the same
> message arriving through strparser's usual skb_clone() path. AF_PACKET
> taps and anything else on the rx path that looks at the mac header
> will see this.
>
> Any ESP-in-TCP peer whose message starts in an skb with a frag_list
> can hit this. That is the same IP-fragmented or frag_list GRO traffic
> this patch is meant to fix.
>
> Would it be enough to add something like:
>
>     n->mac_len =3D first->mac_len;
>
> next to the __copy_skb_header() call here, so the wrapper matches what
> __skb_clone() produces? Separately, is it worth having
> __input_process_payload() skip the eth_hdr(skb)->h_proto store when
> first_skb->mac_len is 0, or is the alloc_skb_for_msg() change
> sufficient on its own?
>
> [Severity: Low]
> Does this assignment lose the truesize of the new headroom-sized head
> buffer?
>
> alloc_skb(headroom, GFP_ATOMIC) sets n->truesize to cover the wrapper's
> sk_buff, its skb_shared_info and the new head. This line then overwrites
> it with first->truesize, so only the child skb's memory is counted.
>
> The headroom depends on the rx path. On NIC rx it is link, IP and TCP
> headers plus NET_SKB_PAD or XDP_PACKET_HEADROOM. On loopback it is close
> to MAX_TCP_HEADER. So the head can be anything from a few hundred bytes
> up to about a kmalloc-1024 object.
>
> The only caller, __strp_recv() in net/strparser/strparser.c, installs the
> wrapper as strp->skb_head and only adds to it later:
>
>     skb =3D alloc_skb_for_msg(head);
>     ...
>     head->truesize +=3D skb->truesize;
>
> Consumers then charge the socket using that value. For example,
> kcm_queue_rcv_skb() in net/kcm/kcmsock.c does:
>
>     if (!sk_rmem_schedule(sk, skb, skb->truesize))
>     ...
>     atomic_add(skb->truesize, &sk->sk_rmem_alloc);
>     sk_mem_charge(sk, skb->truesize);
>
> and sockmap charges it through skb_set_owner_r().
>
> As a result, the wrapper's head memory is never counted against sk_rcvbuf
> or the memcg and protocol memory limits. This path is reached when a
> message starts in an skb with a frag_list, for example IP-fragmented TCP
> or frag_list GRO.
>
> The alloc_skb(0) overhead was already left out before this patch, but the
> patch adds the headroom-sized allocation to the uncounted memory.
>
> Would it be better to keep the truesize that alloc_skb() computed and add
> the child's to it, something like:
>
>     n->truesize +=3D first->truesize;
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261217093204.1095823-1-piyus%40presceralabs.ai
