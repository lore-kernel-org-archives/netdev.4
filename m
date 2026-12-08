Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796711823;
	b=fOJrm9XohwZcYSnBjGzCd8GtZDo1fan1M4Fo4FU94GIuVJLTrf/nHoj8CVjQx0yQ7h7h
	 EOjNclYZYXg5kvAb1LEcrv/IG5uMEdQqGJWeZG5UKHb7tY04XBZXrs5nruboWS+AZIbB0
	 C8x4ocUPJ+yxgjmx2BK4PSAF9xsYaOrpBm0MKZNXLZrVmH4ge3UI2c5Nxx20LFe7vQ6DF
	 GJ7ZSdAw48i7tbCZ/XvivIa4r4RiHsxuSl6EUR77kgUVuINRyTc1kwJxACc+T+XXPD7Yv
	 REDiiJ5NizHEWco3vKr6Vqup4J8dUxfhFyh0aqzQWSIiCx1zfe29I/WkDk4w2ikTxSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711823;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=/zinCIUEp9panaR+i2a8TlcKVcq90idTLO8/yxDenY8=;
	b=z/BCMsgUHXhyDYQuiES0VLn28qnbHvscnueSOxjJ7gDeikJiUtyp0EJ67Z7g3GUytGl9
	 TYUmJohM1E3VcaUDeRUhc1J0U2nTdSsz6lofMlzv53qElPgQ9VJ5phgiubbVwFbYuqCVZ
	 ow1/ai0Jz1+htCQTMrY/fntczpeIRxeYzHe0RopW0lS6fbbm/aeGa3sN9AHgLGe5+zm4X
	 I5dt6YDdsq4/xXwM2OP7EQ1G+668frrZN/G92Roq4OraMLmmbgzCeMefpE/1O3QwDGTnx
	 p+uVtIpKRuCk/wkVqArqDQvRirBBtzwLdNg2TyHbkbAqCBpDo0ck+fpzsXadVU+SwxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Uk33De/Y";
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9DB9606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 06:37:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9DB9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uk33De/Y
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38431138772so5897938eec.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 22:37:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796711822; x=1797316622; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/zinCIUEp9panaR+i2a8TlcKVcq90idTLO8/yxDenY8=;
        b=Uk33De/YWKcRkJN8I25eEplQYHf2HAUwAFTZHxjvduWJkPLMp8Yp7uDeg2VDJUEKN3
         WNMja/sc02tCtfq1AxT+E1cJOlqMAB6Y49tpHS746P2ytQTAIZtAK77rxeTvS1Zv+nxD
         rGs6itjrd30CJTS5Owsxw3U+pvp9LPcJsQaJmNHlBolc+nspudO2Og0nxzCF31ubM6cH
         pPsVGj68ZAUaMoaPOHTuzZIV5bGpDHus6hS6q3uPYdH3tCsAwjS3y0C5kET7ln1y33Eg
         woBUTyn+x4Dc6b+mftnL2cUGqyDKEaMWetACdecRgM3mKa9xT5Q6ZbGMJEYyE7bylKyM
         U/9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796711822; x=1797316622;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/zinCIUEp9panaR+i2a8TlcKVcq90idTLO8/yxDenY8=;
        b=XywzqzscbLuOj2XrUziBvdreKGR2K+xw8S0q7jsKc6g15Qn8CUbTa+Ogsu7SF2z9Mf
         OuHJPef4XATU3NUYhSct+zlFRNqr371N241gD6uARTfaMcWIg3wH1e52STaiiNUtUj1C
         3hADO0E95ki/f6rEa9i7UK/HX0/xEghpYz3U7qFVd6529tSv+MkPKPe+r4yyzEPHcMsO
         uo5b3KUqsyEfApNKY8QTidBGq/skx1TYXoLct7Phn67zFur5U0BOPw3haIP/2VJOqpWs
         0yQ0TjdUy1Wvr9oCZ0if8rTsIkzIH2e0nfqr8yTCBZun69wQBqArqrXp+Sy3ypeNGi8w
         oQ5Q==
X-Gm-Message-State: AB4q+uEAJAV+X+PLOPvOoyAA2ycq2SWZxFih3VSZSwfej7aKJ6G009k/
	B/OoVW36E5MuZCuX7I/5+B5/Z46mkrItsLZKGiDzVxVJuFwTJqLrpa7g
X-Gm-Gg: AZFdTZfuOamXJWEby8/BjcytfCXqP4kj9RZjnJyxQnpT/F9mgsC1q2JRurzSpqHK6UQ
	xQfRUvqsmuO3IBItRJwSkI5dk70ScknHf5dGNRDLzMdTvIUEmbK2jzfVH1Fy3ohZv5qwOZEEjn0
	xcEWrTkTPNIytER1WXL0QvUcl1rQJFnTcu/zNUTbCuD1b/EAeRDvrGPQXjN656t/lLdCJTFDHOv
	cUYg1A5K7u0mCPoRraHsNAKTJLxtj8qMm3KtMiiOh5MDP2vuRl3W559hQJASgQ6+kCNzwFuL07B
	4Th4sEl1ZonBFeqIhTVqIJlRIhvxHY/Dq3WNSapN0kCP4fme3iU5u4uxUt6BHONBGJzL+mSEdSh
	WcEDe+J+OuD2zBomuxtm10uqNrv7t2X3HqUU5gd1tygFEO6QeVtVYK/KnFKFkGTvDTbzHCB8YTV
	vRGJx1M7tS3xc1OIvrORsgEjF20hKu9/+fdK2nwUsnzD9DPpEHfJyDaTW6fVhwBkCM5Zxpyv+Vj
	Z6w7VkvAq+XpU8S9KSudQujPEtITquGBO4n3Ha3fMHwHowUFfQLK0dO3rJG+79jCXbSqpIsyj9V
	SUAGXRMi1N+CIq4PXxP52j+FQq3v
X-Received: by 2002:a05:7300:339c:b0:36c:a154:db1d with SMTP id 5a478bee46e88-3875201916dmr14045940eec.4.1796711822012;
        Mon, 07 Dec 2026 22:37:02 -0800 (PST)
Received: from gmail.com ([2a03:2880:9ff:63::])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38751f0f658sm56123971eec.0.2026.12.07.22.37.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 22:37:01 -0800 (PST)
Date: Mon, 7 Dec 2026 22:36:59 -0800
From: Narcisa Vasile <narcisav.kernel@gmail.com>
To: Octavian Purdila <tavip@google.com>
Cc: netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Mina Almasry <almasrymina@google.com>,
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
Subject: Re: [PATCH net v2 5/8] net: skbuff, skmsg, strparser: reject
 unreadable frags
Message-ID: <axeli7les80FO3pc@gmail.com>
References: <cover.1796673102.git.tavip@google.com>
 <3f5c2ab345245e8036dbd071a25c675b940356ca.1796673102.git.tavip@google.com>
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
In-Reply-To: <3f5c2ab345245e8036dbd071a25c675b940356ca.1796673102.git.tavip@google.com>

On Mon, Dec 07, 2026 at 08:08:41PM +0000, Octavian Purdila wrote:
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
