Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796824926;
	b=cdjR8jwuhfJgwKHV6b12Fq9akanbpR9Zw7YYlDkVEDSYgJoABWJJTZttKbtCKfyxK1iY
	 YmWOyOQRwYhqAKQIKd+xxO0bQZo3xclbmqoo8Rk3Ub1j5CCPTU0L65OlS06LSaJasNhiz
	 hpRhoC+ffs3EsNhC6FxsuhSi3zOGIByG39bxugWlDNXL6Ca7xOL/YJLFxlNmOmUKqqi5j
	 zuJaBoovnP84xd+dSiwfdkY+YHfutahTWqG8zFdICoU6wcFsmKXuV6iKNZejcTf86VQ8b
	 zXEyVXriGU3sRnn8mWKLgTGRSLKsbTHb/+CFpnvnFZWTioEGNhsO4uj3LgtxN/6FFSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796824926;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=H+5ByIC40kBctQ74ZoYDOo3m1Hgy0me02MyYjEeq7k4=;
	b=GYzi1Y2D04xgfTLffGlVMaySm7kAaJaIVTERTaOFqDuRcbIU0YIEI8yhaqoS5TicOMBp
	 UGBveWYsNq+/9FxmklUIc0gf7eXYVkUbXlzDovakHY7etEXluo2ah99mce3q/gFrTXhTc
	 qj330VCO8S0VGuNwkYrWIzPv8v32/XWjJakgD9Xy4gPOZq62Y7dmT4R2vPU0keMHv9aim
	 ymF37YCZ78BC3TGb4okUpDhhwKWi84q/5/U++feNPsllfeltSCdnJtMajr+bjztxHFXIO
	 jG+4rayNCLfvnl5HSkjuVY/l2sxsFvCqwz/jyUnGN2GfVydPRznqZmk921VFCT0DlAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JeRR0lmw;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Ji8Gf+Ad;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC3F9606A33A
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 14:02:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC3F9606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JeRR0lmw;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Ji8Gf+Ad
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796824924;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=H+5ByIC40kBctQ74ZoYDOo3m1Hgy0me02MyYjEeq7k4=;
	b=JeRR0lmwJza3hviXQD84MtHwqOS+5J/trr653cuHH8CCDj5D0ZJB5FtkFq3oW7CrbpAlqx
	ID5AaziLwKXYhKdm09UdXU87OUyKclDCUFZO3JpavkRC/+Z+V8ukzb8hXiFaMEkoWKOQnO
	kEfSE3Wm1hOO/5k8EnwhjqE2uJS9zjI=
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com
 [209.85.218.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-577-D3vTAhlKNUyCJO6S8Qf8GQ-1; Wed, 9 Dec 2026 14:02:03 +0000
X-MC-Unique: D3vTAhlKNUyCJO6S8Qf8GQ-1
X-Mimecast-MFC-AGG-ID: D3vTAhlKNUyCJO6S8Qf8GQ_1796824922
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c558bf9b24cso66991966b.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 06:02:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796824922; x=1797429722; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H+5ByIC40kBctQ74ZoYDOo3m1Hgy0me02MyYjEeq7k4=;
        b=Ji8Gf+AdraH0/Kr8T+m/J6yKQUZRPA35WDmbzlKQEeoxlO4Me/NzTXZrcySLolTO2c
         Vi70jGP3zZxZcp2jNGpNu9tWNEtrcgwkr+bqEPIhqWKGAksOYuBCpkSsGOrzbJAt4hps
         xGIh1Nt/uXo8HOi3qoZFcifq7tyUr7J6li0rf2Gr2Eas4d2wGyvfFJh4+xddUgyJgtaE
         1BStIzulIeFAywz8LWu+iAckeKJmyPrb9ivfXxOEJASj7jweQlX9rYT6Ja3FyyW8r5OC
         kb9G/tZqruxn0lZe22/Yl98NM/1/fEo0HTY4CtA6/zzKabgNcyG01LjB0zLbpe6pI/Si
         rKIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796824922; x=1797429722;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H+5ByIC40kBctQ74ZoYDOo3m1Hgy0me02MyYjEeq7k4=;
        b=GtLetviI/+0lJ7dg1Q/18WsXzDYa9p3/0o/0sZshd5Mft7j7O2QFxekkiSWe9N+ec2
         vyi8Eg74cWmXft1A0txWQTVfS2ERlhgTXCEdIfswQo5olGbIQzuCrBMsAWL9eBgIzjlb
         ofyflZu5PXxkPVWHI4BUq+G0QDOB4fM6mQMbbFLvxMPWn9/TVOMiHvRRQFqQlIU3Mr6m
         l8ep1860qj+FiegsuWUOphvgmx68L93vld+g/PoBNOt4sr61/TxTbmfqC0z0r0Ik5exb
         vUQYhCdnDQV0w6ZzCk2zwRGi2Nm5ABCVPYSUiZFdPIMoX4rKypKChu7H95vDWsWvG8OF
         fmIA==
X-Forwarded-Encrypted: i=1; AL+hErERBOspGbYIgbcH+JsuHZYrW8WyCV1u9d8axUIZF8+rg3gPUx7kCUl2oxW8HSkQHfQ+PVDFfps=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ySFeLxa2Tuc6NG2Yvyp7w51PpMsHjYQdHqFUPNtJu8Zz5kAQG
	oD+EM//BTDBibnQx9eUXzQ/BOF60KuNinjk+03/Cl7L0dQzI7Xdepk0i1OQmOF2LQQFuzC9SW+B
	zUgJnJuAPRVmCvVcF7rarh07Pr9NWFVqUVbXygmqhIV6EoasDOlGtHks8yw==
X-Gm-Gg: AZFdTZcdJrJaiUiVCBUGcFwerxI+/tx0uMe/Q1ecsMAATTFIINdh0Qi/hEC8gbz4pr4
	spuylLtNHc+DPxaNQhgpBLOc/ukNm/XYYEmQ714cN/eOcH+HCKPFlSKPbM/2aBU20e3Koaz7uPX
	/TRrLdngeCfxyQOtaMCAgwrVj5JbOn20K5g6IrGmKHUVnRmQozc2+cbElgpnQpUbbbixhHtY079
	nFe/AY6SoGKj6O6sDzGcnz/1nceUlexZkY2fm1ygxSJe4xDPCdoJifP0EnioC7kkPNlnR4aiDa0
	G/EatnF1pJFU5zelerREpKUJIup6cdriIyd+t8I9shR95ZLLfyj1nCpq7R+mNoCJe8YHEZZgny3
	854oiI/9jMgZR7Wqt8AsUaUONPMHBVmUhizPj6DZ8B0L/N1TuIa2FBvKWZt15GbU5DFmj15tfZ8
	mEq0lRXv+e4rMQiA2jLXYd1at0Lng67I5QbG/1utOlJEg=
X-Received: by 2002:a17:907:96a1:b0:c55:45b4:e7b4 with SMTP id a640c23a62f3a-c5596651206mr212662866b.48.1796824922207;
        Wed, 09 Dec 2026 06:02:02 -0800 (PST)
X-Received: by 2002:a17:907:96a1:b0:c55:45b4:e7b4 with SMTP id a640c23a62f3a-c5596651206mr212646966b.48.1796824920713;
        Wed, 09 Dec 2026 06:02:00 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029c80c7csm6368169f8f.50.2026.12.09.06.01.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:02:00 -0800 (PST)
Message-ID: <904bebbe-1471-40bb-9d1e-9e88e98b68ec@redhat.com>
Date: Wed, 9 Dec 2026 15:01:58 +0100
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
Subject: Re: [PATCH net v3] udp: preserve explicit sk_bound_dev_if across
 __udp_disconnect()
To: Dominik Maier <dmnk@google.com>, "David S . Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>
Cc: David Ahern <dsahern@kernel.org>, Simon Horman <horms@kernel.org>,
 Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
 Kuniyuki Iwashima <kuniyu@google.com>, netdev@vger.kernel.org,
 dmnk+artist@google.com
References: <20261130160430.2657088-1-dmnk@google.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261130160430.2657088-1-dmnk@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/30/26 17:04, Dominik Maier wrote:
> Disconnecting a UDP socket with AF_UNSPEC clears an explicit interface
> binding without requiring CAP_NET_RAW.
> 
> Unprivileged callers can bind an unbound socket to a device with
> SO_BINDTODEVICE, after which clearing it requires CAP_NET_RAW. UDP
> disconnect unconditionally zeroes sk_bound_dev_if to undo a temporary
> scoped IPv6 connect interface, wiping explicit device, scoped bind, and
> cgroup BPF bindings while leaving the socket bound to its port across
> all interfaces.
> 
> Save the prior device index (in existing 64-bit inet_sock padding) when
> an IPv6 connect sets an implicit interface, restore it on disconnect,
> reset it on explicit device or scoped binds, and hold the socket lock
> across rawv6, pingv6, and l2tp_ip6 updates.
> 
> Fixes: c427bfec18f2 ("net: core: enable SO_BINDTODEVICE for non-root users")
> Cc: stable@vger.kernel.org
> Signed-off-by: Dominik Maier <dmnk@google.com>
> ---
> v3:
> - Hold lock_sock() in ping_bind() before checking/updating sk_bound_dev_if
>    after isk->inet_num == 0, and restore with WRITE_ONCE() on ping_get_port()
>    failure so neither concurrent disconnect/connect nor -EINVAL double-bind
>    can race or leak a modified sk_bound_dev_if (Sashiko).
> - Narrow the commit message to AF_UNSPEC disconnect zeroing, noting
>    pre-existing scoped IPv6 bind() behavior is unchanged (Sashiko).
> - v2: https://lore.kernel.org/netdev/20261124180603.72523-1-dmnk@google.com/
> - v1: https://lore.kernel.org/netdev/20261119192138.2635070-1-dmnk@google.com/
> 
> Found with an AI-assisted code review tool (ARTIST) and verified in
> QEMU/KVM across SO_BINDTODEVICE, VRF enslaved link-local connect, and
> pingv6/rawv6 bind + disconnect.
>   include/net/inet_sock.h | 20 ++++++++++++++++++++
>   include/net/udp.h       |  1 +
>   net/core/sock.c         |  1 +
>   net/ipv4/ping.c         | 34 ++++++++++++++++++++++------------
>   net/ipv4/udp.c          | 17 ++++++++++++++++-
>   net/ipv6/af_inet6.c     |  1 +
>   net/ipv6/datagram.c     | 13 ++++++++++++-
>   net/ipv6/ping.c         |  2 +-
>   net/ipv6/raw.c          |  3 ++-
>   net/l2tp/l2tp_ip6.c     | 14 ++++++++++----
>   10 files changed, 86 insertions(+), 20 deletions(-)

Sashiko feedback looks relevant. Also this is way too invasive for a core
net fix this late in the cycle.

/P
