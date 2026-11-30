Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796064715;
	b=AhwaN8uqstFSGIBe7AOi64nzCXaIAXVfXXVBp3za5IuI/lrvBulTQsJfl1wtGwHb22m+
	 Wg1D6RwlCr64hFdJi1e9vfNC4V5yIJUU2DWaQzm4K59q+5v9lxA7/trr85xB0dM1LF632
	 k83CFNjg2A6M/d5i+pWoYM6D2xT2Iu5Bd0+0mx54wlO7r7SstGzNLTfK3pLfGCjaPw4bn
	 iLgwMxyHJ9ZUVikNiA6WHmmXzapesviLKGK5OY1jzOeYQlxF0AAKCjzOLwI1pP8byYKN+
	 lurLNEYOCwng1RZtaHrPozvhqDsJBjTU20dZbsa7g78HHJxelu4jWHM0ta59oXeCuFA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796064715;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:
	 In-Reply-To:References:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=tbSdA926BoYMH5hg1LKW/f2UvhWoxMykfASbbrVAv7Y=;
	b=sq7QLyUosIO90lBrWMTVG/iIqT8vs6W/xk6hMz+TvYwQ3kcBsMtAmyXavdkYDh6S0Gfa
	 xtFhoQ1bBlXf5RbNFch/Mup+RIynT0I0szso2kFuwc/ZRYEM77B5U90/kxHOv31clp8Yv
	 YrkKmKWgF4cyEJmCSDYcN9ZOxgCeDMMVBBQlHUdDNGcmmOga8YXP95XW2thGpoys/ro4t
	 gPIrdGxrXRIyfU6/wi+5NO1SPTguBbsiKIRc0upPo9RDFM3W/KvwBnSESe6N5sJkA9PAU
	 /IEGvSGxzfo0Q3sjPwJx+Tb0AW6YrTHSflLXlq/Qnr0dz6psZgvR7B0o89gBNBdQL0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=certik.com;
	spf=pass smtp.mailfrom=certik.com;
	dkim=pass header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=aKO8oS3w;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81A28606A31C
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 18:51:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81A28606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=certik.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=certik.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=aKO8oS3w
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b4f4095a7aso95853167b3.0
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 10:51:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796064714; cv=none;
        d=google.com; s=arc-20260327;
        b=TcmPfZhK0obZxRwQlV0D4e6f00my5t7p68OxJzJMBeoLWX8t5Lh7arh3V27QlAjx5j
         LVYl4WbbmVzS3iclMpWKlxSrCIS1ij7p+vklXPeyXeqI0giczDOAIPQnHi7T6P0V6y4f
         I5j6CXi48jTaQ2kIEKl95NR1d9JKAd/LO/fJMlo6TV9EjwowV6Pdob4UBRADufMLcc3W
         Amq4lF9q3Dtn9/l3XT6+hVfH2rd/G8LoS7sxj1ceZBOUwgcAAmrwcKJ8nSW3a4dcfX6y
         7X+QbJxF4NbUc8WUk4xrsNFiJ/esiLrDtEn4IOY7NIMQxwGR1hP4bIChRfF4yRZNmTmu
         6Edg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=tbSdA926BoYMH5hg1LKW/f2UvhWoxMykfASbbrVAv7Y=;
        fh=iItBB4lZBy7FFCtkWc3RLorAa4gszHOfO/+/bJNI4rI=;
        b=CrC2yjK7u5wLMseW8RdF3kZoIt8SQS3D34ZyD33zyjBgrwHECtWfdHa/uhn2PfXFn6
         HIz8120woRzYKeOdeH7/7A5hfNq6/30Ziluvdxh+42AbjwUGkJJCXGlcpVdb7r0HugOc
         fw3lNEtx74HHePaX4MURj2Udm0ljrzGUL7XF54NHn91sQHAzM7BV35r17Lrzh+wq1T2d
         fsauHt6+jTwrvsZYhCJGL3ZKr2hrS/2dkuew23L6SnvqWaZsXXfsxvjrRAMO2byFF+fi
         2hrFBc2lGHjF3jmzpdcdiKxRHeXwa+J6UHrhSoRPVKrgOIP4o8prDqnffVh75eOaY7bI
         VyOg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=certik.com; s=google; t=1796064714; x=1796669514; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tbSdA926BoYMH5hg1LKW/f2UvhWoxMykfASbbrVAv7Y=;
        b=aKO8oS3wOardjthqmzfbtdmZKwWFd9TjZaV1Q5/c+LdM8ixZoJcpX7RxEOgX9o7W8l
         DNmFw7zdrMQdI55eQRqLEGsmtH3I0QQ/sl8U6KmICwQg+/Liih/VQ51WecBlSGtrbgEr
         KXZpXLvmcd0lJ1G7U3+h1xxpO4a8sQ0fSdW3w=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796064714; x=1796669514;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tbSdA926BoYMH5hg1LKW/f2UvhWoxMykfASbbrVAv7Y=;
        b=YIbFFhLPwMQAXAenSGE+qnCVJRQ3dKd/H4f3TUiAfVGbttXfGG8WxwqoMagG0xXQ5M
         +1wR3/GXUyeTBLViKN01TKN1pEmrRkNK0Lu82CS2gq15pgS3Iy/YSl5pUyniykO5+vwS
         fZK/cPxOTDw+X6XNU+niTUD3wZy7tahmdY0hqxd7UvdteW6JqXGmbDHvEF3Wd4tkXl1Z
         1T/YhtHlpM3hFvzM41MYvcOd1MGgGNlBxH6HveNwRP8GklLWmy/za2aEOe7Z5op6nIg5
         5JzFJjRNm3DAfVG5l9CyT6XgAzpvR+CIKO3t6OZCPu68FDF8pC3dGCvsfPpwoliIBbO3
         AxKA==
X-Gm-Message-State: APuU4Z/jCcQfuy5o6coQ/CbTdD3yRCE8EMZYEHaKxBVt2PDSCrRKF0oc
	qjKu+KDnBem107PIE0bBbnGx2JDIfC/2hbUPXuLOWLxtfnhNAFPivhblE0JQZxcTZcNIMNeQJjm
	yTO0Foo4D5S2++Fdrb4rLEz2m9axI842qi+qkiDvr/A==
X-Gm-Gg: AZFdTZef5A85rZ3Vi0J3aD24nAIzKm5aiHEU6QlP8VQp4iJ92R/ywBGMXih84kfMij2
	aEmGttKXura0nHgLI4vQzVDxfPNm3cHeMWtFrj0SOHeS+IfehyLi+T6YnYV/0oMs1sMa+6vJca8
	aZ4EvRX4VdtJPO8sLsyYTh/507hHYQi0bbjJODoM4m0kK22rw8j5UNkkgHz8lEiKmVLuETiaAYD
	Mof1XnTmp9YsJKzPvRMzYHg2RNPlxbv4wtNBRi7IYjVyWOA4w9X8VISbhmmbDMJYFb5qPCfsH91
	G/3mBunEgGTX2Cb1+tj0ZLfn1vKDQmXGNnDkXKDhVVbrpML6t6vZRz1czymyLbieFwwF4Ap8s//
	xVfbGra8AtZ2xa0P++orcJVNm1/MY3L8BHpZ225p+GllJB0AAJqeozblp1+Vm1SaOOw1zS2Vh5X
	A5eZ5UdvWHHSjD0qSxRyB0BEgIkLSxejgceKYDBREHFYdRkRxQojepWyCpspHfkolnkn5f6M/cN
	ElfT0PEPPHAu4URjHV4ovl7O4WIC/Yr1TiQ
X-Received: by 2002:a05:690e:1386:b0:67d:c05f:a36e with SMTP id
 956f58d0204a3-67df43f5faamr17677367d50.17.1796064714529; Mon, 30 Nov 2026
 10:51:54 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 30 Nov 2026 10:51:54 -0800
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <aw1icK1OSpeezog9@krikkit>
References: <20261127-ktls-recwait-v1-1-81155599e61e@certik.com> <aw1icK1OSpeezog9@krikkit>
From: Dickson Wu <dickson.wu@certik.com>
Date: Mon, 30 Nov 2026 10:51:54 -0800
X-Gm-Features: Aa3M54ogOK1qXghxiSr4on0MlEe1hB9b05R6iDzxA9bS1VqE4gksA6Os2maIvjg
Message-ID: <CAFaZ9eqGWh6wPz9k1fvM+wR3RuQMW5JBn2WtYJiewUB-y+-Jhg@mail.gmail.com>
Subject: Re: [PATCH net] tls: avoid recursion in tls_rx_rec_wait()
To: Sabrina Dubroca <sd@queasysnail.net>
Cc: netdev@vger.kernel.org, John Fastabend <john.fastabend@gmail.com>, 
	Jakub Kicinski <kuba@kernel.org>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Mon, Nov 30, 2026 at 11:48 AM, Sabrina Dubroca wrote:
> I'm not clear on what "address-taken" means and why it makes a
> difference to the compiler in deciding tail call vs real call.
> (not sure yet if it's worth adding to the commit message)

The wait entry from DEFINE_WAIT_FUNC() lives in this frame, and its
address is handed to add_wait_queue() and sk_wait_event(). Once a
local's address has escaped like that, the compiler can't prove the
callee won't reach it, so it won't reuse the frame for a sibling call.
I'll reword that part in v2 so it doesn't lean on the jargon.

> In https://lore.kernel.org/netdev/20250812062825.391c030c@kernel.org/
> Jakub said "both clang and gcc get it right", I wonder what
> changed. Or is it just old versions being a bit dumb?

I don't know what Jakub built with. I checked GCC 13.3 and Clang 18.1
on mainline 9437ee8b6cf6, x86_64 defconfig with and without KASAN plus
a distro config: all six objects keep a real call to tls_rx_rec_wait()
at the retry, 128 to 288 bytes of stack per level. The function looked
the same in 6db015fc4b5d, wait entry included, so I don't think the
code changed under it. I haven't tried newer compilers yet. I'll check
GCC 14/15 and Clang 19/20 before v2 and include what I find.

> Or we should disallow this for all ULPs? I think they're all going to
> get confused by their data being stolen.

That would close it at the source, and I'm happy to look at it. I'd
still keep the loop, though: 6db015fc4b5d also mentions a reader that
entered before the ULP was installed, and the retry shouldn't cost
stack whichever way the data went.

> nit: reverse xmas tree

Will fix in v2.

Thanks,
Dickson

On Mon, 30 Nov 2026 12:48:00 +0100, Sabrina Dubroca <sd@queasysnail.net> wrote:
> I don't think you need to bother security@kernel.org since you sent
> this publicly. Dropped the cc.
>
> 2026-11-27, 14:01:16 +0000, Dickson Wu via B4 Relay wrote:
> > From: Dickson Wu <dickson.wu@certik.com>
> >
> > When a ready record disappears from the TCP receive queue while the
> > socket lock is released, tls_strp_msg_load() returns false and
> > tls_rx_rec_wait() retries by calling itself.
> >
> > The self-call was expected to become a loop, but the wait entry is
> > address-taken and live across the call, so the compiler keeps a real
>
> I'm not clear on what "address-taken" means and why it makes a
> difference to the compiler in deciding tail call vs real call.
> (not sure yet if it's worth adding to the commit message)
>
> > call. GCC 13.3 and Clang 18.1 both do this on x86_64 defconfig and on a
>
> In https://lore.kernel.org/netdev/20250812062825.391c030c@kernel.org/
> Jakub said "both clang and gcc get it right", I wonder what
> changed. Or is it just old versions being a bit dumb?
>
> > distro config, with and without KASAN, costing 128 to 288 bytes of
> > stack per retry. A local user can keep draining the queue with
> > TCP_ZEROCOPY_RECEIVE while a reader waits and overflow the kernel
>
> Or we should disallow this for all ULPs? I think they're all going to
> get confused by their data being stolen.
>
>
> [...]
> > diff --git a/net/tls/tls_sw.c b/net/tls/tls_sw.c
> > index 226e0f176fdc..363aae36ac69 100644
> > --- a/net/tls/tls_sw.c
> > +++ b/net/tls/tls_sw.c
> > @@ -1104,9 +1104,11 @@ tls_rx_rec_wait(struct sock *sk, bool nonblock, bool released, bool has_copied)
> >  	struct tls_context *tls_ctx = tls_get_ctx(sk);
> >  	struct tls_sw_context_rx *ctx = tls_sw_ctx_rx(tls_ctx);
> >  	DEFINE_WAIT_FUNC(wait, woken_wake_function);
> > -	int ret = 0;
> > +	int ret;
> >  	long timeo;
>
> nit: reverse xmas tree
> https://docs.kernel.org/process/maintainer-netdev.html
>
> >
> > +retry:
> > +	ret = 0;
> >  	/* a rekey is pending, let userspace deal with it */
> >  	if (unlikely(ctx->key_update_pending))
> >  		return -EKEYEXPIRED;
>
> --
> Sabrina
