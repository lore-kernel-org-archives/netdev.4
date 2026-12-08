Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796711752;
	b=iw2DYRmr4llDasLvrw8p5Of8rycwQNQVBpxC/gNQRnp9FbGtvuXmwVh7P9nOvKwDQiS2
	 arODBR4LLK0Y5b/ODYZIiAi69PQd4p79HxXNmpma9InM3EeBWmRIPGJisCP+EpxcWd6/5
	 T2Uu8x2OwTPl5+Eoml/Lc2ScJF3E1j4YWJbA3ITT9heeC+wc9JJ0Xwrf2kqA60lia2ZWX
	 oqJ/wWgDaCSJePapqMjg6wGaW70ia3qzssWUN/SyZTH753I+s5648BBl9k3L3g9NcD4Bp
	 H9ZfEOQCGAg7mAkQoDHG/L4oeJi8HBKyI50Sso/PJK77IOXUPu9tovjo8vDxRPRgIiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711752;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=d2O8d0KaATHn6P/AniCWHggQ+eYERNBvmifOYNAHkGo=;
	b=jFZ3D2b/mEVk2UdFxf64yVmlY3KOF3ZxddK8nfF0W6tEZEgeI6aPA0Cj7hsG4lB1K7KD
	 u3YPoC9XMKXkuIpEXpCnS8YJUEDoJLsWT/pxT6GFsFVrEehyawbWkSMI5Tgg8jM39uYaE
	 EHvLnDQ5SLC9VN8b0CtMIkOyoVKlBvS0+MYrSprR5bLEMG48OPkxUenhJGaF5NYA8lxZL
	 DLGhR4NZK0zHEqCfoEOAyKfpG+Htg+HPCiei1aJUGzNMstwqqtgs+Uq3kxpUYX+xQrRkJ
	 3/fUs6juA4hnbRk5RoBD+wNtAfL2DDnIY87ykQo5infhzKLk6zCqiFLmDwI3EZvqD4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BaeVzFc5;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62313606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 06:35:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62313606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BaeVzFc5
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-385c497bf94so4133038eec.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 22:35:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796711751; x=1797316551; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=d2O8d0KaATHn6P/AniCWHggQ+eYERNBvmifOYNAHkGo=;
        b=BaeVzFc5txjx4Ujbn7T3aFoaZ7VJGzzwwvEIVbg3SPHJRHHtgz07ixcq93Xpph3mzP
         wczgVpO3/JYiLIhHNZL/z7dbrgzWpCKK1VbToPCxLwWtjx+yG7QGO1iIYzC/Ty0QD3zh
         f0qDnKnXD6t+EmVo06u16ZanvGy2hXCWHiEpZTHPEfy9uOrVsUP9fhr/q4Y6zqZW4wSK
         3vJopQ/RjtxGO+I3XCBnvRgOAKIVjdPmjg9JhRGY4VHyv6AAJBRSRkcsrodyBYlvcr42
         8q6f+VVvjpInGRq7kFQxV2Q7S/vbaXT0OCyf0b5FY26F6/ASatGJmEZZ6AvHRhifg/9p
         TDEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796711751; x=1797316551;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d2O8d0KaATHn6P/AniCWHggQ+eYERNBvmifOYNAHkGo=;
        b=NmlLRk13LABROytr/El+MdoyfsbHFn7M0Nl1lkPnQQFIexyGrIcdEIn4j5UPHJmKdR
         CCFEWC9wvVECToxaivEmLQbKWnUxZcSlcnnsValR8W/qErOKsc7/dFTFSY8o9PUpwzkT
         JymZJu55NYo4Tixy6bUBvdCUMl/yORFTAYLhJgsVxXh1MrBlWRyTO2SUPgYWff4ITntZ
         kiSo8lEhxsETrvPQqAoXILbnKwdQzp00BpiAogPTt/aJrPxxk/nstpY0tTi8IeEgPOzn
         QrsbnLsBtYrhiElaN4W+J7f9vVoELC71vPhRKYfJkPkfVcni6ABxZVKbbjvX9nN8/B4t
         9Elw==
X-Gm-Message-State: AB4q+uEmNGNRtdfc1OXvZijK7lmLGlBIWDzjn1lJCyVmx3pHANsJ00cb
	LCgwpUMDDfn+LquzvVWcBPXSDBkzDOw7pPtUTSu+ar6IdR/jvzwukkBq
X-Gm-Gg: AZFdTZeWyAvfb83mlfmWaS4u7WskBAOVpjEswQ2gYyTZrHhJRg/N9bQevaM57m1a8GB
	BhZOT9pRwb39AqEf3c5fZ6WyTIRlfTsbSSqohVAVxQKc5i2SgGWgsMNqHB4ZoI9gtoNZ9+/wIew
	P/xuXeiwgYi3nG8jJSigSz2zCBXNBYN30Wctbh4mWvcc81UggZ0BDQW6uuEtQoYPRSVN7xGDdd9
	cDCXnjq5N6OQFET+tAJa8O0JEaETwSBROze6pVAwDmLocuDTZCwVx5ZVMjvSAPzubmm4RflcQST
	DQ1l9lwErvgaZPAlhoebtIxxRIal3ScxJhC2BfsnnAInaUSu+Tn0qYpaovsEu7jxc0dJM0f0vW7
	nCJbo5CgT60cxwoE5SP8ZZfI9LgB/ENA2Ka0hRNInEHUj0XwcLx83L59S2Kgp7fP1a3cPSOHE7Q
	CJY4bzzz3oV5VSonMqc3owqnS77oetWc3viM+baeILj6j0J0B9Y+M+tYA9+igcaaBK15+fRCwtu
	2zxGWbw3i/PAQTshpvlkb28vN6qzNzF2NpnLX2feDd/4ZwiDBh+t/iU7LjL380vFtxYWmkmuGrq
	xkGuyb1Hc7+WeOD1cn3mblorRJ1dU/8zCRddwCKn2DS7VgxgYQ==
X-Received: by 2002:a05:693c:2d84:b0:386:b089:3520 with SMTP id 5a478bee46e88-38752199c64mr17933402eec.19.1796711751420;
        Mon, 07 Dec 2026 22:35:51 -0800 (PST)
Received: from gmail.com ([2a03:2880:9ff:72::])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521f1360sm48752833eec.20.2026.12.07.22.35.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 22:35:51 -0800 (PST)
Date: Mon, 7 Dec 2026 22:35:48 -0800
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
Subject: Re: [PATCH net v2 3/8] net: gro: do not merge skbs with mismatched
 readability
Message-ID: <axelRKFi8hcKSurL@gmail.com>
References: <cover.1796673102.git.tavip@google.com>
 <b64deb25156a2895f689bea0361f88147888af52.1796673102.git.tavip@google.com>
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
In-Reply-To: <b64deb25156a2895f689bea0361f88147888af52.1796673102.git.tavip@google.com>

On Mon, Dec 07, 2026 at 08:08:39PM +0000, Octavian Purdila wrote:
> skb_gro_receive() checks p->pp_recycle != skb->pp_recycle before merging
> fragments or chaining skbs onto frag_list, but does not check whether
> skb_frags_readable(p) matches skb_frags_readable(skb). Likewise,
> skb_gro_receive_list() chains incoming skbs onto p's frag_list without
> checking readability parity.
> 
> If readable and unreadable page_pool-backed segments of the same flow
> enter GRO together (for example via gro_cells_receive() or a driver
> sharing a NAPI instance across queues), GRO can splice unreadable
> net_iov fragments directly into a readable head skb (leaving
> p->unreadable clear while p holds net_iov frags) or chain an unreadable
> skb onto a readable head's frag_list. Subsequent CPU reads or
> linearization of the merged skb then dereference NULL page pointers.
> 
> Reject GRO merges in skb_gro_receive() and skb_gro_receive_list() when
> skb_frags_readable(p) != skb_frags_readable(skb), matching the existing
> pp_recycle mismatch handling so callers flush the held flow in order.
> 
> This issue was identified during review of the unreadable net_iov fix
> series and verified with the accompanying net_test KUnit tests.
> 
> Fixes: 65249feb6b3d ("net: add support for skbs with unreadable frags")
> Suggested-by: Mina Almasry <almasrymina@google.com>
> Signed-off-by: Octavian Purdila <tavip@google.com>
> ---
>  net/core/gro.c | 6 ++++++
>  1 file changed, 6 insertions(+)

Reviewed-by: Narcisa Vasile <narcisav.kernel@gmail.com>
