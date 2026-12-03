Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796318746;
	b=wBuqBED4CQgX448NghUCwkAPbVVlSlQC+3dwTH/aj8rl6UTJJ7iA5MQTeS3ZWsLf0ivr
	 XNxVgaI5TMkoO9aOob70M288sgFnDJ3GyybGIgQ4ut+19HRw4x21rPLkUDAQ8gAEsAhDW
	 E5dlnW95pPHGGpdFl5xy90zdoSisxHX/W1XRO2CPLFNvUo0a6BMSQoM1uhTJtod0lq67E
	 nHC8PlJUwsUMqDj4n7Wluz+Uk7N4iEyD/St5I16KYqSUJZqaE0pehFMVOoutkkbiDy6lC
	 fJ8HBFfaLEO3jk18yLXKBevUGBtCtJjRK9T7Cs4v3ayH/gugF2yV/lTejDP6guyfNdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318746;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=5LxoCbA2Gr7zMWipBYdTdW7843ayu3Ldwf7G6OmRMNU=;
	b=UtZKV0mcmoiN0Zr/ttep/tnCsg2loL/zNgcmTUiesXgIRXXQ8tEVclDi4XetchoUOhbl
	 csa5H0M58oRxQAckxgTHCQYJMvTnDQSM6hcZmkFaERbx8bRcd9HBxGjEHaTKtR4bCtS3I
	 Ux+RfrWYyAiVXoTD0itHb72RZHTzgp/MIOCYmg2RitPCfJm0SaL5pz+Gh9Q1gQJyasu9v
	 5IFPu8tu5ajE3tqeKjaXvxYTWzm+MlD42ms7AdDJS2RM7Hh4ZPNwH6tuklCjGuGRD3cxN
	 Fk2oo0uW2AcKBP8bF/6+TGhjuYTkE68LIkVDe+Im3R9POIn7vKz+lUUi5gSBWe6undg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=S+aQOFjO;
	arc=none smtp.remote-ip=74.125.82.100
Received: from mail-dl1-f100.google.com (mail-dl1-f100.google.com [74.125.82.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A537606A332
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 17:25:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A537606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=S+aQOFjO
Received: by mail-dl1-f100.google.com with SMTP id a92af1059eb24-1b5d5f9938cso2182c88.1
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 09:25:45 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796318745; x=1796923545;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=5LxoCbA2Gr7zMWipBYdTdW7843ayu3Ldwf7G6OmRMNU=;
        b=paioHgb6Kz5LiEmIDO6FamkfkoiTfSFgHikqG07rfAyl5nGLTBu5msEE4OzqnxpEcP
         KZY3MKPrVN5pywwZzIQimjt85rEnBfOZNKeZBFOoJgtV1Ghrb9/KlUfjfb3Z5qAV9eV7
         K0Ly+7waWAgKEbq+m8goJpjKRbY9EFkC/E4Bbzd2F0sAeBfLHGfges58MYHEUIsp/1IE
         AvvPko3Iu600rPBr2j5tBocEs5BUPneShhOEDnCAiUfQ2lOBUVFX3PzPP2JsA9rx3RGt
         2E/XZJChYBknZGD58YKZWwqHTthKsrWRbIbR2ycwuqUAbKEv4Q5ohzitg8tZ7UvUD7KV
         S+aw==
X-Gm-Message-State: APuU4Z/N2Yvguu7fdK2rYmMAqTI0pE73hG7mjf6fKVHkNv9r7IJ+BJQ2
	1RtaHZrHvCbumsD/iwH/b6wHxsi2ENdWLvroCO9zcAg6v/iIVjYEkgYG30oWQzZSvzICKjjHjZ2
	7ZSeCdVpN1EOVjg+3ze2GyHeuE8VX717NwLtCa7IYBDel2cKzObCn/bKObaKJyFVWDMzHFklvu7
	Y+iw7QjvUGBYumQ+gVHKXRs4FwjlJCM9G9Bm26Y+tFdjCuJpb+2tnKsB8Essq8WpxcgJ4qJVn4Z
	RA4ODcMNmevPqyB
X-Gm-Gg: AZFdTZeglt2dI3kBlah3KpqFSa/6eeeIcSHyWMCga+8BvGk36ciMw0o4jqstvWgdUfI
	+GYZ+1omWB+y4SdlzEv6LUuVuLCIYCny9YostsDWsZiIkI00i69YqEfYFPRfnGw8j9pKHYI61ky
	8kdIHgMNF5eYYGPkM+9eSAt25qxfUcdOXxcX2uVyEwb1oGUVv9eemKiwsHhATPMil7i9GoZbeBz
	8aBnpvONcBIqFaR8Hg+xXnqoUtmK+GupdXzXJhtxkjL/tyx22LEYekgwjTThZql5hbfLnGKfgD1
	t+xwGPCHPL7tQnAsL8ClK6vvGAWm1kGDLt1xZj316fTfzR+Tc7BvxH0doIYisyEb7ve8kpz+91x
	WoB/vTAFIZxSaBsQ6VBXFJk4ShiCFH7yxJaEh5G1eXCjNd4cjjnAVJQzMsyNyrb+6lb8DNCZt34
	5ZALLIF9MT8RnaRNFGcbHfJ5tLX6/2VZVwGu/T5gORdaE=
X-Received: by 2002:a05:693c:8954:10b0:387:3203:ace4 with SMTP id 5a478bee46e88-3873203b0b7mr6054178eec.18.1796318744432;
        Thu, 03 Dec 2026 09:25:44 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-123.dlp.protect.broadcom.com. [144.49.247.123])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-385679baf51sm7173213eec.22.2026.12.03.09.25.42
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 03 Dec 2026 09:25:44 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f0a5868265so906255ad.1
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 09:25:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796318741; x=1796923541; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5LxoCbA2Gr7zMWipBYdTdW7843ayu3Ldwf7G6OmRMNU=;
        b=S+aQOFjOCirlcvcv2wDe88IhYwsuZCdca271seqEOOe1BVcQ0z5+fkdAVhe9br7jDe
         TmrW8IJZi1wUgsbHogXx+Bn994VCQDflqcQjOCaniNxBKrhLCbqjuIa6WCRSG00xaeZa
         DexC941AGsLp9XZgWFPqSzSgo8xtjIl54MmJM=
X-Received: by 2002:a17:902:e74c:b0:2e2:d834:a40f with SMTP id d9443c01a7336-2f03f0c1a98mr432412925ad.9.1796318741479;
        Thu, 03 Dec 2026 09:25:41 -0800 (PST)
X-Received: by 2002:a17:902:e74c:b0:2e2:d834:a40f with SMTP id d9443c01a7336-2f03f0c1a98mr432412635ad.9.1796318740983;
        Thu, 03 Dec 2026 09:25:40 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f1215d7sm220236865ad.65.2026.12.03.09.25.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 09:25:40 -0800 (PST)
Message-ID: <2d5903ab-4468-4ef7-b1c3-bebc25361980@broadcom.com>
Date: Thu, 3 Dec 2026 09:25:38 -0800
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
 <55909218-9209-46f7-a7d8-8c988702bd72@broadcom.com>
 <20261203080808.GA2943151@shredder>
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
In-Reply-To: <20261203080808.GA2943151@shredder>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 12/3/26 00:08, Ido Schimmel wrote:
> On Wed, Dec 02, 2026 at 03:37:22PM -0800, Florian Fainelli wrote:
>> Thank you Ido, is the AI review going to happen if it is not in the review
>> queue?
> 
> I see that it was already reviewed and currently embargoed:
> 
> https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261130222631.1786545-1-florian.fainelli%40broadcom.com

OK, what does that mean exactly? Is there an explanation of the 
terminology and the different states available somewhere?
-- 
Florian
