Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797179831;
	b=2rc5Olf4YVo41WvjADcwFkLcJ3/+oqupuKI1y3kfdJ1FQ0tNkPO7X0hshV4f2pIMI6BV
	 2XcPw4d7SIM8iMs/mdTtz8DA203rJ3TcDuVLgbF+Ih9oib1q/qL3pK/F18Ki+Z7im9k7V
	 Cl5ngmPrSL8986MThtH8k8PNSAfaSuZe4bjpjp5v15sZ7WA3BPtm+6u8w+cbOFIOEQDNP
	 Cpf/HyVPMJtitXl47QnH81Npo/7Ztl9fd/8cMbA583rJd19JFC+NXsibcavxX9q960vsq
	 69Z/8eKdg7RPsDTkPG3M3yKVh+8HdlfDv9DmYcxoZbbbyzRhkGT2jCPBtOZCnnLoX9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797179831;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=k16pZ73xoAEE2mKRqa2xlgdH+LLrsHoz3tHixSYWqUI=;
	b=kR01CLEDbryRD4JKxV+d9ec9ku+N1nmbD1Na7UPwdEWBZF+9fHq53YLNwRgp943u1miL
	 cSWRl1QhHr4HCeLXQ7/FDlXsAzXnnjdS3VdHdIsgrXEdZaeXDRYFhGq2vA8YPgFqB3HEY
	 RCeBEEjMKNR7jX1Dc7XrW2UyLIRuCMcqj4XsCsLMjSDykxpruE2YpAU/hU1eEuAtlWoIz
	 1CSd2VLU16YNZy3kWjBJmxEG0sZp+WPF4agUXfJgJHEnbZermclOxK0tDC/qD43kwmDDR
	 mkRyW29abquveRRWzEbrURLxD6qHKIZhgeqYh3XSpovEe0TEB8ZlcgczidhSusnHmeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bz+gz1rA;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=KF8ifTzS;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9174E606A31D
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 16:37:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9174E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bz+gz1rA;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=KF8ifTzS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797179829;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=k16pZ73xoAEE2mKRqa2xlgdH+LLrsHoz3tHixSYWqUI=;
	b=bz+gz1rAF5bJTIUCh5TlAuVDwH4EVqiSgx/ryTJ0ny3yM9lg985K0CY2ySeILWShP95gP9
	1z/sz9YwT5NK8Yk+NUMuR8tcH0acpHtre15IZLAZzD93KHBfsq1cnWBKkCqtIIHlT3Ret7
	FozRn2R8SXO5at2kte9pAJEN23Hu8WI=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-300-oNUzzOWrOfe51J77usx0pg-1; Sun, 13 Dec 2026 16:37:08 +0000
X-MC-Unique: oNUzzOWrOfe51J77usx0pg-1
X-Mimecast-MFC-AGG-ID: oNUzzOWrOfe51J77usx0pg_1797179827
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4b764ffc014so19620885e9.0
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 08:37:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797179827; x=1797784627; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k16pZ73xoAEE2mKRqa2xlgdH+LLrsHoz3tHixSYWqUI=;
        b=KF8ifTzSsKyLe8cRpGxKJwTcKMe7Z9iyRtxiFGeAjEJsjONiWfL2ROtnvr/hBGO6Wc
         XNC93639GIPGKpUXS7VI7kE1ckPn+q870UKPnYQiXygTZdfOilWp5tSRGqkH0Pqy3AYV
         ErZZSuQXK8tL9iPidRGa1Tqr1HibAIbVu+7MFMbElk6r91mv8YIGJ7jF+1dY6pmlNLAo
         MKPx5U5qJxtwP8SPjVyTJDqSkKyYneZDabtX/1RZI/LfEINhcWQd13EnB/Ksw+7Ne9TU
         AzSFTHraGnMGapT2yeZgOydCjv2EJRT+UOiwpNvi7aO779uoAFcjEuC2yzcnz1kNNK/v
         3XIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797179827; x=1797784627;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k16pZ73xoAEE2mKRqa2xlgdH+LLrsHoz3tHixSYWqUI=;
        b=taO0zbsFWlEMFfwJFLmODQ9g3Qyo8fj9RtefSTH4/jdb6fAAAHw7SQ69834uA08nTh
         YQPACY7mQ5l32Vyg8BaBclOiB0iqqgAQalm76MRf/2lDndP9B3HW4pZWu8WpVON5hKX7
         e54I6W/LDNw3lJsJp7C32smgqR2ryvAope6GyANJbruqPMQ/iZ60YImJV4ekSW94iJeZ
         Ff0u6Cz6RxySV3Zl3MNmnOggaMp+NNQK09oOU1wGP7ycOlVk/ispK5ihGitQYI9Yo8d8
         dL6/MTfjoQHG3oIYoW7aCozljezGB2n108GWbkSG9RtRqk46IGtHo0hRpD4xdP78Ymyx
         iJGA==
X-Forwarded-Encrypted: i=1; AL+hErFRFWEkb2o4Lw5tWTftN/Yk2Y+cbAwcBIigCdyGiKQQKAg7EiEyNPi2zGNlqvKucE+jIkze2FU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9lWEwTjSyhK9Ls7xOfiTavrp5ciIYM6aPz9O7U1FrEo5e0nACn
	tPyB/jl+vaZLUTLpuH76K6hOJv1IOzAfIDFSxTFFBetnZDi+w7X7RBbp+YGLeMbCdwavj1dJq1e
	pbjLINkplOXCAIPh5CdbOh+BoSog6CWK/9klklT+eHKfVvkqdWH7Khzumv3cDlkJHeA==
X-Gm-Gg: AZFdTZcgSSAXWFNcMYLe8pmafkSMA85ikD3hFKKfUNBuGI5imN5nBXu8zZjotCsuyS7
	9oHtJAQxbYG7UJbvWZbbtL5omGN6wj4yGFawZD6TUUP5uvN06cG40/x7CSuUHPsRT1jfSTqBofR
	aPVLYzrMm8jP49cXe18BqZqK0LvtVYYwCOWa+/Zl2+jVwTUrxKR06lbFOWMSa3kqhXH+wd8GliQ
	yGRp2LqCyPVK+h5XkHVX6IVvkVvX8k0p+mBBhZmEqI98nmRnafztss/uxivZEgqc936lHK29DKE
	tKFabba03en6Ybg5Lo+c9xJd2pSgbTif2JrVpYd4tgi3H8BGk4D77ZTjDj4qyKnVFXqF1a/SXJ9
	8VBxEm/Of6EX4ZpCFUNDmAMa1TTfuBlXYI+CzGw1rwom+xBQz+nrxh3iXHEH3LavRU1zLpUdOat
	MsusNQwTdK8c0cICNld9N1x/C6Xm98hA3M28dRi1PvRShY
X-Received: by 2002:a05:600c:3ba4:b0:4bb:e561:dda2 with SMTP id 5b1f17b1804b1-4bc368a9cf0mr81511135e9.23.1797179826833;
        Sun, 13 Dec 2026 08:37:06 -0800 (PST)
X-Received: by 2002:a05:600c:3ba4:b0:4bb:e561:dda2 with SMTP id 5b1f17b1804b1-4bc368a9cf0mr81510865e9.23.1797179826479;
        Sun, 13 Dec 2026 08:37:06 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a781f4asm197213795e9.6.2026.12.13.08.37.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 08:37:06 -0800 (PST)
Message-ID: <e15d0bfd-cda5-4ddd-ad15-56cf36f0c865@redhat.com>
Date: Sun, 13 Dec 2026 17:37:05 +0100
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] net: arcnet: fix packet length calculations in
 capmode/rfc1051/rfc1201
To: Ethan Nelson-Moore <enelsonmoore@gmail.com>, netdev@vger.kernel.org
Cc: stable@vger.kernel.org, Michael Grzeschik <mgr@kernel.org>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>
References: <20261205220304.399676-1-enelsonmoore@gmail.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261205220304.399676-1-enelsonmoore@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/5/26 23:02, Ethan Nelson-Moore wrote:
> Two off-by-one bugs in packet length calculations were fixed in
> arc-rawmode.c by commit 52edc17f94f7 ("bugfixes and new hardware
> support for arcnet driver").
> 
>  From its commit message:
> 
>        rx():
>        - Fixed error in received packet lengths; 256 byte packets were
>          being received as 257 bytes packets.
> 
>        prepare_tx():
>        - Fixed error in transmit length calcs; 257 byte packets were being
>          transmitted as 260 byte packets.
> 
> However, these fixes were never applied to the other protocol drivers.
> Do so.
> 
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
> ---
>   drivers/net/arcnet/capmode.c | 4 ++--
>   drivers/net/arcnet/rfc1051.c | 4 ++--
>   drivers/net/arcnet/rfc1201.c | 4 ++--
>   3 files changed, 6 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/net/arcnet/capmode.c b/drivers/net/arcnet/capmode.c
> index 7a0a79973769..b566313dc87e 100644
> --- a/drivers/net/arcnet/capmode.c
> +++ b/drivers/net/arcnet/capmode.c
> @@ -51,7 +51,7 @@ static void rx(struct net_device *dev, int bufnum,
>   	arc_printk(D_DURING, dev, "it's a raw(cap) packet (length=%d)\n",
>   		   length);
>   
> -	if (length >= MinTU)
> +	if (length > MTU)

Sashiko feedback looks legit. Additionally you should also explain the
variable change above.

/P
