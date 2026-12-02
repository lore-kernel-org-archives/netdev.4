Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796254648;
	b=x4UHQFmOPyPZ8s92GfeF9LV5gAtPM09WhUVpJfa1cVN8xEkv5sIwqswY7+11aC2ZojEX
	 PuCr5WX/G/6I7c8cQsQryYS7XyVQg9mo6y3AEZW2nG7TxvLj9gKkTsExwMv9IOc4zbheZ
	 CZUDLPvT7iYUChl+MEbo7sjft6xyhyrzmQrELTv1G/24GRnRVw6k5sMqFG/dZnBn7lKax
	 XIoQ1eqFKZzY0ulv7CcGj1EDcwl7iSq36hhUfYyr2r4YX72koryaKbQt621thckSifTKB
	 kLQRxLqbbygpLrG6yxuKvw2ysdAiqA5sMxIVaF3eHNNTm8wyOeD/bNhn3dV07UkHdEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796254648;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=jkj84597nOoEKgVNqqI0GkweMB8GmTc1LwEoFRdJPns=;
	b=nNH7ayJUcKWbfuLvgmTeUleHH4WXtKcQ4SiMfk4O1yo7Ukhk74gu7VEqeB/wc5w6SqPD
	 u8v0mipchQlDDc4QswrkNDMgKIMn9JJVqu6LpwBuITGRDnI2MULUtxsWP+mfbuz3KC+oH
	 4cd2HGxgdTs5maikhEZK3qCDp+Zti0jk0/b+y+S3JMhwo0x/0D2x1GN+f1BkL/L31HQwG
	 7tFlqfAcr/NKCIn6ytkf/AeqgMbk2HDHfyBiKzYrgn7NGkob+1Ehud9yMhFwTleg1QbT7
	 EHhbXmmOA3TN1x8DFR4++MT9/6JvKSIw+4IJR/xh6Ac2hfOWc7Gfbs5a2SmS7Arz+tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=XVd5zNAy;
	arc=none smtp.remote-ip=209.85.215.226
Received: from mail-pg1-f226.google.com (mail-pg1-f226.google.com [209.85.215.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 810F8606A322
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 23:37:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 810F8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=XVd5zNAy
Received: by mail-pg1-f226.google.com with SMTP id 41be03b00d2f7-cded697ba49so2816498a12.1
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 15:37:27 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796254647; x=1796859447;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=jkj84597nOoEKgVNqqI0GkweMB8GmTc1LwEoFRdJPns=;
        b=GzdcjNvYlKENn+q7M5bccuK684mFJH2G1aWJ3KttmWUku2M9lrFfbac18l9uyYvbh0
         SDb1GNXiRcdpA851hyC9HNNIlj7IuU7KYU67DWcG523+UhUqNVTpHYnvGY7Fk8bvpkev
         njM9qSsy8INphRVqnCymbjJXIBpL+fXvWfVUbU2rSYynQDLAAMWA5ErUpeCCqAdOLQzf
         9uboQTV7gtnAljgiZru9CbBsBdyfYxg6VqvE8J3wu7+qeBozOUfWnoMbd/DkUjvaJ21Q
         g/gsILFwtQjyhJ9C3mYRiukbd6lwoi/9/rm+aaYIZC0j2lVur9rZmaQiXCiO62/dNSyt
         K0yg==
X-Gm-Message-State: APuU4Z9Ek6gbsWgnehUj+FEGq3y+U4aD8B6oRMaGvx/joO2FwS83Mx/e
	q68BA0v8T0nc1nz//vK/CyErf679WvmGkh/J3amCtad31z2WltqeGhMAmhi7xr/PGdmehwhXp25
	U4ZcjfL6mfIvlJsyy/pOFtfmwJmcbf7meKPsBxYt3CKHFtHasd6vWzFJZjXrVtoJvmvXeyobHZn
	nknnUgeAJRnU/qPE4N5wFhXfr/AbJFuvqeb4zdPPD3vtL39UP/gWg1lw2DPeUlijRSa8W0KBeIq
	W1R3ceIn/GXFGjJ
X-Gm-Gg: AZFdTZcw8sgSDMKfKBQKBuP1fafHNyhy3Pl/ND1q5lBUVZuV5C0DDIMRuJ/HtWP3ZF9
	VRECSQOuYpoa/nACRYSYj31FLIL3Dn7dnClv4LLoAWL5fQNd/3XtskwB0zlFFeQp7yQVS8Lk7y1
	qYPb1Xb1442kd84I0Oym56+BTUEVrCJo4q4Htdy3PUO+nDwOqIkaSybkj2Mipwnum+GsJzUqecf
	PH7HtCCP1R4bCTtESApLwLEG9iWnPyr7Cvf3uCEwgnHMHhVTW9VIf8SFgdJlGrOvlEONuENxUsb
	tLA1/ITM/VJk9ae5A18Nr8Fb+OlUOn5tuzrs89DFaHR+bf8jrZEFwrJ385qeCaKkRquX3hXeHU7
	POHCFvl1lx3jPBr6RcG0SL1N4h2DViKrs1yf2t8LrCOs4lECg+peH3f0TXEIFI2UfIsp+xQBZX+
	LNW1B7NUZHZs99MiN+/RG6jzxN1o5qkIWVq6Fh+StC
X-Received: by 2002:a17:90b:390b:b0:3ad:eb38:9778 with SMTP id 98e67ed59e1d1-3b41c93e5dfmr39072606a91.48.1796254646536;
        Wed, 02 Dec 2026 15:37:26 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b5c7615a1asm598579a91.1.2026.12.02.15.37.26
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 02 Dec 2026 15:37:26 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f05b674e3eso112158805ad.0
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 15:37:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796254645; x=1796859445; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jkj84597nOoEKgVNqqI0GkweMB8GmTc1LwEoFRdJPns=;
        b=XVd5zNAy5jCtgyAeb+TB1itnz6Od0MmRLmrsljBLvAGG8/d4uuuNLqzY7jSELp0+pZ
         3iPUErF7OIoiZ6xSDQdebDg1eWBhv4plRRE3jZzGaeACXHpvmYpz6LVf4chFQq0p1UZx
         2wWzE623wHZCAeMA8GCHT2YxNjecwT200tx50=
X-Received: by 2002:a17:903:41cd:b0:2ed:1b26:2bf2 with SMTP id d9443c01a7336-2f03ef5a3ebmr435849365ad.3.1796254644912;
        Wed, 02 Dec 2026 15:37:24 -0800 (PST)
X-Received: by 2002:a17:903:41cd:b0:2ed:1b26:2bf2 with SMTP id d9443c01a7336-2f03ef5a3ebmr435849145ad.3.1796254644417;
        Wed, 02 Dec 2026 15:37:24 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f16e685d36sm30145625ad.48.2026.12.02.15.37.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 15:37:23 -0800 (PST)
Message-ID: <55909218-9209-46f7-a7d8-8c988702bd72@broadcom.com>
Date: Wed, 2 Dec 2026 15:37:22 -0800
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
Subject: Re: [PATCH net-next 0/2] net: ipv6: add strict RFC 4861 6.3.6 default
 router selection
To: Ido Schimmel <idosch@nvidia.com>
Cc: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Hideaki YOSHIFUJI
 <yoshfuji@linux-ipv6.org>, David Ahern <dsahern@kernel.org>,
 Shuah Khan <shuah@kernel.org>, Kuniyuki Iwashima <kuniyu@google.com>,
 Jiayuan Chen <jiayuan.chen@linux.dev>, Angus Peng <angus.peng@broadcom.com>,
 Maoyi Xie <maoyi.xie@ntu.edu.sg>, open list <linux-kernel@vger.kernel.org>,
 "open list:KERNEL SELFTEST FRAMEWORK" <linux-kselftest@vger.kernel.org>,
 bcm-kernel-feedback-list@broadcom.com
References: <20261130222631.1786545-1-florian.fainelli@broadcom.com>
 <20261202082914.GA2477721@shredder>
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
In-Reply-To: <20261202082914.GA2477721@shredder>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 12/2/26 00:29, Ido Schimmel wrote:
> On Mon, Nov 30, 2026 at 02:26:29PM -0800, Florian Fainelli wrote:
>> This patch series adds support for strict RFC 4861 section 6.3.6 default
>> router selection along with a self test to exercise the newly added
>> sysctl knob.
> 
> FYI, I don't see this in the review queue:
> 
> https://netdev.bots.linux.dev/suie.html?delegate=netdev
> 
> Most likely because the selftest was skipped:
> 
> https://netdev-ctrl.bots.linux.dev/logs/vmksft/net/results/934728/176-ipv6-strict-router-select-sh/stdout
> 
> Reproduce using:
> 
> https://github.com/linux-netdev/nipa/wiki/How-to-run-netdev-selftests-CI-style
> 
> Please resolve this and wait for the AI review before posting v2.

Thank you Ido, is the AI review going to happen if it is not in the 
review queue?
-- 
Florian
