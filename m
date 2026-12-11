Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796958100;
	b=ed26OK/SpKK0oLnzieeBFLWaiYG5/4gRjfJcnHyz/8XCn7/ikdWRelYPKBk+bznwKnn0
	 k4126GNLfV5DAB4tMeAzqM+WG3ErJ4fGoUUphA1Xewh+cLDJjIlGAGC9HyhvkfgaxocjH
	 8ptli/aJ9bneKzuUAH8EY/Uvclt4beLoiAObXT5J5mBOFf9kk8srrPEx1hX7ouTpTL7yx
	 7XettyCz7GQ8Melw57x8CW1tEXMWqk4czmZsVJFTb2lvmddM4Gnebycv2dkiGPQIdpm0O
	 UHNl8BUpLP2/Rb+IsWt7yOjNQEMISdqUAJI7KgdVxZ2ZiM6knpKOKHwoeAtk8lq5e3w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958100;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=RU/YNBfcGpqQ7tkQAvzn42F5Sb3fwjwg5Yf2BDiQ5io=;
	b=NYLaKwip7+buTtvgogk2sx+HuvRh5rcxOFkW1UQ6G2v/wQXMaHOSKDcleHjIpg+GfkiI
	 GW1VBlOP9QaunKlpjVsKOazJF87UXVo5+FRLU4038GIREtW1h02p1/XrddUO8R25s8nRe
	 F7SLVYEREo22CAWIbmFUICsrrkILnKpb8bXE57uvw7x8Om9kCzZ4gu9NEOh+lNDx/z7es
	 mMdh7i36L7UWw8F3oXxTZgHFr10pSJMxiOD74N59/BSF8wZGMoYY7y2rl0y3AVAV0S4lP
	 q6jbRAnbaWeL2pAPzUKYv58oUfHJ5UqkpT5TWB8ouc7c4SUqIHkfJOeS0Y33QdWAeUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YiQvARcd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 748ED606A325
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 03:01:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 748ED606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YiQvARcd
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b869ea8224so6210a12.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 19:01:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796958099; cv=none;
        d=google.com; s=arc-20260327;
        b=RmWZ6OftV/PnEVvjIjH1dQXFifpiisX+0JNIdL4j4tD6y4ILxjCg+gBCac9QvArMRv
         GkLqkYMxiuBzRWmJUj105B28+e7duYueIYzNaXiOUATI17VFLr6+dXBFp91W27k13KX+
         sJUn4mV/oh26n++42YFBvH8BUPPG7eNw/3xOjqZcA53kpsInzrqNzynYOxqeh3/7c0Tv
         vP0T2PphOwDzJGuwzIgbg5HygcI7M0bKy1yCsGDGRNsHY5T2m9tp10rz6UAGh9BzTvhx
         BFlkrVijYdoSKo4bjn3tTZgSDr7AD8gvRJoQ2z6yrikdohL1M6oCML/rtYrLqXFwn7a9
         q7pg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=RU/YNBfcGpqQ7tkQAvzn42F5Sb3fwjwg5Yf2BDiQ5io=;
        fh=CqiGJN84/QEBveFE3/zouDJDf9L9T0IRcAwsdE4L/xQ=;
        b=pn6GsVnVdtpdO5V5TFtE7gsXZCiE2dr6sc1xmzymjbTAgYIA8ebDuJMglxPkBVOhry
         +o7qvYLIq9uLeb7b1or9IXCdVDro5MzlKoJU1Rh8O4H9ZhZSeuM0kSXlssqjxiksyw9I
         Hb6XlanE070XTrNq9OT1P0+2Mg9/x1yCdGD2kX1gRjQi7T49KcjBT8iX2LIcsoJzqp33
         B8cYRTbNbceOti6dFZAv35f1W7hg86GLZ6+h2A+gaJ659/MuaVT7JPcii8jfEh0TTjyb
         wyV1166nh3ZNzJMt+FVUBTxmBlbGPpoJyBrs2gguIRzyzcntMoCV1xhEcMxEa+MpWKY9
         VFAg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796958099; x=1797562899; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RU/YNBfcGpqQ7tkQAvzn42F5Sb3fwjwg5Yf2BDiQ5io=;
        b=YiQvARcdZEJvr3pjsnKJ8YwQGXHynpecDnkc18Emk+vy/33Tp8VBprLKrENGhx72bd
         UdtKmXxPAXPuNYPv0d3YHixp+6xZnh6CxMv2HMaONiB8CNEfilKo0tLu6DkHlwlOgj4l
         3ckGao7OQ2B8dgYkT6tV0pgIAYmixKFszn25bUsNonsk1R2aGVlAOscCF/AEjVhSQAY8
         J3HRLxTVoV+p3+qwcXJejnJpvli0Q0NG1Roqwq+VQlM75er3DhBoGKow8EUmloNYOgrK
         eLhIf0noxTqTHXZSBZlKsIsjjuAwgj49HxR3n7fmKrybgNtq3u+8LlpFNYG/QVs3kBs+
         pz8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796958099; x=1797562899;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RU/YNBfcGpqQ7tkQAvzn42F5Sb3fwjwg5Yf2BDiQ5io=;
        b=nVkKKAe7NkrDprlLzXZZ/gGCv0Y2yrTNj2Z3yqMFG5kKRGFxLU06Qaj0jGtB443aSX
         g3ifHoYBsNnDxBw2tkD6MZ9wLeoA5fKOzv4rpc7o8cNm1MOrVcbRxqWpCV5Vh2gXaXWj
         r9/hZSLiWI76vp7WlI/FGrGCorHDq0Ok4DRWpNEJe2POg6atThyv/WTWsvtZ3tjY0QrQ
         mcrBvsljDnfeI+uKArQPjTZkxYXB8cMOggXjWCWVMK+KsybW8cSqhD6NGYz/0nxpAcsb
         Tw6xW1RejVJCxgJXljwQqKOGBoiJ/lsKQ0KLFWKD6+/4/XTKZgKZng7frf93+2/r11bu
         Z5Nw==
X-Gm-Message-State: AB4q+uEIqG0dJUSGENDlvmrrWAGOWCDcwYPY26b4A0EMl/1sBvAnwVkV
	C0S+3z+4eIaGIcgl3NYmQQ7SCiREVoKEXsTRaplbURJSkzDI2+HPOeIGQW/YcUDqGPQMbR3iUaC
	XJ8+2SDL3U8sjBQrLHoSGDaKt1QjS+AAL2C2MgGr7
X-Gm-Gg: AZFdTZdv9zJMd2OXOmPg5UaGrbSjVLWq13HtHWVScxvKs9XC2dArTbtdIOritnEp5QQ
	QMgOUiQ67mkhAvVy18O3iR3b55OY/uGHZe21e3CxRw2dhShN3QKe242PSjF1N89scxKhZMIfC/o
	kPaoGjQBT4fNZo56vtWJhqhvO8q8EnDw3svVc2KlmewerdEw2pRQm7nkjsRH9yfSyjR46BV5ezb
	taQRhc49KAXqzXKT24CLirmZctjh12cBl/ZkeuPpYIqxE3MNUfP0+D5cU1ca8AcaUsgbLXOsao6
	o8JWIcb8XnXswE5GsdKMvMvhKceRhCrGJ9YnFClm8MB4gQzn8MxAZ/M3qT7A/hL9tTDg98qqn3K
	lDnIw9HTw2RItOcc3RrmjQSVVh4ps1bkDR8jzfU7K3NPMK9GktYqIh+/vVOmwSHfcXOzawGo1uB
	dGBPusjOqyCbP1+Mh8
X-Received: by 2002:a05:6402:a6ce:10b0:6bc:c231:f8e2 with SMTP id
 4fb4d7f45d1cf-6c1c458b79fmr10221a12.23.1796958098393; Thu, 10 Dec 2026
 19:01:38 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796769075.git.tavip@google.com> <bae034d4eebf2238ad162f11b6a3a2f8afd8618c.1796769075.git.tavip@google.com>
 <CAHS8izO69373w4yb07+KBAq9_wo1XufzGYkz9zmVzDQ-o2HTPQ@mail.gmail.com>
In-Reply-To: <CAHS8izO69373w4yb07+KBAq9_wo1XufzGYkz9zmVzDQ-o2HTPQ@mail.gmail.com>
From: Octavian Purdila <tavip@google.com>
Date: Thu, 10 Dec 2026 19:01:25 -0800
X-Gm-Features: Aa3M54puMWNkbjYPH6nnhm-Y240jPMr28dessCgn-y_fGr8-PwB0hzYz6XJUO1s
Message-ID: <CAGWr4cTKO85r9HiXLc5+F=nojfSZCi5VA1ChfLU=SEV1fz1Y4w@mail.gmail.com>
Subject: Re: [PATCH net v3 3/8] net: gro: do not merge skbs with mismatched readability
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

On Thu, Dec 10, 2026 at 12:21 PM Mina Almasry <almasrymina@google.com> wrote:
>
> This check is probably not good enough to guard against this bit:
>
> ```
>     } else if (skb->head_frag) {
>         ...
>         skb_frag_fill_page_desc(frag, page, first_offset, first_size);
>         memcpy(frag + 1, skbinfo->frags, sizeof(*frag) * skbinfo->nr_frags);
> ```
>
> We need todo something to avoid hitting that issue too, right?
> Pre-existing I guess? But since you're fixing the mixing...

Good catch. Changing that to
`else if (skb->head_frag && skb_frags_readable(skb))` will make
unreadable skbs fall through to `merge:` (chaining onto frag_list)
instead of splicing a page frag into pinfo->frags[].
