Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808998;
	b=zlVzcKDfWV+Mvf4kgzp951QnHR5MCTEP2DJAInoGYsJoNk60+g9pP7DZxnSbDw1brETI
	 Qllx3HkMJ39g4X802utnWIAWBQm6vYmmSzR0DvJG/pM+FnuzXnBX4AH7mgKbDAfYghTvN
	 Oe8Ygjqj9vmMysjt3LCQCcU3ZVyO81jXm0AlUhOmmX73PC5YhiGd1gQISXuxOA++WVkMp
	 xOGr3yClmVqG4T/IUYvo5ItGXqq5hrkXkVHc8tL3WHg4qy5lKEB90Kzg2cuQMqfPmA/sB
	 d4wrIyCwH2/ak9tdWcdTtm4p/eslwgJbUSDkzuSB4VNAmNsqzkC6kqkReQcRx+j1Bgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808998;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Beds2/pC3rNSr7evwZHSl6Fhziv/Fd6V0xERRkOYCqI=;
	b=gXe79NQwZTdYi8cLatLN9hTHaYjnbTdOZ+f6u2OSGDS4qVwxvc5Yv7ewN2e2Ufwn51l3
	 XxYbsCRlhdg5pkTqOyTq/7a2eiLnZ0OHve2aZrkCjsYCVZzxoqUdGP2CYmJM5MYy9u9EJ
	 jqB1Evi4+awUC2wg8GNDzqbiXqwWPA/CbYJi+JAS88i043nNAHCyMXpLNIq7PJ7Rph/nK
	 ok83qwp+yrEfPnSwCXGCOU3cATx9J57cSIiwTyquqjMRbeyoMH/GcVQjKCksgL/J5Y23C
	 fC2+Pg/ieHNhHSKWpcjGKUk8BO5v3ILu0N5bgBaH1ly50oyfdsVqvsedXtYYCjoLwbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=icJZgCUr;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=GRhV7pap;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 215E2606A32F
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 09:36:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 215E2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=icJZgCUr;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=GRhV7pap
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796808997;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Beds2/pC3rNSr7evwZHSl6Fhziv/Fd6V0xERRkOYCqI=;
	b=icJZgCUr9/48wdadT9zNYNPJAcMALUEBwkZrDxFmr+67+SCpYeXJYqChbcqpk942jHoppf
	RVoOwpin+/N5FgNNP8awBeTmS6IROh99JLGPGy4htmtjHY1ijKSQ/zGGPmF7Nh3UWa8KgW
	QH0dWzou/24NxJvIGOXSWtU5g4yE0NU=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-612-tS-64p4rMWOUYpfX4pIaEg-1; Wed, 9 Dec 2026 09:36:35 +0000
X-MC-Unique: tS-64p4rMWOUYpfX4pIaEg-1
X-Mimecast-MFC-AGG-ID: tS-64p4rMWOUYpfX4pIaEg_1796808994
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4b9fde3044dso3437825e9.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 01:36:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796808994; x=1797413794; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Beds2/pC3rNSr7evwZHSl6Fhziv/Fd6V0xERRkOYCqI=;
        b=GRhV7papdbw8aPxIGaZ6zwy3H2YQxMzYHeeKpe8HihTsK/j0fv0cCSE1UUWkkuknj9
         vRSlytgerbhYACHGTiRPwHgBkH2eesK0nAZYWmv6SyvX+hMwkQpAkpmrI0qSFNDTTrB0
         tL4wezS0ZvVBo9tnmmWC6/jkg1TV2oxq3Isy7Qf2vR8fos9xdAZl5uZ4xq1mI0GIyQSm
         qoee6YtUhtBhmlUQoNnpFgxv1Fq3Pgnmdw7uOu/xg1QoQBBhWCxYW8dYegv4pXCJecxb
         IPX18qvmmY031pW9PjT40ACwHtjavW71EDo4L6P0Xtvll+aFkQlsY/Sgs5kJjHXD/fgQ
         dJOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796808994; x=1797413794;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Beds2/pC3rNSr7evwZHSl6Fhziv/Fd6V0xERRkOYCqI=;
        b=XVw9oA4KBZdJAU6BPDA7ARclILA6IPUN+E+Mz8rHoDoBmqJNCuWMsWaaL0SDgHDSLN
         JxDDf1yhynp655WJJ29s2geHVqHcqEuhXsdQZbRyWqoi8+XtiaXX4y+gKhhpLeURGCfL
         3TicQauOwTpK7mL0BBFavf10eRtfasU4Qm8G1HlQUXQeiAlS3T7jQocCF4S1anXbYS7K
         virDSZK1czTYwOmVLk0mQWG+EwwJQmFrmspIndG0E7hFF34g+0Oikb77kw7xuPg+WnsL
         UOYjE8SNn7A7wLonundK1UaIx+hONtNpMDDOz3fblek71k39TQQp9WUxlMNxVXFqbqej
         510w==
X-Forwarded-Encrypted: i=1; AL+hErHPK8da12tSl+OJPyslMfIsQM833tVf1pPTTDdZMipHJHuUoscf/hBqz03JpSQuMeEjxO8f3eA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8DDPEK/MMgQyY/NfHlUyG+IYF9KpurL5i9MbxfE1hjZphzXf93
	6bLVnY1nMzw74uOPWzaMm6nqoEYde6LcwbpRH2D9GKgiUS4SZnEI6pyWHXTbNTz+lTsFA57i4rt
	xu5A9PxbZrdceNDG6W4h9iR8rC5/WZlkFnE8kF/QPDikz/plE3IwbS9kv+A==
X-Gm-Gg: AZFdTZf6xPva31ozjqxIwqNSv1jG9Z8ZAnUJKh9sNAFJQKPG8EJSIAzlxJjN+ahZVO5
	vrIVvbgfyqm/SvQe+rZWaIlHFnNpJAklfCBoe2NITbg+l7jp/PKepj7k9L/JtF6UwtWB8j4CQI6
	GhEhLsAD5Nxatl7FFT70CoWgsyqjrmbTxTngTFHWd8PtDSbDuEnj3ttPMZxjBB2rfvhWHUt295v
	xp9LROCCHk7jSoBURaOR99E8MXe7daKOUuiXNbH4iOUu91+GnQJQZ3/ZQkxUuICAdTm7imy6W8P
	VYav/a3uMq7rJhsNBw0Lo8q9kqFvE4ETzQESELhXj1jb1PANEc3FVz7na1lO206E2wx6axlBjJx
	GyOV+Ahoa98gLDmteNbS4Kt1Cxr7v8VJ9Fc78SpAtzYZKOfWQLxD0uktv7oSsCJmAXXoJD2reuQ
	Lt3RpZRJq7CLrkGr20lCSZGBQ5NF5NmosUf4GuKfJiLC8=
X-Received: by 2002:a05:600c:8b6b:b0:4bc:aa2:3088 with SMTP id 5b1f17b1804b1-4bc0ecc4d49mr43628865e9.3.1796808994307;
        Wed, 09 Dec 2026 01:36:34 -0800 (PST)
X-Received: by 2002:a05:600c:8b6b:b0:4bc:aa2:3088 with SMTP id 5b1f17b1804b1-4bc0ecc4d49mr43628405e9.3.1796808993808;
        Wed, 09 Dec 2026 01:36:33 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0f1e9e8bsm28812815e9.4.2026.12.09.01.36.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 01:36:33 -0800 (PST)
Message-ID: <65633436-fadc-460b-aaac-eeda7b8e653e@redhat.com>
Date: Wed, 9 Dec 2026 10:36:32 +0100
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
Subject: Re: [PATCH net-next v3 1/5] lisp: add LISP (Locator/ID Separation
 Protocol)
To: Vincent Jardin <vjardin@free.fr>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Donald Hunter <donald.hunter@gmail.com>,
 Nicolas Dichtel <nicolas.dichtel@6wind.com>, Simon Horman
 <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Shuah Khan <shuah@kernel.org>
Cc: linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
 =?UTF-8?Q?Asbj=C3=B8rn_Sloth_T=C3=B8nnesen?= <ast@fiberby.net>,
 Danielle Ratson <danieller@nvidia.com>, Willem de Bruijn <willemb@google.com>
References: <20261202-for-upstream-lisp-v1-v3-0-5106ead913fd@free.fr>
 <20261202-for-upstream-lisp-v1-v3-1-5106ead913fd@free.fr>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261202-for-upstream-lisp-v1-v3-1-5106ead913fd@free.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/2/26 15:16, Vincent Jardin wrote:
> +struct lisp_dev;
> +
> +/* The UDP sockets of an l3mdev, shared by the devices that use it. */
> +struct lisp_sock {
> +	struct sock		*sk4;
> +	struct sock		*sk6;
> +	struct lisp_dev __rcu	*md_dev;
> +	struct list_head	list;
> +	struct rcu_head		rcu;
> +	int			refcnt;
> +	struct hlist_head	iid_list[LISP_IID_HASH_SIZE];

I forgot to mention: 1024 buckets will yield to a quite significant
default size and could still be quite little for large deployments
Have you considered using rhash tables?

/P
