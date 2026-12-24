Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075959;
	b=T9R0ALXHHcevzIoun7mPDoDaLHiBvdVKSjqwct1LPfyAvtA3ud8z/xRC2eXv6XbDVvjx
	 bkWUZH120OxeT+uc3d8dCFAgbpCipTHMjapcTvFtobPJHys2FTPDv4hGcJmKO379azeQM
	 xIWTk/DJ+bkLBl6uizVI2D+s8bka4//0x/vvIK6YBV0dZcqSA5BojUlQ5KnNOBGPcwN3E
	 bIl2fYyT0CYG5t1deN+jJmdyOIWkYi6idyd9ju7IoQlnrIFYOfAo/QD2Frvmv7mGheVrc
	 JVGMzXk9Glz0AoEVei64efVwxjMrB4ZGKeCKmO5pMjwBbNtpY3Cl9IEbA0T5ZfwBj9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075959;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=qaWzQXzjRgz4w3rGgAbcBypbTop7ttv2ojis1Rx0zvA=;
	b=K/Eo7VDTg5QIE61uDveX+8HBVoIDjYm/Cn8pw56zz4a+ltDbIJWSzq6OJDZ79qWLnyVX
	 Xe7WZCx8rOAG6JeuzpUk1QU1E4WTwF69/aDAgsTGaOlq0CjPA3x7EAxfExtkIvIxuuSgi
	 ubM4qvmA4fht0czZ3Qq/0BwTRy6AhTWn54o/XQeiHTpp/PG2fSqmWW84lahE678QyxEQ8
	 OQHOuS1DeHc+r3sBDGHgGP2JgbljKDMMioqBZ0WRoGSUp49u4GXgUbsy7OHHXnPs4C2cW
	 wNlwFHgsOgrY3yYxpYluu3LAY8rwM6Z3JJufW26msNXSGKcXdOmP8HPsNApQ9NJOZPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Rqw5Ix6V;
	arc=none smtp.remote-ip=91.218.175.34
Received: from out-34.mta0.migadu.com (out-34.mta0.migadu.com [91.218.175.34])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77AB2606A31A
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 01:32:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77AB2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Rqw5Ix6V
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ZceiY8dl+wVZ2eKcCUy2cEAEMLg7+mPhVO4TSjHOyuM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798075956; v=1; x=1798680756;
 b=Rqw5Ix6VKg7qX1tT7L722k54wWPo9xgtP4xXsMHg2sSOX8E3hwa2Ap05b2pLTDKOcmjGMXik
 lQxB5sqp1Vg740gdq16iEmr1DyNYI2hvaLdV+9eXI8Hf2UqPcT4weAiYsQMoifcXtUpreEgWTaK
 C3QgErLbEXmqUHqiQ2PvOYWU=
X-Envelope-To: netdev@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 9a32726184f0938d;
	Thu, 24 Dec 2026 01:32:36 +0000
X-Mizu-Trace-ID: 9a32726184f0938d
X-Migadu-Flow: FLOW_OUT
Date: Thu, 24 Dec 2026 09:32:25 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: Naman Gulati <namangulati@google.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>, netdev@vger.kernel.org,
	syzbot+7e247f00fa813c05826b@syzkaller.appspotmail.com,
	Tianyi Gao <tianyi@cloudflare.com>
Subject: Re: [PATCH net v4] veth: check NETIF_F_GRO in dev->features instead
 of wanted_features
Message-ID: <ayx2KeGPT8-v2IDT@fedora>
References: <20261224000703.2418126-1-namangulati@google.com>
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
In-Reply-To: <20261224000703.2418126-1-namangulati@google.com>

Hi Naman,
On Thu, Dec 24, 2026 at 12:07:03AM +0000, Naman Gulati wrote:
> veth_gro_requested() checks dev->wanted_features & NETIF_F_GRO instead
> of dev->features & NETIF_F_GRO. It originally inspected wanted_features
> in commit d3256efd8e8b ("veth: allow enabling NAPI even without XDP")
> because attaching an XDP program used to force NETIF_F_GRO into
> dev->features. Commit d7db7775ea2e ("net: veth: do not manipulate GRO
> when using XDP") removed that manipulation, and per the documentation
> dev->wanted_features should never be referenced in drivers.

Since commit d7db7775ea2e removed this manipulation, should the Fixes tag
point to this commit?

Thanks
Hangbin

> 
> When userspace enables NETIF_F_GRO via ethtool on an IFF_UP veth device,
> ethtool sets NETIF_F_GRO in dev->wanted_features before calling
> __netdev_update_features() and leaves it set even if ndo_set_features
> fails and the napi was never enabled, yet still causing
> veth_gro_requested() to return true.
> 
> Subsequent paths that use veth_gro_requested() to infer whether GRO NAPI
> is active then operate on uninitialized or deleted NAPI state:
> 
> - veth_close() calls veth_napi_del() -> napi_disable(&rq->xdp_napi) on
>   a NAPI instance that was never added, so rq->xdp_napi.dev is NULL and
>   napi_disable() dereferences NULL in netdev_lock().
> 
> - veth_enable_xdp() sees napi_already_on == true, skips NAPI setup, and
>   publishes an uninitialized rq->napi pointer.
> 
> - veth_disable_xdp(), veth_enable_range_safe(),
>   veth_disable_range_safe(), and veth_set_xdp_features() similarly
>   become inconsistent with the active NAPI state.
> 
> Check dev->features & NETIF_F_GRO instead and rename
> veth_gro_requested() to veth_gro_enabled() for clarity.
> 
> Fixes: d3256efd8e8b ("veth: allow enabling NAPI even without XDP")
> Reported-by: syzbot+7e247f00fa813c05826b@syzkaller.appspotmail.com
> Closes: https://lore.kernel.org/netdev/6b19f674.032c4f57.1554a0.0007.GAE@google.com/
> Signed-off-by: Naman Gulati <namangulati@google.com>
> Reviewed-by: Tianyi Gao <tianyi@cloudflare.com>
> Tested-by: Tianyi Gao <tianyi@cloudflare.com>
> ---
> Changes in v4:
> - Rebase onto latest net/main
> 
> Changes in v3:
> - Rebase onto latest net/main
> 
> Changes in v2:
> - Drop unnecessary double negation in veth_gro_enabled() (Willem)
> 
> Note: Will attempt a follow-up cleanup on net-next to check rq->napi
> directly for runtime NAPI state instead of inferring it from
> NETIF_F_GRO.
> 
> v3: https://lore.kernel.org/netdev/20261220002350.3441721-1-namangulati@google.com/
> v2: https://lore.kernel.org/netdev/20261216174203.783953-1-namangulati@google.com/
> v1: https://lore.kernel.org/netdev/20261210010619.2951903-1-namangulati@google.com/
> 
>  drivers/net/veth.c | 20 ++++++++++----------
>  1 file changed, 10 insertions(+), 10 deletions(-)
> 
> diff --git a/drivers/net/veth.c b/drivers/net/veth.c
> index 482100bce2374..1e6120bded715 100644
> --- a/drivers/net/veth.c
> +++ b/drivers/net/veth.c
> @@ -1179,9 +1179,9 @@ static void veth_napi_del(struct net_device *dev)
>  	veth_napi_del_range(dev, 0, dev->real_num_rx_queues);
>  }
>  
> -static bool veth_gro_requested(const struct net_device *dev)
> +static bool veth_gro_enabled(const struct net_device *dev)
>  {
> -	return !!(dev->wanted_features & NETIF_F_GRO);
> +	return dev->features & NETIF_F_GRO;
>  }
>  
>  static int veth_enable_xdp_range(struct net_device *dev, int start, int end)
> @@ -1231,7 +1231,7 @@ static void veth_disable_xdp_range(struct net_device *dev, int start, int end)
>  
>  static int veth_enable_xdp(struct net_device *dev)
>  {
> -	bool napi_already_on = veth_gro_requested(dev) && (dev->flags & IFF_UP);
> +	bool napi_already_on = veth_gro_enabled(dev) && (dev->flags & IFF_UP);
>  	struct veth_priv *priv = netdev_priv(dev);
>  	int err, i;
>  
> @@ -1266,7 +1266,7 @@ static void veth_disable_xdp(struct net_device *dev)
>  	for (i = 0; i < dev->real_num_rx_queues; i++)
>  		rcu_assign_pointer(priv->rq[i].xdp_prog, NULL);
>  
> -	if (!netif_running(dev) || !veth_gro_requested(dev))
> +	if (!netif_running(dev) || !veth_gro_enabled(dev))
>  		veth_napi_del(dev);
>  	else
>  		synchronize_net();
> @@ -1284,7 +1284,7 @@ static void veth_disable_range_safe(struct net_device *dev, int start, int end)
>  	if (priv->_xdp_prog) {
>  		veth_napi_del_range(dev, start, end);
>  		veth_disable_xdp_range(dev, start, end);
> -	} else if (veth_gro_requested(dev)) {
> +	} else if (veth_gro_enabled(dev)) {
>  		veth_napi_del_range(dev, start, end);
>  	}
>  }
> @@ -1307,7 +1307,7 @@ static int veth_enable_range_safe(struct net_device *dev, int start, int end)
>  			veth_disable_xdp_range(dev, start, end);
>  			return err;
>  		}
> -	} else if (veth_gro_requested(dev)) {
> +	} else if (veth_gro_enabled(dev)) {
>  		return veth_napi_enable_range(dev, start, end);
>  	}
>  	return 0;
> @@ -1325,7 +1325,7 @@ static void veth_set_xdp_features(struct net_device *dev)
>  				     NETDEV_XDP_ACT_REDIRECT |
>  				     NETDEV_XDP_ACT_RX_SG;
>  
> -		if (priv_peer->_xdp_prog || veth_gro_requested(peer))
> +		if (priv_peer->_xdp_prog || veth_gro_enabled(peer))
>  			val |= NETDEV_XDP_ACT_NDO_XMIT |
>  			       NETDEV_XDP_ACT_NDO_XMIT_SG;
>  		xdp_set_features_flag(dev, val);
> @@ -1428,7 +1428,7 @@ static int veth_open(struct net_device *dev)
>  		err = veth_enable_xdp(dev);
>  		if (err)
>  			return err;
> -	} else if (veth_gro_requested(dev)) {
> +	} else if (veth_gro_enabled(dev)) {
>  		err = veth_napi_enable(dev);
>  		if (err)
>  			return err;
> @@ -1456,7 +1456,7 @@ static int veth_close(struct net_device *dev)
>  
>  	if (priv->_xdp_prog)
>  		veth_disable_xdp(dev);
> -	else if (veth_gro_requested(dev))
> +	else if (veth_gro_enabled(dev))
>  		veth_napi_del(dev);
>  
>  	return 0;
> @@ -1656,7 +1656,7 @@ static int veth_xdp_set(struct net_device *dev, struct bpf_prog *prog,
>  
>  	if (old_prog) {
>  		if (!prog) {
> -			if (peer && !veth_gro_requested(dev))
> +			if (peer && !veth_gro_enabled(dev))
>  				xdp_features_clear_redirect_target(peer);
>  
>  			if (dev->flags & IFF_UP)
> 
> base-commit: 3c6ab409dff7480e596f2d1e1e5e29bd583e2d26
> -- 
> 2.98.0.rc2.307.g244b56dba8-goog
> 
