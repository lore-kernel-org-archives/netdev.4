Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796690535;
	b=ZsB9PoL0OMc0FW61ZBsxV0tzhsocAoFLOk4xpWT7ICiIFVUm5aiR0yMMlIueefsiy8zp
	 HwmDYZ1zP7YoQ2/mS4nbbuODf84numST0ga166hygJpxdmYFgRSWFDg1u9t5qO834d5DR
	 3F82nxQhyrx9S7QPdcua2tP7bk2RKi2dLKna5fmssxNAG4vukgpDafJkklbYJqKG7ngsj
	 tJcY5qAOlzZ6Nd46YWOP3cbBP4T+7RopdnjuvCfwk0NiYV1H5zsbLC9zUTaiZFd7QccWN
	 jR54lQlNTJiHGH0r/genLR9ZHg0gU3CajFUHUIulkyT4BxmctB0I89+xpVBCH4wq5QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796690535;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=pAG3JpD/3PS6U9RTwosN6b6aS0fwHI+wEGz/Gt/tTmw=;
	b=lCkYvG7fn89dL4CXak5yP+RvRrhXd4I8+ISTdGbTEljqU6cMyCHyhES6QpAP0XVSDw8B
	 /3Bxp4GXosKQGQamwJIKtPoXQZn1/zXsKI0NFtbBJfqWP4nQsqWUw4jrUAC8UdPKCwgxk
	 XyUBFCGs0hxEYRuT9ajIK/mSw17WI9e/xj78MWFixFCPCuxuvLTZcQ5PSbVAxJrkglfqm
	 UcdllG0gZbELdF0oXMcFVB33rG/P8kHZWljR9+At7SZkrCEhXnz1wY5bShF2ZOFn7RaPO
	 D0Gjl/qqGxbR0QhC37XrRJEvoSiufQ2jd9ij/yh9tHGnyg6bXQSMiq+afzQ9MvYFn0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IR8FDSVW;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3274606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 00:42:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3274606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IR8FDSVW
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8c70c2ab5a2so1808186b3a.3
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 16:42:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796690533; x=1797295333; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pAG3JpD/3PS6U9RTwosN6b6aS0fwHI+wEGz/Gt/tTmw=;
        b=IR8FDSVWgWkfz1N4N8L20ToamOxWrmomdmp6MQlTW6DeDwy2RrUFwC94GwdAues1Th
         KamEEQiUGH7CzG5kuxfcocY/6NF3QUYwRGBUABt3jaMkWKBLsIpYA9I28ciqVv9FOFe4
         DOT4LM0Tz+iMtpwVisEqR6aQIqxLuWXBO4Ni7P+QhQhGjTZJmZ9kE2HzKOg/UWf0VJjj
         MvVO+zocgIVa04TwLaTjgcuBnlxSRw8bgRbaEwQqX05Ttfcq22lqeNq7W1jdXCM7sgv5
         nYtSuBqD/EbPjFRTHFLhkGwzdla3esZeoomfMjySYeBt0KxctSWtQOkNgDmUbC1RkVwG
         aqXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796690533; x=1797295333;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pAG3JpD/3PS6U9RTwosN6b6aS0fwHI+wEGz/Gt/tTmw=;
        b=i3sk+2EL2vAjfQTtnQMRhOvVArvqcABfNeIs9HmM/Oa3jJ+Sgsn/ebd3Y+SzRVR7If
         LOfl4KT6nPcRYppQL+0YEG3jBrlVjFFgaoyljfMq1o6W71J17PFEKYuDAUA2gBnioocw
         V1HhJ1b7hh/N5i8DXmm1+Klq4wH0KeLeNjLSrJQd9SwHI+e/c8vFGOYE2zz5veSy/akb
         1dE/ETZ17bRKzeZFM1T0RAPNyvqH9AsdmiR+DawpJK7hVikbCSQHUAe6fBN0owHvDKKO
         k76Xk6j9GLJqbpxm+9YsTNip1zXCJFzmLeO627rsAt0XviCHJjsOPSHN7VSK62xEt8pf
         vSWw==
X-Gm-Message-State: APuU4Z8oQh9m6m2w/SdMmbnpBvY8f+xaqUuCD4ufsxQiA38YeLoWxUlW
	MEvrTODjzov5vc6g3Dwyp9bJFAevqlMsNngJ9T31lFUxQIRIYEL+Kga2gw+0Fg==
X-Gm-Gg: AZFdTZctUd4YLIt2pGGxVMCRPDOaFYzXtaJn0vXCPmyPFSdATvMp4RSZkPRJQd0q9/6
	35B+545zg5JigA/rkpSAf9YQgaluw95Qu9y4E9cYKyfd4Kn4AXAZFdBvVyRCq8m8t5wM1ae93Qo
	TtXJOihNm73LIX69skfVOLezoVBsyHieWLBy2NSvCT2k5B4HaXSWzvOGDAvK2kIq0q6vEDJPyAN
	t3nGMiJ47VKHtTWcM7EjyiMcE/LFsV9qRBr1vNiqRlYQv4G1p+tHsd2JlAGOHCFjDY0jgv6WKSD
	7a5dE4wXOsYfPVR4SiXFXrbBkIS+eqPlf1pM2uouWJw4a/Di8OvdEsaz9O3fUuwNxe738YmMCE2
	ff0D2OzHuvys8cTTB+R1JpAL2hIF5wzRwXt8+gX2FphaMJJk4S2Cn849axY5y1UmQlrlmxLxez9
	rdUn6NPEHGXYwLHQblUvgFToXlmTSQeMR9IQHe+YkM95nB0YCIEnP7AGtj5etF7HKytMfInQGyp
	hGEKMauRSSn6E6paUg7UdBjdeuep6a94uEl6XGEKzAOVzwyl7UcN+QRu55FplwYmEIwgoYjkK8/
	CCTJGqi6MkGBbDP7OcpjyWd6e8eyrHNZPhcoBQBOX7to5VBuzDCMAh8vJbPqE2rh1S58pFbzs61
	pJw==
X-Received: by 2002:a05:6a00:9515:b0:8e2:c860:db2e with SMTP id d2e1a72fcca58-8e2c860dbd4mr2816781b3a.54.1796690533063;
        Mon, 07 Dec 2026 16:42:13 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de0f00f0d3sm6915899b3a.4.2026.12.07.16.42.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 16:42:12 -0800 (PST)
Message-ID: <fba73d1b-8b4b-4589-9e4a-1405cb365702@gmail.com>
Date: Mon, 7 Dec 2026 16:42:10 -0800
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
Subject: Re: [PATCH net v5 08/10] net: phy: smsc: wait for LAN83C183
 power-down recovery
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, horms@kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, hkallweit1@gmail.com, linux@armlinux.org.uk,
 shaojijie@huawei.com, runyu.xiao@seu.edu.cn, mmyangfl@gmail.com,
 hvr@gnu.org, danny.kukawka@bisect.de, mugunthanvnm@ti.com,
 sebastian.hesselbarth@gmail.com, linux-kernel@vger.kernel.org,
 manuel.lauss@gmail.com
References: <20261202224957.3043478-9-f.fainelli@gmail.com>
 <179634127797.3146.8972284829578542562@kernel.org>
Content-Language: en-US, fr-FR
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <179634127797.3146.8972284829578542562@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/3/26 15:41, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found more severe
> issue(s) in other patches of this series. This mail is only an FYI, in case
> you want to address the nit picks below when you respin.
> 
> Low priority / nit picks for your consideration:
> 
> - [Low] The 500 ms recovery wait exists only in lan83c183_resume() in
>    drivers/net/phy/smsc.c.
> - [Low] The new smsc_phy_driver entry matches phy_id 0x0016f840 with mask
>    0xfffffff0 (LSI/SEEQ OUI 00:a0:7d, model 4).
> 
> --
> 
> net: phy: smsc: wait for LAN83C183 power-down recovery
> 
> This patch adds an smsc PHY driver entry for the LAN83C183. Its PHY ID,
> 0x0016f840, is shared with the LSI L80227. The new resume callback clears
> BMCR_PDOWN and sleeps 500 ms only when the bit was actually set. This lets
> the MII clocks recover before the Au1000 MAC restarts, and is one half of
> the fix for the MTX-1 reopen hang.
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
> The delay in lan83c183_resume() only runs if the smsc driver is already
> bound when the au1000 MAC attaches the PHY. Does anything in Kconfig make
> sure of that?

No but that's part of configuring for this platform adequately. I 
responded in previous versions that the current mtx1_defconfig is 
inadequate and would need to be updated to include this PHY driver 
amongst other things being disabled to trim it down.
-- 
Florian
