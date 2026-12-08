Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796709873;
	b=S1r7E8RHeHif5WFE7cjHJ72tgwr0F3EyrTtvNuN45QTJ1J6k0qsy18Zy4bLJ6Fs4ghkK
	 myTHqr4Z9lTQhZ3a537a/URn2r+aS9dJVZf36r/V9j7nBRK0WTVVUeZI8qpYmsOb7+C08
	 Mtw0ZwZyzu5oT3M4FWcjzwZYDYAsvams0m0lq8lcVH+4z/1wO3ouVqGyTEX1LaUdv80Yq
	 H+Pxjk9Ydx8V+YPnsW/6yoPg74+sf90/Iw1MKSE0uzMtV3tRYNt1v7qmB0hp6VpI4Psi4
	 O9iMxavqcLzYw5xTi+FQ0Htcvz0FvMcyu01F8MFZPnoxmEkbcktie30glPxOj/HNIow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796709873;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xaYap49uVgCe4O2RVUJV8x9r2Cx4gNcMwFZlnSNrgDE=;
	b=F/sOllCzYSDAkEUQQi50Pbb67Bcy9uR8aeKOmoOlZfYbB6A3iXM5sQkkf/1ItALjvpRG
	 hq75ePFmE/isXZvKv/1vDF3nnXvAdZjNY1TZBQykJ52CqkU3uHiHO1Rk+5xwCp7cCJyVO
	 2CiUVzkWdEgTeTpA93gxjrjMZf6yT4peb3gyQMA0FXrlJA0Ia+P7Z4GyrJhAt9cX++GXn
	 eHCIzxj8QP2GmsLyk46rP2d6vJJxAjwErQKGtx39g3y7+Zqftptxfegf7B0+CTzt4NW1i
	 bIzapNt5Akcr3fhY7iZLW2ebgbY54XGxBMSMlcUrPVFGUJa9KnSDwORjVrRkot/iyiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gDnLlwUa;
	arc=none smtp.remote-ip=95.215.58.144
Received: from mta1.migadu.com (out-144.mta1.migadu.com [95.215.58.144])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2092A606A32F
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 06:04:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2092A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gDnLlwUa
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Z6TXy22gr0k2YkOPT6vMxmMCBSLpDsS4zo6jIgRK050=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796709868; v=1; x=1797314668;
 b=gDnLlwUaB5OPpTDMx/EqSR7+mwBV2wfoVdpf1DgXsW1Adn9f6Nj7ZeC3pRmvR3sn07IPKpqk
 84ATOlk4niAHgNFho5QeMM5va86AgRDp3MQBbiyQwiKMXwAnJ6ggk+jJUYMRn2moUf50vwFKo38
 SeI1sK+wWZGbik29rba6ZkqQ=
X-Envelope-To: netdev@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id c696bf0db9295a44;
	Tue, 08 Dec 2026 06:04:27 +0000
X-Mizu-Trace-ID: c696bf0db9295a44
X-Migadu-Flow: FLOW_OUT
Date: Tue, 8 Dec 2026 14:04:07 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: Andrea Mayer <andrea.mayer@uniroma2.it>
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>,
	Simon Horman <horms@kernel.org>, netdev@vger.kernel.org,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Alexander Aring <alex.aring@gmail.com>,
	Stefano Salsano <stefano.salsano@uniroma2.it>,
	Hui Peng <benquike@gmail.com>, Dickson Wu <dickson.wu@certik.com>
Subject: Re: [PATCH net v2 1/2] ipv6: rpl: fix skb->csum updates in
 ipv6_rpl_srh_rcv()
Message-ID: <axed15MeSMoxLXtJ@fedora>
References: <20261206184514.38-1-andrea.mayer@uniroma2.it>
 <20261206184514.38-2-andrea.mayer@uniroma2.it>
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
In-Reply-To: <20261206184514.38-2-andrea.mayer@uniroma2.it>

Hi Andrea,
On Sun, Dec 06, 2026 at 07:45:12PM +0100, Andrea Mayer wrote:
> With CHECKSUM_COMPLETE, ipv6_rpl_srh_rcv() does not update skb->csum
> correctly. It decrements Segments Left and writes the next segment into
> the IPv6 destination address before skb_postpull_rcsum(), which then
> removes the modified bytes instead of the received ones. The same
> happens on the loopback path, where skb->csum is not updated for the
> Hop Limit decrement.
> If the packet is then delivered on the same node and skb->csum was
> computed in software, for instance by conntrack, UDP can drop the packet
> as a checksum error. With skb->csum computed by the device, TCP can
> instead log a "hw csum failure", as if the device had computed a wrong
> skb->csum.
> 
> Fix this by updating the decompressed copy of the SRH instead, and by
> writing the new destination address into the packet after
> skb_postpull_rcsum(), which now covers all the bytes between the network
> header and skb->data. On the loopback path, update skb->csum for the Hop
> Limit decrement with csum_replace().
> Since the SRH is updated in the copy, Segments Left and the destination
> address are written into the packet after the pskb_expand_head() later
> in the function, as the following commit needs. For the same reason,

I can see the SRH is updated in the copy. But didn't get why the Segments
Left and the destination address are written into the packet after
the pskb_expand_head().

Thanks
Hangbin

> when a loop is detected, the ICMP Parameter Problem now carries the
> packet without the Segments Left decrement for the segment being
> processed, as the other Parameter Problems of the routing headers do.
> 
> Found by manual code inspection, and reproduced in a VM without kernel
> changes or error injection. Kuniyuki Iwashima also pointed out that
> skb_postpull_rcsum() is applied to the modified header. With skb->csum
> computed by an nftables ct rule, UDP can drop the datagrams sent through
> RPL segments of the same node. With this patch, the datagrams sent by
> the reproducer are delivered.
> 
> Fixes: 8610c7c6e3bd ("net: ipv6: add support for rpl sr exthdr")
> Suggested-by: Kuniyuki Iwashima <kuniyu@google.com>
> Signed-off-by: Andrea Mayer <andrea.mayer@uniroma2.it>
> ---
>  net/ipv6/exthdrs.c | 34 ++++++++++++++++++++++------------
>  1 file changed, 22 insertions(+), 12 deletions(-)
> 
> diff --git a/net/ipv6/exthdrs.c b/net/ipv6/exthdrs.c
> index ccc549de3c8a..2df32872bced 100644
> --- a/net/ipv6/exthdrs.c
> +++ b/net/ipv6/exthdrs.c
> @@ -485,6 +485,7 @@ static int ipv6_rpl_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
>  	struct net *net = dev_net(skb->dev);
>  	struct ipv6hdr *oldhdr;
>  	unsigned int chdr_len;
> +	struct in6_addr addr;
>  	unsigned char *buf;
>  	int accept_rpl_seg;
>  	int i, err;
> @@ -548,9 +549,6 @@ static int ipv6_rpl_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
>  		return -1;
>  	}
>  
> -	hdr->segments_left--;
> -	i = n - hdr->segments_left;
> -
>  	buf = kcalloc(struct_size(hdr, segments.addr, n + 2), 2, GFP_ATOMIC);
>  	if (unlikely(!buf)) {
>  		kfree_skb(skb);
> @@ -559,6 +557,8 @@ static int ipv6_rpl_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
>  
>  	ohdr = (struct ipv6_rpl_sr_hdr *)buf;
>  	ipv6_rpl_srh_decompress(ohdr, hdr, &ipv6_hdr(skb)->daddr, n);
> +	ohdr->segments_left--;
> +	i = n - ohdr->segments_left;
>  	chdr = (struct ipv6_rpl_sr_hdr *)(buf + ((ohdr->hdrlen + 1) << 3));
>  
>  	if (ipv6_addr_is_multicast(&ohdr->rpl_segaddr[i])) {
> @@ -575,17 +575,16 @@ static int ipv6_rpl_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
>  		return -1;
>  	}
>  
> -	swap(ipv6_hdr(skb)->daddr, ohdr->rpl_segaddr[i]);
> +	addr = ohdr->rpl_segaddr[i];
> +	ohdr->rpl_segaddr[i] = ipv6_hdr(skb)->daddr;
>  
> -	ipv6_rpl_srh_compress(chdr, ohdr, &ipv6_hdr(skb)->daddr, n);
> -
> -	oldhdr = ipv6_hdr(skb);
> +	ipv6_rpl_srh_compress(chdr, ohdr, &addr, n);
>  
>  	skb_pull(skb, ((hdr->hdrlen + 1) << 3));
> -	skb_postpull_rcsum(skb, oldhdr,
> -			   sizeof(struct ipv6hdr) + ((hdr->hdrlen + 1) << 3));
> +	skb_postpull_rcsum(skb, skb_network_header(skb),
> +			   -skb_network_offset(skb));
>  	chdr_len = sizeof(struct ipv6hdr) + ((chdr->hdrlen + 1) << 3);
> -	if (unlikely(!hdr->segments_left ||
> +	if (unlikely(!ohdr->segments_left ||
>  		     skb_headroom(skb) < chdr_len + skb->mac_len)) {
>  		if (pskb_expand_head(skb, chdr_len + skb->mac_len, 0,
>  				     GFP_ATOMIC)) {
> @@ -594,9 +593,10 @@ static int ipv6_rpl_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
>  			kfree(buf);
>  			return -1;
>  		}
> -
> -		oldhdr = ipv6_hdr(skb);
>  	}
> +
> +	oldhdr = ipv6_hdr(skb);
> +
>  	skb_push(skb, chdr_len);
>  	skb_reset_network_header(skb);
>  	skb_mac_header_rebuild(skb);
> @@ -605,6 +605,7 @@ static int ipv6_rpl_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
>  	memmove(ipv6_hdr(skb), oldhdr, sizeof(struct ipv6hdr));
>  	memcpy(skb_transport_header(skb), chdr, (chdr->hdrlen + 1) << 3);
>  
> +	ipv6_hdr(skb)->daddr = addr;
>  	ipv6_hdr(skb)->payload_len = htons(skb->len - sizeof(struct ipv6hdr));
>  	skb_postpush_rcsum(skb, ipv6_hdr(skb),
>  			   sizeof(struct ipv6hdr) + ((chdr->hdrlen + 1) << 3));
> @@ -619,6 +620,10 @@ static int ipv6_rpl_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
>  	}
>  
>  	if (skb_dst_dev(skb)->flags & IFF_LOOPBACK) {
> +		/* payload_len, nexthdr and hop_limit */
> +		__be32 *hlim_word = (__be32 *)ipv6_hdr(skb) + 1;
> +		__be32 old;
> +
>  		if (ipv6_hdr(skb)->hop_limit <= 1) {
>  			__IP6_INC_STATS(net, idev, IPSTATS_MIB_INHDRERRORS);
>  			icmpv6_send(skb, ICMPV6_TIME_EXCEED,
> @@ -626,8 +631,13 @@ static int ipv6_rpl_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
>  			kfree_skb_reason(skb, SKB_DROP_REASON_IP_TTL_EXCEEDED);
>  			return -1;
>  		}
> +		old = *hlim_word;
>  		ipv6_hdr(skb)->hop_limit--;
>  
> +		if (skb->ip_summed == CHECKSUM_COMPLETE)
> +			csum_replace(&skb->csum, (__force __wsum)old,
> +				     (__force __wsum)*hlim_word);
> +
>  		skb_pull(skb, sizeof(struct ipv6hdr));
>  		goto looped_back;
>  	}
> -- 
> 2.43.0
> 
