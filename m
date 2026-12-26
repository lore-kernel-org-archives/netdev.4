Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798301727;
	b=syMs+KJaRmzrt3YqPpUpNZLZSnTa/3NzLaOP82hnsUFBwskMfjcJxvsywl3tnFq1rncb
	 KHaeT1SWS4D6az+UKbpXDGWs8Y/bGIRomj8BAk+z6kB/YpIAdAzz6FPDX/24MPlLdZc0k
	 2P3gD+BEqp82TZeLkJJymGBzH/iO4FuBnyHEO41uQzkjyIyK1q0d2omx7tpelHtK8e71u
	 rx2ecfwvHYjMFd0S4ykO7R/TvG7D+y8iyjUzCFDL5ljUWblOozkRd06+vsDoLNAbvMpO2
	 IhhoG385U2LZJUPXFAoPphp2vDZlp6eijpJn8tmm8x77CJksCtqf+mfJdZnmrGXuAdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798301727;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=BfOE20Ul9fpw4V8pQ2EiDZ1HJnUezPV735rynTugaZg=;
	b=cJLJMut6WZwT2TmpCyLnSL3QIsjhGumPAa5DfWGFbP7LpQLrKGWQtLFLYJzjO1UWJbKN
	 WHvp+cYuJzP08DoCz9ECkXNbaQHxXw8Pzr61Z795RD08hpdJHP+BH9kNgr0CpPGWI7QhK
	 si4ToB+GTmtsnKri16Dzesme62F8cDbgKBjaqJF6bbpK1O+6DyokIi7XU7y74CqfK0MUW
	 fUuGImHE/xncityjF8Q8EYDGKCK3LO+7Olgeozpb1L13jO7BfxjECWwXnVhx8Y08WwlYj
	 zYOoij+qBTQdaOmsUJH0hS5dnbyvzd8uVmZvd8P1e+hz6u9scJ81nVuV2UVkuXhqqiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="JmUpw/3r";
	arc=none smtp.remote-ip=209.85.216.97
Received: from mail-pj1-f97.google.com (mail-pj1-f97.google.com [209.85.216.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18302606A31F
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 16:15:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18302606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=JmUpw/3r
Received: by mail-pj1-f97.google.com with SMTP id 98e67ed59e1d1-3bbfd658606so1943619a91.0
        for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 08:15:26 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798301726; x=1798906526;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=BfOE20Ul9fpw4V8pQ2EiDZ1HJnUezPV735rynTugaZg=;
        b=Kzzt7botIuIiX2rekXi7FgKZ5NiWPkAlDIDRRmc0k16uOmWR0TROaEqkkaTypio/EP
         VPwuYsDZyTPRkMSarxjflDRPsHjy05Cdm5aAX/ELhM6Igk4hmi5PdvjbQ5LxDhycZx+u
         mgk051VKG7k3cHt0REPb+28MzHZGaUYDeRKb3KJu7FyYfqP0/1Qbud0Gs9xPnAvsl61W
         uI9SvP7eDiEA2PIZzGa0z2bMnxBHV180ib6YYnxUhOO1z2v13dzgIGOuM5HD5Sv72ptt
         F33jdw6wu/rFKnc3uALxVNmCAiuhuaYXVi2ZLt7w3FhD3wdU5HbNB3RaxwPnbLVGF6V8
         SlRA==
X-Gm-Message-State: AB4q+uEouxJ1TB7mXODj7MOWv1YvVsQ49EB+AGLdSrrbbqPDcpK6Fqt1
	ilJFITicosvaSRc8Bfl/c9rGgM9MQh03CUfbYnFP2hLQfj3B1MvtEUaHUv1Wwyt3szc6OnPVQ4B
	23SZ4ZfT5wFEtUlCKGg8cDzdOPvvTQMGGugjTanugJ33JzLsgBJtqy789eBVL8AGD7+0L96IW+A
	UiZl8kTHR51hIZDhZXMSHE52lGDofatenNs8/zzfULTjPLuEb3C+84ROGfNjUYzwfwu8G9nwSQT
	D2uC0ZEN0X5PiH1
X-Gm-Gg: AZFdTZftKuKtQa7KkRo4WQ7BonEY919/D0qGNqWNCXBvsTTlbbdU9LOrmiJboCYwr5W
	Y1TwyQyIT2AYPClKBJ0PmdSPo4Mkae9CnAphhmMxMvr2IT+T4fQygPW5QKM3oGf7vGRv7NM+JEz
	JbBrlpf2Qm6NH8auYaxQ7UMG2i4PTcgqsnCdKBHPWMCwQkP/HqzpekySGQUFJp3xdLMRj8+gk2h
	vJBw7yQCB4URcm5SeDbutZvwCGlCYq1axYtkUM4w0NY9bjdDSEaXFQlCIhR4JwQZlm4MO2QGYif
	WjMdh45VB/7MZ2oF5Q/0ASLzLnWcDOw3DleMLd2fvb+SAjJLO213370/6FM2LaWzOJxKdGvgLcH
	eXgO97N6vglu91EWGnym/iqzIMEoHu4UfdpCUs/zXaPpF73YwhQ8TywvSaqBqcMaVegxJmH/xHv
	swbzTuNwkHTYiFM1hT/cfz2a6dop6D0aea1xQ2UOrcAH/BLMf6pcI=
X-Received: by 2002:a17:90b:5109:b0:3bb:96bb:d146 with SMTP id 98e67ed59e1d1-3bbbbbd6d7cmr11875061a91.67.1798301726446;
        Sat, 26 Dec 2026 08:15:26 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bc60b81e4esm1208937a91.3.2026.12.26.08.15.26
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sat, 26 Dec 2026 08:15:26 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38aad61c18cso14681885eec.0
        for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 08:15:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798301724; x=1798906524; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BfOE20Ul9fpw4V8pQ2EiDZ1HJnUezPV735rynTugaZg=;
        b=JmUpw/3rucANIgusXKl8C682c5W8WqqOwQSG6pCE6xhI9hYse7Z8fGHflU2Gujdm4V
         YQDK0BsTvlhFyqByAFIFIZVK9urJopWk1X1ZSOaeNaBQP5rRVOt8ZiWgZuqEk8hhD/0j
         zZAxwvZfOl7bmI1r64ntsU6YxuolFJU2dMFJw=
X-Received: by 2002:a05:7300:f691:b0:36a:1709:458 with SMTP id 5a478bee46e88-38b27aa842cmr22747770eec.27.1798301724530;
        Sat, 26 Dec 2026 08:15:24 -0800 (PST)
X-Received: by 2002:a05:7300:f691:b0:36a:1709:458 with SMTP id 5a478bee46e88-38b27aa842cmr22747740eec.27.1798301723853;
        Sat, 26 Dec 2026 08:15:23 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3eff0d06sm6478600eec.17.2026.12.26.08.15.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 26 Dec 2026 08:15:23 -0800 (PST)
Message-ID: <1e047168-d8b8-4e42-b180-dd527cceeca1@broadcom.com>
Date: Sat, 26 Dec 2026 08:15:21 -0800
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
Subject: Re: [PATCH net] net: dsa: bcm_sf2: enable assisted learning on the
 CPU port
To: Kordian Chmielewski <kudzo51@gmail.com>,
 Jonas Gorski <jonas.gorski@gmail.com>
Cc: netdev@vger.kernel.org, Florian Fainelli <f.fainelli@gmail.com>,
 Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Russell King <linux@armlinux.org.uk>,
 linux-kernel@vger.kernel.org
References: <CAOiHx=mqK0O3POsw+Ku4LMmz4zLM8QcaQjbMc65Pw-VU7dBiUg@mail.gmail.com>
 <20261225153248.982772-1-kudzo51@gmail.com>
Content-Language: en-US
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
In-Reply-To: <20261225153248.982772-1-kudzo51@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e



On 12/25/2026 7:32 AM, Kordian Chmielewski wrote:
>> Since learning is controlled by common b53 code, shouldn't this be set
>> globally/unconditionally by the common init code instead of requiring
>> both b53 and bcm_sf2 to set it? AFAIU only one fix should be needed.
> 
> Yes, you are right. bcm_sf2 gets its dsa_switch from b53_switch_alloc()
> too, so one line there covers both drivers, and bcm_sf2.c can stay as it
> is.
> 
> Florian, you wanted to send the b53 part yourself. I can send a v2 that
> sets the flag in b53_switch_alloc(), or you can take it from here,
> whichever you prefer. I would drop your Reviewed-by from v2, because it
> would be a different patch.

Please go ahead and send a v2 for b53, thanks!
-- 
Florian

