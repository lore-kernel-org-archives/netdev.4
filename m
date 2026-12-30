Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.29
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622749;
	b=HOK+9YLNmJ/wfCP+ydxGxJ+7of+yp81OOgB9YYdZfiJUBURp3sf3x7tmLGMr6THqNhWk
	 GdVpkSrAntUISv8hWvaevVGbE7pg8+XfLMO8UyStz3hhwiODm9/eTYEQKtN4gVJnARRYs
	 sc5dli2HG9XZurKZo48QrqF14Sc5BWc4dRYuhrJrvBB7W8bAeIfuNtz251m+MXJDsTxzd
	 +SdoEjvEZKKREiB9kOlB7oRCr5w/1neO/n0lrNk9EKrFGpKE1nHbv4HIXnsi0VFrL/OKN
	 lguDLPH/dKcO+RpbRpbMgSALH0o3lnKFywCPPUsqJe9/7p9hJR2IDB1/sUhimrPfnkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622749;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=E7HfwPQFAthkwsUC8IKk9s+OS79L/tEYaGTOo80HRt8=;
	b=x8OdifQ34pYKfAN3B8ICBNJuk5yCWgGcxLur7je0MCdqDzoNI5bqTOAPohnuqMSHClug
	 4od9YBYIIrpnzY929FkzlUW+/vV2CltJLsf/QfZl8NS2Hkl/5c9hJL+ySOBUeVFbIbe+v
	 F9OBAecXP5gnVlLfC0ZX8+u5JjwXayO/Y3Vc9yptbIyDmpQi8D6XyJyy9utXRWvZdcgta
	 SXlRx3ghWxTfAk06jYojBfjj9E1JV/6/2RYfVGXxNDCkzpPKdz3Ypw1bDv8T5dKs4YIlY
	 pBCRBBXJLM6okOi+L0/yOB1sLA3SpXf2DG6Q6vlTaCU2sjD17GtsrPIKa/ixuz8JKtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=C4qTEEUB;
	arc=none smtp.remote-ip=91.218.175.29
Received: from out-29.mta0.migadu.com (out-29.mta0.migadu.com [91.218.175.29])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5147606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 09:25:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5147606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=C4qTEEUB
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=xYg8yuakr6LG2HWx8+gBOOBSlPNA4VkXac+HRZPMALA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798622746; v=1; x=1799227546;
 b=C4qTEEUB6ctqobA4V42jChrS0W/5VtOcWEX0OWqMO2dWuuoQivLnCe6LuU/VySHlRHpInrs6
 zEvMZ+erGhbi+cEGWlCPnznEpEOTQkw9S3611XtZamoqsNtVDXls0YU8zKP0WEU6/QrP2TQN3vl
 7avRzeK+ZnqsgMGNCP18OXpw=
X-Envelope-To: netdev@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 48052c35bdbe239a;
	Wed, 30 Dec 2026 09:25:46 +0000
X-Mizu-Trace-ID: 48052c35bdbe239a
X-Migadu-Flow: FLOW_OUT
Date: Wed, 30 Dec 2026 17:25:31 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
Cc: sridhar.samudrala@intel.com, andrew+netdev@lunn.ch, davem@davemloft.net,
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
	netdev@vger.kernel.org
Subject: Re: [PATCH net] net: net_failover: accept only the primary while it
 is present
Message-ID: <azTOC1zTgS8UgSX0@fedora>
References: <20261229171021.2457527-1-harshit.m.mogalapalli@oracle.com>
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
In-Reply-To: <20261229171021.2457527-1-harshit.m.mogalapalli@oracle.com>

On Tue, Dec 29, 2026 at 09:10:21AM -0800, Harshit Mogalapalli wrote:
> The failover receive handler is installed before slave_register() opens
> a running master's standby. A packet received during that open can
> arrive before standby_dev is published. With a primary already attached,
> the old comparison misses the standby and passes its packet to the
> master.
> 
> When a primary is present, pass packets to the master only when they
> came from that primary. This also covers a standby whose registration
> has not finished, without publishing partially initialized state.
> 
> Tool use: Codex identified this problem and helped craft the fix.
> 
> Fixes: cfc80d9a1163 ("net: Introduce net_failover driver")
> Signed-off-by: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
> ---
>  drivers/net/net_failover.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/net/net_failover.c b/drivers/net/net_failover.c
> index c4d39f8b8802..7ade04a9f916 100644
> --- a/drivers/net/net_failover.c
> +++ b/drivers/net/net_failover.c
> @@ -360,12 +360,12 @@ static rx_handler_result_t net_failover_handle_frame(struct sk_buff **pskb)
>  	struct sk_buff *skb = *pskb;
>  	struct net_device *dev = rcu_dereference(skb->dev->rx_handler_data);
>  	struct net_failover_info *nfo_info = netdev_priv(dev);
> -	struct net_device *primary_dev, *standby_dev;
> +	struct net_device *primary_dev;
>  
>  	primary_dev = rcu_dereference(nfo_info->primary_dev);
> -	standby_dev = rcu_dereference(nfo_info->standby_dev);
>  
> -	if (primary_dev && skb->dev == standby_dev)
> +	/* A standby can receive before slave_register() publishes it. */
> +	if (primary_dev && skb->dev != primary_dev)
>  		return RX_HANDLER_EXACT;
>  
>  	skb->dev = dev;
> -- 
> 2.55.0
> 

Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
