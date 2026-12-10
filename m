Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796889860;
	b=x3k7yoDGkBBo+VD2FkM3BzufP8MmvvFZvLtAY9WGcDKHV4WcJE1XdLvshYjaT6dn3KjA
	 YKPJdWZk7dCA5r8YKFHNMqJP7XWPisGAml/rnKD0Yh1TgTviG2yG71NENR6tlVpSoGU3X
	 JRoHrlFokqnIstWCuT+IO1Va4HZmtLsT3ZMAyWeCljrYp3T/ZGGvKQpKtwOgOHP3ES6ZS
	 pva0dbkbqntXy2BuK2oe3M1eL/uDSS8700UYql17tQ1mUIE2+pfUmG26KfwIuXpWx07Ib
	 kDD7oOtQkSdueABEVIoDPMwh8C/VIquhJgygfJpvgjJgIKjxuSP9DKd5UIxUWJjPLlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796889860;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=v1NQFfjq/m3/nBdEogHpS4qomgUX8coSCffsAVnhPp0=;
	b=lc3aSAspuMWqAzCXgPasqcKhXGxq2V0bnoTZRrnpaWbCyhouILgZieiiQ0mjOiB2tTNu
	 eW8GIG+DMlzt1zC62ZP9BIFKBXGvNior4X+cUnXTa1rlFJJvp0HAjNTXNgLFh2JmJAFgc
	 M2Vb31p3xbOPpYttvApNItoeSwRmwWc0bPcfMwlSs7d4sHJhAPfskRyrc8SdJWtFihpeT
	 6SkJAeq1RNhlcsQsoXJxKDwBPWnfnWdzws02QQk8SPfWnqe4P0NbJCmdLvF8FmYSEObJp
	 /MVk83n7SalA8gvzVHhp/lDCHYbyEg4b4uwjjn3RlLku0AHTHwgjIlkM/qO3snt/J+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fgwveeOP;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 667F5606A31D
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 08:04:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 667F5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fgwveeOP
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-387609bc451so670976eec.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 00:04:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796889860; x=1797494660; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=v1NQFfjq/m3/nBdEogHpS4qomgUX8coSCffsAVnhPp0=;
        b=fgwveeOPFaASXaImGp9skVlCVlpxgPQ9Zfl4mYaeWU+b6OQLQQHGZiLkDHUaHys85+
         2Kid5l02i92KjcrlLdYmrJJCPEk84M/x7DbxvEIHHqQo+uc8hYvN9qF3raoQM2yTa/js
         9bFliVpkjhNHvZew59VbRo6XU9FauAw25T7n10rTsWwfeLDuYEXD6SPbsrT2wyvIXmU9
         PwNXE+O20qio9bq+Q4b9RY5nZS3u2AzmkfqIX9rBFofpW/nkl1uulOzTWSRRWHxUG4o4
         y9lyxRJcgH5VaDrjaLWH54QCmfbWHRLb3PkIuoUfW/Zvz9BcQAieIInHglcuxoX87aKa
         qhZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796889860; x=1797494660;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v1NQFfjq/m3/nBdEogHpS4qomgUX8coSCffsAVnhPp0=;
        b=mjUr0Wz57p4bH3WaCjDxFyyheBu10qTasgJlz3s1hBrhRpWKTNnZafnRsaiSJwTVPt
         7evS2ucxs/NAf+wKHmZRX/bXkupu6kPIFK0+533GibUkcf1IZ2YnYB90TrfuUeQh8TF3
         +qo5Oi/3dMhPdFW8K0YKxjdp0ABB8jTVwJDOmrGzk33OQjb4W8tYK+LpjYrpj+67q5il
         Evjw/yS6lTmvu6XbTZHfIddcYNvYrHB5BuKkEMLG83ZEZBmLtznQLT+r9tp1mhR+67Bk
         SI8BKbgg3J9qkE82wEPOfjVYaEasVBAMPlXR1xk5UJE1th386vMH1ZJel9HOUhJORgpQ
         2W0Q==
X-Gm-Message-State: AB4q+uHXO8gEi/pRyyO4IcvqH+BjVslFFo4ZosQITMHhdYPcroNdysA/
	N8koUd2RRoagEUzrX/jaVJnJ0CPvQLQrG3pE2SQoQrgWQdKGUXQS6UJp
X-Gm-Gg: AZFdTZdwVPaT5ZdxhCH2jt7Q+T0JwigU8wNcnsFp1PV+bUidlF1mDy2ZQbbxXU9vjmj
	rUdgy65pYH1L2GRd2bWS+lv0EY3SnddwhfHjnBWTXAzX3Z5KGlHJ/RLi6j5UjxdxxeTHMwjyItY
	2OZ9I/iwWEJ3cpDZSPlYHgn5WODz6cgVU2mPIM3Qsf/RIkKWU3zE/3W0TYer+XOcYUmoSScg6N+
	Nlt1M7MIRs9i1PPA6kTehM1tDDlhAGL/48Y3Pgn/LYbN9EEMrfKfUYzXPXTqSSvTHCYq+k1a7VI
	7ACrSOVAoJYusVC3MUWAwgUtAKEC5oYiJkBnSK2WJW4zzchJ4bm4QuAaKRrtubb6yxiwD86C1yK
	JCUjNaqN+bIjdmJ/deEoGZCmhv+ZfR7+vOM6nUWnUdPiyeJtEhUyjyRVY/SFMPVgBYYuaMHp+aQ
	GcV1n205JlwqfdRw7FFH7OPxrFaJNrCiiuvF8ySDawD5X0/R8Vkn1Fbswo8XOmhjX0n2/YLyLYp
	KLpt67aYxQy2LNSjFJ1VXZeCidBdfqqqHY5cZB4w8wIlW4VaBZ+b/aI3nc2HuquANQfEI1ugEgr
	k0bdWcd6TMDIS8yUdTM+8Dimk6DoLWw=
X-Received: by 2002:a05:693c:2207:20b0:382:2ae3:b1d0 with SMTP id 5a478bee46e88-389ccbb7719mr1795877eec.13.1796889859414;
        Thu, 10 Dec 2026 00:04:19 -0800 (PST)
Received: from gmail.com ([2a03:2880:9ff:6f::])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becad15fsm17178257eec.2.2026.12.10.00.04.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:04:19 -0800 (PST)
Date: Thu, 10 Dec 2026 00:03:47 -0800
From: Narcisa Vasile <narcisav.kernel@gmail.com>
To: Octavian Purdila <tavip@google.com>
Cc: netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Mina Almasry <almasrymina@google.com>,
	Narcisa Vasile <narcisav.kernel@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Kaiyuan Zhang <kaiyuanz@google.com>,
	David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>,
	John Fastabend <john.fastabend@gmail.com>,
	Jakub Sitnicki <jakub@cloudflare.com>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Sabrina Dubroca <sd@queasysnail.net>,
	Ilias Apalodimas <ilias.apalodimas@linaro.org>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Edward Cree <ecree.xilinx@gmail.com>, bpf@vger.kernel.org
Subject: Re: [PATCH net v3 2/8] net: gro: reset unreadable and pp_recycle in
 napi_reuse_skb
Message-ID: <axpc4ydPE1k/ezUA@gmail.com>
References: <cover.1796769075.git.tavip@google.com>
 <cd72ed5131e75918d1c86c6deed85e7bbdf1de2f.1796769075.git.tavip@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cd72ed5131e75918d1c86c6deed85e7bbdf1de2f.1796769075.git.tavip@google.com>

On Wed, Dec 09, 2026 at 03:06:57AM +0000, Octavian Purdila wrote:
> Drivers using napi_get_frags() and napi_gro_frags() cache and reuse the
> fragmentless head sk_buff on napi->skb whenever incoming fragments merge
> into an existing GRO flow. napi_reuse_skb() resets per-packet metadata
> on the cached skb before the next napi_get_frags() call, but does not
> clear skb->unreadable or skb->pp_recycle. When an unreadable or
> page_pool-backed skb is cached and later reused for a readable or
> non-page_pool packet (for instance on a shared NAPI instance or a driver
> mixing readable and unreadable descriptors on the same NAPI), leaving

Are these scenarios currently reachable, or is this theoretical?
gve reuses napi->skb and can mix readable and unreadable buffers, but
as far as I can tell an unreadable napi->skb only got reused on the
header pull failure path. I think patch 1/8 already removes the only
way of hitting this issue?

If so, it probably doesn't need backporting, so maybe drop the Fixes
tags and target net-next instead for this one? Either way, the code
looks correct to me.

Reviewed-by: Narcisa Vasile <narcisav.kernel@gmail.com>
