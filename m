Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636048;
	b=TmltiafX64TOkCmqn5GmD0nd3GffXV6b/DGARaQ9Bu7RBFc20Lh3LJCsIYN7LlpBAAYU
	 dNor8HHBq7JdB20+O77ACUQAMuX3UUiLpjfRJgpzPjnKnZnMtFC3ObaPGQ3P/OAl781Mq
	 8G/7GPkg9OYf6Zf69TDs6mYqGWA92aSncIs4Hop3DRvm8wPVbzEzkv9wddh7Y6kDC5C+N
	 R70DZCoqr4UEh+cBjg9+nbdmiWJSXxPWJDcUuq3flYfnPDSEVrCLYSjH86t+3HVBRCcz1
	 NEWnW5NtFNqccN//k88tN4N7wSZbeYw6t4dG6REh0ORgPUCj1a5HJn7s7vWMffAEOkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636048;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 From:To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=+i6Lt/d6S0ICJTlmFPZKv4k2REzPer7o7GXtqBV6TzA=;
	b=PbgQN/KW6vm4Y4Wu2sC/EKIHOuk7i2YXFiW4gDyqvn+wnKQPjHvwf9Ad+zNyd8HbHtfU
	 rmYSiiKRiZLRRbge2iSH/qJ3uA+1OMNeLDoV+U8uB/uecxXIaRVPMrQcvW9RvmNXv3nM6
	 PTSTIx186VOafoMC14/bB717gJFTYGrwes6hjd3l0OoNCQNo9Js/BMqwyxK8T3YLc0j5r
	 WQ40zHPbGhy8vz4fSNrAcigTMbcEeu3fXfwhoKisycUbb5L7Funa8eEUVANP9wre2UY4b
	 7kGFrmNlF3HmZKbYKFxJbTcTv/s2xWLgUHOOkVaZUJx0Zt47ZPgGrOcVVopSaGiMjCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hBQCENc4;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Rn9cffgp;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97E7C60A6F51
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 09:34:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97E7C60A6F51
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hBQCENc4;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Rn9cffgp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796636047;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+i6Lt/d6S0ICJTlmFPZKv4k2REzPer7o7GXtqBV6TzA=;
	b=hBQCENc4bvJ35H90o452fX88btR5S6kQk2CWkxQHfyRoTr6fCECf1USgU/Z17nwnbt8aox
	K/0gahTaSR51XVGzbL+P+U+3MS6+uQjKUwfqtv3cABaEK5KdSQJErIpnP0VYDyylzkw6Hz
	C5NCLrVIhoTS2CVtrTcWbMKTBKIarcA=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-652-rHddM5BQMwCMrTkO3QStYw-1; Mon, 7 Dec 2026 09:34:04 +0000
X-MC-Unique: rHddM5BQMwCMrTkO3QStYw-1
X-Mimecast-MFC-AGG-ID: rHddM5BQMwCMrTkO3QStYw_1796636044
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-49d70f45b22so2365989f8f.2
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 01:34:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796636043; x=1797240843; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+i6Lt/d6S0ICJTlmFPZKv4k2REzPer7o7GXtqBV6TzA=;
        b=Rn9cffgpcRxTmrA8jjAhcPcCfvX/kS93aXxQnpgJOxKCSDWbRknMMQM6zGhXYFssUi
         FZcHYr5wloNyEzxrqq4nYd32wtekjfKfTlkK2K8siKz573d0TueogCnvC9isfKy6oaqZ
         vmWLmrXxJn+GMR1nmk4toH37glSHHH3ykXaDPqin5H/+IvBqHROuZnUHk2Tqu0awNP9Q
         yNleR3SnafWFB+3FyIX//kJ6I5o6RGnJRjOsIR/EAlFhJpCsZXPwqaekNFx7223xjx+v
         XsYJtnd1dVh/PRAaY1gFdq06naLHtzOos28oU8hR/4smZNFeAYy45lOXZ0j4FjWvs3y4
         ivMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796636043; x=1797240843;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+i6Lt/d6S0ICJTlmFPZKv4k2REzPer7o7GXtqBV6TzA=;
        b=POc3tOPGcFZSYVSXdzQ5KiA8u2jc9tzY0Jgt3fmI7GJ49/xRIXNRz4AarBmb7HNqPI
         Qw5VP6F3hs5n/Vn8CvOQo6bSBJnya1jrI1NUhFIBkhUVwo8ftNgEMfXwpm0Tt/ZdkixP
         8jrKL1UeuUvYg7Kat1gD6VzhofxFjJG5GuFyXuOjklJZFbf8aZk28REhQdeQPSAU0OVZ
         uuDWEgkjFKDbWCv1RO10SMmLXp3cJPdCnOYqWZV/kzBPFrdcHJLxGGdW8ZLI/nqyG34x
         VKkEcYkxMY4qYdDXOt9Av6uOamsas7hoKH4oQnCkU8mUsFxRHxClWpV0AH+b49gyN9Wi
         +zdA==
X-Forwarded-Encrypted: i=1; AL+hErGwkRBkh1ZCuQTEALTdo9rL8P94l64P3MXFMMyPVHjSBsu69rI0r3PCSHRjxLi11xRhKb8411Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJZSFtGAb545PtivxCkmQm/CHRMSGfXJ9wCmixHlH2Hry2S511
	Ri6Eg2748GlS1iB0xCQjcluLaxqLvU3X0YmCPT6hPnaQCPdI+jQHhzWJj+6NKmwi68yBxBy7vK3
	bnqZY+1nWU2BMIrFL7SQzBKovfyOKLO3dn3NE5nuN8kMx/4NhtIw/AYoh+w==
X-Gm-Gg: AZFdTZfThKu1/fSKLh9DOhxL0+7EReXnZMj3VLqJyVCJ+EeVV8WlUh/2cLBGjViPDrG
	LMchxEaTP+bWSnj6Et6orlwGcY0tmz8g086OD1esdwoDxabmITi0VluF6q/egA+2ozhBs29A4hr
	d2+nVLLUfm/PobpbulO6odahgYoVxoM5fpxrhpPJqcFy8Fa5wlemRl1SKEkQ5U0GFezsstYsUY7
	KTERQNP5TwQuD+MMV8LLbKjYio9Sw1OReth+4qR50yHQhJ7Si6ryinFiiPxC+jkJWA3kec+0mKX
	hC14Z/KVQwBZGHC+ugqPYeHyYOE5xks0dCYJsc+EvksyCIs5i1/vARdM0SM5yJMhlHFNRyPLc/A
	v0ppyFjayWsLA4jGcqDA4A/iNuzSv4RR15jl7rsAslcH7mwMb7dfttqN9M1JbeGsXDkRkOP8nym
	it+vnaqipWRczBDNvZEvs2/FP+NhrWCvL4Fa2G5Da2Mrw=
X-Received: by 2002:a05:6000:470c:b0:4b7:66fb:b092 with SMTP id ffacd0b85a97d-4d1ec16d4damr19399031f8f.48.1796636043583;
        Mon, 07 Dec 2026 01:34:03 -0800 (PST)
X-Received: by 2002:a05:6000:470c:b0:4b7:66fb:b092 with SMTP id ffacd0b85a97d-4d1ec16d4damr19398976f8f.48.1796636043143;
        Mon, 07 Dec 2026 01:34:03 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8e3fsm23843142f8f.42.2026.12.07.01.34.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 01:34:02 -0800 (PST)
Message-ID: <97be4cf3-edad-4028-983e-e7fc2054e780@redhat.com>
Date: Mon, 7 Dec 2026 10:34:01 +0100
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
Subject: Re: [Linux Kernel Bug] INFO: task hung in ops_undo_list
From: Paolo Abeni <pabeni@redhat.com>
To: Jiaming Zhang <r772577952@gmail.com>, Jakub Kicinski <kuba@kernel.org>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Willem de Bruijn <willemb@google.com>, netdev@vger.kernel.org
Cc: Simon Horman <horms@kernel.org>, Kuniyuki Iwashima <kuniyu@google.com>,
 linux-kernel@vger.kernel.org
References: <CANypQFb9VpwKA2ipZ32fddoehVvn5fBKqMYGOwXPjNQ7j3N_RA@mail.gmail.com>
 <fac2f4e5-e00f-4d71-9588-a34760ca6021@redhat.com>
Content-Language: en-US
In-Reply-To: <fac2f4e5-e00f-4d71-9588-a34760ca6021@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/7/26 10:32, Paolo Abeni wrote:
>> b/drivers/net/netdevsim/netdevsim.h
>> index fd5599cd3bb9..550681106290 100644
>> --- a/drivers/net/netdevsim/netdevsim.h
>> +++ b/drivers/net/netdevsim/netdevsim.h
>> @@ -474,6 +474,8 @@ int nsim_setup_tc(struct net_device *dev, enum
>> tc_setup_type type,
>>     void *type_data);
>>
>>   #define NSIM_BUS_DEV_MAX_VFS 4
>> +#define NSIM_BUS_DEV_MAX_PORTS 256
>> +#define NSIM_BUS_DEV_MAX_QUEUES 4096
>>   struct nsim_bus_dev {
>>    struct device dev;
>>    struct list_head list;
> Please send a formal patch for this, after reading carefully the process
> documentation.
Whoops, I've seen your patch after processing this message...

/P
