Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797282958;
	b=RgMLM5mT+2lJWC8vQuoDf+Ej/fYfCT4fT+y5IHGsfN7Mmmen5NzWYa+mq9BT+Lu5dPgs
	 2r4BOnJQ4bH9J/V6KDKEcs3Hl30JUiEjsNHJqCn5b7HeUuIZpQU3CFOerZzajjYaeUrrT
	 kJMT329sMaR5ug/q9oK5DFgi/M8w/c15AEthVWpyZqQG9+p5oyXUK/rStRwmNqXHisNIX
	 5TFGPF818yp+VWgZWcV3EsTkCvYwxNXWKZmRvB+wzFyBsjK8ko6PeJwh7HDrnSc0WwXN6
	 gtsHC6TypyjpbJ0pdWeC1mQ3vyhk7cXejk0Jj5z19BxqPhGYQ99Jvkn9J1JjeUre8yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797282958;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=0bFqCfktInIVylhwphRnZiEufJ3PUuLAOeKjFXRJa84=;
	b=vimnDUAxKYRvEut3QS3K+hQsWUvTfVPnU8v7efSNy3V3p3AQKlt/k4lG5VjWMaWXaZl+
	 p3dsISX8McXd7wI9krIrJVnPVQmgKRU/Q62Jl8sigLrzpdTr4G5h9spWmybqVOF15RCML
	 yfCoNvbvQHfANqh5SFX3AsfWeNf+2mnkotN9TkWp8u+BPA5jQT/bAgPIXVEmXW10bROZI
	 OWhiBIVBOy0ur0lW7ryCPQC9UyLlnhEF1Gc8d56ZT7d7CFxw2oP0oEj1UgGemnaiRTMoc
	 i049vP5twd8b8Q+vzQ/BM/xnxgneezgPI1WgYXmH+yNlvESXxQfAIR3uqcwoHH37l6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=evNeEghx;
	arc=none smtp.remote-ip=209.85.215.225
Received: from mail-pg1-f225.google.com (mail-pg1-f225.google.com [209.85.215.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEF94606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 21:15:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEF94606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=evNeEghx
Received: by mail-pg1-f225.google.com with SMTP id 41be03b00d2f7-ce1af1d8f9cso1294688a12.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 13:15:57 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797282957; x=1797887757;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=0bFqCfktInIVylhwphRnZiEufJ3PUuLAOeKjFXRJa84=;
        b=M8P6voPSw946v5dojOp0BrxVgjEsGrYR+G24Z/4zvJb0xVFG0a8L8kJThKXb211tHt
         2OukshQtNk93VJf0yhhtTA/xz/fYPayLypEEHH+yujHOH0jgc51E4Kf1bO9bcT3p7ZzY
         vWE5wW62333W/wBimF0t4D8f/fbfco3eF6X9CE3IYTjuzL+VzfDlSOg0GThxBTsEFl59
         cDJWcOJRGSt3n/mV2YRg50VPCqMsNHjd35F8S49eR0KBtE7ITo7EhvGM3wqp929A6SVb
         tH88LVI100e0hKZo+JTra7uNHRCfpTlie6NtOqY/SIQ8NW2iWjB3zPSt95yw/ZKMKtHp
         bbrQ==
X-Gm-Message-State: AB4q+uEvjMloJikT42oBttV2ItyiZCaasIvFXQ9+uTUW4XklFxiigB1W
	3yGgPM8k/KGs6iwmPO6l8OzEWMn2UI5w6b2diR25uinaor2P6O5in3XM0JsjU7k3ud1WwaQPIwb
	UUKfs2ITLYZed8N+xYPJoS5MB6i7KvGNwScOTkx665Pp5GnuWBBEIgUTWuG5wNhBPawzCDr15+u
	T1ITlT5mMM4ZqEWO9ERrmWAtJY8VL4l9SSMHbKtzKuK5FnJ6XZSqKB8Qaz36g3pcA939+p/PuR4
	ioUWxE012LUO3AI
X-Gm-Gg: AZFdTZeM/LqV3AVD4QoMBeIeA+RBlgzJnd+rRhlRAgUo+nRfk2L/ZhI+hYpbwbkrUsE
	G1QwXVJ41beO9MXfBM5736oLNsqnZqMfx70A0HgxGUhaeUsPY3BFxABE9+uSDcUY3pKXtd7r+sp
	F1JUduAkaOWuNHdSxqvzDtLZD77EmxRSGmfPwDyZEwIzlQ3ADgLUCN9XPks6cujF83Gd4fx9/xK
	MI0PKquZKZP0xX2XzcsL/dh3ga8Nj7nVZQvVZGjdwAChngdUxrUE2ixX91SrteLzMJsFMkur+eb
	yZVxjPjzP/oDzP7IBms9ZJHAVqhGiEiBvdTgJPE0SCIIJJgHOo/v+wbDg9sSB8IGsHUno4izyxQ
	vHHqg5A7K88CmeKlsy1qecxC/Ixr5iaqGDXr5kRVUP3tQPSITCWwuGnOUt1et8m0hl0vHNQL+lc
	Dh8DWjUgcg+hjN/J/oXIDIZ0nGlH4ggjpuMWGuQkoU
X-Received: by 2002:a17:90b:3901:b0:3b3:ab75:c940 with SMTP id 98e67ed59e1d1-3b8e9fe1be9mr6190430a91.18.1797282957022;
        Mon, 14 Dec 2026 13:15:57 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b92b5ea4bcsm430576a91.8.2026.12.14.13.15.56
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 14 Dec 2026 13:15:57 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5d5e0a8cdso47672c88.0
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 13:15:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797282955; x=1797887755; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0bFqCfktInIVylhwphRnZiEufJ3PUuLAOeKjFXRJa84=;
        b=evNeEghx8JzgPsyyd8mZqV0P7ofI6g5a4C9cE9zIg+LCKHDCBt894TNpwyHnKjOBgE
         gPOElUvl6cUFYl5Id169gHqQQjkfwPEWCwEdh1y+Wy/YLm28XPZSWs37g1khov455LC2
         DiCqrkdjWfFGWLGybT2/sw4VGyNhsCuUgP85Y=
X-Received: by 2002:a05:701b:2306:b0:15a:4155:3d9d with SMTP id a92af1059eb24-1b6252db963mr6007897c88.31.1797282954506;
        Mon, 14 Dec 2026 13:15:54 -0800 (PST)
X-Received: by 2002:a05:701b:2306:b0:15a:4155:3d9d with SMTP id a92af1059eb24-1b6252db963mr6007862c88.31.1797282953722;
        Mon, 14 Dec 2026 13:15:53 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b62212396esm25698911c88.5.2026.12.14.13.15.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 13:15:53 -0800 (PST)
Message-ID: <bbf281cc-3303-43c9-b400-3a8abe26c824@broadcom.com>
Date: Mon, 14 Dec 2026 13:15:51 -0800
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
Subject: Re: [PATCH net-next v3 1/5] net: phy: broadcom: Report failed ECD
 pairs as unspecified
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, nb@tipi-net.de,
 bcm-kernel-feedback-list@broadcom.com, andrew@lunn.ch, hkallweit1@gmail.com,
 linux@armlinux.org.uk, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, richardcochran@gmail.com,
 michael@walle.cc
References: <20261207194640.1454021-2-florian.fainelli@broadcom.com>
 <179693205793.3148.17752253012768052400@kernel.org>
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
In-Reply-To: <179693205793.3148.17752253012768052400@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 12/10/26 11:47, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 1 · Low: 1
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] In drivers/net/phy/bcm-phy-lib.c,
>    bcm_phy_cable_test_report_pair() now reads the per-pair ECD length…
> - [Low] In bcm_phy_cable_test_report_pair() (drivers/net/phy/bcm-phy-
>    lib.c), len = __bcm_phy_read_exp(...) returns a negative errno when…
> 
> --
> 
> net: phy: broadcom: Report failed ECD pairs as unspecified
> 
> This patch makes the Broadcom cable test result handler read every pair's
> ECD length register. If the register holds the saturated failure marker
> 0x47ae, the pair is reported as unspecified and no distance is given.
> Otherwise a distance is reported only for OPEN and SHORT results.
> 
>> diff --git a/drivers/net/phy/bcm-phy-lib.c b/drivers/net/phy/bcm-phy-lib.c
>> index b64beade8dd93..94b9ef6e7f533 100644
>> --- a/drivers/net/phy/bcm-phy-lib.c
>> +++ b/drivers/net/phy/bcm-phy-lib.c
>> @@ -722,21 +722,28 @@ static bool bcm_phy_distance_valid(int result)
>>   	return false;
>>   }
>>   
>> -static int bcm_phy_report_length(struct phy_device *phydev, int pair)
>> +static void bcm_phy_cable_test_report_pair(struct phy_device *phydev,
>> +					   u8 pair, int fault)
>>   {
>> -	int val;
>> +	int code = bcm_phy_cable_test_report_trans(fault);
>> +	int len;
>>   
>> -	val = __bcm_phy_read_exp(phydev,
>> +	len = __bcm_phy_read_exp(phydev,
>>   				 BCM54XX_EXP_ECD_PAIR_A_LENGTH_RESULTS + pair);
>> -	if (val < 0)
>> -		return val;
>>   
>> -	if (val == BCM54XX_ECD_LENGTH_RESULTS_INVALID)
>> -		return 0;
>> +	/* The failure marker takes precedence over the decoded fault type,
>> +	 * which cannot be trusted when the engine failed, even if it reads
>> +	 * as OK.
>> +	 */
>> +	if (len == BCM54XX_ECD_LENGTH_RESULTS_FAILED)
>> +		code = ETHTOOL_A_CABLE_RESULT_CODE_UNSPEC;
> 
> [Severity: Medium]
> Does this rely on the hardware rewriting every pair's length register on
> every ECD run?

The hardware refreshes all four length registers on every ECD run, so a 
leftover 0x47ae can't turn a later OK into UNSPEC. The comment now says so.

> 
> Before this patch, the length register was read only for pairs whose
> nibble was OPEN, SAME_SHORT or CROSS_SHORT. Those are the pairs where the
> engine had just measured a distance. Now it is read for every pair, and
> 0x47ae also overrides an OK, INVALID or BUSY nibble.
> 
> The start path doesn't seem to clear the length registers (EXP 0xc2-0xc5)
> before a run. _bcm_phy_cable_test_start() only modifies ECD_CTRL:
> 
> 	mask = BCM54XX_ECD_CTRL_CROSS_SHORT_DIS | BCM54XX_ECD_CTRL_UNIT_MASK;
> 	set = BCM54XX_ECD_CTRL_RUN | BCM54XX_ECD_CTRL_BREAK_LINK |
> 	      FIELD_PREP(BCM54XX_ECD_CTRL_UNIT_MASK,
> 			 BCM54XX_ECD_CTRL_UNIT_CM);
> 
> 	ret = __bcm_phy_modify_exp(phydev, BCM54XX_EXP_ECD_CTRL, mask, set);
> 
> The BCM54210E init sequence in __bcm_phy_cable_test_init() writes
> 0xc7-0xcf, 0xe0-0xea, 0xcd and 0xef, but not 0xc2-0xc5. The BCM54140 RDB
> path (bcm_phy_cable_test_get_status_rdb) has no init step at all.
> 
> Suppose the engine leaves a no-fault pair's length register untouched.
> Could a 0x47ae left over from an earlier failed run then turn a later,
> valid OK result into UNSPEC? Could that repeat on every test after it?
> 
> The commit message says the nibble "may even read as OK" next to 0x47ae.
> That would also fit a stale register. Could the commit message or a
> comment state that the hardware refreshes all four length registers on
> each run? Alternatively, could the start path clear them?
> 
>>   
>> -	ethnl_cable_test_fault_length(phydev, pair, val);
>> +	ethnl_cable_test_result(phydev, pair, code);
>>   
>> -	return 0;
>> +	if (code != ETHTOOL_A_CABLE_RESULT_CODE_UNSPEC &&
>> +	    bcm_phy_distance_valid(fault) &&
>> +	    len >= 0 && len != BCM54XX_ECD_LENGTH_RESULTS_INVALID)
>> +		ethnl_cable_test_fault_length(phydev, pair, len);
>>   }
> 
> [Severity: Low]
> What happens when the __bcm_phy_read_exp() of the length register fails
> in bcm_phy_cable_test_report_pair()?

Agreed. The helper now propagates the read error, and the status 
function bails out.

pw-bot: cr
-- 
Florian
