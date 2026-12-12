Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797094841;
	b=DTjWmzv60B5+EYKOINBjyOdlJ9i+UAwo/9aPA1vF3lKitYUAstZClSNFIiVtCvRN2DID
	 8y7vRnj4UjiQR4rIOas9BeeE6YYPBAXUuDIesqcixKyv62399Jqf/y/O9cTtUYloW4+rz
	 NFoctfyT0jYzpV9VuJdhPNL8kqC+Qlhy+95txEIhJT2OCTpkU0uqUEIHV/iVffbbTla4Q
	 eK+6X5vcJjtYPGjQZEspElCgDGXXpt0jGlVAPAKNMTSndU2IT7Qb/ZXakiNlLQDTyg2XO
	 IwwPvrKvYv9UVJobLB+V3gVoKzsynel1/Vic8AmQ6wCfQDEgwnPIBHyij9he6VQzXYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797094841;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=C/jA1ccENZBiLCQ+f0nPIqXzBDfRrwObLNFRj7Qwqio=;
	b=UJN/RMQryEuUy/J9fsjSJiXDkDzqKb3u1bpMKjyFiAAuZBpVDJ7sUUhCWrhrWQvxyhx3
	 25Qa3riRcnsfTUFTSzUEc2KbYvB1SskaFX2esrMFOa9RbCQYEYbSOIhvRZI2hpuSR7Q2j
	 1pLcSBdtlxEWf2tusDw6xUGeHh2+KNeNUNGCXHGsC6w9G7/7YrfKem71uh+Wga0OPO8ZE
	 pbj5RQMPR+dQRC2jp0Jsi9HieyA/stOrOCX9fpI01KmvVq04jagShdLiCgwf58+MzoddE
	 OPE9Jd4dOPnDGfShc9kF3gi1I/tScNDmm6yhbI3hcmtcl7llfPhRe/JFC5KjZCQQ1+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=W4lSZLag;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22B38606A31A
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 17:00:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22B38606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=W4lSZLag
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c530a7692bcso273854366b.2
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 09:00:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797094839; x=1797699639; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=C/jA1ccENZBiLCQ+f0nPIqXzBDfRrwObLNFRj7Qwqio=;
        b=W4lSZLagRrlNELRklqEOblMB+OBFi6pAlrBf1Q3q2obM2v5v2rd855zgbj4EGGZ6Aj
         QNxx+fn1Ur4YhotDB4cXFYivDQvlKf2DpTc1ZSRJOs4NRqkDsfNY6Dwp6KvVcyIFwAUh
         5uhRWdoYXHr06VSnBjuw2MVK3+uCc+XdnDU/gAUfM+mQCdECKcF/T19l6p5W+Mw+lKJj
         cG0a+vU27pUE5qeGhnGYmFsst6IhO9A0UhlF4klYiEfWJgsri40JSOmdJfRyfzvf7MbN
         x4j9UZ9FK2mJuWrpSWy9X2iwXpxIJUwxQ4CR8Axhfkh8coumk5sTyp1Ku01ZxT600APE
         cw6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797094839; x=1797699639;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C/jA1ccENZBiLCQ+f0nPIqXzBDfRrwObLNFRj7Qwqio=;
        b=fui58CGwT83wRQlZQeU/5U8c2Jw6htpE+kXcjsryLNCxpXriL12x4LDabFYgFgXJy8
         SWb95onMNU8uSrLYQigNCJCw3qEUbZc4A46HvR0qEAt69WPCvs5uAAyWwVWC1uMBnoEA
         q2ectes2ykTHrIk/MTCHIKqso+JjbWP/8Plkw6g1ZwRVO5yDzCfQgqSNF8S28fHI0VT3
         nuqU8s0/C9Bllwk7FEE8vpUq6Ow8uJ7KQS1IllmmsnYhIbBqP4dCB76pdncoVlWXgxxs
         8iJFKtx1eqAlpTs2II0avqAzr8oPVTHLPVA31Bg5ZTe7MVetElEIy7PNaC5TUk5WwEN0
         tPww==
X-Forwarded-Encrypted: i=1; AL+hErG9jGkD/9pCberP8PW1Zhpv4qhXTqO6gNE9rpTzBzvbXU/yovwAl2dPV8SKGzYG5i/CwiXZmxk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+UF02efedXu6ofgxrZi4pe3F+LVEJNkxDmf5RxMMD3tqtd8owq
	FvLhi5PLUdBiLkNURRcU4UH+t1j6DAUKwEJh9bbfuCQT+a8b93HLmj5q/c/odX/BSQ==
X-Gm-Gg: AZFdTZeh6DMHSxq+ZpLD7f9LMc909aRhhwdNCHG62eJE6eALbODOftYIIlvJHUMZ/Za
	NycDc4DL4qHaNaKSmGYiW3O/rGkzDoyeKFGX/gzeryKBqRpv/CZKOZvde3UpOQ0niuQ+CWc525b
	2iR6HjN1kZFCYeDtME7J3dH8WoMVepci96q3zdSpJMHIHX8b/qp2SPozaTNaLuQ7zMA+Jz1Lang
	60VPg9imoFkQCQTstPvIC9uaW7YTi6JkUqO83bppsli5opWJ5D5NrzUpRpTwM5+daMIvq8bBZzM
	yMPCcWl8xQcIS+nM7aNvbeMEjAQFiOPl0Ju8hWkmiy6TPRfyqmgy33DBMXJHj+fNhUx1DLNw5R2
	Z12gJx8mnMGMEuo/bWbz12kkQjyLsylHHrHaDcZqruzSJQzFbXkYxG9GqUvwO9PqJgbbtji/gaT
	hRTI1kcWxRfX39zmLh3EthTiRKLfhZQpOudjogb9fPhBza87QZhez58V/0/FVq6uToWmgMLd0Mx
	loNVYxa2QKZkb4HHdMEIEk4VABGzRVCwnWfMqf6Ab63faIPB0pVq2xtPrj0sCc0P0QOKUKgKqqV
	mwkl7sIjpv2kdl+pbfe4cItxZKXaP2CVdyObmYy9ciUWicwuV6vXWjBqZ6A2wfIDyqivXpu87kS
	7tMnivmIvNfkqNwiIjbe7P6rpTVNR8ygORpVj6AiF/ZMxEfz7sG0R0p7Mz/jqVaydbQIEKaVDDG
	ehILgIIJehJW568uOk1juQT/uNKgdOsnPUWKF31VRz+JGQ5cR+T4zRjysFmG9zfV9tDmid7R6Ia
	K6GbmUyXJxZ6IP3wD/VBYq9LX79FnnaFsqmSD5Gx65gwZCj/XWXLrCm3p7UHvp0SOCh4NGO9Q9p
	h5qguyotsLk=
X-Received: by 2002:a17:907:73c6:b0:c55:90dd:4ab0 with SMTP id a640c23a62f3a-c55f3840870mr78452266b.1.1797094838638;
        Sat, 12 Dec 2026 09:00:38 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([202.71.146.25])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0985528sm205823766b.44.2026.12.12.09.00.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 09:00:38 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: j.koeppeler@tu-berlin.de
Cc: toke@toke.dk,
	netdev@vger.kernel.org,
	cake@lists.bufferbloat.net,
	jhs@mojatatu.com,
	jiri@resnulli.us,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	victor@mojatatu.com
Subject: Re: [Cake] [PATCH net-next v2 0/4] net/sched: sch_cake: per-packet cost of a shaping CAKE
Date: Sat, 12 Dec 2026 18:00:37 +0100
Message-ID: <20261212170037.4082412-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <4b9f8cc5-e30e-4392-a8fe-ab45924e7a2c@tu-berlin.de>
References: <20261205151156.2702805-1-julius@bairaktaris.de> <4b9f8cc5-e30e-4392-a8fe-ab45924e7a2c@tu-berlin.de>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

On Tue, 8 Dec 2026 13:32:45 +0100, Jonas Köppeler wrote:
> This is a regression from patch 1. At 1 Gbit/s the slack is four packet
> times, 48 us, almost the whole 50 us target. When the watchdog fires
> that late, the catch-up burst can drain the queue; CAKE then resets the
> shaper to "now" and the time it still owed is lost. The late wakeup also
> adds sojourn time, which the 50 us target turns into more drops.

v3 bounds the slack by an eighth of the smallest tin target as well, so
with the lan preset it is at most 6.25 us and the timer stays exact
below about 1.9 Gbit/s. The time lost when a catch-up burst drains the
queue is at most the slack, so the same bound covers it. Under QEMU with
the lan preset at 1 Gbit/s, v2's watchdog fired a median 57.5 us late
and CAKE dropped 14169-15109 packets against 1442-2350 without the
patch; with v3 it fired 10.5-11.8 us late and dropped 2309-3142 (2 runs
each).

> This comes from patch 3: a ping waits behind a whole 64 KB GRO
> aggregate, about 0.52 ms of wire time at 1 Gbit/s, within the 625 us
> bound of the patch but visible.

Patch 3 is dropped in v3.

> So patch 1 trades a 10-18 % saving for the regression in 1).

At the default target and without an overhead setting, v3's slack is
the one v2 had, so that saving stays.

v3: https://lore.kernel.org/all/20261212165936.4080290-1-julius@bairaktaris.de/

Julius
