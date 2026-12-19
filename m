Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797694136;
	b=uvP0LbaB40AytdiEsv6087RWfAnlKomP6Up+Pczg5O7o57YennHfsyf1nReGC8kOwHtV
	 89zOb0ZMDbLnzKQAhTpwTWJRx1r1jB0LpoQdp/T9q1VUS2buEIHoQ6lJ20vu+amGoyv+R
	 HB0+oxQyv2fD5mbZ0fDX/BviYMcyATWkSTO3eH3xphq8J5uBB+gDc8DnLOwg9caMPlaCk
	 JhnDvGC6zHLMN1SComzpyz12UROrHOBukefOjDwRMqbTB2BlJY1/fSbhm2tQBiLaVOgSp
	 4ukeKE5Oqmutva21HNmpL76PGPnzBDx5x/s1Tzj/L5OGBbx08T0rLBOfKQgOUjvEV/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797694136;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=thouv/Iugv9Ibk1c9KzTk8Zsgx+FoM9fM+m0l2bDqdk=;
	b=wPSwFk/92Uqepnel/QRUHLZ7DxPJj1Cmo6iVZUj6AzwDGfujAL0oc9zzbWI2vigRBh9G
	 qePksAKcSr31OBcWh8MuvAbfWvHwtsdqRiBarB9N1Rq6Ggg9oFkBOkvcs2V3cn5Z3s+mc
	 d3te563jYKdAuZzvwYhzMIG/i/bLMKmZfzXaLTxanNEIZkbM//p9NtyR8+lV6likRDnwd
	 g1+zQN0Jhf+Dnnhw9XqGvCaxHdy1qrrXcdk1Tqt/Mu8ji9y+hT/pHSIemWO+GP+DShw8i
	 coYgllNhXizzmxGpa8rvhyXIXEK/GlQvkjW2hdOxqiQKwkWSYmCCW7CG6tXc5AnRZHA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=pKiHRbCn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7117606A333
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 15:28:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7117606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=pKiHRbCn
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b8dd58ed59so7754727b3.2
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 07:28:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797694134; cv=none;
        d=google.com; s=arc-20260327;
        b=eAD1xuV7hKnlabtxg5jr6fpNCA3Psa36IkK07jk1liMwU0LhZoj5P5RSiMph3ggbYO
         ph5xqB35KIRiC6bA6wHmlapa8Cnf9tHYAT4XzuZTCtUaTsxgLdb3EQUtJMhkornv4yh1
         JW0saA91+j4w3rypIOX8UiLjuk57jDbvoElpBST+XjQm21f/TlXhfUjU9N4SqcdBtWNV
         r73EzZCMkn6qU7N9dvnccKoSkSxlIojwY4JidhVUHX77knGh8IywaIxoBMIokV0dUfjE
         XnUIKwkJ4IdWvJ9ir6aC7tyajO9wqzgKjCn0OCLSjEpcNzoAlKQdelzusKw9Aw68c3Ra
         DZbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=thouv/Iugv9Ibk1c9KzTk8Zsgx+FoM9fM+m0l2bDqdk=;
        fh=OxACn5odkzd23F/k44qaPnAkLQkmafWFNlmbWncdLdc=;
        b=S5ZVhTwkVPzZRc8nHuyNRdCoZhPPWm+9QCsWlGxbOBvE95JFj/oAwlYjGYUGkC3AGh
         omBMddWK9YUIak5NFimEbrCgKN12/pHIEX3BVYC1l7dvEU8jOEKImmRBBiAlhEEm4sxF
         +QrJ+KrDwDrQi4flcM+68b294HmOM4fNfLZNyGWzxeBNIcnbTT3s8cqtLVUVE1ScEioj
         YdvTVMsk3gEi0KW1VW2942Ly0lK0h3Gux8EBU6FWUTe+cVc7unnFrM8Mx/zq3yFTZN/R
         +Ow7Kb3Z8pY0jmRVUs4S4yklmFM+WHSfz3cSX24sKztfibGmn1/IZGrLlW5HfO7Tjgex
         U9rA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797694134; x=1798298934; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=thouv/Iugv9Ibk1c9KzTk8Zsgx+FoM9fM+m0l2bDqdk=;
        b=pKiHRbCn+K1Z3HAJQ1hbVruFZYbgAEY8v5zXOgey8S3ANVtowM0Yd+WCPmNrcFUDEP
         0ygplHqfhfJ9s0reczq/Mo29jARRDZJMa7adggaFMiOneARQw+aw/OzZq8FXj6e7+YqW
         gPwVRebxdnaXmMsz1jYpjS0ijxX9gZReOH7A/JYYVA6Zryp/4xuJ7iVJoRiIsZCOKsLE
         tqU2GcHtT6JJFYz50hY7ovRZzvn6tUFosDk4s5EQR80yIHIa8qiWcD9YB4Tir+qQds6N
         +E2iktuQT1sLJk9tTAzBorb/HYJgEiJi3GdgFsvHeSvF9kyzMyv6w4a+msXOpVZHR6G4
         4UUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797694134; x=1798298934;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=thouv/Iugv9Ibk1c9KzTk8Zsgx+FoM9fM+m0l2bDqdk=;
        b=F6G4CAeVKoHw798liJ9Sfw3ccyI3cKOAYu66Ld97u/irdrlhpKR039nQw57OkNDct1
         0p0pZYflrkAmMSgB6Wnal8yhsWZx5F1gQGzlPHGBCM5a/Bu4rdW5HnjDDhEPVt/mfdxt
         ZpguHJz+SFAu11SgOS4P4LBr1VjSQYQT2M4eghoE30Ck4ZzAg97hdbEfw3WMSRrxcXvG
         8bjbVjUkeaItjXV53X/aikCuRZaDB0pneZB7U40NTDmPkpRTWV3e52UZlkVxljPhUPkj
         UmnzNh+gLO9KwL1ybytOL8+NffTNDwY8L/pBhFWBiAVMgbgZw2lGVz3uHDJXyi3tY74K
         qP8w==
X-Forwarded-Encrypted: i=1; AL+hErEoGrJAGXDVeNMzE2VeffZUIWSL6B+41MElHqxjHtHF13pkEi2JDNQmQx70733FYq0VVoRAJKA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQbkwEy6f9z1hSTy8XAM+MqRn5m3DQi29C21c7FxCN+qKfRFjK
	ZbA7qVAwgveX4JdEy8X+ISD+y7/YlpH3DA/MWZQYCDg8OzKJDmzIiNu2qcAUl22d+UVfuOiv+rL
	g5XFw9n4uDQ5nblxLcvcyZrirYPQKJ8PjAB8xK97G
X-Gm-Gg: AZFdTZdo0w1ILHhQMguZtyZszosoH62Jp3HXBu3f5zBJMbgVnUukQ62b8h/xERKWJQY
	W56cB2nIc1zYxMcZUjC2c5ZlV//MHjYPWHxaAnYDLByAbE64kXFwysnAyRF4uhtGxrDN97Gr+51
	qLKXhJH9IBptH70ppO1fjXBt+9maJzIHF2cQUg3ui01BajwL7ueWdO6pyx/Hxv1+y2mpe/E1Zjj
	CkyRCGta+U84NMI2ESeamBgtrwOh1bMTtlthfbKjcQ8DA+tI3BVlc+4cwKH9vtnj36zr51WFeMR
	E6YVsLtkrcQGO97SGBsOGXXxcf+rurRwZImoF3GysDAfM2n6X78h2TSWfUXvLAPGjtKr/odNVeu
	IloaRm7uHxIfLBZ5TwnUlL7iFwlp/mVAGXbwzJR83WouwFUoJsnxzTEMG9YDbzUaidvgzSdKOQL
	znndhmv8+ecJyL24XVqp2KHQj1QNfDcv845qYjt2cpfnJ9EftwK9k6mDnsrWfVBu7dFkS7zcvaV
	UURhWFgKXvADO3Oo0JSRx7AFCFEBMQKb++9bbM7NqAy3XA4K1V0R9vrWT8jmCF83lGWsN8pWQ0M
	pKQCpoIpB5LVx74Ke92ZCiKcyEwdinVK7wLLgh7SuKGmnN13dPJQ++9uVA8VXpqDAq7e1Hanz3g
	KXYDTkzaea62OQMGjam/7IjmG+SlTrytDo9I4I9Rhegl+tqCRHYDK/Z84o0J/lB4f3zPloK/iBA
	==
X-Received: by 2002:a05:690c:c607:b0:8b8:d751:2b23 with SMTP id
 00721157ae682-8b8e33f398fmr4414167b3.49.1797694134557; Sat, 19 Dec 2026
 07:28:54 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212165936.4080290-1-julius@bairaktaris.de>
 <willemb.24ae6bfccca21@google.com> <87cxqxcnfy.fsf@toke.dk>
In-Reply-To: <87cxqxcnfy.fsf@toke.dk>
From: Julius Bairaktaris <julius@bairaktaris.de>
Date: Sat, 19 Dec 2026 15:28:20 +0000
X-Gm-Features: Aa3M54qUJLIlAsJGCbcX7O4Z3K9Dr61A_dfrRjPFu-jZZrpij_a-vgETkL8q-Q4
Message-ID: <CAC1t37JMHOaS-gthb=AzUsgBKON5k4Ycw2u2koWFVU1gxiFL9A@mail.gmail.com>
Subject: Re: [PATCH net-next v3 0/3] net/sched: sch_cake: per-packet cost of a
 shaping CAKE
To: =?UTF-8?B?VG9rZSBIw7hpbGFuZC1Kw7hyZ2Vuc2Vu?= <toke@toke.dk>
Cc: Willem de Bruijn <willemb@google.com>, netdev@vger.kernel.org, cake@lists.bufferbloat.net, 
	=?UTF-8?Q?Jonas_K=C3=B6ppeler?= <j.koeppeler@tu-berlin.de>, 
	Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>, 
	"David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	Victor Nogueira <victor@mojatatu.com>
Content-Type: text/plain; charset="UTF-8"

Thanks!
