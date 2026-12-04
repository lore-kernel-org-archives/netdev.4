Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796423084;
	b=SgM2TcLu7O9RNYARRpyUojG2stiAo/54epM6strG8acn6xHasLTIdywKf+zRCJBrxmLg
	 MzE3PzNW+OkpKnwrljiZySIkHHL3SJ/gSZ6lUsz9Cw3/KzjLFd6stW0GCbj3CQRY6/k0J
	 /QlCNvimG/h3Ug8OSrKzD8JqOXxbMn3/t5NgpveHVmj9rs3OOvZzcQYoUrLf+kvT96coX
	 0q+wVzw/Du8vHDbTw9t8muMErJJEjrY1qU/hgO5388TopZFxazg0LOBG4AAUqwqytYsd2
	 SiCySBj4l9aMUfGaFMnm2HULBF8kbgm3vObSmMdz/1JgNG97WxWrFitWHLMJWOMQ3Gw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796423084;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=DgamLci8ztMAvVAFwRgUTszIJxguOBErlwmrgaLFR6Y=;
	b=ExRUH9L4TcLA9aD5mGOQSLPBcbEr4umKiwdqgPiCoDRPqthX3gmr7UX7MqrKh0GkwOqC
	 ejvSbX8dZpwPRUu7laB5dvsfQBRJn7bWUtUmun0YffzAMExMA9toltt+Ldu4y74Z+jQWU
	 8OpYOr/qtCiS2UPwcaDF7LDJyxfkxF4h+HyMxwmqA4u2Y4Yhlayod5FhM4HLGwIob16iN
	 Rj4R/Ie6vI0Y9YbzvtErSu2DE5FNrslldyVHlJBDKOaWaVa/qepBm51wTEEvuBEG9Y253
	 rhlWJrfFI11kYiuqZL1jRasP5yNK1SoY69Y6zAntPWeTl2UysXvlWEeWF5tiBjwE2Mw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LeZpcpQt;
	arc=fail smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 727A4606A32D
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 22:24:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 727A4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LeZpcpQt
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6ba2a448540so3907a12.0
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 14:24:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796423083; cv=none;
        d=google.com; s=arc-20260327;
        b=G1tWuvU6tmH1r4Tko1Cz40J7Z5rznYhyDzkHUj0ZTIVt2lc4VpvGXH49L2K7sbR7lq
         m0s97p8kZv3uNW8qTyHf4CyB7W0QLr0wxFZl0PtuFPUt5fQb69AYrPcEDGbA9sXAPYVh
         6fAEAmr8IRBVP3PS+/T6GI0Zbxc6s0cC8CLoFTjD/yZYiXpz4RXfkgiKR0Sw8XDhRrNp
         kcKvPMcniHaxjXql+sESDvimzs8pnJFKqpgK0ZO2z8FO0ZpFnxCAltH3F8cZ4/1Dz4MV
         reV8dBYWrE/3DFc/Bz+QiyTIAZt2WjHTf0XCIq0v5Wr6HI18OZKTu216lFVrl4UDxr2Z
         /s1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=DgamLci8ztMAvVAFwRgUTszIJxguOBErlwmrgaLFR6Y=;
        fh=ONmWYknY1aBbP1TQDqcovL6iEWWPSz0C5wro8F97Ouw=;
        b=btFrriaGSKEckdtftIsdPniAq3wvV25ZhqoJdIDAq5DUhbH/8ZhZku7sEbfztUXfum
         HlG47GQZUo41rmw1nPWtOjc5dT6g0UqZGfIdCO/0PocRZ6N5UcPSe8HFHoLR2Rsqysrc
         +TWbpNjiSY/dMaUFMGE5XyCvempA+SwIfMcqqicZkshHubh0TGA4qR4Iwx8GtWrV9ybd
         F4F4NCr6tw/FB5ntRWH7sFqDvJoIg7X6kysq9mnDqrv6ottZidbe/EbWTIJemjXlj+80
         sju6W0diAB/5az/p4x1+03iywxYxoe0NIlVMahDRftGGkEicfey1CdAuI8vg3gaT/bzw
         aLTQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796423083; x=1797027883; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DgamLci8ztMAvVAFwRgUTszIJxguOBErlwmrgaLFR6Y=;
        b=LeZpcpQtCv3J/okIz+IMzdZjGNy/UpIxJqLEgGYqVwGGuwpR+J9PbwQjhIYKJJIRoz
         TsbSizX8K9OGnTqr1PvCkmCq3VIRLwX+uoRrMn54Zo8NDDztsIiayZla/LGu8BCt190m
         T4qE4ILBRDZOHdouuSr5DDR9Bq1E1YMQuix52djpS+zrMq+j6Swfujag2RGs66vAbK5k
         KsamioeGodu2GmIaLobX2BWopb6KOcKVjHHBe0a0Ro+EqHcyjL+G2Mo/18iOI5pSVscR
         G9/7U9kWr6f6I+A5o3vF843lMRswk4a5IkMAfVPc4aObSunu2KUuCPVEBwmRCjwfcg/O
         zMrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796423083; x=1797027883;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DgamLci8ztMAvVAFwRgUTszIJxguOBErlwmrgaLFR6Y=;
        b=yqMd5+dGG2mPIDPAWiTNM81qQqTBbadGSggL4y+XWrhyavXlVQ3UdCDsd4lzLP1wMn
         MfSMpYFjIgh52rG17bUdFIgwvXbVMr85H4gLZQS/FpD6yHPDg9wDmLOBs4vyvPy/gY5L
         XkI794mtj4k8hkbj9PCJUHQ5z/hHNlZSILBk0wcne7RhNo0L+Bw6RLju6HXbJZN+OgBP
         15msoBw2d+fVp4p1QY4fyjc13dvEH22I3HuuxRQuUvdspaVJRVeKgFNbxiUfb+hzDN03
         mmQmYTNdgTPQ3LC1nocVXoMFJLhZvvrB2oGXG4WnhdD7MLkFGDoEQKnP0LpwHaGH6BX/
         7GgA==
X-Gm-Message-State: AB4q+uHEHUXy2P4C68z0mk36tkLBPbrwN7hzIFSDlQq4Zm7H/gh8aQWj
	ONvLFuQZcHtOZ6RYtjEd9wHnCBd+5LC4gfsptxJmOT9AlH6BA5TmqeLpBfrbzc9bKy0XNZ1hIVO
	9f51iDAwR+mk4zYwFDRKGTLwi19vXxM0olaEyhpVD
X-Gm-Gg: AZFdTZfjY8mpHwD9RMyIGSS7sAaPMTBZmD5Nqcwz+Jk9G7cevGGimy+moZQ+w28mn7x
	8wkKGue6vawTMLq7cWIqCfzKa27SyqxopeLbcvl78poD5dJK5M3jQHa0UMXq09kqOhPb0Ecceam
	04ctaXDv9seZEj+pxAog+xFs2DMN+dxtErpC8P7I3Q21QjZnG+utj9en92hp4czEhTb5srxRmhB
	4akjH7Tup02oxSGbcYSqMI3LRF0QwEMSc9UN8nTTTdehGMz0OegS6GUh7KvjLMmt4lXf6daKy0h
	AX/QLicYvSBUWqRQJcu2Pe3TYk+osoeMgia6yJ0GOZxdWnaatuCpkFskBp8wohmFgWr1AFNuL3Z
	pqBToA+GvxQWhZOgUlwwki5W8ZjWETwxHlpKSSQ==
X-Received: by 2002:a05:6402:4441:b0:6bc:c229:a101 with SMTP id
 4fb4d7f45d1cf-6bce097ec34mr3723a12.19.1796423082266; Fri, 04 Dec 2026
 14:24:42 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796329894.git.tavip@google.com> <ca7838ea6e679590625fe463804e046b9bbe0244.1796329894.git.tavip@google.com>
 <CAHS8izMXVVtucxWrAn5RWsV8Rw2=SNep8JWtp3b16yjqUEh=yw@mail.gmail.com>
In-Reply-To: <CAHS8izMXVVtucxWrAn5RWsV8Rw2=SNep8JWtp3b16yjqUEh=yw@mail.gmail.com>
From: Octavian Purdila <tavip@google.com>
Date: Fri, 4 Dec 2026 14:24:29 -0800
X-Gm-Features: Aa3M54poLyCu3srdHSvZxikSkFZsytIOcw1LVWTKuNRoKQQv2HwTZuhNM693osY
Message-ID: <CAGWr4cTqg2PKuiFr_x33P=D_7qKj-H07fSuuhksD16=VqcNxUw@mail.gmail.com>
Subject: Re: [PATCH net 05/10] tls: reject unreadable skbs in tls_strp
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

On Fri, Dec 4, 2026 at 10:44 AM Mina Almasry <almasrymina@google.com> wrote:
>
> Honestly I think these explicity checks in relatively high-level
> functions, I don't like.
>
> I think in this case for example the real problem is that
> skb_copy_bits is failing. Lets make this call site handle a generic
> failure instead of explicitily checking readability.
>
> Probably something similar should happen in all the other callers. I
> think the call site should detect some skb helper failing, not
> checking explicitly for readability.

Agreed. The other TLS paths already check skb helper errors
(tls_rx_msg_size() checks skb_copy_bits() and decrypt_skb_update()
checks skb_to_sgvec()), and the real gap in tls_strp.c is the
unchecked WARN_ON_ONCE(skb_copy_bits(...)) calls.

In v2 I'll drop the explicit !skb_frags_readable() checks and instead
check skb_copy_bits() in tls_strp_skb_copy() and
tls_strp_copyin_frag(), aborting the strparser and propagating the
error (rather than turning it into -ENOMEM).
