Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796960807;
	b=fPcliGQ0oVXannb9f9p6kANlsfjJt8sil6l9/+Gdf4oFXmSi5Sndgc/ufwRw4aO+/VwY
	 HTu0myjcoU93gmCGS2q5S5qXGbKYCgi2p5UUOsdp01JdY1oUjmaz2mEFIw2JahVfbf/Xy
	 zYgBTjn5xXaYXhysSB+Vqu5l8ViV8a4dCuvVZdU0trFdQeMIme8fQg+Qy2Trm8gYE1Wnz
	 MWTNUTo0INzaM3DG5EB/MtX4xfrVDdIXx4DaXMQZaaIEVXwr0ohyzKiMp1dkrjp4BF4/O
	 NaBpyrC+2e7YpEh5ZjU7menBiD4pofMlHhXT0YxLOF/QgPDDipDv39mBqFCbjMrEpPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796960807;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=TScobrxUUndGVFzHPexu6VrsMgFuOmRPKEUrFoGJbfw=;
	b=W5v1kbXw40ComoVXG0K1KogPV/AzlFC9dSKN7zp3uYQNFCjbjCwodwDgqJjc2Hua+f8U
	 jIw9HHyKe/ntw6WrqBJ8Q3E4eAtY6QlBCh1wgd9uaGbF/C856zJNdPf/TMxGCZb6GCieH
	 R8ubD+uX8fOXw0Aw24ixbqGEPCozf6z6EP4CvBgkCM7vf0GijQpjOV4El3Mb3K7+OdAo0
	 Xemq0BcUzZNdSS60E5az8UJ4hoWlkbWsZmG3AdM7C6C1SZirEZHB5SvIRlA1Fo+ZYOr/K
	 4/H2MGPHH54p2+kbMqzGT9T21d+WXTrZKX5FjPdkqz0mzk6sQ+OQ3qv3XYb9JSshu/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=k+zZMoOT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED5F2606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 03:46:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED5F2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=k+zZMoOT
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b869ea8224so6483a12.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 19:46:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796960805; cv=none;
        d=google.com; s=arc-20260327;
        b=RQPaPo3FGeUcebXwNdVWYAdBotlzO3jR6cs2/iLagn7+5lKcrAXNRQmaMkF+WGUUld
         lEKf2aEmmrNCYQZvA2MZXORPNdgvG4HluBDP3O3a2l5X9cmR4Fz9wzCNiBf6vUGRLWK6
         IXCpJYvoKD10BgyWuURbEut0+P1HW+N/k8qUNUI0oXQPXT5vNFZ4stu/dG5YwHYx/CnY
         OigzldhoV/4C9sPUU/aRTh7TtBvwuvB3nA/RlxuI8juXWUbLAiVWwfH+u30vCvCBT+Wo
         013Ffi+rGqSLO708s8RzJwTP2T9rXyS1eQZHTdbJ5EHvsJoHDUSxFCSgBsOcoOhXKUqr
         z/2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=TScobrxUUndGVFzHPexu6VrsMgFuOmRPKEUrFoGJbfw=;
        fh=CqiGJN84/QEBveFE3/zouDJDf9L9T0IRcAwsdE4L/xQ=;
        b=SkiHPbW7wV9jk96p048psKQe4YeZI7Xw9MEL+NDpv5OvjXIaqlJNNoZ/5n5/BTx4Is
         LpoLEeNCiT+Z2USsliZuSwGc00hD33t49zv084OEVpUcNxy/FVgnQwio0E/hQ7qOy/7r
         +2RAKsTHxjGABGyyrpIzmlAJxsPhjgTxYfYoxVumJoc1VUPB/VsLl9669zkuwZvpCeMm
         jvATMEwW6OP4Tzri5BshqX9/YbqIJmKfMhxh2ukbMq9R7XJ/qkIYXZjbkUN0BRmoOaHU
         237zJpVK/PQkaJYqrOpLG9Tmh73ApavMcoIP7LKPz5yhDaWarybXmWmJGFeAcnWXOV3o
         1Daw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796960805; x=1797565605; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TScobrxUUndGVFzHPexu6VrsMgFuOmRPKEUrFoGJbfw=;
        b=k+zZMoOTIE4F5dhD5UYppm5J2TYp0Kh2qNvXOf0cefS8BiOWtpufq+bgQGbt8jby/F
         gxihTQyjWiobGCCqqnX88ezyYI9VmCAvPKC9JnkgKnZsNdQIFDD6VVjuTaWCS/DQ2jOC
         rLkT/ApWhyxMEs8E52YPuqmgtBZRMSOuvAfAKXucJZLzWtmH9k5F9mBDweWN7TRpNgrM
         mkXgKd8wietSGiZgn4NDKWxtdefIIythmNLUd9i0qn5A7tqWPv91OZovHl5VUB3VC7OY
         F6jeFUBO8AlOhr/MFm/mlY4zIsqoqgfPlFYjbGvQmtujqyQKyQavMmIfDaczIk9d8RW1
         TnRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796960805; x=1797565605;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TScobrxUUndGVFzHPexu6VrsMgFuOmRPKEUrFoGJbfw=;
        b=vmjhfF+pMnVX8qHc5idyRKjjbcBvrSqPnlxc6MpUZ27XoE3F0gW0piManlRaS0EMQz
         7y3HJhlOQ63A3As0SZnppUAmv/C5uKDi5Yp+kTezRd2liVUuQSp+lXX8jGlDyyMH7bXo
         0vE1xm8Xtyr0d7Mjim9gWzINfpLvyGzDM+BhZ+zoLwi0PHTxolCR+VDu6REemmduScup
         P+UfJy/jmL/vS0CtKafDr18l3HUQwB3832pBkbKxgDxEB96ommp2s2L6/raHLz9tNHOS
         98Zv6ulXwEQYxzfjLy/ZFD2rv2LTPW3WWf2S9IqedYQNZzcei+UW8j/6RBIHcT+DkVJA
         3xfQ==
X-Gm-Message-State: AB4q+uGscQe/CVGHRWROc3ovQ6tHXQy9OUK38VhPUoLK5mNlA3RelMhD
	yKFq7MgUzcmCsG4WrZ1G8ygk8FrHm6XkJ/dcq6LnhfFoNnLdEOXkMD0afgczvnqcwanf93TeQy5
	nui8wX44fS1mfakB6KlvGAUucLhWlelgMvNGML67/
X-Gm-Gg: AZFdTZekWGLhAYduOPnTk2nL9AVSfiZbCwtAt4By2nhZwPZ1vk2VKqdKF94mceOgcm8
	9Lm7ZEy0uG3YxW8Edamqs3DuTQQH34DncvwS5CpmDOW+wdHpQQm7hhWo7SE1GMzuI0VcXJDc0X9
	ezrpoIggIZ+GmZLsL8ao5Yx1QOfEp1xK3rNIv7/Y388laTMZ2oXTOC6iEQI24kB4Rd/05uGq0o7
	ay/D83iAlRU6J2aMgP+gox1FO4e7xKfDcKPH9J9DOltfxRz9vY/f9PwyZ54glBAzYWGTumVs8cZ
	LsBE2H0Nfgilr+mq3zz8Kh1pMQDZ6Y0gTmtMJ8UV2zSbBcBJ5ppr20klGoeHC4tBX/kimIkLi2A
	eQk+aCzuIQRmF1wrEs2SXaDb2sh3BpCBJmGJ2c5T4VLMJG5BN0dnBU+Px+GARRrspVcb2BNp99m
	VRh2DzbGx6+0EVRrOcNCpnsCiSXIcCPadyAHhd+g==
X-Received: by 2002:a05:6402:c503:20b0:6aa:128c:36ad with SMTP id
 4fb4d7f45d1cf-6c17ad109e6mr26837a12.10.1796960804851; Thu, 10 Dec 2026
 19:46:44 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796769075.git.tavip@google.com> <31baf4e38865f9829479f9c3c55c83fc607e0547.1796769075.git.tavip@google.com>
 <CAHS8izM+vivbczGo1GPArBHJ39soM7R=c-QEzsDceazdFT-MnQ@mail.gmail.com>
In-Reply-To: <CAHS8izM+vivbczGo1GPArBHJ39soM7R=c-QEzsDceazdFT-MnQ@mail.gmail.com>
From: Octavian Purdila <tavip@google.com>
Date: Thu, 10 Dec 2026 19:46:32 -0800
X-Gm-Features: Aa3M54oJda0uaiy2zJKipI9hcgscA13ib7xEiGEP8Cm7AWQ2N16MrmGF9Idyqp0
Message-ID: <CAGWr4cR6WfQvw8g3D6zOpX9p3=By9b=nHzNfvKML6SMijeDN3g@mail.gmail.com>
Subject: Re: [PATCH net v3 6/8] tls: handle skb_copy_bits() errors in tls_strp
To: Mina Almasry <almasrymina@google.com>
Cc: netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Narcisa Vasile <narcisav.kernel@gmail.com>, Stanislav Fomichev <sdf@fomichev.me>, 
	Kaiyuan Zhang <kaiyuanz@google.com>, David Ahern <dsahern@kernel.org>, 
	Ido Schimmel <idosch@nvidia.com>, John Fastabend <john.fastabend@gmail.com>, 
	Jakub Sitnicki <jakub@cloudflare.com>, Jiayuan Chen <jiayuan.chen@linux.dev>, 
	Sabrina Dubroca <sd@queasysnail.net>, Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
	Jesper Dangaard Brouer <hawk@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>, 
	Edward Cree <ecree.xilinx@gmail.com>, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, Dec 10, 2026 at 12:53 PM Mina Almasry <almasrymina@google.com> wrote:
>
> Reviewed-by: Mina Almasry <almasrymina@google.com>
>
> One small gap in `tls_strp_read_copy()` right above this hunk (around
> line 437):
>
>     shinfo->frag_list = NULL;
>
> It replaces `strp->anchor`'s `frag_list` with freshly allocated readable
> pages, but doesn't clear `strp->anchor->unreadable = 0;` (unlike
> `tls_strp_skb_copy()` at line 69).

Good catch, I'll add `strp->anchor->unreadable = 0;` right next to
`shinfo->frag_list = NULL;` in v4. Thanks for the review!
