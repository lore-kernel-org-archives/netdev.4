Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797405657;
	b=4uejiuH1mB1ZgyaiFQ/ftkLgxcSiRBfv8F2XsSofe+4T8NElPSkTnFtdocVP3P0ffVVW
	 c0pP+BflUpZ3okpo3HOWsGrU24SRI4qs2aKnN0Pibu+GV9B19UBA6u74xjsXQegT0gO2v
	 LJlj1J3NhF+5URBV31Ta0Ac2hZTmZXXaUEdAp38f5ZZbX9yXEzrVMwoGkvBiDi9js0ItZ
	 RlkbbyMmPeA9EojLQqPCNsvqMzEqcJI8XTh4saW0Nc5bDwteyqqEy4L878+jDki7dgtUT
	 JxONjKSAFiX8kp0ACAxo5pvI2O7ynjen21HPVsW6kZUrEs4L5bo+pur+/A37O02wrKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797405657;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=iwj+cH+QrdkA/KZ+e95AUzw/DZDJlSwxgaE7lLlZh+0=;
	b=BzLwVF3nJrAFZxkuYTJjtCHvLn3Eg81alnY6lzJunPWE88pVb8vRuEU/f7eg0UWfBU22
	 0smBB9qWO9uk0MwOHS5W6aOw/DHj3jBK5D6LaV46gKDpP/O0e8oris4ZqaA/GvbbIBdja
	 cYd7y5SX9g0Ukju4EPeiPAiHNSgk/6Y9quJXIpJpHQVS56uOtEcAvE+5scy1mSO5szXyo
	 Z1YW/DoG+d5ocBY2x7i1+yDhEqWcmK/HOcjTlS7bxPv9JDBEU/DReE3a7tEhCaM4zXg8A
	 muuI7BpgDsjrcD7j6+EgIJBKVyPL6MvG90LfF3+HxdgoSbnTRkJnfdfU+62sH+2GRVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="BKBaam/j";
	arc=none smtp.remote-ip=91.218.175.171
Received: from mta0.migadu.com (out-171.mta0.migadu.com [91.218.175.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F8FD606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 07:20:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F8FD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BKBaam/j
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=sKw5r+7tcPwZyndkmr99JuTB7gMk9DE2L/4GW1WnzwM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797405653; v=1; x=1798010453;
 b=BKBaam/j02kAPDJK/5I89sCOTEb0QIpLzViqDbWTyjyXFio4Uf8NmRQGkcjpoSi97B/GObFr
 XHEhvHZPFRa/Kq0vOZyadVyO9rTvYNDMuppDiyr/LN5ES+Pvz9ZgRwZ/kht6xIc9hyLSYgY4JSu
 WsWd5DElnH9TzMSfUAYU4Tv0=
X-Envelope-To: netdev@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 744811001c1cfbeb;
	Wed, 16 Dec 2026 07:20:53 +0000
X-Mizu-Trace-ID: 744811001c1cfbeb
X-Migadu-Flow: FLOW_OUT
Date: Wed, 16 Dec 2026 15:20:30 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: Qing Ming <a0yami@mailbox.org>
Cc: dsahern@kernel.org, idosch@nvidia.com, davem@davemloft.net,
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
	willemb@google.com, horms@kernel.org, alex.aring@gmail.com,
	netdev@vger.kernel.org, benquike@gmail.com
Subject: Re: [PATCH net v2 1/2] ipv6: rpl: preserve the header chain across
 the in-place SRH rebase
Message-ID: <ayI7vpGxVrx3cFli@fedora>
References: <20261215134005.64036-1-a0yami@mailbox.org>
 <20261215134005.64036-2-a0yami@mailbox.org>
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
In-Reply-To: <20261215134005.64036-2-a0yami@mailbox.org>

On Tue, Dec 15, 2026 at 09:40:04PM +0800, Qing Ming wrote:
> ipv6_rpl_srh_rcv() copies only the IPv6 header and the compressed
> RPL header when it reinjects a packet.  Any preceding hop-by-hop or
> destination-options headers disappear, but IP6CB offsets still refer
> to the old layout.  With a sufficiently long hop-by-hop header,
> ip6_protocol_deliver_rcu() reads skb_network_header(skb)[nhoff]
> outside the skb head.
> 
> Send hop-by-hop + destopt + RPL SRH with segments_left=2 and
> a local destination on a VRF device.  This bypasses the IFF_LOOPBACK
> re-walk.  KASAN reports (decoded with scripts/decode_stacktrace.sh):
> 
>   [   57.048780] BUG: KASAN: slab-out-of-bounds in ip6_protocol_deliver_rcu (net/ipv6/ip6_input.c:423)
>   [   57.052844] Read of size 1 at addr ffff88800489dc08 by task send_rpl_kasan/201
>   [   57.055982] CPU: 0 UID: 0 PID: 201 Comm: send_rpl_kasan Not tainted 7.4.0-rc6-00042-g3caa9b7e43fc #1 PREEMPT(full)
>   [   57.057502] Call Trace:
>   [   57.057510]  <TASK>
>   [   57.057598]  ip6_protocol_deliver_rcu (net/ipv6/ip6_input.c:423)
>   [   57.057628]  ip6_input_finish (net/ipv6/ip6_input.c:538)
>   [   57.057640]  ip6_input (net/ipv6/ip6_input.c:549)
>   [   57.057652]  dst_input (./include/net/dst.h:471)
>   [   57.057717]  ipv6_rthdr_rcv (net/ipv6/exthdrs.c:615 net/ipv6/exthdrs.c:696)
>   [   57.057826]  ip6_protocol_deliver_rcu (net/ipv6/ip6_input.c:479)
>   [   57.057877]  ip6_input_finish (net/ipv6/ip6_input.c:538)
>   [   57.057888]  ip6_input (net/ipv6/ip6_input.c:549)
>   [   57.057958]  ipv6_rcv (net/ipv6/ip6_input.c:351)
>   [   57.058105]  </TASK>
> 
> The doubled ip6_input frames are the reinjection: the outer walk runs
> the RPL rebase and dst_input() brings the packet back in.  The read
> lands 8 bytes past the 1024-byte skb head (kmalloc-1k).
> 
> Copy the complete IPv6 and extension-header chain before the RPL
> header, using skb_network_header_len(skb) for both the copy and the
> header offsets.  IP6CB then continues to describe the packet, and
> reinjection can process the remaining RPL segments.
> 
> On the 1/2-only kernel, the 20-packet test produced no KASAN report
> and entered ipv6_rthdr_rcv() 60 times.  UDP received no packets:
> Udp6InCsumErrors rose by 20 because the pre-existing MAC header overlap
> remains.  Patch 2 fixes that separate defect.
> 
> This was found by AI-assisted source code inspection (Claude), during
> a targeted audit of the IPv6 RPL SRH receive path.
> 
> Fixes: 8610c7c6e3bd ("net: ipv6: add support for rpl sr exthdr")
> Suggested-by: Ido Schimmel <idosch@nvidia.com>
> Cc: stable@vger.kernel.org
> Signed-off-by: Qing Ming <a0yami@mailbox.org>
> ---
>  net/ipv6/exthdrs.c | 14 +++++++-------
>  1 file changed, 7 insertions(+), 7 deletions(-)
> 
> diff --git a/net/ipv6/exthdrs.c b/net/ipv6/exthdrs.c
> index 843f78d2c6c0..ca0b0148dfad 100644
> --- a/net/ipv6/exthdrs.c
> +++ b/net/ipv6/exthdrs.c
> @@ -484,7 +484,7 @@ static int ipv6_rpl_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
>  	struct inet6_skb_parm *opt = IP6CB(skb);
>  	struct net *net = dev_net(skb->dev);
>  	struct ipv6hdr *oldhdr;
> -	unsigned int chdr_len;
> +	unsigned int chdr_len, nhlen;
>  	struct in6_addr addr;
>  	unsigned char *buf;
>  	int accept_rpl_seg;
> @@ -580,10 +580,11 @@ static int ipv6_rpl_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
>  
>  	ipv6_rpl_srh_compress(chdr, ohdr, &addr, n);
>  
> +	nhlen = skb_network_header_len(skb);
>  	skb_pull(skb, ((hdr->hdrlen + 1) << 3));
>  	skb_postpull_rcsum(skb, skb_network_header(skb),
>  			   -skb_network_offset(skb));
> -	chdr_len = sizeof(struct ipv6hdr) + ((chdr->hdrlen + 1) << 3);
> +	chdr_len = nhlen + ((chdr->hdrlen + 1) << 3);
>  	if (unlikely(skb_cow(skb, chdr_len + skb->mac_len))) {
>  		__IP6_INC_STATS(net, ip6_dst_idev(skb_dst(skb)),
>  				IPSTATS_MIB_OUTDISCARDS);
> @@ -597,15 +598,14 @@ static int ipv6_rpl_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
>  	skb_push(skb, chdr_len);
>  	skb_reset_network_header(skb);
>  	skb_mac_header_rebuild(skb);
> -	skb_set_transport_header(skb, sizeof(struct ipv6hdr));
> +	skb_set_transport_header(skb, nhlen);
>  
> -	memmove(ipv6_hdr(skb), oldhdr, sizeof(struct ipv6hdr));
> +	memmove(ipv6_hdr(skb), oldhdr, nhlen);
>  	memcpy(skb_transport_header(skb), chdr, (chdr->hdrlen + 1) << 3);
>  
>  	ipv6_hdr(skb)->daddr = addr;
>  	ipv6_hdr(skb)->payload_len = htons(skb->len - sizeof(struct ipv6hdr));
> -	skb_postpush_rcsum(skb, ipv6_hdr(skb),
> -			   sizeof(struct ipv6hdr) + ((chdr->hdrlen + 1) << 3));
> +	skb_postpush_rcsum(skb, ipv6_hdr(skb), chdr_len);
>  
>  	kfree(buf);
>  
> @@ -635,7 +635,7 @@ static int ipv6_rpl_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
>  			csum_replace(&skb->csum, (__force __wsum)old,
>  				     (__force __wsum)*hlim_word);
>  
> -		skb_pull(skb, sizeof(struct ipv6hdr));
> +		skb_pull(skb, nhlen);
>  		goto looped_back;
>  	}
>  
> -- 
> 2.34.1
> 

Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
