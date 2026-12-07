Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796671524;
	b=QiltKvAR9T1t5Ed5BemvxuA93w9ZCCxzQPW8MmpgDouenC6llpBC5J1riN1YBIYTUpjG
	 3sJ8+jh2R6N9smsdryAarmeWWoXXqicKW/AnSpbT16ld1Zg56pwlIvq7IzMB3dJjNxxNl
	 BVBmCLjf1L5EvAPsGHPE0UtD+mBWxtNO2wEh+nLVPpQWm095qYoRY4agT2RA3V6oKfLEc
	 wcsjL5YYC6mMIC9M+nj4cXIyukdhcXhfpOeRsFXzH8cckPhtyxZOulw5RJZllKzUSx3f/
	 OoLXQ+4JM1dT3IVPmW3H5bG+73HrawAOgzAO5iUJaLLweYJ8yCirBDmbEZi6V4S5KrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671524;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=DulV/SEkkw+GYrH9I4NRVefXtQueKGMKEKdu6bdPTHU=;
	b=jvzd4hV2nf6OnGvmRu5eK4X+wjpkWn0ctcyhWNW9JOU5WvvgEfgZSVn3K0QfOjBvGr5Z
	 H6EowdOwLzf/lNdQtpTlPRfAzjvFuAnGuOyi0bl4UZiBhkJxzcunhFek4F/S8ei3rOqPe
	 wfKpShv8aeUEsTykJmqV7JPA68JfXhaTSs1AVLoGz3JoI58tYNbt+gK8KzfrSUPKuoakb
	 +KAH7ms8cnzZuj2RUa8TGTgFiINou4qpnKSpSOh55UkNSYX4/Na0dtaP5FxDTqQcRlleB
	 i25SsM/d+D+0q7FxLdLZGNwvcyD9RdxMTCkHX42vv2zzwfTkB3erWo59Mr0wPZfd3XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ZWjZwfOb;
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9649606A31D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 19:25:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9649606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ZWjZwfOb
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3b4a93d0814so1732429a91.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 11:25:23 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796671523; x=1797276323;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=DulV/SEkkw+GYrH9I4NRVefXtQueKGMKEKdu6bdPTHU=;
        b=MrXC3c1ogrHsjLtBOxU6lqUgOqfWRA6ln4rUazs9ZDs2k0K8/Z3l4ii4WZEZBvUopZ
         rvVbrfJeCJwB98YgI3o0D3VnMVOPzfBIhlPyPkixsE9Eaf4dWHlAev1oXHB3vrX/c1PE
         C0YTLQhyWCG8V1TI+V/3F2LlnQLG3/hX/wuU6cY7laCFVsvYZc9saV0eQ2bo9K301tDf
         UH7eEOTspKSgbGb6C2L3KM2bXEcIIMoh8Ox4tVd5HteBlqPz/9/P6yluCtsWM31Zi364
         OX2RTfDrA44C40PCqm3GDaJaBqaEjM4u+6iY36+MpHv2Wj6bTCSkspvLvs/OmIjfUDn7
         dJGg==
X-Gm-Message-State: AB4q+uGuLdhxO/DCqMlplgzJVDhy5oPPlxLq69f2CtR5VY+kLEdbV7LY
	qLIwSb2VZH1J3l+1Hgj54ENMkqgc9/me7s1BI4QmMyQRT38f6LVWlzVbADVnK1VO4Zex4vbSGBy
	PL0/JrJqm0YvlZrGwuv/ISIMSMVoPaW+xPnRCB5AjjH/R/lwn8pyHPtVYQhOtra80k1FLsgy0/w
	14aaoNyZgdjxjikeyS+3fHbLiKkVzNtZ8d9gixiv/AULrlBuuZ3qrCiHBXSlx6QuVH1wYTFHucg
	4635do/1MJtZ5QG
X-Gm-Gg: AZFdTZcCmjRESPa0Q+G+3s/hqxZjuu8eI+c91T0kh0pJn462jV713bqVs+Qte0Jg2qQ
	51JtdtDXM2SLC6S3QugGvr8PiYO4WiWYobYsls+PVg9jN8NCw59HemSNdkRg69AAxmBJmBOJo2J
	hLtx0uf7wpr7ezpC+y9SXhAxl4QJWtr8rwIkSzwBWX6nbnCvAT92ak39QlLEt6S2ig6Mop8vwFD
	NXBJyOeYkKCJvMQqohq8RM3bzYLDibFmmwC3KCgLSpMACbCS8Zb8n+xv51oT0sB59LCJL+fuvFj
	fZcs4Km7aX/gW7Saafxy3Zk9PpTy7Xg6Kw0jVDqFdp/ySutF8BenCrFhee5HlNjpQx7k5FNDzyg
	rsx8owPBtp0zZ80DwR1Pqw7SMNjl3X7kYazX3UpAzi0vp+XVBogto6tq1vkIV8zIz/j2eBYTgCL
	p2hI5cJiw4Fz3zeWwdLkuNmSPFKV5jtX2rnBa6RfH/
X-Received: by 2002:a17:90b:2804:b0:3a4:967c:6947 with SMTP id 98e67ed59e1d1-3b5e063e47fmr9890035a91.21.1796671523081;
        Mon, 07 Dec 2026 11:25:23 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b84e778637sm48407a91.5.2026.12.07.11.25.22
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 11:25:23 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-536720195ebso67724461cf.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 11:25:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796671522; x=1797276322; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DulV/SEkkw+GYrH9I4NRVefXtQueKGMKEKdu6bdPTHU=;
        b=ZWjZwfObd1jP3p022DADhpWtredhuLhjIm9lvbRu2eI415lhp1CYJa+wDd98OKUvHC
         nKACtFmTpF/8piPyycngFD6uognVCJ8uwSJdLDVc/6+RKc+iUpNqmavT4ypWt/mwn8iY
         Darv1ohi58NAMKxuiHpTcFPXQGqeFkeaQ5jgQ=
X-Received: by 2002:a05:622a:1f0c:b0:55d:32ed:38c0 with SMTP id d75a77b69052e-55e38d7fe30mr143989901cf.67.1796671521644;
        Mon, 07 Dec 2026 11:25:21 -0800 (PST)
X-Received: by 2002:a05:622a:1f0c:b0:55d:32ed:38c0 with SMTP id d75a77b69052e-55e38d7fe30mr143989611cf.67.1796671521221;
        Mon, 07 Dec 2026 11:25:21 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05b3d22sm96003646d6.40.2026.12.07.11.25.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 11:25:20 -0800 (PST)
Message-ID: <237b5eec-07aa-4cae-96ca-fb7e3d3d864e@broadcom.com>
Date: Mon, 7 Dec 2026 11:25:18 -0800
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
Subject: Re: [PATCH net-next v2 1/4] net: phy: broadcom: Report failed ECD
 pairs as unspecified
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, nb@tipi-net.de,
 bcm-kernel-feedback-list@broadcom.com, andrew@lunn.ch, hkallweit1@gmail.com,
 linux@armlinux.org.uk, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com
References: <20261204233633.3790143-2-florian.fainelli@broadcom.com>
 <179651565297.3148.5448830779665771796@kernel.org>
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
In-Reply-To: <179651565297.3148.5448830779665771796@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 12/5/26 16:07, netdev-bot+sashiko@kernel.org wrote:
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
> - [Medium] bcm_phy_cable_test_report_pair() only checks for the engine-
>    failure marker BCM54XX_ECD_LENGTH_RESULTS_FAILED (0x47ae) on pairs…

Yes, you are right. The length register was only read for OPEN/SHORT 
nibbles, so a 0x47ae on a pair whose nibble reads OK was never seen. In 
v3 the length register is read for every pair, 0x47ae takes precedence 
over the decoded nibble and forces UNSPEC, and the distance is only 
reported for OPEN/SAME_SHORT/CROSS_SHORT results.

> - [Low] The patch fixes behaviour in the shared Broadcom ECD result
>    handler but has no Fixes: tag.

Yes, added Fixes: 11ecf8c55b91 ("net: phy: broadcom: add cable test 
support"). The result handler is shared, so the fix applies to the 
already supported BCM54140 as well. I cannot say for certain that 
BCM54140 can return 0x47ae, so the commit message does not claim it.

pw-bot: cr
-- 
Florian
