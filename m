Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796272716;
	b=Rigy+w5qEqsofYnpzDhjf0MP/fx6TXytWlGipzCJriJRrx9QHBCkfWTcu2k+nSC87xL4
	 vXHgImGYLj6GQ7QBE/9PLSBPc7MP7dmd8Oym9wzvXEKbq4+HeqvpUMpu17TQPzg1KvGC6
	 toSbcoOnn9o6D+ewMvFaOiRSX5DhuKFCIFnt72wugrN/5Q2MzPm8THcPZ1E1lYEoeZIa0
	 te6DRTnC8tHiVMFQ5B7wczTn111Y8ougBm1S+g7xrLa53xw8N1siD3HuaM3Y9RIScZAc0
	 Vyv2ltp80FhyzjL8SQOSJiJRYIEhU0810QTciIkZNO+9LdGAgqiuFBLLQcBwANYTHsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796272716;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=b0uh64sPTB1j2bXBT6uim4/4QnCa/WyTOqH5f8BVnhs=;
	b=yagsnNw/QD61YRcWESF+csr3odJtc81v1fp8GO+AjbvJJasa9gvqJ5cDJM/ysKnSSwl2
	 iZf0xh5i1tO1hYx2Y76ny72fVTXDojaHBRfCXbz+fVv+3Nim6hVx8jv/SErhrXGfxuWzU
	 5MWP/HG4dd+BUfTTfS+CQ2YVZtG3Hzri3da6vFA3wgdbd4gGA280K9BvReTL3K6GYu3G7
	 CxnsDn1zdeHXLge4A6m0n7O4GbhDKT48YPEsfv8MMzMgakDIBBUpiiVMi22Y5tRvQupSQ
	 4IVfz6UY8y+e6wZ61K3cfC7+i7snCLhIFIF2B2wNBx1PrP1M/2cL+zVG2a9tPncsfWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=KNSIJy6k;
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1C3C606A32D
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 04:38:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1C3C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=KNSIJy6k
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3b520f1604fso3446013a91.2
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 20:38:35 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796272715; x=1796877515;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=b0uh64sPTB1j2bXBT6uim4/4QnCa/WyTOqH5f8BVnhs=;
        b=s/nAipPdDlGOtcfM2GFV+/olecnfCcRCR9WRLzmM7ekq1GVkq39wENBZ+zIoQKMDns
         k3Ks5IBrIoQDImsT+GKTF3F6tTzYpZDdyCjvGqfsFVN+rZOF72XHmg3NXMqO54cqK3lA
         TYdY37lSsHgmCF+HUwpyHoqSJ3RTNCUhX3Kr3kLUdUZFHLcSDsK1Mrw+m+unPgMj8Jte
         2yQGo17BnM5bhT/d/NHkD28gd/0tkhHV7uLn1wFz11WzXenUAjMjG8DEmuuo6wrdPgV5
         CTeKCgNTZtNwAr4KhgC1ceqgrB8blsSRyAAH6IVFPYBuXf/da8sscOCgTaMxgqEmrcIx
         Mvww==
X-Forwarded-Encrypted: i=1; AL+hErEd2UrR9L7t7ShPpwZRqkIfd0LkmYy6vkVBAlD/wRb1RNOmaPDeXh2uZBdaWGS82PnS6Q7m+J4=@vger.kernel.org
X-Gm-Message-State: APuU4Z90TKk/IAhAWUCDY2zQjsQzgmy24mOjd62wY/Vxy3LCCjQBgWF3
	vSPjt7nMUT+rB9lsHBNwqXnqE62ho8BQktfEB0t5s9guImd4aaIg88CWGi2XrOWbXq+RQMNNcXz
	o4EY3V+A8QUBzp+yK4C+qOXALqCLBNA4hZquwZ1yudBjjpRVSZimxUP1U7XyRXjPWiQhP79GKaX
	t8H669RaMi7vPIYvmZ8uaEG6KTtHXmFzps+5qsJ22ItyynRV2EWpmrX5ADkbqmSY50JVWygYeil
	apVjdHKxHl6VXly
X-Gm-Gg: AZFdTZfUUAReYKM2Qxc8JGeDSxDcgNx74+TEyjevqappRbWUJZMoWY3EJlB/clm+DD0
	bco3Hgi0SuQ+vHbwPNYK1S96gwb+bpKxhfez5KBzQ30JJVorwiqhT0iqPOl9enf97+GYehHwtI9
	W1sfVJrIAxOM/+DGZkMzvWEzXJHpSpMcsC319aJCV2lH3/yEKnX0vOeb6jCmshQbyXI9r1D9bHc
	dqJ2IyrlTvzMJbOaKj1t6nQIF2liqIEZgAYfPKzFwrlx3AqOrUMxptz3E43/ssiDs3+cnem7epk
	H1YL98NTYY/MH1I6WkBchKvYKTTZREwlP2qAGywn49izHORHkW9SNlo8UlvEu+oEnPZ/O905e5G
	xZnSl9KMdtcmvQDNef3L9rmf2qvPE6bjGSm6CbGlqoV9rIWbUgxpqQAkYHdW5NM3IkFrDoG5Qq6
	Go9jvRWLw+zpOeNc5hjcmvbm4GG3RgB/xzymehi1T2tYE=
X-Received: by 2002:a17:90b:1c84:b0:3b5:4f49:b828 with SMTP id 98e67ed59e1d1-3b54f49bdb8mr17013802a91.67.1796272714731;
        Wed, 02 Dec 2026 20:38:34 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b5c786ba4csm949052a91.8.2026.12.02.20.38.34
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 02 Dec 2026 20:38:34 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386c3309469so12203285eec.0
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 20:38:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796272713; x=1796877513; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b0uh64sPTB1j2bXBT6uim4/4QnCa/WyTOqH5f8BVnhs=;
        b=KNSIJy6krVya+cRlXDPE/Kd0lEQfUJgRmT0XIVcX9km8u1IBfJqdhTiQ6JXS3mSu5+
         twu4mT7xN2CNQRkocWFeP+SJ8xMh/mmMFaJHOt8QAV7ZC0TRjiJbL/8KGqK+hLdk16Y5
         icgOLxkCXJ2ivc4NgawfdNlfMNmLxRvFFGrCI=
X-Forwarded-Encrypted: i=1; AL+hErFsJUybRoZETyYPjMa9xx1KpGTM1fj1bAZmtbagjaS6+9OiH6Ps2rpg/jG/qoq8yI6amZB4fsk=@vger.kernel.org
X-Received: by 2002:a05:7300:51d3:b0:387:217d:98d with SMTP id 5a478bee46e88-387217d0b6fmr7520004eec.32.1796272712791;
        Wed, 02 Dec 2026 20:38:32 -0800 (PST)
X-Received: by 2002:a05:7300:51d3:b0:387:217d:98d with SMTP id 5a478bee46e88-387217d0b6fmr7519972eec.32.1796272711960;
        Wed, 02 Dec 2026 20:38:31 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3866f299d0bsm109321801eec.19.2026.12.02.20.38.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 20:38:31 -0800 (PST)
Message-ID: <6c32c119-26be-4217-ac8f-e74f543070d5@broadcom.com>
Date: Wed, 2 Dec 2026 20:38:30 -0800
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
Subject: Re: [PATCH net 2/2] net: bcm4908_enet: keep the RX buffers when the
 RX channel does not stop
To: Kordian Chmielewski <kudzo51@gmail.com>, netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?=
 <rafal@milecki.pl>, bcm-kernel-feedback-list@broadcom.com,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 linux-kernel@vger.kernel.org
References: <20261202095611.156840-1-kudzo51@gmail.com>
 <20261202095611.156840-3-kudzo51@gmail.com>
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
In-Reply-To: <20261202095611.156840-3-kudzo51@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e



On 12/2/2026 1:56 AM, Kordian Chmielewski wrote:
> bcm4908_enet_stop() frees the RX buffers even when
> bcm4908_enet_dma_rx_ring_disable() timed out, so the DMA may still
> write a frame into a buffer that has been freed.
> 
> Do for RX what commit e2785f0ff0a2 ("net: bcm4908_enet: release the TX
> ring on stop") did for TX: return the timeout and, when the channel did
> not stop, leave the buffers to the DMA. They are leaked: the slots
> forget them, so that nothing frees them later, not even the error path
> of the next open().
> 
> The wait itself can also give up too early. Its 2 ms deadline is counted
> in jiffies, which is a single tick at HZ=100 or HZ=250, so it can pass
> after the first read of the channel config. With the change above, such
> an early timeout would leak all the RX buffers. Wait with
> read_poll_timeout() instead, and still clear ENABLE on every read that
> finds it set, as the loop did.
> 
> Sashiko's reviews of the TX ring series pointed out both problems, the
> second one in a TX copy of this loop in v2 of that series. I have not
> seen the RX channel time out on the hardware.
> 
> bcm4908_enet_remove() still frees the descriptor ring, which the DMA may
> also write to, after a stop() that timed out. This patch does not
> change that.
> 
> Fixes: 4feffeadbcb2 ("net: broadcom: bcm4908enet: add BCM4908 controller driver")
> Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian

