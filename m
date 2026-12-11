Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986502;
	b=lWtV7U4hzCY2p/fbc10Lp5n2qZjJTYzRt34Q2R+YzVvQOwBARDR5h/5471LRHZh5DTP2
	 tGOjMoXQ6P9vFoGKtwBLdfE81GNCbTyNjYshe0Gj6/YSBzBipzqbriLybJ/CedlKV9n3s
	 vuQanQ5YpVgJsiOZ9K/5t2t7rH+gjlvFMcVq3vWxkDjFdzephQa1R6z6goxhev7wsYG+K
	 LqAdAYaETjZws077c/TT0CFfqlLCbK4pDDPOJi9B+XXGx90Xoa8AoX4uJpfYdawmbAYkH
	 kybcWMfPiRPAHxk7q+0o6EZgjt+/Gk7hUkUOwrcS7zmnx5H02ZuKlY4O0AUrKeW2FhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986502;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=Fo5dPH5acgxwcfoQmLE24RJ3jV0VYcnjMp9r33Xw23M=;
	b=sx+oYj9OwlOqsi/iR95bvIatFKjdzwhFo2Qm4LhLFsI8tpvaJCNYR15QyJbUrAI0HhUU
	 nJ40nT9z/07+cVHukdLspcxs0q0shPlELX5MKGok8JywW9tjYON06GMHZEAF//SH5mrDf
	 Ff1owYNHQBV1xqp8/yFSzN2zaRtJxEv3SpolFvgcEU88eD1SbdXuwJXUUrrHpNop6kyKa
	 JUatANLyrbBLVi5Y1W5pO8f8lpE3UkmLLVVcXbCj88o13gIAEn8icDjn3Tu8gzYShbwcC
	 5OIckK0baeKm67s/I1KF54+9jwcLPe86aPp4gJxXVZnzlaxoEF/nK6h5ddT4yuik/dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=L8Iy8uqX;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=NMTv3dWF;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AB0B606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 10:55:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AB0B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=L8Iy8uqX;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=NMTv3dWF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796986501;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Fo5dPH5acgxwcfoQmLE24RJ3jV0VYcnjMp9r33Xw23M=;
	b=L8Iy8uqXZZD8DevUgsM4BB0unK+WFUj8MTPuPI5kKOhPooXHMEp4pR2EdNIBREzcS97Zze
	+MUWmPtbw6+18O6YlO+wWL+bJT0Z5t78DgXexGi8+vgvOICVM4QVN4GeIb8a2Ohg54kfn/
	FvzJPJEZAqmd/YLHtbjsBMrUi7GLIBo=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-320-dQUD_5WZNcqgeZ61hsNYpg-1; Fri, 11 Dec 2026 10:54:56 +0000
X-MC-Unique: dQUD_5WZNcqgeZ61hsNYpg-1
X-Mimecast-MFC-AGG-ID: dQUD_5WZNcqgeZ61hsNYpg_1796986495
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4a0284121c6so7761185e9.3
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 02:54:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796986495; x=1797591295; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Fo5dPH5acgxwcfoQmLE24RJ3jV0VYcnjMp9r33Xw23M=;
        b=NMTv3dWFvMnfEpd1b9sZELNKOcKazQV115BFxoKxQNUQ5dHknDDdWjY9NSIz53SY7S
         mMXMfINSDn55BdBiK/3aHIRmcaTPzAHozy6F4bhrbS1YvBmwN/7jCKoV6eoG6SF60RqY
         FpIMgyt5+zOtKc/Ai5dS2aJzLDbyTpOLCMW6hCWc1hMQLngq9KDAUONnszqUD56zkaDs
         fUkrAzF9JedHOQVdb/FQ1TfwGKI3G3kux/CoGcfz1VO7zRpBXK0OP3EWH/N3S6b44nQw
         k1W8kC0sKzdxznh2TmYxumJn3u2dIS6g55yg9HDk8Q+EmbD/ZjgPgnGwivKbbcz28uiE
         2MjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986495; x=1797591295;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Fo5dPH5acgxwcfoQmLE24RJ3jV0VYcnjMp9r33Xw23M=;
        b=03gLk8jgSFkLqMwZxvd2Yv6E/ihCAPIX7HubOxANBBh/XH2ToYbsYpND8xWcZNWVoz
         EL9EB6g4Bgjvh7Y/0c4ZuPXd7zOdAxqmgGP38uloqqSlYi4/1AzmbsApa8ldalQsaHm9
         NVMkpB6gQSktcShcRiOTSL5ED8Y+hUbT2R5ML1SXqrQqMH2UMZsKCppcIiFaLO2cbcPC
         OEs9cPCawvmuEpVO7ORtdOsYOkx/qm12VOVXrgfCFL9bzD6N330sDKyc7rBELz7edQ5U
         IQQ3XjbbzmBLENTjKbIYZzLmEdIq2vEpIFF6mQPxXfqXfj9hlH8uPJi+dVExgmdbKCVk
         lQpQ==
X-Forwarded-Encrypted: i=1; AL+hErFVIemUGP7vgYHCb8AGaKEc/QcldDYRCpsP+6Sliuj9Qt5vH3VB9ge+663zCMXug797TAMhifo=@vger.kernel.org
X-Gm-Message-State: APuU4Z81jKLdKvZxUcKh05yB5Nxz/f/2PLFso8ALcNMrCT8l8BiYGhim
	hq4VdI/6HUXziU1aFcA43sbk9B5WEVjpc3HOoPHA9EyTetGXadYLthy4G1y8YUzr3yeeOOjtdCs
	KiXIMqnjiYfNeJesa32qceJIG91jOjr3rSd1MMv1k9mMBKzeTUYQQExZnxQ==
X-Gm-Gg: AZFdTZcKBmDBnQjfWNGtcsMNDXrSTvaJumbnT0pvWr3IXROhmtkn2xjyZO6M4eDXLtX
	94kCy9ia+EG6Fy/zF7rnGwACewhj40SvNX45YzQL1E0ZbmnxrI6oi3lkQrn2pGo8m9AGxCLp+Ru
	5LLe7LLlaL2Egja7vRIhaWvgHvbORPZKwJhgzOcX1Jyrd5eJTeD64UwFM/LAO6aUl4MC1iwr6Ds
	VkfGjjFQrapzwulxCKyyXWS3ACgfwPdkH7nHJJdQEvQQ6r0ly00GWtFCMFE5BQWI37CQjDhIsmg
	t1RUZ2RTXr7QlE5jhhFFGCXpIix99ZscjblRIi1IW67MvoYThahF7L8HQdL2VmweVlwfLNMtbeK
	pvV3C8JjP1T/qrktXuP7YnMpCrCW1mmU6fr8su82WYbQ7//Lm3yhFtQ==
X-Received: by 2002:a05:600c:870e:b0:4bb:e7b4:31e8 with SMTP id 5b1f17b1804b1-4bc277eef4amr44494895e9.0.1796986495418;
        Fri, 11 Dec 2026 02:54:55 -0800 (PST)
X-Received: by 2002:a05:600c:870e:b0:4bb:e7b4:31e8 with SMTP id 5b1f17b1804b1-4bc277eef4amr44494465e9.0.1796986494964;
        Fri, 11 Dec 2026 02:54:54 -0800 (PST)
Received: from sgarzare-redhat ([80.116.143.202])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a79d7fdsm30745595e9.10.2026.12.11.02.54.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:54:53 -0800 (PST)
Date: Fri, 11 Dec 2026 11:54:51 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
	Jason Wang <jasowangio@gmail.com>, Eugenio =?utf-8?B?UMOpcmV6?= <eperezma@redhat.com>, 
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>, Stefan Hajnoczi <stefanha@redhat.com>, 
	Bobby Eshleman <bobbyeshleman@meta.com>, kvm@vger.kernel.org, virtualization@lists.linux.dev, 
	netdev@vger.kernel.org
Subject: Re: [PATCH v2 3/5] vhost-net: honor IOCB_NOWAIT for IOTLB messages
Message-ID: <axvWckSMAeKF4kzO@sgarzare-redhat>
References: <20261209-nowait-vhost-v2-0-4fdb58124b3c@kernel.dk>
 <20261209-nowait-vhost-v2-3-4fdb58124b3c@kernel.dk>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1; format=flowed
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261209-nowait-vhost-v2-3-4fdb58124b3c@kernel.dk>

On Wed, Dec 09, 2026 at 11:35:51AM -0700, Jens Axboe wrote:
>Treat IOCB_NOWAIT like O_NONBLOCK when reading IOTLB messages, and
>don't wait for the device and vq locks when writing one. Set
>FMODE_NOWAIT on the device file so io_uring can attempt both inline.
>
>Cc: "Michael S. Tsirkin" <mst@redhat.com>
>Cc: Jason Wang <jasowangio@gmail.com>
>Cc: "Eugenio Pérez" <eperezma@redhat.com>
>Cc: kvm@vger.kernel.org
>Cc: virtualization@lists.linux.dev
>Cc: netdev@vger.kernel.org
>Signed-off-by: Jens Axboe <axboe@kernel.dk>
>---
> drivers/vhost/net.c | 6 ++++--
> 1 file changed, 4 insertions(+), 2 deletions(-)

Reviewed-by: Stefano Garzarella <sgarzare@redhat.com>

