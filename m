Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797464962;
	b=oA9pAoC1dFxvXSCLYSeS6c+crDh3DY8mgFvkiyLZfy2VskX+4KxsHkxYiQMNFknkI1+l
	 vIYQHaMIbRr4Qx8zTB7nTqRx+sMmbaVDoiTCNJXlWT5uOSQfGN66WBGZj+1vIVps3tEnH
	 gp7X8xpAZA1prOnkDuVOygYTwtF0BmhwxXlUf/o2J6lvScoqQ5ISmwN+gmFNQbOPom5w6
	 BF7jVO7pZyJxY7dPpRrbR2xeht9LB9WQd+liODdjJLkX1GtRraq4YVKx7l9EIdSotIbzM
	 9PYi5YXUGzlPMIMkJVxzG4olegfUIv7WCqmY2AnBHVua9n+qF0xbuOHoq8rfkRgeHyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797464962;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=3ANNZfbcX56QJ/0ah/NTyr4alchdPQXPIEcPgahvHIU=;
	b=yVqb2JZYVPk/UvxM563hAhSOei9dxMD/mCa/8690woy/mmh2wdndjgsqxq/CdzWVKlVZ
	 zoMEDH9TByMObC3PHt04u7KkpzvQgyP/6mBwDf3kby2Srj45ddCK9MW7DPvVtukmA4RFN
	 t2PWUHi1/fgz2lW8qzR72HNvcjnTVw+Wzv7fDlTpChW+GOA7baKe41xlhoj1T4gC2XLqj
	 HdACbCwyHsaJHXQ5UICrnYXXNoUkUUHtOJvXej/kWvaKpazj16WvIyojylR9uPqBvyFxY
	 got+H8X8Ib4EVYp3VXDuJMFlvmR3E6PWOrauFqeN+LZBZz5D+TgWCQdXhC8lKk8MYBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Zuu0Chyr;
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF8CF606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 23:49:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF8CF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Zuu0Chyr
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3b962fcc344so56418a91.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 15:49:21 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797464961; x=1798069761;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=3ANNZfbcX56QJ/0ah/NTyr4alchdPQXPIEcPgahvHIU=;
        b=KtlpqtusLlmQhfzY1mstsWRGvSL9viaognEtKw1fC3+Z/WtwLcnUAnFRsdPisjo023
         NaxhdqXT/uml90T5levV3MvDbnhoqjSh5bK2cmvipn1V0jqBBo5xM7Ynh1WpnkR5S2U7
         pEOEXxoI2u/AeiBBb8d5CZdogwnK/ua36S91yW9pT7t9R+xULQC/YhRM45KH+CCAC3GA
         hvuH5hdRgq8Tr1lO0lVnv78n0U8tetFDY9CNgkePeW3RVenA4ZoiILxQJH0OaG1ycNo9
         7A9E5JU6dEhG/ZQKxFj+6ngtqS8zZsYxKk2e70Is/FDJ7ORqEfFgbDhGWZeV3D7y2VvA
         VvTQ==
X-Forwarded-Encrypted: i=1; AL+hErHnwUn02JMrR4foG4yBv3YOvb1OVXXBg+nUnUAN0/iLZvf21RrDW4wPazQZOViwz8hWynM2wXU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFeZdhydVHpsG+nxlxkjYjjvgn92qYjV+MWCJ61o8R2n6Zu7R40
	r0F6/D/OXwx62oHTAsWr2IJEn6ImYhCroMtJn1nr7e3appq+T7/m9j3Sya6gGgCbBckevfKMFo9
	odRcdiRqv35UhBxRklLHN5SC39mXBEpRqf0M0p/z2REfCcdi7pPAcEEEEOXG9x+N9fmxgTkIsOv
	rBfopC3uJolujQLs8BGilp610ngceIZ2b2cw2WSR0ok3CWDRlbmOSdN/7qBiBTMMnhAF8f1eIMo
	KuAEMlnNzcV282g
X-Gm-Gg: AZFdTZfSUkc1F6bWSO1l+rRjkCj6oErPtGCTp7Wb5YPeXXwzmrOLnF0KSHVvynIDYVZ
	fzdk4idfXfWYjoz3rvoGpHKjXXAS4yblmg6D0iSRrfymHsYpQnZbUDXdDoNBlkUyPep8dgfBZfB
	ixfFSv1W+jXhZ8eEaDQ2q/z3n8oWYe/VLcHmOsihaj3br4nOLdV2isPNB8NignDiYigSejwMc2r
	CwNMw0OqBZ2Lom1DULcOWLKO2/QO889s2Di+fGwrr/njMAPs0MS8S/eY3zgjwlMliR0BoglqZgX
	A8myZxP8skWwHvpLBEwG38SJa/JQ9JRPazXrg36JWG9VyGceUeWs3fIm9DkqfTjNVpmv20bISRU
	/SYPctPSNcqyUMgINSS469pNEpXY9dHjtYrEfbmGuQK8eODCdgP/x0b/JLN6aroHG7ijjxskcs6
	T9WFgXiCzbKDsXC0tZKkxI32lgQTClZCW0Ut6to+JqO+y5kIvt
X-Received: by 2002:a17:90b:5105:b0:3a8:c0cd:57f3 with SMTP id 98e67ed59e1d1-3b969f4a7d8mr289902a91.18.1797464960901;
        Wed, 16 Dec 2026 15:49:20 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b94580cda0sm1057608a91.0.2026.12.16.15.49.20
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 16 Dec 2026 15:49:20 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b6202bd4a2so382411c88.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 15:49:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797464959; x=1798069759; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3ANNZfbcX56QJ/0ah/NTyr4alchdPQXPIEcPgahvHIU=;
        b=Zuu0Chyrkon9C0ctbX9yB8cpfrU16Kd35Ubzof9Yt6V3aXgcnKdD7WqnEXK84AiC24
         CoPUR22jrsI6vrSSf1ixzGw118vgpVqpe5IovAIdOF2DVCJfXfuekVHa4pUH3ZCCEs+j
         Y2fTWhIVd3ARuDZpq7CTjSpEFq3hSVg8pDFq4=
X-Forwarded-Encrypted: i=1; AL+hErE3Y3a+p1RQGT7sdU0gHXEI3tggLJkHsRzflGkrPlRfQxjo2QkODGgfhW82WSs+wonKPZr+Cpc=@vger.kernel.org
X-Received: by 2002:a05:701a:8159:20b0:1b5:ff03:a5d6 with SMTP id a92af1059eb24-1bbff490299mr13870c88.0.1797464958913;
        Wed, 16 Dec 2026 15:49:18 -0800 (PST)
X-Received: by 2002:a05:701a:8159:20b0:1b5:ff03:a5d6 with SMTP id a92af1059eb24-1bbff490299mr13809c88.0.1797464957971;
        Wed, 16 Dec 2026 15:49:17 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b783dc76c5sm13368094c88.0.2026.12.16.15.49.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 15:49:17 -0800 (PST)
Message-ID: <1ccaa146-c980-43a7-83ae-e7a69af18ce9@broadcom.com>
Date: Wed, 16 Dec 2026 15:49:15 -0800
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
In-Reply-To: <willemb.1d249a6e694f4@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 12/15/26 18:19, Willem de Bruijn wrote:
> Rosen Penev wrote:
>> On Sat, Dec 12, 2026 at 3:06 PM <netdev-bot+sashiko@kernel.org> wrote:
>>>
>>> Thank you for your contribution! Sashiko AI review found 4 potential
>>> issue(s) to consider.
>>>
>>> Critical: 0 · High: 0 · Medium: 2 · Low: 2
>>>
>>> If you believe none of the issues are legitimate, please reply to each
>>> issue of Medium severity or higher and explain why the AI is wrong.
>>> If any of them are legitimate and you plan to respin, please let patchwork
>>> know by including "pw-bot: cr" as a separate line at the end of your reply
>>> (one such reply per series is enough).
>>>
>>> - [Medium] In bgmac_dma_rx_read()
>>>    (drivers/net/ethernet/broadcom/bgmac.c), a completed RX slot whose…
>>> - [Medium] Two paths in bgmac_dma_rx_read() drop a slot on its own
>>>    without setting ring->rx_skip.
>>> - [Low] The subject "net: bgmac: fix RX frame length check" and the three
>>>    Fixes: tags describe a length-check fix.
>>> - [Low] When bgmac_dma_rx_read() gives up on a slot with a poisoned
>>>    header (done > BGMAC_RX_MAX_DESCS, lines 511-515), it hands the same…
>>>
>>> --
>>>
>>> net: bgmac: fix RX frame length check
>>>
>>> The commit reworks the bgmac RX path. It now rejects RX lengths outside
>>> ETH_HLEN + ETH_FCS_LEN .. BGMAC_RX_MAX_FRAME_SIZE, parses the error and
>>> descriptor count flags in the RX header, and skips the continuation buffers
>>> of multi-descriptor frames. It also waits, with a NAPI repoll window, for RX
>>> headers that still hold the poison, maps RX buffers DMA_BIDIRECTIONAL,
>>> programs UMAC_MAX_FRAME_LEN to 1536, lowers max_mtu to 1514 and removes
>>> bgmac_change_mtu().
>>>
>>>> diff --git a/drivers/net/ethernet/broadcom/bgmac.c b/drivers/net/ethernet/broadcom/bgmac.c
>>>> index 9ef7307edd41e..840e15c361156 100644
>>>> --- a/drivers/net/ethernet/broadcom/bgmac.c
>>>> +++ b/drivers/net/ethernet/broadcom/bgmac.c
>>>
>>> [ ... ]
>>>
>>>> @@ -427,78 +458,154 @@ static int bgmac_dma_rx_read(struct bgmac *bgmac, struct bgmac_dma_ring *ring,
>>>
>>> [ ... ]
>>>
>>>> +             hdr = bgmac_dma_rx_read_header(dma_dev, slot);
>>>> +             if (hdr == BGMAC_RX_POISON) {
>>>> +                     u32 done = (end_slot + BGMAC_RX_RING_SLOTS - ring->start) %
>>>> +                                BGMAC_RX_RING_SLOTS;
>>>> +
>>>
>>> [ ... ]
>>>
>>>> +                     /* The header is written when the frame ends, after
>>>> +                      * the slot of a frame spanning several descriptors is
>>>> +                      * completed, and the end of the frame raises another
>>>> +                      * RX interrupt. Some chips also complete a slot before
>>>> +                      * its header is written, bgmac_poll() keeps polling
>>>> +                      * for a while for those. Wait, unless more slots have
>>>> +                      * been completed than one frame can use. Keep the
>>>> +                      * buffer mapped either way, the header may still be
>>>> +                      * written.
>>>> +                      */
>>>> +                     if (done <= BGMAC_RX_MAX_DESCS) {
>>>> +                             if (!ring->rx_hdr_wait) {
>>>> +                                     ring->rx_hdr_wait = true;
>>>> +                                     ring->rx_hdr_wait_end =
>>>> +                                             ktime_add_us(ktime_get(),
>>>> +                                                          BGMAC_RX_HDR_WAIT_US);
>>>> +                             }
>>>>                                break;
>>>>                        }
>>>
>>> [Severity: Medium]
>>> If the engine completes a slot and never writes its header, how long do the
>>> frames behind it stay in the ring?
>>>
>>> This break leaves ring->start on the poisoned slot. The slot is only given up
>>> once done exceeds BGMAC_RX_MAX_DESCS, which works out to
>>> 1 + DIV_ROUND_UP(U16_MAX - 1536, 1566) = 42.
>>>
>>> The repoll window in bgmac_poll() is armed only once per stuck slot, because
>>> rx_hdr_wait is cleared only at the next: label:
>>>
>>>          if (bgmac->rx_ring[0].rx_hdr_wait &&
>>>              ktime_before(ktime_get(), bgmac->rx_ring[0].rx_hdr_wait_end))
>>>                  return weight;
>>>
>>> After those 100 us, later polls on the same slot fall through to
>>> napi_complete_done() and wait for the next RX interrupt. Each such interrupt
>>> only raises done by one.
>>>
>>> That means frames already completed behind the slot are held until more than
>>> 42 slots have completed. On a quiet link (ARP, a TCP handshake and its
>>> retransmits, keepalives), could that take a very long time, or never happen?
>>> The old code dropped such a slot and parsed the next one straight away.
>>>
>>> The commit message says:
>>>
>>>      If the header of a slot is never written, the frames behind it wait for
>>>      the next RX interrupt, where the driver used to drop the slot and parse
>>>      the next one.
>>>
>>> Is that accurate? The frames actually wait for about 42 slot completions.
>>>
>>> The threshold is also sized for a 16 bit (64 KiB) length, while
>>> UMAC_MAX_FRAME_LEN is now programmed to 1536.
>>>
>>> [ ... ]
>>>
>>>> +                     if (net_ratelimit())
>>>> +                             netdev_err(net_dev, "Found poisoned packet at slot %d, DMA issue!\n",
>>>> +                                        ring->start);
>>>> +                     net_dev->stats.rx_errors++;
>>>> +                     goto next;
>>>> +             }
>>>
>>> [Severity: Low]
>>> On this give-up path, the same buffer goes back to the engine through
>>> bgmac_dma_rx_setup_desc() at the next: label. The comment above says the
>>> header may still be written.
>>>
>>> The late header write for the old frame could land after the descriptor has
>>> been re-posted. The poison in the buffer would then be replaced by a stale
>>> len/flags word that looks valid.
>>>
>>> When the slot is used again, the engine may complete it before writing the
>>> new header. That is the late-header case the 100 us repoll is meant for.
>>> Could bgmac_dma_rx_read() then take the stale length and flags as those of
>>> the new frame, and pass up truncated data or stale trailing bytes?
>>>
>>> On BCM47xx, cpu_needs_post_dma_flush() is false, so
>>> dma_sync_single_for_cpu() in bgmac_dma_rx_read_header() does nothing here and
>>> nothing else would catch this. Re-poisoning at give-up time would not help
>>> either, since the late write comes afterwards.
>>>
>>> [ ... ]
>>>
>>>> +             /* After the RX ring has run full, the engine completes a slot
>>>> +              * with only the length written, 0 or a bogus value, and the
>>>> +              * flags left unwritten. Drop that slot alone.
>>>> +              */
>>>> +             if (!len || flags == upper_16_bits(BGMAC_RX_POISON)) {
>>>> +                     net_dev->stats.rx_over_errors++;
>>>> +                     goto drop;
>>>> +             }
>>>> +
>>>> +             /* Do not parse the rest of the frame as frames */
>>>> +             ring->rx_skip = bgmac_rx_cont_descs(len, flags);
>>>
>>> [Severity: Medium]
>>> What happens if this slot is the first descriptor of a frame longer than 1536
>>> bytes?
>>>
>>> The goto drop comes before ring->rx_skip is computed, so rx_skip stays 0. The
>>> next continuation buffer would then be parsed as a new frame, with its RX
>>> header taken from bytes the sender controls.
>>>
>>> The commit message says the BCM4716 engine can write only the length half of
>>> the header. If so, the single 32 bit READ_ONCE() in
>>> bgmac_dma_rx_read_header() does not guarantee an untorn header. A
>>> multi-descriptor frame whose header is read after len is written, but while
>>> flags still hold 0xbeef, would take this path.
>>>
>>> The give-up path for a poisoned header above (done > BGMAC_RX_MAX_DESCS) also
>>> goes to next: without setting rx_skip. That path assumes no frame uses more
>>> than 42 descriptors, a limit based only on the 16 bit length. CMD_RX_ERR_DISC
>>> is cleared, so oversized frames do reach the host.
>>>
>>> In both cases, a forged continuation header with flags of 0 and a length
>>> between 18 and 1536 passes all of the new checks. The frame is then synced
>>> with:
>>>
>>>                  dma_sync_single_for_cpu(dma_dev, dma_addr,
>>>                                          BGMAC_RX_FRAME_OFFSET + len,
>>>                                          BGMAC_RX_DMA_DIR);
>>>
>>> The part of the buffer the engine never wrote is then passed up through
>>> napi_gro_receive(). For a buffer recycled in place that is an earlier frame,
>>> for a fresh buffer it is unzeroed netdev_alloc_frag() memory.
>>>
>>> Could this leak stale memory to the network, for example when a router
>>> forwards the frame?
>>>
>>> [ ... ]
>>>
>>>> @@ -1263,14 +1381,6 @@ static int bgmac_set_mac_address(struct net_device *net_dev, void *addr)
>>>>        return 0;
>>>>   }
>>>>
>>>> -static int bgmac_change_mtu(struct net_device *net_dev, int mtu)
>>>> -{
>>>> -     struct bgmac *bgmac = netdev_priv(net_dev);
>>>> -
>>>> -     bgmac_umac_write(bgmac, UMAC_MAX_FRAME_LEN, 32 + mtu);
>>>> -     return 0;
>>>> -}
>>>> -
>>>
>>> [ ... ]
>>>
>>>> @@ -1559,8 +1668,7 @@ int bgmac_enet_probe(struct bgmac *bgmac)
>>>>        net_dev->hw_features = net_dev->features;
>>>>        net_dev->vlan_features = net_dev->features;
>>>>
>>>> -     /* Omit FCS from max MTU size */
>>>> -     net_dev->max_mtu = BGMAC_RX_MAX_FRAME_SIZE - ETH_FCS_LEN;
>>>> +     net_dev->max_mtu = BGMAC_RX_MAX_MTU;
>>>
>>> [Severity: Low]
>>> This isn't a bug, but the subject "net: bgmac: fix RX frame length check" and
>>> the three Fixes: tags describe a length check fix. Through those tags, the
>>> patch also brings several independent changes into stable trees:
>>>
>>>    - RX buffers are mapped DMA_BIDIRECTIONAL on all platforms
>>>    - BGMAC_RX_BUF_OFFSET is rounded up to 4 bytes
>>>    - the RX header is read first, with NAPI repolling for up to 100 us
>>>    - RX flag parsing drops CRC, oversize and FIFO overflow frames
>>>    - UMAC_MAX_FRAME_LEN goes from 1550 to 1536
>>>    - max_mtu goes from 1532 to 1514, and ndo_change_mtu is removed
>>>
>>> The MTU change is visible to users. __netif_set_mtu() returns the result of
>>> ndo_change_mtu() without writing dev->mtu. So "ip link set mtu" with a value
>>> from 1515 to 1532 used to succeed as a no-op, and now fails with -EINVAL.
>>> Values up to 1514 now really change dev->mtu.
>>>
>>> The commit message also says "no frame spanning several descriptors was
>>> sent", yet the remote crash fix depends on the new rx_skip logic. BCM5301x,
>>> NSP and Northstar 2 were not tested.
>>>
>>> Could a minimal length check and rx_skip fix be split out for stable, with
>>> the DMA direction, NAPI polling and MTU changes sent separately?
>> Nah. That was the initial approach and this thing still complained.
>> I'm done here.
>>
>> Florian: feel free to ignore this.
> 
> Apologies that you ended up battling the bot on your own. Fair to be
> frustrated and good to raise. These situations are rare, but evidently
> do happen.
> 
> The one Medium issue would be worth fixing, but occurrence is rare
> enough that we can leave too.
> 
> Florian, opinion on taking this as is?

I am really appreciative of the 8 iterations that got into that patch, I 
do feel like it's a bit much for a fix and would have probably tried to 
split things up, fixing one of the Sashiko reported issues at a time.

Since this will eventually become a prerequisite for the Flow 
Accelerator patch set, I dont' mind taking it from there.
-- 
Florian
