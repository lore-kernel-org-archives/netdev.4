Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798676221;
	b=YG4pBA6noi6m61jtqOIvpiivM4d09u+3QOIqTVWAAgt0MqbqESlRCNW0QDifCiKUJZZ3
	 wvaYjd3FEznSv0vS+69xusw4O9ogy2sEluJ+UOmijFmLPNPms5wxMExcexOcAq/CZD4qI
	 Wd3B7i9fcPm4OV1hf8isIaknP17gDCUGrlDqkj2WhI2FwlhbGWA1ZFe45vy8NVIzGy9/0
	 jYj87SNHTz8+09eSI97a/NLKUsZFx7KNUCPimWpL27Q7+rA6rx0uYHPhby8DWaC1IAaiS
	 +IUjMIxnJMz6ybklvFD1F+7/nVKf4MfiHeR5kTCTVM3J2OI4TilkDWMB4pEjM9P1LFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798676221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=QQaCFE4YjMGujpo2rU0II2+qCzxnN1ujXvTCfuqFrg4=;
	b=IVOMTMUsFLq73QjEHJ4xH6q+28vIPhzWriDEi2kEkjh2VtjyBoeJE7wdzPhHHPzvwrqD
	 I76nWuKujfEKJoAivSqmUkxnhdqk2hUcwhpnkxalcUAN/v1HzZo5+tUmOoTlEzVTMcwCg
	 ewkDll8ozGje6PbR+p947xrRWiRGR7aEu6dzz8/b4ejSdG843Hzddwm2vKVT2nQp28tRg
	 jazbIHvLPfj+DUuYuvKtjnLG+AIkXMwSkNRCypdy5/soKV2dKeAjxi9mbq9HY0TCJOEF3
	 F4Rce9sFIIXDAmulA4a6AydPivjRDOyvmS66O0tyo8/yZOtfXEFtSbo3Ly0av191UAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e2YIeW8K;
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73C3B606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 00:17:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73C3B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e2YIeW8K
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-868794f0e21so1035762a34.2
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 16:17:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798676219; x=1799281019; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QQaCFE4YjMGujpo2rU0II2+qCzxnN1ujXvTCfuqFrg4=;
        b=e2YIeW8KvRK7Yq+j/5oyLgUYOletA3d4I/EPaa3KP79cyYzQgX3E6KyrbeHfJTwfp/
         3HhEHyWaT7TonyrV3SLT3eXV1IZynP+QZFN1Wg3gwdWJovwfQ62ReyaUEUcV4E6Scsrz
         P8JJVHAYVma8vtI7FJhWkcwHtOxg9FT5HazeyccMM0aq6TcpQLIkufZq9tzSauUpgMG5
         WTANJF0UC888YjBjW0G6tgnNkb9Dq1xIHbADN3oaHkCl1pAFUZpz5n2wCkiuh3hMjsOe
         /v8UqldLBby615dcVJjNRuIItNbph896m5sf+g6HxdG4gBGAPzaEDD4X4N7rdA0sgYSd
         9sNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798676219; x=1799281019;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QQaCFE4YjMGujpo2rU0II2+qCzxnN1ujXvTCfuqFrg4=;
        b=dpZMCK66FBlD4hO1nZCjcEINLwAigLD/dpJH0arUIB3VzkRyzF9zIbfW5CK0AMtp6q
         aoMnFzwoHVxqTw0nYm3Eg4iFbFPNkwWceudaorTozghg3HMb9PWhyt1b/GBX/bFbZQXS
         ddcLkhzKQD7ZTINpt/YxWVsUPkWrdKK3cefMnoBLvm+BtmvJqnQszq5W4enV2aQtqegT
         XrW1no/1nqOQ2GEYwTzD/wEyUfyOgcNQCzTg+NWE1o6aNrcwZZC6FswTd6SirBHA0IuN
         tltKsERwmsvdQ/g5i6Ws61lHmvPnUAcwoXA++icJGjM80IKewmc3lZonMjUC25cNkcf3
         6VOg==
X-Gm-Message-State: AB4q+uHSXnV+oVzogla4etbU4cFNuOxAL0trEVCrylhLqe0aUhAnI2lV
	Jmjp9IZmiC4v7aMXCYoWWftS4D5U8DMGlseKr8IQ/0uLyKlmmRTuvxfr
X-Gm-Gg: AZFdTZc3JLN01WH1B554F71XkM+qnOlM3tgYUgqp7GVItuPpNknIQta4OPlrX1ptQBC
	Dxit+to9/UBQG+m6bZHQwVFtiwTiGvDzn7xuFv40p4V64DpKcBgiWh1QaI0ooS7J4RkE1172C1l
	f5fVpdU7+ra+3DFz63QFvnRSqVvy++jgwU0ydHvERWYAa/WIvQJ4f5RwFf0OBrEZWD2UiTe46Lw
	TkEvj8OJ7xajV7vFW53z4AOxT3L/X4e8FBo9fHuo3DAjidYlmFo4r+gVDshvnH2n1Onse/KL1K9
	rOE7+baX/KeqvGGShTjp/TjuEG7b+n7exskz/R4+gaQqgH10mrp/rTNFhGhvl3B/eT7R00ZTXAf
	P3xw1sJXA7lBGJNnely2hUAU9yJ6/k+RPjlo3BPXyMb0+V+7IczUk2MMQB4c9ZykZa6a4ZSveJ1
	wGE5JyogXL1kiJ7YK5lat+BSR2eVc4ZGjliQ6H+WRA2B2swHOYN2hSaL6bykg26Rj8h+f5rJktK
	xYqRbjAM2MHeqHjHcuc1cAuhLj+l0eVzYIp1KfDaqWhc2zJ2UMy2Qjp2WtveMbEQ/8IWxR0qpMg
	+z26GP1av3AG/ZBH7hwBSIHwnAYJWpmDv0eTJtHkcEKLgQRW7C+muNb0Jkg/JC8bKoLKxghDtst
	FoDBG0WRS9u3kpjQQViFbMRU=
X-Received: by 2002:a05:6830:230e:b0:868:552c:c417 with SMTP id 46e09a7af769-868552cc6afmr13185790a34.6.1798676219283;
        Wed, 30 Dec 2026 16:16:59 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665745946fsm31960059a34.14.2026.12.30.16.16.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 16:16:58 -0800 (PST)
Message-ID: <e8f26897-172b-4a9e-88d7-4886fa707032@gmail.com>
Date: Wed, 30 Dec 2026 16:16:52 -0800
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
Subject: Re: [PATCH net v8 08/12] net: phy: smsc: wait for LAN83C183
 power-down recovery
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, horms@kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, hkallweit1@gmail.com, linux@armlinux.org.uk,
 shaojijie@huawei.com, runyu.xiao@seu.edu.cn, mmyangfl@gmail.com,
 hvr@gnu.org, danny.kukawka@bisect.de, mugunthanvnm@ti.com,
 sebastian.hesselbarth@gmail.com, linux-kernel@vger.kernel.org,
 manuel.lauss@gmail.com
References: <20261222174133.2885567-9-f.fainelli@gmail.com>
 <179818811824.179043.1776938990309146694@kernel.org>
Content-Language: en-US
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <179818811824.179043.1776938990309146694@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/25/2026 12:41 AM, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found more severe
> issue(s) in other patches of this series. This mail is only an FYI, in case
> you want to address the nit picks below when you respin.
> 
> Low priority / nit picks for your consideration:
> 
> - [Low] The only in-tree board config for the hardware this fix targets
>    is arch/mips/configs/mtx1_defconfig, and it does not meet the…
> 
> --
> 
> net: phy: smsc: wait for LAN83C183 power-down recovery
> 
> This adds a LAN83C183 entry to the smsc PHY driver. Its resume callback
> waits 500 ms after clearing BMCR_PDOWN, so the Au1000 MAC on MTX-1 does
> not start before the PHY recovers. The ID match also binds the LSI L80227.
> 
> Link: https://pdf.dzsc.com/LAN/LAN83C183.pdf#page=44
> Link: https://datasheet.octopart.com/L80223-LSI-datasheet-11757091.pdf#page=73
> 
>> diff --git a/drivers/net/phy/smsc.c b/drivers/net/phy/smsc.c
>> index 48487149c2252..c0713017e54b0 100644
>> --- a/drivers/net/phy/smsc.c
>> +++ b/drivers/net/phy/smsc.c
> 
> [ ... ]
> 
>> @@ -684,8 +685,33 @@ int smsc_phy_probe(struct phy_device *phydev)
>>   }
>>   EXPORT_SYMBOL_GPL(smsc_phy_probe);
>>   
>> +static int lan83c183_resume(struct phy_device *phydev)
>> +{
>> +	int ret;
>> +
>> +	ret = phy_modify_changed(phydev, MII_BMCR, BMCR_PDOWN, 0);
>> +	if (ret < 0)
>> +		return ret;
>> +
>> +	/* The PHY needs up to 500 ms to restore operation after power-down. */
>> +	if (ret)
>> +		msleep(500);
>> +
>> +	return 0;
>> +}
> 
> [Severity: Low]
> Should the MTX-1 defconfig be updated along with this change?

I guess I will just include the mtx1_defconfig update as well as a 
separate change otherwise this will keep coming up.
-- 
Florian

