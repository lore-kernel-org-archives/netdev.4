Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798380033;
	b=UfYUYWMhf0yc6BugAeYm4Vv2VFhsGFU1tb47wC99zD8E5QwXcQ67tn2hTApLK0r0uGen
	 Idj6Mf8lcdnzUwB6Mb3pNVu3otPGr9kuWiPVbs7Z6Ss+SzSFYDAVUW1Q56j7xPyJOTEwY
	 tNIg6g36I2wpI+yoOrHgnFu5ucG1n3OW3u0clzL9IS8M78RaD587JVfVQFwjP/3V9v5s+
	 H6PcUwRWJIsQnhemZfLqw12K6ijKhTJoDBoZWaaehzKcplgsg+nV7/7LZ+gsiwXNCcZav
	 vy0+KBb0Rk8H0bAieOabJeVCGOuNdStd/WF5zbdsdoaiZE9duMpV1jg/XZKv/uJOKtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798380033;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=jPvMBLw5+pQ7nWu8r0C6kANnyl5Atapw9mHsYm4N0kU=;
	b=iP2Lxh+g7YwAS0vO+zzMOr7v5LGr9Tze6Ilu0ZVkpb+zifWSodigB6XvHlhcFwfhsegw
	 gOpO7qWmidt/QGJr/LMK1z6sPWT5G1wRV1vuMCJuF8zdAYkqMa2BMbfK8KMSgaUJj4yqX
	 xgzmZXqUZaM+WvKwAiw6wi7pK6iWUoWyKDjRcsBGJ/RC3tU9QNI8Hd+7eBxzU33Xf7pY1
	 289Xqziqy7Jg8/pRfOO5hD0MTITNroxOIu3s6Kt6kvMpm60Bcy33cZpfOP+rH9uNEqm8L
	 1EtKQ2qlf4Pp+0W5Vio9AOPNBAvLadc8YTtE/VHKCa0uOtVK6JeaxHBiwbTYaSGr96Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hE2slxni;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB319606A31A
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 14:00:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB319606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hE2slxni
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so32451895e9.2
        for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 06:00:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798380031; x=1798984831; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jPvMBLw5+pQ7nWu8r0C6kANnyl5Atapw9mHsYm4N0kU=;
        b=hE2slxniC86fb21I2O0KsRGYb2MFquplfRLpzv6jHFJFLnGfr3VwO++pgFhGMHlv5l
         qnwayZu0wQ43J+lt2aNuiAveuwZn7UFkTa1ShDDZGTe159pbgYje/TjHKBQ7LRX5YulK
         DD/Zlax0mchbo+82CXgV3+YFeaE00swxA8Q7oR867j+0EkyvmH4TIZQxBF5i19ty91qu
         LEoEO9Da1Og2TXpDQcCnMOwBN65/Hd5bJlAwyXSKJVug4as8cHYIIf+QB9PQTswSxpmH
         D1bDPaEmkFrS/t9bbKcyFzaS/MBJJjcSuiaoyDJpCl+1qsj6RL58U3dRGXNO4Spn4AcG
         hsjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798380031; x=1798984831;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jPvMBLw5+pQ7nWu8r0C6kANnyl5Atapw9mHsYm4N0kU=;
        b=CtdU5gB+kyGywJ0SVBtB+OXVYXegVDxa/Z1gcO1h6hOaHrVyfiFS8YSpmXLXGyUxOg
         +X79KCb4CeIDJ1QCJEVxqoTUytb25chlUsK9IvbAxNlRFArB8EfiTHAS51hyJoZwoe3d
         xkxB6v5eJp3gbYtjfPrB4lU2+PR6pvH4jNMqUo+iXHC4hWrosDTKXZIaMxXgm7jlYMMP
         PDHDpeaRyeIKRHkYk2v+0/t59+4ibr+D1pFiL6SP7f6lhJ04OWCRGwnIAoVD+ZOzsXzR
         0rp7yXFRKdHSCK03KPGjPTVk3VCWz2uY2dZ6j4EoMLAQPzZS8hVKKDcoK03TtyeJ9wz6
         og4w==
X-Gm-Message-State: AB4q+uGrRZeKU01wg1iYLKssr4X4DbD7JrL8CML56jl4+hZ3BPWvq+57
	rN187mLsh++LwmzmkmVMqe+SpWYNuEWUc31XZdF+fKzmj7jFgAW9P2HK
X-Gm-Gg: AZFdTZfEYyCi8UspdVrr45hfogIHo5J2ve1EBa/viBZb4hhD4OWgh9BDZSAURfgV3J5
	gpqEt7jFN89wjswPOL7Avw9S9o7Tji1EFqVcNThN6dcwYKxZcFaxdaFt6q+5dCAfZZJk34k6Lwh
	zJSFfgUv7/g+s8uhLcLg9gtFdfNwu/I97HkedaiixoJP1Iu1pKnB+2Kgv4/KUX96N2OFAoZroS6
	yS9nKIaBfh+CR/JrT8OHBRAdZ3ksXVr4meAvTwgCI6VhcdjRWg/jjcJOdJho1BJSWEgnnUMYk11
	FzhLa/NQt5xHoxyhBQHIXFgaqNldaQFZtroQJr5sLm0qkjJUF31WKpjU8Thv7t2TJuQJw/0Pcni
	AyzGbBMNnG2PeEXURwyBobNnbRnvRciViz99st0sDN05TZ9Y1e6zoksjF79q/bnAC6I9WUFPndi
	7Yq9SYyy+xYffMwRy46OeEPr7V1n31ttraoBgmy5fvVdiP3p1E0ZJXN92+7mfVwcPUz2qud9W2f
	HbCupVmh34nSJOhWcOeysiEHUmA1o3W3IeNRbJ4FIsJOaMS8PRoT/nhimWX+tLAGbj1nd6yET4D
	I3G8NtG3tthpgqVGOcaLItImIXl2vhLrWdMUd9QzVe4g5Md6lnp//XxvV6ePqPKJxFd6aY62H4N
	bXaqNlTED5t0IP50QEkCPX5bo0NCb
X-Received: by 2002:a05:600c:a086:b0:4bd:c0fe:1d5d with SMTP id 5b1f17b1804b1-4bdcf8b06f4mr286087895e9.20.1798380031116;
        Sun, 27 Dec 2026 06:00:31 -0800 (PST)
Received: from ?IPV6:2a02:a03f:a75e:9a00:f0fd:2a22:993e:a4f2? ([2a02:a03f:a75e:9a00:f0fd:2a22:993e:a4f2])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb102b098sm512040645e9.7.2026.12.27.06.00.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 06:00:30 -0800 (PST)
Message-ID: <a2bb3eb2-7124-4849-9a21-830ef89c3708@gmail.com>
Date: Sun, 27 Dec 2026 15:00:30 +0100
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
Subject: Re: [PATCH net v4 1/2] ioam6: drop the packet if no outer source
 address is available
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 andrea.mayer@uniroma2.it, liuhangbin@kylinos.cn
References: <20261223171930.7695-2-justin.iurman@gmail.com>
 <179818682854.179043.5587218777558816254@kernel.org>
Content-Language: en-US
From: Justin Iurman <justin.iurman@gmail.com>
In-Reply-To: <179818682854.179043.5587218777558816254@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/25/26 09:20, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 (1) · Medium: 1 · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] ioam6_do_encap() in net/ipv6/ioam6_iptunnel.c selects the
>    outer source address using the wrong device, and this patch makes a…
> 
> Pre-existing issues:
> - [High] This problem wasn't introduced by this patch, but at this commit
>    the SRv6 encapsulation code ignores the return value of…
> 
> --
> 
> ioam6: drop the packet if no outer source address is available
> 
> This commit makes ioam6_do_encap() check the return value of
> ipv6_dev_get_saddr() when no tunnel source is configured. On failure the
> packet is dropped instead of being sent with the source address copied from
> the inner header, and a local sender now gets -EADDRNOTAVAIL.
> 
>> diff --git a/net/ipv6/ioam6_iptunnel.c b/net/ipv6/ioam6_iptunnel.c
>> index bc72dc7284cd3..2681cd641e042 100644
>> --- a/net/ipv6/ioam6_iptunnel.c
>> +++ b/net/ipv6/ioam6_iptunnel.c
>> @@ -328,11 +328,14 @@ static int ioam6_do_encap(struct net *net, struct sk_buff *skb,
>>   	hdr->payload_len = cpu_to_be16(skb->len - sizeof(*hdr));
>>   	hdr->daddr = *tundst;
>>   
>> -	if (has_tunsrc)
>> +	if (has_tunsrc) {
>>   		memcpy(&hdr->saddr, tunsrc, sizeof(*tunsrc));
>> -	else
>> -		ipv6_dev_get_saddr(net, dst_dev(dst), &hdr->daddr,
>> -				   IPV6_PREFER_SRC_PUBLIC, &hdr->saddr);
>> +	} else {
>> +		err = ipv6_dev_get_saddr(net, dst_dev(dst), &hdr->daddr,
>> +					 IPV6_PREFER_SRC_PUBLIC, &hdr->saddr);
> 
> [Severity: Medium]
> Can this now drop packets when a usable outer source address exists on the
> interface that actually reaches tundst?
> 
> In ioam6_do_encap(), dst is skb_dst(skb), the route of the original packet
> before encapsulation. ipv6_dev_get_saddr() treats that device as the outgoing
> interface toward daddr, which is tundst here, and limits the candidate
> addresses to it or to its L3 domain.
> 
> The route to tundst is resolved separately in ioam6_output(), with no oif set
> in fl6, so it can use a different device:
> 
> ioam6_output()
>      ioam6_do_encap()
>          ipv6_dev_get_saddr(net, dst_dev(dst), &hdr->daddr, ...)
>              returns -EADDRNOTAVAIL
>      goto drop;
>      ...
>      dst = ip6_route_output(net, NULL, &fl6);    <-- not reached
> 
> Suppose no tunsrc is configured, the encap route points at device X, and
> tundst is reached through device Y, which has a usable address. The lookup
> can still fail if:
> 
>    - X has no usable address, and either use_oif_addrs_only is set on X or
>      tundst is multicast or link-local
>    - X is in a VRF whose devices have no usable address
> 
> The device argument predates this patch, but the lookup failure wasn't fatal
> before. Packets were sent with the inner source address, and now every packet
> hitting this case is dropped with -EADDRNOTAVAIL.
> 
> When a route to tundst is already cached, it is passed in as cache_dst but is
> not used for source selection. Should the source address be selected using the
> device of the route to tundst instead?
> 

Outside use_oif_addrs_only, link-local/multicast tundst and VRFs, 
ipv6_dev_get_saddr() already considers all devices of the default L3 
domain, so another device wouldn't help. In the restricted cases, ioam6 
used to send the inner source and seg6 garbage, so dropping packets is 
no regression and changing the device isn't, IMO, worth it either.
