Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797666945;
	b=bE3U+SOYY69zaKfT9FSiQTmsJhmVEHs+NdlkYDRrv/YjTg0hRw9a9vjVR61kf5dGOer1
	 Of0qDH8oeX2T5FoMCK6fnBaz8FuUVJs4RagQHlozlRqhEzR0Icakqi98ylVYhaSy1Xt/a
	 paJnsoD0bCDU+b+S6XrPnX4gNva6inssMX+ySe5rUKsHRvUFgTcsnVBMGWKb6aioFOA3h
	 SrLet18jqY2WrEB16XTs+IR4ooz98LNWdLcr5ysQjMuJ7/iLZ4nEQmeBWesx2YGyPwYu/
	 Ik13DP/mR8Xe5n/hfF+yGDBRQaI7XWDpA+uxOzk0geqBYxV/irFaxHkkYvUCRiCceLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797666945;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=A/+JlpUlVlzpQldC9PzA3tG8RsArD1VKuSHIu2XlYeA=;
	b=pt0CweYIVSo6qczolWQ9q5CKtouec16bvLWaHXHu6AeKI0LxnkI1LEQ9q2TmGXaeYtyQ
	 2bjc80QwucLi97PY3vFuDNXv4xc6DQgP9yf8dhtX5jyR70rK2Csnq03+l/8qfpCJ8j32A
	 mXlwgpwLAdlC3ttxenneuMiv3GtoA+QivWIF1LxhjgCbRZR+LLyznUQ3O2j5rBerEjLHx
	 QcU9elrLlQe08G/WKn8R0SCXQp8zFFG7FjWZHRdafHgoWmVlFj+Liqxui4+/M1XkZM91Z
	 dEscXhI3+e3Ki72hqk4F3pfGmn3Wx1Xlt0eXmI37t5j9IUUaHpaZjJaHjpdJV+zjQng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GowEWxMh;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=dgad8Zi1;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88DFA606A32F
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 07:55:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88DFA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GowEWxMh;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=dgad8Zi1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797666943;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=A/+JlpUlVlzpQldC9PzA3tG8RsArD1VKuSHIu2XlYeA=;
	b=GowEWxMhtNofeiJNlSgXxzS1DCETT6ru4LAFXx7BBzZrWbBwC5C5No/5nAcZJSm1EB/SpP
	vQb0/B/DE+OvwMr+i9a/JYhA8LohqNY0WDaPhNfBnS6UAz6uASaIJ7Xbjk3qxeDJVyh9t4
	VPSF4JPBplQTKldu491040cSg1nUYdQ=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-350-4fuYOOaLP9ekoob8PUQPDw-1; Sat, 19 Dec 2026 07:55:41 +0000
X-MC-Unique: 4fuYOOaLP9ekoob8PUQPDw-1
X-Mimecast-MFC-AGG-ID: 4fuYOOaLP9ekoob8PUQPDw_1797666940
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4dddb4066baso935957f8f.0
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 23:55:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797666940; x=1798271740; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A/+JlpUlVlzpQldC9PzA3tG8RsArD1VKuSHIu2XlYeA=;
        b=dgad8Zi1a0xhI4/knM99WTYpuTtMrCndzSSg0RjxUpiBVJno3GMQZB3ByvuPznQbWy
         /eM/+aKHeQnSB/X9d06nL+9rZ4IwBPKLQFmjlIwOUuV9HVlPHe3SPrGJ96iEmCWJz/v3
         ig1lHI+EqEKN62HIU53ItL3FtL8GUJS3Em4loB0MIdQj/3rrPDWSD0sFtOAY8+DAWZtW
         YyQsCo7gliRDubhc9Q6QOrUvnIA03DB2X0OntsycSld8a6YEkTNX4HHrrBLXRZ4Ie7Uo
         XWcU82klQViAp5P8j0GhJNk1ble9cQBuTv5atLuBSCtGw/MYJXYpUiwomFdY0T6qcOWx
         3Lsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797666940; x=1798271740;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A/+JlpUlVlzpQldC9PzA3tG8RsArD1VKuSHIu2XlYeA=;
        b=ytOGRMyXJc7Q3c6KkeRYirtA/5LhqJ1OiNZ5D9C4iyeitiEETUPAJeXsZgxSVYNcgK
         e9l8EjnZuN2bX/vl88m39TvOEdNNrGUQlLwQmD5gQah/RtNyniOy7SDvhnG1PrI0/4yS
         IGs2BWNXpMi33X7jN4NNIyyCZypZQiBgo5kGiuYaKMhJqc+IgCJ4Bxh3SF584pIVLriC
         IvetzgWFQHEWz5cZPHcWrDhibtAT08ifBgKvQf3TdgGpSUMQ2jNFmuvKFImbdWmnNLPQ
         sFmeI+mcNLPzUkG1B7QEGZqWwiKT2PRenplvvbrT7VUlZUfGfXU8SNx9++2ArxsxwLL9
         5o3A==
X-Forwarded-Encrypted: i=1; AL+hErGiCxwxGfuvWvaQKAq/m28VjrFBkAp8b2AIqJfy7wXwnx6AnwStIXzsD5oNq57pdFRo1iUrzT0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEjV+s7Sje5bxZbPkeVHwMheHT2l7TPYX7jmzzJMd9/8pU/2CFl
	citZ4HL5IVZZsk99f0aXoHLXGS7buLji821R7rnu6GbdTgYFH09Z/sdqeQsa4+oylmVrryghj3a
	t71TrMs2QV2To03pDNX8/zgzwJSoYzM4yLzUxvLDcdmE3ZWpw73fXPo4VDg==
X-Gm-Gg: AZFdTZfM72tu1kOCaQyEAm9WnQb7+04do5kv2oQzNik4Nk0ZOFGliuGIeH1+FR4N82I
	vrKJqbQSLLE2i2cHvMW1mhvEoBy+7B5QIfGps5LDGg+LMc2oUHGF6WqOSUSDi3cSWjimBZnXk3J
	27uGndm6BGSqSKu79nLFQnEmaAJUtCxCmxUS9sopg2eyoCUN+jn1Ulsx4VMQ2PN9ltfFA/KJu8V
	2nGWO/v+FZlJBuduId7AEP5mXPs10QSDD1tIikqvOBSAsXFWF+89v/f3ZdkiEGC92F7mRvStahb
	q72apwJTvLYM2AW0tyaE1zyy5q2mkYyzLGg7tYvbNUbpKiIaLkKHkXHr7Xx42/9TZ5HHRiWFiO7
	8iu7uknAtYCJR0jEEQrmiAIVhpMvGJ/Z7ODBdzOPymm3lIke+KBFY43Qm0Hatv3Q9GrVaHlGKzC
	qLU0JpVrLB8fx2dK6b1JIpZ5CyPGX5v7t4j18oDK59D0WTl5RDb3HjXsU=
X-Received: by 2002:a05:600c:4e91:b0:4bb:9457:3c93 with SMTP id 5b1f17b1804b1-4bdb24eee71mr13064555e9.2.1797666940331;
        Fri, 18 Dec 2026 23:55:40 -0800 (PST)
X-Received: by 2002:a05:600c:4e91:b0:4bb:9457:3c93 with SMTP id 5b1f17b1804b1-4bdb24eee71mr13064395e9.2.1797666939976;
        Fri, 18 Dec 2026 23:55:39 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm50173885e9.13.2026.12.18.23.55.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 23:55:39 -0800 (PST)
Message-ID: <f652ab64-c4e4-4475-b1e5-cf9488308c5a@redhat.com>
Date: Sat, 19 Dec 2026 08:55:38 +0100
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
Subject: Re: [PATCH net-next v2 7/7] eth: bnxt_en: restart Rx queues when
 their IRQ moves to another NUMA node
To: Jakub Kicinski <kuba@kernel.org>
Cc: davem@davemloft.net, michael.chan@broadcom.com, netdev@vger.kernel.org,
 edumazet@google.com, andrew+netdev@lunn.ch, horms@kernel.org,
 pavan.chebbi@broadcom.com, bjorn@kernel.org, joe@dama.to
References: <20261120035214.369158-1-kuba@kernel.org>
 <20261120035214.369158-8-kuba@kernel.org>
 <3071ab77-670d-46d1-aa5b-f01274b5f7cf@redhat.com>
 <20261216160952.67f30cde@kernel.org>
 <4109a1a1-df55-4d9c-9d59-264c9243d9eb@redhat.com>
 <20261217162156.56ecc402@kernel.org>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261217162156.56ecc402@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/18/26 01:21, Jakub Kicinski wrote:
> On Thu, 17 Dec 2026 09:50:13 +0100 Paolo Abeni wrote:
>>>> On top of that, some systems (many?) have irqbalanced enabled by default,
>>>> and that will move around NIC irqs routinely (!!!). I'm wondering if it
>>>> make sense some flag private flag to make this behavior optional?
>>>
>>> irqbalanced still touches networking interrupts? I thought (tho no
>>> idea where I got that from) that after decades of step 1 of networking
>>> optimization guides being "disable irqbalance" they got their act
>>> together?
>>
>> AFAIK yes. Also I think it's not the only case touched here. My
>> understanding is that restarting the queue should increase chances of
>> dropping packets when moving IRQs around. Some users may want to keep
>> such drops to the minimum at the expense of performances after the
>> move (RT/zero drop use-cases).
> 
> RT/zero drop use cases which move a queue to a different _NUMA node_
> while the traffic is flowing? I'd assume such use cases are carefully
> isolated and pinned.
> 
> TBH I had the same feeling as you when Broadcom folks added the
> TPH-triggered restart. It's been a few years and nobody has complained.
> 
> I'd weakly prefer to defer adding uAPI to control the behavior until
> someone actually asks for it. If we do add this uAPI I'd less weakly
> prefer for the default to be to restart, because I think tossing IRQs
> around is silly, and we should choose defaults for reasonable users.

I agree to defer the uAPI, i.e. no blocker from me on this series.

/P
