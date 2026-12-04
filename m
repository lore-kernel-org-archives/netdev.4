Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796410088;
	b=0K+pOegG8F3X+0zp8IRvw4bm3BwnfUyIaktbRIJ9tS3YKbVHfZR2Fta8/T64PKP24026
	 J2Qs59Q3bMTPVk3MHlLZNDnLdLbnAetKWUt4tSGlE58ao5j2Y9A3RWAV1f0zQ7+pGbeOh
	 vWUOtttZ07knAIsEqMgry52AQ7XN/9gjABtHqcmwRX3OgldJNVfO9LHJhSnTwECFYajcW
	 mpHCT0GT3bHQX8y49elJEsYLtQcJfWQF+pY5G2Lj8E/LsVCcpHBKKqlQZIxLxoVIELn+m
	 A8nH7LDzgvW7zbkqKEF3Rvjec99GFpnVV3ZbzGEcfijvzmdKfDyq7XDjy+g2SB6Cs8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796410088;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=0jW48cpJ0PEiByEHP56SsUnwXoThvkogab+4gYDZTLg=;
	b=tthglSEbxbeVytsPSoBm5FITE+XdIpMNgEGpAGuetdtGH7QAqnz8bvkFiL8XFnFm3yyZ
	 5WDnGa2xA59qfSqlFBvGMqJsh9loIzAeayukrSARZlTg9Llwvq8zC3rGCMMyCOZPpsZT3
	 18xVGkqybnXEw1KSBOu55h5jFazxUmoZs3FBdmupxpSBOIeAKm2koDzD4bPWnaR/VImNo
	 6I/BbUpUk0jfBOJtPao0a4J1gN/ZZ1g6seirSiPZL/H84Xsa1iCMmGHGawAYuTX/VuFaU
	 s3O0JL4cIn0QVmMeepApFc7FvCZFyeQiCwzmB+5hIKRE8C2WCPebn9k+Rt0k/ju1A5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YdlcKSfP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05380606A32F
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 18:48:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05380606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YdlcKSfP
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6ba2bd43dd8so830a12.1
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 10:48:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796410086; cv=none;
        d=google.com; s=arc-20260327;
        b=ZMyvZDkFOmbUvAe9MCqhSCl8q6NqTdFDy0iuQq2X1HV2uvDfZOA6qqHA9NqA5sR8vr
         g/DBYo6olHf0hZh1BglAaUnwxLz3DpkYVXb6/DVUAdW8iaQ8QdEM74gFAG8hpTRQD657
         w3IMoPSBO2tcRnPK9xLQ6sAROLzfPbL46Sy93Myo7T37lkeJOhqdOqiY/5M6FPHWQ+wV
         xqft9yzdIJYf/snWGT/CIAvBTuCOJJ06nRxbM70F4SrzapuHoxiZpB4PstwVxDfGd0AW
         LpDnFXcBZB1wnOPfLXgK+1+LljncR5G8OdNqueNYEU79f7wV1zAD6JJWmTJ9O2issyeW
         JKmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0jW48cpJ0PEiByEHP56SsUnwXoThvkogab+4gYDZTLg=;
        fh=11bw4lRRNZ9t72EeX5ACafCpgbysXkIgLqkBoNJtylc=;
        b=UairBWN6DH6Pgf/jmw+12QlcAuLjc+2Da9jaiH9BSqg5MEnoRQ5S4APtT+0IGQXwaY
         /MRIH9H/7wY4S2O93+HpE1rxzbrY6XQmHeChoVAQOUnEDPrkyyzpJLMz9ONFGlENKPUv
         A4IcR9B7aL3Wbulz4Gx6xnZ13Venqr9hUzGkD0Gy0SUrpimNpYQXpMU/dxTMB7868Cg+
         PyqP9NZU3JsZSFjD6D94pj9RI+tNGCDZGfKxyhkuirWfQjDbDgtYjY1zktsSECcbFkkM
         IC+2bTdPhXSB+g6FPllX362dEGtYcYP0NwlAVPRpLpthkho39DHJBy/Vs9pfFYRNAIQ4
         QBGA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796410086; x=1797014886; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0jW48cpJ0PEiByEHP56SsUnwXoThvkogab+4gYDZTLg=;
        b=YdlcKSfPovpaB8sQvFz83YtwMHRFFWha2eVwqd2IusigbdBhp6gL+GxYxY0Tl8g3x1
         jXqpr8xnjbC7MyUYaBbjVpMdGOPt6f+cBf9DEVl54xtO56smoj3+YyQQgr9mPuxrgwa0
         NEwNyj4vN+4NhNL9L3Nn8XtLbHHwToU621iFaEdurXm8RZydLsc8M/chXZAWI76HE1JP
         rg3O0M9TnhxyIASFBL0j32qlVM+n9FRlnn3so2Q9wYuEZ4kW50T/qcr6KUrmvPCOqtGT
         GrOP/RKIbP2aCLr99b/I+NoVKLKARQ/LdvjCO5wZxDkv4OcZmJWzzVT9fHTdaaZmEHaA
         6jGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796410086; x=1797014886;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0jW48cpJ0PEiByEHP56SsUnwXoThvkogab+4gYDZTLg=;
        b=NWtwuII5IHYJiIx3vKE1oKZsDVPA+8wI6L0aFRwuQv2zEZeb6/t2mUTh6XOls0x2Wy
         fYtXuKGXHo6C3Tl4eX5hj0OqOsznOxe+qQiBEVzLM82w0F4a1iFjn1QTOXX2stiNm4QR
         1tsF+66esy84hAILMJwFnkvbYxbN9l1dsIk5u9GU1ivSnQbPVVhh+G69cG3nxza1nqHh
         eI7BHwhnzoJZbBSOq8jq7SBfwwz70x3Z6edowogiu4O7rVLJhPAl+IEwuvcegayfpyat
         ZsAOU3ETMewlE/wMseFvp97rOV8HPPCiu05P5PEdfWBeO9p5xqyxLpU0Gsc7Lo4ohVnN
         thwg==
X-Gm-Message-State: APuU4Z9dnoUAepwH1Vawxbs+XQwTFrmlWcOnoy/7aj5LPdgvYyK6iuR+
	/vDmoccbay4nJQzBZBV099z2jls+AfQZXoghCCOsMAEKoNXRZ1ThS36TEzN9U3YsvGFy7b18KS5
	mUEOW0y3s1H03+/0Ez2crNtAb0XoLMoZbYfSl1o/N
X-Gm-Gg: AZFdTZfcyumHkZCkzH9wqGwNTsJwtzJXxl2FhVIyu9qQ/3ZZb8c5P0xWIpwFF6JQYnV
	FbKdpXTwpkzgR4eWvJRDvrPO+egi7oGqoMHTdJHmzc3MWxZdjZVU/zjoIuLJNaBfSDLX7WOnc07
	52FRqTfGGmIpYK1OFxzUUFrQXI2a6DZObW/dZmvN13WRyGuBD9ygZCokaVveRlBmcjCSyVSmq1F
	76PfHpQcBYY540eglfQUwgf9qPGgJAyXPRuCsXaMsuTWw/lV/QVQxU8DWqlhaT5tnmIkZg65LIM
	Op+6zkjlmZzdbbpV1FisFklxE7upiOg5PndduswcIrw9TKDwlLD+qB12brUkIbzQhdhUY3CaH6r
	VijFGPvwCPqHsFIDrxeNIVmvlM99P06LyKjEJvfQXBonCDRCe9JjYh09vBDYNDTUQhj7RfReBeV
	v7ExAZMYiOJDgHPmgDeqanHI4KxhvPIy/XgS1SpYO26jxRhy8=
X-Received: by 2002:a05:6402:c9e5:b0:6b7:91a7:a637 with SMTP id
 4fb4d7f45d1cf-6bcd92cda85mr1628a12.6.1796410085804; Fri, 04 Dec 2026 10:48:05
 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796329894.git.tavip@google.com> <1268787de8c80ea8c579d345843cd060418bee32.1796329894.git.tavip@google.com>
In-Reply-To: <1268787de8c80ea8c579d345843cd060418bee32.1796329894.git.tavip@google.com>
From: Mina Almasry <almasrymina@google.com>
Date: Fri, 4 Dec 2026 10:47:54 -0800
X-Gm-Features: Aa3M54qI8sbKbET7D73B3U3y8-EMqzUXOCJGS3du6Rl4wykRaXHq1INKnljJXBo
Message-ID: <CAHS8izPFtjNv-Sq1XBL4p6838Tkj4Sw73B+UzmOgBX5AHU5-cA@mail.gmail.com>
Subject: Re: [PATCH net 07/10] net: kunit: test unreadable net_iov napi_gro_frags
To: Octavian Purdila <tavip@google.com>
Cc: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, Neal Cardwell <ncardwell@google.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
	John Fastabend <john.fastabend@gmail.com>, Jakub Sitnicki <jakub@cloudflare.com>, 
	Jiayuan Chen <jiayuan.chen@linux.dev>, Sabrina Dubroca <sd@queasysnail.net>, 
	Shuah Khan <shuah@kernel.org>, Stanislav Fomichev <sdf@fomichev.me>, Kaiyuan Zhang <kaiyuanz@google.com>, 
	Ilias Apalodimas <ilias.apalodimas@linaro.org>, Jesper Dangaard Brouer <hawk@kernel.org>, 
	Matteo Croce <mcroce@microsoft.com>, Herbert Xu <herbert@gondor.apana.org.au>, 
	Edward Cree <ecree.xilinx@gmail.com>, bpf@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 1:09=E2=80=AFPM Octavian Purdila <tavip@google.com> =
wrote:
>
> Add KUnit regression tests in net_test covering unreadable net_iov skb
> handling on napi_frags_skb() header-pull failure and NAPI GRO fragment
> reuse in napi_reuse_skb(), verifying that pull failures free the skb
> without crashing or leaking references, and that unreadable and
> pp_recycle flags are cleared on reuse with balanced page_pool and
> binding reference counts.
>
> Assisted-by: LLM
> Signed-off-by: Octavian Purdila <tavip@google.com>

Do the maintainers like or hate the LLM-ism that it adds tons of tests
for everything it does? Tests themselves are fine. Assuming we like
adding so many tests:

Reviewed-by: Mina Almasry <almasrymina@google.com>

--=20
Thanks,
Mina
