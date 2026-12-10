Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890068;
	b=Y0Zq1uhrDzvshKmSFrCGDWs0Is78MlNOdBOamXG6m1k3UUEaApEYgH9p5MvrEUUFwW5A
	 Kbgin0MV0ZJY56XttF5aExINA9t43ayA3HA8eJ9pHM9utaxKayBy2hVi/dh+BQzxhoKMD
	 aDmij3vFn/lzyJnHfsi845J16KQvu1Sy2aFNPtmj6mYEGK1LgUWrGbrny98Rsl6BRT1PV
	 SCSlJf/uNgd7gupdakm8b5N2UToT9b68+BiE3Ba/2cyoPYDMlPsYV+7vY93GFgF/XvFOG
	 fenNtu14hLfZsfrerGcr0cT7S7rZFMIO5zdF8+oFoq6tl3z7j9mTaAt+bwiIu09WE/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890068;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=qxILVc2eQM0fEIjQFmGWnh2G9wscKbyn81xQgE71RB8=;
	b=JrqI0zrUKlb3HrgsuO8P7cSYinTgKtDQJeyByEsraB/+YYJylQAzY7knowUf2v+EDSe0
	 QX2K2oCHWndkcoGC9IQx0W/psFm0NTzo7X/zLYx142TcLQ/6N8rETPTYUtpW15q0vo5TU
	 gmOw2tLah0Pm68vlzbhIGx2FieYzee/D9jaaO9sn+MRsI0sZBhRio1NnHiIaBCQl4+VXf
	 wq3kuBUr5Ch9UFbBpZbm+I1rPLyZBsmKB88iGjYYwPdW9NB/Gu4//aZ7f+Rojg92n8+Zp
	 hVGfOSTBffi8v3gbGH2KX40b/88lWXMIXeGNKsKOKpUlomUC/Kcbncvk90zr+ro9GRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mlcuoy5r;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5D26606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 08:07:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5D26606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mlcuoy5r
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-33fb4680717so892841eec.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 00:07:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796890067; x=1797494867; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qxILVc2eQM0fEIjQFmGWnh2G9wscKbyn81xQgE71RB8=;
        b=Mlcuoy5rzLTGiLg0VV/JqNP60M5Q2hGqqYDtGSMGuDNd86W0JthZInC/BG9B+0Nuwv
         e+pbNOLRDKKWcDp9eMoQ/IpHROt9Vjl3s/8J9oO2Anpg6ww7PWYVWQ7+iC2qUkqgf99l
         4v03ChW6OUjqBEIwWK5w+HMjh2jmuLp9NDdus7EIaw+T8sg6o/JCy1WA1HjkY07m7zvB
         B9t8jgSlh+LlIIOkhrsuyAcyTGuPTFBIYRo9YIBP/vH04xO6DSME3xslV2dE2yhaRAxW
         PAsa1sLGmWgWcXgXIuoiS9yoc+avdD8BjHCnBhInZdDTJ6GLKD3I4KVSZCPjbrS7rtr6
         fFDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796890067; x=1797494867;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qxILVc2eQM0fEIjQFmGWnh2G9wscKbyn81xQgE71RB8=;
        b=JlMTPsTNca2axeE/aF9IxL7gcJdYLOKuSgsMrmFgXsJX4qgfXJN1axKxPDv5jgoVN1
         ShB0KKrDDU9rUOc8KtCg2MLtrcFpBfjw8PmB54g8dsF3ADUnGCXl9+mb1f0wrvGiMU9R
         sAcd4eeUEdI6/hDfy53xCZt5Tg6ZP+HPpcfFDGolF+UlsjKDQatsBFaRYCoayi/4VnBP
         cziK0X3X7l9bTRLRuZW8W1hoemrM66dZkpWR7E/RYgSAJbRY10tyfamQ5GZtKSFkIee/
         B8HEncJ4/6xMADmZaIJgrIU03XZlBlyxUgw9WpETMcqZ96fJGTTR4a1VAoo/8aONblgM
         XBIw==
X-Gm-Message-State: AB4q+uGGELJ1eUOnexR72JJBbp8B02za795SdlZqS20CaDUFb3V8XVOl
	LcLA1pjeZ/WwQRrnLs7bGC+zmAqJhCbN26PNlLRpaFObeGVZmDkca6Tc
X-Gm-Gg: AZFdTZe5mUP6grEAOCcy4Zq8hej7j86h6chsS5APaRcPuwQol0Vim6V579zNdXF5tQ3
	nWJNx2HoEEcJqB846YA3kGxYJpzoi2yYCGeE0TlcRUwBnyBwO2UY2qf53FMyO0yY/2bP6QEVrBN
	ckqnzIBlBLjCeuJ8gGZBdId6zxL7ZQZtTnBKY2yVg/iKgebrqsWFVSOfLXye5/MkWnDhLp2wpLU
	G1Ji8NygrfWPCLyMBefiVse9hiSg0hm3LBeJMENjqjtCjecpVH9YhBDX92D/3mixZHHe+2OvWyg
	PG6oZRq5dfPFgPdgFDmilcxtIsxvAvzOG12kSWfv0FS+3NNblZlgef3bBu+JzvQSYoQxFLL+uvz
	zs3rHPYnx1PX23zgZ5YoTt0sO5KNCnwpcFIUeVz4GBUKtqeuHxhkVJTfc631kB2p/WnK6oo6mKY
	zVC5XmS5GIq7OorSkBQ5hgzg2uMC1npT3nb5SNggvB0vfzn2cqxSi+twbcuAMc9/Wf9p88XuN+f
	Afv5MjaeBPy9kKIv3WpEN2UevES08rbz6vIgfnfTbbdyiMzJmHBZCsKT4DosY/LR7qtwHVAdZVd
	n0nvEJ525TnAvK44+hOFAE2Oi6p7a44hzrAGKNWWSXVw/Yc6qmg=
X-Received: by 2002:a05:693c:40d9:b0:386:e392:5031 with SMTP id 5a478bee46e88-389bc344728mr5826863eec.14.1796890066697;
        Thu, 10 Dec 2026 00:07:46 -0800 (PST)
Received: from gmail.com ([2a03:2880:9ff:6a::])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef23c2fsm17637799eec.7.2026.12.10.00.07.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:07:46 -0800 (PST)
Date: Thu, 10 Dec 2026 00:07:44 -0800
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
Subject: Re: [PATCH net v3 7/8] net: kunit: test unreadable net_iov GRO
 handling
Message-ID: <axpd0OnDTQTbFnul@gmail.com>
References: <cover.1796769075.git.tavip@google.com>
 <008e670824d66680217e1954ac972706457b4a90.1796769075.git.tavip@google.com>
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
In-Reply-To: <008e670824d66680217e1954ac972706457b4a90.1796769075.git.tavip@google.com>

On Wed, Dec 09, 2026 at 03:07:02AM +0000, Octavian Purdila wrote:
> Add KUnit regression tests in net_test covering unreadable net_iov skb
> handling in GRO:
> 
> - napi_frags_skb() header-pull failure frees the skb cleanly without
>   crashing, caching a dirty skb, or leaking net_iov references.
> - napi_reuse_skb() returns the same cached skb with unreadable and
>   pp_recycle cleared for non-page_pool heads, and immediately recycles
>   skbs whose linear head is backed by a page_pool page instead of
>   reusing them.
> - skb_gro_receive() and skb_gro_receive_list() reject merging skbs with
>   mismatched readability even when both carry pp_recycle.
> 
> Export skb_gro_receive() and skb_gro_receive_list() under
> EXPORT_SYMBOL_IF_KUNIT() so the tests build cleanly when
> CONFIG_NET_TEST=m.
> 
> Signed-off-by: Octavian Purdila <tavip@google.com>
> ---
>  net/core/gro.c      |   3 +
>  net/core/net_test.c | 368 +++++++++++++++++++++++++++++++++++++++++++-
>  2 files changed, 370 insertions(+), 1 deletion(-)

Reviewed-by: Narcisa Vasile <narcisav.kernel@gmail.com>
