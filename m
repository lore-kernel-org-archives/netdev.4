Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665414;
	b=1C7jKjY0WELFC3n3bjLjtkwsjA0E6z+Xb/E+0HZMVoYui/cK01opDiYPt2M3k5iGqJ1x
	 Q5KfK4h2vNBXOf50C094ByY8MLWwA/gxj91IEgS9RErpy1eXnJ1i3IrQrzxhSfGuTDfOV
	 OfSlIulm7uzZi9ZEkdKsrd3cai4b5/QHOG4ySA6p3fujmz/sBZRO7EWL/d192TDqt1pmu
	 CDmIK+JlpL5nmHfGp9j/lwQaY6+TON95QsF53VB+Fq0jdOyJpi8WVFTiKQEwgRfgQcDdn
	 iYD0mBEcWI26giWG0ZHHdpiN7jFNCqRP+O80nzGoCWjXwxmKAKvjDe/l0WSOOjWebug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665414;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=50PlJQKLoT7F+wIyvlXcNOqFVvFbt9dZSpyTLUE4J6o=;
	b=P0Jnz7cImUQ39776c604nAYbK/iNQ0oHlZa2TFcKa4MiDUQ6h2lM+fPOOjKpHXhfSTkP
	 15de0rbc3mh/jq/OTBj7wPiv/eEwZb1pQWgS8AT2mELJJ9ag8DMgwR/enXqevSF9sVqYB
	 hGPCMhvG6WTmsnC8aCwprVbfkMjSuxolOXfX0PVXUDNlWRzO/mckvZPIyslNE+cnYmhor
	 H/pH9q/NxWrFf+LJ8IuhWZiOB6ClaCNl9GQbDYpvCQ/BxFHIvO5ksF1ug+11dYx2A6ado
	 uK5DUMjoalr30KJ6wsGz9ZdMtl5ITaRY/uC0+hFvU7VdhnaS/4w2Z2gkHHP6eP0tf+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=iC5Z7Q+p;
	arc=none smtp.remote-ip=209.85.210.225
Received: from mail-pf1-f225.google.com (mail-pf1-f225.google.com [209.85.210.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E545606A31D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 17:43:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E545606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=iC5Z7Q+p
Received: by mail-pf1-f225.google.com with SMTP id d2e1a72fcca58-8e1e3569cf9so593635b3a.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 09:43:33 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796665413; x=1797270213;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=50PlJQKLoT7F+wIyvlXcNOqFVvFbt9dZSpyTLUE4J6o=;
        b=cU3rwpCmMBvnEtDjQd18smTbKTx6dhgYxdLw31lczj7lQe21/KV64JndIMlkfG93u7
         yqhO85igyESc6nYW17I4NlhcDa867fx6HaQlkjoZN3dNuM9bOartNYG5OP73aPUbQBY+
         LilYj1/5C6NHud4dPD/1TQvTidXzLyXXdxx9O5LaAusPl/rL7kHgdBxTfzGhD+Ijq44D
         nYP0Ew95iZm8ZPLyqG/sQT61egYDDLxMxZznM83JEK6bc255ixLPdHCyz52x/fD9y28w
         IqSbaI6n3bASC7jSJs2JpQIKiG0UGgdpg0zimGCs5BDui5e8Dm+9erlYUZoDBQIvw1uZ
         W6Iw==
X-Gm-Message-State: AB4q+uFR7lhDIiRRfOy7GkZfTbMdS4tVZO8XMWkO5G9QsZ6MbBNOX51h
	tBKofhVXt/DzPLyZz/OvrQWjx5MsU7pCuJ6QrWiERbGaBcSOYvqunS2ETIZ5cLceATD99NOVsPf
	npSUpgaROk7FuxnXD/sU8gKmNxkls6nPpagQ2oEDklto9Jn1Oqj4xfFyfWY6X5oUTWDY23kJMfU
	ZJkjzuAdGAj6OU2DAFWG8WT81bVeVPbw0r3d+cCpBGCcKyGn4SLUX1B75TNtCKN9FMqvbcwFVBN
	A7u+OEVHn/ukJpw
X-Gm-Gg: AZFdTZcRYE1973JD5mDC2KqDXvvMuBzb1YCCft9JmIVMElerjjLSlfF1E/I+/NliFtG
	R0IOyr9T+LYr3sC3PjTT4ZsGzuYlEBG09KGPkDJDoH5CT9Eq+r4sr3ApJvt7N6pBZHFEucLUbYh
	+bZyZeemkvgBe2dJ0dp5/h4aTMf13FCC26jJEgQqJj5n7O0MwLD3zeueQ6wOrtLQkoPT5TuOVTR
	UlkiqDYLOcsE1O9I0YJKJN8UzCgEVxYKrUIbYLhZ9lhfavYqOEC7m3pFxaN3giBKBHkzbR6nF69
	Lp2zu8IjvnKTRJ9asM0+qBlELd6Cj0mr6eBXq4S8K76H3RR4kybhqNRlHSmt9p3KZ+VsJD83uTR
	6sfNJzFVqjfGU1SAlUrFKQCPEAEhsFEpTq8sMjeTXcRknxXa3QDsElTsorhAD/jB0OREyZAZXLj
	JDwUkHFGE7iBMS0e3wVwLF65NKIk1lmBmlV0kqma42Pk4=
X-Received: by 2002:a17:90b:2e0b:b0:3b3:c3b9:7de6 with SMTP id 98e67ed59e1d1-3b621419229mr7569661a91.13.1796665412707;
        Mon, 07 Dec 2026 09:43:32 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b84bd05fcesm104752a91.1.2026.12.07.09.43.32
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 09:43:32 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-921df0f173cso68076936d6.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 09:43:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796665411; x=1797270211; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=50PlJQKLoT7F+wIyvlXcNOqFVvFbt9dZSpyTLUE4J6o=;
        b=iC5Z7Q+pE3lUgHEWgU/kP606MHKnKj0Eo0XQ6Q39DA5LHtRXQ8vGZNREyK1XNJrAt9
         SwkV/Ku8lagfZpVh1k61MSFYN1bG3ERhJdlimvlIonaPTmHJQGWtel2XpXeyrZGuWfD7
         cLMxORebvtPx+bMD9+U3ezx5NlXdT3DH6K4F4=
X-Received: by 2002:a05:6214:2241:b0:921:2a52:7961 with SMTP id 6a1803df08f44-921e244a8eemr173208376d6.11.1796665411225;
        Mon, 07 Dec 2026 09:43:31 -0800 (PST)
X-Received: by 2002:a05:6214:2241:b0:921:2a52:7961 with SMTP id 6a1803df08f44-921e244a8eemr173207836d6.11.1796665410532;
        Mon, 07 Dec 2026 09:43:30 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e8d35af6sm80098236d6.16.2026.12.07.09.43.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 09:43:30 -0800 (PST)
Message-ID: <034d3abc-042e-45fe-83bd-71fa36a27dcb@broadcom.com>
Date: Mon, 7 Dec 2026 09:43:28 -0800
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
Subject: Re: [PATCH net-next 2/2] net: bcmgenet: add support for NETIF_F_RXFCS
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, opendmb@gmail.com, nb@tipi-net.de,
 bcm-kernel-feedback-list@broadcom.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com
References: <20261204230048.3554713-3-florian.fainelli@broadcom.com>
 <179651344418.3148.7595047173402615204@kernel.org>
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
In-Reply-To: <179651344418.3148.7595047173402615204@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 12/5/26 15:30, netdev-bot+sashiko@kernel.org wrote:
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
> - [Medium] If NETIF_F_RXFCS is changed on a running interface,
>    bcmgenet_set_features()…

Correct. With -EBUSY returned from ndo_set_features(), the RXFCS 
difference stays in wanted_features and makes every later 
__netdev_update_features() call fail, including the ones the stack 
triggers itself such as netif_disable_lro(). v2 drops the -EBUSY and 
adds an ndo_fix_features() callback that pins NETIF_F_RXFCS to its 
current value while the interface is running. Other bits apply normally, 
nothing is logged as an error, and bcmgenet_close() still picks up the 
deferred change through netdev_update_features().

> - [Low] net: bcmgenet: NETIF_F_RXCSUM stays reported active when
>    NETIF_F_RXFCS is on

Correct. The same ndo_fix_features() callback now clears NETIF_F_RXCSUM 
while NETIF_F_RXFCS is set, and the RXFCS test in bcmgenet_desc_rx() is 
removed. I did not fold the FCS into skb->csum, since losing RX checksum 
offload is acceptable for a packet capture/debug feature.

For patch 1, I am leaving it as is. As noted in the review, the 
intermediate state has no runtime effect because NETIF_F_RXFCS is not in 
hw_features at that point.

pw-bot: cr
-- 
Florian
