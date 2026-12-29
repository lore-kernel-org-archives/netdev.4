Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798565010;
	b=4iXCSKXMs5/G53mtJFQB9c0EASZYuUxEpjr5wjujpdse4EwuCahgpX/pu3VTvahZe/mA
	 6Ph4Fz3U2qpN0SNOQ/cicglGEo7OmCAleT3H/QOCTQqjoiOS01Gd0rzAxTXAVj1R984A5
	 37iQ38P6Qq6KDCfOT7qHQ1ewHDSjZauYZE+vCj/zTsN2yEkZ+6dZfoijfa3HUtCDsEpTn
	 JcSkDAlx+b4gqQeqc+1Q606lLTUmggmdUhsqSNeKjeyurM9K+zQO9Ul7ZH4jW3JAjUTb5
	 /tmv0piLVdfmZ3EbLOna6mHLK8UFayAdkwRUH8JQ6AwveKTb0VVW97buT96nqOBfpfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798565010;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=V7UP88DYPPumrCXNfNno8d1XFooGwnrVZxdrO+VolVg=;
	b=wdO4R5AtWfFiAc2aCw3lgF4L6wpMThlcxAFz9ugzxhODoT8B5XqYjkSGF/DZOcTEYevV
	 SEsks1m5KAplFEDIfNzhD+oWsqXAd80ecpz46q1CV9oY+yuWUVjPZmoH6JynpKdFNbH1P
	 0oBIdYRwtLDsLO96azIK9XPCQidzyIredOrahUmtXYxW6NN5o3/V/rsk8qNdWRPEE+7b4
	 jYaAeeP2nDbQo/1e2k9Mwd+4a9/r556ql3HAYub5+fpFDBRSFpYVzZ7rmnaOxR+R7Ioev
	 gXpkIlAeRtgknfj4nQpfjwkKREcMiygj67GdvQtjUlpL7cwcBnYb1JdPhlOvvZZJopQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=GApScoB3;
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD55B606A690
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 17:23:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD55B606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=GApScoB3
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3b9515fb1b8so3972846a91.3
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 09:23:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798565009; x=1799169809;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=V7UP88DYPPumrCXNfNno8d1XFooGwnrVZxdrO+VolVg=;
        b=bMq8rJ5ODbnCs4EbcmwKu0Xwb51Nkt4PxjL5Cy3SIxyUae38iavYdDqm4AH+sm7JUp
         idUDAqYDWqpqT+oDgT7HV3XyoWXaLFxuode/sqVVN351MUkVTkrmx8bsRPx1+1JZ273U
         Tx7ZH8YVpJCR16uMYBLsU8IjDCFmZrjTFwGevB31aayfbsdGSQoKWC/Uy5qGGyywgnwt
         gaZu1qLuPu/eJtv2YJnfQDHz8Qri2by8Y4BEI6q50l0WNVzfIhhjKShnyVsr7WQkQ0Yr
         ihU1Uj7zoM/ayPxV74ao8A0vBn6OqwN90T6L1gHXq3rP2c6BgWQQnspL4BGG8SK3vRhK
         qsew==
X-Forwarded-Encrypted: i=1; AL+hErFntXQQm4lX4oeVfAvf6UkQ0bNkjqGK2pbnvLYinKlBJb6vgfH2/JmQmvzobVobDd2ckp4x5Kc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEew3psya23fXJsPG+3A/i/L/F+EJ9OnUmpWHSsEjXQ4ggYmNMm
	RrxbKD7kY862gYCjn0vKGXFBsIDdJNf/Fx89iQApbwH64spQtTfemUyzZqWfce/6HuPQpr3Z6fy
	zQMkozDZEyc0cYzu4wktkAL7uGAFK0vuYsgMBiKlq0W2paR1PkC/Ycb0wbQEIv4gALKZ8G3pu8a
	VgrvckTrzfGn8QR8nNyUE/ziYy4zEojs5K+1v0IA2fAJ/UDdIQXE/6OiRDKSl0DzbI25mBu1CUb
	D7y7HHPDSE1f9zd
X-Gm-Gg: AZFdTZcnerfVQahhhQRyCH+Nup/xjHxjW/XBySERprdZXpgfB1NmEpns/vNfXHVQXbw
	TLB84BomJayWXoPAsYCpTP7lQR/8a8dugcA/AB6dJLX49QKSUr11FN511j58GAgPNv0FFavIruN
	ovhXCpvwnl0VKflu5Z8CzXs+aQcQiPWnAVgEwaZVP+8Eaaxq+zw2hX5RZ/E5UUNfjfaersn4tDv
	lHtLTfKpMRZWz1XB005ZtlwNJMvVI9UvpGbq8IM5WYI9GxafJ/SsDOGvxxCN51uKVRoWU29RcDt
	rnMh6CoIAx8tCA7JxmmfsHscakeWT8eEdy4yA3prhCi1hlIIhFsxT+tCwJAm7ie6onHqODSKENx
	Qv6Vu9WUpu7W4ylYR41Qu9IdwLciKUDXpW9RAUBZkPKx+CGdYLSjw6Lp37VntXRo0dfS13uLsGG
	nkUYLsD31GgdzZkSH7Uri1OAYfpUxAAxJjBwDns1TBGo7EglIxcMs=
X-Received: by 2002:a17:90b:4c90:b0:3b9:c2b0:864f with SMTP id 98e67ed59e1d1-3bbbb7c8b8amr21087293a91.51.1798565009006;
        Tue, 29 Dec 2026 09:23:29 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bba7124178sm7899723a91.3.2026.12.29.09.23.28
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:23:28 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-341eff9e381so8226358eec.1
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 09:23:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798565007; x=1799169807; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V7UP88DYPPumrCXNfNno8d1XFooGwnrVZxdrO+VolVg=;
        b=GApScoB3B6zOQ/kURe0yElZcB33auz0MhZ8iRfsOC5EqOeoIjeSK/SLoHL5556pp61
         EsatHbcGuqEMPtd2oAI9uXmW9ZSZekWWt9dH1X2iM3MhK8cRiQ/KItQwBg73LMZT00PY
         uAht5JLSHI58RCBAHQekQ5Xx5rg8xzdVKzQMw=
X-Forwarded-Encrypted: i=1; AL+hErEF51hNdPeAbPhIPRKjXtc3n8UaU6QeNId4WyMY7ZF3r+9yE0/4uNSKUQxox1BCK8Mc8iKrc60=@vger.kernel.org
X-Received: by 2002:a05:7300:f692:b0:386:b0ea:327d with SMTP id 5a478bee46e88-38b182d1f1amr38989376eec.5.1798565007234;
        Tue, 29 Dec 2026 09:23:27 -0800 (PST)
X-Received: by 2002:a05:7300:f692:b0:386:b0ea:327d with SMTP id 5a478bee46e88-38b182d1f1amr38989308eec.5.1798565006441;
        Tue, 29 Dec 2026 09:23:26 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm64775967eec.28.2026.12.29.09.23.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:23:25 -0800 (PST)
Message-ID: <57f08e0f-18cc-4d75-bfc4-a202f7ab0406@broadcom.com>
Date: Tue, 29 Dec 2026 09:23:23 -0800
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
Subject: Re: [PATCH net v3] net: dsa: b53: enable assisted learning on the CPU
 port
To: Kordian Chmielewski <kudzo51@gmail.com>, netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
 Jonas Gorski <jonas.gorski@gmail.com>, Andrew Lunn <andrew@lunn.ch>,
 Vladimir Oltean <olteanv@gmail.com>, "David S . Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Russell King <linux@armlinux.org.uk>, linux-kernel@vger.kernel.org
References: <20261229110632.660606-1-kudzo51@gmail.com>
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
In-Reply-To: <20261229110632.660606-1-kudzo51@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e



On 12/29/2026 3:06 AM, Kordian Chmielewski wrote:
> The switch does not learn addresses from the frames that the CPU sends.
> b53_setup_port() turns learning off on the CPU port, but turning it on
> is not enough: with the bit of the CPU port in the Disable Learning
> register cleared by hand, a BCM4908 still flooded the frames for a
> station behind the CPU port.
> 
> So when a station moves from a LAN port to an interface of the same
> bridge that is outside the switch, for the switch it stays behind that
> port, as long as the link of the port stays up. This is what happens to
> a client that roams from an access point behind a LAN port to the Wi-Fi
> of the router itself: the bridge knows where it is now, but frames from
> the LAN do not reach it until the old entry ages out, which takes five
> minutes by default. Commit d5f19486cee7 ("net: dsa: listen for
> SWITCHDEV_{FDB,DEL}_ADD_TO_DEVICE on foreign bridge neighbors")
> describes the same case.
> 
> Let DSA put the addresses that the bridge learns on such interfaces into
> the address table, as static entries towards the CPU port. DSA removes
> such an entry when the bridge sees the station on a LAN port again. This
> also stops the switch from flooding the frames for Wi-Fi clients to all
> LAN ports, which it did because it did not know their addresses.
> 
> Set assisted_learning_on_cpu_port in b53_switch_alloc(), which bcm_sf2
> uses as well, and clear it in b53_setup() for the BCM5325 and the
> BCM5365, and for a switch without Broadcom tags. According to Jonas
> Gorski, the first two cannot turn learning off, so their CPU port should
> learn by itself; I could not test that. In the bridge setup that
> Documentation/networking/dsa/b53.rst has for a switch without tags, a
> VLAN interface on the conduit is a port of the bridge, and the bridge
> learns the stations behind the LAN ports on it. DSA would add them all
> as entries towards the CPU port, and they would lose their connection. A
> switch without tags keeps the old behaviour, including the problem above.
> 
> This was found by chance in the driver code, while working on OpenWrt
> support for the TP-Link Archer AX6000 v1 and analysing the feedback of a
> user on GitHub. It was then reproduced on that router, which has LAN
> ports on a BCM4908 (bcm_sf2) and on a BCM53134 (b53). A station moves
> from a LAN port to a TAP interface in the bridge, with the same MAC
> address, and is then pinged from the port it left. Without this patch,
> none of 15 pings was answered on the BCM53134, and on the BCM4908 the
> first answer came about five minutes after the move. With it, all 15
> were answered on both.
> 
> The kernel was Linux 6.18 with out-of-tree patches. One of them lets b53
> use Broadcom tags on the BCM53134, which is behind a port of the
> BCM4908; mainline does not use them there. With the tags off and the
> bridge set up as in b53.rst, a station on the BCM53134 reached the
> router with this patch (15 of 15 pings), but not with the flag set for
> every switch (0 of 15). No selftests were run.
> 
> Fixes: 12f460f23423 ("net: dsa: bcm_sf2: add HW bridging support")
> Fixes: 7edc58d614d4 ("net: dsa: b53: Turn on Broadcom tags")
> Suggested-by: Jonas Gorski <jonas.gorski@gmail.com>
> Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian

