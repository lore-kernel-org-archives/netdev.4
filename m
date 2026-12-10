Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796941337;
	b=JtWnx2KGDxwW6/63WoeZd50yr+w6OzGJ2TDGbSCemx4SGaQ1r4L9rntvwStaJcwNVxQo
	 H5iUETcC5aDDwj/00gXxJvReh1sPnF+EMjUXRYrEDQqs4LexLy8aLWlu2K6UDaJkPAp5y
	 3IBv8nF+R7c6InvrQj14JiFIAg2i8rcgxJt+h+eaSvMyt0nG3vtSam5pAtmcyuH1OemPB
	 0kz7hmyq7EHBHXOIzPXPQW5VvbdVFW13acR8yRa6kexb43VaUsHPfp4k6yPPGvEN4cQ0R
	 U4FT5H3J9/0roIsO/F30hcUYi2dWMRpk3jog7Ii+6ttE4c0y7s7nnXl76aOSzeKMQ+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796941337;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=8SmLKLgOcOsCVpoXafk26KBF/ll/vuaUPFX+1o9hnqw=;
	b=Op0Q7evoEpekGXNIfyTO30Uxq3WysciyrWtTBG3ThS5aq9wRoRVgpuzMsrzEAUbJdqYZ
	 Bc1cOsvICq2VrwbgToBU/KEFsyF5//aqvraCX4h1SAdpfCrHZQrDVq8nBX1arPeiN+v11
	 9j0IIIE+CY9x8OaGt2oIFX0K2R9K0t/OVNI6Ou83Pw/3rCJ/cdU0jHWwTQfIRbJAFXq/w
	 ggftQ6b+BTKGmUEJJhWv1RViRDUapsQ0cBiLKzB4gJgo3itqKWncBrT+AIUaEOdODQ5t1
	 FfxUAobKRrbqdy9ABRfU9xce1zreDxnIzdvWDAQ9sbfWVqQvMfdXyenWjD+cZqgdWWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=BBe6O8lk;
	arc=none smtp.remote-ip=74.125.82.226
Received: from mail-dy1-f226.google.com (mail-dy1-f226.google.com [74.125.82.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6B3B606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 22:22:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6B3B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=BBe6O8lk
Received: by mail-dy1-f226.google.com with SMTP id 5a478bee46e88-3874cf7625cso263873eec.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 14:22:16 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796941336; x=1797546136;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=8SmLKLgOcOsCVpoXafk26KBF/ll/vuaUPFX+1o9hnqw=;
        b=Qxmj5tVbTtXjkyoVgFQtTGmTqz/ZyhL14S3mJZ9Cl3LN2CofPg8oTGZfXJCpnsORi6
         FAtAA7HfZT10xytBlvYU9OrMVrfasTP9qbbp2wa55dbRJuE8fs6jBli1E1HtaCZH6yO3
         HbNBS6yt3wqGJxCzjfCpfENFIkActp9cmNGM4VK07F9Y2xLpkh1msFIWCWWSc4NTXWLV
         ujzxY2+VN2XkKRsroQgjH0fv9mm67NHwxfvnlu//8edj/xZnBENLOYv67lX6vUFZ+ZF9
         WpAZ0NkopkkwtNBiUIzyfQ3eYvNnZ6g5V7cWq/it2FlxEIlvV5j5wMJH9rhvwIGOkOCS
         6J5g==
X-Gm-Message-State: AB4q+uHbshvt8gNkaX9q9XsPaXQH3OTl2VWi//N3gZtu7OlFfU/+Sxss
	pwVm60iwtAPpoKQBMcTNcvv5eRwtflwGKWCE40uOHjDlQvW15kQIL4xA8QgXkB7rlZkq+dzEsO1
	rI7pDblITq12t3TAyS/5dfchqZPIzqsV0nUFZ2tyPnlmgzIA8+Fqw/BtQ7Dujw2dixPhacA9kxX
	CZeYK0TsEaE4LvetKrnY/WKbFiVr6ufHRoq52S9nL5MvKcW+sS0TVmoCNkaFfBiFCwm4tN+ZOJF
	yz5WtgLRTOMg99p
X-Gm-Gg: AZFdTZcfCX2GJaM/e34g103va4/Lg9M3wecSLZfdWb9m0lJUGhcYjaBd28oxdgm8FHx
	FEHALcZHKFHd5+QAXY87Wq04UJjgbTL6J4um5VH1t22u9OD/9N1ZjgdwHttVBYsrSZIFznHnJ3u
	uuWyYz1blZRj6UMJnkoV1RXIX3u2n5qxc+qvt+eee9OHm5bPo10nrdTa+NnnzZrSj6VQe2ql9AQ
	olrREDBdHzSA1Q0Cyw8lhrpPPAxLFUJOAnoeVYMNy65+jhyCmh8VK1tllnOw7J9+5bZ4nQNiiwg
	8qkNRcrTEerZZ2Tx7iEDYG3nUq5BAg9slptg8RzUqyP/Naz4SlofWkwB7NxGl+o5gXl/za8m4Ig
	rUWtMDejE8zabU6f/Pm14CoDeTkNEH4m4Y/D5/vxPViMMMqZZgr/Ad47n4ifgMovQ3eQ/YL/IIx
	KgFL2AIojInvj5ev4yJkj6sD4exRQHlQipRoa40sr5+9k=
X-Received: by 2002:a05:7300:2214:b0:385:1e1c:9ab5 with SMTP id 5a478bee46e88-389e3629931mr506008eec.20.1796941335427;
        Thu, 10 Dec 2026 14:22:15 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-125.dlp.protect.broadcom.com. [144.49.247.125])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-389e466a734sm32541eec.4.2026.12.10.14.22.15
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 10 Dec 2026 14:22:15 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-53639e47be2so3889441cf.3
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 14:22:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796941334; x=1797546134; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8SmLKLgOcOsCVpoXafk26KBF/ll/vuaUPFX+1o9hnqw=;
        b=BBe6O8lkEr2Y56mxKsIe0R31rqOu4L/yD+3BUoCX7VjC1zOsSPS9im0B1OtA+hKrLh
         f4M4r9lRqL52fOmCX+dsm6Q9z9WsR5S3MTW1CgHnvQmr5hZS405K/L0m+gHnfhyHNdLW
         LX48+kJAcYBIQdM7IfI9VBrDIDnI6la0kkE7A=
X-Received: by 2002:a05:620a:3190:b0:94a:6de0:5f9c with SMTP id af79cd13be357-94ae6eb2509mr73992185a.80.1796941334106;
        Thu, 10 Dec 2026 14:22:14 -0800 (PST)
X-Received: by 2002:a05:620a:3190:b0:94a:6de0:5f9c with SMTP id af79cd13be357-94ae6eb2509mr73987985a.80.1796941333544;
        Thu, 10 Dec 2026 14:22:13 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae50f2e3csm69469885a.38.2026.12.10.14.22.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 14:22:13 -0800 (PST)
Message-ID: <578481be-17ee-4e2b-a392-d4d1e825eab7@broadcom.com>
Date: Thu, 10 Dec 2026 14:22:11 -0800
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
Subject: Re: [PATCH net-next v3 0/2] net: bcmgenet: Support for NETIF_F_RXFCS
To: Nicolai Buchwitz <nb@tipi-net.de>
Cc: netdev@vger.kernel.org, Doug Berger <opendmb@gmail.com>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
References: <20261210181657.923745-1-florian.fainelli@broadcom.com>
 <96948d879c66a40fb44fdec50be13c2c@tipi-net.de>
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
In-Reply-To: <96948d879c66a40fb44fdec50be13c2c@tipi-net.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 12/10/26 14:04, Nicolai Buchwitz wrote:
> Hi Florian
> 
> On 10.12.2026 19:16, Florian Fainelli wrote:
>> This patch series adds support for passing the FCS up the networking
>> stack which is a feature that the GENET controller has always had but we
>> did not wire it up to NETIF_F_RXFCS.
>>
>> To simplify the implementation, we mandate that the interface be
>> administratively brought down in order to toggle the 'rx-fcs' ethtool
>> feature bit. Doing this live would require draining the entire RX path.
>>
>> This was tested on a GENETv5 board using a BCM972610DV reference board
>> using runtime tests as well as across Suspend-to-DRAM (S3) to ensure FCS
>> on/off survives properly.
>>
>> Changes in v3:
>> - Patch 1: unchanged
>> - Patch 2:
>>   - do not account for the forwarded FCS in rx_bytes and in the DIM byte
>>     count, since rx_bytes excludes the FCS (Sashiko)
>>   - reword the commit message to describe the successful Wake-on-LAN
>>     resume path accurately and note the dependency on patch 1 (Sashiko)
> 
>> [...]
> 
>> v2: <lore link to v2 here>
> 
> Placeholder still in here.
> 
>> [...]
> 
> v3 looks identical to v2? Did you send a version with uncommited changes?

The changes are/were committed but I forgot to refresh the patches, my 
bad. I will sent a v3 in 24hrs with essentially this diff:

diff --git a/drivers/net/ethernet/broadcom/genet/bcmgenet.c 
b/drivers/net/ethernet/broadcom/genet/bcmgenet.c
index 233c955861c4..f83ac694a7e7 100644
--- a/drivers/net/ethernet/broadcom/genet/bcmgenet.c
+++ b/drivers/net/ethernet/broadcom/genet/bcmgenet.c
@@ -2508,7 +2508,12 @@ static unsigned int bcmgenet_desc_rx(struct 
bcmgenet_rx_ring *ring,
                         }
                 }

+               /* Do not account for the FCS in the statistics when it is
+                * forwarded, rx_bytes excludes it.
+                */
                 len = skb->len;
+               if (dev->features & NETIF_F_RXFCS)
+                       len -= ETH_FCS_LEN;
                 bytes_processed += len;

                 /*Finish setting up the received SKB and send it to the 
kernel*/

-- 
Florian
