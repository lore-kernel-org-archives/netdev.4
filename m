Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.231
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797989180;
	b=mPMvnnQlOJUvXV6/b+96TEDF8Ok9+o+j1LKQwIDQp1+Y2agcOozmxG6G9dVaBblvYwwk
	 f1BNcEf+y+2bNm2skf1OIeQFM6kwgxZs98iCJNA+hjqhjGD7ziPRvctoYdx4+e9JygVFF
	 wPSLbB197RB8VkXOa1X4EPCd7YWhA0+A5raFAeZVD8QJp4BxLoteef8xJB5rOQP3B3Jis
	 1Vml8fZlnwU2VtVhf8udzMxC555m3rK8xzUHOze8cW3QY5Zos3boDx9cblYhkgYCAhupE
	 5nJ+EsXoJ8DcafH9OOXctSCi7yzeunyi/8u0cUvARcrcYAGzc74Sbtvz2UTuHSRhsPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797989180;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=KNvj2c0VYn/ZE8ikyya5Ow+0Dqo1u6u3pQcr1bNfDnk=;
	b=FshFO/lupEFOYdZUyYXOKCDY55I/Ux9sxTHRGOaSiUwcbguE+H+wcTPoAUXu++DbuiLv
	 cXVAaGidrAlOULEbTUEloYDiXy/u2SiEknQXvivsWnolPamxuuynk1t5TEfzZlOKSamRm
	 lk7R7lGj2expugJoH2zsHUR7Ye1B2jih41pp+1h6xMHbVwbCXRZLz/ak2rdovc7e3HEez
	 hsPNB3HndeUJ262+KaQPNOyx4A18EEvppDwqCCtr/M4LOez9FOQNEc5KGR2wz1/yPJWgG
	 iQ8D8mInRM1rTZJBktrurTNr67h9pOYxKti2iZpmQA3D8VxPEkSA7qkw+mrtaE2ys7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=SOlBto+C;
	arc=none smtp.remote-ip=95.215.58.231
Received: from mta1.migadu.com (out-231.mta1.migadu.com [95.215.58.231])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87DDE606A333
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 01:26:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87DDE606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=SOlBto+C
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=JHZAn21W63dvBUV4hLRybDQlIOgc/Q0/Vanug5oGOAc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797989177; v=1; x=1798593977;
 b=SOlBto+Cd/KhLcCSVhxGVFsBxtYKGaoktJ9NUXLxpZ3IClLwsO6jgF1aqjiDKBOR60Zm5lfB
 lUODt34XyMcA6iRIMLPZ49Q7SSnbPrFxurUzk3QDe5eh6iO6ikcyFsymhIi65MdqMWb7ilao/PU
 ZijZRBJ7Q7uAfdE2vWxR4mbw=
X-Envelope-To: netdev@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id cd39aae00566a2ce;
	Wed, 23 Dec 2026 01:26:17 +0000
X-Mizu-Trace-ID: cd39aae00566a2ce
X-Migadu-Flow: FLOW_OUT
Date: Wed, 23 Dec 2026 09:25:50 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: Justin Iurman <justin.iurman@gmail.com>
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
	kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
	horms@kernel.org, andrea.mayer@uniroma2.it, liuhangbin@kylinos.cn
Subject: Re: [PATCH net v3 2/2] seg6: drop the packet if no outer source
 address is available
Message-ID: <aysjHkHR42bmDnR1@fedora>
References: <20261218160850.12793-1-justin.iurman@gmail.com>
 <20261218160850.12793-3-justin.iurman@gmail.com>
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
In-Reply-To: <20261218160850.12793-3-justin.iurman@gmail.com>

Hi Justin,
On Fri, Dec 18, 2026 at 05:08:50PM +0100, Justin Iurman wrote:
> When no tunnel source is configured, set_tun_src() ignores the return
> value of ipv6_dev_get_saddr(). On failure, the source address of the
> freshly pushed outer header is never written, so the packet is sent
> with whatever stale bytes were in the skb headroom.
> 
> Select the source address before skb_cow_head() and skb_push(), and
> return the error before pushing the outer headers. The lwtunnel and
> seg6local callers then drop the packet, while the BPF callers
> (bpf_lwt_push_encap() with BPF_LWT_ENCAP_SEG6, and bpf_lwt_seg6_action()
> with End.B6.Encaps) return the error to the program.
> 
> As a result, a local sender now gets -EADDRNOTAVAIL from sendmsg() in
> that case, where the send used to succeed.
> 
> Fixes: 6c8702c60b88 ("ipv6: sr: add support for SRH encapsulation and injection with lwtunnels")
> Signed-off-by: Justin Iurman <justin.iurman@gmail.com>
> ---
>  net/ipv6/seg6_iptunnel.c | 31 ++++++++++++++++++++++---------
>  1 file changed, 22 insertions(+), 9 deletions(-)
> 
> diff --git a/net/ipv6/seg6_iptunnel.c b/net/ipv6/seg6_iptunnel.c
> index 3bc47c5614ff..b00e99c8457a 100644
> --- a/net/ipv6/seg6_iptunnel.c
> +++ b/net/ipv6/seg6_iptunnel.c
> @@ -107,12 +107,13 @@ static int nla_put_srh(struct sk_buff *skb, int attrtype,
>  	return 0;
>  }
>  
> -static void set_tun_src(struct net *net, struct net_device *dev,
> -			struct in6_addr *daddr, struct in6_addr *saddr,
> -			struct in6_addr *route_tunsrc)
> +static int set_tun_src(struct net *net, struct net_device *dev,
> +		       struct in6_addr *daddr, struct in6_addr *saddr,
> +		       struct in6_addr *route_tunsrc)
>  {
>  	struct seg6_pernet_data *sdata = seg6_pernet(net);
>  	struct in6_addr *tun_src;
> +	int err = 0;
>  
>  	/* Priority order to select tunnel source address:
>  	 *  1. per route source address (if configured)
> @@ -128,12 +129,14 @@ static void set_tun_src(struct net *net, struct net_device *dev,
>  		if (!ipv6_addr_any(tun_src)) {
>  			memcpy(saddr, tun_src, sizeof(struct in6_addr));
>  		} else {
> -			ipv6_dev_get_saddr(net, dev, daddr,
> -					   IPV6_PREFER_SRC_PUBLIC, saddr);
> +			err = ipv6_dev_get_saddr(net, dev, daddr,
> +						 IPV6_PREFER_SRC_PUBLIC, saddr);
>  		}
>  
>  		rcu_read_unlock();
>  	}
> +
> +	return err;
>  }
>  
>  /* Compute flowlabel for outer IPv6 header */
> @@ -164,8 +167,14 @@ static int __seg6_do_srh_encap(struct sk_buff *skb, struct ipv6_sr_hdr *osrh,
>  	struct ipv6hdr *hdr, *inner_hdr;
>  	struct ipv6_sr_hdr *isrh;
>  	int hdrlen, tot_len, err;
> +	struct in6_addr saddr;
>  	__be32 flowlabel;
>  
> +	err = set_tun_src(net, dev, &osrh->segments[osrh->first_segment],
> +			  &saddr, route_tunsrc);
> +	if (unlikely(err))
> +		return err;
> +
>  	hdrlen = (osrh->hdrlen + 1) << 3;
>  	tot_len = hdrlen + sizeof(*hdr);
>  
> @@ -213,7 +222,7 @@ static int __seg6_do_srh_encap(struct sk_buff *skb, struct ipv6_sr_hdr *osrh,
>  	isrh->nexthdr = proto;
>  
>  	hdr->daddr = isrh->segments[isrh->first_segment];
> -	set_tun_src(net, dev, &hdr->daddr, &hdr->saddr, route_tunsrc);
> +	hdr->saddr = saddr;
>  
>  #ifdef CONFIG_IPV6_SEG6_HMAC
>  	if (sr_has_hmac(isrh)) {
> @@ -251,12 +260,18 @@ static int seg6_do_srh_encap_red(struct sk_buff *skb,
>  	int hdrlen = ipv6_optlen(osrh);
>  	int red_tlv_offset, tlv_offset;
>  	struct ipv6_sr_hdr *isrh;
> +	struct in6_addr saddr;
>  	bool skip_srh = false;
>  	__be32 flowlabel;
>  	int tot_len, err;
>  	int red_hdrlen;
>  	int tlvs_len;
>  
> +	err = set_tun_src(net, dev, &osrh->segments[first_seg], &saddr,
> +			  route_tunsrc);
> +	if (unlikely(err))
> +		return err;
> +
>  	if (first_seg > 0) {
>  		red_hdrlen = hdrlen - sizeof(struct in6_addr);
>  	} else {
> @@ -300,11 +315,10 @@ static int seg6_do_srh_encap_red(struct sk_buff *skb,
>  	 * always comes in the pushed IPv6 header.
>  	 */
>  	hdr->daddr = osrh->segments[first_seg];
> +	hdr->saddr = saddr;
>  
>  	if (skip_srh) {
>  		hdr->nexthdr = proto;
> -
> -		set_tun_src(net, dev, &hdr->daddr, &hdr->saddr, route_tunsrc);
>  		goto out;
>  	}
>  
> @@ -340,7 +354,6 @@ static int seg6_do_srh_encap_red(struct sk_buff *skb,
>  
>  srcaddr:
>  	isrh->nexthdr = proto;
> -	set_tun_src(net, dev, &hdr->daddr, &hdr->saddr, route_tunsrc);

Nit: The label could be renamed since we have set src addr.

>  
>  #ifdef CONFIG_IPV6_SEG6_HMAC
>  	if (unlikely(!skip_srh && sr_has_hmac(isrh))) {
> -- 
> 2.34.1
> 

Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
