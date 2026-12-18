Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797636868;
	b=28eXIORzUyQtG/4N3VHOAt/ymgUqe7GIRnR1d/EK0Fhky/OqR9cXIaTvNOBCE4UXG1UK
	 Avvo1Z4kyM8ubMAVdfD30MUYTTGdi3/f8sy/pCEy7wrTj20Cbqg6bq7ezQnQ8ogRzbSYS
	 LBUrUKb8nEpedtFy2fVGFxH8FeP0ETAWqi+kT9Qnksx1wZgYPv6aAY8OZEUk65p6wnzs/
	 Ym3NB5Jo6rzQrO4FJSeQKsgVYtYAcOTQX2RDDaqUCcH3ps5UWU5ScwIuvrtkBaru6g7Al
	 0kk82sOGuaPSrRr06hsyAGIkpu/ukHXLDubFbtP5qgmSPs/LIxDzaQIbY2gfhXV6TKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797636868;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=tmxiH8CmvuuMHNNClA7aFoq95nigXsrHwIB8nazk150=;
	b=qCu4WUXyFUIpysN5Qs0j/UzT9mSLgpDymwXr7on82IArAIk4ze+V68ZN1RBXPTlN+qxj
	 njlnPMXJCt0x7AePtJo+96TYqMowZDhpVKnKf9kRVN/8EjSdPHE4HkAC525paNR9tF3cP
	 cfay5HV5U9TEyAGBfe2vP+xVdy16LOo/Kx17vWpfDGSSGlCcNkyuikeDj2HiQN4X8Du/W
	 b1hsLq4k0Go2rOFOQ54ZYFQOdEwjZne8x10caxQJ9ZULNXvbZxYbMahmtl21tkxa0Ianl
	 43NIngmVmBIMaccmcKlT9XzNj4o9+xHEbaCNL/TQ4A5ekZ0pfAJrNSDnx1Osgb8zD4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gsrHVwRJ;
	arc=none smtp.remote-ip=209.85.219.72
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC3FB606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 23:34:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC3FB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gsrHVwRJ
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-921d32919a3so68813496d6.2
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 15:34:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797636867; x=1798241667; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tmxiH8CmvuuMHNNClA7aFoq95nigXsrHwIB8nazk150=;
        b=gsrHVwRJ2kD06BuNHcM0JuzelPAW3SP7Ziwgomzk/bGwqhoi85SRFPeh+YGwlvf51/
         vT3cnYN90OiPun5M50qqYXyjRMxfZ9isut7sOqMTo9dVZ8ecJ3szoWh2x2LwEEf5yyk4
         q7ANosOqad38+EykyLIKOLI6ZeGEaptgznRA7TWTXmqZepwcQr7WX+IbNSQmiTda/Klt
         +Wb9bI4nVCKibju95p43LDsnaiC66B7RNrVZRRNiM+K+D1vwh/s2szG/RgpiAM7cfgEO
         b/hlUREfnIblB6EPuIYWdL9e7T2ndV/3LBFBoSS/z1Q6KC+c9EfAHb2PKxeMUmfhYxIo
         08uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797636867; x=1798241667;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tmxiH8CmvuuMHNNClA7aFoq95nigXsrHwIB8nazk150=;
        b=XuA9lIVQ7lip4/8GLwNVpQJCfMuedr3DKZPNAtltnSpsJylAkG/IcqORD/ZFTHbOKD
         xAYb/fcpL2eI93mb6yFetQ+RL5lLFNGENxTtvYmJ1v72riKy70tk7xrVXosI9yoNrYnE
         TQVNBlC+g6gOe7zs8xV0xiVNI4c7ej2CtSr5ctZus/IQeByozA0LkE2h9Gb0A+aW31k0
         valau+DXZ1TahftVjLQ/l0SkCwreYZt9d6QMK+Eb1Y/F8zQi4jPiayN4Be8js0nqazJY
         0ecfBDYdwjcmHdBSdFeA2z/a5Ey38IXKrXcmnDh7uoXSWlB52PJrjwqRSlj75vy2puvk
         n9hA==
X-Forwarded-Encrypted: i=1; AL+hErHQpIiOd2uCQ1XV3OpFQ6n5xcvsIEuwrvzPZdEWYwFVptF3zzD64o4H+C+O5WNWua6E2oQtpLw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFtVWi/Op9cC+8Pp7gvgR4GDZq/6ZNkkeCdQCgO7LQUhT3HCs7u
	7bvvd/4TsLR7cJkBCoQA1HrnZAC7QZ8UTNhLd2Luu9uy6vB9yOiP5SOzKwXFOwYvPmWYuIeIJtM
	BWj1pw5XZCA==
X-Received: from qvxq15.prod.google.com ([2002:ad4:574f:0:b0:921:e165:46bb])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:4612:b0:921:1dd0:f0f
 with SMTP id 6a1803df08f44-9246eb5c6camr2074576d6.23.1797636866498; Fri, 18
 Dec 2026 15:34:26 -0800 (PST)
Date: Fri, 18 Dec 2026 18:34:25 -0500
In-Reply-To: <20261216174203.783953-1-namangulati@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216174203.783953-1-namangulati@google.com>
Message-ID: <willemb.3476ccbd5dbad@google.com>
Subject: Re: [PATCH net v2] veth: check NETIF_F_GRO in dev->features instead
 of wanted_features
From: Willem de Bruijn <willemb@google.com>
To: Naman Gulati <namangulati@google.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>, netdev@vger.kernel.org, 
	Naman Gulati <namangulati@google.com>, 
	syzbot+7e247f00fa813c05826b@syzkaller.appspotmail.com, 
	Tianyi Gao <tianyi@cloudflare.com>
Content-Type: text/plain; charset="utf-8"

Naman Gulati wrote:
> veth_gro_requested() checks dev->wanted_features & NETIF_F_GRO instead
> of dev->features & NETIF_F_GRO. It originally inspected wanted_features
> in commit d3256efd8e8b ("veth: allow enabling NAPI even without XDP")
> because attaching an XDP program used to force NETIF_F_GRO into
> dev->features. Commit d7db7775ea2e ("net: veth: do not manipulate GRO
> when using XDP") removed that manipulation, and per the documentation
> dev->wanted_features should never be referenced in drivers.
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
>   a NAPI instance that was never enabled. On error rollback,
>   netif_napi_del() leaves NAPI_STATE_SCHED | NAPI_STATE_NPSVC set, so
>   napi_disable_locked() loops forever in usleep_range() while holding
>   rtnl_lock() and netdev_lock().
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
> Changes in v2:
> - Drop unnecessary double negation in veth_gro_enabled() (Willem)
> 
> Note: Will attempt a follow-up cleanup on net-next to check rq->napi
> directly for runtime NAPI state instead of inferring it from
> NETIF_F_GRO.
> 
> v1: https://lore.kernel.org/netdev/20261210010619.2951903-1-namangulati@google.com/
> 
>  drivers/net/veth.c | 20 ++++++++++----------
>  1 file changed, 10 insertions(+), 10 deletions(-)
> 
> diff --git a/drivers/net/veth.c b/drivers/net/veth.c
> index faa837acea7b7..a6108ae8d54c2 100644
> --- a/drivers/net/veth.c
> +++ b/drivers/net/veth.c
> @@ -1124,9 +1124,9 @@ static void veth_napi_del(struct net_device *dev)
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
>  static int veth_enable_xdp_range(struct net_device *dev, int start, int end,
> @@ -1190,7 +1190,7 @@ static void veth_disable_xdp_range(struct net_device *dev, int start, int end,
>  
>  static int veth_enable_xdp(struct net_device *dev)
>  {
> -	bool napi_already_on = veth_gro_requested(dev) && (dev->flags & IFF_UP);
> +	bool napi_already_on = veth_gro_enabled(dev) && (dev->flags & IFF_UP);
>  	struct veth_priv *priv = netdev_priv(dev);
>  	int err, i;
>  
> @@ -1224,7 +1224,7 @@ static void veth_disable_xdp(struct net_device *dev)
>  	for (i = 0; i < dev->real_num_rx_queues; i++)
>  		rcu_assign_pointer(priv->rq[i].xdp_prog, NULL);
>  
> -	if (!netif_running(dev) || !veth_gro_requested(dev))
> +	if (!netif_running(dev) || !veth_gro_enabled(dev))
>  		veth_napi_del(dev);
>  
>  	veth_disable_xdp_range(dev, 0, dev->real_num_rx_queues, false);
> @@ -1268,7 +1268,7 @@ static void veth_disable_range_safe(struct net_device *dev, int start, int end)
>  	if (priv->_xdp_prog) {
>  		veth_napi_del_range(dev, start, end);
>  		veth_disable_xdp_range(dev, start, end, false);
> -	} else if (veth_gro_requested(dev)) {
> +	} else if (veth_gro_enabled(dev)) {
>  		veth_napi_del_range(dev, start, end);
>  	}
>  }
> @@ -1295,7 +1295,7 @@ static int veth_enable_range_safe(struct net_device *dev, int start, int end)
>  			veth_disable_xdp_range(dev, start, end, true);
>  			return err;
>  		}
> -	} else if (veth_gro_requested(dev)) {
> +	} else if (veth_gro_enabled(dev)) {
>  		return veth_napi_enable_range(dev, start, end);
>  	}
>  	return 0;
> @@ -1313,7 +1313,7 @@ static void veth_set_xdp_features(struct net_device *dev)
>  				     NETDEV_XDP_ACT_REDIRECT |
>  				     NETDEV_XDP_ACT_RX_SG;
>  
> -		if (priv_peer->_xdp_prog || veth_gro_requested(peer))
> +		if (priv_peer->_xdp_prog || veth_gro_enabled(peer))
>  			val |= NETDEV_XDP_ACT_NDO_XMIT |
>  			       NETDEV_XDP_ACT_NDO_XMIT_SG;
>  		xdp_set_features_flag(dev, val);
> @@ -1416,7 +1416,7 @@ static int veth_open(struct net_device *dev)
>  		err = veth_enable_xdp(dev);
>  		if (err)
>  			return err;
> -	} else if (veth_gro_requested(dev)) {
> +	} else if (veth_gro_enabled(dev)) {
>  		err = veth_napi_enable(dev);
>  		if (err)
>  			return err;
> @@ -1444,7 +1444,7 @@ static int veth_close(struct net_device *dev)
>  
>  	if (priv->_xdp_prog)
>  		veth_disable_xdp(dev);
> -	else if (veth_gro_requested(dev))
> +	else if (veth_gro_enabled(dev))
>  		veth_napi_del(dev);
>  
>  	return 0;
> @@ -1644,7 +1644,7 @@ static int veth_xdp_set(struct net_device *dev, struct bpf_prog *prog,
>  
>  	if (old_prog) {
>  		if (!prog) {
> -			if (peer && !veth_gro_requested(dev))
> +			if (peer && !veth_gro_enabled(dev))
>  				xdp_features_clear_redirect_target(peer);
>  
>  			if (dev->flags & IFF_UP)
> 
> base-commit: 548a0565220f0d095aa203f03f0c84dd33f5cebc
> -- 
> 2.56.1.987.g2ec0ab4260-goog
> 

Unfortunately does not apply cleanly. Please rebase and resubmit.

pw-bot: cr

