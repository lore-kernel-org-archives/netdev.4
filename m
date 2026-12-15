Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797293594;
	b=z4KjdiMbwz4cqIr+BxyPQAwCVJ3FSTcmYzf2eo/JdJeo/AbkzjIThRDfwnHXC82h4ghf
	 ZWVe0q7F80Mq1WZ4W/hEHFAjqJQRKXEHBNhjsoFHUEZIjv9+AFUGs5FF0rpN4W/XM3wqu
	 B42PP/NLbWljHYvHhqF2HU4Z/Ykbb71a5Ox0XHV7z0vwAiCLamTo2cdQ33rnK/DDGSBEC
	 JaLoQmok/fqLN/w5bFDf9eMv0BPgJXVAje7o3zZa7MqimUNYYd/Yvbt8b1TB1K8jKfDOT
	 rd+x1S+zMob4rq9PF0T4Qk4SZ+jLP2ZDIvex4Iq9z+qhxxbI6/84AyIrHoyV0FR5epQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797293594;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=POaQzNUw82mJnvcBHWCRx/HQIfdQcnC67zxoFX47suw=;
	b=WgbaK9fRevkJ7BDjEeIV2IrB6kYyqse4aT2gO8RZOliSxZopkLH61FhQWoPkyoC1EOpH
	 Y0WaF8Q1bE+NtBa8GzHXDYvWokGc/hHLQjJ9J/WmouOM39m3GZoiLeMVwtaScXAk9OqaK
	 q8lZbjvHAohKiB9IgqqS+uqlxLbWzvXeYLr1iloNNMSF4o6BcR6LG8dcLzO4Mi4RD3aTw
	 C+GPSjWCW/JJHTTJZ3Eq2p2FQkuj2hfNa1G/+I884xnxu5lZxNeHcWVnh7b80/JnIrTP0
	 41iZuFgFMnlJNUdYpo9itZ+PlbOR2metRynnXQv1ucwZPJiUaTcdWaNKNlhvTC5DfYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=IOSM+JN3;
	arc=none smtp.remote-ip=209.85.210.227
Received: from mail-pf1-f227.google.com (mail-pf1-f227.google.com [209.85.210.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16936606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 00:13:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16936606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=IOSM+JN3
Received: by mail-pf1-f227.google.com with SMTP id d2e1a72fcca58-8b4c8b51b58so101403b3a.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 16:13:13 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797293593; x=1797898393;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=POaQzNUw82mJnvcBHWCRx/HQIfdQcnC67zxoFX47suw=;
        b=a+icYkCO65vP696CpguL43EP+HLZ+MJAx4gzz5caEeLLTyw/LrqccoxdAc1IJzoiWW
         ZNa0NDbsl06FL5VyUygND7dhn0+XYh7jcb3CW7OX0w06lBxrByKvt03MroV6d6kRLkpW
         ctlc86ujTVMqz+VR3sN3IfVjzJDI+vFeWR2YDSXnZSTXigZzvseaevYwjo8IYiwTJYPU
         mugojMcT3/OCc/fsgtedCwGGdbjM8R8tJQmyJObAubJLFJqPCy4RrHr+3Qxb1f9Tj7j/
         wBoB63PQjKH/cpzzIDdGkr9nItKEgUEgxMaXDGA9bRIteH7EdKgB5USpX3um/P75fvlo
         1u1g==
X-Gm-Message-State: AB4q+uEC3SEHuYEPjEmy+m+UM7we9cbNqGOAeG0piPIIby2onL1BZZK7
	4v3qwsSf/DqLBNWdBwDBkjSpQoVOaALuz1Co/mvfA0SMLJCY6XU7f/wkhTjUGk0slRB+D4H9SBU
	aD/HbA698iNcKRniNiuZing5CNnv0Sskn8fz3ANZdPVIV+h7MC7RCPPd+tJsmEiKGl9Vnegvlx3
	KONL+bevZJwRRCwUbDm1nadAZl0qFWuMsXYTOA9m8Fo9ezbpCSpWixBSMhDeXghf1iHKGBH7v0K
	F+4dV5e5E53h4hU
X-Gm-Gg: AZFdTZcld3JVZbYiyWxuMEppA+Avk80youB2N92Y+ce3JTfgDMQiRA8MLfG7c5XOu34
	kr0OMFLnLnlgpfZlhWLunb2hpC8G8koSt0JwDy15grlkj4g8SUiGctZVOInG8bx3lUEjDMbUVH9
	S90/vAEc7CJXHYNJdWdQFBfP/j7M8qTrmAepzMitJs7tuROUZcbQBpwXPjwnJR5P8TnxdACPnO7
	PZXgBlQTWopjGLd+/bTAuJeXqf3ZTIZOeVMx+m7hK1C404Uw78i2A/zAoLn6b8hCR9dVA7tGidv
	MRKerBUmpUx5pCAyYzOQZLcYpPDmCHSQBzXN05PB9e6+QXoLsIFfhDFm8R9v1DyQSqPr5DrIqRW
	+h94pmkdSL3LdC1bgCVUmfm+iv457pqorRK1t2+30PA9z50jYlMG5j84KrbRPIgkiNu1Zj+i8Tl
	TpPaDjhspPkxzMv3Zhl61kV9rhVWanE7/G2Yn5RE4z
X-Received: by 2002:a17:90b:3f90:b0:3b4:d22:8600 with SMTP id 98e67ed59e1d1-3b8e9fdcc0fmr7756079a91.18.1797293593372;
        Mon, 14 Dec 2026 16:13:13 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b934ba3558sm42008a91.5.2026.12.14.16.13.11
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 14 Dec 2026 16:13:13 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-389f9109379so386858eec.0
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 16:13:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797293591; x=1797898391; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=POaQzNUw82mJnvcBHWCRx/HQIfdQcnC67zxoFX47suw=;
        b=IOSM+JN32f30iWBy5B0eWJCiVFKadKpEGaq3LCBlwybBPnJPti0+Py7aYQIYN9D2Nd
         Xti/g+xMNC6lF8YZBg26evPzQ/bqYnD65o7KrETHhGwBCBKVLypr3zBgXHzy4/eoPIWO
         VFIkGMmujWsd+UXOvp0RgfjhU2vjW26GUlirE=
X-Received: by 2002:a05:7300:8184:b0:387:3d9a:d2d4 with SMTP id 5a478bee46e88-389fc93d683mr9771722eec.19.1797293590757;
        Mon, 14 Dec 2026 16:13:10 -0800 (PST)
X-Received: by 2002:a05:7300:8184:b0:387:3d9a:d2d4 with SMTP id 5a478bee46e88-389fc93d683mr9771670eec.19.1797293590049;
        Mon, 14 Dec 2026 16:13:10 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a6510esm412631eec.24.2026.12.14.16.13.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 16:13:09 -0800 (PST)
Message-ID: <747758a2-d766-49c0-8a48-fa91a96c2b04@broadcom.com>
Date: Mon, 14 Dec 2026 16:13:08 -0800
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
Subject: Re: [PATCH net-next v4 0/7] net: phy: broadcom: Add cable test
 support for BCM54210E
To: netdev-bot+sinfo@kernel.org
Cc: netdev@vger.kernel.org,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, Andrew Lunn <andrew@lunn.ch>,
 Heiner Kallweit <hkallweit1@gmail.com>, Russell King
 <linux@armlinux.org.uk>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Richard Cochran <richardcochran@gmail.com>,
 Michael Walle <michael@walle.cc>, Jonathan Lemon <jonathan.lemon@gmail.com>
References: <20261214235642.3644989-1-florian.fainelli@broadcom.com>
 <179729296442.3294.5986723435392156237@kernel.org>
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
In-Reply-To: <179729296442.3294.5986723435392156237@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 12/14/26 16:02, netdev-bot+sinfo@kernel.org wrote:
> Hi!
> 
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
> 
>   - Whether the issue was actually triggered, or is only theoretical
>     (e.g. found by LLM and not proven at runtime). If it was triggered
>     please include the symptoms, like the stack trace or kernel messages.
> 
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
> 
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.

Patch 6 fixes an issue that was spotted by Sashiko during the previous 
round, the issue was not triggered in real life but is valid.
-- 
Florian
