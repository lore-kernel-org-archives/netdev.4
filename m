Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795974281;
	b=PCARZNj8kgwe36BQ02a07EsnJrkNMmFSUYlrVSawyMFpPF6o46lfTcsNIkw5BHL3pFlI
	 pGQAX0FcZOBfk/UOxNhw7YifzVhDRq0HODtJYTC8Aav9YjUdbKbP/DhdSqoWgG+uDOvjd
	 m1TU3zMAI26Okb48/NGEx3d4FtQgqSuqZvF8CkZnUAKnh3PFlM0nbXkOy/vMUmp5b2wow
	 XZydRamNaIG9Q4pean2coYOBEZWMYIILJi2iVZcvKlqIXgMgtcovEvIxtImXfz7nv4dd9
	 9C4R+s9tY/PBmeSC74iDwek4kJ59nSdVRg5imyn1kwAZwYvIYqim9y9K80EOYNVZ1lg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795974281;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rhccG8Tp+hlEVyr7EQSyA4DBn34twUNom8Fbfg7AqyQ=;
	b=A0MGR3c3VoTX7fL9U4L0oCQhrWsfv6/jHb5fUo+i4PmBUV2quTtxcb4lA/9ShaASG/es
	 oR3rs+FYovctMzHy/xrKYrzVn1mcRJ15PdzKAoLRDRJ3Uq7RBXYKYOPU1EelsM7giC0S5
	 5F1plpY8+BZ7ovHTzk1SkxKr3irNC9fw9rOh4iQEXK2aAFQ9Ia0ZkQ1YZCOqQEkoPRVEF
	 zpfq3JCaIli/4RQtyLsjstqbGabJzIgKkiZbwVG6hrQi4oop9zD9/NfTjSZEGQlYwUory
	 Xp9XYlVvJTrR9zRfg1uSTbprk9AljeGacFZX3YW9B6EkXfYxXIM8ikiiA9CtC/DfPfQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b="aUWz/kJp";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ACFF606A323
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 17:44:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9ACFF606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=aUWz/kJp
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6ba380cd8dbso13001310a12.3
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 09:44:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795974279; cv=none;
        d=google.com; s=arc-20260327;
        b=MJ9GssKSlKa+sAJrPtb74Tw+jNGkwMslVm+EXAAwVg++VqFZg8xVlzkXSGsq3+rD+x
         5mzXm8oj1dVz/SFbgEY46PdCgf+QNvaMONVlR5dtqv4ZSJdckCyXO7E9nhIL392NbTNU
         PpVXOQIj2MUYLvpqqBCxVT7vpXPZbnrFZkYlCJqqZOLWrpowTCPnwCsDlkyNCBgVHDWn
         5Yk5r5fSyZrMh9a+v9w6ZFF0b0sz3lwVt3JcI1dPO5UsHPMxQRABp61yfec3FnDsJ5Fp
         mjjXQCqth/6906FvbcvYTX2ITQIiIQAtX3jd14rszJ2MDIJJteu69ZB1KGMAxdLuYRy6
         y0Wg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rhccG8Tp+hlEVyr7EQSyA4DBn34twUNom8Fbfg7AqyQ=;
        fh=bY8Yh5oyjFvmD48FToSrDmpS4eMhMvQ5ru3PfjYT+lE=;
        b=GT2TFrQ5f9288bnLAcSGRpXs/Ji/py/YCLRTw3V6ZkuglqoMJYxGsDn0zTvBCd0RpN
         KAJleW8swIf4oy3Sn9qUDnr+UXZUtvACGx8eEKJH+sqYDYuwVS8wYHSkbFKTGtYPZQc6
         /RwgBuWbmpyeMun9PYA3PQGpGa9MI86OvIIg4JC5ls1Ju6kvzJj0XoH61y0teuJV1CIP
         set52B02Z+lzkhIL2X0aKLQ2AwghWSRi9SC2Hkb4HgZ5s94tN92rtIcSCwqotSGR7y/N
         /ISZzMptyDb2UaXxWZQo7EDPulkOlRJv0PZe4PC5cuY3rHWdXZqIMoFnbCkDz/Bj1nzi
         U9PA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1795974279; x=1796579079; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rhccG8Tp+hlEVyr7EQSyA4DBn34twUNom8Fbfg7AqyQ=;
        b=aUWz/kJphvyEmWUADM1qax7CQlKra1Hun379gNTjI704MaTlLI6Bx/zUCE7LYUO/48
         nsZ4O/i4pqmx6sXb8JyobFaLzEUpt5doYEZ1I2Qi8FkhXyFgx9XvK08UrILjrfTbrpPZ
         874KVFhHWM2FnflcG4MqLUhQVbNxm3CAjEJrQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795974279; x=1796579079;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rhccG8Tp+hlEVyr7EQSyA4DBn34twUNom8Fbfg7AqyQ=;
        b=fl6xrpqMibWLVQANOhGRdQQDP3Rl91MUod2Jhj+EJmsRkELp211rAAWmQGrzHl4j5U
         llipIIIiCZAUEXFjnfIes+MRZwBXqRmXLKwBjJNIKUIXh6mMZtXOWeTPBosvqtXG2sbT
         Z0L9LYyVt/lBcURFBsSlUQDWNN3aR8795FH/g3VfzCjOrZG9oEtIy7j3AgqxCWn/lQN2
         XQVyzLF/q+yeGdyzUinwA2TC+oJoKJ1mp/m6uRwcORVWgOLsRjT2+zPi2o2j8Id8PcYm
         deAr7Ez6tHkgSHRwbXQhEwCltPkN+Kjr5RIqQegTXqRZkIa3tgJgoqm+EF5f7yNAwclg
         lpcQ==
X-Forwarded-Encrypted: i=1; AL+hErHVW8OG3gTr8u8ewtoUQsWai3KrSgEzhkmXSGsaWccaWvDDqWDuOGuGiBQFdktjps+Femf6uFU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8IRsGGeCqhZOURxoR0cucxj/B/lhkkI1gIcm8OvJwCteZhsFDM
	kz+DsA5rgru/AZ/7lYSUDjfG0rR0HV9qz+/9ZLCk2/d22gtxQtEExohaHhd2rYbiJM/xtdLqBvn
	k29AqQPoIRD8gFFmNJoQrQLvHQYwSCFNRyIk+EEeLDw==
X-Gm-Gg: AZFdTZf7FOSjC7+m04HW3C5QmRiP1LFBnZKBAjQPyAjL6DLVBEJIqGtv7GlntvqquBp
	w5JkOF1pzBQQcioORX494MKt8MSjAuFVA6i9QaQwpPJWih1XIp7hc7I8T5f4qeKQNE0GaRiJCMx
	sZbAcisDrOlB3Z7PPDgXJlAU60YiEvLdsik8npiSzA3tiCM9eFwxMHK77Lkg2TNYTehQfzXxglf
	gN0/O+IM5JxutjXBMpQFh+zzpvI6KA560FI1xwa17fGHb2rXxO+29KfBU1mkQLuAdaa1VmjUhzX
	UlAdaO/oBnIFz3kup9/4rQakfrXgYKE3LcT2lK8kZ6oyfk1dlhx1sxhY2i3uKjT8ug1Uoyo4EAt
	xvo8dLE6G8G6hFjU0UhEC7DZxsCZYmAG7EQ8mW5s55YSG/p+yaV2a/J54JZsZ3ulB1jllc7uDgp
	JJOH9Nlnr24IwFr1deZngdtWWV7QEPgTocjdxgcg1FWlfIqXdSRlBhEoM=
X-Received: by 2002:a05:6402:84e:b0:6b8:ac39:bb7b with SMTP id
 4fb4d7f45d1cf-6ba37f07a02mr20963099a12.45.1795974278814; Sun, 29 Nov 2026
 09:44:38 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261119133557.3214802-1-piyus@iiitd.ac.in> <willemb.186fd6e73558@google.com>
In-Reply-To: <willemb.186fd6e73558@google.com>
From: Piyus Kedia <piyus@iiitd.ac.in>
Date: Sun, 29 Nov 2026 23:14:28 +0530
X-Gm-Features: Aa3M54psdOG_L7I2jGJlNG0eyBzu89RtURhn8H2igpqDcCCwUjlgIgbuyk9pUIE
Message-ID: <CADq=QSzh7SpcvsebW8Qxs-9WajWafeAt28FOA1jYCQHHHnSikg@mail.gmail.com>
Subject: Re: [PATCH net v3] net/sched: act_csum: bound the IPv6 jumbo payload length
To: willemb@google.com
Cc: Jamal Hadi Salim <jhs@mojatatu.com>, Cong Wang <xiyou.wangcong@gmail.com>, 
	Jiri Pirko <jiri@resnulli.us>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	netdev-bot+sashiko@kernel.org, kapil@presceralabs.ai
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Willem,

Sorry for the delay. We have submitted another patch by condensing the
commit message and incorporating your suggested changes. The link to
the patch is as follows:
https://lore.kernel.org/all/20261129173755.1896739-1-piyus@iiitd.ac.in/

Please let us know if this is OK.

Thanks and regards,
Piyus Kedia
Kapil Vaswani

On Thu, Nov 26, 2026 at 7:06=E2=80=AFAM <willemb@google.com> wrote:
>
> Piyus Kedia wrote:
> > tcf_csum_ipv6_hopopts() takes the payload length out of a hop-by-hop
> > jumbo option and stores it unchecked:
>
> >       case IPV6_TLV_JUMBO:
> >               optlen =3D xh[off + 1] + 2;
> >               if (optlen !=3D 6 || len < 6 || (off & 3) !=3D 2)
> >                       /* wrong jumbo option length/alignment */
> >                       return 0;
> >               *pl =3D ntohl(*(__be32 *)(xh + off + 2));
>
> > tcf_csum_ipv6() then hands ipl =3D *pl + sizeof(struct ipv6hdr) to the
> > per-protocol handlers as the extent of the packet, so a 32-bit value
> > chosen by whoever built the header reaches the length they read.
>
> > Both guards downstream fail on such a value.  In
> > tcf_csum_skb_nextlayer(), ipl + ntkoff is an unsigned int plus an int, =
so
> > an ipl just under 2^32 wraps to a small number and pskb_may_pull()
> > succeeds without pulling anything, while ipl < hl stays false precisely
> > because ipl is huge.  tcf_csum_ipv6_udp()'s UDPLITE arm then admits any
> > 16-bit length, since ul <=3D ipl - ihl compares against ~4.29e9, and
> > csum_partial() reads that many bytes off the end of the skb.
>
> > The same wrapped ipl also admits out-of-bounds WRITES, and the plain UD=
P
> > arm is not exempt from those.  Nothing downstream establishes that the
> > transport header is present: skb_try_make_writable() only copies a clon=
ed
> > skb and returns 0 without consulting its length,
>
> >       return skb_cloned(skb) && !skb_clone_writable(skb, write_len) &&
> >              pskb_expand_head(skb, 0, 0, GFP_ATOMIC);
>
> > so inside tcf_csum_skb_nextlayer() the pskb_may_pull(skb, ipl + ntkoff)
> > that wrapped is the only length check there was.  The one remaining
> > guarantee is the loop condition in tcf_csum_ipv6(),
>
> >       } while (pskb_may_pull(skb, hl + 1 + ntkoff));
>
> > which covers a single byte past the option chain.  The handlers then st=
ore
> > through the returned pointer at offsets that byte does not cover:
>
> >       tcf_csum_ipv6_tcp():   tcph->check =3D 0;          /* bytes 16-17=
 */
> >       tcf_csum_ipv6_icmp():  icmp6h->icmp6_cksum =3D 0;  /* bytes 2-3  =
 */
> >       tcf_csum_ipv6_udp():   udph->check =3D 0;          /* bytes 6-7  =
 */
>
> > In tcf_csum_ipv6_udp() that store precedes the ul tests, so the plain U=
DP
> > arm performs it and only then returns on ul !=3D ipl - ihl.  It cannot =
do
> > the long read, but it does write at an offset nothing checked, and the
> > udph->len it compares is read from the same unchecked header.
>
> > Measured on 7.3.1 with a print added to tcf_csum_skb_nextlayer() for th=
e
> > purpose, driving one 49-byte packet (40 + 8 hop-by-hop + 1) through a
> > clsact csum action with TCA_CSUM_UPDATE_FLAG_TCP:
>
> >    ihl=3D48 jhl=3D20 hl=3D68 ntkoff=3D14 ipl=3D4294967282 skb_len=3D63 =
data_len=3D0
> >    headlen=3D63 hdr_end=3D82 oob=3D1
>
> > ipl is 0xFFFFFFF2, so ipl + ntkoff is 0 and pskb_may_pull() passes with=
out
> > pulling; ipl < hl is false because ipl is huge; and the 20-byte header =
the
> > function hands back ends 19 bytes past the 63 bytes of linear data.
> > data_len is 0, so there is no paged data for the store to land in.
>
> > These writes do not produce a KASAN report, which is why the harness th=
at
> > found the read above never reported them.  The overshoot is at most 17
> > bytes past the end of the linear data, rawv6_send_hdrinc() allocates
> > length + hlen + tlen + 15 so there are at least 15 spare bytes, and
> > __alloc_skb() puts skb_shared_info "exactly at the end of allocated zon=
e"
> > - inside the same object, immediately after skb->end.  The store theref=
ore
> > lands in the tailroom or in skb_shared_info, where no redzone is poison=
ed,
> > and corrupts shinfo silently instead of faulting.  With a one-byte TCP
> > header a 49-byte packet (40 + 8 hop-by-hop + 1) gives skb->len =3D 63 a=
t
> > clsact egress, exactly what the loop condition establishes, while
> > tcph->check is stored at offsets 78-79.
>
> > Three more paths take the same unbounded ipl.  tcf_csum_ipv6_tcp(),
> > tcf_csum_ipv6_icmp() and the ul =3D=3D 0 arm of tcf_csum_ipv6_udp() eac=
h do
>
> >       skb->csum =3D csum_partial(hdr, ipl - ihl, 0);
>
> > with only tcf_csum_skb_nextlayer() in front of them.  When ipl lies in
> > [2^32 - ntkoff, 2^32 - 1] the sum there wraps to a v in [0, ntkoff - 1]=
,
> > pskb_may_pull() succeeds and ipl < hl is false, so ipl - ihl arrives at
> > csum_partial()'s int len as the negative v - ntkoff - ihl.
>
> > Whether a negative length reads anything depends on the configuration,
> > and that is also why a KASAN fuzzer does not reach these three.  x86 ha=
s
> > two implementations of csum_partial() and the config chooses:
>
> >       arch/x86/Kconfig
> >               config GENERIC_CSUM
> >                       bool
> >                       default y if KMSAN || KASAN
>
> > With KASAN the kernel gets lib/checksum.c, whose do_csum() opens with
> > "if (len <=3D 0) goto out;" and reads nothing.  Without KASAN it gets
> > arch/x86/lib/csum-partial_64.c, which has no such test:
>
> >       if (likely(len >=3D 80)) { ... }  /* signed, false when negative =
*/
> >       if (len >=3D 40) { ... }          /* signed, false */
> >       if (len & 32) { ... }           /* bitwise, runs */
> >       if (len & 16) { ... }
> >       if (len & 8)  { ... }
> >       if (len & 7)  { ... }
>
> > The first two tests are signed comparisons and the last four are bitwis=
e,
> > so a negative length sums whatever its low six bits say, up to
> > 32+16+8+7 =3D 63 bytes from the transport header.  With the payload_len
> > 0xFFFFFFCA used above, a 16-byte hop-by-hop header (ihl =3D 56) and
> > ntkoff =3D 14, len is -70, whose low byte is 1011 1010, so the 32, 16, =
8
> > and 2 blocks run and 58 bytes are read past a 20-byte TCP header.  The
> > folded result is written into tcph->check or icmp6_cksum and transmitte=
d.
>
> > So "action csum tcp" and "action csum icmp" setups were exposed to a
> > bounded over-read of up to 63 bytes on kernels built without KASAN, whi=
le
> > the 65535-byte read reported below is the UDP-Lite case specifically.
>
> > With payload_len 0xFFFFFFCA, a UDPLITE header claiming 60000 bytes and =
a
> > 704-byte skb, KASAN reports:
>
> >    BUG: KASAN: slab-out-of-bounds in csum_partial+0x103/0x1f0
> > lib/checksum.c:119
> >    Read of size 4 at addr ffff8880259642c0 by task syz-executor/13111
> >     tcf_csum_ipv6_udp+0x19e/0x250 net/sched/act_csum.c
> >     tcf_csum_ipv6+0x63c/0x780 net/sched/act_csum.c:549
> >     tcf_csum_act+0x34d/0x480 net/sched/act_csum.c:601
> >     tcf_action_exec+0x109/0x390 net/sched/act_api.c:1161
> >     tcf_classify+0x13d/0x440 net/sched/cls_api.c:1875
> >     tc_run+0x31a/0x460 net/core/dev.c:4491
> >     __dev_queue_xmit+0x1a7e/0x2390 net/core/dev.c:4890
> >     ip6_output+0x280/0x400 net/ipv6/ip6_output.c:248
> >     rawv6_send_hdrinc+0xb90/0x1170 net/ipv6/raw.c:663
> >     rawv6_sendmsg+0x10d3/0x1260 net/ipv6/raw.c:908
> >    The buggy address belongs to the object at ffff888025964000
> >     which belongs to the cache skbuff_small_head of size 704
> >    The buggy address is located 0 bytes to the right of
> >     allocated 704-byte region [ffff888025964000, ffff8880259642c0)
>
> > The packet above is generated locally through a raw AF_INET6 socket wit=
h
> > IPV6_HDRINCL and leaves an Ethernet device, so skb_network_offset() is
> > non-zero and the sum wraps.  Installing the action needs CAP_NET_ADMIN =
in
> > the network namespace - reachable by an unprivileged user through a use=
r
> > namespace - but SENDING the packet that reaches it needs no privilege a=
t
> > all, and the sender need not be local.  A bridged IPv6 frame arrives at=
 tc
> > egress with skb_network_offset() equal to 14 as well:
>
> >       __netif_receive_skb_core()              /* skb_reset_network_head=
er() */
> >         -> bridge rx_handler -> forward
> >       br_dev_queue_push_xmit()                /* skb_push(skb, ETH_HLEN=
) */
> >         -> dev_queue_xmit() -> tc egress
> >         -> tcf_csum_act() -> tcf_csum_ipv6() -> tcf_csum_ipv6_hopopts()
>
> > Such a frame never passes ipv6_rcv() or its jumbo checks.  The only
> > bridge-side check of this option is br_validate_ipv6(), which calls
> > nf_ip6_check_hbh_len() and runs only when br_netfilter is loaded.
> > act_mirred redirecting ingress to egress pushes the MAC header back the
> > same way (skb_push_rcsum(skb_to_send, mac_len)), so ntkoff is mac_len a=
t
> > the target device's egress there too.
>
> > So on a bridge, a VM tap or a container veth whose port egress carries
> > "action csum", a remote host, guest or container with no privilege on t=
he
> > host can send a jumbo length of 0xFFFFFFCA and reach the UDP-Lite read,
> > the TCP/ICMP over-read, or the header writes above.  The folded checksu=
m
> > of the out-of-bounds bytes is written into the packet and transmitted.
>
> > Fix both ends.  tcf_csum_skb_nextlayer() now checks that the header it =
is
> > about to hand out is itself pullable, rather than inferring it from a
> > caller-supplied ipl that can wrap; that check cannot reject a valid
> > packet,
> > since ipl >=3D hl and ipl + ntkoff <=3D skb->len together give
> > hl + ntkoff <=3D skb->len.  With it, the same packet is refused before =
any
> > store: the print above does not appear and the action drops the skb, wh=
ile
> > ordinary traffic is unaffected.
>
> > And bound the length the way nf_ip6_check_hbh_len() already does for th=
e
> > same
> > option: a jumbogram carries payload_len 0 and more than IPV6_MAXPLEN
> > bytes, and the length it claims must be backed by the skb.  Once *pl is
> > bounded, ipl cannot exceed skb->len, the sum in
> > tcf_csum_skb_nextlayer() no longer wraps, and the UDPLITE comparison is=
 a
> > real bound again.  The bound is skb->len - skb_network_offset(skb), so =
it
> > holds for the bridged and redirected cases as well as the local one, an=
d
> > it closes the writes with the reads: with ipl + ntkoff back inside
> > skb->len, the pskb_may_pull() in tcf_csum_skb_nextlayer() is again what
> > establishes that the transport header is there before anything stores t=
o
> > it.  That subtraction cannot itself wrap, because hopopts is only reach=
ed
> > after the pskb_may_pull(skb, sizeof(*ip6h) + ntkoff) at the top of
> > tcf_csum_ipv6() has succeeded.
>
> > The [BUG] report for this, with the KASAN trace, the reproduction
> > conditions and the impact, went to the list as a separate mail and was =
not
> > threaded with v1.  Both are linked below: the report first, then v1 and
> > the
> > review of it.
>
> > Per Documentation/process/generated-content.rst: the out-of-bounds read
> > was found by an AI-driven fuzzing harness, developed
> > jointly by Kapil Vaswani and myself, which exercised the csum action
> > under KASAN on x86_64.  The root-cause analysis, this changelog and the
> > patch were written with the assistance of a large language model,
> > and reviewed by hand; the before/after testing below
> > the --- was run by us.  The analysis of the TCP, ICMP and ul =3D=3D 0 p=
aths
> > added in v2 came from addressing an AI-generated review of v1 on the li=
st;
> > the Kconfig and Makefile behaviour it rests on was checked against the
> > tree by hand.  The out-of-bounds writes and the bridged and redirected
> > sender paths described in this version came from addressing a further
> > AI-generated review of v2; skb_try_make_writable(), the loop condition,
> > the store ordering in tcf_csum_ipv6_udp(), br_dev_queue_push_xmit(),
> > br_validate_ipv6() and act_mirred's mac_len push were each read in the
> > tree to confirm them.  v3 adds the pskb_may_pull() check in
> > tcf_csum_skb_nextlayer() that the write analysis called for; the jumbo
> > bound
> > is unchanged from v2.  The before/after above was measured by us.
>
> > Link: https://lore.kernel.org/r/20261112075159.3552470-1-piyus@iiitd.ac=
.in
> > Link: https://lore.kernel.org/r/20261112075445.3555341-1-piyus@iiitd.ac=
.in
> > Fixes: eb4d40654505 ("net/sched: add ACT_CSUM action to update packets
> > checksums")
> > Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
> > Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
>
> Please reduce commit message size.
>
> > ---
> > v2: changelog only; the code change is unchanged.
>
> >      v1 said the handlers passing ipl - ihl were protected because
> >      csum_partial() takes an int.  That was true of the kernel it was
> >      tested on and not of a kernel without KASAN, which links a
> >      csum_partial() with no len <=3D 0 test.  v2 states the exposure of
> >      tcf_csum_ipv6_tcp(), tcf_csum_ipv6_icmp() and the ul =3D=3D 0 UDP-=
Lite
> >      arm, bounded at 63 bytes, and why the sanitiser hides it.
>
> >      Bounding *pl in tcf_csum_ipv6_hopopts() already closed all four
> >      paths in v1, so the diff is byte-for-byte the same.
>
> > Tested on 7.3.1 with KASAN, in a single-VM qemu rig, same .config and
> > same image before and after; only net/sched/act_csum.o and the relink
> > differ
> > (kernel build #2 unpatched, #3 patched):
>
> >                jumbo length  payload_len   before            after
> >    variant A   0xFFFFFFCA    16            KASAN, VM lost    ok, exit 0
> >    variant B   0xFFFFFFCA    0             KASAN, VM lost    ok, exit 0
> >    control     none (PadN)   16            not run           ok
>
> >    before, variant A: Read of size 4 at addr ffff888024cb6340, task 118=
51
> >    before, variant B: Read of size 4 at addr ffff88805fe8e9c0, task 955=
5
>
> > Both faulting runs reach csum_partial() through the trace above.  After
> > the
> > patch both programs run to completion with every setup step succeeding =
and
> > all four sendto() calls accepted, so the packets do travel the egress p=
ath
> > and the action simply refuses the length:
>
> >    ntkoff=3D14 pl=3D0xffffffca ipl=3D0xfffffff2 ipl+ntkoff=3D0x00000000=
 \
> >        ipl-ihl=3D0xffffffc2 ul=3D60000
>
> > The control is the same program with the jumbo option replaced by a Pad=
N
> > and
> > a UDP-Lite length of 8, which is inside the packet.  It was run on the
> > patched kernel only, since what it is there to show is that the patch d=
id
> > not break the path: the walker still accepts an ordinary hop-by-hop opt=
ion
> > and csum_partial() still runs over the 8 bytes the packet really has.
> > Only
> > an unbacked jumbo length is rejected.
>
> > Reproducer: not included here.  This bug was found with AI assistance,
> > which
> > Documentation/process/security-bugs.rst says to treat as public; the sa=
me
> > paragraph says not to post the reproducer publicly.  It is a short shel=
l
> > script plus a ~40-line C sender, tested, and available on request.
>
> > Conditions it needs: a clsact qdisc with a csum action carrying
> > TCA_CSUM_UPDATE_FLAG_UDPLITE, on an Ethernet-type device, with the pack=
et
> > locally generated so that skb_network_offset() is 14 and the sum in
> > tcf_csum_skb_nextlayer() can wrap.  CAP_NET_ADMIN in the network
> > namespace,
> > which CONFIG_USER_NS makes reachable by an unprivileged user.
>
> >   net/sched/act_csum.c | 25 +++++++++++++++++++++----
> >   1 file changed, 21 insertions(+), 4 deletions(-)
>
> > diff --git a/net/sched/act_csum.c b/net/sched/act_csum.c
> > index 5fff52a8ca90..eab8cdf6745b 100644
> > --- a/net/sched/act_csum.c
> > +++ b/net/sched/act_csum.c
> > @@ -138,7 +138,17 @@
> >       int ntkoff =3D skb_network_offset(skb);
> >       int hl =3D ihl + jhl;
>
> > +     /* Three distinct requirements, and each needs its own test.  ipl=
 is the
> > +      * extent the callers read to, so it has to be pullable; it has t=
o cover
> > +      * the jhl-byte header; and that header has to be pullable in its=
 own
> > +      * right, because ipl + ntkoff is an unsigned int plus an int and=
 a
> > +      * caller that has not bounded ipl can wrap it, after which the f=
irst
> > +      * test passes without pulling anything.  skb_try_make_writable()=
 does
> > +      * not stand in for that: it copies a cloned skb and ignores its =
length
> > +      * argument otherwise.
> > +      */
>
> Same for code comments
>
>      [severity: medium, confidence: high]
>      Checking !pskb_may_pull(skb, hl + ntkoff) does not actually protect
> against
>      an unbounded caller wrapping ipl + ntkoff: whenever skb->len >=3D hl=
 +
> ntkoff
>      (for example, a 70-byte UDP-Lite packet with hl =3D 56 and ntkoff =
=3D 14),
> both
>      pskb_may_pull() calls pass and tcf_csum_skb_nextlayer() still return=
s a
>      non-NULL pointer with the wrapped ipl, allowing csum_partial() to re=
ad
> out
>      of bounds. Conversely, when ipl + ntkoff cannot wrap, the second
>      pskb_may_pull() is redundant because ipl >=3D hl already implies
>      hl + ntkoff <=3D ipl + ntkoff <=3D skb_headlen(skb).
>
>      Instead of a second pskb_may_pull() and a 9-line comment, check the
>      arithmetic directly (also making hl unsigned int to match ihl/ipl/jh=
l):
>
>          int ntkoff =3D skb_network_offset(skb);
>          unsigned int hl, total;
>
>          if (ntkoff < 0 || check_add_overflow(ihl, jhl, &hl) ||
>              ipl < hl || check_add_overflow(ipl, (unsigned int)ntkoff,
> &total) ||
>              !pskb_may_pull(skb, total) ||
>              skb_try_make_writable(skb, hl + ntkoff))
>              return NULL;
>
> >       if (!pskb_may_pull(skb, ipl + ntkoff) || (ipl < hl) ||
> > +         !pskb_may_pull(skb, hl + ntkoff) ||
> >           skb_try_make_writable(skb, hl + ntkoff))
> >               return NULL;
>
> --
>
> pw-bot: cr
