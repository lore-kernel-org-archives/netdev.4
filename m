Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797304011;
	b=fd3MKDyhptJ6xUM9j924EzQUTIFy6mIQhzqzOQbvCLuQXmrmasD0qVVNzmOFfpJumRWm
	 O5dvqg4E1wB0SnTA1W39nl3AEw5q34GyxZafmas+2Lldom1NLGBGNmh1jdYLgeB/geyuG
	 w8qtDxXJs4Sgu4F8trmN573KtPRD6o85Z5dIan7cQmZS2f6bq+muY6arvbSRwQwcRGaEt
	 om9ccyMhiWhgTrm+ccJMntve+7wTDr7hXMp2lDQQ5yKFY0o0RXdgEu1VVNT7NpBGcDsur
	 BA+A0WXmit1Qbyj81cVl5a5pbwbYfEZO06Ejc0DzrQVdMWA0TaZBEJ5QyjxuBiNu+XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797304011;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=p7qXyL+HaeZQs+eXVfMLyIOO8Vo0BB3AVsBstDBwKL8=;
	b=rVIYA0OT2hoVjEDjJRGOt0bkt8drN0ZyV5pCsjrQZGuGKfLaGmokxZ3UfT8RkXIW8w6r
	 c4ZOuSyNC5lN+8/A5zlKbtY0XeqwCNb4x9hqrVFkWEEMuxcEtDPo+xgrtQ7J0uAp+7Klr
	 pcSpey84I5ILBr7lJ4reZXyp/KNxX95S0D66Frl7rvb6WCcLuH+IJ1rCKMfvSmuA2EcAi
	 D5k5NHSc9PZgjD66JUnmn2j1b/bS1+5pJHPhqtFa5aebyYAmZMI3WP6jrItV0s080M9F2
	 s4YI72FsooXQBIs6e1KDaVYwSUGVg0YuFMhAMYudxQDvQ0Qem1sEL1sHARwEq7H4i9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rqaLF7UV;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32168606A31F
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 03:06:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32168606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rqaLF7UV
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5ffcf1681so338041c88.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 19:06:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797304009; x=1797908809; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p7qXyL+HaeZQs+eXVfMLyIOO8Vo0BB3AVsBstDBwKL8=;
        b=rqaLF7UVUnc+R9TIDCTbWflh96bAr1r4DYaTXKEvAI5IJUMB3+9MpeYh+KA/rk8qQf
         7BLh1zTKEWoLflNwLuAlaG7sN/kBecikNcCJ1LMyJqpwYzgEQ9+phYLTDqyivIAaDKY+
         K/kOALtdJH3URAqZOx3ypmpACkDA0l/dCbIKZjs1lcVp2zRBepwysUxvq0S7iYi6TUHQ
         FtF5JUwr/+eu8vHnAwppI1V776yLG8G5ZhINRlk4z+9mj9oA7LbxXF7x3RJuFer1IxrD
         ev08312A1ZNzKmw+E9GHUo1n33xzeAZSyKlYZZFB7cZ5/Ipf27uZErhM0v2X7VaVZ3tN
         sJIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797304009; x=1797908809;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p7qXyL+HaeZQs+eXVfMLyIOO8Vo0BB3AVsBstDBwKL8=;
        b=RuJNDK9TklZNOt0jIToxZgaJJJ5F0N7RvQoKcngcdbPZ6vHXrsup2OcQaeonNq4q2J
         dyWCESn4jP7gskL0DzSEA8DJbvo4UHjpExjbvZ90IsbqICsebv7WVZqnxDs3DM+d3ii7
         g6l84/G7jRehHKbdufLR93FtfkPhMEbBk+xZOB0nEB4Vl8/FIxVBpweDkOtE5Lptgqem
         wRHVvWRboVDWuwtCRZeRiUK2FO0d5m31rJKA9XGviwiQLyZkeG3BsJtOe9YV2qVCAUTV
         mDvhOvcDyZaPx2ffLZHEznmMvoxhzfd03s/ZqKr0KTUbnONeCDt2An+SQnTkCBbF/x8l
         VVIg==
X-Gm-Message-State: APuU4Z93aPbRVODKVSAIyBaLY8nl6p2W55SXc1YtiqqjwWzfzxYk06Sb
	Ahu9I1/dloj+VLiSqLE3m+3kOuGTNtHxOE1lg2IqNvASmBJWEuPgsk4y
X-Gm-Gg: AZFdTZf3qMdO/n8aGDbsWvukOd3aby5zDT4g31fBZU1Nx5Bn2kr4hTtFR00cBdIY3Vx
	TAvLzABmmgcxb6cmOlcickZ4JAxfW1lvW9F/hsmbIiWr8m0IssJHdwAvO0zS86mq74knZmksYGy
	Ono8PeG0svrzeX1jMWZ1LtWV0sqcZdjKVWG5jLGArbAarVh14uqirSUsjKGry4LhnKwzkyplgrR
	Ctt8DnurE68MnUusacOcKKCnBiJZIwHDbV8hU7yfdqe/UDR8XON6muC2ffCpADpKOLko5taoAs3
	CLqxDR7TmmJb6s/vGWD8eWxmkVTpJlAI6GUKL1Y1nbXnDn1sFpJpSuc5kzuz0eorSgllPuQLKf3
	bdqrBIajz2iJ/T1ddagnzCSV0hZLxP5wIBjOx8LvnUb3x8pnLBswqZf0BaUR/p6Mxc3D0SnhJ6g
	QnY982lNhyJCbUw1TeyOK8xFLO11lXbfDWnl1qPSdMiygFFYjXV1WlV0N9VCQbNs2D3mEHYuXZH
	i8UY5wlGQxt/Fp5byjZ6+/9uKr1ZFyYfUD9Gyj247/5CJ8nvEVnEDvYATlAgGF4d0bUE0wKqXHM
	2B8eo9tDu0u6tvvVEl26Ip+ZaB4FcR/99HoYQOYw9bK0UDiK+FIJHkKxhqrjHFa9yF6b7PMULoH
	8nldx0236BX+xq0gNdI8VSEni
X-Received: by 2002:a05:7023:e42:10b0:1b7:721e:ebd0 with SMTP id a92af1059eb24-1b783bf4f8amr609519c88.16.1797304009036;
        Mon, 14 Dec 2026 19:06:49 -0800 (PST)
Received: from [192.168.10.126] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a6739sm1170372c88.6.2026.12.14.19.06.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 19:06:48 -0800 (PST)
Message-ID: <d859887e-d1e1-4257-b9de-15b41f0039ee@gmail.com>
Date: Mon, 14 Dec 2026 19:06:48 -0800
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
Subject: Re: [PATCH net v6 07/10] net: au1000: restore RX buffer addresses
 when restarting the MAC
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, horms@kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, hkallweit1@gmail.com, linux@armlinux.org.uk,
 shaojijie@huawei.com, runyu.xiao@seu.edu.cn, mmyangfl@gmail.com,
 hvr@gnu.org, danny.kukawka@bisect.de, mugunthanvnm@ti.com,
 sebastian.hesselbarth@gmail.com, linux-kernel@vger.kernel.org,
 manuel.lauss@gmail.com
References: <20261208010448.2916600-8-f.fainelli@gmail.com>
 <179691880169.3148.9312202079797695739@kernel.org>
Content-Language: en-US
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <179691880169.3148.9312202079797695739@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/10/2026 8:06 AM, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found more severe
> issue(s) in other patches of this series. This mail is only an FYI, in case
> you want to address the nit picks below when you respin.
> 
> Low priority / nit picks for your consideration:
> 
> - [Low] In au1000_init() (drivers/net/ethernet/amd/au1000_eth.c, lines
>    726-728), the new RX descriptor reload passes…
> 
> --
> 
> net: au1000: restore RX buffer addresses when restarting the MAC
> 
> This commit changes au1000_init() to reload each RX descriptor's buffer
> address from rx_db_inuse before setting RX_DMA_ENABLE. Without it, the
> address left behind by the MAC DMA engine is reused after a close and
> reopen. That can make a receive start partway through its buffer and
> overwrite memory past the allocation.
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
> This isn't a bug, but should this be a plain store rather than writel()?
> 
> The rx_dma_ring[] pointers are declared without __iomem in
> au1000_eth.h:
> 
>      struct rx_dma *rx_dma_ring[NUM_RX_DMA];
> 
> au1000_setup_hw_rings() also casts the __iomem away from the ioremap()ed
> macdma base when it fills them in:
> 
>      aup->rx_dma_ring[i] = (struct rx_dma *)
>          (tx_base + 0x100 + sizeof(struct rx_dma) * i);
> 
> So &aup->rx_dma_ring[i]->buff_stat is a plain u32 *. The MIPS writel()
> takes a volatile void __iomem *, which means make C=1 will report a new
> "different address spaces" warning on this line.
> 
> Every other access to the RX buff_stat register uses a plain dereference.
> That includes the rx_head read a few lines above in au1000_init(), the
> &= ~0xf in au1000_reset_mac_unlocked(), and the initial load in
> au1000_probe(). It also includes the au1000_rx() reload that the commit
> message says this change matches:
> 
>      prxd->buff_stat = lower_32_bits(pDB->dma_addr) | RX_DMA_ENABLE;
> 
> The rest of the series keeps this writel(), so at the end of the series it
> is still the only accessor-based access to rx_dma_ring.
> 
> On Alchemy, writel() works out to a native 32-bit store plus a barrier.
> The value written is correct on both endiannesses, so there is no runtime
> effect.
> 
> Would it be more consistent to write this the same way as au1000_rx()?
> 
>      aup->rx_dma_ring[i]->buff_stat =
>          lower_32_bits(aup->rx_db_inuse[i]->dma_addr) | RX_DMA_ENABLE;
> 
> The other option would be to mark the ring pointers __iomem and use
> readl()/writel() for every access.

That's a good suggestion for a series of cleaning to this driver, which 
can come next.
-- 
Florian

