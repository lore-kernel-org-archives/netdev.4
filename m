Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797852065;
	b=ryDlgS9Hc3fkg/COLwE4eIkgjX7zanMCCTvaOqx/xJ6FuaMkK7iklRCGRwj1N64UBQGD
	 IXjU701FhrSWgZ6DJryAZatirDKPMc6Mhvsw1LuLBjmsy10LlPshSyGmm9b3uZqkiTZk1
	 1Gk8AK9Z4xAECS3zGQJnXRVhQ64pGwVFWa9IOmnMQCYglgf6tjibxf/nITkq9V/rYHYVO
	 WYUYxcRSHNbhTi1VIMiKOA3t0v2+kFEoNZBttlO7g613C9OJvj2yIqP/EU75FAolhg57s
	 IlwgCQF1qGKtp2u5zFCmTWrcKya/dy62sxqvdiDwzkuhLGmfLeARziecpH5UU3OyVbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797852065;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=qXKn8WN1TO5aewESuX6AMaO6QHsi0tTk+3bjyeA+wSk=;
	b=MadY4ouCA6eE5LF29U4UgSMbZdJaSzVSiTNMC9Dc4WBi3Jd6dpiirp4VrAn37k4XUFyw
	 gVC3P8xygpFOMsdvkw1i+PBSRday+dCGWn+msbCRJ3IZP0xTvMF1I/tx+5p95LYJYvNP6
	 0JTIYhkB2kE5+cZUNnmhrWfkSSJGaMekV3XKknBDnec0JTCoWaLqRbvVTBwpmtDmwG1wK
	 l5i55gyt9qF0NduIIIEvZVvSzWSD8YFKoK/5ylSd0ez5IvViHqEoDR6WrTDeDm7Hak2WG
	 qbGrg+zVLpBJS8LGDItkocGYfrwRVwqvaedDFWFaTYuzrhrIK5E9CbJ5SUuf6xLbG/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Tm4/IAME";
	arc=none smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C8E7606A31A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 11:21:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C8E7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tm4/IAME
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c565c047fcso2637368e87.1
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 03:21:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797852064; x=1798456864; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qXKn8WN1TO5aewESuX6AMaO6QHsi0tTk+3bjyeA+wSk=;
        b=Tm4/IAMEjsEx7/SNxMNh9MSUugw5hFvedWwjBz1tM7SVdRnJtFKa6FM3de7mjyHoYl
         zSdNIznEQaPLNW/Fv+piRsvXEnHFr9mGksCm1ZoUzKgfa0/MQVHt+t3ylMbewWQbopAI
         KIuSXEqt9fXpy0Rw7oscGZkISkWAzgt0NzutOcOv6i69uKgbu73VdrXuKI0oDvyp95r+
         2h2Lf8oLAf1oancjCnGLXeQFB0tLK1VX3I9FULVivyZClpZHRNcXdMk4rxIwqkBklQRM
         EVJk8IhCYjkw9lFuDyIIBY2E6jNylw5xvOnI5n3ntcQo+bRShTJl0TFfKOuR5DdGu6ca
         h6ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797852064; x=1798456864;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qXKn8WN1TO5aewESuX6AMaO6QHsi0tTk+3bjyeA+wSk=;
        b=Kt5hIv+XkFzsNCaIyU1kwmW7wAGyxzVPfs5uoDNupSDsle01uJycbqKz09cEM6cS+9
         KAg+15poT/gO9rjK6cupsF/vISEOollPCJ7Pvxui1P6Bq4RF7NF3pY4BFrqWxoT7Clix
         anzaHorpHkZfC3Dmr1fhaYXsvoXVx4gABSEKjn9TtENBCNcKxnJhOhhJ2o7t8qMdWd7F
         d0pOOu/FDUhi1hYJ86+OWfDDPQwGDSaJMJVDmvAB5P2cs1hNfeHb2o8Mwk7KrIoIXXg+
         5ZnRavK+W1LgOm4C4Z0Eo8Ow4Wdkg+7d8LJJq3dhb6whITp01AitdDtMKYPuJJOWRsFj
         y/xQ==
X-Forwarded-Encrypted: i=1; AL+hErHrIaeAwRLLns4En4lGiHKcHKnpRXvz/dzda4BveVOW7jRGt305D1lf0xgrcCvzg13q58sqi3U=@vger.kernel.org
X-Gm-Message-State: AB4q+uHEsEJRruxu1cX18X1FjI9UY4GyTG1m8GHfxqjFFjsRXGGFJYFN
	Ifv7xzTRX077DuvIM2cS031E9Hscg8z/C/nVhOXcchT3ptV86+y0YfAJ
X-Gm-Gg: AZFdTZfI7iaweK5qeKV4TLsxtgNQw1dUA0pL/LJFgkHg24FMkf05rbwW/i4QTP4cctH
	nFTECJ3KZSEWXJVpDH0icM+Ir2tyRxYOgxQroZqY9V2f8frMaD1ty/Mju5IJ6JcFTAWgIEAxT8q
	itIxRfEwZzhrm5wIAkQ3XxJyGpAmWU/DdCKQwl5rSHCNtD7naRl2dQVp1KkNtDlffjo4DQ6IkzJ
	LCIyWdtmkNrhb3NPLqRXWtjSG5P79vsG5BeNAKDdEdZ7ineIow7wEBVvO1e03dFQFShG4x0TAia
	ZhmC2MaYB41o+9ytql1gz2x32Cb7kZfxFk2DR7V6PyOrfIXC4Y8ptgA45X1TdNKeI/DzkK2xMeq
	HYm1IDhKCj3AH4eRQG3wsXTJCjpE1uZHun5YD+hSwkCn2Vsv4ojZsy86b1QaIZXkHklIYQDavM+
	gTi0OkxdXBq89t/XnoADhefogr8Wg4pLX1u5ZBnBcCcQtks6vBQKRw5HMmcQ6Qs6YwBnqFPS6sG
	vTg8jZwz5Q1e6DkBmH7RhArDE7j6VxYWnmO8/cwccM6wcnricSX2Q0wCOKFGd2r/uiQ3Al2B8QK
	ENhrylppf8ikCVUj4SnCfLnyXqWq+kpgeuJdEcgUgGCm5qbokqDV8ySV+yp516oPrpt7SDuKeO5
	FQtSiqErSxhkL3AKzOihOFVy1RQAlLCayyxoRopDXiGs0t7WKltv5epIQ
X-Received: by 2002:a05:6512:2520:b0:5c5:8110:fd07 with SMTP id 2adb3069b0e04-5c58110fe83mr1340407e87.67.1797852063119;
        Mon, 21 Dec 2026 03:21:03 -0800 (PST)
Received: from pc.tail250202.ts.net ([87.110.86.243])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e8d68b5sm1371084e87.12.2026.12.21.03.21.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:21:02 -0800 (PST)
Date: Mon, 21 Dec 2026 13:21:01 +0200
From: Janis Edvarts Lacis <janislacis06@gmail.com>
To: Qiliang Yuan <qiliang.yuan@linux.dev>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
	Jason Wang <jasowangio@gmail.com>, Eugenio =?utf-8?B?UMOpcmV6?= <eperezma@redhat.com>, 
	Yaohan Li <shunsheng1218@gmail.com>, kvm@vger.kernel.org, virtualization@lists.linux.dev, 
	netdev@vger.kernel.org
Subject: Re: [PATCH] vhost/net: drop the second grace period from
 vhost_net_release()
Message-ID: <pspk2ivairov3r5gelnxlbl22ewgu76bxqrhtjpqa3o2obzzky@zfpghp6fqvjt>
References: <20261220-feat-vhost-net-release-gp-v1-1-a9609d0983d8@linux.dev>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261220-feat-vhost-net-release-gp-v1-1-a9609d0983d8@linux.dev>

On 20 Dec 21:04, Qiliang Yuan wrote:
> vhost_net_release() waits for an RCU grace period after putting the
> sockets, so that vhost_zerocopy_complete() is done touching the
> virtqueue before it is freed. Since vhost_dev_cleanup() is called
> with sync set, it waits for a grace period of its own before freeing
> the workers, and that one already comes after vhost_net_flush() saw
> every zerocopy callback drop its ubufs reference.
> 
> Closing a vhost-net fd thus waits for two grace periods back to back.
> An off-CPU profile of VM lifecycle syscalls on a 32-vCPU guest showed
> close() of /dev/vhost-net sleeping about 5 ms in vhost_dev_cleanup()
> and another 8 ms in vhost_net_release(). A VMM closes one such fd per
> queue pair, so tearing down a multiqueue NIC pays this per queue.
> 
> Drop the synchronize_rcu() in vhost_net_release(). A callback that
> can still be inside its RCU read-side section has already dropped
> its ubufs reference, so it started before the grace period in
> vhost_dev_cleanup() and has left the section when that returns. No
> new callback can start, as the backends are already detached.
> 
> Closing owned vhost-net fds, with or without a tap backend, takes
> (median of three rounds of twenty runs each, range of the round
> medians in parentheses):
> 
>   fds  backend  before (ms)            after (ms)           change
>     1  none      11.82 (11.75-11.83)     7.81 (7.78-7.83)    -33.9%
>     1  tap       11.63 (11.63-11.69)     7.70 (7.68-8.60)    -33.8%
>     8  tap      100.73 (99.75-100.79)   56.65 (56.51-57.91)  -43.8%
> 
> Fixes: 803b45f83129 ("vhost: synchronize worker freeing on vhost-net teardown")
> Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
> ---
>  drivers/vhost/net.c | 7 +++++--
>  1 file changed, 5 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/vhost/net.c b/drivers/vhost/net.c
> index 4b325e771645e..d14b944905186 100644
> --- a/drivers/vhost/net.c
> +++ b/drivers/vhost/net.c
> @@ -1452,14 +1452,17 @@ static int vhost_net_release(struct inode *inode, struct file *f)
>  	vhost_net_stop(n, &tx_sock, &rx_sock);
>  	vhost_net_flush(n);
>  	vhost_dev_stop(&n->dev);
> +	/*
> +	 * Rely on the grace period in here to also cover the zerocopy
> +	 * callbacks that dropped the last ubufs references in
> +	 * vhost_net_flush().
> +	 */
>  	vhost_dev_cleanup(&n->dev, true);
>  	vhost_net_vq_reset(n);
>  	if (tx_sock)
>  		sockfd_put(tx_sock);
>  	if (rx_sock)
>  		sockfd_put(rx_sock);
> -	/* Make sure no callbacks are outstanding */
> -	synchronize_rcu();
>  	/* We do an extra flush before freeing memory,
>  	 * since jobs can re-queue themselves. */
>  	vhost_net_flush(n);
> 
> ---
> base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
> change-id: 20261220-feat-vhost-net-release-gp-1518f1b3efc4
> 
> Best regards,
> -- 
> Qiliang Yuan <qiliang.yuan@linux.dev>

The patch looks good, I'm not sure the Fixes: tag is needed though -
this is more of an optimization than a fix.

Reviewed-by: Janis Edvarts Lacis <janislacis06@gmail.com>

Best regards,
Janis
