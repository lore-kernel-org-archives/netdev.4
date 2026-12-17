Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466341;
	b=qqmM5ShUGaOna150keybxSKPNLto1WD7Rrc8HKbu0lUnDAApsdRHVTkiW9TbR5wtx71g
	 hhSb9hcjM9LO2s/n8MFJQSuYJI1J+PhYXyWf98hAKQ1YihEEp7jNSVAhyjsQt6DBBI53m
	 dFZAADTsh3MD2T87HsyywIDTvAREN+ZZbU8scpwSFG5PsLh2u9fsndgWwfn+o7HK8meyQ
	 DUEcpdTPQB8yIfSBI862eUjZc5tAs0ErzH3EYCp4UErPzQesv7pZsj0282F48zbcefSSz
	 saBHoKsDbugkKqh5pGInNb75RoaVsou0w6wJTzo71xaGnT3jrDjo1OMg7/YTrFgBCNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466341;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=UYD97Rm3WjdZk3AohDc0avJPoSOfNpQA4+eL127Z5zI=;
	b=g/2xUzzg0ybR97B/f/EVWnQOpiWNIQl0EypxZ2zAxMAgbQOCNkQfakW1DrWy34oPsx1I
	 IZXOpYSISG0hoYXbDKSu911vDoeLFFj+VX8Fr2T4Q/HWFp2XjUul8ZupRk4rJFDJ7Su2T
	 xeWj+8FMhKqR8oUIYx0IvbzuntoHZuFf0WRQZKx1OmjcVpjrVSphCzX2p+ilxLHEx86ry
	 IuCvdnStVGmD7s1bup+pXtkQTSytNbxUzfGLXvaF1eLZKaEqDPK3ysQzDNwT4Y3hqYy0R
	 u2LlVqdXW1sMmtjycapzgCCMCPgiU7OW1ejqD+BSmlJImKjA72oaISuvJo37arSCJzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=NzzP6v0b;
	arc=none smtp.remote-ip=209.85.217.98
Received: from mail-vs1-f98.google.com (mail-vs1-f98.google.com [209.85.217.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08027606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 00:12:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08027606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=NzzP6v0b
Received: by mail-vs1-f98.google.com with SMTP id ada2fe7eead31-7db2122e74dso68252137.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 16:12:20 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466340; x=1798071140;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=UYD97Rm3WjdZk3AohDc0avJPoSOfNpQA4+eL127Z5zI=;
        b=YKMDUdG+7xpAFNyH0XyzijrCaDhAPvqU2fZu9nXLIS1kwroOvPy5ItJN5s2mKMys5A
         u+LmQ3Pv6XVXm9dgTnWRrlJURw8T1VAEdv93pGDn5tD0heYLLyTFJuD2XPYvOJr8Qtps
         5y4lMQ/CIF+LZ0soYM+X+0d5R8TWrf6GdN7Elqd6WzpX154qdKAgQx7Q4f38JXmw0ToL
         UYzD571ul3kyJb/HjA/IdS2odBNPYeC7nQCEmeZiYUGHezjTEzUFl+zdUSeUIhBxM6+T
         uEc4W2KSz9rFo0Yck0rFLyNMXjqIyvXmJjPFn1rLj2FDhscKgul/HQut/yXM/U/2t6dM
         SRfg==
X-Forwarded-Encrypted: i=1; AL+hErEVneYEnIx2PuO6offL4cFfcJfR+Ivyz6klDgoWTmIkg3X8y4Z7kuhzfk26ipQkVviaeHfNYoQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0abc8qJrkU8DFfrSOlqIL0qZ8KmQ2QGuadwaGFBUQuxj8PiH6
	R2jB1d2L7mVvhzSrv7ZbjCnv9h8yHqbcv1AuOY98pgU/JuDYQi+un0aJzE5G4NrWdZqUzWFmgnI
	wmX22q96IB3KVWdkrrgeMX00y94lzD7fy/Qpy4tqPuKgtuOP1c0/e01kTSRdrRAyrfoaBokav4s
	bzUVkfUMxQGIMDECr5904vQgRQw/BUnuMEBVmShhCy7WxxHfYtkPq/4HwUK4JyQLDckpX/onV5H
	0D9yauLTB60A8cz
X-Gm-Gg: AZFdTZcVnlUZzZ7QtLd5qgK/cEO8xIZJQMyXNV2GhaCAje++WJJUFmTLNeH8vwpnPSq
	s/Z2ub/tzjpCk51DF/rDdjxX+/9g7/r+Bvct/9H32rl6yZIcw2ZJZLW1TxoROnMCUM0k2LZ7gHT
	PdXmc5c3EPQ3iUIult680wXRgQ474qhJ2B6m5bgmoabNq80ZqDXJjvFWtufK2LHgm5Rdjoh6nF5
	/b1n1Qbd/qtq218Z1NTLM/Y0Tff9sfDTNHoyZNrYZMYj88uV9kc+6qsgbLAfI4gLWYA1oyoy/01
	bSlu798qSVHYHxBt1hVzTVfLcIgtHASMHd22+FRjKKis4XcS2Nn3yDdpfVyU+hXADQYVr8paNo2
	hhKwWQYQL20hhpFXhafX2cK7OtaLflYo7S2hkWYxelYRvuO0IwFVwydW2rM5xna2n5az9cB68mA
	6Li7Lx5mJhCfPauGntSbL+FLRW6Qa2VhoneAcrJ5SD1d4cgzkx
X-Received: by 2002:a05:6102:4495:b0:7c3:fcb:180c with SMTP id ada2fe7eead31-7dd6c3e4732mr44907137.20.1797466339879;
        Wed, 16 Dec 2026 16:12:19 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id ada2fe7eead31-7dbc0578029sm137899137.26.2026.12.16.16.12.18
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 16 Dec 2026 16:12:19 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-946038e22f5so54420485a.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 16:12:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797466338; x=1798071138; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UYD97Rm3WjdZk3AohDc0avJPoSOfNpQA4+eL127Z5zI=;
        b=NzzP6v0bQBlis/XcyEaRPlA+V9ulIaGbf2VrFGO100dIneyQH70O6HAEAWP9/rAZj7
         yeTcLjcAPzfS0Fcc4yAl9YOvFcc6DtoDXwCv7GsPCHbe/z6P2f8n1JnOGWPK98JRx3X8
         8FxF5lpdTXBkDMmjyVxDC1vGqcbssDa59OojE=
X-Forwarded-Encrypted: i=1; AL+hErFgzGfE5p15MgfYi0KCN8q59R4NuvdBcEGKrjk6AVYq8HByeT7z0cvCtTsM4PxSBm8ThtLn90M=@vger.kernel.org
X-Received: by 2002:a05:620a:4152:b0:94c:dc76:b59c with SMTP id af79cd13be357-94f0f328135mr7195285a.6.1797466338561;
        Wed, 16 Dec 2026 16:12:18 -0800 (PST)
X-Received: by 2002:a05:620a:4152:b0:94c:dc76:b59c with SMTP id af79cd13be357-94f0f328135mr7192985a.6.1797466338197;
        Wed, 16 Dec 2026 16:12:18 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3df6bcebsm298913785a.12.2026.12.16.16.12.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 16:12:17 -0800 (PST)
Message-ID: <fc51fe4f-c526-486c-b44b-1162a3bc0205@broadcom.com>
Date: Wed, 16 Dec 2026 16:12:15 -0800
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
Subject: Re: [PATCH net v8] net: bgmac: fix RX frame length check
To: Willem de Bruijn <willemb@google.com>, Rosen Penev <rosenp@gmail.com>,
 netdev-bot+sashiko@kernel.org
Cc: rafal@milecki.pl, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, nbd@openwrt.org,
 horms@kernel.org, bcm-kernel-feedback-list@broadcom.com, zajec5@gmail.com,
 netdev@vger.kernel.org
References: <20261208225422.120694-1-rosenp@gmail.com>
 <179711679394.3136.2649760394069043582@kernel.org>
 <CAKxU2N8x7Tn8XNoghDGWjwk2XZ5E9UOpV=sN3FMeZYvG1a7dqg@mail.gmail.com>
 <willemb.1d249a6e694f4@google.com>
 <1ccaa146-c980-43a7-83ae-e7a69af18ce9@broadcom.com>
 <willemb.188cb6b9604c7@google.com>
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
In-Reply-To: <willemb.188cb6b9604c7@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 12/16/26 16:06, Willem de Bruijn wrote:
[snip]
>>>> Florian: feel free to ignore this.
>>>
>>> Apologies that you ended up battling the bot on your own. Fair to be
>>> frustrated and good to raise. These situations are rare, but evidently
>>> do happen.
>>>
>>> The one Medium issue would be worth fixing, but occurrence is rare
>>> enough that we can leave too.
>>>
>>> Florian, opinion on taking this as is?
>>
>> I am really appreciative of the 8 iterations that got into that patch, I
>> do feel like it's a bit much for a fix and would have probably tried to
>> split things up, fixing one of the Sashiko reported issues at a time.
>>
>> Since this will eventually become a prerequisite for the Flow
>> Accelerator patch set, I dont' mind taking it from there.
> 
> Sounds good.
> 
> A third option is that we apply v3 as a fix and leave the rest
> for that series.

Yes that would actually be sensible, do you need either of us 
resubmitting v3:

http://lore.kernel.org/r/20261029173122.29636-1-rosenp@gmail.com
-- 
Florian
