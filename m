Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986487;
	b=zNA9/PGj+KoxlWQND+O5RpbFy2YKjeodLTzg6OaaCJw/R7L8jtFvpYOrRSrNganKcf4p
	 ZUIJyEMwTsGbMbkh66plk58IVAq/k5ONjIOVeTwpXckeOCBbqxZHEmAimoKTBz24RVOUD
	 oI+mnHxSTjLsP/VSB924/xWv1UmKJOC6K3BDKYI/KNi6JnBU4m2pIgp+skDRbzE8N7h58
	 /Tzj54HSp8XNwdRlC0JJPKdoHgLzyqW9Y/PCaRd8Dzu3NtzPDaLOGOPMeN1oFC37eoOp3
	 5J2Ds8mvdyunAHiozW7eAaV/JNc/tczKAL8Jay6jGFNslJ8uoZxYLXC1h+HZcbv8fTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986487;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=7VSRKh+XwPpElZEBX25Ht64jTxxZnshagfqlh6wihJY=;
	b=xRo4KZMdVSb9DU9S1nMo4vGUfvbfEX0UKi6ii3OU9i2ZFDX4vW059sghoOB8eq4Xb1Fm
	 wzVoSN9vWw4fj2+6VuDrlw1bj0KLlNv6Z/jAmgyeTWJbpb7M2ST2lh4IwpEbyJixsJmtj
	 jqk+DnWTeNbi2qvMYjAly20V6XEY0NZUWT7yYXpVPyx9VLxR5KCNP1YdfYoQYZ42wH++E
	 Wg4T7kHyfXD7xUAMMuLJ0sjDUHd0Z7UH8GqUgbgycV/g534ikhANOzcrDv+r3nmTwqK0q
	 JADN3pNouXTV/ljzqjdBmX+uQ5otmKJWLXNXMC0oSeqfGs/2CmgS7ciwQvbOBsARsKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=V91tdY7V;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=I0hTJhlX;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5606D606A331
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 10:54:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5606D606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=V91tdY7V;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=I0hTJhlX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796986487;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=7VSRKh+XwPpElZEBX25Ht64jTxxZnshagfqlh6wihJY=;
	b=V91tdY7Vtvt1hp2V8mAjcnnbX1aaSfdv+xfwwK7Bz6MptWDOAKVgetk6X+2MG9DmJlrrvu
	ATD12n6Ivp4yHG5SnLG+gM7TFnGPi7drj36eU/uK8DS4F7qS/iE1jv2oCnKq70JamSGY5u
	Gq2JHbOVOu/eZIcF5EWLsGis7Pu2+ZA=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-633-dw9OCUuFP6iAIPJDv4L7Fw-1; Fri, 11 Dec 2026 10:54:42 +0000
X-MC-Unique: dw9OCUuFP6iAIPJDv4L7Fw-1
X-Mimecast-MFC-AGG-ID: dw9OCUuFP6iAIPJDv4L7Fw_1796986481
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4a589b28bddso483832f8f.0
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 02:54:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796986481; x=1797591281; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7VSRKh+XwPpElZEBX25Ht64jTxxZnshagfqlh6wihJY=;
        b=I0hTJhlXkOEX8xjQF9zso9Sgrkd585iSlY2i0CBgzVuok/dMuQ3n6zrJYj2rLl19nt
         ZzR1MTT6xxZbwKhDB/I69YkiyqlKafWki4m+5UZoA8qZTnqlozW2+XJu6fduzq5Dnpe1
         OA7AKwr1wWkhYRI+I9EWcVAAH3dNgs0f07J9Je4b1EmM03TXwLZTT5OWGa5TIOWlNPml
         QdrMrcrNwATaInOzn7mllKFqZInmCRW7u+Y7IZgV3cBk1tjoYhVrJGPYliKOBgYyZI6M
         13hfqOdWzv5mB31d1zoMRbGYpwjQtNdR05gTKatjbFfP4ae4ysGxXWCxTyUUSyX65yBv
         v+Dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986481; x=1797591281;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7VSRKh+XwPpElZEBX25Ht64jTxxZnshagfqlh6wihJY=;
        b=yAS3Z7nkAU3VNTZAsXvuefEdJiwXJVk3jyPeWXQv7JGh8MPbfdRvbtK4f543M5ASc8
         9YUS4MPUq65EEmTfZY8G2WlJeE8tHw1PjVUiRnx6dD29TBtGFdWSCF3pHkvsJTQlULGW
         Fk6Ba9N114B3FrRZVzBRGFkslS+3yOW03vb+PdbaHUvqNrrEyWknWA4OwBBqoSziYC66
         R4pwk+mwbLG1YSV4EhCN9J0XO7w+UGH0k1NosDIPdVxB4VPhBMFM4nhJPZ0aqZTg32Fv
         XV/yz8ClLw6mRPw9KRm5+Cjk64oitollkCC2DX1eLf/S5lvm8XTM4YUTMYbRcqbL8WJd
         SPBg==
X-Forwarded-Encrypted: i=1; AL+hErEYtaqGj7OOq9wGcBn8fhvybBA+4r40He9UN71zaXh1WNf2DU9OFVd2Jr/8C1zAM3lwgnA4r2k=@vger.kernel.org
X-Gm-Message-State: APuU4Z9TE/6dcj1JM7JAq3fXinMSWdj9s55NPriVd8tGp2yXxcvkD5qF
	KmMIwLrImamtWD4t30BvjaViXLMRDvD5KOZz3P+Xz2Ex81j9CA0OiBrLNwFXjtY/5mSnPQpHtoF
	TytFALkWyUCSPC3ZaxNCJnN4WbCGKDtRy+nXg1H2eswm1g4J0wRvNVT1huQ==
X-Gm-Gg: AZFdTZfMJ6JgterclKNZ+ZUS+6k/5SaFT1xaFOMVvRASYJIefuMc9X+DPsaTM95+Fp5
	oD3w0qXj77S07CMPpI4kIvm3hx0dcnXPDwdHH2yI0HNzCXLDH6SYC/UrJBdVi3KGalPnZYWNU6Y
	fqG+oZgVfcdjCZ8wxi1lGOGcJvLVOrpfJjZOz5UTrEPaDcJ6Qnm0ATdjRNmC6vOIDEyjG/87T+J
	oEt18qEBqa5emTqCuP4ykfKH65Caogb6t+tt/TocQoKoxUt2H4xPzfNyFC9Z/VC6kwqZaVz+h7E
	P6Y9wZTMj8NHU/PWYviQgzkbXoQ4y1J+WQnuAqiAOtBuEubaCWARQkc8ewR1wvoy7qhgdOjkni5
	4vYvXG2XSWTyo2GJT64nxXejy3gM6Jxgb1J97kfEJ5byNHrGL0GNCpg==
X-Received: by 2002:a05:600c:3b12:b0:4bc:29f5:f2b9 with SMTP id 5b1f17b1804b1-4bc29f6044dmr29520655e9.15.1796986481427;
        Fri, 11 Dec 2026 02:54:41 -0800 (PST)
X-Received: by 2002:a05:600c:3b12:b0:4bc:29f5:f2b9 with SMTP id 5b1f17b1804b1-4bc29f6044dmr29520295e9.15.1796986480967;
        Fri, 11 Dec 2026 02:54:40 -0800 (PST)
Received: from sgarzare-redhat ([80.116.143.202])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a70df31sm57634515e9.2.2026.12.11.02.54.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:54:39 -0800 (PST)
Date: Fri, 11 Dec 2026 11:54:37 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
	Jason Wang <jasowangio@gmail.com>, Eugenio =?utf-8?B?UMOpcmV6?= <eperezma@redhat.com>, 
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>, Stefan Hajnoczi <stefanha@redhat.com>, 
	Bobby Eshleman <bobbyeshleman@meta.com>, kvm@vger.kernel.org, virtualization@lists.linux.dev, 
	netdev@vger.kernel.org
Subject: Re: [PATCH v2 4/5] vhost/vsock: honor IOCB_NOWAIT for IOTLB messages
Message-ID: <axvWZFlDD4k8dS63@sgarzare-redhat>
References: <20261209-nowait-vhost-v2-0-4fdb58124b3c@kernel.dk>
 <20261209-nowait-vhost-v2-4-4fdb58124b3c@kernel.dk>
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
In-Reply-To: <20261209-nowait-vhost-v2-4-4fdb58124b3c@kernel.dk>

On Wed, Dec 09, 2026 at 11:35:52AM -0700, Jens Axboe wrote:
>Treat IOCB_NOWAIT like O_NONBLOCK when reading IOTLB messages, and
>don't wait for the device and vq locks when writing one. Set
>FMODE_NOWAIT on the device file so io_uring can attempt both inline.
>
>Cc: Stefan Hajnoczi <stefanha@redhat.com>
>Cc: Stefano Garzarella <sgarzare@redhat.com>
>Cc: Bobby Eshleman <bobbyeshleman@meta.com>
>Cc: "Michael S. Tsirkin" <mst@redhat.com>
>Cc: Jason Wang <jasowangio@gmail.com>
>Cc: "Eugenio Pérez" <eperezma@redhat.com>
>Cc: kvm@vger.kernel.org
>Cc: virtualization@lists.linux.dev
>Cc: netdev@vger.kernel.org
>Signed-off-by: Jens Axboe <axboe@kernel.dk>
>---
> drivers/vhost/vsock.c | 6 ++++--
> 1 file changed, 4 insertions(+), 2 deletions(-)

Reviewed-by: Stefano Garzarella <sgarzare@redhat.com>

