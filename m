Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796418609;
	b=FI9jH1ResMcGOfaX7WJljc+cJpgHNyMCBXJ8fqm8+miILeLRT9l7r3S4FDm1iSHii8GH
	 XGV8E1Cuginb4dzmo2EjQLOG5LWqkP9G6j+A6DUBHhPoXc72UEjvukAILCZzKcdpe5Dwr
	 n4Q51HqVEKHI9JmGOudQn29GMd8Fl2NcsZJvbFhDGNpBI5PGzN8kwJ+vSCENJ8PH+c25T
	 PYcxaVwe20WJJ2ttFQCmAir07TQCPxGOOeRkEgn6jReBPubxqSIzVwNrLu1ZLOsK/WFC6
	 2FhE0QP2kHHw0kTeELmnQZ4FPKu3DZFjelexuasY2Iec1gFr4dcKwB/Q2vDvhiEgKLw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796418609;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=DRL1WIXsTEoByAIyjnIU//AhXyK9Afsn4IoPeIzCwEg=;
	b=OXPg7OmlLnnC9WLxfIQVWnFXVUyyCZ1A+OTlCKVvQ2Zn/uorteFBdvaXeqlGo9aF34aJ
	 7eJtV8CKx2e74rcAxiew4OnNEyvhMFZxSZBLsK8UCsGcqHUoGMut5qkGiiygbagz82jQo
	 OkqiWe2pKM7MFlL1oxqoxg4vV70bn2+dMaAk0foPIzwVNa0zffdftQaBgDkMqwjTDXQP3
	 kCO3tVr/2upnWW8265kut7XjRvGa+TryHA8oaKOrQqb2JRRspkUHqhNWWpB8mPn2kNRqq
	 IaUOn8fTwDPBxIRHVyz6dMHpgITSVR/Qv1uqX/60bPlT3XP6NPUZjtGxuf2m7tgzP2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=C3kTZLbw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA113606A32C
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 21:10:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA113606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=C3kTZLbw
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b869ea8224so3013a12.0
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 13:10:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796418607; cv=none;
        d=google.com; s=arc-20260327;
        b=RObmQ0GRk10JMFPxUkYovVkzFMyxbRswEQOTPMu7Nj6ZoTh4nQZsVwQztL4HUQPSY2
         Cyt0dDUGTKpswELJHjUDZ0tffl5Mv5742vB4S33c+udyjAmcubBxzjJaWGIKtPG428lF
         tsgfb/14VTicQ4KTwSpOSsYxAhnXWCFijQjkb5yS+YhalUhQ5s3ifrZG0TX51/YhdWuF
         jfeIsQlb+ouuGCz69VEg0yHcZBlUFaRIEkkTGcwGxpSx6pz6FIKD+Tn4nJDQmNcImliq
         B2m7Lf4F2sMn3eM6yWA0i0wkQnx5uWncyRGGTAqlNXXZ/6VCut5JqJ6Nv9vrol3kDKHY
         M6UQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=DRL1WIXsTEoByAIyjnIU//AhXyK9Afsn4IoPeIzCwEg=;
        fh=ONmWYknY1aBbP1TQDqcovL6iEWWPSz0C5wro8F97Ouw=;
        b=sjbPkZL/TDKaAVRMHtI/fz85byOXJRLYsz8AoNnPgfFpfcPWIa+B1kDGFaxeXiJ+HN
         wSRQF2UyTE8/XFoDKqe5Yj7xiSwEUm2CuWzO9KV+iG6qxpwarsXHUQ3qtRr8ardaG+nF
         efag5zYd4bT4NA1dxUMfNEZCwupXh6YjDw+cfnTfdTKQ+YwGOZcTheuR5LM1mZbR5FqA
         0l95gMovETATOBWix/ZB1oHdLL+mxeKe/5wFuKDfi8Vr+gTQbatjZGLY5O6+inXCUuYV
         FjpGNmx3dECuBSSNE8xlxRcuncfwEjFsuuopXjLjnuASL9wKki1FsYfaM1MlN/A3umLy
         pz+w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796418607; x=1797023407; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DRL1WIXsTEoByAIyjnIU//AhXyK9Afsn4IoPeIzCwEg=;
        b=C3kTZLbwYwaG9XKcrA5BWtrmN8MvwUfcLlZgO2h2oeY/OqvkB4Fhpyve7zvIdHigNm
         SY8ObNrlxlpgq67IAt1IzeqSe2/c7fQSb8Ci5kftRdtFjfILlQtbFu3IgC9wfUban2ee
         tm4Iej/ME/hQOSUOcsrRoSyO76oTzAgWnsIMVzhrDctxpSIs6XVkEERSV0yPGU3fA+wd
         JlwQotY37LMvEXM9LxzU2hz4aU1anTxgmeQX8OZFvJUD0TfeEtdKVaQ8LJB7ZdMZRPd4
         Fp6Z/eHKs9dRKnHNks0YvDUbtkyCtjzdU7ZEQePcmQ10cuo5PHZstf13ZPh5XQSIL5nq
         AJIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796418607; x=1797023407;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DRL1WIXsTEoByAIyjnIU//AhXyK9Afsn4IoPeIzCwEg=;
        b=c6RYuhkuU36FURLtsqi8Dd62nvYxx7SHxUdVVZ8rysBqGxc4YYuGVNiZMM1NV7/Djm
         YMyMRWYcMCGNBR61dSNNNZXrbjdgKgMayJG7XX0E3ugnMlVnfNpuHo1e6C4Y7I+b2vEn
         vE723D9pX7Rzc9TZQXH8LtqpmN2+HscrYR+t3hzGVnO9gSd+Q+dUls1DX3Q/pjLFAU/d
         iLpgHRomSTxHArmJZL5kEvinr9L2Vic0rn5TJ3zqEGQQzDb9ll5EFe5q2zzF6G88ft3Q
         DvqmzP9e406tjt2fmDmhjrjee/KLyLCwg/y3W5I+D1h/BDwBnOOSh48wZBQzh0p+zdWE
         3gEg==
X-Gm-Message-State: AB4q+uHI44v1Ad5LQD9RMT39aSOYdOU/+56EXAL/rs8zKS5anV5rVnAx
	JuRvLZADi6Tq8jJUhyA1eCrtspXG7ZjjEX6rUCGPMbIRWXDDCVNEyxgFK0k7ZJ1w9d6dkQC+nXJ
	Vp6nUodylA39T9ZFWQVb2djyS5qUdR9oebMh0jobu
X-Gm-Gg: AZFdTZcamEStzrzUDnR2qUsHMby43BEWHn/FwbCesAthiBIhQrTMfzabDONjdBgEcm1
	cq7a17QTf/vnDcLmuxHIwbv4wIi/n0hFuFD+RSYqMVp2dxg6nHxwmcy5B7rAYcvTDrscYRXvW8e
	SJrq2l8sqjQAaUl5iIxTQNKBEtDsrXH6LL0vhfbVtISfoTa2PxXvjrLu4wBbmdxn0Ws43LQV89n
	LnRMY1wbPtmQILMFKMPKVWIXk1UPvjSeE4LKDbUx7cblNFGtBsRe4mkE3M9ERqiyQrTtZTTqkqM
	qc9IJHjejqetZEAOTU4rAReldfHHl5myo8Z0X9bmxuvgye2cNOgRHebNHdZHbKKsgYi+qUi8Jip
	R4RUDvLqC5Q2ARDN0/Etw0tO7X9yvu/95hvZV2wMY/ky66hFgJVb6ynB5YWE=
X-Received: by 2002:a05:6402:210e:b0:6bc:c231:f8e3 with SMTP id
 4fb4d7f45d1cf-6bcde165038mr1267a12.24.1796418606590; Fri, 04 Dec 2026
 13:10:06 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796329894.git.tavip@google.com> <26a527b0c0dc802b38a8a25081a101b4e3263841.1796329894.git.tavip@google.com>
 <CAHS8izPw=qOtHNvWQAA=2KwmaB97y4VmKhcMmyrr_3-hCA9=4A@mail.gmail.com>
In-Reply-To: <CAHS8izPw=qOtHNvWQAA=2KwmaB97y4VmKhcMmyrr_3-hCA9=4A@mail.gmail.com>
From: Octavian Purdila <tavip@google.com>
Date: Fri, 4 Dec 2026 13:09:54 -0800
X-Gm-Features: Aa3M54rgyEfJWDdhbOHKKLAbQ_BWk4zSEeLMZidH9I9uiYer-sA-6fmW9D7lAik
Message-ID: <CAGWr4cQEwWaskvQ2CPut2ySwJAeu5DrearaTR1UKdZN1qAruiQ@mail.gmail.com>
Subject: Re: [PATCH net 03/10] inet: frag: reject fragments with mixed
 readability in reassembly
To: Mina Almasry <almasrymina@google.com>
Cc: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, Neal Cardwell <ncardwell@google.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
	John Fastabend <john.fastabend@gmail.com>, Jakub Sitnicki <jakub@cloudflare.com>, 
	Jiayuan Chen <jiayuan.chen@linux.dev>, Sabrina Dubroca <sd@queasysnail.net>, 
	Shuah Khan <shuah@kernel.org>, Stanislav Fomichev <sdf@fomichev.me>, Kaiyuan Zhang <kaiyuanz@google.com>, 
	Ilias Apalodimas <ilias.apalodimas@linaro.org>, Jesper Dangaard Brouer <hawk@kernel.org>, 
	Herbert Xu <herbert@gondor.apana.org.au>, Edward Cree <ecree.xilinx@gmail.com>, 
	bpf@vger.kernel.org, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 10:38=E2=80=AFAM Mina Almasry <almasrymina@google.co=
m> wrote:
>
> On Thu, Dec 3, 2026 at 1:09=E2=80=AFPM Octavian Purdila <tavip@google.com=
> wrote:
> >
> > A reassembled skb keeps the head fragment's unreadable bit while chaini=
ng
> > subsequent fragments onto frag_list. Upper-layer socket receive paths
> > dispatch based on skb_frags_readable() of the head skb (for example,
> > tcp_recvmsg_locked() routes to skb_copy_datagram_msg() vs.
> > tcp_recvmsg_dmabuf()), and require uniform readability across all
> > frag_list entries. Mixing readable and unreadable fragments in the same
> > reassembly queue (for example, when fragments split across a devmem que=
ue
> > and a normal queue, or when a size-threshold spill places only larger
> > fragments in unreadable netmem) produces a mixed-readability reassemble=
d
> > skb that fails on delivery with -EFAULT or -ENODEV.
> >
> > Reject a fragment in inet_frag_queue_insert() when its readability
> > differs from the fragments already in the queue, mirroring
> > IPFRAG_MIXED_SECPATH, while continuing to allow uniformly unreadable
> > fragments to reassemble. Also propagate head->unreadable to the wrapper
> > skb allocated by inet_frag_reasm_prepare() when the first fragment
> > already carries a frag_list.
> >
> > This issue was found by code inspection while developing per-socket
> > devmem RX and reproduced and verified with the accompanying net_test
> > KUnit tests.
> >
> > Fixes: 65249feb6b3d ("net: add support for skbs with unreadable frags")
> > Assisted-by: LLM
> > Signed-off-by: Octavian Purdila <tavip@google.com>
> > ---
> >  include/net/inet_frag.h  |  1 +
> >  net/ipv4/inet_fragment.c | 13 ++++++++++---
> >  2 files changed, 11 insertions(+), 3 deletions(-)
> >
> > diff --git a/include/net/inet_frag.h b/include/net/inet_frag.h
> > index c1fb419a9cf03..668cb042b36b3 100644
> > --- a/include/net/inet_frag.h
> > +++ b/include/net/inet_frag.h
> > @@ -175,6 +175,7 @@ extern const u8 ip_frag_ecn_table[16];
> >  #define IPFRAG_OVERLAP 2
> >  #define IPFRAG_MIXED_SECPATH   3
> >  #define IPFRAG_TOOBIG  4
> > +#define IPFRAG_MIXED_READABILITY       5
> >
> >  /* Max sum of the truesize of fragments in a queue. This keeps the sum=
s
> >   * done in inet_frag_reasm_prepare() and inet_frag_reasm_finish() well
> > diff --git a/net/ipv4/inet_fragment.c b/net/ipv4/inet_fragment.c
> > index f330d0a398233..caf07cf1a411c 100644
> > --- a/net/ipv4/inet_fragment.c
> > +++ b/net/ipv4/inet_fragment.c
> > @@ -444,9 +444,15 @@ int inet_frag_queue_insert(struct inet_frag_queue =
*q, struct sk_buff *skb,
> >  {
> >         struct sk_buff *last =3D q->fragments_tail;
> >
> > -       /* The reassembled skb keeps the first fragment's secpath. */
> > -       if (last && !secpath_equal(last, skb))
> > -               return IPFRAG_MIXED_SECPATH;
> > +       /* The reassembled skb keeps the first fragment's secpath and
> > +        * readability state.
> > +        */
> > +       if (last) {
> > +               if (!secpath_equal(last, skb))
> > +                       return IPFRAG_MIXED_SECPATH;
> > +               if (skb_frags_readable(last) !=3D skb_frags_readable(sk=
b))
> > +                       return IPFRAG_MIXED_READABILITY;
> > +       }
> >
>
> I think this regresses io_uring zcrx for fragmented TCP datagrams?
> Unlike tcp_recvmsg_locked() / tcp_recvmsg_dmabuf(), io_zcrx_recv_skb()
> -> io_zcrx_recv_frag() actually handles readability per-frag (it falls
> back to io_zcrx_copy_frag() when !skb_frag_is_net_iov(frag)) and walks
> frag_list recursively. I don't think we want to regress that.
>

I hadn't considered io_zcrx_recv_frag() handling per-frag readability
across frag_list, thanks for pointing this out.

The underlying issue on a readable head + unreadable frag_list entry
is that head->unreadable stays 0, so __pskb_pull_tail() skips its
!skb_frags_readable(skb) check and hits BUG_ON(skb_copy_bits()).

If we instead propagate head->unreadable |=3D skb->unreadable in
inet_frag_reasm_finish() and clone->unreadable =3D head->unreadable in
inet_frag_reasm_prepare() plus guarding
skb_frag_is_net_iov(&shinfo->frags[0]) in
validate_xmit_unreadable_skb(), io_zcrx_recv_skb() continues to handle
mixed frag_list datagrams per-frag while preventing the BUG_ON().

What do you think?



> --
> Thanks,
> Mina
