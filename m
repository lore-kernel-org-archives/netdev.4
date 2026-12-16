Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385846;
	b=XcG5gbXIwAtv32XholZxyopD6txATusd2lFm+3MsuK98C5l7uq96xhdI36eN2rdbZ5PR
	 tKrMgEXQMLWl5tzRwQCT9rUDSIH4rd91Qd9hriMPQAI+xiwoVbbiGK3W34u6gxkSxCX3F
	 Ve84zgBR/1CmyIaXMXaRNMn+JsmhMdvY+FuzUSzrm62sfnzXsVkkrBSABSP6t1UKrSHb1
	 cdmgcBjyvstj5uVmf3AWAohOj3m1mrqD4k8FAIYAwzNLXAmfz1mTMD35vmZsGb4MJEBV8
	 w3W3sx+dgIXMmtToymqM9G9f/YIIxLTicYJN2b+o+x/DNy1C81PagM5QrFDtRWdWtKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385846;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=Zcdv0IS9jadve02piT7eOtnmsj47YdP/ZPishEG/D6s=;
	b=FM9ZxOe7e8ycH1KvZB9rqvMyf7klFYHSWI9jm9DTuz0PQAbZiz2o0yMNZVPl6yLs+5fX
	 nbIjrBZwCEjsKISOBhGd5L2nAJsD9iULBiBSdwjVSTUdGafXA/E+Ccj7bqDJ91J3sH9hu
	 cOLBk+oLlM9StGFCDhvCLy0mpqZLY7SiUtNipmMAe4m7dM7Aa5mDZrrQ5wXwoAZICsWcf
	 RIPgipBSFLktrAngvAipyNbIEOa8yphdrmLa5iXb5m5v9hlbgaPk7AP5p8P0jg/Z1wzrf
	 9HFk7bvbfy9CSqU4LvGq6PKHB+qwaDoj6ReQCrkRU1p9yLuD7atQGXa/JmJ3+PlqjyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="EjmGrq/E";
	arc=none smtp.remote-ip=209.85.222.197
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D49B7606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 01:50:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D49B7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EjmGrq/E
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93909014c85so276033585a.0
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 17:50:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797385845; x=1797990645; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Zcdv0IS9jadve02piT7eOtnmsj47YdP/ZPishEG/D6s=;
        b=EjmGrq/EpjEFLeyfRChL0D67Lre8NKVd/a80Rx0Jl5pRrtTZSH4/TGZlby1uJD6iZ4
         YBhX+i79id6U3fglmU7jvwMeHVu6BWZRctm7W6ZDYY6JCPtpUwI6f8Msf3nHesmJNR0Y
         CLY1n7mcjIu/XCiur4qm/2F/Rl17E7PdL/3tCTmQ/hpTBR2U/ukbEDyr4PMs8IS0O0c8
         BcjF8kXRj5mCbgRE6RTnp7KsQb6Pl43JTHgUmgec/ESy9UEkSggPUIDXplU6w59/0AxL
         qqM9ndEosvp4p/CjdORWibf5QEzZ5kKH3aMFq3CaIAWcWnQaloOTH2MC9ip3sPlTtcdB
         PIBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797385845; x=1797990645;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zcdv0IS9jadve02piT7eOtnmsj47YdP/ZPishEG/D6s=;
        b=SuosIUHnha0wbN3tvG22AgN9Q9F4vHgtxV8uKhxXOcDAMVweVDuhO3xXfRVn4EOPD7
         tn5g3uruFP1hzYSw4T7TfHTjNRRZkfsr5HfBJgInGPXjlOMHbbdEYzFzDKIb/gCzoQbk
         NHiWGXxb4yjUsP27nOSTPlggsYCc34WvFsD3GnpUBT0SmSNOviowboJNDGf2/8IjtSOI
         itBhaxuY5/mw2zYLYlnH63/HnkrXkeU/fH0o3qfr7El0yYv6/Ft6ff3lfJwLhzSVZwWJ
         IuRhW7Qmo7nbk4Jx8BYkKnIUSucCgS0h7ZUxAtJM31K6YosRdZ+c8y6g981m8Ruw/9SQ
         QWpw==
X-Forwarded-Encrypted: i=1; AL+hErFegj5HxFfRjLNmVYXp+ubMxNp9AcLFEdzpTaNKG48TrgsTt2FrZZa6pcWlgy5B0Q6QU0q6hqI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWijkxE9V5pyqW7tJvZhQWMGy9lKzAE1oONiFYndpET3JJm2Ii
	rkho6GIt83ErNReyVRcLg05tiyKo38GEDYt9DwfgxAIBL+UL37KaaiKhWPxtKRr3j7YJXyyoQvU
	CbiFM717dfA==
X-Received: from qkg54.prod.google.com ([2002:a05:620a:9536:b0:949:3aea:7041])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:294d:b0:93f:18ba:bf78
 with SMTP id af79cd13be357-94d48c758camr223666985a.69.1797385844442; Tue, 15
 Dec 2026 17:50:44 -0800 (PST)
Date: Tue, 15 Dec 2026 20:50:43 -0500
In-Reply-To: <20261208064041.21819-4-zhaogongyi@bytedance.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208064041.21819-1-zhaogongyi@bytedance.com> <20261208064041.21819-4-zhaogongyi@bytedance.com>
Message-ID: <willemb.2a642f9c61714@google.com>
Subject: Re: [PATCH net v2 3/3] net/packet: reject oversized skb head allocations
From: Willem de Bruijn <willemb@google.com>
To: Zhao Gongyi <zhaogongyi@bytedance.com>, netdev@vger.kernel.org
Cc: Willem de Bruijn <willemb@google.com>, Jason Wang <jasowangio@gmail.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, Haishuang Yan <yanhaishuang@cmss.chinamobile.com>, 
	Narcisa Vasile <narcisav.kernel@gmail.com>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

Zhao Gongyi wrote:
> packet_alloc_skb() moves payload beyond the page-fragment capacity into
> the linear head. If the resulting allocation exceeds KMALLOC_MAX_SIZE,
> the retry in kmalloc_reserve() for pfmemalloc reserves can warn.
> 
> Check the final aligned head size, including device headroom, tailroom
> and skb_shared_info, before calling sock_alloc_send_pskb(). Return
> -EMSGSIZE through the existing error path for oversized heads.
> 
> Fixes: ae6db08f8b56 ("net/packet: change packet_alloc_skb() to allow bigger paged allocations")
> Suggested-by: Willem de Bruijn <willemb@google.com>
> Cc: stable@vger.kernel.org
> Signed-off-by: Zhao Gongyi <zhaogongyi@bytedance.com>
> ---
>  net/packet/af_packet.c | 5 +++++
>  1 file changed, 5 insertions(+)
> 
> diff --git a/net/packet/af_packet.c b/net/packet/af_packet.c
> index e0ebd0627509f7636289f1624ad29749e1457ac1..7adbfb36b569df2f3a42431cff9103ea8abddf9b 100644
> --- a/net/packet/af_packet.c
> +++ b/net/packet/af_packet.c
> @@ -3020,6 +3020,11 @@ static struct sk_buff *packet_alloc_skb(struct sock *sk, size_t prepad,
>  
>  	if (len - linear > MAX_SKB_FRAGS * (PAGE_SIZE << PAGE_ALLOC_COSTLY_ORDER))
>  		linear = len - MAX_SKB_FRAGS * (PAGE_SIZE << PAGE_ALLOC_COSTLY_ORDER);
> +	if (unlikely(SKB_HEAD_ALIGN(prepad + linear) > KMALLOC_MAX_SIZE)) {
> +		*err = -EMSGSIZE;
> +		return NULL;
> +	}
> +
>  	skb = sock_alloc_send_pskb(sk, prepad + linear, len - linear, noblock,
>  				   err, PAGE_ALLOC_COSTLY_ORDER);

Instead of three fixes, can you move the test into alloc_skb_with_frags itself?

It is a necessary and safe precondition for all callers and indeed will cover a
few more callers that do not set explicit limits themselves.

Also agreed with the sashiko finding that this goes further back and is should
cover older LTS releases too. A single fix backports cleanly. A single fixes
tag too:

Fixes: 2e4e44107176 ("net: add alloc_skb_with_frags() helper")

pw-bot: cr

>  	if (!skb)
> -- 
> 2.39.5 (Apple Git-154)


