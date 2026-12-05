Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796440935;
	b=Jabs2JChPneefXg/saONtLhvNCwpyC2ZL/4UUl1jhxMYgb8VlvHSsxMmxrRAboN05WSR
	 YGAIs1lLo0NByfehnnRq6uWbE2I9cDRY+wZhf1lNy/l2Kzb/nTzOgIonhbYEfv7YDVpb/
	 2Ru8vhKR9u17sJgzsJQ3OtOsbXEaZ3FYexNkrm14CMUZ5CflwSseHWeFLRjWBUYxQEjms
	 26dsyTET1xV8PcysKeplYzMvQfKBG3IeHHd9k9ciN4CIQ2yJzFidn+opXjY9We4wly5gX
	 hmMzjwsRcWdpkrG6Y+Ofo29lioLjJUOj6LzbUZeW67OyHup/HBWScb+AgC/cpJSD/Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796440935;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=okQ+xsFSfmwy7urMM5LzBFW/7u7BsoxDcUOdDA2HXi4=;
	b=k0v6gfDvzks0Q95sdujYTDxiFElXU0b0sg+GOo6aPcE+b230vpGWK9GerytxDcrHssj6
	 1DuzPbauuu3rrKekS0yNP8PzUXWhPavgkC3DR1fMt5jtL7UjXe9OIMvpmQzwyDqq0GOLS
	 lwq6qrhF4NhzxrKCXLvWEwQxXc3CGJ6u8F2JaQCKtaUEJWNFh6NNUewC2WScVzMcwCRPp
	 O21a2RyNdxY1W9uL8tAKQyXjK4J+x0LGwoEr5kIReV+ougxWwGlo6BnSmlbiiEpvXEwek
	 OFeMs8irr7ITSiHy2blJA1ApDUjjzGQJAYQ0AG3OjeWEkVkdIVtAykAv7sZ3my1I06g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=TQF0+FF9;
	arc=none smtp.remote-ip=209.85.210.225
Received: from mail-pf1-f225.google.com (mail-pf1-f225.google.com [209.85.210.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4350A606A32D
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 03:22:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4350A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=TQF0+FF9
Received: by mail-pf1-f225.google.com with SMTP id d2e1a72fcca58-8dfbecb6b2eso48720b3a.3
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 19:22:15 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796440934; x=1797045734;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=okQ+xsFSfmwy7urMM5LzBFW/7u7BsoxDcUOdDA2HXi4=;
        b=RT5D27cn3S1j8xvWwoh8tcVLp0KLKTQbYKVufMkGYExu7cPnuesDHlPWkgmOORCTBE
         LUrDYUQ0ByZAHL/XBHUoG8WREgOdx3NlSfTEE+eCNlNUGzw5MFqf+Xm2B8MjyuSfUCeW
         BwZ0BQqk2hhPxHg8saLILyj0Soqw5P+FetQwEv5mBEn0+u1bXY3cT7k15VF5wE+0UuJa
         T3mpo8fNmuPj+NVB/1ogSSxung62lbYMgbapyA+tirZ9c2hxmf7RhNckv/Qp2jDMLG/u
         rU8Ho6vN1HfGmpmLp/gRj8frDIo/JMDemJwFLaSQrDbVgZz6MFowiCWFO0tz3WHtz9nR
         Ia2g==
X-Forwarded-Encrypted: i=1; AL+hErFYWoestZ2KcE9qgTJRuA2H4yJwjiIEFBlshJptvV4gpG+lT3bUokgN17zHS+MfKTa89kGwHVo=@vger.kernel.org
X-Gm-Message-State: AB4q+uECDRDfXOZZRjwkCGQqK3bjsCgWHTJnwcAPfHTa7UkOEafy5Ylx
	H3342aaTOsfVItISf07+HZDL5GryveMVg1N1E4aC89Z1xbHBzbBavhbGX0Tdyx+sLdoZR6iEUnW
	a/HbMdjb4u/e9PDMH91Tnoz4d79XjUHpDTBuauvquvCcdVyQ2jovGNnRYn9qNwYQNTR+k7T0DO8
	L/3FFb/9FmHsRMsyhenEMmDPQjh7OnKqfdSC8uDm9oLefwWTp1ORRvelNCMxVhaAEIJo6ukED6v
	nAJvm8AJiFOJ/Nv
X-Gm-Gg: AZFdTZecz7EFTua0/gMByzIsBQ1hLRKotZAIwEdpJ+rp60nKGjUC/lK9rDUqMAryvET
	KLzA/dWS9c/oRvHzH0jMSpoab3AGhiXjqFixDJLQUNSZXcx8DDE7zZYGhrOjU+lt5+m5CBCZMcl
	ISnL1pVDGQdrnKylObc9/+fWGRhMkkhfke17EheFl6e1ipTulJRZTSJPLZdC8qZgUArwoJXw0Xv
	iA+F6nHpOJWynsxge6Pdc2sWcwF1huv3ArvYYG/2IJyeqgh9Dd90o6dTCOAEPrzmYYKy30PXGSm
	dn2EUmKlXgp19DudOSqnBsUmc7zZmPXL108gpAriw5Nvs1n6JX0XaHdjUsjK9dDESKIaej22u18
	uhHHS0SaCAsssfUn8EQjy0vfH2EMg2JqnWc9FbLO6ROz5qANRoMVAqQ44I77OeeiUCRWJdGTKcm
	mKtxrrLfyxuJ/qvffkL2rSbF+MrshWspYsVF89Mdhk
X-Received: by 2002:a17:90b:3910:b0:3a4:945e:bc33 with SMTP id 98e67ed59e1d1-3b5e06d5098mr3716977a91.47.1796440934428;
        Fri, 04 Dec 2026 19:22:14 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-27.dlp.protect.broadcom.com. [144.49.247.27])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b6168f798bsm403739a91.4.2026.12.04.19.22.13
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 04 Dec 2026 19:22:14 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5d5f0e191so2119495c88.0
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 19:22:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796440932; x=1797045732; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=okQ+xsFSfmwy7urMM5LzBFW/7u7BsoxDcUOdDA2HXi4=;
        b=TQF0+FF9EUR9Bs6YGwvFBc3al6NiUeInpiQHTsXhvXSG3NSdVXeXJJKUOd1P4RderU
         ZMrJi+gOi/MlJRQZ2iOn5wdSTa+DPLeMmgv05AOH7q53Rb1Fxnf4TZ3IIIMy0ZZuCXDu
         Om42fZVsx5MU7Siik7QtAfWPkBxyhLm/7c6wQ=
X-Forwarded-Encrypted: i=1; AL+hErEq2boT03OYiGZfOMSn/rC08GgpYFgYx4OXyOcsnfnNAsoHr8hnAEKlzlBwAldPOrdVKO64TIs=@vger.kernel.org
X-Received: by 2002:a05:701a:cc87:10b0:1b5:883f:5b80 with SMTP id a92af1059eb24-1b5d710a31bmr3288241c88.14.1796440932276;
        Fri, 04 Dec 2026 19:22:12 -0800 (PST)
X-Received: by 2002:a05:701a:cc87:10b0:1b5:883f:5b80 with SMTP id a92af1059eb24-1b5d710a31bmr3288214c88.14.1796440931522;
        Fri, 04 Dec 2026 19:22:11 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6451976sm10829381c88.10.2026.12.04.19.22.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 19:22:10 -0800 (PST)
Message-ID: <5d62463a-0a8e-497c-92d1-12b8d513c110@broadcom.com>
Date: Fri, 4 Dec 2026 19:22:09 -0800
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
Subject: Re: [RFC PATCH net-next 0/2] Add Broadcom BCMBCA SYSTEMPORT driver
To: Wadim Mueller <wafgo01@gmail.com>, netdev@vger.kernel.org,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 William Zhang <william.zhang@broadcom.com>,
 Anand Gore <anand.gore@broadcom.com>, Kursad Oney
 <kursad.oney@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?=
 <rafal@milecki.pl>, Russell King <linux@armlinux.org.uk>,
 bcm-kernel-feedback-list@broadcom.com, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261204143652.386911-1-wafgo01@gmail.com>
Content-Language: en-US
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
In-Reply-To: <20261204143652.386911-1-wafgo01@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e



On 12/4/2026 6:36 AM, Wadim Mueller wrote:
> This is a driver for the SYSTEMPORT Ethernet controller in BCM47622
> family SoCs (BCM6755 on ASUS RT-AX56U).
> 
> UniMAC is the same as in bcmsysport, but the DMA engine is different
> (DDR descriptor rings, 32 byte RX status block, TX completion written to
> memory, other register layout). I made a new driver and share only
> unimac.h, like genet and bcm4908_enet do.
> 
> Questions:
> - Is a separate driver ok, or do you want this in bcmsysport?
> - The controller is reset by the PMC in the vendor code. I use the
>    TOPCTRL flush instead. Is that acceptable for now?
> 
> Only one RX queue and one TX ring, no Broadcom tag yet. Tested on the
> WAN port of RT-AX56U.

A separate driver makes sense here, bcmsysport.c is an older version of 
the block which does not have all of the features and the register 
layout is different. We could consider creating a sort of UniMAC library 
at some point to serve all of our drivers: genet, bcmsysport, asp2, 
bcm4908_enet, and bcmbca_sysport.

Are you going to add support for the Archer data path as well?

Thanks!
-- 
Florian

