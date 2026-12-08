Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796709316;
	b=jqySPnR+u96UwN5AzAmvMf8B1eaVXmZ/e1pkj+oz7BQTU2QTrXksfUwGpUVAPsC8U3Fn
	 48osDpnV/JEVR7OcDuvzv46CP9R42LcC8Yb26ooER6d9bwJ2LBzQfuLwHohsT9ZWQEYik
	 VH+rYleNj42AcNg29dqeoxNfZqZA8u/xNebN43G1MI2HcUAOUClZEVAuMXPMR1gR6wkbF
	 lg2k6Uvd9CBfiSWItWHiPgDxWj1t5mZCtKt0pOG+CuDZBBqINYXUFmGhYUjFAhkMdXd7q
	 74f4YvBw0/N3Q5Eq2gcVVp5IM689/1EC3pjqRZxZYeESkHaYoo274DS4LcewOG+gj8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796709316;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=S59UkVFuH3fUVaHx9YdyFWRe9IS7podHc3TM9ZUSvIw=;
	b=NJSfPNqhxEW1xVMKEJebpJg9DtSq9b7WR77Aj6BQe+lFnpmToawf0QSyshXe0DX1HEBg
	 5773O5x/gzUA/xgxqn/B/LstOkRJn0XRXfzY0QZ8/IsK2JOldVQjfdsNem+zBuf300mRw
	 GA2sIS+Llp2t48QZb1U1Z3OUGIi36YJTn4rFWwLJvZxbdsPJX+/hal6cm2QacIOrAkHlU
	 RMWcmVXPZPgoJZt70AhbTPyQJGIhPxnM6PD37SYdBUR1g5TkHiJGrrsvRMXO8CAmm7Her
	 K/Y0xbvU0qZyz0lWgtTLQyyaE5JcapE+e3s47MjXndI+qUPp97N/rB+NDzV4dQwj5RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vqnMm8s3;
	arc=none smtp.remote-ip=95.215.58.4
Received: from mta1.migadu.com (out-4.mta1.migadu.com [95.215.58.4])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6001606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 05:55:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6001606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vqnMm8s3
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Qgkxs7Js6HpYxkIH+lSBC1gAXg3iNwTmow/b/egD4/Y=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796709310; v=1; x=1797314110;
 b=vqnMm8s3tfJ5P0cv9sat4glyC5rI7jg1ef3zCzoDIGgE/jbirIbZ6QYlctHuxIELy/PBfn8f
 7p9rnEY0i/Vubc9gbqHE0MQTuqZeF/PzvRIW0TUllBeheoWf7jhs2VhQcFR/FUWOSWGVUBY6CV3
 6cXwcyyBZshfgL7qpRhluHsM=
X-Envelope-To: netdev@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 10d92d7a0144221e;
	Tue, 08 Dec 2026 05:55:08 +0000
X-Mizu-Trace-ID: 10d92d7a0144221e
X-Migadu-Flow: FLOW_OUT
Date: Tue, 8 Dec 2026 13:54:56 +0800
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
	Hui Peng <benquike@gmail.com>, Dickson Wu <dickson.wu@certik.com>,
	Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH net v2 2/2] ipv6: rpl: unclone the skb before modifying
 the packet
Message-ID: <axebsGU__VpjpxLY@fedora>
References: <20261206184514.38-1-andrea.mayer@uniroma2.it>
 <20261206184514.38-3-andrea.mayer@uniroma2.it>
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
In-Reply-To: <20261206184514.38-3-andrea.mayer@uniroma2.it>

Hi Andrea,
On Sun, Dec 06, 2026 at 07:45:13PM +0100, Andrea Mayer wrote:
> ipv6_rpl_srh_rcv() modifies the SRH and the IPv6 destination address
> without ensuring the packet data is writable. The skb may be cloned, for
> example by an AF_PACKET socket receiving on the ingress device.
> ipv6_rpl_srh_rcv() then writes into the packet data shared with the
> clone. A read from that socket can return the modified packet instead of
> the received one.
> 
> Fix this by replacing the existing pskb_expand_head() with skb_cow(),
> which also unclones a cloned skb, and still makes room for the new
> header. After patch "ipv6: rpl: fix skb->csum updates in
> ipv6_rpl_srh_rcv()", Segments Left and the destination address are
> written into the packet after this call. On failure, the packet is
> dropped with SKB_DROP_REASON_NOMEM.

Would you please help explain why the "Segments Left and the destination
address are written into the packet after this call"? Cause the code
is upper the skb_cow(). Do you mean the change is after looped_back?

Thanks
Hangbin

> 
> Depends on patch "ipv6: rpl: fix skb->csum updates in ipv6_rpl_srh_rcv()".
> 
> Found by the Sashiko review of an SRv6 patch, and reproduced in a VM
> without kernel changes or error injection: an AF_PACKET socket on the
> ingress device reads the modified packet. With this patch, it reads the
> packet unmodified, as it was received. The failure path was tested with
> failslab.
> 
> Fixes: a2f4c143d76b ("ipv6: rpl: Fix Route of Death.")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20260925133807.32-1-andrea.mayer%40uniroma2.it
> Suggested-by: Kuniyuki Iwashima <kuniyu@google.com>
> Signed-off-by: Andrea Mayer <andrea.mayer@uniroma2.it>
> ---
>  net/ipv6/exthdrs.c | 15 ++++++---------
>  1 file changed, 6 insertions(+), 9 deletions(-)
> 
> diff --git a/net/ipv6/exthdrs.c b/net/ipv6/exthdrs.c
> index 2df32872bced..843f78d2c6c0 100644
> --- a/net/ipv6/exthdrs.c
> +++ b/net/ipv6/exthdrs.c
> @@ -584,15 +584,12 @@ static int ipv6_rpl_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
>  	skb_postpull_rcsum(skb, skb_network_header(skb),
>  			   -skb_network_offset(skb));
>  	chdr_len = sizeof(struct ipv6hdr) + ((chdr->hdrlen + 1) << 3);
> -	if (unlikely(!ohdr->segments_left ||
> -		     skb_headroom(skb) < chdr_len + skb->mac_len)) {
> -		if (pskb_expand_head(skb, chdr_len + skb->mac_len, 0,
> -				     GFP_ATOMIC)) {
> -			__IP6_INC_STATS(net, ip6_dst_idev(skb_dst(skb)), IPSTATS_MIB_OUTDISCARDS);
> -			kfree_skb(skb);
> -			kfree(buf);
> -			return -1;
> -		}
> +	if (unlikely(skb_cow(skb, chdr_len + skb->mac_len))) {
> +		__IP6_INC_STATS(net, ip6_dst_idev(skb_dst(skb)),
> +				IPSTATS_MIB_OUTDISCARDS);
> +		kfree_skb_reason(skb, SKB_DROP_REASON_NOMEM);
> +		kfree(buf);
> +		return -1;
>  	}
>  
>  	oldhdr = ipv6_hdr(skb);
> -- 
> 2.43.0
> 
