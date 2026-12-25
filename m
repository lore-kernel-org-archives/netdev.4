Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798193377;
	b=rD6iV0qFwyB1Tc/9dROsWFjoOQYiOYuMI9kU6QloCiJb2ZzBOYJjFCRiyiATp6OXLPGC
	 A05Hm7TLpFnAXCO+7es/ceHVj93tXvkqZhOp0KPVmkcaPgwUlQ2obijKrK1KdggCd3PUn
	 +rBcyqAmpFB52CRG/Uex8vQVJz8gXZtuwa9esuItm4yuQ9hmsQDWzy+68e3Kq+XmN9jKD
	 MBxDkjS1gX6l1QXH+n9ytsS7MRUFF96csXJwdJ4qi3vtHNwLc2MBo5naPn/VhxGdtLzJ7
	 1gZtVxfbXpNSw4z3q/3MigVh1qUD9GTMGONEOpCR0G1ih5wiTwWAUhQ2khn9ErLLp+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798193377;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=jhYCwTSW9Nn2Di7Ii50Mpd9aVYd5UU5ROW/7ak9/gVo=;
	b=qXGWH3cVeaef0MpwyE2EwGBcOsdqwl0O30qmoYQNj46FW0o9ZNTo/iXNTOTNfPjiEq6B
	 KcqnCqYeYaqyALzV/WGiC9DpKQYaWyP3Zpafr7NoveyZj1GiOexXvxdZdhRkCzt2fyTvg
	 AmIp0Buc6nLJ81pjqc40daZSw/RUD0dUZeMNYhvGRybLp6qxQDXRc27yDWDM6x9prrTc/
	 RKungSli+2enOKuRwQEmkRydUtNxAxigSPWfbNrGoiWlXwmXSBgbRFTSSQfjm4oyJJb2q
	 YER3BNX7ioeREn0oi+HpJSZZorzEdLW7xsewMjkXiLN7jDHlwK0zlZapjC6iGgTD2ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JGwHN7jE;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Lr6eU49N;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A311A606A31A
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 10:09:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A311A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JGwHN7jE;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Lr6eU49N
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798193375;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=jhYCwTSW9Nn2Di7Ii50Mpd9aVYd5UU5ROW/7ak9/gVo=;
	b=JGwHN7jE2JYMkTZbG1xxM5phV7+jxXr+3G/hvu3snpFJ3c+Kh1bquyYU33mYAtHVsG4foB
	uyJmZ4WexYsHz08jl/O9xD5ZpyrchSnyg6l+OWj818QnRK+10mlN8zicry0VLmRdKaQb8z
	JqQ/7g7knbjTiePAKN1ZaVyJMykAzU0=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-517-H6ccTIgLNJyES-fMpzVujw-1; Fri, 25 Dec 2026 10:09:33 +0000
X-MC-Unique: H6ccTIgLNJyES-fMpzVujw-1
X-Mimecast-MFC-AGG-ID: H6ccTIgLNJyES-fMpzVujw_1798193373
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4ba01393800so22555995e9.1
        for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 02:09:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798193373; x=1798798173; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jhYCwTSW9Nn2Di7Ii50Mpd9aVYd5UU5ROW/7ak9/gVo=;
        b=Lr6eU49NVUZGqkFb6zCIzVIalZEnhIe7d7QLBsof/GLV0tN65E8bClm1RTHBFhUZuG
         +6hhgAEiF7Tg7hztWTKAtLB2F2PPaELpUCXPnpgD/NDSOeC9Cs2d66ZOQDbKvLs9a+l3
         vZ1smHxB3lVyds5UjOUG+7OPn1saTQEKUTbOqDFVSY+0c5bPt4RjhdcRZo2oopHsAJTA
         Pn/qVmK7GxM+6b7rBo/UiZevWNSoJmHQX6FJLtoiHq470tKk/eTICUuaguD6dkTMuQWk
         MFO/H4RQayHwwRAUrKpOuWgACC156eoS2Igk9SgZendALsvgyMFJ3Bb4EaupfQF2/o5J
         oufQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798193373; x=1798798173;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jhYCwTSW9Nn2Di7Ii50Mpd9aVYd5UU5ROW/7ak9/gVo=;
        b=dNQWJPE7nKTRsjABaZsUJ1tQjrrEMzrUmWmLo3XB267UqfoX+TcS0uwmONRDwPvQFG
         5nZoKxytGcbHxWySK/cDUKJxJHsGlWUIf4dxh4LYplUvPfPTazfQ2NZ8iXHZQN73wPT3
         Fhmz34t1fRFLh8SWC1ryRq++MQ0apXDLeai18tpzYU80ifvR92wKXtfiO8c33YGKLRW2
         mZ9BC1d8HLSnLeTuLWiTgRHRykaOVpa5HQEkJYdCyJ6A32EJamgf1jU4LXNhj4FTRNjt
         TPhaxEVo3iKbc+6HTBC7Qcjl3ibUN9T58Kk5/zn3kjdSIG55VveSIDsk2FR8aDn89MOP
         vZ3g==
X-Forwarded-Encrypted: i=1; AL+hErHAQ8jaM+nzpkbJoBk2t+eAtKJPHeIyvZy3XhqHW8xRYkK9aZSXzjQ91NUE3lPt7I3f6h8xDPA=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1Zd7Omz9hrDcajcUtC8sIYESZZyKbwr4OWHvEYIu3gjrpy+Ft
	7wBszaVYbbIAS0CiKzp7kKNjYUkXabBcP6u9s+Oyar91oQdv+c46qNLseghPQqjuSD70DlC+AFc
	QqwaHJAM7QYlHY57WgDVPDvyuWskYntnuqu431Bd3NR5ZQgSBcIj4oAGLng==
X-Gm-Gg: AZFdTZdeQId/0+dLxdF1kO5i+rbMcsJ6tompO+Yus2sqqsJWSh9pU9Csxigiht3BBaF
	MX92Bi4Y+dty50gVW5St5Qi4p2Q8emjwUJfcdhXluf6Gu5Azc+bK7+AiViPSQDREhSiLBhcKfZP
	K5SmuflqIKraLPBeo8oAu4R63g583LbFwwudON7JaGoTLgFrhE/7KUBG9Mpdv1K4h0RJczzZ/9+
	vO4xO3/rLD4ozqkx+lSZ7Q4QnsvfX4luXZ6G+l8mIKsh9tviqUTZ6VW0s0sZ3rsmqH+OtFUbkxO
	GC1EhGc/SsN/+Y74PUyiFkOgEePKa4r63kgZyKBsRqcwpyRIoy6EL/SFP68UqZ1BhiSyeY+h+Bq
	2k9EjbcZHGyKHytpVUpTNg+Vf/gYTHH7i94iSbsC1E0E61fOo++SVZw==
X-Received: by 2002:a05:600c:8b84:b0:4bd:d20f:7999 with SMTP id 5b1f17b1804b1-4bdd20f7cf6mr160186195e9.4.1798193372565;
        Fri, 25 Dec 2026 02:09:32 -0800 (PST)
X-Received: by 2002:a05:600c:8b84:b0:4bd:d20f:7999 with SMTP id 5b1f17b1804b1-4bdd20f7cf6mr160185715e9.4.1798193371969;
        Fri, 25 Dec 2026 02:09:31 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm538745025e9.3.2026.12.25.02.09.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 02:09:30 -0800 (PST)
Date: Fri, 25 Dec 2026 05:09:28 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Mingshu Liu <17868388227@163.com>
Cc: jasowangio@gmail.com, eperezma@redhat.com, netdev@vger.kernel.org,
	virtualization@lists.linux.dev, xuanzhuo@linux.alibaba.com,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org,
	byu@xidian.edu.cn, Mingshu Liu <26031212613@stu.xidian.edu.cn>
Subject: Re: [PATCH v2] virtio-net: ignore announce requests without
 GUEST_ANNOUNCE
Message-ID: <20261225050900-mutt-send-email-mst@kernel.org>
References: <20261224154417.75606-1-17868388227@163.com>
 <20261225031413.95196-1-17868388227@163.com>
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
In-Reply-To: <20261225031413.95196-1-17868388227@163.com>

On Fri, Dec 25, 2026 at 11:14:13AM +0800, Mingshu Liu wrote:
> From: Mingshu Liu <26031212613@stu.xidian.edu.cn>
> 
> virtnet_config_changed_work() acts on VIRTIO_NET_S_ANNOUNCE whenever
> VIRTIO_NET_F_STATUS is negotiated. It does not check whether
> VIRTIO_NET_F_GUEST_ANNOUNCE was negotiated.
> 
> A device may use this status bit for announcement only after
> GUEST_ANNOUNCE has been negotiated. Checking the bit unconditionally
> means the device cannot use it for any other purpose.
> 
> Ignore the bit unless GUEST_ANNOUNCE was negotiated. Link status
> handling is unchanged.
> 
> The issue was found while testing virtio-net feature and config
> combinations.
> 
> Fixes: 586d17c5a01b ("virtio-net: send gratuitous packets when needed")
> Cc: Bin Yu <byu@xidian.edu.cn>
> Cc: stable@vger.kernel.org
> Signed-off-by: Mingshu Liu <26031212613@stu.xidian.edu.cn>

Acked-by: Michael S. Tsirkin <mst@redhat.com>


But this needs PATCH net


> ---
> v2:
>   - rewrite the commit log
>   - describe the status bit handling instead of the observed
>     feature set and status value
> v1: https://lore.kernel.org/netdev/20261224154417.75606-1-17868388227@163.com/
> 
>  drivers/net/virtio_net.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
> index 5eef2c3..0e4e9f4 100644
> --- a/drivers/net/virtio_net.c
> +++ b/drivers/net/virtio_net.c
> @@ -6369,7 +6369,8 @@ static void virtnet_config_changed_work(struct work_struct *work)
>  				 struct virtio_net_config, status, &v) < 0)
>  		return;
>  
> -	if (v & VIRTIO_NET_S_ANNOUNCE) {
> +	if ((v & VIRTIO_NET_S_ANNOUNCE) &&
> +	    virtio_has_feature(vi->vdev, VIRTIO_NET_F_GUEST_ANNOUNCE)) {
>  		netdev_notify_peers(vi->dev);
>  		virtnet_ack_link_announce(vi);
>  	}
> -- 
> 2.34.1
