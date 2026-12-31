Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798676135;
	b=hLUdT745RDznOU5FrB1AF7Ad1tG0ojRAV50tBvHlwNoNkONCZcCzoR6D77tDcFwkg2Ea
	 MQs1/2eW6FxW6TCq39OhVHZxjj1k0kgUj2xx8tBrHVT5fpI+xLa1SrMsbMqNuZ9G3xlx6
	 LHFV2DnlMCTV6jZYAQmckXAuxqe92yGwB/GCJHG0NJGQ/vka14B39HeN2nSQ11uka5Mi3
	 FvSMr6J1ReP9kGiw5b4RjlluUV+7jvHZA9Op9YtxGJWY8JU5KgwSGF2lC/DnyMIQbydkK
	 XF7gVQB6n/YAFLNA+5WNTB1RkK/Uxgaz9LIZMwhUnhS6K2Y9H6koIkiS/qBt3p1IHZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798676135;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=qrseN4fJXt/Rk20o2E8tn3f1KjDuiCOBacPBAEVcXDQ=;
	b=oIF1tAEOjNk5Z0A7aQAcFg4zSM4kTddFt0Q9rVfVhSAce1CDQKHivDu68JHLxz4sXpC7
	 r6YJ7InmCvWhk77wEOHkzhz09Zjl8KVS6VrvL2vUosnPMho0Xf0MfTZLdhHUHPqqtwY7p
	 gNfF01RenWdgD+f7DydIqaCJcuAv9pMiWT+NzdmNqpHjE2LEIR+UTiFBBtl18/UAYrJbV
	 oCwcqcAOjuLJYvQhcah9dvNhQQ20Pm0AFUE0ty/I5g93DrUXn3RqH0d6NYpTAB69q8Twd
	 0mCWmbXtDmLiPj3my6GvshxH+xAEPNyxj0y+N/JUSKRzAu8l1x1LzJBDDJO3NuL0J2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JOvTu9ol;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E9B6606A684
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 00:15:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E9B6606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JOvTu9ol
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38ab327ff1bso4876912eec.0
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 16:15:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798676134; x=1799280934; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qrseN4fJXt/Rk20o2E8tn3f1KjDuiCOBacPBAEVcXDQ=;
        b=JOvTu9olvNSORbByywgsGXKrC8H2vVxBaDtKYuwHk3HswMDi0kSJ5D6t2m7NfX8PyW
         I/qbtzKvMrCPCAOYvEtiQ6mTHsb2qivMfG6MBRsu6t/XI9wsXTohzoHUTPTbeaV+QrZN
         +tMbSCsOioOiJ4bG1FhojXQ8JXX31xlemXJYUMSZL8X+sB3KlUQ3OmzsV09fpTgx0qXA
         FbWN0CCUXfi6UKhRt/gd3eEjOchyfFJHAf1RjOlI8U+lIoAw7SJ1yzXqBUGBn8qktWUn
         5YW95nuFmX5k1BPURqzePsEOnGMf1p5tqwTJ7t0IKnPzCFXWBrftjgBLt1vqyN+7n2JZ
         NvoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798676134; x=1799280934;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qrseN4fJXt/Rk20o2E8tn3f1KjDuiCOBacPBAEVcXDQ=;
        b=MPpu+47cckdmB0vZIhHPkp4C/LAfPENupNUedcEc9eCa8DKPEM0rQAznZVjkMa33at
         MBoOKDEM/zEIkwcY03DVSIW28n0iq93uOtWw1NTbHv0wrL7AQzuK6kapwt3JFZSGa4cl
         T13fhDl3ON7ABoy7ovQDGnHD4tMsw+22LpGOFetmCNG5HaEjSBlFCN5dZkbPtxdoPtbJ
         yIX3Qvc2xb+U0iFDjcDetj/B+aIgPggK1XOHX5OjkwCrqBlTMMuc/6yMUaxSkjuyNEnp
         /YyYXW2ImgrVbmvzLrQmNtykgr5pzhlNGo1LPwvGhrY6VK9HoLBSgnwaaMmUkc06SIxt
         BM1g==
X-Gm-Message-State: AB4q+uExRJEuONsA3my8magPmAF349jhffD+uwrXJ2apIDjVLhHlhGTs
	tKaLmSLVyf9N9OmyODvxJDU2U38/TDly4u4UEC7pEyBT+diJFifQw208
X-Gm-Gg: AZFdTZcDDJggxkSqMyhkcjg9QEgCADefI6rBnbfHKqbfPkLYELBZ2JvWGxHLyQxhdIR
	LpapbXImohObI3A5Q0ekjny9YG1kXVAqrY2EDJeK7/wkgg50uaQz7E1jObdirgVsSPa+VgQETCt
	GbORM/nC5gn5axXimyiyJ/Y3kGXCJVLka+adUas0U0V781C/1TfwKPIkTC0EDlEkXJlR0wgoRZ4
	Haa92NoqMOIUcYsO0DA/AeAVJrkfJSK+lvVJ40wbPOkQdm1XqGDYEz6Uz+Dm87KHP351jZnfD55
	baAAUON6U0DgQUr6AbXBkIbiVACPxPIqxoyxZpzgE8y3uM/0kwwrPNASH6IpsT77bGQCBWEgXpi
	ahOZ7WY9TFNlxPq2qPckiCA+nBhNREL+7sjfn90SNJLFZaI7DN4sM2VC9PXyjs7DKBMWh2FoDrX
	tWWGPfL1kQ+ieijmn4StFcV3y4KFWDKkCRBM8dVI7aIdDcGsGOrW88oS07zSkSdlIZW6AK/oJkK
	pTxVNaPZTc2drggZsciFIgcOaMt5sgn7Ls4k0KkwLHsazKo1N6/uF5t6RkW7pDvRtbMuUvE06hh
	Ocv4YRJP2uxTmc8mBMNcdcIXjqcRppi3IvpjFAiguYXjfVY+wgK+jdY5/mzsbuzGo9RRj/0CuYE
	xEKspO6oMtVB6Qhkfc2F4Iw==
X-Received: by 2002:a05:7300:d709:b0:38a:ca28:64b6 with SMTP id 5a478bee46e88-38b279310f1mr43095725eec.9.1798676134160;
        Wed, 30 Dec 2026 16:15:34 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm91280342eec.15.2026.12.30.16.15.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 16:15:33 -0800 (PST)
Message-ID: <a55e9a69-7938-4dcb-b1a6-e864f88cddbb@gmail.com>
Date: Wed, 30 Dec 2026 16:15:32 -0800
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
Subject: Re: [PATCH net v8 06/12] net: au1000: restore receive filtering
 before enabling RX
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, horms@kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, hkallweit1@gmail.com, linux@armlinux.org.uk,
 shaojijie@huawei.com, runyu.xiao@seu.edu.cn, mmyangfl@gmail.com,
 hvr@gnu.org, danny.kukawka@bisect.de, mugunthanvnm@ti.com,
 sebastian.hesselbarth@gmail.com, linux-kernel@vger.kernel.org,
 manuel.lauss@gmail.com
References: <20261222174133.2885567-7-f.fainelli@gmail.com>
 <179818811512.179043.15173953077303562078@kernel.org>
Content-Language: en-US
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <179818811512.179043.15173953077303562078@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/25/2026 12:41 AM, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found more severe
> issue(s) in other patches of this series. This mail is only an FYI, in case
> you want to address the nit picks below when you respin.
> 
> Low priority / nit picks for your consideration:
> 
> - [Low] In drivers/net/ethernet/amd/au1000_eth.c this patch moves the RX-
>    filter logic out of the ndo_set_rx_mode callback…
> 
> --
> 
> net: au1000: restore receive filtering before enabling RX
> 
> The patch moves the RX filter programming out of au1000_multicast_list()
> and into a new helper, au1000_rx_mode(). au1000_init() now calls that
> helper before the control write that enables RX, so promiscuous and
> multicast settings survive a watchdog reset. au1000_init() takes the
> address-list lock before aup->lock, and au1000_multicast_list() now
> holds aup->lock while it updates the control register.
> 
>> diff --git a/drivers/net/ethernet/amd/au1000_eth.c b/drivers/net/ethernet/amd/au1000_eth.c
>> index 60631f0dce183..ea2766343d518 100644
>> --- a/drivers/net/ethernet/amd/au1000_eth.c
>> +++ b/drivers/net/ethernet/amd/au1000_eth.c
> 
> [ ... ]
> 
>> @@ -738,11 +741,14 @@ static int au1000_init(struct net_device *dev)
>>   		control |= MAC_FULL_DUPLEX;
>>   	}
>>   
>> +	control = au1000_rx_mode(dev, control);
>> +
> 
> [Severity: Low]
> This isn't a bug, but calling the shared helper from au1000_init() also
> brings in the unconditional KERN_INFO message that au1000_rx_mode()
> inherited from au1000_multicast_list():
> 
> drivers/net/ethernet/amd/au1000_eth.c:au1000_rx_mode() {
>      ...
> 	} else if ((dev->flags & IFF_ALLMULTI)  ||
> 			   netdev_mc_count(dev) > MULTICAST_FILTER_LIMIT) {
> 		reg |= MAC_PASS_ALL_MULTI;
> 		reg &= ~MAC_PROMISCUOUS;
> 		netdev_info(dev, "Pass all multicast\n");
>      ...
> }
> 
> When IFF_ALLMULTI is set, or the multicast list is longer than
> MULTICAST_FILTER_LIMIT, the message now appears on every TX watchdog
> reset:
> 
> au1000_tx_timeout()->au1000_init()->au1000_rx_mode()
> 
> On every open it appears twice. It is printed once from
> au1000_open()->au1000_init()->au1000_rx_mode(). It is printed again
> when __dev_open() calls dev_set_rx_mode() right after ndo_open:
> 
> dev_set_rx_mode()->au1000_multicast_list()->au1000_rx_mode()
> 
> Before this patch, only the ndo_set_rx_mode path printed it. The commit
> message does not mention this change. It is also still present at the end
> of the series: au1000_init() still calls au1000_rx_mode(), and the
> netdev_info() is still in the helper.
> 
> Would it make sense to move the netdev_info() back into
> au1000_multicast_list(), or turn it into a netif_dbg()?

Yes I suppose it would be adequate to make that a netif_dbg() print instead.
-- 
Florian

