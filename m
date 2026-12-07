Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796682761;
	b=ENYu+28+wZ9HJFigOJb2aTv4i5l1Rxd9Dyr8HMrnIgZ5IDQhegJ2DRWQBnFo24Pvosch
	 smlslMlCpc3moaPrpC/vEmm6xQldLW3FfezBQN/60RDys5La1quI5cZlmbDZIwe8lsth1
	 z8aFnMhouU9vTXqjkqQP/6VV6z6fd6/xi+Gh7+0gSpLkHAW22v6EOmjtGtgkJnFUhziof
	 kD70vZq+Zy7Egq+N06wEz6T+Y0oYHrnHwta7ueKTRQoDrfBDMSSrllTYtriE3rqoDu8Ok
	 cdUdAhnZ7d49md1qUn89gEUjoGmBGRpLk1OABePQx/KhJmfEr4j97l3Ehq7S/8C3DrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796682761;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=4XqTlia8Xj9Hdsikh8Kou4pzJo+TcJwpxwcIHJxoNTI=;
	b=Y1ILMlvk6gUyo/KBx1zkv4QJ2oRuEoawXeGYfCjQp07A8LYCb8aSD+dZm3OFhruT0O8H
	 EkcsBf4pdPUIxomXGD2ncO6E+lGBjCC3C7voPBIVvZ/JFet/9hw6eYrcNzEjPh4vDh0fp
	 h2R0AGvE54rAiWkWnYUxgH7anLj9QjF0P/DK7XZY/G9LG9R2JkHshmhu1W/U21LcRjxL4
	 dCaBbkSBOl+f5ouMRT0YhwPLBWi62I4Cza8oxdJpbCQhlyQj4nTucJFdhnxcp48MnkCEi
	 wXbrztYJa0GSXtSKA2ul0HUIICezndYXTkrklhEaehWUeu4L8k74NiqvH7v+oOkcjaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=SCojlZNX;
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 032C3606A32D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 22:32:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 032C3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=SCojlZNX
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so245980a91.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 14:32:40 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796682760; x=1797287560;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=4XqTlia8Xj9Hdsikh8Kou4pzJo+TcJwpxwcIHJxoNTI=;
        b=qbv9HuL66YjE3KiUoYDimKAiHeOkKbCUFR0thOlYtKOo858dUpapsTT8mdCUMOmbZe
         vOEtnAQotzlBedjVg4+AQcOYyGOKNqB2wCFff7+IgmxNXzYs7Cq7qrN/Xzfy9RzT67VT
         Qf8zr9Rwq8bmwFubzB8POHobI6hLgoSNtA5vH3xH+I5VaGA3WhAeGcmT5kKvylgJ1nBD
         DVEUhrniBASDnRdGfH+yGkf8bUXN5ezRpAAfKLXglJ3ZK4XuGYMLS/Zqt41NTHvqsaW1
         U1dflQiK0AyYAiL1TlX8O0xcusR/WD1IzF82EUaW7vyMCAZu+1nkYc5w/OnKEGK4Tnde
         0REg==
X-Forwarded-Encrypted: i=1; AL+hErEepwfym+hmtT/aBssbw92FbOMqnicquxdKJjiX3sFL4n7IEeqiMhMBlj3C19pnsfJ6ehUgWHA=@vger.kernel.org
X-Gm-Message-State: AB4q+uE1XQ2sjdF5B+b3UH87lLmN75jQlWBJ4GIEE1wvpMLS4Cg2A020
	JhQ5GjK8/hN33IRLBuXddoO9CXwsf3Lhgi4IJJiIzYPn4Accc+qADi4/ojIH+ak0s5dHh73G2+E
	+QL6iPEBYDP5nBkexMWXDoGZUZusHLMf2BkM31qisbWUMZSfxT+arZQYqumdhkjBRbv+VY7Kjjt
	sEb0Wt1mll+AWqKhygdle3rzY6n0SyTW+ry6St0VFJN1Xarxn5+u1ab814hyMt4WGhSOB1Gj5Uz
	ZVm7tPxSd8cFF1E
X-Gm-Gg: AZFdTZdYd9G5wTe50tVWJh8YBUhti+bLY/4Wa6dwEDjmwislipceQpLvgCjKiQ1JWcS
	tfIC21v79cxP8i9wcH+8Zjpm/rHh2YD0N/lvWM1Z/n9+NqDWpBnpOZZfD4mIFcSqnHqrhmjhIqQ
	v3DBkrOtMQg8Vm0UH65qLMjuKjxTvwEmeQUZOv8myTAtkQQ5ziuk+p1+8DCDRamLke8xDLbWrEr
	X8VrKtMD9S/zwMuGZrmkMufOEYqLQ3x4Qq2VHQn04Fmkf2D6355wRzAAUAZnsm5Vgjb/M6/AMBT
	4iTQMlN5zZWXUay3aLnKlJhXU8T1+7a4xas9MT+xA6PZ7Od5LVKm/f6Sm2QYHa8ZMhZwtC5kfsb
	IEQn/v6KxHUKZTTSDdj8cOBNu7j83DW6oLWqJi1hoIZMkXuPcKCOXb11Bg+ascPara8dS78yLjK
	R9Lh80d96oGwsHJkAnlxAZMTbSRnTOZOJBhGTDJ6fU
X-Received: by 2002:a17:90b:534d:b0:3a0:d7f2:5a58 with SMTP id 98e67ed59e1d1-3b84bd0d811mr615145a91.3.1796682760329;
        Mon, 07 Dec 2026 14:32:40 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-27.dlp.protect.broadcom.com. [144.49.247.27])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b84bddce9asm448608a91.7.2026.12.07.14.32.39
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 14:32:40 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b626b43b1dso314194a91.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 14:32:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796682759; x=1797287559; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4XqTlia8Xj9Hdsikh8Kou4pzJo+TcJwpxwcIHJxoNTI=;
        b=SCojlZNXNhuOnj6ls8yDkxk4NoCDdm4hEd34aV+VuL/Dl5lsTljwHeFC2Bj8W/Hr1b
         GHfEhVel9y4qX2txHvxCRrtX0a35aAKYYfiZIGiYaK+K9FLEPE+Qn5q1RCMNnwR747I8
         T/WTxtes+AHuQBKreoPBnEYtJ3CFvGEAZ5Ai0=
X-Forwarded-Encrypted: i=1; AL+hErFBvCLI339NLp4HUYYTh8odq+uJxyQ2dOwxhLhqzIqxemxHZAA6ne1VittRuMgxDtifhk2mPxc=@vger.kernel.org
X-Received: by 2002:a17:90b:4d05:b0:3ae:3b3d:c617 with SMTP id 98e67ed59e1d1-3b84bd66e51mr521430a91.29.1796682758727;
        Mon, 07 Dec 2026 14:32:38 -0800 (PST)
X-Received: by 2002:a17:90b:4d05:b0:3ae:3b3d:c617 with SMTP id 98e67ed59e1d1-3b84bd66e51mr521413a91.29.1796682758176;
        Mon, 07 Dec 2026 14:32:38 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd54115sm1059428a91.14.2026.12.07.14.32.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 14:32:37 -0800 (PST)
Message-ID: <4184e088-dc16-467d-a919-aae2c5e7ea2e@broadcom.com>
Date: Mon, 7 Dec 2026 14:32:36 -0800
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
Subject: Re: [PATCH net-next 3/4] net: dsa: b53: Allow 2.5G on BCM53134 IMP
 port
To: Wadim Mueller <wafgo01@gmail.com>, netdev@vger.kernel.org,
 Jonas Gorski <jonas.gorski@gmail.com>, Andrew Lunn <andrew@lunn.ch>,
 Vladimir Oltean <olteanv@gmail.com>, "David S . Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Russell King <linux@armlinux.org.uk>,
 =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
 bcm-kernel-feedback-list@broadcom.com, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261207221352.64396-1-wafgo01@gmail.com>
 <20261207221352.64396-4-wafgo01@gmail.com>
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
In-Reply-To: <20261207221352.64396-4-wafgo01@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 12/7/26 14:13, Wadim Mueller wrote:
> The BCM53134 IMP port can run 2.5G SGMII, e.g. to a BCM6755 SoC.
> Advertise 2500base-x for it and force the 2000M speed bit like the
> vendor driver does.
> 
> Signed-off-by: Wadim Mueller <wafgo01@gmail.com>

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian
