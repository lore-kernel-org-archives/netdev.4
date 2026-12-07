Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796671550;
	b=2M2t23XDQoD0AeguOKGtIGdriwTqF8qYu7pS0j9qQ1pEVpRjRcKcHOJWcPdWeC0t+QMI
	 qAHZMntyMPrxwTIDQtLj/ySXBgBx2MVRRTs1W8aRNmY5QkfbwQFDe3CsHWDErP2wyv35V
	 RWzwtm1dYFzeBJ0LIhcWhR8fyBDDEZAI7aWUNcOhF0BM3QFQygqcVdkrk9AN4B0oXUiiQ
	 pV5Bdp/DhZ+nDtsZl2Uc4LolSBcuc/FAtkN6exqOcR9MhnTCOVLWVAVjn33EhryQSaG46
	 m85xX//kXmsTu2wEAqD0gkpS1qMYTEcvgPT8aFHnwToXwo7LteB/nl7KORXha7azr+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671550;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=N4KFU55HgIhc3T7Z6ZX+kjAsA6kkZKy6M1KtRKlGz4U=;
	b=L0mO/HS6FKYx2hgjkBRaKN9vxBmQHC882E+c0zUQ1zUZW6wtHccmBGkeuzJsF/HIM8H1
	 RpaU2uiIPgAvsl/L93/aGsz4cFUeGYnmVm0v+S7xDhfEtMIjSaElV8cJvHenzdc6E74XZ
	 y/pb+da40iXjPw6y5yQqx62bxKp0/Ot8yqhWl6vafwHggzsWfuoYtE7ZkALG031TXF0Fx
	 hMsAs4NiHG4/fbyNy4Dpq9X7YvFF8iVwqxTI/Krku9zSrj2tBW4lv9d1zAEt1whN6RzBy
	 oCoVtzprfdInhi1vKyEaNezl51U8XbbYc4hEJEkjMUzfZZXuO1uzyli8KT/qStacsxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=WrWaSjFg;
	arc=none smtp.remote-ip=74.125.82.226
Received: from mail-dy1-f226.google.com (mail-dy1-f226.google.com [74.125.82.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DD2F606A31D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 19:25:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DD2F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=WrWaSjFg
Received: by mail-dy1-f226.google.com with SMTP id 5a478bee46e88-387504e1934so4014914eec.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 11:25:50 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796671549; x=1797276349;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=N4KFU55HgIhc3T7Z6ZX+kjAsA6kkZKy6M1KtRKlGz4U=;
        b=Sv4Qh+47t71peV0oxTsjtbBDmsjgd9Q1Fmuiomi0eFLnIfBf2E1AZT4/tkgfF5Yi6Y
         ypaMP9mgJmlwAum6Av4Hw+KnxRa1+J8/KPpoVCOWImSnYKA20kt36I+vYsubNQQLRxdk
         5VNEAbO/9GVbEvUi6pP5HdF+Mxt0VvDOOSwqngUOZegjcXgAT81L8MkaeUXBOb7l9/tT
         06Y8q3H7lQrEGv1ZW+jgHghJzRfjT3ybXQx5sRCXWn4mmRtFyra5zgDyNEFhbe1rU7IV
         KaTDmGpcDFaMt2ODFsTKXR2B2FLjp7D5VLF2OPCPtwaWUB1qsMn7xcVi9g5moskk3BPK
         tFNA==
X-Gm-Message-State: AB4q+uHbxqKDjUW8U4TG6KwmBcmhGz2ms32N8tDYSsxHRFL2xptYOVZF
	VcGLNFprdskSHm4DYC2P/dtgsu4J+5p83Mf5XRtnUQgvZmMgyIoMRePDKBj8iIRZ+RavrgeQOpC
	q+2Y+mvVe5j6ied9Ne/Ya/iutpAi8vT0na/KigNWhNcgSSCRZw0RpH4I660pPEx38Yv4aoKE9NN
	5b5KeEHbOcFvySG3SVjuh+TcD4hpYvRSju6oP47+/CcS7bk6Rp5pBZaMB9PmM+o6F9RYP++Nwc+
	Bhq4xiWW0Zm6Zot
X-Gm-Gg: AZFdTZcMcYyfTSd3kpOPCzdsc+XLzcxwllBnLE9oQouwVHPghpdvnSry+jtlrwmX2QF
	m4XwJFy21kuuEe45mcgXpfkxEBLAPBV2N2cuAMnLDk74pk27i3FiW9c3YDdJT5NEJ1fn44+xcC7
	4oE51lfsP9+H22GkBC651186JSzBj7lk2qYo31ONaRwEAa9XcsV1ydHc7v1YuuvQqg65BOG8aNv
	vA2D/JGh6g+Fxf2Ef/ZkYzoAcUAGUnpm5oM9DnTIDKkSOydCiiDPgsUMwouBmDEaeAZNAIM+ZAg
	VeQDMVz1WJpyt7ckp8qrl1Cweje/73//5velMP97tocIuWUNOResw/E7FY4gX3E9wjy/azYTzY5
	6XCDGiFfX6SnYUOQH03Fz5vofsliKJDaNuR3/vfFPYHwjwikIVif6b+ApqEoQc9TMZgwfkmkh+S
	MkZAz+lI2/b5hNbPk3IBs2kI0wNY/GnWlsTaaubBiq
X-Received: by 2002:a05:693c:41d6:20b0:387:4c40:b799 with SMTP id 5a478bee46e88-387521e1c46mr11251000eec.39.1796671548967;
        Mon, 07 Dec 2026 11:25:48 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-3875222dfedsm1900178eec.28.2026.12.07.11.25.48
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 11:25:48 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-921246186bfso84309996d6.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 11:25:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796671548; x=1797276348; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N4KFU55HgIhc3T7Z6ZX+kjAsA6kkZKy6M1KtRKlGz4U=;
        b=WrWaSjFgS/YaFfu13uJGALuDIbKLXpRA+5Tp1nF94tRFMFHSrfUEnpxG0v7YN8tNNF
         wDdvbKoqgdypB/C8Nic2prafjfXOUNpwnPmuiXYRQWVr00HahfaJ10Ts1aTdC+wrb6fQ
         HFGkcAk5rNWrn6lc6UKIBoqxyfbA340vKuvbE=
X-Received: by 2002:a05:6214:260d:b0:921:4c11:f6ef with SMTP id 6a1803df08f44-921e23b8591mr178418626d6.1.1796671547695;
        Mon, 07 Dec 2026 11:25:47 -0800 (PST)
X-Received: by 2002:a05:6214:260d:b0:921:4c11:f6ef with SMTP id 6a1803df08f44-921e23b8591mr178418256d6.1.1796671547241;
        Mon, 07 Dec 2026 11:25:47 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e057e439sm96913706d6.22.2026.12.07.11.25.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 11:25:46 -0800 (PST)
Message-ID: <e5882749-efa4-4cde-8c96-72ec60c9e0a5@broadcom.com>
Date: Mon, 7 Dec 2026 11:25:44 -0800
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
Subject: Re: [PATCH net-next v2 2/4] net: phy: broadcom: Implement cable test
 initialization for BCM54210E
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, nb@tipi-net.de,
 bcm-kernel-feedback-list@broadcom.com, andrew@lunn.ch, hkallweit1@gmail.com,
 linux@armlinux.org.uk, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com
References: <20261204233633.3790143-3-florian.fainelli@broadcom.com>
 <179651565415.3148.2665665190321774221@kernel.org>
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
In-Reply-To: <179651565415.3148.2665665190321774221@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 12/5/26 16:07, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found more severe
> issue(s) in other patches of this series. This mail is only an FYI, in case
> you want to address the nit picks below when you respin.
> 
> Low priority / nit picks for your consideration:
> 
> - [Low] In _bcm_phy_load_values() (drivers/net/phy/bcm-phy-lib.c), two
>    comments say values are being restored, but the code only writes zeros.

Correct, the code only writes zeros to the staging registers and 0xEF.

Fixed in v3, the comments now read "Clear expansion E* staging 
registers" and "And clear the 0xEF register", matching the function 
header comment.
-- 
Florian
