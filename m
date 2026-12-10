Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796933806;
	b=UmiQvmFmxtrB5KMTMIVsqV8NoOs2vGLjretqQRAjdnTL9+FZAXPy9Lh4qCBJRc8zTn65
	 AdnnWKB/fw+e3F6jIS9jLcQEiBKKghnUoPRPhLA/wl1eCzfVm9Cxpp9grO7aQWlmA7gWt
	 GeMUnJDmoSRXTqbipYR4AAkKgKDyBLKgaNqkOtpMSpnWJFjNzwrWodgJOjFJn9SBpA4J7
	 YlcpusOAI722lToOwebqO8CU2HB+MtOC6RoUtMc8TfWM8QNq6iK1K1HkteMajcOymJeCZ
	 r2aXzlTp1Qydze3TSCsa4xVL9pHDg8C4P4e9EN5SA6XRZLiRMqsSEVeZsUr1ZfN2X5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933806;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=npyGefl6Ie2x+PBruVnTbcWPVHNHmbohGwGITYrLF6s=;
	b=uUzjCnW1puUXS6aL2O6qeTLVjq9tmMQy/jWmCIImHqrqwCvnZ8cnA9ljE3rQGExX+t7p
	 K7YNAsUejT5cevWa1KMDm2kr+O6fITV0gJumolHi5+4y4nHvVMAOE1qyGW0wbApufK8eq
	 DBss/YymTsJHQEg3UBZxO9ju/B2ULV6k21fHD0IWJska9Vhguf4XypPLT3BgNzvIwOkYT
	 ZnS2OGLocfDF0xRhP8GLDz804Zx0qkiw8TWm8gtFpAgrjz8p50oADEJ28LtVp9+P3+3CL
	 5DZYvMCYJoESTr3D1f+pTAb4o5mlyifN/5W99CBSDXk90nIh6Zs7pFEp1b59TaR06dw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FmeUJdtr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA014606A31D
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 20:16:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA014606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FmeUJdtr
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b869ea8224so2643a12.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 12:16:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796933804; cv=none;
        d=google.com; s=arc-20260327;
        b=hJs4WTMW2VN146lqDCDuuxd1cnqa7W63PEclIySgrI38eKCYo/Ic9wLzPI/JOIu7Qq
         uSg9Gv1SsOh2GIzYoCfHBFZ13KYwVuiDKAkSKwCBgjxVFswvaEuyvrphnfQJDdLmOxb9
         mRl9w9PFVzYSsLMNP3S1wEaHDe/GUIudPTropiKMfKgR4Na9g+xTpZsK5Lk8dkFkgGPc
         5XuedYfuDVYYCyuCpM1hRTAZu97dpsmj5NPWeMPSW0vy3H9pxYVJNciuLxNS6VtDCrLb
         ljpJEO2b8nr21NGz2q42cnG5g9hhiLw4lpGrK1Fh0/sQT10NhwjVckyKCd1wvqqmemhD
         GQSQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=npyGefl6Ie2x+PBruVnTbcWPVHNHmbohGwGITYrLF6s=;
        fh=yFCUxzMIvTkcpnw81la0sOxX9rTFivUFLVZSNrdmZ08=;
        b=E5Y85u7E6BZvEBf60olyPEhgrZdb31cpPCk9xkjGGdk1+JyTmQriCCwDdln/VH3SXf
         n866z+WrYThLSbyZqKi4hz6jUVs4HqXgqHfFPm8n+ujQJ/Q2rOZRnnxzH2OY4dDl+Xvz
         60fk8W/l0c6GT9a6KO0CepY25607ORXP8igLKMPc1xxQ1Uh3N+BkQ6TKfJi4P5zQ1Ye5
         E51SYKwO7CAF6N6rolIDT6xITL70NftaAYq10oJHoqcyz0fVBm+l9YViJsAkCWuUVjvJ
         MIS0f0Lq+sminA9aRmobZSjAt5zGbypVaihEcLgijf6h2v12TlOxsZw/oPVT118og/cA
         /o4A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796933804; x=1797538604; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=npyGefl6Ie2x+PBruVnTbcWPVHNHmbohGwGITYrLF6s=;
        b=FmeUJdtrDkOX45b0nK5HT/lXltWHYoKFUap3U9jaBSwHkW/HgFA2L30xKhq2/GOFE2
         kjTPgMIevNgC8TKXWpr3yB7G+gYB/C+sQ5CGS6giiDTVSDiyFHjtbPKgp/xXaY1Cg3kI
         Zcd9m6poUOhwjB6ccXJuH4OwyXEW9u33fMXc+TYTuNGFyNC/hwM4efq2gyKG4KpJaRZZ
         Zj61VS0YV2nGOG3gqyutXHclZDme8PEPsPG4fLF8avM6gyg5jWL/OzhV5FzXUnRPkndI
         chnZ7amWrVfcFr6XgZHoxO6bDkvS7G0yhd6IIXogON7g9RTQ26yTD4oBXauTbFdgnJ7G
         Xa7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933804; x=1797538604;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=npyGefl6Ie2x+PBruVnTbcWPVHNHmbohGwGITYrLF6s=;
        b=q9E604gCUjIuTxKT5k6Sjuy3S6fYSggMd0PLUq8x1pbuYGcVam23ZX8gxadl6C/naE
         rI0KJkrTwXKCoeD36PuS3taoRULWGlmVVrURuwesLJHQakc258TDnR9UTvWBt9Sqhq9f
         KVET7GCYy45JLklBsL6lwxKe+p4FHeRWHNJsMMdib+s6aFwwIUBH+wvwl6qZXmGs20Hu
         2RDe7AFpE2pCcKCRTg+jVwMwKSCU+vCBILIzjzW+6QrSDFGmjs5zLFCUqC668QwnTRuv
         OA46toB766MeZZfBPdBZ++QfY96avsM11aW9PZKX3VsSAXoGO5qsPGbYP/+bNbUC8Isf
         Bayg==
X-Gm-Message-State: AB4q+uF7imoqkou30hxXwkS4APUWuoTQYV0oK5q5LRbLoMC40CqiX+hC
	lDhu6pwbcAV6YAMy+j/J2WmAOm5p2muZ1MlsJhgeRFwkfoqdfts4beqz1X5+uRGW5f8LRieCSti
	kFMydrf946pumtRUr/ktjGwTKl+2WCF2UqJajz+SA
X-Gm-Gg: AZFdTZcSVHTiAJ8dScaLOVLfY7c4zYUX6honMqFMP2cF5pw1kB18UEPyg6bw20ljFux
	OdHNlW5ApJtS0iYjwpOFfEOimbFpOR2Cjm4FAGICRDLVkUSPWeFdT7Qdz0LT1UbxC5RyLLpGfhd
	1JftBwIMk0kcyUjMoj9yZyUW4pWXOostdEeaNeWNUptbkO86MTfT7XmyC0xNdAqVl7ATDHXp/k0
	UEGOSk/e3OHXoUL/BMQMlx4MIoq1EnqP1vKFK6jbtIaSS9Fhbz7mdIeHiCKjg1KpRF7y8q+mg4l
	VRsHJWaWmOMjWe1JL/BEIsxXPcUPRG1udRq8NjFNZKQO/6tevcpS8/nFU4CtRcAPXkjXiLxLe0U
	GA2Jq9eS/aG0IptQVbIWYf7172FKmOke8cYzw2YA2IRgEpVpN6EYV+ldECQJ1MwyYnI/DO++ShF
	JbEPf7rBJHjHbueTxundAoLup6r4TeaJOpMoMJQD26e57GR7YspGbcHGwAr6tnThL5Ab/KMg4Gs
	N3GfxnSmr6FZI1f7T8=
X-Received: by 2002:a05:6402:a0c7:b0:6b8:7775:5154 with SMTP id
 4fb4d7f45d1cf-6c17a8376f1mr6890a12.9.1796933803676; Thu, 10 Dec 2026 12:16:43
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
References: <cover.1796769075.git.tavip@google.com> <cd72ed5131e75918d1c86c6deed85e7bbdf1de2f.1796769075.git.tavip@google.com>
In-Reply-To: <cd72ed5131e75918d1c86c6deed85e7bbdf1de2f.1796769075.git.tavip@google.com>
From: Mina Almasry <almasrymina@google.com>
Date: Thu, 10 Dec 2026 12:16:32 -0800
X-Gm-Features: Aa3M54pJmhOutIUBomi1WOU1gpt1PqHTxNEwD75tBmkop8anDWyjmfTfr3da4g8
Message-ID: <CAHS8izNkXj0HF-r+octVh0FLnmcoWfNm-5nWw+Skq43SpB+_Sg@mail.gmail.com>
Subject: Re: [PATCH net v3 2/8] net: gro: reset unreadable and pp_recycle in napi_reuse_skb
To: Octavian Purdila <tavip@google.com>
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

On Wed,  9 Dec 2026 03:06:57 +0000, Octavian Purdila wrote:
> @@ -681,7 +681,7 @@ static void napi_reuse_skb(struct napi_struct *napi, struct sk_buff *skb)
>  {
>       struct skb_shared_info *shinfo;
>
> -     if (unlikely(skb->pfmemalloc)) {
> +     if (unlikely(skb->pfmemalloc || skb->head_frag)) {
>               consume_skb(skb);
>               return;
>       }
> @@ -697,6 +697,8 @@ static void napi_reuse_skb(struct napi_struct *napi, struct sk_buff *skb)
>
>       skb->encapsulation = 0;
>       skb->ip_summed = CHECKSUM_NONE;
> +     skb->unreadable = 0;
> +     skb->pp_recycle = 0;

Much cleaner than the page_pool lookup in v2, and lines up nicely with
napi_get_frags_check() and skb_free_head().

Reviewed-by: Mina Almasry <almasrymina@google.com>
