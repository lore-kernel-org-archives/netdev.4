Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796924295;
	b=INoj6wJQ49SgihtcKNW3tuwTBD0v6X4b4ZsHnmpwWAJyiqbnhQxFspTu5Aky4G3eVfEH
	 O851hD6bsZPfAGy7EePXX8QyDRzLD06HnySkES6U8j5XfL4vfKJ3WB9hRwHbiqbHfoZ9s
	 7SssZJNIfbiHFEA5AHU7J6H45MxNfLuRO2HbRYcknI4qWmQrw7F+xz/m0hZmTGROdsM3S
	 SY1N0yw0q00jGPRz5ybiknGtyhi9Wofnm4e6CnQaT8Uj7bDY9Hu6ADiMl+iWcRgl/vD8u
	 0/56DJ9V4dR84bU6NizTRwtRGG5GlN92GMN7RQDR0o9U/zTyenxNfTek/MNSWZhxoww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796924295;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=rHQGZ696nJvsFGjhI9LSBb3fghAIBjsVMd8LomvIQHI=;
	b=o3gcl4l4Pc8NMScOhUguUa8kTuUPso1PUW0Yk/Ab7e/lY+2MUGcR2yTzs+Xjm3Lv701o
	 GKbJFlrpQKG40yYAAVWPjZrfVSv1FhPK3HjUAF5BUDct1lq2tXbi6KdV/FAW5bbZ/0zmC
	 vZQTpPXE59BGMgHOpxd4WdsYgy+6sydTUX5zLJ7/h8kTrZuAbG+Q2wR0a4flf6T1pr+oW
	 0uuXdOqc7nrYWibWXi2N69B49KNm+/uVzmL7L4hSn4EOlVkWgzRVo7yKmPs8/kG8BYmQ1
	 AlEYtj7sfaGDunW5nGDAJOAJiuV1IpLASASddg+AzkZH/3JBb+WMh5nS7juLCNnybOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=M9lJAL7Y;
	arc=none smtp.remote-ip=74.125.82.225
Received: from mail-dy1-f225.google.com (mail-dy1-f225.google.com [74.125.82.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15231606A31D
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 17:38:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15231606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=M9lJAL7Y
Received: by mail-dy1-f225.google.com with SMTP id 5a478bee46e88-389b2887035so1113907eec.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 09:38:14 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796924294; x=1797529094;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=rHQGZ696nJvsFGjhI9LSBb3fghAIBjsVMd8LomvIQHI=;
        b=A+XtVXMOwsUW0UJN10gCBHL4TShUnxno11Z7tF8herrdi3vYo85igc/lPbpezjQunt
         wPB8hGovb+5+jA+UnkIoHKEjFkcyW65N4uWzpM70771pcfWMBaLCoKKDBBviEatxpjZT
         diNtAm8cDltBCWGHVYDlh8MikUopTd2PvkiYCJYLCydV04laRJXQw7aXOfiLsqEhn86q
         NiWvyN+tCE1Si9MBP2bAcbpd8BIRaC6flSveLwYAFN1bBIGprAe0IBYxgrSpmbCLOH9S
         K4BtgmBSwboUh5PcimuKGfmyWeEzi0LkCHi5pJiLrgw3jxBi63Kta+GjdO5bO1UQUhCG
         NYHw==
X-Gm-Message-State: AB4q+uGAptEE6w01nGg8rkLaaBDGIG1o8huqgIt0i8+9I1DWUnYe0rhg
	bQWULbC9EubJznV3WRkbBOTr+7ysLdKMwr31xlr+tz5XsANbOCsfX8PmMt86pttHD/1rQPXrS2b
	JnlWVIOPmLYeKsK9EDVca92yIHI+QjqfdkNipFOtBoaMsMuSPYTxSIaDn6scm1uG4ClPOR1jb9s
	1Kb304SdS2bUA2wZHcY2lMskahwqmPRw/GgFytr4ZFoqpQh53m8ZqhuHOTMLT9SVexWKSupGsIR
	QDgxsDRRyKxz//n
X-Gm-Gg: AZFdTZeTygRwwOig6LdYXWHSFl5SLnWkZMqBq9XjgPyY4ANf897h9UQj6ikCcjGjBya
	h+Px+gBR3U3sX3XNsmbCGh2ezqyt1FFNIuu30uo1zBLSK7FCgYHsRyiQV2Ga0YC3/JGT6sl97e0
	8Jyltq0wejj0eLArKG41jj/yx1BtyS2lUU7NGIFM1lstut/ICAnIw6hMc0SZ6K0Xx9R+X3CIk6O
	SqOLRsXLI8tqhzodLPr6OG7n6J84WnOuAgIlJtndORO4qWPQDi+csDmzFwQO2ud2xglj7ILd/G6
	Rr2Jp2JBO6+0N3DiIv8k3MmDOGTfrW/oxrMs7rp4XSpCU/c9TYg5sThJkH+esxorlAxLbyES1x0
	lnhPLbEjX3bdXK+lTwMj+O/iiKOUPtqkmyCcoObWegqQm+ZOYk6BJ6Y3hcZZttRCSgBJGoCdNr5
	edlX7MVijzhrYPNGSwVfgxPbqksLB3o93jsWw4gkUK
X-Received: by 2002:a05:693c:2207:10b0:386:5adb:ac25 with SMTP id 5a478bee46e88-389bc59e4eemr6296777eec.22.1796924293570;
        Thu, 10 Dec 2026 09:38:13 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-389becd33fasm1045730eec.3.2026.12.10.09.38.13
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 10 Dec 2026 09:38:13 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e18bcbd9d7so861063b3a.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 09:38:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796924291; x=1797529091; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rHQGZ696nJvsFGjhI9LSBb3fghAIBjsVMd8LomvIQHI=;
        b=M9lJAL7YkEThGXb47dwQMSQLpg699gZie2CpR9/hSjdicEbDGt6NfXpUAD1s1ZRtYp
         tIYUnRgVxI1HtkpYNAtZv7Cjb9LptfYv9jylqAZvxdnYSUBgx5L+xOR/HNBu2flWGxN9
         v7ubFBH4mzyo90T8wh8qHuAhdopGk7Vm3SepU=
X-Received: by 2002:a05:6a00:2789:b0:8e0:91dc:9948 with SMTP id d2e1a72fcca58-8e7c4c7b8c6mr335516b3a.24.1796924291583;
        Thu, 10 Dec 2026 09:38:11 -0800 (PST)
X-Received: by 2002:a05:6a00:2789:b0:8e0:91dc:9948 with SMTP id d2e1a72fcca58-8e7c4c7b8c6mr335493b3a.24.1796924291080;
        Thu, 10 Dec 2026 09:38:11 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fc7661b8sm4271600b3a.45.2026.12.10.09.38.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 09:38:10 -0800 (PST)
Message-ID: <8010e98f-6645-4795-968c-f5e0259dce36@broadcom.com>
Date: Thu, 10 Dec 2026 09:38:08 -0800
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
Subject: Re: [PATCH net-next v2 2/2] net: bcmgenet: add support for
 NETIF_F_RXFCS
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, opendmb@gmail.com, nb@tipi-net.de,
 bcm-kernel-feedback-list@broadcom.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com
References: <20261207180003.1342136-3-florian.fainelli@broadcom.com>
 <179688255176.3148.14129433101387896957@kernel.org>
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
In-Reply-To: <179688255176.3148.14129433101387896957@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 12/9/26 22:02, netdev-bot+sashiko@kernel.org wrote:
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
> - [Medium] With rx-fcs enabled, bcmgenet_desc_rx() counts the forwarded
>    4-byte FCS in the rx_bytes reported to userspace.

Good catch, I will subtract ETH_FCS_LEN from the accounted length when 
NETIF_F_RXFCS is set in bcmgenet_desc_rx(), as e1000e does, so that 
rx_bytes matches the rtnl_link_stats64 definition.

> - [Low] The commit message says "The open and resume paths re-apply the
>    current features and are not affected." That is not true of the…

Agreed. The successful Wake-on-LAN exit path in bcmgenet_resume() 
returns before bcmgenet_set_features() is called, so the statement was 
inaccurate. I will reword the message to say that CMD_CRC_FWD is 
preserved there by the preceding "keep FCS forwarding when exiting 
Wake-on-LAN" patch, that RBUF_SKIP_FCS keeps its pre-suspend value, and 
that this patch depends on that one.

pw-bot: cr
-- 
Florian
