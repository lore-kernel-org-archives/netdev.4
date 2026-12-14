Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797285178;
	b=zU5GKeBjZSNYWoFX2IoB4ks4wisLABjUYtzocAo5uAma1khEBjol5m84qvUBRymU0Hd0
	 Kj/38TGOgsH+7rugh9a/M/2o5QDitenu/Va2FxOKH6P7TDqDqjSY+XBDCuOLxRxA23L+j
	 g4aTRzzLx9uPCRUY1RJaQZUvTi6WmsbUj1DVEGhwTkSsUzX2w0rqOHHDjqSOCdl2ycDkx
	 GxPTTJUq6pbbToEnB+ncGts3u/HO3KYyfvIJYSJvTcs2ZGUwax1dhLXX1JYwq7Y0CwLLR
	 ZvVWkrh3jfcaxJHJonnvKaGjeIrdpgbdtewtTyaQQeWcTt9hqseJyYzvHnWXFEzT6eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797285178;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=JeqykIlKxgWjt6mALpalEtw/0ZtJf2uC68uXY18eeRY=;
	b=AEDnBbjU9NcRE8MvnW0tMP3th7UvH4MEYfhoDHvAlJ6fOrm8UITiZJMzoN+WauW6VZje
	 A0UZem/PkSEA5hPNWn/DnoCS0eo9hfAae7vZ1XCzPKf+k6zwfUL426W5kNTo10HSJWymK
	 arfHWultXRpFaFhM7gFypfnYMaRLTR4Qyk3/xWnqK+hwXw1IMGGqq4JBgEAcF8eifqWFL
	 2vxQ2lcQ8wG7IfB/vlhZFGTOstYYFfyfKZ+xsdqmIVuOau0PJA7djikhOCpAim15smHwZ
	 ifP+lFNB/dRdNyJvN9f/zuwpSAOFIx+UPK78AI2viIIeRlMu2l96ClsL9SENJlice8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=PEzHJPIm;
	arc=none smtp.remote-ip=209.85.128.226
Received: from mail-yw1-f226.google.com (mail-yw1-f226.google.com [209.85.128.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33D44606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 21:52:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33D44606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=PEzHJPIm
Received: by mail-yw1-f226.google.com with SMTP id 00721157ae682-8b5f67966adso426377b3.3
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 13:52:57 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797285177; x=1797889977;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=JeqykIlKxgWjt6mALpalEtw/0ZtJf2uC68uXY18eeRY=;
        b=tV5MHzWkDC4t1A8h5U5z77bVWSsoEor3RFISu8M28tiwVpZkYB9Ery9IMsOcOfacdz
         A7qZkTXXRrCrVIkJ//pe7FJCjerXfATvm3F3U7mrZQ5bqbI+y7TSFdGKPs11q8qJiGB7
         3gbHzcefuaFsJKZH4xum9AlnTp0XWI8pvBsf3YE05ODRrIcKGuEc2/rAIfEBzfP7KCzE
         VI8o9Sy6yqXXtVa9aHtgX3KlQ+A3RxA2CkNSwDzT2djAwZMWZYbOlsKy/vOA3MXFgTRk
         UfIQFO4+DVO9TcX7gOU1y7d7J4yDphkdLAbBIXQJK8vogwVbLzygWXg65WIkJSHaJoCQ
         gLpw==
X-Gm-Message-State: AB4q+uHIFyYx1Iy7gOKAYnQuWqFdn+Q+kV3MDEzjsFQBgwQdfEG49W4k
	CSeAQDQXE6QdE8Ocq7sbcUg9KVrX6aRtI2qxDLVIHqRP/eZE3uRPu+O+LOXD7mH+ZpRONl5gkx3
	HO8XEoRn1mNi+ElNnQYX8+lOLfgxEROyaI4H+LQDqvv16EvsbzWrUaqEp5UbLESXuaxktGjWhot
	6mjnAYQPejFLr7KgPztku3cljCfmKtQPLlq++G+ljLpGCpiukzghWg5PeatcJY1rUiaV58Zmhpj
	CjUz0JtyDvNF9gV
X-Gm-Gg: AZFdTZdlsLm5ZrurI0rJTPjDKu1zmL+OMSHI2lVLG0RVF9uzlsRxSmiX3j22QGTFdxb
	f2sTjthyxQOtHMyRzBwv3c5HZH3gm8ieO7/VWQAT7CZP8vKerSCFc7GC1A7UMhTsgrBQiNZGjCN
	O7PhVh8NW1jNFadj5YtAVejzn1s4e+Rdih39npgDBIamBF4dJG64isPYXqd827qo3UtLLHvXnTa
	19jk+v0erBaj/m7jWp6IjngcXhB51F4U/Ai5WhEJOogTBBkeuwMxE4oikbDie62YNvvf9jAyMkl
	Yg46IrofwzKGo4lJksALEFTp+meHlytjWEuxOjUA/cT+/Li/kO4NQwr7PWGfUL+3pybrHS69aeP
	DdNa5hZHQtmwPN3WiLLloY4cLL0VvcxuiqJm7BdQ6QvdkvL+mbc7c1WFrBfsUseOiDcFvge/9CX
	njVne8N69oktkjnqzjyToh7ac8oP4YutLjjcYVyo38
X-Received: by 2002:a05:690c:110:b0:8b5:94e3:9abf with SMTP id 00721157ae682-8b7777f816cmr36814317b3.25.1797285176723;
        Mon, 14 Dec 2026 13:52:56 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id 00721157ae682-8b7a7b21a31sm5677b3.5.2026.12.14.13.52.56
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 14 Dec 2026 13:52:56 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-389f9f0bdaaso22497eec.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 13:52:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797285175; x=1797889975; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JeqykIlKxgWjt6mALpalEtw/0ZtJf2uC68uXY18eeRY=;
        b=PEzHJPImqIU9Ajegl4CYBXxS6J3E/hpKneOzdXrwZ+igC6NesWLd7X2LmceM1yLamE
         omlFjFNJ4Nt7drsas0nm/vdPUjureE7jm28p3BwdeRoQFzq0U7kA6YJVKerXwouSHtwo
         9JQIqsXqXuAFk7JZIi3jUxbypKwptVpWqRKoU=
X-Received: by 2002:a05:7301:5f8a:b0:386:a0cc:b97d with SMTP id 5a478bee46e88-389fc7ff9damr9316073eec.4.1797285175421;
        Mon, 14 Dec 2026 13:52:55 -0800 (PST)
X-Received: by 2002:a05:7301:5f8a:b0:386:a0cc:b97d with SMTP id 5a478bee46e88-389fc7ff9damr9316020eec.4.1797285174298;
        Mon, 14 Dec 2026 13:52:54 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76ab3f0sm27124267eec.11.2026.12.14.13.52.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 13:52:53 -0800 (PST)
Message-ID: <5675b475-ff62-4697-b6b7-1bd1d923a250@broadcom.com>
Date: Mon, 14 Dec 2026 13:52:51 -0800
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
Subject: Re: [PATCH net-next v3 3/5] net: phy: broadcom: Wire-up cable tests
 for BCM54210E
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, nb@tipi-net.de,
 bcm-kernel-feedback-list@broadcom.com, andrew@lunn.ch, hkallweit1@gmail.com,
 linux@armlinux.org.uk, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, richardcochran@gmail.com,
 michael@walle.cc
References: <20261207194640.1454021-4-florian.fainelli@broadcom.com>
 <179693205922.3148.688974681305083381@kernel.org>
Content-Language: en-US, fr-FR
From: Florian Fainelli <florian.fainelli@broadcom.com>
Autocrypt: addr=florian.fainelli@broadcom.com; keydata=
 xsBNBFPAG8ABCAC3EO02urEwipgbUNJ1r6oI2Vr/+uE389lSEShN2PmL3MVnzhViSAtrYxeT
 M0Txqn1tOWoIc4QUl6Ggqf5KP6FoRkCrgMMTnUAINsINYXK+3OLe7HjP10h2jDRX4Ajs4Ghs
 JrZOBru6rH0YrgAhr6O5gG7NE1jhly+EsOa2MpwOiXO4DE/YKZGuVe6Bh87WqmILs9KvnNrQ
 PcycQnYKTVpqE95d4M824M5cuRB6D1GrYovCsjA9uxo22kPdOoQRAu5gBBn3AdtALFyQj9DQ
 KQuc39/i/Kt6XLZ/RsBc6qLs+p+JnEuPJngTSfWvzGjpx0nkwCMi4yBb+xk7Hki4kEslABEB
 AAHNMEZsb3JpYW4gRmFpbmVsbGkgPGZsb3JpYW4uZmFpbmVsbGlAYnJvYWRjb20uY29tPsLB
 IQQQAQgAywUCZWl41AUJI+Jo+hcKAAG/SMv+fS3xUQWa0NryPuoRGjsA3SAUAAAAAAAWAAFr
 ZXktdXNhZ2UtbWFza0BwZ3AuY29tjDAUgAAAAAAgAAdwcmVmZXJyZWQtZW1haWwtZW5jb2Rp
 bmdAcGdwLmNvbXBncG1pbWUICwkIBwMCAQoFF4AAAAAZGGxkYXA6Ly9rZXlzLmJyb2FkY29t
 Lm5ldAUbAwAAAAMWAgEFHgEAAAAEFQgJChYhBNXZKpfnkVze1+R8aIExtcQpvGagAAoJEIEx
 tcQpvGagWPEH/2l0DNr9QkTwJUxOoP9wgHfmVhqc0ZlDsBFv91I3BbhGKI5UATbipKNqG13Z
 TsBrJHcrnCqnTRS+8n9/myOF0ng2A4YT0EJnayzHugXm+hrkO5O9UEPJ8a+0553VqyoFhHqA
 zjxj8fUu1px5cbb4R9G4UAySqyeLLeqnYLCKb4+GklGSBGsLMYvLmIDNYlkhMdnnzsSUAS61
 WJYW6jjnzMwuKJ0ZHv7xZvSHyhIsFRiYiEs44kiYjbUUMcXor/uLEuTIazGrE3MahuGdjpT2
 IOjoMiTsbMc0yfhHp6G/2E769oDXMVxCCbMVpA+LUtVIQEA+8Zr6mX0Yk4nDS7OiBlvOwE0E
 U8AbwQEIAKxr71oqe+0+MYCc7WafWEcpQHFUwvYLcdBoOnmJPxDwDRpvU5LhqSPvk/yJdh9k
 4xUDQu3rm1qIW2I9Puk5n/Jz/lZsqGw8T13DKyu8eMcvaA/irm9lX9El27DPHy/0qsxmxVmU
 pu9y9S+BmaMb2CM9IuyxMWEl9ruWFS2jAWh/R8CrdnL6+zLk60R7XGzmSJqF09vYNlJ6Bdbs
 MWDXkYWWP5Ub1ZJGNJQ4qT7g8IN0qXxzLQsmz6tbgLMEHYBGx80bBF8AkdThd6SLhreCN7Uh
 IR/5NXGqotAZao2xlDpJLuOMQtoH9WVNuuxQQZHVd8if+yp6yRJ5DAmIUt5CCPcAEQEAAcLB
 gQQYAQIBKwUCU8AbwgUbDAAAAMBdIAQZAQgABgUCU8AbwQAKCRCTYAaomC8PVQ0VCACWk3n+
 obFABEp5Rg6Qvspi9kWXcwCcfZV41OIYWhXMoc57ssjCand5noZi8bKg0bxw4qsg+9cNgZ3P
 N/DFWcNKcAT3Z2/4fTnJqdJS//YcEhlr8uGs+ZWFcqAPbteFCM4dGDRruo69IrHfyyQGx16s
 CcFlrN8vD066RKevFepb/ml7eYEdN5SRALyEdQMKeCSf3mectdoECEqdF/MWpfWIYQ1hEfdm
 C2Kztm+h3Nkt9ZQLqc3wsPJZmbD9T0c9Rphfypgw/SfTf2/CHoYVkKqwUIzI59itl5Lze+R5
 wDByhWHx2Ud2R7SudmT9XK1e0x7W7a5z11Q6vrzuED5nQvkhAAoJEIExtcQpvGagugcIAJd5
 EYe6KM6Y6RvI6TvHp+QgbU5dxvjqSiSvam0Ms3QrLidCtantcGT2Wz/2PlbZqkoJxMQc40rb
 fXa4xQSvJYj0GWpadrDJUvUu3LEsunDCxdWrmbmwGRKqZraV2oG7YEddmDqOe0Xm/NxeSobc
 MIlnaE6V0U8f5zNHB7Y46yJjjYT/Ds1TJo3pvwevDWPvv6rdBeV07D9s43frUS6xYd1uFxHC
 7dZYWJjZmyUf5evr1W1gCgwLXG0PEi9n3qmz1lelQ8lSocmvxBKtMbX/OKhAfuP/iIwnTsww
 95A2SaPiQZA51NywV8OFgsN0ITl2PlZ4Tp9hHERDe6nQCsNI/Us=
In-Reply-To: <179693205922.3148.688974681305083381@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 12/10/26 11:47, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 2 · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] If the cable test fails to start on BCM54210E, the PHY is left
>    with no advertised link modes.
> - [Medium] In bcm54xx_cable_test_start() (drivers/net/phy/broadcom.c),
>    the `if (val < 0) return val;` check after `val =…
> 
> --
> 
> net: phy: broadcom: Wire-up cable tests for BCM54210E
> 
> This commit enables cable diagnostics on the BCM54210E. Auto power-down
> is turned off while the test runs, and both auto power-down and the
> forced master mode are restored when the test finishes or fails to
> start.
> 
>> diff --git a/drivers/net/phy/broadcom.c b/drivers/net/phy/broadcom.c
>> index 9085b72e322f4..586b1e51ccd11 100644
>> --- a/drivers/net/phy/broadcom.c
>> +++ b/drivers/net/phy/broadcom.c
> 
> [ ... ]
> 
>> @@ -1469,6 +1477,49 @@ static int bcm54xx_disable_autonomous_eee(struct phy_device *phydev)
>>   				  BCM54XX_MII_BUF_CNTL0_AUTOGREEEN_EN, 0);
>>   }
>>   
>> +static int bcm54xx_cable_test_start(struct phy_device *phydev)
>> +{
>> +	int val, ret;
>> +
>> +	/* The ECD run never finishes on a line without energy while auto
>> +	 * power-down is enabled.
>> +	 */
>> +	val = bcm_phy_read_shadow(phydev, BCM54XX_SHD_APD);
>> +	if (val < 0)
>> +		return val;
>> +
>> +	ret = bcm_phy_write_shadow(phydev, BCM54XX_SHD_APD,
>> +				   val & ~BCM54XX_SHD_APD_EN);
> 
> [Severity: Medium]
> Can the val < 0 check ever be true here? bcm_phy_read_shadow() masks the
> result of phy_read():

Agreed, this is a bug in bcm_phy_read_shadow(). It runs phy_read() 
through MII_BCM54XX_SHD_DATA() without checking it, so -EIO turns into 
0x3fb and none of the callers' "< 0" checks can trigger. That includes 
the existing ones in bcm-phy-lib.c.

v4 fixes the helper itself instead of working around it here, in a new 
patch before this one: it checks both the shadow select write and the 
read, and returns the error.


> 
> drivers/net/phy/bcm-phy-lib.c:bcm_phy_read_shadow() {
>      ...
>      return MII_BCM54XX_SHD_DATA(phy_read(phydev, MII_BCM54XX_SHD));
> }
> 
> include/linux/brcmphy.h:
> #define MII_BCM54XX_SHD_DATA(x)	((x & 0x3ff) << 0)
> 
> If the MDIO read fails, -EIO comes back as 0x3fb. The check passes and
> 0x3fb & ~BCM54XX_SHD_APD_EN is written into the APD shadow register.
> That sets bits the hardware never reported, such as BCM_APD_SINGLELP_EN
> and the wake timer bits.
> 
> The later restore through bcm54xx_adjust_rxrefclk() only toggles
> BCM54XX_SHD_APD_EN. Would those extra bits then stay set until the PHY
> is reset?
> 
>> +	if (ret < 0)
>> +		return ret;
>> +
>> +	ret = bcm_phy_cable_test_start(phydev);
>> +	if (ret < 0) {
>> +		bcm54xx_adjust_rxrefclk(phydev);
>> +		bcm54210e_apply_master_mode(phydev);
>> +	}
> 
> [Severity: Medium]
> Is this rollback complete? Before anything in _bcm_phy_cable_test_start()
> can fail, it has already written three registers unconditionally:

Agreed. phylib does not reprogram the PHY when cable_test_start() fails, 
and the PHY never reaches PHY_CABLETEST, so the recovery in 
bcm54xx_config_init() does not run either. In v4 the error path calls 
genphy_config_aneg() first, which restores those three registers from 
phydev->advertising, autoneg and master_slave_set. It then restores auto 
power-down and the forced master mode, in that order, since 
genphy_config_aneg() rewrites MII_CTRL1000.#4
-- 
Florian
