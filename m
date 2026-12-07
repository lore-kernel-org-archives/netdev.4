Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796610866;
	b=R2C5KmcGZiNo83p1pENP764AyA6Z7lMAMyk84R2xkG+wQoLytlHxiTdLpvKm84iCbOIj
	 bg9uGsT6W6AOAe5v61b5NU0VUGsOUHO/X0tQ47wbX93v6dVQK0JD3f4XyAD7A5ikc2Ql8
	 sWL7ffhUJCxrCoU2SP7YnGI9t1Ep+7KcNiVDvSxRYqJ1ivQH2wNLKlDUyu0Nri29n1sP7
	 /HX9M8oDzNuGuCRh6QbczDCyTWeE/hPbMC2aR4RvwiGtECgUqFsS/xIZb757Xmbcwc0YC
	 NfO79nKzE4DbPWrI/djvnK8b/6b4jCFsFn442H90mUluKekf2zjoJoJKHhhPll+hAyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796610866;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=17QwU2Sru5kQtotXZS4tjwtatkMdGNjCQa+Q7PXeXLA=;
	b=2+xXXsXXIX14qTo6yA6Ql2uDQHYrGmMvskCU3AaXVfSDtLX5rQnznvuJTIv5OpD50c8f
	 9HcZKNOPoYk2CWdfEWAaCR20az22jKMbmS9B2mexMmXSgZxx8Xy20t7WFBdFMmVbYM5ii
	 oK34fO25oQxWo3e1XGPU2XaHNqFYPfWNFXZ1V70+j4yNdBXwU58TMH8Ekj6vcHUZQ5Dgw
	 3yo88KL9F5mijBH/AcptV/sNKRP7FhZj0YZbyi1QGWKUR7iaQw8QZJh9kbt12njI5lSZz
	 3jrf47Uh9DJdIPfYH2YOxPJhAeuLQk50dob2iTmRVr77x58PNAIqLBuzCpL5i57HzOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WfjWn2CT;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 274A4606A31F
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 02:34:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 274A4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WfjWn2CT
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8b271e573adso1185892b3a.2
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 18:34:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796610865; x=1797215665; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=17QwU2Sru5kQtotXZS4tjwtatkMdGNjCQa+Q7PXeXLA=;
        b=WfjWn2CTMxKV2Wz58J10wLxqbEo/wbVtLpmTBH3rfDjTCviY4LiWyxsOkVFxWzsq4O
         knDFlviXDfoLwwAA/FRn2roocwGVKuQzpIHCFsNFoUfouYEivVRSWlq5EBlS3rERHL/z
         r4Y4YTBaVhZsnn203/yDxP3Q+lRFdjAqGSSCYMBz7UtpwvY3obF9mR0+kQsVP0fvWiiF
         8DAVDifmwsST+X6EYqS/a84wLGr218z50Q2nSJlU1OJkb4TIO7Ew5LPNyfAtrEe++P79
         3BOBHZkr8wAUOP9U4XyW48SOsxLsINiEzKt+keImhBDBAcurEyNn8xDSpJ7GVHzZovTu
         ZbMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796610865; x=1797215665;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=17QwU2Sru5kQtotXZS4tjwtatkMdGNjCQa+Q7PXeXLA=;
        b=tiKE+4sRKyIiqXP9mb5IJYbqxQ3NQMoQcOYUh3gJS6USzU05I8p1R1pMxIE08pfr/5
         Pn/jNC4wSGSIDEpxxjM7ObmFeY9gHd8SZ40kvK7pjEQiSoEXOrrl32ChfTJdHU92mfa/
         91DPpsHSHQEEAsP8H8suq9tZOVFH50+U0mCRjmikvtA9p+JMwRMJNH1qipmu7O8qSLE0
         qRgUJ4FiBS94zi6XVXFRcqi2n9PFWWnwPtJO+vk/fL+DfZSzqJ5RUjWuT1ELAEKIDopR
         qSgpIRNk9Tob+Uk1EEgMBTOOJWvvHuRUGtbYKQ97U5spInzoommM8ayp+3JhVaSOuybm
         WVRw==
X-Forwarded-Encrypted: i=1; AL+hErHZf+Vjdplq9hrmfiM37OdmyfAAaHaaww0n1MDQDUyLzeOwVS9ln8OSSbo/BOklDkyKQVex2zI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8fQ3E3FVqTR1Ikw1hNc/5Nv4XLcaNqCkUBWCFs3+CLEz4ENjRz
	J/bWON6NbGjJqM7GDP4bp5fEv52olDEVhsoaHiSdHMmTzTg45jDUU3Eu
X-Gm-Gg: AZFdTZceL+NUAiuzNcFmGtOVRzegjqTkZhEOCoPR57R3lt9BOA7aToC7KQGOpkZBP92
	M4SOL9gyFGZWBdn2sgyAQl4XxgjhJxji99NLx/kMjgRkJ6DrFHJMevtIfD9t3HDdeiG6BP+vNfd
	cYCExz2sIFJmHRu8fypjDZwDpGFvZt4Sw18UIhljxniSBy7H36zQ46mfVabt8fPjcTyw8ir29y5
	+OGG1TjhAdB4GZD6McTN4+rRXXW79Jql9vjxgtyhqdrLRI6ZV3Apki5eL59OblGJa7O9WJZmH0h
	DuKORNC8eCyt4wQchm4Zp7UCK0qZdwRxiRsackeMAQiYZjGzfB9LykZfCXtWbOjBvqwxaKvVeUM
	8F5GHzYFvx+HveFe35fs+ajfaZ01vzujpVk0XqTp1ZgtE7ibjTfit/dMsB8JBHMPFjJaq7K/dP7
	6V/mmf9MWfclFDKmm66OraAX0WoDJ/42kXj546ZnopBByG5faeLxA7cNVkyee8qE3oMFYhVyobg
	61QYsNhRPqvud9BPkMNvRG31ds4LD9N6EPsMnutv17qJNSHjnEXTkEVqBP3eQzCynk6ol3DcYtp
	aJiVh3gIi5FgbxHJwVNnQbEPLauz7ghcekzO9SUWoaTSTLeGYMVgHfFGwsPTu+TVZLIkXrZjwOj
	ZtH5G1ibI+xDt0FojhaAtwKsdsTQ5Bw5zJwU=
X-Received: by 2002:a05:6a00:a20e:b0:8a0:7dc4:95c0 with SMTP id d2e1a72fcca58-8de2d032187mr8862565b3a.15.1796610865117;
        Sun, 06 Dec 2026 18:34:25 -0800 (PST)
Received: from localhost ([153.61.198.254])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8df62c4e1ddsm2935850b3a.25.2026.12.06.18.34.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 18:34:24 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Mon, 07 Dec 2026 02:34:23 +0000
Message-Id: <DNE5ECMDD89D.3B01V3ZZQ20Q1@gmail.com>
Cc: "David S. Miller" <davem@davemloft.net>, "Eric Dumazet"
 <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>, "Paolo Abeni"
 <pabeni@redhat.com>, "Simon Horman" <horms@kernel.org>, "Alexei
 Starovoitov" <ast@kernel.org>, "Daniel Borkmann" <daniel@iogearbox.net>,
 "Andrii Nakryiko" <andrii@kernel.org>, "Eduard Zingerman"
 <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Martin
 KaFai Lau" <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>, "Yonghong
 Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "Shuah Khan" <shuah@kernel.org>, "Fernando
 Fernandez Mancera" <fmancera@suse.de>, "Junseo Lim" <zirajs7@gmail.com>,
 "Xuanqiang Luo" <luoxuanqiang@kylinos.cn>, "Leon Hwang"
 <leon.hwang@linux.dev>, "Yuqiang Sun" <izaiahsun@gmail.com>, "Peter
 Oskolkov" <posk@google.com>, <netdev@vger.kernel.org>,
 <linux-kselftest@vger.kernel.org>
Subject: Re: [PATCH bpf 1/2] bpf: lwt: fix NULL deref in IPv6 reroute
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Jiayuan Chen" <jiayuan.chen@linux.dev>, <bpf@vger.kernel.org>
In-Reply-To: <f9a53a3a-d829-4997-98ea-262eb4fa62b2@linux.dev>
References: <20261122041401.189733-1-jiayuan.chen@linux.dev>
 <DNCMBFMJW17C.36HNP6GCWA26K@gmail.com>
 <f9a53a3a-d829-4997-98ea-262eb4fa62b2@linux.dev>
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sun Dec 6, 2026 at 6:26 PM PST, Jiayuan Chen wrote:
>>> diff --git a/net/core/lwt_bpf.c b/net/core/lwt_bpf.c
>>> index 72c86ff2a847..33f710d92106 100644
>>> --- a/net/core/lwt_bpf.c
>>> +++ b/net/core/lwt_bpf.c
>>> @@ -278,7 +278,11 @@ static int bpf_lwt_xmit_reroute(struct sk_buff *skb)
>>>  		fl6.daddr = iph6->daddr;
>>>  		fl6.saddr = iph6->saddr;
>>>  
>>> -		dst = ip6_dst_lookup_flow(net, skb->sk, &fl6, NULL);
>>> +		if (ipv6_addr_any(&fl6.saddr) &&
>>> +		    sk && sk->sk_family != AF_INET6)
>>> +			sk = NULL;
>>> +
>>> +		dst = ip6_dst_lookup_flow(net, sk, &fl6, NULL);
>> 
>> Is this still needed? Resend if necessary.
>> 
>> pw-bot: cr
>
>
> The issue still exist.
>
> If we can only move forward aftger gettting an ack from netdev folks,
> it is pretty difficult nowadays. We'll just have to leave the issue here.

patches that touch net/*bpf*.c don't strictly need netdev acks unless
they're doing something odd like messing with refcnt.
Above hunk adds a simple check to bpf_lwt_xmit_reroute(),
so it's clear bpf/bpf-next material.
