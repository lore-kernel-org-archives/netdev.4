Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666964;
	b=ewv7Cs8QFkfSZNTeSDXma487n7iWM2fCrPe0/5FMKs4D8efz+geeud3AZTOM0ejb+KeU
	 UCz3H5wEbD1n5Uyc1l0w7zlKMwGopRK7gk6BAUYJzg8GlQ3Uoc5KxbTXmQoqGkNXdRvBH
	 z3bbW2o0GKLW9aTYhI5O8bVamwulWvnM7SNHvRZH3xdFlbkYvwKeXkWbOoF5R9uZJ8Eyt
	 lqfKrFkmJ7uEmRW/pcswOkaz6j4LvJ2j8iHw5UHOLj1EDHeGxxSPyP2SKnxU8ttnyJ8eM
	 Yt0/D+8uFTrVDNBl6zLLR5RY+ivQyspSdUPC5fGG/mrEVrM1IIarBIyv/X2K01cve0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666964;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=wyZ0BmlYvw6ieMn7/VCK4h81amRaXhNxb+YtiE1bxkg=;
	b=CVw+6+JfZjq9SFN2xeKquyFxOxQoDJvPVaw4jHWk4Y6+z1tcDNtjdayGnw1/G/198xaB
	 wpcWfAUOKNgtqND2HOfs+/8fejUxnaFMBlpTEPak/ik7y4umaVgZJ/weYdJ/61FQbvzrh
	 SP0NC3JvFpqUNBIR+JPCEY3zs9D6ACttoqRzUCGifes498wwKDbz20BYgN3DnOC8ACR6v
	 xNVYjRSwlHkSAKZuxts1p+Q+YnDiv97AfXiRGBed8xKMSrCULhnAI1RCsQFTBhkTgI4S0
	 sTkKy8MMfO4olKRPnFRXIsJ7tqKY/5ORDHZMAtvRhkEe9et18xDuOkLSJCpY8jVIOtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="L2Q/twyC";
	arc=none smtp.remote-ip=209.85.216.97
Received: from mail-pj1-f97.google.com (mail-pj1-f97.google.com [209.85.216.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFA13606A688
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 18:09:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFA13606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=L2Q/twyC
Received: by mail-pj1-f97.google.com with SMTP id 98e67ed59e1d1-3b54096b2d0so2491000a91.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 10:09:23 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796666963; x=1797271763;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=wyZ0BmlYvw6ieMn7/VCK4h81amRaXhNxb+YtiE1bxkg=;
        b=wf7IvANj+iLAY7OL+XEYUEV/a/2+zJrNaKAQj+eqWfVMZLUKtJe9QalQZVvXuSJbpk
         ScUONp76ZECoO+sZqu2KrcLvkDT8VovIosiIukXHHDoX1b1IcVLJIMUaDHyQaoh1jWpS
         GTB42NqsoYkp9mo4jTybHCp/D+uNXeUODQx+WNuq//3zZyK0dNVq9fePgNPPpwSkPohi
         ceF1Zn96q4HLCh3muA+0XhqNtICm8XXUj/uI1gdaER33Y0kGk9gDfUcb5IZacFCQwZb3
         mUiVfJlGcEs9cZ7CHGhH3oFfSESfgKOVr4l3gsQCW1BhbKsOCWguRUl/p0EV7iThJE/W
         UjoQ==
X-Forwarded-Encrypted: i=1; AL+hErEaxRKeOVF5dVxLSKrJ9JYL0L6TW/UutEiSHaDwztv1gRQP6mD4AGrZ427M7hLQX/y9EcgK6bI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGaLCwg1yPy5kJQVVjKuiJ2iY04FKB2qU51dYqvlzsOzaIsgdDw
	doUP85A0hdDF/tKrUfNc4XqKe/ZONPGTg6aS8SNf/J6+3ngRryWPh1dGJfKPjufuywYw1iAH5K9
	att1Ku13BvfLknALYxITW5YeazNBqSAN6PwRA94e+Up0mEA6oQdrHnMV2F69XZhmfi7swX9kZaW
	KnJejbSRw++YV+NW6oF6udFHpxBQ4qX7jJ4cZuxJ1pHO37kD1IPZ5a8FAMfHWZOrHPtxFYlIoow
	FDzkPQr4+vvKLDZ
X-Gm-Gg: AZFdTZcSuaRafmTteWV3heLjxB0cc8ephoPrm2uPIxLbiqiQcWhnwpCjirnLRXgsbZC
	krZlddF5KEjjULd26DzSvK7ylDumLYII2Y2gQt3QAq3WdLMrPFbZlzMMWWvOVIyRK/nFxd6vDwM
	yqNoyraNurNZhWqL3Zt19wdJJ9Z934lK+R42M3BmRyJr1E496JO8dspDqbIVllZosKPV5h+VcrB
	kTC6bgtfYtz4XmQL0RHbPmFvYsUAu7sfYOVD9H1mQsx0hsCWePDNpfTSkaq4Wr4cVctzAlEN82a
	jIkgSs3MNPBzb3ITHAuJN0S1ujaOjcfm/LeM23n4gVLSKs6HlA/RVJm8X5V655rjBE9+OPe9WOJ
	BEb7nUUd7zFuZPwAzLbEPCI/QFmomWKspLwpQycJE1n4AhZfjt4j+wltfeHIVPOId/9qpIdu6B8
	OyIz4k1/qXhT0WbWDWzCDc0GRN1TCGD6XTMPD5I4HC
X-Received: by 2002:a17:90b:5403:b0:3b4:10c3:c1b6 with SMTP id 98e67ed59e1d1-3b5e0651871mr11208547a91.25.1796666963069;
        Mon, 07 Dec 2026 10:09:23 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-27.dlp.protect.broadcom.com. [144.49.247.27])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b84bda420dsm129249a91.4.2026.12.07.10.09.22
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 10:09:23 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8df69e39c53so2862463b3a.3
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 10:09:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796666961; x=1797271761; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wyZ0BmlYvw6ieMn7/VCK4h81amRaXhNxb+YtiE1bxkg=;
        b=L2Q/twyCeURW2dqvv5wBOesqqtS/IM1odPwL93jNCaPTaMZ2WcG7+50iB0IigZW7m3
         wqHi+Ch0W9dCiZWvBCh/DVWP7oJpMDyDEGg0wPnyTN8pd8vGLSHnsfECWoWT31D6AO0g
         CuW6HHxElCqh7qLr8X4cRTKl94iwK9gEb5Xck=
X-Forwarded-Encrypted: i=1; AL+hErHhliBuPykDe9iTMN33PJ4T52aSfp8I2jnd1hQCZuZg1QD0TQJ7JDJedmsgsWLYOGKF3ywBj0Q=@vger.kernel.org
X-Received: by 2002:a05:6a00:a1f:b0:886:3827:c4a2 with SMTP id d2e1a72fcca58-8de2a69ab95mr11068595b3a.3.1796666961431;
        Mon, 07 Dec 2026 10:09:21 -0800 (PST)
X-Received: by 2002:a05:6a00:a1f:b0:886:3827:c4a2 with SMTP id d2e1a72fcca58-8de2a69ab95mr11068570b3a.3.1796666960964;
        Mon, 07 Dec 2026 10:09:20 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e0f450923dsm2728179b3a.51.2026.12.07.10.09.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 10:09:20 -0800 (PST)
Message-ID: <18eaa637-6fbd-4a45-9dac-d2dae6a0868e@broadcom.com>
Date: Mon, 7 Dec 2026 10:09:18 -0800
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
Subject: Re: [PATCH net-next] net: phy: bcm7xxx: add BCM47622 GPHY support
To: Ho Jie Feng <hjf3108@gmail.com>, netdev@vger.kernel.org
Cc: Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, Andrew Lunn <andrew@lunn.ch>,
 Heiner Kallweit <hkallweit1@gmail.com>, Russell King
 <linux@armlinux.org.uk>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
References: <20261207045314.623520-1-hjf3108@gmail.com>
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
In-Reply-To: <20261207045314.623520-1-hjf3108@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 12/6/26 20:53, Ho Jie Feng wrote:
> Support internal Gigabit PHY of the BCM47622 / BCM6755.

Sashiko's going to probably flag that your comment covers a few more 
chips and will want you to mention that here but from my perspective 
this is fine and we can add support for the other chips as we support them:

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian
