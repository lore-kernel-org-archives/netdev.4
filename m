Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128731;
	b=am1sWCNYMFUgORC+f6EjhfILCif1CMqdlFFflvcDYzlM9thp6V5/FourzMcXEs/HoIXi
	 bfUpkkTi3Uf1VKUVXRcBqaeFbyTPYp8piZURpXDPNm9IopKMJBY/Vvr1SKt/uM154c26z
	 cj0ZMCtcJhD/e1yDSD0LZQvia21LCXSYiGxmZid/GRIXKwS69ud456fhlb8jom/meqGCu
	 HxamgpBuz52DlKzPKP3yJEMnHMEmZPAbLjN7i7TSp7wAMnZHFqtVgjy/2Awd84jg/ucax
	 /OTybE116TrvdCRKkKuw8gCG6dUKBqCNexeakO+1zgKPylAR9wfigahi7QxNrFMa5bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128731;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Ka5U5Y5GS+mdXKRUnmCSL2sv4jXwi2ypAtkTvx4QAlY=;
	b=49jQIZDhT3uZeMHqrw9YON3Ds1n1gzqwEIz2Z91oPi8YACDcfyeDJgyfHqhQWTlhihqX
	 CqlBpmHiiDnax6njwDLN9IoEKkg/mThNXlhzPOXAo4vSL22rnqlcCb1R1VMG+DalmyybV
	 hsCWfJMd/Fe1TLtpGUVCL8GtsC3kuMDnoLdp4GgYWDYUmKjF+r4Wzrle2PUCJ/dei1E2I
	 vgQRAkzDeum/JnTai9/o1XcE29vVOCDGXVpxWpQMmvzOGSRaS4mO+dK/QbszhKvGzhzkD
	 LJUf1+O9YNef2Fo8tKB7L6rdWnEzVee0pLp/o6T0m8d/5Jr9TTKfRohUgPoVIIxvrMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HvXQod4w;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Djy9FLUP;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FC72606A689
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 12:38:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FC72606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HvXQod4w;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Djy9FLUP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796128729;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Ka5U5Y5GS+mdXKRUnmCSL2sv4jXwi2ypAtkTvx4QAlY=;
	b=HvXQod4wYhFflRhf0WGh5e5oHjwsQ30EsAoa2duPS6Zrv1qIN9lVAT5c6AxO36u+DhYhqu
	gl1oyd1iXjnrn1wteNfN/tZrcefbYcNgtDLawA0AHwiKmGcopKiwkDg7yhcRfRWpzZwVW/
	s9C+ZlWQ0mSq7EncnsNbH656JeIlxIk=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-412-wAfVHxaoNwm8zeL3lyPeYg-1; Tue, 1 Dec 2026 12:38:47 +0000
X-MC-Unique: wAfVHxaoNwm8zeL3lyPeYg-1
X-Mimecast-MFC-AGG-ID: wAfVHxaoNwm8zeL3lyPeYg_1796128726
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4994d67d0e3so73002395e9.2
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 04:38:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796128726; x=1796733526; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ka5U5Y5GS+mdXKRUnmCSL2sv4jXwi2ypAtkTvx4QAlY=;
        b=Djy9FLUPkl5BXVTofRNvyiNI/GK+x2Qk/vl9LFCd19X+cjav7jgESZoblsX+BG+pZB
         bW/oDfs3K5d/AgBkODwDNBBCK/PNN8bAsCvGcau+GdXOyQ+HrwPDxZJI2AU5B+2sO/au
         kNmlUpTOE9efCA1qGocBbkf4tsDvYIkSW2VC4FJqVwhWP3m7M3IFX20VbkbxVT5mRZ1G
         /1xsqd0nMeQknnzf9hB8baWuv+cNtBaGY+vYdEFkWVtjbG329mZx+EnjS40+oFEITy1/
         sfpB1uIPd/5n1Q5lO2WgBHQtZN5MUJsZvae6R0hkH867N7voLJHKO6HNGEFnpyYk4j12
         bsbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796128726; x=1796733526;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ka5U5Y5GS+mdXKRUnmCSL2sv4jXwi2ypAtkTvx4QAlY=;
        b=mtNqEu4GS2j2san6fCbaYTNQqnocFlQc4qwIri/chKKu2+R//8oKD7uiApELLV0IQj
         oIzPrjYI1qsKYCOTDQOY/1oP452V59Uxnb1QvvzxA+oS4FdxW7Ew2ec45gQql2J5ug7Z
         0GBb1QtKcGvDcfFnsvE35IqGo+4ZSHDCpXyv4pmBpfGELsVogimy2EWn0tmqiV6CXWbl
         jWT4eKRqix75sfG9y/F795bHVBK0dO2I1L0XAt0TOWXhV4olvwLf659RL9LKoSGTgErS
         8TaarZw7pvwnAVR+KlCmdYoXcgrYQrnLFLo8WVWu0dsLXdTEcHgSPnNwEQuDbbcxxezX
         IRiw==
X-Forwarded-Encrypted: i=1; AL+hErF0WWQc7L3ct2tSEIMPNa0Vi5cEzz9/ZHpvJ0kJFsw3t8kz3h/qHv9okVyOCEjw4zKjIqy4DNc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8vAk/WijfXnUColy1eYSyye1EVRFubLRBPy/0FgRgbOEQDI3Hi
	wkJVCtAviHauMospgnc8CQaoRC6V7gd9ipqmxKUXElMIStYVXnnNCoL6zfpvNNQdkNWnwPBZRbg
	2+8nsi8sy9nhgypVhLHmcBHuLrCaOubMqVAHZEMDbH3/0HScOXBQRsQ/6jA==
X-Gm-Gg: AZFdTZcyBA01S5ZvN8UHmWe+Vyfi/2L783/VFcds/lkyv+tZ6+t9l2RWhe+gWMhY5RQ
	zr2nvnRzHklfCdLqvxyuqwWGUgvNEwdTFMwdG9ASASP4W9UZ/YuLFsCreShJDng51B5bS6adpb3
	5GMt1JoghqFe0w+mufEJE6tgKxPs6NewF6Zu5jb17f2VPKSci4cI+O+o/ZvGJnX2wUd9AXfBqg2
	mFJsrVfXB7j6alWTqdp/GuCLiv2qj40UIoHtulF9EPBKP2o5ILlYIGU1lYFzwHklOLWfYGPyX/n
	kGMpN31AMibi34HKUFfvrPb70m0psAaxv1AXFNO7EiCPkmn3lfAK4pSw77l5xlH6iwcUGMSidTt
	a7EyIVTiHshfP/+wmHEDLXdZ1AQABQA9gtrA7a+1S0A==
X-Received: by 2002:a05:600c:530e:b0:4b2:2ec5:8a2b with SMTP id 5b1f17b1804b1-4bb887fe8f1mr712682675e9.10.1796128725703;
        Tue, 01 Dec 2026 04:38:45 -0800 (PST)
X-Received: by 2002:a05:600c:530e:b0:4b2:2ec5:8a2b with SMTP id 5b1f17b1804b1-4bb887fe8f1mr712681795e9.10.1796128725098;
        Tue, 01 Dec 2026 04:38:45 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1529:2e00:86ec:bef7:c309:ba1f])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1245966345e9.6.2026.12.01.04.38.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:38:44 -0800 (PST)
Date: Tue, 1 Dec 2026 07:38:41 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Bobby Eshleman <bobbyeshleman@meta.com>
Cc: Stefano Garzarella <sgarzare@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Eric Dumazet <edumazet@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, virtualization@lists.linux.dev,
	netdev@vger.kernel.org, kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next] MAINTAINERS: add Bobby Eshleman as vsock
 co-maintainer
Message-ID: <20261201073815-mutt-send-email-mst@kernel.org>
References: <20261130-maintainers-v1-1-5ad9e83d2d34@meta.com>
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
In-Reply-To: <20261130-maintainers-v1-1-5ad9e83d2d34@meta.com>

On Mon, Nov 30, 2026 at 05:22:30PM -0800, Bobby Eshleman wrote:
> Add myself as a co-maintainer of VM SOCKETS (AF_VSOCK) and VIRTIO AND
> VHOST VSOCK DRIVER to further help with patch review and ongoing
> maintenance.
> 
> For context, discussed offlist with Stefano and Stefan beforehand.
> 
> Signed-off-by: Bobby Eshleman <bobbyeshleman@meta.com>


Acked-by: Michael S. Tsirkin <mst@redhat.com>

Thanks Bobby for volunteering to help with this effort!

> ---
>  MAINTAINERS | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 9336fa93ce38..5d7e26b383e2 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -29628,7 +29628,7 @@ F:	virt/lib/
>  VIRTIO AND VHOST VSOCK DRIVER
>  M:	Stefan Hajnoczi <stefanha@redhat.com>
>  M:	Stefano Garzarella <sgarzare@redhat.com>
> -R:	Bobby Eshleman <bobbyeshleman@meta.com>
> +M:	Bobby Eshleman <bobbyeshleman@meta.com>
>  L:	kvm@vger.kernel.org
>  L:	virtualization@lists.linux.dev
>  L:	netdev@vger.kernel.org
> @@ -29945,7 +29945,7 @@ F:	drivers/media/test-drivers/vivid/*
>  
>  VM SOCKETS (AF_VSOCK)
>  M:	Stefano Garzarella <sgarzare@redhat.com>
> -R:	Bobby Eshleman <bobbyeshleman@meta.com>
> +M:	Bobby Eshleman <bobbyeshleman@meta.com>
>  L:	virtualization@lists.linux.dev
>  L:	netdev@vger.kernel.org
>  S:	Maintained
> 
> ---
> base-commit: ac4607255f45f64654ba7dbacc26ffcdef21576f
> change-id: 20261130-maintainers-9e211de44e69
> 
> Best regards,
> -- 
> Bobby Eshleman <bobbyeshleman@meta.com>
