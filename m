Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797949541;
	b=mflYGkCpAQXnqFdQoJWnRc+poMHoIWxApqBovmDtgjCpayUvwNHqAW8uMNP5qsXxQJGp
	 joAxF+lyJM74IuccW0MAP1OMwCokzaD4EDm012r7ssEJnKTXnLIneknJetm1rgWQKXwXs
	 5S8M4t4po9kg0Hw9v5X3VJIoxbtXaf2Um8PsoNZQ9sXyWLYMN2oi9fszH9+KKWHksjjwJ
	 euki0Sa8Kz+nNcsmpCSh6r2mdUznwoxxvkwY0tflPRIH59TDFbyS58WP1GYHLs9vDw5GL
	 9/8vp8jm9l287xEVD/zuM/4gnB5JGdDj/Wrk6Vn+lfJ00uPOPrlDKTOP+TCIbr/symw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797949541;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=VzbUoBUAt0Qah2EPxLp0BYVNPF8mMh2HGtQEHUKBfPg=;
	b=dxmcKlGY6BkoZPkn34GrvrUZDmgxJflCpTf4ubk9LyyKL5aaLx8e4MoRN9UBx/sDVEcN
	 AsbQhIhjsUkrQKY9eFeSuaF+v+lEgx0ZNcdb4nrQ0S0bKWriXszdC6QURaf/DGPOpIZLv
	 aGQhb+7xhrnSNyPEd4PXKKBJ4PZmaMulQryCRkUpAAygZmjI1U2CQUkTGbmrDbgOeWmaG
	 tpafthnUCOL7BZhErg6x25tLM2YL96x2UMILp9YO39DvsZADO2N7T9VUmq+zWmj7JbF5q
	 DaL9eB3oQfjZL5DMNSUklnWejtoEjqwjgwMq4Lb/3WA58S2WWDOTE9QgDnzvY3GAcPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JRQz4M58;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=JArDAAF4;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 810A2606A33B
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 14:25:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 810A2606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JRQz4M58;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=JArDAAF4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797949539;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=VzbUoBUAt0Qah2EPxLp0BYVNPF8mMh2HGtQEHUKBfPg=;
	b=JRQz4M585StF+0S93uD4JkAIkHl5+3XAKJm6h6nWB50HUfQy4ksWYxAlx/os/FNsqAmFQU
	eu9r2lG0I+gMGtMO7vebYpmOKHg7xqWHel8+E2mdwwHObOkdBA+V42G1hTBya8XrYvPVy2
	4DBMfrGTA5Y9W35eUaOXTM53JpKPfhw=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-435-iT4Kb_--OTGfsppsWH5WSw-1; Tue, 22 Dec 2026 14:25:35 +0000
X-MC-Unique: iT4Kb_--OTGfsppsWH5WSw-1
X-Mimecast-MFC-AGG-ID: iT4Kb_--OTGfsppsWH5WSw_1797949535
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4f1378d7ad7so269098f8f.2
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 06:25:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797949534; x=1798554334; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VzbUoBUAt0Qah2EPxLp0BYVNPF8mMh2HGtQEHUKBfPg=;
        b=JArDAAF4DxDADzh78PYgEbo3DzuMwO6opUBsrez2MOZUneK4WGCON6YvxqBfwE3Pbq
         mYdABEwCriDHB7SYt/2KNB8vA482LOxERahxHCAOadw9DWb1efvgC6nnlS8u5hr0Up3l
         F9mgk3k04HPndU/aUeQmPxWrn9rmgRPha64c2YKxv4Ec5LoE2hv0/xaSu6UslaEvkT7w
         jbR9ZkhcLAB/UDSK/Kq+G3WJ2WGyZ0m5+YMSeFwWGn8f34ogwNtfTO7smWLS+OUM/Bgq
         Oc0rTI5Qx97YUYwxdU2V+5UOVuvTYmpLWLhoXFv/Qr1qrZpPC/uaH3HIHsZXBwWH+G7M
         G5Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797949534; x=1798554334;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VzbUoBUAt0Qah2EPxLp0BYVNPF8mMh2HGtQEHUKBfPg=;
        b=IKZPwVomy36+vvo9CBFyxpylAjjy4jLdMgmRfw2H3wGWUeIpP+1Q9DK7KqPfaStGYg
         iY1a6RXa5B3arpj1WJ6gsxP9B4DsyXtTDzKYncXAKs7Q5p7uMjdyVLn3c47drp7aFXWY
         cOGo8iBwY5pd4+QJidvuKDYyFo9kfR1M6kUjyIKsXoGcrxL/7tfbG6V0eNxuUUlxLUtt
         FDvxeZaYnK9a5UOtRcFcWgEjFSFkFlN1rtlNUxoDX7JEnnjTMCfzQsM+twCshs9DKhqG
         Ycar7aod8BBW/hzWbHFPJcYheaM9XS4cg38Xjpl+DvVpf4H6F4IAsHAu0cSbahEv0RZ+
         DYkA==
X-Forwarded-Encrypted: i=1; AL+hErEmBeTE7X5PLFTMWVv+PsO7Bm7bGH1/tpUR1hbJSecn2kvkrMf7M3xPBPmFNdG7si6fjJkVESA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFmPaCVYpCpI1e8l9UUmcHa6YxhJy98nhRG3nrtvmKC3MVfyvCu
	xjf6/C+vXn/Ooj8JEFdt1Vi/XXMfGelukvJdo0YGIzKMgrE1heUs1C23ESnjpw4UbeRyj/WYu4U
	cQSpjZxh4d1ygkXh+5DjgsH0Zu5ULYrPZtDpHnA3Kais8MbUrVTVi7OQZQg==
X-Gm-Gg: AZFdTZfgEhvuVOp6GjlCau+8zCOu1MBXeJ5jCBaZ+/gqgfYJZTe7OqmcYurbHMMKxej
	A56MsHw75muyY8/ZE5Nsh0sY1vHP2QO7eLE7hl5YfdD4gHTHArDHAD1FxuCOEJP9bBDZ37fxO9i
	ZFuty/MdM+pkuh2KF++Yv2hMXOiZntHOvDngs9p0N5DRQ43VvzE+Hklns+eARtJ0h/9EY+Ga0Tv
	5q1/+FG4yzpW5ab8MZFTBVXd1TaW6DFKLwNS6p2UtBf6GGH7TxEGk3Z28tAJa91Tfy578swsAMc
	Ofwtgs/BpJyHc3X3cyBXJVCwQChts0LJZQc23KeKFv7VSzn7P0/CnGDkLvhsY5GF9XObmxzMjvP
	C6GonCkwqbRApXEjY7H+IBS/O9j5fEW0GYMgvWs8GZWljGfQOZFsq2vuLqK/p6g1FeBRoiKMPi3
	KrfeUbcb6cv0S2gCH6CnfYJfYENTz7Bf+MhD56ZbuSrrCVzaWJKFtiUSo=
X-Received: by 2002:a05:6000:2912:b0:4f1:393d:500f with SMTP id ffacd0b85a97d-4f1393d517dmr1864037f8f.11.1797949534618;
        Tue, 22 Dec 2026 06:25:34 -0800 (PST)
X-Received: by 2002:a05:6000:2912:b0:4f1:393d:500f with SMTP id ffacd0b85a97d-4f1393d517dmr1863976f8f.11.1797949534158;
        Tue, 22 Dec 2026 06:25:34 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13c5eb94asm514753f8f.43.2026.12.22.06.25.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 06:25:33 -0800 (PST)
Message-ID: <012a67a2-9fb5-457b-a0b1-9ea3bd865199@redhat.com>
Date: Tue, 22 Dec 2026 15:25:32 +0100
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
Subject: Re: [PATCH net] net: avoid 32-bit overflow in cstamp_delta() and
 inet_fill_ifmcaddr()
To: netdev-bot+sashiko@kernel.org, 1045704958@qq.com
Cc: davem@davemloft.net, edumazet@google.com, kuba@kernel.org,
 dsahern@kernel.org, idosch@nvidia.com, willemb@google.com, horms@kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
References: <tencent_2272E0C5D01C5AEC4E9DDC0575392AD48509@qq.com>
 <179754571871.3147.420313491501585220@kernel.org>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <179754571871.3147.420313491501585220@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/17/26 23:15, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 1 · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] The patch replaces the open-coded `(x * 100UL) / HZ`
>    centisecond conversion with `jiffies_to_clock_t()`.
> 
> --
> 
> net: avoid 32-bit overflow in cstamp_delta() and inet_fill_ifmcaddr()
> 
> This patch changes how the IFA_CACHEINFO timestamps are computed in
> devinet.c, igmp.c and addrconf.c. The open-coded conversion
> (x - INITIAL_JIFFIES) * 100UL / HZ is replaced with jiffies_to_clock_t().
> The goal is to avoid an intermediate 32-bit overflow in the multiply on
> 32-bit architectures.
> 
>> diff --git a/net/ipv4/devinet.c b/net/ipv4/devinet.c
>> index 1e9d988849c9e..13819fa92c83e 100644
>> --- a/net/ipv4/devinet.c
>> +++ b/net/ipv4/devinet.c
>> @@ -1677,7 +1677,7 @@ static size_t inet_nlmsg_size(void)
>>   
>>   static inline u32 cstamp_delta(unsigned long cstamp)
>>   {
>> -	return (cstamp - INITIAL_JIFFIES) * 100UL / HZ;
>> +	return jiffies_to_clock_t(cstamp - INITIAL_JIFFIES);
>>   }
> 
> [Severity: Medium]
> Does this change the units of the uAPI timestamps on architectures where
> USER_HZ is not 100?

The above looks legit. Also this patch should be probably split in a
3 patches series.

/P

