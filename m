Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890013;
	b=IuLme5VeHOsHi/vFB8yF0QKllFlioTbLBoKBg5TLJ4KsRRtLMxk1uptbro0TkqCMrRAl
	 B9obye8WHTD4tPArldkEZGDi6b/kmbjs0oKLufQjWVz9vw5yi2X3VQy01433eFg/17uZQ
	 AMc8gjKLXjB6g+SsiiwdnXOl/w0FUv6wOsROOw6nmAcO27pb3uhR7tE5HFerJxLnWpTNF
	 8p3bP5Jp4hyW5l5r5R5Jlhk7QcxR/XW2Y2VgPI/bw+eWa5sC/TV+JgBYxtK97HoiXjCMN
	 a9XbDa5muW46qI11Kp996r/JNu3v/9URsVQAwhIssmOanSwKf4gjNgWqNu4nlu68K5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890013;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=gq3ByLhiLWf/4d+PjR5fd5VlER082IrQcI1gKO4cn+4=;
	b=e979k1uh0BHqQfpOQuTRq+naZ9vPsIgs5CnxCnWXIT3+RHy478glrHYdS3dKRoNCpL+b
	 Ytx0B2QjqLQOiHtbb2Cn23AJ2Ohc+xfWL+nuq9GmyjY5F4p+Rm4Sz+/PWILQmzI7aLR3X
	 5rrUKkMkUVmIR5nFi2WfJLYrK49AS8wGu5BQwKLSxJ6Wr3fxvWu/xOEvHGFV+uY5UCfUn
	 vjlmg6usggEC/sW7EjlZPL6W34kVZ1M/+qQ7MMUrU/2qDRu/VLNO+sZ+jE/4N8XEhGp46
	 vhJuDGvzbaPlnchI23xZo6fR26gJIwiXcAUYRgy5dn4OSEX+STu0eekhwt1kU8fqCnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XNVyfdsH;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B053606A31D
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 08:06:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B053606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XNVyfdsH
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-386c336eab8so781284eec.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 00:06:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796890012; x=1797494812; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gq3ByLhiLWf/4d+PjR5fd5VlER082IrQcI1gKO4cn+4=;
        b=XNVyfdsHN+0b3kHwznqQe3po9EODeIKdG6oo9mVFwyljV6pT7j2GtIM1f+/s1TD+ac
         +cApdd3kOyKEO5aktP6Wjshx77vOvbsBgGKcQ3lmM0EG2pTtwSyG2tIshc94EabkrGyW
         ANSgyU/FVyZsFj9WtKuQTL60RZTFj6PWzUPFuTTyJZYDH8G/jvOS0mTefm/poDKw7Fjd
         BsO8Z0jPT75y75AH865CpsVJ6+zzitQgcFHijYEhubb4HKnyPZydwIMs94agv+V4XoA7
         yLyfc942izCiXlMFr/4n0uUe+gxrE1RVHt/nTQ1HJrJ7VcdTZhhIg03xhZlM0aU1Gnmm
         DoEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796890012; x=1797494812;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gq3ByLhiLWf/4d+PjR5fd5VlER082IrQcI1gKO4cn+4=;
        b=DZMh7aADz446tjht/+gKdfr4CyiQPvo7wgP5bgilhkMvjWiPmauFYg2mSX0xXdG64A
         KSZsRdPlSy1HSGrbk0Y+bmvMZhNNOpsptphrnJIajYcOLipxVS7RaHcacfalJTqGti1p
         fqxCi8gdKTvcjgCQK+qBQAJnz/ZO6ttlD5AgY9QZPDQNdVE1H2pUXLzYggejBQsu1S3Y
         SvXa9gkpQ3EyuyVI5e3AdDmOE8K2VOikrAKL9vMW+9x7w6nmvt0D37+2SmUXlexCnrQN
         /tKiPNU1pD3W5wMUgOIZOj5QtKCAV5hIdFnSctMGAK7+tgo93RIAjtZhmixwKN82xvdn
         hCpg==
X-Gm-Message-State: AB4q+uG0ryuJXgHVnAIXST3SjEM2f+xZ4umxBp99Xjee2mXJb+bR98fV
	6tfk3v2erWsnHhenPtZnEM+UDSUw8iB+YjS8tylUB9CCwZOrA00U3wj9
X-Gm-Gg: AZFdTZdgHAtcMha8c1/fCafJSgwq7jQIPtVc6NOxa7FSjjvJAKh09LKaBW0fZYkIf9+
	ehQmHQCuN0sZn17QHZwxuHmMaoTZgz8+E9uhYGqV01oL206QHe7PZOf/+g5bw5G2CWu4O29P4Ul
	rGOC+VWQKbFp+CGv9BtHRD+nS8ZJicXaTnxRFDlZThws0ojyECs5TU+2rWqdBrQPqMnBymlD2ki
	gE4u846yyp6nwIeJ+g3meWFtHEq0R8b5oM/fOcoADzsCcEkDlc0FiklY7fHwvPZaPiZVZTn8L+x
	fhWBJoLM5U6MHYQdnhJbWpdBNl8Wp2dK6EYeK9IGCf7lMuvexSVQ+KCzxSqydZ6/b+eQ+izcsqP
	QTC1P5r0lUs1NLKn/cEZA8dj4u5SEcEGHxDio7ZEyMoMRjzd344aZSQpuscfhwsx2SSNqZajcDx
	w0Q+Ncm42SUj5XPHA1zsJ5HajJa+aps3HckOQ54mikE0TxFn/zKea9xiI1Ok+HaWBRDLHmAWEj2
	+AKvFfeZFbHQKer0PEREQh4xR36EUjZ7yUi+MfI0VAztyj5HhTaMuoszII70Q5qftdgWuKlGtEe
	1Z6e4ACTWbRdwwJ5W1dCY/doepEpWw==
X-Received: by 2002:a05:7300:1899:b0:385:5ea7:73f with SMTP id 5a478bee46e88-389ccaf2674mr2772259eec.7.1796890011400;
        Thu, 10 Dec 2026 00:06:51 -0800 (PST)
Received: from gmail.com ([2a03:2880:9ff:43::])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befe690csm15094943eec.28.2026.12.10.00.06.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:06:51 -0800 (PST)
Date: Thu, 10 Dec 2026 00:06:48 -0800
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
Subject: Re: [PATCH net v3 5/8] net: skbuff, skmsg, strparser: reject
 unreadable frags
Message-ID: <axpdmOrG8dI+n2Cc@gmail.com>
References: <cover.1796769075.git.tavip@google.com>
 <f38ba057d5684bed667334d5880835d9f1335ad3.1796769075.git.tavip@google.com>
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
In-Reply-To: <f38ba057d5684bed667334d5880835d9f1335ad3.1796769075.git.tavip@google.com>

On Wed, Dec 09, 2026 at 03:07:00AM +0000, Octavian Purdila wrote:
> __skb_to_sgvec() and __skb_send_sock() assume paged fragments are
> CPU-accessible struct pages and pass skb_frag_page() to sg_set_page()
> and bvec_set_page().
> 
> With queue-based devmem RX (NETDEV_CMD_BIND_RX + flow steering),
> unreadable net_iov skbs can reach these paths via kTLS TLS_RX or a BPF
> sockmap attached to the receiving socket:
> 
> - kTLS TLS_RX calls skb_to_sgvec() via tls_decrypt_sg().
> - BPF_SK_SKB_VERDICT redirect panics in skb_splice_from_iter() via
>   __skb_send_sock().
> - BPF_SK_SKB_STREAM_PARSER hits skb_to_sgvec() and livelocks in
>   sk_psock_backlog(), which retries skb_linearize() on any negative
>   return.
> - strp_recv() maps mid-message pskb_pull() failures to -ENOMEM,
>   re-queuing indefinitely, and does not propagate skb->unreadable onto
>   head when chaining onto head->frag_list.
> 
> Fix these paths as follows:
> 
> - Return -EFAULT from __skb_to_sgvec() when the requested range touches
>   unreadable frags.
> - Pre-validate the requested range in __skb_send_sock() so no linear
>   prefix is sent before returning -EFAULT.
> - In sk_psock_skb_ingress_enqueue(), propagate non-EMSGSIZE errors and
>   return -EFAULT before linearizing an unreadable skb.
> - In strp_recv(), abort with -EFAULT when pskb_pull() fails on an
>   unreadable skb, and propagate head->unreadable across frag_list
>   appends.
> 
> Found by code inspection while developing per-socket devmem RX. The
> sockmap crash and livelock were reproduced on netdevsim, and the
> underlying helpers are covered by the accompanying net_test KUnit tests.
> 
> Fixes: 65249feb6b3d ("net: add support for skbs with unreadable frags")
> Signed-off-by: Octavian Purdila <tavip@google.com>
> ---
>  net/core/skbuff.c         | 45 +++++++++++++++++++++++++++++++++++++--
>  net/core/skmsg.c          | 18 ++++++++++------
>  net/strparser/strparser.c |  6 ++++++
>  3 files changed, 61 insertions(+), 8 deletions(-)

Reviewed-by: Narcisa Vasile <narcisav.kernel@gmail.com>
