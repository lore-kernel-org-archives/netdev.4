Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796113177;
	b=CLpnj6Sx03nS0094oH0cqbdISruWkAVEABQOGCpboSSDa1ZGPWx0eeCz/vCeegRvttW8
	 Rq4DaD+iavP2nCjBJnys5RpMCFG4RCsnwCGroHsD3Z8u9rAusZ5QIPhWCdmKtHmMIDKA4
	 5PftswRpGA6hh6CWnWUOpuGK3xXtrNBLn6Wr4SnPjGpTeYmHDf21ANqto/lQZz5CXVAkT
	 7CwBMWYCDGlRsVXtyoDfBBfWKBQqAOTTuox7vPbGnDAe3mKbv02mHGsseHX/9N1El/hGj
	 YFElox50AOtQtzX9uL93h7KuBqgZyEqKOIMXC6qeBYQFhWpIRKTfgQv4WYBsNYZHo8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113177;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=KTcjvRSDytQ0ENoQI7q3CLkcj9aQIlmnR2tQFUVuZgM=;
	b=5W6GOne+eweSuFazpQPy64OppH1yAOmluzmzVZo5WPGGkhbR4LwenYgB/wk73sfBDAgO
	 +HtgLg5HQFH4LvMe+h1dkxr5vg0iVs/JrM/R3CBTAs/Zqw9p3DM/7XfNxW0pnCTLS0/vq
	 G1IEp6SZeoSgKq+BEkAJKpqi8zYMvuid/C4ELXQzYVCN/K/hlr8pw1fjxC8L+5EQHmLqq
	 /9fKx5+YEnE3N4pQ3nRRIU/rFjuRGYx9cZpY1nMi5QdrhiUr3NRwyyRxOz/9TyHsDnWAR
	 oCCXZ2YhEqbjiKYPLADL+29r4iJPDjjlT+ezuvQJzEfmkwxP5hoR7+KTkZ211rEEhuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="RpVagOv/";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=pzMrxQWW;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7668606A33E
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 08:19:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7668606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RpVagOv/;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=pzMrxQWW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796113175;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=KTcjvRSDytQ0ENoQI7q3CLkcj9aQIlmnR2tQFUVuZgM=;
	b=RpVagOv/Kkx/K94yY2tTUS0IKx7vndOlzYtZBLmeQsmDb59gcvoM9yZe3OVM4+GXICz+m9
	UaBKvR4vBiSDz/aewGSeOMOy5Ma1DwvUaRMnU87wotN/bwMLYvK27qpZSMjNK5NLqUjiXr
	O0pPouA5cOLTHuhOBKknt4fjkFO3JJg=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-588-idCbvj6NNaSDojTHABmDfQ-1; Tue, 1 Dec 2026 08:19:34 +0000
X-MC-Unique: idCbvj6NNaSDojTHABmDfQ-1
X-Mimecast-MFC-AGG-ID: idCbvj6NNaSDojTHABmDfQ_1796113173
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bba856092dso40392385e9.1
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 00:19:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796113172; x=1796717972; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KTcjvRSDytQ0ENoQI7q3CLkcj9aQIlmnR2tQFUVuZgM=;
        b=pzMrxQWWSVqXUdqzQfboz8LDgIwz2HKW1d1626EZMMImYuNqHREiuoPwCwxtFxwMJb
         CPmO6XVLGXqamZKrsda23VGH74YRXgprWn+0ANXA4VmD6DDYRRnGGwh8S0qZkeWOZ9E/
         emeyCJrwUHv1SdZLhSTLj3GWHrw8znl9LRCmFSJdjhXPCiSkCykdhsEXmXSyns7ZJSLh
         nNGQQUA9TvMCrV15OnLCRtPZqppxZfcdJL8yHVRCrUpNR1psS6WqqEYrg6eRrT4Svifg
         kru2COvHJ4P2HNBCIYdTIc/8Y+eR519iGc1TGCZWUQPea0Q9GlGaYqK+Ql62+JRsduRA
         HQng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796113172; x=1796717972;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KTcjvRSDytQ0ENoQI7q3CLkcj9aQIlmnR2tQFUVuZgM=;
        b=Mkb/L5vDeDDsBM3e3AQIrSpRmIJI9ULmsuyql+ZiAa50lJihc3zH5mex1Qt18Y77/K
         jzNcEn136T5cYmpGRtGSXbpGprd8sMH/8kpdg/n6QPt5Hhnbb4kYrdSA4JVtpF2TdU0I
         TywLclK4QUrJsFdcjssO7NmrM3QNzz0peyeWz5GSwYfK+DruuRv0px33axS1KCM3kpVJ
         lbauf1goJ6p/ktfViaebtKSmT0kec5+wyUO9XwVmRXAicNGWQezM0akok9E3oQkol520
         ZUCWf1ldP0KqZ2uUtvwTK/3GID3JUS++JMDnvOeBjTzN8H3Kn9wMX6Gix2IlFgavVOwl
         exYw==
X-Forwarded-Encrypted: i=1; AL+hErGMsMoWu+wvfgrizoEYpriVMra+djYYv5X6DUcsbqmh4ZHEi3svtPFyZfGH4HmhAXJIiBc6/80=@vger.kernel.org
X-Gm-Message-State: APuU4Z+kSTl1AG8zvjMh8cv+vGbtKHEaanLTf9U6B0qDdMNYnXGrp9G1
	WmA8dwFevMF0ldW9/igrS3vLACefbvbFhxrbayQsiFd5KDFFks3Y90aH62GeSJvy8xER9ZYUyVy
	4US/b3XMkXizPoh6IK/q0Wd0/CTpCYBlwAnOMJpRjdxvl38RODkn1n2FTRQ==
X-Gm-Gg: AZFdTZdC0VheeQDEb7FWo9KhVOUwPXHL6XTFDYZzW+naRF2jMzJIOfN2xuYFbEK7w91
	xQILnr+EOgMlVujYZ3Mnf/uA5Vo7mQ6RfPO0de+ypfTysvtkOU054iNWvV4to6cgufevQXaISe0
	h4hm4qrzsW/7kiC4hgfw0odyTnxv4yilxs8uyMAD92jgahMqy/mS06pWQFpkv0Mp28kSZEC3Slf
	Z7fBYSMiiuOMDk2l3TOwgWmzUPfCf/MZ0k9rXtGOfvMWfA+F5jkF/JcwGtXw5SACLfSTnna2Ys5
	M6NsoIW6jDhORoLkS6EQq6jDEJoKjM0gbLVvL0DPBd/uay8XbGGTy/cadKkraFhmWo/SyD358cA
	0E/+1RtrkwteFIbsRaBDTZgtyruNJXBJP6nbtdR7iCnmD9l8IJJ256w+/p7fu87v1OmOtGvv7B4
	5fNTktS5s9PjmJyg==
X-Received: by 2002:a05:600c:a085:b0:4bb:7bee:5496 with SMTP id 5b1f17b1804b1-4bb8880f04dmr755878975e9.13.1796113172517;
        Tue, 01 Dec 2026 00:19:32 -0800 (PST)
X-Received: by 2002:a05:600c:a085:b0:4bb:7bee:5496 with SMTP id 5b1f17b1804b1-4bb8880f04dmr755878465e9.13.1796113172029;
        Tue, 01 Dec 2026 00:19:32 -0800 (PST)
Received: from sgarzare-redhat (ip190-139-192-82.pool-bba.aruba.it. [82.192.139.190])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8538b09bsm1822827495e9.4.2026.12.01.00.19.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:19:31 -0800 (PST)
Date: Tue, 1 Dec 2026 09:19:25 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: Bobby Eshleman <bobbyeshleman@meta.com>
Cc: Stefan Hajnoczi <stefanha@redhat.com>, 
	"Michael S. Tsirkin" <mst@redhat.com>, Jakub Kicinski <kuba@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Eric Dumazet <edumazet@kernel.org>, 
	"David S. Miller" <davem@davemloft.net>, Willem de Bruijn <willemb@google.com>, 
	Simon Horman <horms@kernel.org>, virtualization@lists.linux.dev, netdev@vger.kernel.org, 
	kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next] MAINTAINERS: add Bobby Eshleman as vsock
 co-maintainer
Message-ID: <aw6C274rBngi0Xy_@sgarzare-redhat>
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

Yeah. I'm happy I convinced you, I'm sure we'll do great :-)

Thanks!

Reviewed-by: Stefano Garzarella <sgarzare@redhat.com>

> 
> Signed-off-by: Bobby Eshleman <bobbyeshleman@meta.com>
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
> 
