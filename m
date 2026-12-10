Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911952;
	b=w0wIgjdzwaYLjmsEClIB1Lk8zeT2CmMWAuoSWMtxwARkavqT7Uzk+0iaY6WGLOzcpYa+
	 DkUWeCZwhHbhoPaUN0zHnz87uHpRkWcJ+lI1aqO5QTM1Fw3NR33Kca6+FJ8bdvTy021x/
	 XgJfeOPKu6htXsNxUhxpuKVvfsawNkXMALNr+RoKyvkvzoMrJpJCuelBvGix5Y4olNU5v
	 dc+t2GA55X8KI3QCDeX1vYlN/q1FgbUm00wjpSMAmfggnBWIr9pPve9F2wTgfCvS5lOIF
	 lgVw4zN00XrsEqVKWBwb4QOpmYMkZrMIqdJmxMAuWUEK1p9K2RwaF6GSAC34mZg1GSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911952;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=giyKzZiU3StBkCSfL8a6Yu4gdjE/4Iyi7vQmiXJR5tA=;
	b=Ra/twD4m1bnsWCWkEzc1rRST6/zZFUFUL97zuRptdIuzfWy3Gkhf5+S8qtzPsDPN50zQ
	 nj9BHXNTym3T3kdf9yltRwwrPaEqydqpda1dtbpo4ZHActh+tq80MomRoQkWSVFfM2kF5
	 YbfhqAxIbxWwmTCGpiVpUgOEyQotRSmiLvTr9y4JOYufJxOqRXpSHeIcgTYqdFMn0p+Xx
	 npS+ZTsPBvWOI3mijhhvp6J/d4GYqmg6gmvo5FCyZIeYbgoEFHJf5TLV247vzru/gRlWU
	 P2bn47z0XCu0FjHEIJsuy6TCwNAL4Z5Ql8ERJAwG530k9NZ2yBJlGBJfuEY4scxWOrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=W99Z0msr;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE8EC606A327
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 14:12:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE8EC606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=W99Z0msr
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so1783392c88.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 06:12:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796911950; x=1797516750; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=giyKzZiU3StBkCSfL8a6Yu4gdjE/4Iyi7vQmiXJR5tA=;
        b=W99Z0msrYpOkDFeWGh9bxLWX5BvXV4oOvi/hUvxw1wvzj7fN79ZD/ivE0pVSVhyAC0
         ESsSh6n5yH1yQ8iTi8BeIA9xKfa7fk8vQfZzIk6FaHykRX2X2EH4quHLyomIlVqLGKeY
         5q4e1A8tTN2JMhFlzFR3vV58i9Zgt21vpti8d62gO2FFzsQCASIX7qM5ZYqqDX8xd+O8
         jxrhWGQVlxilmnvXKSEahFrSNsLzvZffwpW5nP09aPRNfCyDr5lT5+IwnsrB3dW7x/y/
         6vyO3JhitEEJ13gjWYMQVTkcNUzqc+Tc+ZTD3HR9gkJNi3XLiTFPGJ3YRCPgaAMZSj+B
         NOlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796911950; x=1797516750;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=giyKzZiU3StBkCSfL8a6Yu4gdjE/4Iyi7vQmiXJR5tA=;
        b=buakbXi1ZZi4xI1dJtO4yyoysjEaL3aoa7JwoZrh+RnIgE52HeOEw+jEmcQ729GUHQ
         jL2q8/jkHd5rOM+Qe1Otba6jGP6RBqb7wfu0AVwKiR8Vfq7yrTNgOWQrFpOcZuVmpg9n
         gW/NEh7sVFczxPigJeDyPZw1ZwEeCEfgDNt5beZrDwgp/9KX0Qq32zyXc+Zq1AMUy749
         0G8KSGG7cyrvVHMxFOPWc6vdS2Sr1TJLdzAEacHK/RE5KIXG8cuSBYuHYooSDSHmFqwD
         N/kcCpASIkOejmr8dydBK2jF/sHC3gZJF74hQN4oVpil/utrdlTxnD/HZ2bIx5s1yM/V
         5roA==
X-Forwarded-Encrypted: i=1; AL+hErHTgvekFpxxoW8uMYSFqL+HX/+JFTWfL+UTjlgSJqh0Dpjn+3UXh2zviqszEmK0Qaq0+XQFZKQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z84hozFaRJ1MdwPJYDMQ2sL4ZnjlZv3VUIKEwNNnga8vsfrHqOZ
	KBVZgE/whP/TCyk7tCuHmkv6Jvu8wQy4XuBi6pGAi/h6GFYHxoYl4fRvCgMXCuv7fDU=
X-Gm-Gg: AZFdTZeObvS88VUVFAlGCPBO6i64hyulo5hsKCwdejK76ctG3myqZbZbm9sFGRP7HIT
	V23iGkhkjefp+KMPvMV/EEZAeEFIdhZ2J5IOhbz9S69LhTf5sxHbXLbyHwhfIKTLxeI9rnT6OR4
	kkR1wbgmvklAnpNu007V37rLdm4FeKb/DtleQHk86sbHydvUpX1LGcGuXi5/E1kEcaWWNIsmr4b
	tpFOni6UK0gngDY30lDG2Aj66dAwSBlTL6zNa6G5GdOic+D1wC/qXEsEhLr8UWH9DZA/gVpumjg
	rvPEKA/rltvszuunfceKrizYBoM8KZyndNuCOP3EIcj8RBYeA6zkAL9cJULnUBrSrB4AMR+ZxRP
	kLhrPPiOgH7qmBexPILbyhvbPV7ubsVJBMVl8s5iLXiDVlxmoBntU92Q1HgcDho6ZFp8OnWRGwh
	BSLBBuq7f6CVK06ESMbkAQPj3PdpsZf8ILjXcxTUhNrHM3Bs6sph2kwx6xHzbkwdE5UO99oZQjh
	hBogvK2kiqELXqW/VUW9nKke8KhGYfZcyfQOpCCnJihiFVnAG3xFQurwJx2BITWzp9pPHR0Fa8F
	H9rpWj8mVPsKC/TdUYYXbPen01awYEfCitDPMiftne74i+nWm2dvUhMdk5hrm6vI0s+cJSZhGgq
	RhfQB0uJTevRNIelit7raJGQOSNoCUOtcCH0wrjn2s2B1XQTh
X-Received: by 2002:a05:7022:6191:b0:1b2:4da6:bccd with SMTP id a92af1059eb24-1b5fe8c61ccmr7564407c88.34.1796911949805;
        Thu, 10 Dec 2026 06:12:29 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe66a2d8sm18626342c88.7.2026.12.10.06.12.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 06:12:29 -0800 (PST)
Message-ID: <4e99b0c7-6725-4ab0-8785-a06ec939f16b@kernel.dk>
Date: Thu, 10 Dec 2026 07:12:28 -0700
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
Subject: Re: [PATCH] net: qrtr: tun: honor IOCB_NOWAIT on read
To: netdev-bot+sashiko@kernel.org
Cc: mani@kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, willemb@google.com,
 linux-arm-msm@vger.kernel.org, netdev@vger.kernel.org
References: <20261207-nowait-qrtr-v1-1-47f9704c33a2@kernel.dk>
 <179690625141.3148.968764633799709319@kernel.org>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <179690625141.3148.968764633799709319@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/10/26 5:37 AM, netdev-bot+sashiko@kernel.org wrote:
>> diff --git a/net/qrtr/tun.c b/net/qrtr/tun.c
>> index 9726db31fc7ef..b4e3b1f824bd2 100644
>> --- a/net/qrtr/tun.c
>> +++ b/net/qrtr/tun.c
>> @@ -43,6 +43,7 @@ static int qrtr_tun_open(struct inode *inode, struct file *filp)
>>  	tun->ep.xmit = qrtr_tun_send;
>>  
>>  	filp->private_data = tun;
>> +	filp->f_mode |= FMODE_NOWAIT;
> 
> [Severity: Medium]
> 
> FMODE_NOWAIT applies to the whole file, so it covers writes as well as
> reads. Only the read path was changed to honour IOCB_NOWAIT. Can writes
> now block while IOCB_NOWAIT is set?
> 
> qrtr_tun_write_iter() does not check IOCB_NOWAIT and always does a
> GFP_KERNEL allocation:
> 
> net/qrtr/tun.c:qrtr_tun_write_iter() {
>     ...
> 	if (len > KMALLOC_MAX_SIZE)
> 		return -ENOMEM;
> 
> 	kbuf = kzalloc(len, GFP_KERNEL);
> 	if (!kbuf)
> 		return -ENOMEM;
>     ...
> }

No in-kernel path deals with the allocator side for nonblock/nowait.
It is something on my radar to fix for later, but it's way beyond the
scope of this simple fix and would require extensive surgery in many
places to be fool proof on that side. So no it's fine as-is, with the
patch supplied.

-- 
Jens Axboe
