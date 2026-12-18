Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797575123;
	b=Sf5/kSr0Zoqu0JW4/Cq029Xu4Q5UNsvfppw/BjZ7LizixG0X3N2j9ntOU6e0KTxRHpil
	 8aOVAmjacZB+/aOjZlpuyOliQr5ChCUs49HhwaK5LhOJ8ALQuHTOGIJYqvxQRAxsqc17J
	 /ES9sVHGZxm7GMeFEPLUBxTDbgACrhH/jz7XodSffgz++8qtfQEi2BPwGWqVx9Jc4DDtW
	 jeM7wsy84PDoVVFOSBID/3Q+N3AYPpygtpPYxuTAySyzIb0H2766r+tj0dQ4bfSL4h5d6
	 JasSFIzNNU2TKsyk8GFEb8q5rJruwQ5Pq3lR10hJZx7WxAYxbCsTMQmTqk6eDIkbJjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797575123;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=J2i5Vu8heNB8btqPbxFwT3YTSS7nHt10O0+2qDLu3pk=;
	b=OtbzPj9glW84JJUgvO4NdtiRCsz6656s9ZfauUX1d7lmwnCA2Fr39+mhDGSOMCmKZYa2
	 Nb4xw+OFdhkvUUJW54ADIDbqJ6EsJqlIzSE5Or2cHBMnCtZvdPoG4nUJA8wxY7NQ7o7rF
	 jbaUqEVQyFv3q2ng6fhJHjo5xoIjk+pAjMm2VzmB1u/1+yrFR+PJcfZMKo37CfDoAI0iA
	 u9tJXK5l7EBMFXep0GmEjmqtsBkF/c5Jka2W/u134/vX1DMy8Wj2T5KRIlaFT49ErtZAP
	 jZ9Ol99Zn45ne0vO7PoBGgZ/0pVHosri5RgHbSFaQskQ3+8mpHVyBTzXSW2XoMSACow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VimMh3NE;
	arc=none smtp.remote-ip=95.215.58.136
Received: from mta1.migadu.com (out-136.mta1.migadu.com [95.215.58.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30A21606A31D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 06:25:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30A21606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VimMh3NE
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=U9eKAUjK7x76dra5drYsK+ex0hmPKuADNCdumvLx9Zc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797575120; v=1; x=1798179920;
 b=VimMh3NEeEYALzWiVyiHgFli9MeTczSBm2b7hjasFn5EA3LPQkwRcwmk9MWmfiLWyDL8IC0I
 YsfznVYdAhwWj84d/b3OhO/XEf/hSEWGpIg6rDqEQJWS3e5ieXOooXDAs+3u0sDvELcXILKaBzN
 a/4EdKhqzP/PsVgxhDTjyH5I=
X-Envelope-To: netdev@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id 889119b0b520d357;
	Fri, 18 Dec 2026 06:25:18 +0000
X-Mizu-Trace-ID: 889119b0b520d357
X-Migadu-Flow: FLOW_OUT
Date: Fri, 18 Dec 2026 14:25:05 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: Eric Dumazet <edumazet@kernel.org>
Cc: "David S . Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>,
	Simon Horman <horms@kernel.org>, netdev@vger.kernel.org
Subject: Re: [PATCH net 0/2] ipv4: do not let RTM_GETROUTE replies carry a
 stale skb->dev
Message-ID: <ayTRwbkeP8Y32Rwt@fedora>
References: <20261216182437.466120-1-edumazet@kernel.org>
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
In-Reply-To: <20261216182437.466120-1-edumazet@kernel.org>

On Wed, Dec 16, 2026 at 07:24:34PM +0100, Eric Dumazet wrote:
> RTM_GETROUTE requests with RTA_IIF store the input device in skb->dev,
> without holding a reference on it. Two paths then hand an skb still
> carrying this pointer to rtnl_unicast() after the RCU section has
> ended. netlink_unicast() runs the socket filter of the receiver, which
> can dereference skb->dev (SKF_AD_IFINDEX, SKF_AD_HATYPE,
> __sk_buff->ifindex) after the device has been freed.
> 
> Patch 1 fixes the reply sent by inet_rtm_getroute(), as reported by
> Manas.
> 
> Patch 2 fixes the copy of the request that ipmr_get_route() queues on
> an unresolved MFC entry, for up to ten seconds. This one was found by
> an AI coding assistant during code review while looking at the first
> report, and was not triggered.
> 
> The two patches are independent.
> 
> Eric Dumazet (2):
>   ipv4: do not leak RCU protected skb->dev in inet_rtm_getroute()
>   ipmr: do not keep skb->dev in queued netlink route queries
> 
>  net/ipv4/ipmr.c  | 8 +++++++-
>  net/ipv4/route.c | 6 ++++++
>  2 files changed, 13 insertions(+), 1 deletion(-)
> 
> 
> base-commit: f998ab28f0c6bbb102422bdec090ed008ddc5103
> -- 
> 2.53.0
> 

Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
