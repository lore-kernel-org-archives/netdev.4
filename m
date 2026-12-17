Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499505;
	b=Z+dDNy4pIxQcz5rBEugU73vcGxuuFqCkLkzui8V2pFhQpwDRCEk/PVYHsJwbAR18EAln
	 MU96EtYJi4WtBzIyFokY/BPqOnUoXDTK9ZAwq9qsTgjhnFYuzGY9rjwWMX5XyQlrgDZ5X
	 XYwQbFzYnI9Steqp7ZF3clJmbtEEYcP7pqKDtGJWWha8QXu5nrm5WXrc+3NIGe6RP4Yy0
	 4GwDh9LetblqHOv38+wSPQ+yfdUla1YMdeCk3nKqG5yeGFIVbw5rqXWAf5S35/8P1crGe
	 elF/s+qka+RNbIdXlFv5zllyNNYiRBFM95kKERyHcArC2IN8Y1htV+QyQjHJCZfxEEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499505;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=A6f0pDbB7V5IpY+PMo1yizA6oHDk/5J6I3VinZK3/xM=;
	b=rSTsB2b4t/gqnxpdKabf5JA7XkddtCHeYTHorn9Yau/a/Be3nMUo0Vo43+KuzZt2m8B3
	 G4xmuPx3yMlcRrtJV1icvHFVDR52sqVJRDzlxyD3GzIpv28wg2a+s8NldZSBlNs4593Wq
	 bkWSI9ESvc0LJvBqgLTPvdGtaT2ov/qy1VOQMEK4+OGKdr/XzFOxBLkt5ZUjeRyROkLMz
	 qnyWcQwgTyOsfQsvWxA7MjY5cIkNm3PkbrL6kcx9nYaTcjBsa6Z88En9ON+K/yEMfHth/
	 /NaCDCjMTrGDjJ50x7iRgudvkr5KfTfmUgFC9OKfZ4WYgPJ0oTbt+Gmo3VDXtVWZVGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=By0xZfyJ;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=GSjpJSPp;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22AD0606A338
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 09:25:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22AD0606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=By0xZfyJ;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=GSjpJSPp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797499504;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=A6f0pDbB7V5IpY+PMo1yizA6oHDk/5J6I3VinZK3/xM=;
	b=By0xZfyJUcRbleU2go5cpasGKZm8Q+ziwrEB7qVKfkxqe9TldtM2yidn0at/O5ecqhTwhr
	Yjh550nIZmwcoXrUCJ1Qyc63u8E7n92hhc53Om+CB0cHJBmh4Fyzm5l/xwO6qOuLd8LRwd
	JNXOYqdEcSNq4mMjlikWn6LxG5+SFWQ=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-647-Rc6BHpMPPYSAQN8-ASeh-g-1; Thu, 17 Dec 2026 09:25:01 +0000
X-MC-Unique: Rc6BHpMPPYSAQN8-ASeh-g-1
X-Mimecast-MFC-AGG-ID: Rc6BHpMPPYSAQN8-ASeh-g_1797499500
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4b764ffc014so4829025e9.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 01:25:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797499500; x=1798104300; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=A6f0pDbB7V5IpY+PMo1yizA6oHDk/5J6I3VinZK3/xM=;
        b=GSjpJSPptQGNnskGsRhhJ/Cn0VTy9M0/8sB7M15/8UxeR/KKtK1nzHgNwMYj4j8pyo
         hk6QL3FofOLLVEEdftGGmQ8HglJ7AgUdcGYZZ3lh2x0d92jrNN0xNYbVpkt9Tv84Fi5Q
         eHa0cAug9gczaRdb45NPDzs2MsekvcAx265NwxkXHJOTHTsD39Qd11aZWSMNw4And4IX
         wQybONvCdzsVjUECrRZ/DeTG9Oo/DFQ+nPdGAuLHzq2hqoBVtzVxISJ+uhC1Ww2+iXHt
         n/BVe8zDQ5DLRiOHtWaajBLTj8TXkwUXQsw4jY2nVmeuD3x2XmDFZsQd3a89yyj7CkOS
         5BmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499500; x=1798104300;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A6f0pDbB7V5IpY+PMo1yizA6oHDk/5J6I3VinZK3/xM=;
        b=fdVIfECGcrGXhq5N9Ca+ZXn6/uAyf2Flto06y0HiAC2a+0E6zOK/7CadayvX0/7eRC
         Q9mzFzK3hKvd2DFdEdm2x2dfFGeRumf9B1/DWv73SQug6LWbRv2KT8wzbUhGhhi6N8Zf
         IVyeTJFc+QNEbIaNTjw1a+M2n+5JyU4vE/sUSIt7mUp9TOzm22heefottSYLKK8ZbN9y
         iDILVyP2UubgMTSyripGvIPi/F4gEDiXMoPA23bgRKNhQecYiJHIhGWO5ij/9f1L/l2b
         pDG/toWGUmAyG03ASpgQ3Bm1njVmD56Cp4RRA6DZEMKQHu339oiKJNf5JMvdErVxJfxQ
         gSJw==
X-Forwarded-Encrypted: i=1; AL+hErG5nGprk7tBBmnxRM5PyNa8brbvX3vAnPgqmb6t7O1f3FQzJX4QPnXGqlTP5kDk29EQLNs5CnY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHgGvY5BbyZxRLZP5IjNb2yDsm9zHom0sE/aAz6oc27S8QefK9V
	S/+xryNyGrkyEX9O1tqx9OetJbeHPVaw2kJfDp/WGLIPNCMEwzypLPLyaAzRWN0TvOKJlvuV233
	T1Py3gdQ3B93KKJsolJIOSEmE56wjj0cXQGBZvg8MDfGgyg8+flUv4cI+DA==
X-Gm-Gg: AZFdTZez6qlXWRhPYAXC8pCpJqDW+R+7IdMeVDLrYpaIu2A7cPjLd7O9HHT7Xhu0i4M
	yzMvVN0sNneQhj/XFmL3yxhZ+dzTDc63bb+upQnqwKSl2FHGZGBWrnMMqsUV8Ul55/t84zpDKwg
	WM8QWVfLuMCYiKs+ks8FMqNsmPHzzh+Li5nQCcQ1IvMBxnHXK2KOSVjBZ9DrpRWQhL0Np/Ux04m
	HYT0aiuxiWtYaPULHAznN76G9zqMcXoCs0mVIUyQDCsMFxWNgNG1BIZZzRCO9i1XgdDyKjp1575
	uHcLDWmx3tVqsYPrXnMOrmwesp+82M3gjrB1yICgIGlcTT68//pz2VLrT4M0S4Eb68nM+WW5vhB
	teFWk3samIAjYD+WqkrEAUqb2uS1e+Hr2r6DIlCTnEoe9WCDAV1VC
X-Received: by 2002:a05:600c:5247:b0:4bd:8377:c230 with SMTP id 5b1f17b1804b1-4bd9df451c4mr21313965e9.4.1797499499611;
        Thu, 17 Dec 2026 01:24:59 -0800 (PST)
X-Received: by 2002:a05:600c:5247:b0:4bd:8377:c230 with SMTP id 5b1f17b1804b1-4bd9df451c4mr21313285e9.4.1797499499028;
        Thu, 17 Dec 2026 01:24:59 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348a0basm87028295e9.2.2026.12.17.01.24.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:24:57 -0800 (PST)
Date: Thu, 17 Dec 2026 04:24:54 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
Cc: Jason Wang <jasowangio@gmail.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Jiaming Fan <fan.jiaming@hotmail.com>,
	Willem de Bruijn <willemb@google.com>,
	Yunjian Wang <wangyunjian@huawei.com>,
	Zhao Gongyi <zhaogongyi@bytedance.com>, kvm@vger.kernel.org,
	virtualization@lists.linux.dev, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2] vhost_net: make the XDP batch path drop bad TX
 packets like sendmsg()
Message-ID: <20261217040410-mutt-send-email-mst@kernel.org>
References: <20261209075838.54872-1-yanhaishuang@cmss.chinamobile.com>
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
In-Reply-To: <20261209075838.54872-1-yanhaishuang@cmss.chinamobile.com>

On Tue, Dec 08, 2026 at 11:58:38PM -0800, Haishuang Yan wrote:
> With unlimited sndbuf, handle_tx_copy() batches packets as XDP buffers.
> A packet that vhost_net_build_xdp() rejects with -EINVAL or -EFAULT,
> e.g. one with a bad virtio-net header, is then retried forever and the
> TX queue stalls, while on the sendmsg() path tun rejects the same packet
> and vhost drops it.
> 
> Drop it in the batch path too. -ENOMEM still falls back to the single
> packet path.
> 
> Found by code review. Tested with a bad packet followed by a good one on
> /dev/vhost-net: the queue stalled before, both packets complete after.
> 
> Fixes: 0a0be13b8fe2 ("vhost_net: batch submitting XDP buffers to underlayer sockets")


More like dc9c9e72ff3b?

> Reviewed-by: Jiaming Fan <fan.jiaming@hotmail.com>
> Signed-off-by: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
> ---
> v2:
> - Drop patch 1, the oversized frame is now rejected in tun [1].
> - Reword (Michael, Jiaming), add the missing \n (Jiaming), remove the
>   vhost_tx_batch() call before the drop (Sashiko).
> 
> v1: https://lore.kernel.org/netdev/20261206132636.17250-1-yanhaishuang@cmss.chinamobile.com/
> [1] https://lore.kernel.org/netdev/20261208064041.21819-2-zhaogongyi@bytedance.com/
> 
> The issue was found with the help of an AI coding assistant.
> 
>  drivers/vhost/net.c | 9 ++++-----
>  1 file changed, 4 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/vhost/net.c b/drivers/vhost/net.c
> index 4b325e771645..438a0ef11a75 100644
> --- a/drivers/vhost/net.c
> +++ b/drivers/vhost/net.c
> @@ -824,11 +824,10 @@ static void handle_tx_copy(struct vhost_net *net, struct socket *sock)
>  			err = vhost_net_build_xdp(nvq, &msg.msg_iter);
>  			if (!err) {
>  				goto done;
> -			} else if (unlikely(err != -ENOSPC)) {
> -				vhost_tx_batch(net, nvq, sock, &msg);
> -				vhost_discard_vq_desc(vq, 1, ndesc);
> -				vhost_net_enable_vq(net, vq);
> -				break;
> +			} else if (unlikely(err != -ENOSPC && err != -ENOMEM)) {
> +				/* Bad packet: drop it, as sendmsg() would. */
> +				pr_debug("Fail to build XDP buff: err %d\n", err);
> +				goto done;
>  			}
>  
>  			if (nvq->batched_xdp) {

The only issue is that we have an existing buglet:
sendmsg failures are retried but they increment the
dropped counter in tun.

With this, it will happen more on -ENOMEM.


How to fix that? Probably a sendmsg flag saying "do not increment
on ENOMEM"?




> base-commit: d7125270506fc835861b11c289d2202fea9fc777
> -- 
> 2.43.0
> 
> 
> 
