Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798119987;
	b=TXsK4hz7/s45KDC2gF+KswCBhvTBaGz0cZVnJ5yW3v4WXXLoMGjuuX6xW7gE2jMe08mG
	 n2VWy+QeX4rBSWuB98rkTz4TzJL5C9ANwc6G4raL5n0I2n66lXzRGIvrHJnn52kIF4hnq
	 jjpDi/tElsM50D5UMVghZHhS16R9ZMo+WPecdcbJxjvk4TfOM0+43K3lQcG3lq7GvOzMc
	 2zsF7p8a7B8v1EE66GXoA7fsKer4i5k/tCCmRRjFD9qyvq9zisO6jXPvMfZlWh+WsND0L
	 7LVI7zSFwBvv/dfMis/pVqjkApbr1prL+v2SfY24yz1jbOndCbCycDfCQ6BH7+z7fGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119987;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=hw7QbH1DwGgMbHYN1PPEuXXBLbnguuh3eCtoob3YeOU=;
	b=16+qqBJfmV3CEEeMCDtIVZ9tBlUEgWKxqGPNvvqJWlDNBzHBSRUWb/f+nhRiNQjWOdnz
	 Js1PRI1u62solpTzt6FiMudHhQrO2o+imTPqIT+O9SC5tqUHtHG+aV9ql8bDXjdoCRldT
	 AX7grYnAfVBdkmF8XfDIpZjdT2F3+g/SOvXJPUzzVtr/Up1Il7Z1KQr1xK9gbYewMydWJ
	 byCMjLSCVu1ad/bKplJf3ViSYq+fa2/yK1D6qh8jd2q19qkBNKtIOW6TpZVHd4x8gZ+Qs
	 Y3RoPUkdo8/Oj0us5mkvIZcnRnQ4lFvXMjkk6hR1yVvm7HGdPP9sq0bF5/UbUgX6arg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d2rzkrJU;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFB78606A31F
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 13:46:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFB78606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d2rzkrJU
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso18884575e9.2
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 05:46:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798119985; x=1798724785; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hw7QbH1DwGgMbHYN1PPEuXXBLbnguuh3eCtoob3YeOU=;
        b=d2rzkrJUDK937oY5/dpTWYgI/yQrPdjDNlK8mmHjwH54gA9Tdn/W75zJW5hLyeU35v
         DKRh8IOVF7l9UhfCLyZaMyAg7R+3awNBkuoHbdApSsH2BXLNq5MFmto4CeBdoFIuXUKb
         uLaoPGH3rh9zz1bXvh2cZMGkG+d/DEqCxifoJTJ9zS48b48isXxh4L2U048EQbhX+uCA
         HUob8l83L2yh/BwDX9/9AaJA8U3nssgzVDDWMtD31GSNBq4P9+o0GpgAdtWX4wOE7oF5
         EC8VThkGtF5TzaimeBB+7S6RQ3rqBvR4dFYW6RMz1ijWtziGv3ZE44B0Q65ykwmMgCQ6
         lYpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798119985; x=1798724785;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hw7QbH1DwGgMbHYN1PPEuXXBLbnguuh3eCtoob3YeOU=;
        b=OrOmXc1IEDB5uSLhvN88zYyEpuioGcNPlVFnkPHWsYWGYa7mb/pqDQ246UkpxsZpSa
         dNLxsffvcDCYrQeS2PBWB/hWAMAJBgMRu9cVRBPeFBetSseVKPU1JpQ7p/TjxXqiom1t
         IqBDnZ/xgbcMWm0rhKLYophDX+7AgQIYyl+/547xibWEJtXOU4bmdR/BWVKDjCEBzNhc
         DpnqFa5IIzNRKZWJGa6zWJla6b1nlTbzICscwOa7gpX88ONlv1RFFs7C2aw5Ul4dqzYi
         hza5rRCTVwyRg5eoOFBwcarJNOuJPRI8QU2U+uCHXePzjs6j6044HGMZk5vX9BbLd5KD
         2vJw==
X-Forwarded-Encrypted: i=1; AL+hErGDAvoPDf8q9/0l9ao2msgDEZJX9l2F1WHupNCPqf8A3oYpz9FnK86ofdZjYK8FDiA+A0dqCM0=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1UsdWW6jRW87ziusnDLaUiwWHYE3IOlGjhMFOI09Kw3u9mjDi
	5Jm6a949a0/Xr6FErueF3bUV/Srx5/jIBeQkjhqQJBPpFrX6YGk5F7di
X-Gm-Gg: AZFdTZfv/n7KTZTwU2TI1Xl6qA6i9VGfBrSYcfQpO76gL5Q7dBz0ehvR27XFExtdaAA
	g6WXXyhJU5RAoG1nhe9br5dLSlSpe3lN9d2cM8ehBrkoopEZUGK+yc4nfiHh0uPLwINtgODTdYo
	OkdQWLHES/PHWkl+ZYHkB+YpgZR1hsw1EuZCvnQnfxhH45okvZ9VZj8OTq9gi9Kywj+Qj1074/5
	pwxb8oDtiOsrOlb1SfaNMWAaBT5oORkFRYOfTvfm9Ah9s7SBPxi8decihlnHjK0Fcyj02R9ride
	IKArnfDKcPcVLv0el/Fg/nB+u7lQ6dd2pgfA9cDIyljqPRNLpwF0XwFt946zdZ5G/saeh96Q3S7
	xQQgE/yOAnJ+blNVzLLa1ZZwXnbxkfV31Af27Tj4XgVjh9mDXFvxNyk3EZF3OMph7qV1qie7yle
	KyG+fNx7UM8olN1BpkCZWQpjV9+F1q6mZnl6bxUWm90qgQcAgbUWozF7wz5utNExXi7sLPnZuwc
	M0Cw/SVjYNgAPg17xN5X2+qMomZuiqnyjAO8XSuWAl7AJN8q0L1BjTC7deUiYqlQC11pdYbvw+r
	TP8YrJucRvnHjF/vo1il8Jt+pnNfb6wW3BW00viNwFKHOCw+LqohMcOfc03HUICgrpGYQTidxAk
	nqjxOOcYcGzYemQaR8ivZ04nmG3S0
X-Received: by 2002:a05:600c:620c:b0:4bc:39f8:eae4 with SMTP id 5b1f17b1804b1-4bdcf8e49ffmr173161805e9.30.1798119985056;
        Thu, 24 Dec 2026 05:46:25 -0800 (PST)
Received: from ?IPV6:2a02:a03f:a75e:9a00:2a5e:b8f5:bf1c:cb27? ([2a02:a03f:a75e:9a00:2a5e:b8f5:bf1c:cb27])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3a8ccb2sm325789435e9.1.2026.12.24.05.46.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 05:46:24 -0800 (PST)
Message-ID: <3607e74a-f9dd-4d85-a32e-c68d59fc44f4@gmail.com>
Date: Thu, 24 Dec 2026 14:46:24 +0100
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net 2/2] ipv6: sr: fix entries missing from HMAC dumps
To: Luciano Nery <luciano@lucianonery.dev>, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com
Cc: andrea.mayer@uniroma2.it, willemb@google.com, horms@kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261224103316.1996102-1-luciano@lucianonery.dev>
 <20261224103316.1996102-3-luciano@lucianonery.dev>
Content-Language: en-US
From: Justin Iurman <justin.iurman@gmail.com>
In-Reply-To: <20261224103316.1996102-3-luciano@lucianonery.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/24/26 11:33, Luciano Nery wrote:
> seg6_genl_dumphmac() takes the next entry from the hash table walk before
> it knows that it fits in the skb. When it does not fit, the walk has
> already moved past it, so the next call continues with the entry after
> it. One entry is lost at every skb boundary, and the dump still reports
> success.
> 
> Peek at the entry instead, and only advance the walk once the entry is in
> the skb.
> 
> Also return -EMSGSIZE when genlmsg_put() fails, as that only means that
> the skb is full. The current -ENOMEM ends the whole dump with an error.
> 
> The bug was found with the help of an AI coding assistant, which also
> helped write the fix. More exactly, I used an Opus 5.6 orchestrator with
> Mythos 5.2 subagents.
> 
> It was validated on an unmodified kernel in QEMU, with a script that
> adds 400 HMAC keys over generic netlink in a new network namespace,
> dumps them and compares the key IDs. With a 32 KB receive buffer 399
> keys were dumped, with a 4 KB buffer 390. With this change all 400 are
> dumped in both cases.
> 
> Fixes: 4f4853dc1c9c ("ipv6: sr: implement API to control SR HMAC structure")
> Cc: stable@vger.kernel.org
> Signed-off-by: Luciano Nery <luciano@lucianonery.dev>

Reviewed-by: Justin Iurman <justin.iurman@gmail.com>
