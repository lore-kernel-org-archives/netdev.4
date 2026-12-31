Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798676180;
	b=1ni2l7HO552xLKQGqJdn2r1O2P1FwoR3wtCspUYHveFAFhhcl06QF2erPvw+yzLx8f6N
	 FgVwBHDHHzbEy8aEHyP5f8z2Ri5CjPjjlL55QcSxrTZ6ulrpdZ3XJIfnsZY/RrI3jJPeO
	 JO37Itkz6ETIIvbJZdmygFZQ4ovlbnErYgvgZOvjQTHOGbr9loPS4M9j5Vdo2m4o7a6uB
	 /DXcyMxkN74w/agtr7Szod1HuXrx1XLwUsOFm0QFlJvAEcNqTnVblZNlPzqxaft5gDr2p
	 mdGm6iG5Tl164ceIfIapttWoEfdtY1NQm7KlAXcCMSgMLkvIbJVpcFKN9m/PgpVwGZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798676180;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=yLah1MXExG5GOy5wbYH00elXeJsXoynGwAe+yfqQ2cM=;
	b=zhZ4JHXuGUzT2mcLHdyRJtvomrGkvdQNBOnPESriGwXmyb6yF5uPLZE08++CW9E6pxPR
	 LkEuQLvyUekO0pT56J+HbJrifOl9Hwk2tVASTMUjBzxMVrHswIqq0WN7b9845iQWlU1BD
	 QmCO3l/R9uU4YdZYWiAXcRepfHlHv1WFsYegi48RERIXiGry3B7lDwBUTDUQcPib0YtNk
	 f29LN1YIC9c6IH/STI9faeAbrCQWV7O2h5plZd8gMiVeT/LagjanFj/PKdA1fdLqjYbtw
	 fOw0lYcYfdH0ws18ABhvAL80gO8PKDULYsMNQCSXvVw7jtvTnH+OkCRJFP7QxcOX4eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fwPP3igP;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF008606A683
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 00:16:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF008606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fwPP3igP
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso11817348c88.0
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 16:16:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798676179; x=1799280979; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yLah1MXExG5GOy5wbYH00elXeJsXoynGwAe+yfqQ2cM=;
        b=fwPP3igP62dfq0RWbEJwGCQlnHJSOSd358S+jw4f6Y8Ocoj+LPU36Ba04V/RS0clXX
         aD6GhlNWuiTAqFDBJGOhpNm1pcQ1kbZ0oKUARpTRHbgPKrzkIjb5Wl7bHMdcG3NzMd4z
         VxLNrYoTlmRhZl8dzq9998+CCjoxesDK9i58xExQM+lQ2SKQBUWCFJxRCr2SlOBDxdUF
         OR8r49TmuQeqzTzurELefAQts1hK/oaUddzjxXkqzYB0xj9ff88tmAagKh7pdqvWVDpY
         wSW6eUeERrxvoP0wio+wMbA/d5NZqPvWyFRlABPGjkiJi41Vr0XQdaOVVV3UW4CI5OcI
         /jCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798676179; x=1799280979;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yLah1MXExG5GOy5wbYH00elXeJsXoynGwAe+yfqQ2cM=;
        b=tCzNyGIBa3uO4yZGDGh2unVaP88iK3orNpsW1PmbKbh5j2Hms4ElZWSS37nJo/QZ7y
         o+0MhhXnAbDaPiVLMmOZfcWT0dA6rHx15C2nZYvyqHMW7KSLTFypGPXgmA9zLEEvvsdN
         zhFYxQKRHmejjuIqb8a7ofI9mUDbtOAx/VEjTNVRDh6sQZiSP/Od/7m/UsgdU8jgJbbw
         tRTWdDCAulD96uZvC986q4pg+mBwYVB0LlyN1M8KjHca0Bn38GYM936/kMqp3Tk5eyr7
         pMq4oKNQWk6sNBoO0RlyjZA75+M2qAU9A8DRLnWxk89h2mt4Sl/L/tUlSndbYRBWGhX0
         VMhA==
X-Gm-Message-State: AB4q+uHhswunz/QdoptPJsYthIr3AL8klAMTnQPecx42yAqRoPrbqq6O
	+mznoAMigu0jXVAHBOtavOsUUN2n3MjEU9dI1fG01ivhWSRNK1UwwEoj
X-Gm-Gg: AZFdTZfa87+vrfPb5mDWgqCJJ6gMmIX+idQeOzQw/cXnKBWdfkPqrUMuUT6p68R2eyu
	EMgb6AFfgZK++B9hCejOgp3eJNCrcTnXhzNlwIQ4tTIqXwTk7VvqKKbxmjvD6HvVG+p7sPIpMkd
	82JsBeN8ZpQGyZfc3ypX5iI/0603UY1jiG5AL3sgyhE0Oco52EYW1MBFbT0eWzyI7i+EKpOKyKI
	GIg+IyflvBvTNd+T2FfbgmuEbpP0r20bimj7+y9XQMjNdsE5pL/MGWruiwDQpIKXWkgMLo6on1r
	NpsF7GEZPZFsTw41iQJvzo2r+84rJ0KbfjkFnshBaAcxE7cm8etoktlMAmzAiRRlcLaKZNKxU+q
	4j3/lw6MRgHlBolmWvutb2aAyzZX7f5N0wAK2Hs+Bu5R6Zq64wvFnC83HcIzqUb+Pk56GqXr+yo
	UA1Wy2hVpuydQ/3oROoBDRnEH+WIRozfz0kNcRqupuzrSp1IrbN60GB+rJFfARURhOK6w79odjA
	BudN9HHzDSwzfumiDOJUuGfShfwswSUk8YJMWzMamx7qTjownFRGwHBb6wT9FUfkWhRlf7pCvyH
	1Vm1bqWrRukvg6onuT5FCFMcmT/qb7xqmefKldXOjupNPyflrdxbhiKquhDGIHo8XCmfbIRPAJp
	9yF6i/aVxwEgW8xUpL8VI0Pm2Az5hDp3kNfk8oNXvImM=
X-Received: by 2002:a05:701a:694c:20b0:1b5:283:79c8 with SMTP id a92af1059eb24-1c9b3640253mr29382673c88.4.1798676178989;
        Wed, 30 Dec 2026 16:16:18 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c886csm109616124c88.10.2026.12.30.16.16.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 16:16:18 -0800 (PST)
Message-ID: <52a15cd3-6153-45e1-9c79-e8ed964426fa@gmail.com>
Date: Wed, 30 Dec 2026 16:16:16 -0800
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
Subject: Re: [PATCH net v8 07/12] net: au1000: restore RX buffer addresses
 when restarting the MAC
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, horms@kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, hkallweit1@gmail.com, linux@armlinux.org.uk,
 shaojijie@huawei.com, runyu.xiao@seu.edu.cn, mmyangfl@gmail.com,
 hvr@gnu.org, danny.kukawka@bisect.de, mugunthanvnm@ti.com,
 sebastian.hesselbarth@gmail.com, linux-kernel@vger.kernel.org,
 manuel.lauss@gmail.com
References: <20261222174133.2885567-8-f.fainelli@gmail.com>
 <179818811675.179043.8717262079110886578@kernel.org>
Content-Language: en-US
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <179818811675.179043.8717262079110886578@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/25/2026 12:41 AM, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found more severe
> issue(s) in other patches of this series. This mail is only an FYI, in case
> you want to address the nit picks below when you respin.
> 
> Low priority / nit picks for your consideration:
> 
> - [Low] In drivers/net/ethernet/amd/au1000_eth.c, the patch makes
>    au1000_init() reload each RX DMA buff_stat register with writel():…
> 
> --
> 
> net: au1000: restore RX buffer addresses when restarting the MAC
> 
> The MAC DMA engine advances each RX descriptor's address as it transfers
> data. Before this patch, au1000_init() only set RX_DMA_ENABLE on whatever
> address was left in the descriptor. The patch reloads each RX descriptor
> from rx_db_inuse before enabling it.
> 
>> diff --git a/drivers/net/ethernet/amd/au1000_eth.c b/drivers/net/ethernet/amd/au1000_eth.c
>> index ea2766343d518..ec28ed33bf698 100644
>> --- a/drivers/net/ethernet/amd/au1000_eth.c
>> +++ b/drivers/net/ethernet/amd/au1000_eth.c
>> @@ -724,7 +724,8 @@ static int au1000_init(struct net_device *dev)
>>   
>>   
>>   	for (i = 0; i < NUM_RX_DMA; i++)
>> -		aup->rx_dma_ring[i]->buff_stat |= RX_DMA_ENABLE;
>> +		writel(lower_32_bits(aup->rx_db_inuse[i]->dma_addr) |
>> +		       RX_DMA_ENABLE, &aup->rx_dma_ring[i]->buff_stat);
> 
> [Severity: Low]
> This isn't a functional bug, but should this use the same accessor as the
> other writes to buff_stat?

Ideally yes, and this can be done as a subsequent change.
-- 
Florian

