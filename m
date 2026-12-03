Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796272620;
	b=cNFSDMpX3NH67HUbVHyIuI1I/JrS4QXELA97btcW1kTdVQGH3/bHI7qIfyyOSTccRXLH
	 RSWpc4Ahq0up1rApo3tjc3NqJnqUdXc4fbtusuQJzIlWSIsT0YJYZOlNV8HvM0waOuC9J
	 DBBSScV+tMNZQM+nYHj1PeCH58zCdbT9klTR1CNz3hPL4il7RtQLJ7oEF+k3LoZ5Gel2W
	 bj5e+8rpXrWLJBBMnDelz0tKdjo4ntYvVwvPhkuG69SH7+eoOoWqz6IJbd71ZJnwgmCSd
	 /px/7GyXyarc4f6wpJ5dBW5N/qQEL9WR3vFJXmXBVhYdA4+AxnLoRWFgATdeM6P2fnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796272620;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=KcGmpfiev7si1yQlOpdlIYOLji71mTx5SklXE2k3oM4=;
	b=qvXQzqVZvv1TAh37H/w5RkZIfEHr7rcILmhUUz7VobbErVY0PY3NjptewXbKtYtqrWn2
	 G+chD6xeXcNzl36AgYYETFK9RpYBScBi9U8xSMBK6M1SVgavBg/qOr7iHadbH0C50wMZV
	 oeX7807jKRMK0R2xWHuTJ+wS9azQEyHdyRlwImOTgXbAHOOFNOSGp95R/Da8cC6oBxw1T
	 nA9OR8Dv9e9NJdCaO/ObtpePVZMWARkdLUIW6bH+B9wDqI3BUNgAIiTKinfSZVMdaGBNq
	 hW/c+K0jlabNplmpidMOuMTzoUgOh/eKyNEQ8qrMXlG3aAb4E1K+T3ukYx3Sp32EO+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=NrCBScsm;
	arc=none smtp.remote-ip=74.125.82.228
Received: from mail-dy1-f228.google.com (mail-dy1-f228.google.com [74.125.82.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3979606A32C
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 04:36:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3979606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=NrCBScsm
Received: by mail-dy1-f228.google.com with SMTP id 5a478bee46e88-38692f62b22so4600154eec.0
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 20:36:59 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796272619; x=1796877419;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=KcGmpfiev7si1yQlOpdlIYOLji71mTx5SklXE2k3oM4=;
        b=absFmdoWB629Xda8YRH6ItcaVtArhLxwK0Xdzzy2ouB+A+bvhTGTbVkMQZrx1Gg2zR
         DuBLDFDTU9eYry2qasm4HOb4FeMrKTc0RTgX0ZON7xzbl6m3zGNo04nbZB6cH7pPKg2c
         vcrWccBoWE0Sy2jyjaIInpRCwaoMUhY8wcG7OxH407O+Twmjc48k3ZzWKlzQRAI1WBCF
         tZqa7MMlC+5331GUYCJynnzcNTPLZgib5ByMRzfrtqQ2G+3q7yYtJYjBBVXwb09lXGil
         rJqHQjgUSK8IMLmXe3d3WNDFp44vPpxavMwwFTUBqxascYiLANoN9TzU7H4qp2q71Aed
         fUtw==
X-Forwarded-Encrypted: i=1; AL+hErHZGomVCMlOmuv3m3Q1Gr6sxfe+jYtpaT9USMVfvuDMl+WDOsG5w8ADJnTMf8T4Rql5FJFla/4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+fEOIuwPq9c0C6moSNcgVS2bGa5u+hT2nHUPkDHM4tJr8n1Ip6
	Y6Q/Rf4WuSxKzIH0hIcGwd8UmtlgnUhNFlWxlV2F040ML9Iq+I1dx0xzyyGx9ELUz7dMwJEM0/0
	k+WHrTuXMO4Q8oGObpJ5hTDuJmFdw9RBxMq+fe633BxmyCxRCKCCQdOtKVL/MpBZjSSmI2F3GfN
	KwfRWbtgMcNf4wh9inSZgIm+lp/2tLsAqRCMrUcmY6BoF9xlEkzn7neKe5nBdRZophEvAOisFwH
	mbkP5ndrh/ACxTh
X-Gm-Gg: AZFdTZfketGuvCqkCNIBcOXq0HhwDmgLxVnkMCTUzCIDxoDGxDafMZlXnN39+85VARg
	BUYH1irnfLPPvjH0mHQHveSeRx+HU301NpWMuSTHKVNwuYe4SlmyrG9vfeAdVpzr3RpzsY5QVFc
	AduZihlMSRJVUCmT4qtNtpOHBo98eyDAhtLhRDoFm7SQYfjeAvCprDzzFTaHXhM1Wmia9Tr01JM
	fPsW5smuyRpYELM+WUGy76/DVb9PUZrJXsAM+2wWahtcmAJhMomtEr9moD5+biqa3n0fbTD5Jy1
	Jpv32AK1/ZpsYUnIgD7HUA5pN9ObNSQ6j8o4LsOEjrmJ+zi/iFpQ/Zmb57vUCM8Vi3BzOSsZguQ
	gK4CthmEwIbWZvb1145lRZ0jZPmvlBiKSk0T55YH/CZCLRDF1VeHkbzWbvvEuNnjUApcP7MgzZl
	UxuD8o6KTjqbJMi2qrZAtjpQ6LLlUzBo/yenq8vC9Lf+E=
X-Received: by 2002:a05:7300:d401:b0:362:fa87:2aa6 with SMTP id 5a478bee46e88-38569256f32mr37847635eec.0.1796272618478;
        Wed, 02 Dec 2026 20:36:58 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-385677c0c07sm7349865eec.19.2026.12.02.20.36.58
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 02 Dec 2026 20:36:58 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-382af5cfc58so8815171eec.0
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 20:36:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796272617; x=1796877417; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KcGmpfiev7si1yQlOpdlIYOLji71mTx5SklXE2k3oM4=;
        b=NrCBScsmsHR+lujQKqm1SXAV/aDz4wCFLihrWqey5JO2x+J7G4FS7Mwp6qpqI+vCoi
         u2S3O6zctYzW36mmdSND5fEDe6Yq14iiZrlBSZZdPW2nHGmDcD1QPqOHdgdUSxJVDy8U
         nFlRwZZ0M1CxRDzj7JLSz44oF5qcJc/CB9mU0=
X-Forwarded-Encrypted: i=1; AL+hErFBZT1VsQ7eyHUjKyNxRQW6MQGpnBkXaVIVEsJrhgdtt95MC7HNL6GrJszwjAM+98/p0dvQ+QM=@vger.kernel.org
X-Received: by 2002:a05:693c:4146:10b0:387:1be3:2c1b with SMTP id 5a478bee46e88-3871be47e6emr9503576eec.15.1796272616640;
        Wed, 02 Dec 2026 20:36:56 -0800 (PST)
X-Received: by 2002:a05:693c:4146:10b0:387:1be3:2c1b with SMTP id 5a478bee46e88-3871be47e6emr9503552eec.15.1796272615979;
        Wed, 02 Dec 2026 20:36:55 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386aa203267sm84398870eec.0.2026.12.02.20.36.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 20:36:54 -0800 (PST)
Message-ID: <753af079-32ba-492d-ba9e-c39113557b06@broadcom.com>
Date: Wed, 2 Dec 2026 20:36:53 -0800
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
Subject: Re: [PATCH net 1/2] net: bcm4908_enet: keep the RX buffer when the
 refill fails
To: Kordian Chmielewski <kudzo51@gmail.com>, netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?=
 <rafal@milecki.pl>, bcm-kernel-feedback-list@broadcom.com,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 linux-kernel@vger.kernel.org
References: <20261202095611.156840-1-kudzo51@gmail.com>
 <20261202095611.156840-2-kudzo51@gmail.com>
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
In-Reply-To: <20261202095611.156840-2-kudzo51@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e



On 12/2/2026 1:56 AM, Kordian Chmielewski wrote:
> poll_rx() refills a descriptor before it passes the old buffer up the
> stack, but bcm4908_enet_dma_alloc_rx_buf() writes the results of the
> allocation and of the mapping into the ring slot before it checks them.
> When either fails, the slot is left with buf == NULL, the old buffer is
> lost while still mapped, and read_idx stays on a descriptor the DMA has
> already completed. A later poll takes that descriptor again and, once
> its refill works, hands the NULL buffer to build_skb(), or to
> skb_free_frag() on the bad-frame path.
> 
> Allocate and map into local variables and update the slot only once
> both have worked. When either fails, drop the frame and give its buffer
> back to the DMA, so that the ring keeps going.
> 
> Sashiko's reviews of the TX ring series pointed this out. I have not
> seen a refill fail on its own on the hardware.
> 
> Fixes: 4feffeadbcb2 ("net: broadcom: bcm4908enet: add BCM4908 controller driver")
> Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian

