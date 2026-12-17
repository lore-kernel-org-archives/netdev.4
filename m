Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543722;
	b=dWjTzVBNNSpiAYj9e7CQ7uTx0Dz03DVTxMEJ99IYisNsFR2F+qGb+3uaNY+Fyt68o0M3
	 uPkfjlPO+V8fMUhcD1Zr2gEmWKPZrnozS7Rl0QjKR8vHkPCjAFs3/IVDjPeEe3GPtD/B/
	 4QFbjrYEZqz8qcRroOHA57o4RoRTQfU0hpsZ8++xfB4rukHvKRwbwUo/tNTyvoE3VXDSn
	 CbUUUoqrl9GEfwNgt/C3qYWZdoYLXcte3hZkFdRBHUI4FtoSz35b99Xutdusy3qoKNx1f
	 HZQypapb+emaxwyMkq8IPRcuwg5lBB7si9BIfNvjcSuNB6IGw8yLOCp41Nz1C2QzAVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543722;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=74Ir7YBf0HWeg3VGzR8TFlHGf64hX8BPCHtHiigcmd0=;
	b=gOin71U8ZSGVFvPYzDDelStHsJTDqEn7Xdv3HvzoD84QCpKiWsj0g3ngwm3o2vsnnEGF
	 j2GCXVmjLIQkwiaIbhKv55s02O2YWfH7yqdpRINUNM2RnKpS2e3yGa+m2Z2SDg4zhMiYG
	 8xopcFpxpIXl2HgVIwhEEzZ72PNcFIYCS0Io7VA3M+hUfRv0RoZHovy8pykHUXUh/1vWM
	 +rOI2f4tiofLHjKBX/wVnoYK5/nhXO/tu40E1hKc2hCpl1A65xditU6koyBhRU1YDhVsF
	 zC+abJ+xfeui2NiCyzrgKoQNlxD8mb4j6hMUsqZ7sRsg/pApCVaYpbWpk+BRcdUXo/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZBBxJjO7;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Oxuazmqf;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA350606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 21:42:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA350606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZBBxJjO7;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Oxuazmqf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797543721;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=74Ir7YBf0HWeg3VGzR8TFlHGf64hX8BPCHtHiigcmd0=;
	b=ZBBxJjO7tJAnYJsXZ3i/pibkABYh7+tw4bGpME46YdijoK4aRynZ/MvMPIYhcm+POJ8r+Y
	nrmqHUqGXQMJ3QgzxErfLVNAR1hr4v7RdQfRiJ30RmuPK/hJ/29rNPXKE2A368up8wwlYs
	Fso7BOfrx4/D3OZ8Jwkm9tPkAJYWPAE=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-128-qaIirCKXM9Kt0L6yjx8ltg-1; Thu, 17 Dec 2026 21:41:58 +0000
X-MC-Unique: qaIirCKXM9Kt0L6yjx8ltg-1
X-Mimecast-MFC-AGG-ID: qaIirCKXM9Kt0L6yjx8ltg_1797543718
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4aae099f5baso751387f8f.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 13:41:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797543717; x=1798148517; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=74Ir7YBf0HWeg3VGzR8TFlHGf64hX8BPCHtHiigcmd0=;
        b=OxuazmqfgERse97nsSzEY0jao8dySphRVQheDWYRj+3lFOP1YlkMWFh3yA0TQabuWT
         B3CZ5Ft/aAaE2CWTK7/xL0Z1AllFemuUw+H6nDbIMi76Top2B/2Pmk3Px5hBpWJB1EKe
         JMEb3K+0xwiZqhRro3K9zaW5D1nRxlApAGcQKt4aKu3W64HhPILOVQG8llgRXasG3ETh
         egdY6uTF322kinOrxu7zsUv1U9kn0Ac8CEqA4dUN+7LAxg1ZklziTLWVmeG9UdnMdwVR
         OTyl5mKfOWklcsuHvOLDk+x99aC8EScKCy+gryvMV20AOLfTxJ5XsJxmcLB6jAfxNWpn
         Kdwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797543717; x=1798148517;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=74Ir7YBf0HWeg3VGzR8TFlHGf64hX8BPCHtHiigcmd0=;
        b=L4KiigO/y+3EO/QdR5hyCQL5lsBixSqxuctHDW+eKdx65UXUUzbQ5++utz9u/3uVq9
         TdT6O1twD/LY62VqlBCAHItdqzL6YP4F75b2JakwfxRWOCRNDYQgPD0+IzTz+KQBzXn/
         Sv8TUTfBSjQEmYSvDE8qyL4Tpld80/40dZyQcxYTfuMUKGbC3+k1HTgpjJX7NRsD8zh2
         5+gEiY3rJE5J3+QzkNqQMFinxeGLxyR+z6OM7fK0GzS0pk5LNkSsq/6OPscxArTiPLP8
         xk0E2NSkLj2qi9bM++mcZKK/r1rt67XXUFXfVg/T/oGqROnfzGXEuVq/McHH/34r5X1X
         J8HQ==
X-Forwarded-Encrypted: i=1; AL+hErEPyI718J8UzckZUkfbZ21tV4FKxogi6bco30La3tPHhclY/0s/3JmYsVGHgaDG7O75IG9XLI0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfMkIAL3rQKNB/u8T88ELCGL+ud9xS03c7kvOb8MkmmQc+wW9T
	wkqYJNzskvs+01wU/SCOxYzsdToAAp8e/Q55T5ra6rmbHkRfPk5ennrp7HJ3SQ4iRkrRDOzRLkg
	qydXBzwvhmskkP9B3pu6gNTpHogXPb/mnTKjZ4T5hWQhmaeq1FEoBQiq1Ow==
X-Gm-Gg: AZFdTZfDv27/6c2InBOI5/ZfvSYjY31MC9g2gdcWxEdW10adQ5OpSWKSwOn7vTuIOuS
	Ws0ekmUHo6QJ4NN2oo/Db38gau/dmMeGd45Mb3hBp0VPjRy+aumggIooqQrtLyvZN4olI8wUZ0w
	nMIB5yU0+JdcZiQSxPMHN1WJNj+hDj4EjCdVjkSwCoqpFGGkURtNRY6zMKYrq9XSVaGQzq47xc9
	kaizpUHFYPgCzHUMq5HjolUgLTNVq1RHfaJvSI7oby7cb7aqRc/ppS2XrqBtaLrEZVLnDsSekzz
	O4rfx8Y+khofUUPZpiflD6tgqDjrPK2sTkcF6qkxy05a2GGxFMi/4v7ir2nQg7KI+MEo2uQdxTF
	5oB0ZIz4v3BCMj86kX3RdwqFxibhxNrUk7YGnuvKNkfRrQ04Vmru5
X-Received: by 2002:a05:600c:5247:b0:4ba:493b:3401 with SMTP id 5b1f17b1804b1-4bd9e0ad8d4mr55766395e9.9.1797543717510;
        Thu, 17 Dec 2026 13:41:57 -0800 (PST)
X-Received: by 2002:a05:600c:5247:b0:4ba:493b:3401 with SMTP id 5b1f17b1804b1-4bd9e0ad8d4mr55766075e9.9.1797543716960;
        Thu, 17 Dec 2026 13:41:56 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea58396485sm15668025f8f.8.2026.12.17.13.41.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 13:41:55 -0800 (PST)
Date: Thu, 17 Dec 2026 16:41:52 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Nikolai Dokutovich <ndokutovich@gmail.com>
Cc: Jason Wang <jasowangio@gmail.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	kvm@vger.kernel.org, virtualization@lists.linux.dev,
	netdev@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] vhost-vdpa: fix 32-bit truncation in vhost_vdpa_va_map()
Message-ID: <20261217164132-mutt-send-email-mst@kernel.org>
References: <20261217191106.18-1-ndokutovich@gmail.com>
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
In-Reply-To: <20261217191106.18-1-ndokutovich@gmail.com>

On Thu, Dec 17, 2026 at 10:11:06PM +0300, Nikolai Dokutovich wrote:
> vhost_vdpa_va_map() computes the file offset of a mapped virtual address
> as:
> 
>     offset = (vma->vm_pgoff << PAGE_SHIFT) + uaddr - vma->vm_start;
> 
> The shift is performed in unsigned long before being widened to u64
> when added to uaddr.  On 32-bit kernels, a VMA mapped at a file offset
> at or above 4 GiB therefore produces a truncated map_file->offset.
> VDUSE exposes this offset through VDUSE_IOTLB_GET_FD and
> VDUSE_IOTLB_GET_FD2, and the vDPA backend uses it to locate the file
> mapping backing an IOVA; the caller can therefore access the wrong part
> of the file.

And? What happens then?

> Cast vma->vm_pgoff to u64 before shifting.
> 
> Fixes: d8945ec41120 ("vdpa: Support transferring virtual addressing during DMA mapping")
> Cc: stable@vger.kernel.org
> Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
> ---
>  drivers/vhost/vdpa.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/vhost/vdpa.c b/drivers/vhost/vdpa.c
> index ac67e7eef7b1..ab35a3330bbb 100644
> --- a/drivers/vhost/vdpa.c
> +++ b/drivers/vhost/vdpa.c
> @@ -1167,7 +1167,8 @@ static int vhost_vdpa_va_map(struct vhost_vdpa *v,
>  			ret = -ENOMEM;
>  			break;
>  		}
> -		offset = (vma->vm_pgoff << PAGE_SHIFT) + uaddr - vma->vm_start;
> +		offset = ((u64)vma->vm_pgoff << PAGE_SHIFT) +
> +			 (uaddr - vma->vm_start);
>  		map_file->offset = offset;
>  		map_file->file = get_file(vma->vm_file);
>  		ret = vhost_vdpa_map(v, iotlb, map_iova, map_size, uaddr,
> -- 
> 2.43.0
> 
