Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797891178;
	b=tB195D5Wmb2j9PSBjjnvPy0oecNVTHJoytow+9bRZcIaWMniQKEDwB4110ba0KGpS+fs
	 GovcstBBiNTj9b2oOh9hQhgJ31/wPDC+jHN1UMKnt+fRBngWexnPSKX3T2NlcYzOXhkUc
	 v3rDfFGZWmoFEzOL+VOQqqWZ+a74a9mcaX+aJ3ULVSyiU6wj5Yo0JWwgakksgWHE8moFI
	 5VNcNjqbTdthnvgCByIGr+ZrqSTfEfebvCAFX5jalGiIRmgt4XV2uzj7Ju3ELAOO4Hu0y
	 rilb6OZ9E3i9aLS3NjMAj58MXDF1gy5EfC7tP3y+ziK/HaiD1OmiCstvhGk43Fsg3ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797891178;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=4qfhF5QIknqt6wr8lnYAc1xQRLtHf3PRGQBzaGogPtY=;
	b=b3UCQUKtOEkM6KZosN8/gI9wt47usrqiIYFAIjOyVgrJLyLBMh6qlbg1pei+hVS1nioR
	 JY/LAqWI8SWYC59GKkF1y9OsMHhbwCVXjPGoiMr+LBWNjTbIi0/tg7pu2BtlRXrXbDnG2
	 UF4RijSvn/JDMCo8Paa1HU0pvkcyV2KvtP14hdhqBUF12sxD2VMdgTyRCMW7u7c1oznYK
	 QgfLJjcCCUCjpYUVLWLzKkRKdM5eyo42CNvn8oH8HjKd1ifmMxCeDCoB3M01xIyBjqdV0
	 RE/3Fjd4lAi7gLlD1WY25puvDbP0D7mUv4a/oV4gTdD/wFN/8+7j4gD7YkaojrfONhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TnCm+0LI;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1E3B606A33E
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 22:12:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1E3B606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TnCm+0LI
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38aa42d64daso361964eec.0
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 14:12:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797891177; x=1798495977; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4qfhF5QIknqt6wr8lnYAc1xQRLtHf3PRGQBzaGogPtY=;
        b=TnCm+0LIUxbi1dvePSREhZB4RaHUWAr/FOCcujPTisPJJgbRB/hOFyamMQhA0t+Lbf
         MUHXC08WXNB2kpRNtqu5JSJYg8oIIOI8iZRboa//CG7wYJuR2l18KkwAxMeOAA8+4mxY
         Rdaljyv4hUmJnAuAR9ksU3bn4L9D81s6cRh99cTxW6J2yBSALIDzVQKRN3TPCSFWKTlT
         HOHG+5Csq4bJZcxSFR6CJDrRtR953vHLRr5MdNue/e/cOwzmJH9PemUAdBwMpRErZNFm
         UiW0Jm4KjEVrD/7Bc0IJPM6UhwQl1NVsYoPG6MudQeh3L7QQ/s6ZfmhW6vqf5wOObVoD
         t/Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797891177; x=1798495977;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4qfhF5QIknqt6wr8lnYAc1xQRLtHf3PRGQBzaGogPtY=;
        b=RaHvC/OIS4sbstQw5eMmdc8ppGJL2ueHL8iwLOlsAaxsP3nePs+1kmQ7xlqiRf7jTz
         e0j9UTT76RbeBWqL+QsApaso43MRnCYRNBsDNdOQfE1TmT278WbqN/SfS0efjbZ1+alt
         uC7KoFkcex3rrNU2ciIzlQzIqcC1OnOKeK+P3hTYY+Zkg5ECdn5ywQr0XfVs5bS5/juY
         ZU9tM5vIeQsxP/TextsvQW6QVTE90D8rB80QgJRrv7yQuq7NbpCZR2CUEX6T5PMOcl7y
         ZsY6RNbYC571RbQmQkSNF2KSCKNPTDhajFftPQbr5ZH5QTG6moRH6TzAJ08GiE+uFGLG
         ik5Q==
X-Gm-Message-State: AB4q+uHMwlSoR9UmVk/IZ4rAYb1i+bi3LmLlFu/QabZ6bL+jGVeMZhvk
	HBbChduWjJH3RVpd060t2CfH8aTWb0mhZBxrLTh/4cte9/JemyW0e15gJPXQbw==
X-Gm-Gg: AZFdTZdbt+1tg5q9/Fohhfqpf909btFf0jYHmgo76bJqnzCBSLFW6prFFw1b8OhWdbT
	3V856roV03183Neen0Wvk/HOOhqUUeIc3LvyBk64MX/+jeIs5bWujd90R1nLkIpm/3NSIizu+le
	0zYVxx3FHnrufFy7K2YgLnAleAGEgHaQ+po/dycla1Ipc0YDf3LFy4glO9BmvNZsG2Hx3Rgt+pT
	JMr+oxHhmgULUAiPs8rD61rMM80zsMzrNgkdc4MayaXlyuIVRF/AaxChrBeiugMaZHaTqP85XMF
	Z0q77afy5R9yRga4LaQgd2z0JONZkiZyHSz67wNUNbW1C4/UBmBStwsCy27LRW+xDdbT1qyyEJM
	95vnGLJEI2raYL8r3bMpmg8VHiYeIil4DCo9oBnd2c/SmjWD06YZOB3e622XG3aFN3qwtqbTO/l
	IZctlybmxZ0fr9uqRp1XnHBC+B7JgGkorsqSphZicQHx+8yW9Ynu7tz3+XKu/3uqvfRLF+h2SPu
	D+QYp74FP5k4+g0xTBMYxnuWIfYhNYekotuFpkgt8qUzL3Aqyb2A396Vv5y8rUpqz4UXsKZvPaH
	pl7+d+IVrEFTBKKCGafGUoO0GKUZ6OpjWPKUr/FKu2SkKc5zSxLNOdTUASrQm4tm8MqCT+vhqBU
	kqQE=
X-Received: by 2002:a05:7300:6da0:b0:38a:5f34:8cf0 with SMTP id 5a478bee46e88-38a9d0396bemr11077450eec.18.1797891176576;
        Mon, 21 Dec 2026 14:12:56 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a337b35sm29587686eec.12.2026.12.21.14.12.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 14:12:56 -0800 (PST)
Message-ID: <beeb6230-44cf-483a-b6d9-2bc1be484802@gmail.com>
Date: Mon, 21 Dec 2026 14:12:54 -0800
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
Subject: Re: [PATCH net v7 08/10] net: phy: smsc: wait for LAN83C183
 power-down recovery
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, horms@kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, hkallweit1@gmail.com, linux@armlinux.org.uk,
 shaojijie@huawei.com, runyu.xiao@seu.edu.cn, mmyangfl@gmail.com,
 hvr@gnu.org, danny.kukawka@bisect.de, mugunthanvnm@ti.com,
 sebastian.hesselbarth@gmail.com, linux-kernel@vger.kernel.org,
 manuel.lauss@gmail.com
References: <20261215040455.33732-9-f.fainelli@gmail.com>
 <179753432831.3147.13834309926149047275@kernel.org>
Content-Language: en-US, fr-FR
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <179753432831.3147.13834309926149047275@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/17/26 11:05, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found more severe
> issue(s) in other patches of this series. This mail is only an FYI, in case
> you want to address the nit picks below when you respin.
> 
> Low priority / nit picks for your consideration:
> 
> - [Low] In the configuration this series targets, the LAN83C183 recovery
>    delay can be skipped without any warning.
> - [Low] The new smsc_phy_driver[] entry (drivers/net/phy/smsc.c:705-708)
>    and smsc_tbl entry (line 916) match PHY ID 0x0016f840/0xfffffff0.
> 
> --
> 
> net: phy: smsc: wait for LAN83C183 power-down recovery
> 
> This adds a LAN83C183 entry to the smsc PHY driver. Its resume callback
> waits 500 ms after clearing BMCR_PDOWN, but only when the bit was
> actually set. The ID match also covers the LSI L80227, which uses the
> same OUI and model number.
> 
> Link: https://pdf.dzsc.com/LAN/LAN83C183.pdf#page=44
> Link: https://datasheet.octopart.com/L80223-LSI-datasheet-11757091.pdf#page=73
> 
>> diff --git a/drivers/net/phy/Kconfig b/drivers/net/phy/Kconfig
>> index 30e9d22c8d1a3..10466b2574eb4 100644
>> --- a/drivers/net/phy/Kconfig
>> +++ b/drivers/net/phy/Kconfig
>> @@ -421,7 +421,7 @@ config SMSC_PHY
>>   	tristate "SMSC PHYs"
>>   	select CRC16
>>   	help
>> -	  Currently supports the LAN83C185, LAN8187 and LAN8700 PHYs
>> +	  Currently supports the LAN83C183, LAN83C185, LAN8187 and LAN8700 PHYs
> 
> [Severity: Low]
> This isn't a bug, but should this help text also mention the LSI L80227?

We covered that before, because I don't have access to a LSI L80227, I 
did not feel like mentioning it would be helpful as it would give a 
false sense that it is supported, which it might be, but without actual 
hardware to test, I would rather not.

> 
> The new smsc_phy_driver[] entry and the new smsc_tbl entry match
> 0x0016f840/0xfffffff0. The comment on that entry says the ID is shared
> with the L80227, so smsc.ko will now bind L80227 PHYs as well.
> 
> Someone with an L80227 board who reads this help text would not learn
> that the "SMSC PHYs" option is needed to get the delay. In phylib, sysfs
> and dmesg, an L80227 would also appear under the name "SMSC LAN83C183".
> 
> The help text was already incomplete before this patch. LAN911x,
> LAN8710/8720, LAN8740 and LAN8741/8742 are in smsc_tbl but are not
> listed here. Since this line is being edited anyway, could it be made
> complete?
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
> Can lan83c183_resume() be skipped without any warning in a plausible
> MTX-1 configuration?
> 
> The au1000 MAC attaches the PHY at platform probe time:
> 
> au1000_probe()
>    au1000_mii_probe()
>      phy_connect()
> 
> With CONFIG_MIPS_AU1X00_ENET=y and CONFIG_SMSC_PHY=m, smsc.ko cannot be
> loaded that early, so the generic PHY driver binds. Loading smsc.ko
> later does not rebind the device. phy_resume() would then call
> genphy_resume() with no 500 ms wait.
> 
> arch/mips/configs/mtx1_defconfig sets CONFIG_SMSC_PHY=m and does not
> enable CONFIG_MIPS_AU1X00_ENET. A user who enables the built-in MAC on
> top of that defconfig would still see the reopen hang, even with both
> this patch and "net: au1000: keep the MAC stopped until the PHY link is
> ready" applied.
> 
> The commit message documents the CONFIG_SMSC_PHY=y requirement. However,
> the MIPS_AU1X00_ENET entry in drivers/net/ethernet/amd/Kconfig only
> selects PHYLIB and CRC32, so nothing in the tree enforces that
> requirement:
> 
> config MIPS_AU1X00_ENET
> 	tristate "MIPS AU1000 Ethernet support"
> 	depends on MIPS_ALCHEMY
> 	select PHYLIB
> 	select CRC32
> 
> Would adding "imply SMSC_PHY" there, or updating mtx1_defconfig, be
> worth doing? No later patch in the series changes either file.

Updated mtx1_defconfig will happen in a separate patch series since that 
file is grossly outdated.
-- 
Florian
