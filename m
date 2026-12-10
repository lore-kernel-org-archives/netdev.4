Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796936473;
	b=ovv43YYBUcYTwdMncCACQwVlshClVKpgWuKss5Dwes4pzKF3RF7Y5627jfYIPqOaVydA
	 fl3RbMXgDZGTUPPNR9dcQYlhpROABi0cF4kXC4LZu2bGkTk3MU7VEQ0184ZjkJ/6weZW8
	 FSHjKjIgnvKsb4IeL8sEaR5tDg2w12O1yNHcVS2jW4W7sESn5kXbON4oDrKMLk8UqqDoG
	 96neQwSmKhcLWNcmLS3LmAL18ScLrgWLUh0pTBFI8VmxBSCH1KrJ5xcDXiA/s4j3oRPSK
	 bLO073IP4NVMAeY9G0ntS4YyYaltvnyaWpc9Jt9U6I9+5rNx175mAKyGWVrW0FY2xUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796936473;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=PkY/SEGy5WQ9V+cG65NBcLynR0eqvEl+cO4RLQBO4zs=;
	b=n4qZx/NAU7ot6mPie+sVc7vidD7yLPiNEHND+b36DB2gpvS++5bhzYMxuOP1Hxp5rVwd
	 MJnk5iGt932CJQsPZRXRXtSbAKHNJaP+PZlNZlbGpbqajS6pmNUsoCrHrULPsKMwQIlQT
	 TPfpQ7rtGnfRKP49RvBpkTTKMxvKXI8/CQ7SiIp0EDazdHTuIrMJvGrSHVxHPMMid2ZAy
	 sS4I1tMP14+5+l/4p8Nt/lZm47ZgY58yoIv1qfj3ViLNSi1V8oZkc+Eei21bWcB9EboBc
	 /9Dq2hIko2dXPAIjJNj1O9DnibjVmi6J4esuvFKUd3tkuHdFMBh/lpgYEfKwHMzR91Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=R8aDkEZe;
	arc=none smtp.remote-ip=209.85.216.97
Received: from mail-pj1-f97.google.com (mail-pj1-f97.google.com [209.85.216.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B6B8606A327
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 21:01:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B6B8606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=R8aDkEZe
Received: by mail-pj1-f97.google.com with SMTP id 98e67ed59e1d1-3b58cdb9088so114669a91.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 13:01:11 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796936471; x=1797541271;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=PkY/SEGy5WQ9V+cG65NBcLynR0eqvEl+cO4RLQBO4zs=;
        b=ve3EX1Wk9ajrNCiD4GZFKuppSEDscxy4wCv7RUM7zOPPmgbqYeccQ1EmuOXxhEx7xn
         cCsR7zRRzWR+VZHmBZz3s20e7l/QLO6+r7rDcSG1nPnj5vC3shSiFs+NVtB2648rcbzO
         ZCwX4zzFmS7S6nVcfPGI5XfXQtvSShAtsSQlQc8VlBNGjk5O0fWo6yMgMJG49n/KfAda
         PrnI7Xq3s9b0lEQZZzmg6RUuA5Zxe6f7ApIhk1z+/AGKBXBM4pdKUS4gezDpWi3rbgDb
         0x3eCB4fWBcY6WsEg7QFZWXSAahGDhQ64o5qd2dhmJN9uTsqs7kbldst+stih0+28FfC
         WAoQ==
X-Forwarded-Encrypted: i=1; AL+hErE+qugjDm5M26vwNoMBsKgrsT2sGZFoe/TTIPwerBIKp3gfpWNYd8iyWIt9ziytHDwPVcRij7E=@vger.kernel.org
X-Gm-Message-State: AB4q+uHD7xMd52G5GAN5N7UzmmO/5YWVoK3bbnWMGXlRiEqmCF4xCgZq
	dJpKbEVl7IyxRAnBTJhjZJkiqTcVfCXyJioZ7wnQEQO+J80FOXQrZJX8tC8GuMEFOocbMlnqslc
	OLBNusmIfroJXCRele/70xsb61qo7nYywFfdLs9DFlc0AJZeU3UYF+U3xFnPr3IM1S3kOx9RmEk
	x3zlv6+OLOBjIU0+SxjMdn4ZaZH6X0hvvjdntqA9IccPizw4w6drTcgT0umAIWfuE7t+rnLFoeq
	EbHSKT4FOMlrUgP
X-Gm-Gg: AZFdTZcuWHr2rVYfxdXw7Mc6XA3uWeAb8gh6sXun3HbNYVP6/QBQOLVCtCg6FPxynGb
	NdC7nn9P8pPkFCKVaeSzwywb4ocZEOdVhDwg1dEmrxvmLmDIdnQwj/q+kKtwOyxNoutNrKR8BC3
	xv9YPaPJQ2YHwwerTim84kPu7KhfFTyJyNDoZ4o1NPtuo75rewMfqES8GMdN7o69lsrjvP3fggr
	T/X3j7OlyrHFTlllCZcs7UvWKCSAxbocLqgESMT9dH3TNIsgeY4WTFW5NjOSTLonC/rARrkBvPl
	wJG6Wuv66jcHw4vSW+5E5pLNw52lyKY0AQTacyvJUqcG2MMs2qpt74Cymja3xzvK3wtUvG4XBQP
	/kp+k786a7I5jQ86r+6iNGaUDbKRHLSCIP17MFNTl70PVmEDXgEPPmSOIuaO8IDDV1mjBwtpmdS
	vAU7EiPd4P6qjW4CkNybiuCuGYMoxdDn4qDr8x2IgA
X-Received: by 2002:a17:90b:3908:b0:3ac:6fcf:81a2 with SMTP id 98e67ed59e1d1-3b8ba86a207mr260933a91.57.1796936471067;
        Thu, 10 Dec 2026 13:01:11 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b8b9478c04sm226822a91.4.2026.12.10.13.01.10
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 10 Dec 2026 13:01:11 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f2005ce21so35144385a.3
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 13:01:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796936470; x=1797541270; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PkY/SEGy5WQ9V+cG65NBcLynR0eqvEl+cO4RLQBO4zs=;
        b=R8aDkEZeALs2y77VnwC4a5wdy9SfxPIUB4P78R7gZ/Ps3/XRsini1iw7uFJxjcg75h
         UHNvkxiqzq/NNed598QTd4IIfwu8p3Ud588e/6gRtYvyichTSiB81XKmYQF8lXg2oT5E
         UCGhXFRYq92KAWoz39sqTJ+QAaP6Y+foKf9vw=
X-Forwarded-Encrypted: i=1; AL+hErEb3P8JkfCn521orDapJiabP+3HE4R2vnJTYhY1cB++6tzqR2GRd15rms76SQgm9QS5u78tgOE=@vger.kernel.org
X-Received: by 2002:a05:620a:1a20:b0:93e:7192:191c with SMTP id af79cd13be357-94ae6ca1a35mr42147785a.17.1796936469518;
        Thu, 10 Dec 2026 13:01:09 -0800 (PST)
X-Received: by 2002:a05:620a:1a20:b0:93e:7192:191c with SMTP id af79cd13be357-94ae6ca1a35mr42138485a.17.1796936468981;
        Thu, 10 Dec 2026 13:01:08 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae5113766sm53623085a.43.2026.12.10.13.01.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 13:01:08 -0800 (PST)
Message-ID: <b9d6533f-70e5-4350-b4d4-2db576d74a30@broadcom.com>
Date: Thu, 10 Dec 2026 13:01:05 -0800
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
Subject: Re: [PATCH net-next v2 2/2] net: bcm4908_enet: use
 netdev_alloc_frag() when open() fills the RX ring
To: Kordian Chmielewski <kudzo51@gmail.com>, netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?=
 <rafal@milecki.pl>, bcm-kernel-feedback-list@broadcom.com,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 linux-kernel@vger.kernel.org
References: <20261210205822.701768-1-kudzo51@gmail.com>
 <20261210205822.701768-3-kudzo51@gmail.com>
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
In-Reply-To: <20261210205822.701768-3-kudzo51@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 12/10/26 12:58, Kordian Chmielewski wrote:
> bcm4908_enet_dma_alloc_rx_buf() allocates the RX buffers with
> napi_alloc_frag(), which takes them from a per-CPU cache meant for
> softirq context. NAPI calls it that way, but open() fills the whole ring
> through bcm4908_enet_dma_init() in process context with BH enabled, so
> a softirq that allocates from the same cache on the same CPU can
> interrupt an allocation. With lockdep, the lockdep_assert_in_softirq()
> of local_lock_nested_bh() in __napi_alloc_frag_align() also warns about
> such a call.
> 
> Let the callers say whether they run in NAPI, and use netdev_alloc_frag()
> when open() fills the ring, as bcm63xx_enet does. Called from open(),
> netdev_alloc_frag() disables BH around each allocation.
> 
> Fixes: 3a1cc23a75ab ("net: broadcom: bcm4908_enet: use build_skb()")
> Suggested-by: Florian Fainelli <florian.fainelli@broadcom.com>
> Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian
