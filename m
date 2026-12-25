Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798220865;
	b=BCkE3+A9uNjjYaP54DJxmP36dcekMWROcYEN9a4+vDsAfGzZFBQmEGu+/h2iuJTpt/SY
	 RdTBR0tpa6n7fValkjB2lkqZ95hawYh/QATiQzcSSPRsIlw1G8nxwEd+z+NKoc+ElLq/e
	 CDDDono9lwQ/Lj6Jzhe5wooIeLZXHEduYJLGuvLY5EVOvILsmZzGaDQdWUeOUxLuxSd2R
	 BpwPV8MHHtEjxGmQtgoPTh5b2Ulq7+sbU+3VzOOqAUVsBQa6Pyb5SG/cWqHcyVrmbaqyy
	 V4TFkPjSJrBjzTlWJV1/5P2uaYV//a68bQABi5Xz5qP3B5JMuCstSi8wd8zPyInfAog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798220865;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=UFoZlu2WK1tB+dAmzEGneaDgeZXSLjd+jvUNJB2A1mQ=;
	b=UO12YKOxfGbgo5Lhfig/zft3LEBJ2jWXhTFOMubiOiaqXL1mVFqIaaUB8dGbcRpfLcYz
	 g16Do2n6K440649Gjh87xNW+eB+LAneif8VIQ3cLU6hmi+7aJYuyXjMgbGzNXfwJjPxBA
	 N33exGV/PXpW1K5i0aAdkWGD7q8m/1CevgutYygFP/DMlZZqlwsbU9GYdL0I9G3XQ6mBE
	 sG0QgYsweG9VTatSwHru+es5TJHv2HWMEokypJY0BXP8ee+OK4EFuoB9M+zDvCxCMx73w
	 I5igRv/UIac5PsVdtxPGEmHUijeSMeeIYqxOCl0FGjHJJ+e3oeqznmEdStFQorHghdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Xd1+mg+z;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=CkzQw2ri;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13721606A31A
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 17:47:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13721606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Xd1+mg+z;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=CkzQw2ri
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798220862;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=UFoZlu2WK1tB+dAmzEGneaDgeZXSLjd+jvUNJB2A1mQ=;
	b=Xd1+mg+zPNNt/PYlaZfL0HNfjFPJAzI7zdjW798wno2jz+wYJebgAgWaUjaVxUa/4bOjN2
	pNs6r3oyn7wNWTd/6KXOXiqtSD90YwJFLBdWDtgQ/2vAAcCAWo1v803LYTbTwZt87uUnh+
	5JX5SDdam7857grVhQBHtWD13ZlTSf4=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-517-WOuZ2CMUPayUyMu16CsLAA-1; Fri, 25 Dec 2026 17:47:41 +0000
X-MC-Unique: WOuZ2CMUPayUyMu16CsLAA-1
X-Mimecast-MFC-AGG-ID: WOuZ2CMUPayUyMu16CsLAA_1798220860
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4efda21ee5aso2881055f8f.0
        for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 09:47:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798220860; x=1798825660; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UFoZlu2WK1tB+dAmzEGneaDgeZXSLjd+jvUNJB2A1mQ=;
        b=CkzQw2riydqXhnedi1geVUzyFQmN3Nq/9dJ6ldwOx3QCATp25uxDyWLHhddYLpBLnh
         6fDcSgA+UPR7LfiLFWJsf7sfVLoABX4+tomWOa9zWSrSHoIXp1hyPGeg1KS20A7pS79I
         f3XW8gNXpyn1LMtrgdzFKEgCLvUsN0p6mYkUol5HV/HC0gMk55RrM5lGC7cOoifTKRod
         xaqgVtLGL0LDuJThupvfTz5WHGsCQ+P2ckUNIpbjRRluKi7921FBvB7gVWn/WipwlXyu
         kZxHnrAXtCO5CE95SesOZPbE8VTz3KjNkTGvU9qT/HxBBg+eP0UdAhj82oVrQ0bOLnH2
         ZDDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798220860; x=1798825660;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UFoZlu2WK1tB+dAmzEGneaDgeZXSLjd+jvUNJB2A1mQ=;
        b=nIb1ZmCGHUEnTr10sE8CT22IWT0UsPfTuy6fcm0Mf4sYTvpo3JX6seUfEMJIg4fefK
         DBJnfwYO4HkSgybBoTOd7B4TlkXOmwUpMvmfcF5AFPawF15Gyy+ZbT3Q+ciGJ+BzSY0/
         tFkORZVYswkI0mvCo2mlZHm7TaJlzFO8tESLduRR01So7VDyyCfYNast5/OIUNdddhhY
         EYyl5u4E+NL1y5VFf1PNSxkkAEkruAXQAD/KsdsD4hwEB7OmKv8nVlCgFWtubROLPfWt
         gl36TE1PdCzP8TYWmDycbTUUtjO7k0duvIcyuIwi9pY4Pswqh1Jmz/207/vFC96J7OtV
         a2oQ==
X-Forwarded-Encrypted: i=1; AL+hErF6yZxzgmBZsEw2HPB1MGtGV6ZKnnhi71ohbXTk6grydBpa336IrA2k8abpQZpYQ9TM64+rh5I=@vger.kernel.org
X-Gm-Message-State: AB4q+uFg1J7FCVPb2NzMXwiEFeHxAPTd2G3XXDXPgoCe7iv/J2bK8SeG
	1E2DoirXKU/ChHOzwQ+RPbNyJEQDfIwoS5ApTJNjNOQagWm2Akx5CweUUTARDBMPlbTCkwHB/zD
	i+joUlusVO0/OqEqCQV4WSEguUl0+zOdtsjG96kLjzI+5rY6XgDz5sGx8/g==
X-Gm-Gg: AZFdTZcfCdrLYa7btNZD2p8GnKewz1UAibLo8jww8zd+RuIEv2n9KY/1XJ/h5KhQC9M
	0EcomTNWnlPc0L/Ma9+AcS8yV1MnMRZPt/7Uz+Rr8o1OLKxvPCPdR6nKv6Vv33vlodRkFBc4FxD
	6b54myV/+M1Z9SS3ncerd6AHD0eE+L5JRVj+xxNB6XeU3hytYP2Je8QbMORHQ481M8Y1ijOBpAZ
	G6Q6HFpZF0F4v+sy9wSIbQrx2N1WJ8XIKEKpYHHd5WLk/WWJ/JK1BLtwcydHe73SXlr2W4LlC5k
	N+8G5PyopdT1z0k/fkMKpyMQhiPx/SOgRp8CJ6kZCTG190c1KGHBuEcJIb8b9RFvaEALbLyeHIZ
	XyZ1LDdqn2Y0jwRmrUBg1IqB2k9yOTQGcrd22xEfplX6nKPbkwz00
X-Received: by 2002:a05:600c:c83:b0:4bd:b4af:d1ff with SMTP id 5b1f17b1804b1-4bdcf80d0d7mr210802285e9.0.1798220859701;
        Fri, 25 Dec 2026 09:47:39 -0800 (PST)
X-Received: by 2002:a05:600c:c83:b0:4bd:b4af:d1ff with SMTP id 5b1f17b1804b1-4bdcf80d0d7mr210802065e9.0.1798220859136;
        Fri, 25 Dec 2026 09:47:39 -0800 (PST)
Received: from redhat.com ([2a06:c701:73c6:e00:1dd0:965:e0bb:2f43])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm483104985e9.14.2026.12.25.09.47.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 09:47:38 -0800 (PST)
Date: Fri, 25 Dec 2026 12:47:34 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Andrew Stellman <bugs@stellman-greene.com>
Cc: Jason Wang <jasowangio@gmail.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	Stjepan Poljak <stjepan.poljak@gmail.com>, kvm@vger.kernel.org,
	virtualization@lists.linux.dev, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] vhost: reject NEXT on indirect descriptors
Message-ID: <20261225124441-mutt-send-email-mst@kernel.org>
References: <20261225170133.6282-1-bugs@stellman-greene.com>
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
In-Reply-To: <20261225170133.6282-1-bugs@stellman-greene.com>

On Fri, Dec 25, 2026 at 12:01:33PM -0500, Andrew Stellman wrote:
> From: Andrew Stellman <astellman@stellman-greene.com>
> 
> vhost_get_vq_desc_n() follows NEXT on an indirect descriptor, so a guest
> can chain up to vq->num indirect tables with a large len, and
> get_indirect() translates each whole table.


and then what?

>  Fail the chain if a
> descriptor has both INDIRECT and NEXT.  vhost used to accept such chains.

so what?

> The issue

what is the issue?

> was found by Claude Opus 5.5 and Claude Sonnet 5.5 running
> Quality Playbook, an LLM-driven code review tool:
> https://github.com/andrewstellman/quality-playbook
> The fix was drafted with OpenAI GPT-6 (Codex), and this changelog with
> OpenAI GPT-6 (Codex) and Claude Sonnet 5.6; I reviewed both of them.


given you reviewed it presumably you know what is the issue? pls describe it.

> Fixes: 3a4d5c94e959 ("vhost_net: a kernel-level virtio server")
> Suggested-by: Stjepan Poljak <stjepan.poljak@gmail.com>
> Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
> ---
> v2: reject INDIRECT|NEXT, as Stjepan Poljak and the Sashiko review
> suggested, since v1's entry count could be bypassed.
> 
> Tested on mainline a3e4404bbb72 (arm64 QEMU, KASAN, preempt=none): a
> 32768-descriptor INDIRECT|NEXT chain completed before and failed after.

why is that a gain?

> A reproducer is available on request.

reproducer of what?

> v1: https://lore.kernel.org/r/20261211142516.94046-1-bugs@stellman-greene.com
> 
>  drivers/vhost/vhost.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/drivers/vhost/vhost.c b/drivers/vhost/vhost.c
> index a00151932e4e..bf2f0e8e155f 100644
> --- a/drivers/vhost/vhost.c
> +++ b/drivers/vhost/vhost.c
> @@ -3012,6 +3012,10 @@ int vhost_get_vq_desc_n(struct vhost_virtqueue *vq,
>  			return -EFAULT;
>  		}
>  		if (desc.flags & cpu_to_vhost16(vq, VRING_DESC_F_INDIRECT)) {
> +			if (unlikely(desc.flags & cpu_to_vhost16(vq, VRING_DESC_F_NEXT))) {
> +				vq_err(vq, "Indirect descriptor has NEXT flag: idx %d\n", i);
> +				return -EINVAL;
> +			}
>  			ret = get_indirect(vq, iov, iov_size,
>  					   out_num, in_num,
>  					   log, log_num, &desc);
> -- 
> 2.53.0
> 
