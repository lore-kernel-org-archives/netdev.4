Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796660523;
	b=SAI4phwQ1brJXp8rLmMfdZGknr/unn0tj4AdRti+Ud3zHNR2O7BHD8RCtjYYSxnxx66q
	 vUaDi+05dMuY9sJo7KYkvmyi9vrAbiQVbJCQOAZb+JMYjTKy0P/TvAks3S+Goyxv8DL6k
	 XMzI0UvzL/lfMTd5yrYmJrLqop2ZerHnf40J4S/4Khg4t2G/DzTPSqLOfOGk4rgHJB1cf
	 9W+KTamNwJGjHpME/o07XwjDEURptLmh4yEAJ8Hk2MxOoKZEybVgfDU92Bd6rXu9ULcKI
	 D4MpXMG5V4Azs1Fm8B6F0WH929W7UK5m3mLhiSp3WK7PJvMyYM5AGeTXmdcwLMlIIrw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=oF20fAlugKwt9W15bwZXmUC8prQUgpAdDOrHyb0d8MU=;
	b=a5ia4UpEB2+8wPserD0VAOoNpI1mCPeqMipmL+qj/pDtyZBZYovGmwcOu4beo9Fs8glP
	 Xnlpd2ynFn5teOz50V2rdAtGAadaiFW7tSd2fUrV73dADzSM9rl2PNM2aNat9A9YU31gD
	 BpM8PkdLBzL5r9XWSwYaGdevYCZ8pQFG+RIprvNFfIldSQq6tBiK255fGiuFaTAMydEOh
	 nQGry2S7nFK1pUdfPdR6jNYkNeijVMJFxhX8hvsgtNlIUDQXkPB/owDqkZUTmelSp/aUA
	 gdJ+FFFyACXTfYmAIM1YB7I019rvR2kO3WCPutfbB4YwSgTTAha6jgdd+5pFwFlqTpA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CFIDShwA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FCCA606A31F
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 16:22:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FCCA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CFIDShwA
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3ae1da332bcso1856453a91.2
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 08:22:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796660523; cv=none;
        d=google.com; s=arc-20260327;
        b=jYDCDadT4l8lD+lcZanijT0A86lzZPh2rsOcnhnkJPNNn1nQ7DwAmyiytaS0g/X+eh
         pxkun/BfLBJ3vnNtOI24U6ahbz9txeOh+eQ5QprNybsrcnWweJYZcvH3JFsuwMf2frdF
         qJU1T7jxhryCEYkX1JuxY3rmuJnRG6VeRdyHpu/uyD4onFBfgNtZrQ98Z6E4Ug0Y0Y1q
         XWf0Z/iRNADhhQnsCl/gSNNkAtZTlzfmvp/c/1TDY+sspNKSxzs2w7JjyhIBvoKBWyA0
         USBS0S5WK1u7rgYmemHiWxN1X9zwSrT/gXgXUJFlvuSlimjs2/uRyBa42AWhSdKEiEk5
         CewQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=oF20fAlugKwt9W15bwZXmUC8prQUgpAdDOrHyb0d8MU=;
        fh=KV3ltiTOi71m5sRbf1elsW+3mBJ4qfgzmqfylgSIjJo=;
        b=OklpvP5zZpx/3LdNyVPabFam07LceF5/bJGd6r7h7+75AO9YAYywi5nWr8Fyki/vn3
         xbjwPGumZ+k2/WfdCl/zl0yHKCUbBTeoAzQ2S3DKadaqyFKJeCkkOMKniAjqfPCDF7+v
         YLVv7IQizUILU/PGxSQgyZwOd8xFCuchY89KVtCZy4ZoS4LDJaRdq+L0mjEA93xSIN1U
         iFF0r+vKZ7N08nWdyvzH/QST6i56yVzEyzuPWxxXyasUbbfqW2O4Uv6TvH10YbhwqdNa
         14XAZYwUkeunRZg+SXBvIIqweq++2KIUbZL8L4nUyE/uPe//4tStFwq+SvlBa147T4WG
         Vgow==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796660523; x=1797265323; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oF20fAlugKwt9W15bwZXmUC8prQUgpAdDOrHyb0d8MU=;
        b=CFIDShwACm3khlKca74093DjAX66aS0SNOwPhthfx9QbvQy43SxA4bXEpZTz/Vst2C
         uqd8wSMBKTfl4O8c6iB+uSNGghpxPn5kiio0u5+T+kdvZRqZXkIHuSkFnT8k5pVRsf5l
         F6J++Ap1LPlk5Gn7sHEG7lMI83zqBPD/JFKOVFfcFsgt+M0Y2cg09WiXbWO1B4iC1zqG
         ifItmNPMzKBf6hjBa0woaXxq7KY+rQM3Gimg5KpjfVBwkzEGUoYT+0M78hThxgDjW4NP
         gQ6vf4l2AKGilniighYCHvy3pdci4sDwKYcDglMav7mJ/pA0ku6nCVMpsKPgfzbA5Mu5
         NDKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796660523; x=1797265323;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oF20fAlugKwt9W15bwZXmUC8prQUgpAdDOrHyb0d8MU=;
        b=Jt5bXTjOD4vfSa6wN9ld+iV80XTVAzqGmYj3TFaj68P0xEU8OZ1JaTyNsfeZQxHToj
         q2B0DElNLc4j8DvdU6TmYafETf4TzTlykUQgIIN1RsY/onWGG0TPWT8vXVxOTlaLZTQJ
         js5t1KcKrh4B2IdeFZuMe/V0KrkdzWhXCju+TNvCnyCoGxULVPJwBc1DuhW2gpvLWdCt
         gQw5DQJpuqoCj0LrzeCou620ylnzagRJorxhBGYi/0LQCw+uTpLWH1JMcCuH75/2k+eK
         1mLOjZh+t3IKlkOmK2FJHgj8dE6Kstmp7S5NAFlWMvwro6TQ5p4kwYkBOgeVgLUz1kiT
         ky3g==
X-Forwarded-Encrypted: i=1; AL+hErE8vWIeDgIgtPleCz5qtfJcYMKKyS5ppSmJAKacGnr87DQfjNgeexJmF8Pf1w+GY2W2pOTZfs4=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0iQbQ+i56l+vAe5cWhLedoEiIOhOk02B+QRINsja0geBbmZQl
	1YGVk5P22yw14Lk/mYM/j2jUIrM/wlJttj2qaWrQzgwG1PyYFELWEUd1W4/diODgg7wBRgy30HE
	XRSmH+cbTswkrhL0fqvszh/M3VpoIDUA=
X-Gm-Gg: AZFdTZfDnVnGIIoZl2qySbps9CTzNbkc67TR/3N0/PPdGrH052T5bD8TpRv9Ioxgnyx
	3JAGJX6+tdOwey1Gm+2Ul4fDzIn4qhQuFRBgUKMjOG1Qw7EWjQKhE1HJtBpKOhjfDVhziTfl57J
	8iToyuWhKIwRv70On+EGfE3basbcFhTQscpmRAgM6pQ7JudhtGS0Rb+LZHnVlupCyT+LW/MrHFX
	ajA3wx1sMkHh8deiG3+z5ccuY/E5L1T2dx/gvikCYm8eOOc8v/WgaEbFGCTQcyqj9/kizxBNFBJ
	VWcktg01M2S/fhCE7G514x7dX4aOLlwK/NI8BdQSmYiz+FpxloKYtbt/qUGauPrGVrGtx7XNjlK
	Jx9BedS7/r4OuUHu5gUP3vUypL5Qb1qhCQukN9ZzCIN1CQ9X0QC+6+xKizx2XnaYhRJc=
X-Received: by 2002:a17:90b:5910:b0:3b5:32db:12d with SMTP id
 98e67ed59e1d1-3b5e0658b8dmr10257892a91.16.1796660522745; Mon, 07 Dec 2026
 08:22:02 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204-veth-napi-rt-v1-1-02b900f75067@gmail.com>
 <20261204092007.CKM9zFQP@linutronix.de> <CAJuRqcAyCDyxi3ijhPvpJQth85BnEzD7PWRcnOtV5FRcxp3L1A@mail.gmail.com>
 <20261207093623.1JEfL_Wn@linutronix.de> <CAJuRqcBR=HpZ+ExWe485JFzuXMU=XzY2raPZEO6hS-HC8J9aDQ@mail.gmail.com>
 <20261207154820.nKzjBDHm@linutronix.de>
In-Reply-To: <20261207154820.nKzjBDHm@linutronix.de>
From: Florent Carli <fcarli@gmail.com>
Date: Mon, 7 Dec 2026 17:21:51 +0100
X-Gm-Features: Aa3M54rr2rcG8k6jBpq3kxmEN-JI8o508jgfcum3niSTYZOgPwkMZlgGO0nJyMw
Message-ID: <CAJuRqcBBt_ovc_BWZUzK0haW3KCHf7+4BvEbD0C-AdqcQRs-4g@mail.gmail.com>
Subject: Re: [PATCH net] veth: disable preemption between the NAPI mark and
 its wake-up
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Jesper Dangaard Brouer <hawk@kernel.org>, John Fastabend <john.fastabend@gmail.com>, 
	Stanislav Fomichev <sdf@fomichev.me>, netdev@vger.kernel.org, linux-rt-devel@lists.linux.dev, 
	bpf@vger.kernel.org, Toshiaki Makita <toshiaki.makita1@gmail.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> > I also got one thing wrong
> > in my previous mail: on PREEMPT_RT, the backlog runs in the
> > backlog_napi threads only for packets queued from another CPU. For a
> > packet queued locally, ____napi_schedule() goes to use_local_napi, and
> > the task that runs NET_RX on that CPU handles it.
>
> This is enqueued on a remote CPU due to RPS?

Yes. enqueue_to_backlog() gets another CPU only from get_rps_cpu(), so
only with RPS or RFS configured. napi_schedule_rps() then schedules the
backlog of that CPU, and ____napi_schedule() wakes its backlog_napi
thread. Without RPS or RFS, as in the reproducer, a packet always goes
to the backlog of the local CPU, and the task that runs NET_RX there
handles it.

> > With two interfaces, one of them for RT traffic only:
[...]
> The part that both use the same backlog device is probably subject to
> delays.

Yes, that is step 3: A's packet waits for B in the shared backlog, and
the patch does not change that. Step 4 is the veth window again. It
holds the packets that other CPUs send to the RT interface, which never
went through that backlog.

> Correct. I probably mixed it up with something else.

Thanks for checking. v2 is out, with preempt_disable_nested():
https://lore.kernel.org/r/20261207-veth-napi-rt-v2-1-8f018a24ae21@gmail.com

Florent
