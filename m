Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272805;
	b=5DvwLmM6nd4h/u1gKQ+hq3KyafJmBDfc4jn74HxZFwvcEDyir4HkFpdV4OhXQE0R5UXY
	 SkCp8kmVZgG+Pstk76+okiVjsNwMBmebde8MwqpP5LZMUb1nSgKMnOZdOjVSOeOFrvXTj
	 sIzu2Lwr09cmnrAeDrRcEmKoYJuoy42exKvTxzNW2T5FPg1pqTlDe4TOg0jpzk3VgGIQe
	 pyQjkLD0qEM45YrmlHG0CfnWN3ZbrkL5nTHSENEpk4S0KrU1RQX5jkKh7X8chqLGEEXxG
	 8FuiC4ymjMbu0OTLxiHtlIpBaCVJtj9ax2mTX2CwEH0v+KNPDVue8vIWj9zsCJLH/2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272805;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=VzfKLjqfaTaJZvg1NOWHoRCT7oR3PBbT4fJqc0xpyoU=;
	b=BEi+//xfF/qMa30pJkHB0lX43iz6yFl336bmLrKvtVqKERy9JUPn1+93QBQpBsu5KfEK
	 TAdevduU+v0877K6gqh/RqJO9kAQ3GzWJK/PFay6o5Tn8al8aodBg5u7YcAARQGPBihQ7
	 i/GC0OtWuyTDTclaFLYVZZMOpgNStrpVeLmePBX7AjW9cBLBPCZaIN/24VCA3JXzKi9Ep
	 /pqNc7GFDz9NZzx9he/pq4jwQO0ZCwRgMceNOfH3pE0r3g1mj//fuhjQJtp6e3eK/ioJy
	 xHcsbxgq36v9WGEt85ipFWvnbyJ6LA1K5R5KKSE/DfivseriIi+L4P5La0g8D+RHTcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=KRHSZZxY;
	arc=none smtp.remote-ip=209.85.216.97
Received: from mail-pj1-f97.google.com (mail-pj1-f97.google.com [209.85.216.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F12CD606A324
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 18:26:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F12CD606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=KRHSZZxY
Received: by mail-pj1-f97.google.com with SMTP id 98e67ed59e1d1-3b5e1644e2fso1772859a91.2
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 10:26:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272804; x=1797877604;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=VzfKLjqfaTaJZvg1NOWHoRCT7oR3PBbT4fJqc0xpyoU=;
        b=oabeqS146fPcJQE+ZbXP7mNLrm2viOa8RRW6/ZX8J2heBSbqaEL+E+M5cwvSxdLk/C
         iCGGf1myGD3Sdnuwmnrch/AjMWT2qhLqU0DTiG6n01RzqGyowFOjtcs+HZfG0OeMk9+8
         qJSnKHt0wojvb3Hjg3o6CjkDUT+UXVn2xRmQv0HcL3ECVpSO3apHYbMD7YNi217EsVjL
         WylAjYCLTBnZD+GfGjqSOyWJlh1sJx+4t1OffcFB1B8auXqWlTPtCmHVXb+Zwkdm3JOM
         eYCTPZ7YVwStDCSmalqG+hvB8qTUsQxtrH18JZ6kZfLV326ADmMoa1fZjTZK2OWke48q
         28RA==
X-Gm-Message-State: AB4q+uGyKR2/VeUaKvrE/xKi5orFBMOsSbtPXyGoQcu7Ve6JVe42RAQR
	A2bBwVcHTUJEBFJ4Q1Mwp8VtoIJkH8cmampiD+VfrImhCVqUMt28gKfUTbW/Iz+hBIoZQuIXRMm
	Hnn3aHDZo4oMjoRL7Bgfz2uwA85noh58MIlYu7Q/iv4/voMPYVzPI56SjSPfYC1kbsSgUVjFw6/
	RabcumsBVOSOvOTeAgrE2FXtc8b90N0aitY/CcPYLoUc49mRondLyHIL55ZTxfzIjjBPZnM3bHE
	xGNP4xeb5n4qHho
X-Gm-Gg: AZFdTZelO9CTdu7UaQyCK2OqwwAkCrAG4sYbDy9zUD0Df6raRZUF6uxCPWE+lWkc5t/
	iUv+8QwjVFTj5dfoFCZMlyQq/xZ3MIXpGD0pgpLYMgfHH/2URsyo1Kdzwc26mfDXjAkMeD+X6dR
	QsF11k9OjR1gPM1e5delyDlwq13PHQIU8s9kdaFLK1/O0L0ZAesMxQVlTwtFuTMBc62AZaAfl0D
	Xh2xBmp34Fbt0StObq24YoNH6wiNrpukOjxlHsX7ap03J34yylWd96rn3UVhw1Mm57PQ0s6R7qK
	HORXRiG1ZyEhBYCUKFQdJKx8+3Xkpot817cmPEq1g1nZQtxr7Bcmtdpfo+tKgaWaMjUvBlp8PwZ
	t4Ib+Zu1GuPJ+gZCTIUToYJcEHPUNQX2DaAj+0tYTWsmKg7DfcX7Tc01RiJLu52r561csm35Zg/
	tlL5kf2H+hgdosrqFqtlgBZRcy7m6Tf0KtPZxzMg==
X-Received: by 2002:a17:90b:390b:b0:3b0:9941:8d42 with SMTP id 98e67ed59e1d1-3b8ea024c93mr5002420a91.33.1797272804193;
        Mon, 14 Dec 2026 10:26:44 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b92b5a047fsm279886a91.1.2026.12.14.10.26.43
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 14 Dec 2026 10:26:44 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b57ee0749fso2248491a91.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 10:26:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797272802; x=1797877602; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VzfKLjqfaTaJZvg1NOWHoRCT7oR3PBbT4fJqc0xpyoU=;
        b=KRHSZZxYMkt+ALsIm3oavSWb1YiizIQXJAofcRgI8eLsJUtlAChNjCivj4xwsSRnBI
         6SjJ9EQ3HjEEvMLQipCpzer+zMEQrJDY/IjRkSEbYu2O26/Z/P8ZVvt+7B0bb9wDb0wX
         qaxYpB15+ndpWl2GKT++Jlz1xIi97P+x2POzs=
X-Received: by 2002:a17:90b:2d82:b0:3b8:bc19:ba83 with SMTP id 98e67ed59e1d1-3b8ea00fa2bmr5225289a91.14.1797272802513;
        Mon, 14 Dec 2026 10:26:42 -0800 (PST)
X-Received: by 2002:a17:90b:2d82:b0:3b8:bc19:ba83 with SMTP id 98e67ed59e1d1-3b8ea00fa2bmr5225268a91.14.1797272801957;
        Mon, 14 Dec 2026 10:26:41 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b55a5f7sm1203720a91.2.2026.12.14.10.26.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 10:26:41 -0800 (PST)
Message-ID: <dd43051f-cd70-44cf-bd30-b63fe1be48fa@broadcom.com>
Date: Mon, 14 Dec 2026 10:26:39 -0800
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
Subject: Re: [PATCH net-next v2] net: dsa: b53: add LED support for BCM53125
To: Joseph Telaak <joseph@telaak.dev>, Jonas Gorski <jonas.gorski@gmail.com>,
 Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 Lee Jones <lee@kernel.org>, linux-leds@vger.kernel.org
References: <20261213-b53-leds-v2-1-e198fdd507b7@telaak.dev>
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
In-Reply-To: <20261213-b53-leds-v2-1-e198fdd507b7@telaak.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 12/13/26 13:55, Joseph Telaak wrote:
> The BCM53125 drives its port LEDs from one controller in the control
> page: two 16-bit function words (0x10, 0x12), a per-port map choosing one
> of them (0x14), an enable map (0x16) and two mode maps (0x18, 0x1a) that
> put a port's LEDs off, on, blinking or under control of the functions. A
> port shifts out the functions set in its word, highest bit first, so LED
> n of a port shows the n-th highest function, up to four LEDs per port.
> b53 leaves all of this at its strap defaults.
> 
> Register the LEDs under a user port's "leds" node as LED class devices
> the netdev trigger can offload: link, activity, link and activity, full
> duplex, and link or link and activity at given speeds. A request is
> supported only if the port's LED order can show it and a word can hold
> the port's new word: one that already does, else one no other port uses,
> else one only ports without LED nodes use, which then show the new
> functions too. A word another port with LED nodes uses is never
> rewritten. Only chips flagged as having this controller register LEDs,
> today the BCM53125.
> 
> The mode maps act per port, so one LED cannot be switched on, off or
> made to blink alone: there are no brightness or blink operations,
> default-state is not applied, and an LED keeps its hardware function
> when its trigger is removed.
> 
> Tested on a BCM53125 with two user ports' LEDs offloaded to the netdev
> trigger (link; link and activity).
> 
> Signed-off-by: Joseph Telaak <joseph@telaak.dev>
> ---

Woohoo excellent, here is some feedback:

   Issues found
   - Offload depends on the order LEDs are configured (medium). 
b53_led_plan() treats the strap-default functions in a port's other LED 
slots as constraints.
     - With the datasheet default 0x2C04 for function word 1, a port 
with two LEDs fails with -EOPNOTSUPP if LED 0 is set to link and 
activity before LED 1 is set to
       link. Setting LED 1 first, then LED 0, works.
     - The LED has no brightness ops, so the netdev trigger write 
returns -EOPNOTSUPP as well.
     - The author's test covers only one LED per port, so this path 
looks untested.
   - LEDs without a DT node can go dark (low). The planned word keeps 
only the first num_leds functions, and it is rewritten whenever the word 
doesn't already show the
     requested function.
     - A port that lists only reg 0 loses the functions behind its LEDs 
1 to 3.
     - The commit message only mentions the effect on other ports that 
share the word.

-- 
Florian
