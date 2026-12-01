Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796112876;
	b=5Xocp3yEUMC2+FXyVy15WsIZiW/IoP+//EeE3O0JgEyWev0cvCLrASEL4f1CiO8CMCsT
	 tvTcByS6/zPkWFAbzCdiGXk3V4sZ8PvhLn3M31GyuAGb1NFNZXktbSbG7pfMPqBbfOFYK
	 KeaERSXcp/IloCPY4WyHet2ITL7xw5tId5T12PBlr0SOfkfLGHKIn7mcbgQnooPELdp69
	 Av+tFalR5xXXl3AhcwhsYKvqm1iMZXPeNqF4/Fu+/y7XG1ED+8Pr45wOAnalNtZ1JlBpK
	 2F2mFNXgYh+y88IlUTdECCreJg+Mqma2f4QCm8Tyw1WEk9lsaLAxp9QGj3EOOs8GaqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796112876;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=6ayRkie+WlyXZG0d1t7Y14dTAe097YbuHOonOWh7Lzg=;
	b=ap3HLqTMUPL4nCQtllrAIzIdAeNhYRyj/tN/VQuKd5I943P5XubAJ6prFcAIIgEcC5u9
	 SRJTMQwGXL7kjNthyfiTRAxc2W0ropQ2oAuroSmYmoRYopYnrZHvlpjzMfytMXsc5t1KJ
	 etUuUnAdCyAKXAiR8HVbISf285emjoxuT/2c/NPjesWx2ld6LBT3OX1OkFFQbBGwZRfFI
	 Fs/TI6gltS3SSuY4XnyvFoE0OjWz/MGeAZNuBeNJWIOxFXcwXDBJUvFAIcUl/cwFNJGkP
	 DJ0dYOA0dRrto6cqbQNWmmThcmovi1CQh8AvaaQ5FWocWJMWWwl6I7/mHYnk2R5BNnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Vzr2i1Pl;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=aHxwc7Rj;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F84F606A320
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 08:14:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F84F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Vzr2i1Pl;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=aHxwc7Rj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796112873;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=6ayRkie+WlyXZG0d1t7Y14dTAe097YbuHOonOWh7Lzg=;
	b=Vzr2i1Pl73M3/fqLaag8QiGOgrB6wjw5Ev6UQcB2BjtBCEUvd6qN3Pecd7Y0spZzTSXhxP
	WiPxWDy8IwQi5XxNVQjrC0865hmBkSLg2VfefoIfgy6m6WWuapP+kQVlbiEDplemxPs+Uv
	n6MBH8OJtr4Wdz/SOS1V5aBSQLZZoT8=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-332-PJu4h32ZOWGBxIUo4Fth-w-1; Tue, 1 Dec 2026 08:14:31 +0000
X-MC-Unique: PJu4h32ZOWGBxIUo4Fth-w-1
X-Mimecast-MFC-AGG-ID: PJu4h32ZOWGBxIUo4Fth-w_1796112870
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4a204f135ffso59104215e9.1
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 00:14:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796112870; x=1796717670; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6ayRkie+WlyXZG0d1t7Y14dTAe097YbuHOonOWh7Lzg=;
        b=aHxwc7RjvobPYem8+oXhREHFxsDkq5zlF5T1IGeto7P0XcrDAaZ+D15DH2Q7i/h0r/
         8vhRA7Oli2ykFTDi1d5ZZI1PY4n2vc2q5uK7IJtKqaFBRj8F5FcLgb0aKu3SkM04OzNm
         VzRkhaLuPabSTSc515eblqY1eVUtrAvb5T+mZRqtkJDxot7ssXpkjYwiI5ccLum/4/r0
         irKDQTQZAYCEtfPR2783prhkI26Y7ID1IToAJTHh5PCBFp7fTBBvQ1WxuZRxDW4BLwc0
         Z+zs3CTmzC171Nk4rQDCzQIr9I/YyL+P3yh/+KbF4LMlRHcCZJBi7rMa0GK+sxidJH9o
         PNtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796112870; x=1796717670;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6ayRkie+WlyXZG0d1t7Y14dTAe097YbuHOonOWh7Lzg=;
        b=guj6PuGtkKERr55JFRza6YBxsf3gNQ06Jktz0LkzsUA2pnNOLQikJUcn9msA44gJOO
         nVkXPBBp3S4vwI6TVYZXPEJNf3OeHPWWGVmpH52MzGtD18YbqDyiuJJjN1qUJcu338Pd
         4gNNHn1iiSvBB/GkwEyUzDU7jltUCbY6dH3TrMdA5PgxNw6MTce35dPNMGx2tCXtItR+
         of8t1SqPh10ARobcQcJBaXXkzRL8pP782smydpfwvI1JI4o4/PY5Yhiyn8A09b0xarEc
         TmZYwJJta7ri4M+VuXYOhxGWyA649qqfKDYOrAZ/A/Fr+ExVZj+lOxuoJGDbHAx2v/yG
         XHMQ==
X-Forwarded-Encrypted: i=1; AL+hErEN+sLsmKzHBPCk0bcg9pYVUYMTA3RYUYGS9dJbGVFnFZJWsk5q/rEG67LadS2fugSzeDtiPag=@vger.kernel.org
X-Gm-Message-State: APuU4Z9rmCgNvsM1dqMSGVwjbO6GPqwLGCEtlMrm75po6f+2w1ymhidy
	Qnkb4lsD5LcJM6gPOD/vwoZPxiDrVkHBBUh637CSyCRbWU6d27VeowLnX76/XkJSzz3KirR/kL7
	jNBU6rHSuliCEWXdFYvvQuKzJ7/fEDY8TS8tC0mhiWCtdLauG7iP/L6o7Ow==
X-Gm-Gg: AZFdTZf0ompNpwlBKkwyNjQqqIQ3UsQ7VTZ3nDAk0QzFd3OZcl3693+JVjCL38s330T
	k/fOTCXrnxmkFBF8XcVj3ZpyX9G51RBfURSDsTEr7yhT3H0ryrAAT6GDF7JuRN7tlD32iRup1V0
	dAy5LyCy+UFMerGFr5MuxFxlgEjRGUQDbTc5JNJhZyQhsZDPjw4wT/Zh+2ea99VmZ+CVPFHRGyb
	UAI80DDZucqcgCSNM67Qyjx5zSUwqL8zbM8OmQ5h1y7ENJ0xqqZ15T0v7C7l7ALfd9lKJg+WsBY
	mllAAQ0vN1mmMclFB9muq7hvF4IXaw0Kwrmc318n5SzagnOaUO6mZYReCsRNT+qTJsab68nznF3
	SrimqhtoE0ARKFpjntSAE1Fyqfe4qVH6//2CKgnaV9ZpVjw==
X-Received: by 2002:a05:600c:4f16:b0:4a2:47:b79c with SMTP id 5b1f17b1804b1-4bb8882a66emr792015775e9.32.1796112870167;
        Tue, 01 Dec 2026 00:14:30 -0800 (PST)
X-Received: by 2002:a05:600c:4f16:b0:4a2:47:b79c with SMTP id 5b1f17b1804b1-4bb8882a66emr792015445e9.32.1796112869798;
        Tue, 01 Dec 2026 00:14:29 -0800 (PST)
Received: from [192.168.2.75] ([46.175.183.46])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c340df4sm78968187f8f.55.2026.12.01.00.14.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 00:14:28 -0800 (PST)
Message-ID: <dd939f44-181f-4e68-abb9-271c88bb1b47@redhat.com>
Date: Tue, 1 Dec 2026 09:14:26 +0100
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
Subject: Re: [PATCH net] dpll: send the device delete notification on the last
 unregistration
To: Ivan Vecera <ivecera@redhat.com>, netdev@vger.kernel.org
Cc: Vadim Fedorenko <vadim.fedorenko@linux.dev>,
 Arkadiusz Kubalewski <arkadiusz.kubalewski@intel.com>,
 Jiri Pirko <jiri@resnulli.us>, "David S. Miller" <davem@davemloft.net>,
 Milena Olech <milena.olech@intel.com>,
 Michal Michalik <michal.michalik@intel.com>,
 Saeed Mahameed <saeedm@nvidia.com>, Tariq Toukan <tariqt@nvidia.com>
References: <20261125170234.294969-1-ivecera@redhat.com>
Content-Language: en-US
From: Petr Oros <poros@redhat.com>
In-Reply-To: <20261125170234.294969-1-ivecera@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 11/25/26 6:02 PM, Ivan Vecera wrote:
> A DPLL device can be registered more than once. mlx5 does this when
> several functions of one NIC share a device. dpll_device_register()
> sends the create notification only on the first registration, but
> dpll_device_unregister() sends the delete notification on every
> unregistration. Removing one function then tells userspace that the
> device is gone while it is still registered and still listed by
> device-get.
> 
> Send the delete notification only when the last registration goes
> away. Send it before that registration is removed, so the message can
> still be filled.
> 
> Fixes: 9d71b54b65b1 ("dpll: netlink: Add DPLL framework base functions")
> Signed-off-by: Ivan Vecera <ivecera@redhat.com>
> ---
>   drivers/dpll/dpll_core.c | 4 +++-
>   1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/dpll/dpll_core.c b/drivers/dpll/dpll_core.c
> index 277692d12d3d1e..c32e59f3e25afa 100644
> --- a/drivers/dpll/dpll_core.c
> +++ b/drivers/dpll/dpll_core.c
> @@ -534,12 +534,14 @@ void dpll_device_unregister(struct dpll_device *dpll,
>   
>   	mutex_lock(&dpll_lock);
>   	ASSERT_DPLL_REGISTERED(dpll);
> -	dpll_device_delete_ntf(dpll);
>   	reg = dpll_device_registration_find(dpll, ops, priv);
>   	if (WARN_ON(!reg)) {
>   		mutex_unlock(&dpll_lock);
>   		return;
>   	}
> +	/* The device goes away with its last registration */
> +	if (list_is_singular(&dpll->registration_list))
> +		dpll_device_delete_ntf(dpll);
>   	list_del(&reg->list);
>   	__dpll_device_put(dpll, &reg->tracker);
>   	kfree(reg);
> 
> base-commit: 7ed616970b652ae76d99a01b468588e491021648


Reviewed-by: Petr Oros <poros@redhat.com>
