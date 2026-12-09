Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796840727;
	b=uThIgwGIk0nTgE1xBtklga8ReoMTkIPM6LzkVX5byDH4pFIPAg9FcWDV2sKkurceMAbV
	 +LDKsxJf4Zk4/ABz9iLGieWfOzta34l3g4w9VzPIzj3DN+VrmabXeMxHK2U8lbJSEur8r
	 WaA3JEaOPW6UP0phxUwUEotMcEnaoLQE5lXf03Q00+5FNzBgGuAqTeQOmnYK8no93CFhT
	 5mQXT92h8dqHC72l28ZTugVh8y+dLCnUMUcbNwuWSF4h9P84n22J54Bl1bntcP5e0hZS1
	 8sATF1CSJhtVQdB9FJVCKZtXJ1RQBujOIDT2H8D4rIEioLcalX6nADPJDjjNQgS9lrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840727;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=W3QH7EFqCiNnyYvHChwI3cr2TNvxWxpf0n8BTDtMgYY=;
	b=WPGpYKQeGiAOL3zaP66vPQ7X9RsJnHYfWQu/OVtOB3D6xFACwooNFiS2LBXyVdb1xA2j
	 2aDKJU3gHTsm82IavpacTaDkOYLcWL0vQ+wO912yf6PCNxBKIv0zB4qcslqDJ5Q/DuqnO
	 2Y8ksdgousddRzaixOaTGetmCgfvh79XFU7l544OPoQKuH/IbuxMKpynWYKD8fXgwmerm
	 HCJjrMG0DgqTyyEeCpSOSKSOq9evNCfMxgSWFtdY4tPkqrGn4K3zCQvbVL+lUQRvl7+JN
	 6LcLRb0M3W85IwHGbZgbUMRE7XgbY77w2V35cLySxJxiIjpqjoWayeUg/K6brEXGSTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=YupB7HxI;
	arc=none smtp.remote-ip=209.85.128.226
Received: from mail-yw1-f226.google.com (mail-yw1-f226.google.com [209.85.128.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7700A606A31A
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 18:25:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7700A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=YupB7HxI
Received: by mail-yw1-f226.google.com with SMTP id 00721157ae682-8b5e346b658so14310157b3.3
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 10:25:27 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796840726; x=1797445526;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=W3QH7EFqCiNnyYvHChwI3cr2TNvxWxpf0n8BTDtMgYY=;
        b=ZPA2orQrByhrQqwzUVewLrp4Rw9hY9Xmn0mrc2PETVHQCbeNv9IrAtNAXS+UEAKB9b
         xJLDVaREYc9sngMNc5r/mqvJWhTPT9eNMKYj9PKQNk78raRC8Z7CJphmrr8H6zNZW/Rz
         8NedML70SxCL4fAW6ICquiQtCn5tVknmtfBGl3kNuFa+KUM+vNoYCUnOzoH9Ru227DBu
         E5bjdTArukPTL/bvTkq5F19nECcd7KEmMTZ+KwhemrVRjv4bTUMjxwj0BAWmm3bFS5ib
         IKrmSx/KmDJmI8abPasHVuwwTprZyYZrgmpGLjqYoy6/pQmmE4OKvl9EVAj3rFBYCFvt
         gzuQ==
X-Gm-Message-State: APuU4Z8y8OScxfRqhLWRqlV40xGsR5rDjdDZcsrhu1Dey0DAioUNRrM2
	w6utljyYjczyxrnyJMhUpJyy8PjZ3c7aB6PzXc9v0Mavka8Efk7BzQyBlCXycOif5eiE9yyP8O2
	VJAzN79esKWxEn0JJuwSkCQYrQ4gZki69/f0a1sKF+rDFPmFo33NAeeuY623JBmhkC+l8SYRF29
	1sEFITOmsvEl26ABG8OJ2b7lYBbnazcdBgcAAXb782FDFAEiouxVyEAfGViKX+NhNgw3NHtqZMJ
	cGN5WIyRmraXbw8
X-Gm-Gg: AZFdTZfvVjwcFCypJBK4ZUrw4IxjUCVDBbjkBmeqnxTbHFyP/vx7TJFWYnuckyk3w+v
	4+b0whUCauOjnLtRtJDucOR4OX4iVCV4QRzgcojTqRd0EAjIU5gXFchQ5TD2TccwnIH8tB5A7WR
	p7J8uE/uN00yrHwrkRdVAh1X//0N69n02OgE/HCh9QxfAzHuZHstjQ5hPLcmZMyyt5zPI4CxmiN
	2SPoJi58KSMHJXcoaDODwUxbUOKktuHO2xN7KFagdhb7S3EjC8i2t6vX40sDMGhgVH3Z+CaCMf7
	LmwOXE3/7IGEqbmecYRa8yQIkwevE4OpX2c7IQJ5HBThr9YwJBowW1Mz7C9dK7eaW13YXC9aQPC
	U1bhjxg6lidYODxDvphHtpQfBeZP+VNuh1KKRvWjDcvftcJjMJZz+XuafINhwysiTJFNXGEPoNY
	ZEAjlFvOU5o0YUKy7uTLpwgMYhvrEKKEYtwDggv+rtMhY=
X-Received: by 2002:a05:690c:f91:b0:8b0:ac9e:14e8 with SMTP id 00721157ae682-8b7358b286amr22551807b3.7.1796840726459;
        Wed, 09 Dec 2026 10:25:26 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-125.dlp.protect.broadcom.com. [144.49.247.125])
        by smtp-relay.gmail.com with ESMTPS id 00721157ae682-8b736693f52sm178207b3.39.2026.12.09.10.25.26
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
        Wed, 09 Dec 2026 10:25:26 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f2005ce21so252776185a.3
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 10:25:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796840726; x=1797445526; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W3QH7EFqCiNnyYvHChwI3cr2TNvxWxpf0n8BTDtMgYY=;
        b=YupB7HxIDsmuu3Kfl+AV6KC+MD5UOV/XQ9pyBHJVw/mDQ/pw+5mRmse6yuSf4g94FO
         yarbkOflZAh2KW1ujXfIEWYYtG0TbeXA2hUX7gMcsx+9L1P0l3yaypYVaOhygvOVydcL
         pZd9nOl9oQewS1SaZfICyLvwXth8svPOiWu4U=
X-Received: by 2002:a05:620a:4510:b0:949:569a:a3ed with SMTP id af79cd13be357-94ac2ebf635mr639852185a.1.1796840725755;
        Wed, 09 Dec 2026 10:25:25 -0800 (PST)
X-Received: by 2002:a05:620a:4510:b0:949:569a:a3ed with SMTP id af79cd13be357-94ac2ebf635mr639847085a.1.1796840725272;
        Wed, 09 Dec 2026 10:25:25 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac4468542sm240166285a.37.2026.12.09.10.25.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 10:25:24 -0800 (PST)
Message-ID: <be141b5c-cd67-4811-82ed-db16b90b1c41@broadcom.com>
Date: Wed, 9 Dec 2026 10:25:21 -0800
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
Subject: Re: [PATCH net-next 2/4] net: dsa: b53: Get reset GPIO from device
 tree
To: Wadim Mueller <wafgo01@gmail.com>
Cc: netdev@vger.kernel.org, Jonas Gorski <jonas.gorski@gmail.com>,
 Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Russell King <linux@armlinux.org.uk>,
 =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
 bcm-kernel-feedback-list@broadcom.com, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261207221352.64396-1-wafgo01@gmail.com>
 <20261207221352.64396-3-wafgo01@gmail.com>
 <2e1563ab-3833-4fa9-9ae6-341829d9516f@broadcom.com>
 <20261209081407.26294-1-wafgo01@gmail.com>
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
In-Reply-To: <20261209081407.26294-1-wafgo01@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 12/9/26 00:14, Wadim Mueller wrote:
> On 12/7/26 14:31, Florian Fainelli wrote:
>> This is a pre-existing thing, but the GPIO could presumably be on a
>> sleepable bus so we might need to convert this to
>> gpiod_set_value_cansleep().
> 
> Yes. The reset runs from b53_setup(), so sleeping is fine there. I will
> use gpiod_set_value_cansleep() and msleep() in v2.

Thanks!

> 
>> I was concerned this could introduce a regression on BCM47xx systems but
>> those set GPIOF_OUT_INIT_HIGH and using gpiod_toggle_active_low() does
>> what we would want.
> 
> Thanks for checking this.
> 
>> Since this switch is likely on a MDIO bus, the MDIO core can already
>> claim a "reset-gpios" GPIO, can this conflict with your code here?
> 
> I think no. mdiobus_register_device() only gets the reset GPIO when
> MDIO_DEVICE_FLAG_PHY is set. The switch is a plain mdio_device, so the
> core does not touch it. mv88e6xxx also gets its "reset" GPIO in its own
> probe. On my board /sys/kernel/debug/gpio shows only the b53 user.

Ah indeed, thanks for the reminder.
-- 
Florian
