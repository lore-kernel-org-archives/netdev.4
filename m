Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796063570;
	b=xAOVsrioJ17y2KAPNipLhk9G1sep4Clk0eztFxmesb4LjGRXQO/+65r4/isQpcPkC+wW
	 uhkmToqkue9eL2JilsKTtXSQwWy2FdThTd58DNMBGAwXsT6cDvlJB/G9DrykpEova2EDI
	 LVx6azuemfMCqZRbRiJqwBIwuHfdwW6s0acHq3J8o6F9m49U1NWSB4kG+9QaBw+qjE3rG
	 iG+EE3G1UVRX8MCCzbzSs3MQakAKLX/vBwNb8Zm57DNFDxDLJjg7tmCIPBQwsEzYCXn8a
	 pyI68rzfgleokJgX8xV1WN+9SeLmDLuy9GEf5FFuVrwtdvJ2CPbUZXulnlsr/xwbbCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063570;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=Ep7P4Iiy0IxPblmqTpt/WvWfcQPs2vFodiU6tPhFaxk=;
	b=FevDOAoCc7mETZTPZLTLubAH6/0Sst3qZffBzL3BLkEv2a+xeqF3kQ5NyLmdP5oNjkzc
	 LGeV9Y5EdZy9D0RRpKE75P9i5kiHSyc/Yai5J1HPpvoOvFGBbGBeDP+Q6Oyny0y9E+S1P
	 ReX49iXMbrKQ3F95HxaP4A/fL6HX1AKbgpqbZdjCYfH8aZOjqNGiu7fW/cDktDqLG+iXx
	 s/0ii/gsYIbkp3+fulS0Igwx3Q5hSkLrwlSlNXhLAS0GnDCAYpz7CKnbgtja32ZSImEoY
	 oqKT6Mm/imWnEfcVMKU47J8tPDaFXAeHRHDLw5kGosSQco2H9iftzn8iNBJpty6WnQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=WoYNrzDT;
	arc=none smtp.remote-ip=209.85.215.225
Received: from mail-pg1-f225.google.com (mail-pg1-f225.google.com [209.85.215.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0B26606A327
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 18:32:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0B26606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=WoYNrzDT
Received: by mail-pg1-f225.google.com with SMTP id 41be03b00d2f7-ccca948203aso7311298a12.3
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 10:32:49 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796063569; x=1796668369;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Ep7P4Iiy0IxPblmqTpt/WvWfcQPs2vFodiU6tPhFaxk=;
        b=Mm+97s6sKvtwQM3X7j2sD89kJl1Iz9rllQrfJcJAUCWx0pRxkxP2cy8K5CzmLdple6
         xJdGySY4DqEm2YQnM+pSjGyRf5egkn/K1CFAThMegZ5IXOv7gfm9T18A7lmbj1NaKw51
         D4qXpQTw+j6N6LOotOeiKIWCGKs5Hog2FjoJKOz60cBLeVp7/Wu9GAjXQIHceq7XgZuU
         ZffZxHMal5WSQjwuXB9B+h22sgD5FWa0ipQsuIz4Danyd8/r3soXabbN6+hQRL9PRAJN
         3phOTdlbGb0qbCFHc2Wf4XSPjgY8EHajbIFLrpJumZX1cR/qGnCl5nSJN7f855/hOE/W
         imHA==
X-Gm-Message-State: APuU4Z/own/0PW2jVjwF5S7m7RZ6CaQLWSly9wk2B7Ceu9hPO+dNQn+2
	CviAGoUQUsJAgjnlEvQVvqzCvDHjYl93ayGQ6//ywrI/Zp12p4as6o6Uglirh0Q12cmKaxf0S2a
	+kIPvIFO1VQdOyxj90+r7BuUIRRU4FC8FwTebeBXrjW0h/+BH6Rdd6kKJfsxwY9mw+f5FuMoNB4
	IGCp8kfIgWYbNP1nijZ0+8WtPUzBSMaP/R7lkCOunhr7nllJUwYX2cU7EXtDO5T05Si48tkBVFV
	RiX/2HjQ+qQ4ggK
X-Gm-Gg: AZFdTZdroKq4KKCioomNBUrGJuLtR8xsqpPsrQ8SMzudpK9OkdydCatn6+cPQJUNzJe
	cQIwB1hIJYYfG8+6ReCZ3lUSiP8QSAhFtJCcXD1HY0UHZFsF3ty7FqJOslS/pvRB+q64scicelS
	lRGY0SqILlolfdtBm8oJRElX/8WnOERJbWiXD/GN0ZJv6OYG+9E9eC6Qa88bE0DeJkXDSZWVz1V
	iGIy0icKxKfdvE3L1lqhI43VuQM5aDFKgc6i1EWtmY0dFfhRs30i6XRuSIqpu6eRP1I87b+yFMy
	hhRPPWvcefA1BoxB7JtTwmku4kcaHwpbbdifm+xGiK9v6pjFDWXavosN4zl0LTQh3CiBT4nSS7d
	qdDWpE4I7sSRo1Go2yID59uE5RK9LSUCO0jkef7CShYJoArN2KSVRsg6ziu2og5n7d1DDwRAgHl
	LcPw8H8xQe8md3bgkZqOOBUqikK7lyWctT3kzJbiyV76Y=
X-Received: by 2002:a17:90b:3e8a:b0:3b5:8d10:28b2 with SMTP id 98e67ed59e1d1-3b58d102a71mr2439374a91.44.1796063568732;
        Mon, 30 Nov 2026 10:32:48 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-123.dlp.protect.broadcom.com. [144.49.247.123])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b411775fa6sm23487195a91.1.2026.11.30.10.32.47
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 30 Nov 2026 10:32:48 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b3a74ee77fso6992883a91.0
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 10:32:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796063566; x=1796668366; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ep7P4Iiy0IxPblmqTpt/WvWfcQPs2vFodiU6tPhFaxk=;
        b=WoYNrzDTRBN/i3aZmF+r4vrgQp9HwTAN4q2Ats4ytp06agoDBY9nHKEV9z9m7tNTNB
         Ps5x8aSTNODpM6dQovkm7gIFy3ehE1hXq+o5zt0djLnF+ACi4XBF5Z+cqLIqHwUOVgY0
         CoxGdSIV3kd6Dkh4xs1x6kk/6R4UzuoZ/dIg4=
X-Received: by 2002:a17:90b:2c87:b0:3b0:a37a:230a with SMTP id 98e67ed59e1d1-3b41c911819mr32601460a91.25.1796063565931;
        Mon, 30 Nov 2026 10:32:45 -0800 (PST)
X-Received: by 2002:a17:90b:2c87:b0:3b0:a37a:230a with SMTP id 98e67ed59e1d1-3b41c911819mr32601431a91.25.1796063565293;
        Mon, 30 Nov 2026 10:32:45 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4efb59622sm14867012a91.4.2026.11.30.10.32.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 10:32:44 -0800 (PST)
Message-ID: <6bd219a7-72c2-423c-9e73-b2a6980c0995@broadcom.com>
Date: Mon, 30 Nov 2026 10:32:43 -0800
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
Subject: Re: [PATCH net] net: bgmac: unregister the fixed PHY on probe failure
 and removal
To: Simon Horman <horms@kernel.org>, netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, rosenp@gmail.com, rafal@milecki.pl,
 bcm-kernel-feedback-list@broadcom.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, linux-kernel@vger.kernel.org
References: <20261120003044.2366432-1-florian.fainelli@broadcom.com>
 <179548085846.3135.4498796165187686052@kernel.org>
 <20261128150858.GI31322@horms.kernel.org>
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
In-Reply-To: <20261128150858.GI31322@horms.kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 11/28/26 07:08, Simon Horman wrote:
> On Tue, Nov 24, 2026 at 12:40:58AM +0000, netdev-bot+sashiko@kernel.org wrote:
>> Thank you for your contribution! Sashiko AI review found 2 potential
>> issue(s) to consider.
>>
>> Critical: 0 · High: 1 · Medium: 1 (1) · Low: 0
>>
>> If you believe none of the issues are legitimate, please reply to each
>> issue of Medium severity or higher and explain why the AI is wrong.
>> If any of them are legitimate and you plan to respin, please let patchwork
>> know by including "pw-bot: cr" as a separate line at the end of your reply
>> (one such reply per series is enough).
>>
>> - [High] The new bgmac_phy_disconnect() reads phydev after
>>    phy_disconnect() may have freed it, which is a use-after-free on the…
>> - [Medium] bgmac_phy_disconnect() picks the release method from the
>>    device tree, not from how the connected PHY was registered.
> 
> Hi Florian,
> 
> I'm suspecting that neither of the above two issues manifest
> with in-tree DT. And if so, I'm thinking they are more theoretical
> bugs than manifesting ones.
> 
> But none the less, maybe it would be nice to make things a bit more robust
> at some point. Either by prohibiting configurations that lead to the
> conditions described at setup-time. Or making the tear-down more symmetric
> with setup.
> 
> Nonetheless, I agree this patch fixes a bug in a minimal way appropriate
> for net.

Thanks, yes, this is mostly defensive at this point, but it helps keep 
the noise floor level down with Sashiko such that subsequent changes are 
more meaningful when reviewed.
-- 
Florian
