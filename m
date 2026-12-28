Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798498047;
	b=T0X4OWiT2Oktgd5vPJwvcRuInpj2CQMWn4UsOTDrjbAEON+hL8VEnOfut5K98L9OeKAl
	 6W6YxZBDsZ6TBhNt96wHrGhjstXEBS+6IHyJlI7UbOaxT5uYzOwf5xLXa7ciawjtxj+zS
	 YDeNOYKFF51OB0JkJ4Zi7nhRKS9nArqjdk1M3U84+KK7OjKMv7nnWS7ohzdpvhLgZfdD+
	 86JAMU2vkc+bZKsO+zoyTeCCVu+DSAdHAxkAnOUTNLuOgDhi4QalS05O++OBRn7BgYcII
	 RpLr8ubTepynGoTZlagOIFA+1+fZzOCsziI0zdGeOs9O/HjRY/JZqzCPBr8Z56BiygA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798498047;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=wlYYb8TgTAWOvUL0O0Nffre6SPp1ce1bSas93S6XJYM=;
	b=4jArdj8FkLdoBC8t9BUDg4jO6511yTh0vP0WQlDP7FVcUC/DayFfwwslEr397ZNrce5U
	 LoM29eP1tpKp6VjfKxHf/7yYWts0cPOMGMovxTsz/YdoyJoOvLwfIafaxlWwejIWbfDge
	 hLFlq06MQndRf1KLSWZaxvbq4Vrajxhe08C7PHJR/QCf1PrnvmZQLDjkhPm4PsHFSu7kZ
	 FY4FgtN+GfcaABnsWggTjvr0ikgVahEVUiajyrueRAA4T8v2hEIWClovxx2P6wtnSg+iG
	 AJFqmE2DJ7Rh7FlnS+6EAIHB5x1PPrrwS0oidTazn9ouFfPEDHkKaasXXa2bZEM3VJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0KVeU53u;
	arc=none smtp.remote-ip=74.125.229.2
Received: from mail-dy2-f2.google.com (mail-dy2-f2.google.com [74.125.229.2])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EE08606A335
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 22:47:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EE08606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0KVeU53u
Received: by mail-dy2-f2.google.com with SMTP id 5a478bee46e88-327b1d5824fso5803679eec.1
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 14:47:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798498046; x=1799102846; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wlYYb8TgTAWOvUL0O0Nffre6SPp1ce1bSas93S6XJYM=;
        b=0KVeU53uOEx74tBT/UpCBtNSjkmN237u2eFIStRbVHKTt9kK9W540HSlny3/tcBw5M
         03rTjFfXAFV7i4AHGz0D+cLFG1+CGk5VRGrNbDp3q1qU5LX+SJPjf3Ztu3dEcWB4BigR
         N+v7WhyDCJQrD/OP6QEaRyq2gal8/k4+2prYfo5DPft9rk5dBp3S7ZHSPFejiBR4DCPP
         0/Q5nYBO0PZQQarEgMSzYiBnsBxYYMmrBUhf8EdPevYQMLX+rwH5xG1vhR8Wd2wMxX16
         GbyWnR9ls6FEhuKXvglcxHJ18jGpqMh3qpCj2K6wIz74QYU39CKxHtzCffQY44Xo+M7C
         dEKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798498046; x=1799102846;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wlYYb8TgTAWOvUL0O0Nffre6SPp1ce1bSas93S6XJYM=;
        b=FsrKS0P0onYy0A7BXf+Zd7r1fJTEkmRTYvioYqPr7bc4hKS3uhr7CuTk1OLYBtXxlO
         hQXaFN6yR5N+pV2nI37i1b+DI1JnLPNhADl7oU9KHpO0deLtY0SD9MpfvZo/Mq4tWOYT
         +nrLP/+xjbi7x67Iv9dgUZKm2NU9d45oIZ8rAXBlOUo9YhiMZ4H2ym4jJUDpCGdnYHfS
         oIBYggvQnyuNXN0AmeK1cqKOSFcy3FU+5ncumZwauCrjifhvfksSkRSTXJSl78xW6jmB
         GJgBqdvJkvReyU0Xp/IMoWvpVpLT7irAn/o5cq19cDs5NNCTjWO2x8IRfOrszWhFYLZN
         uGsw==
X-Forwarded-Encrypted: i=1; AL+hErGSDuWyGFtQWA95BURuBQ+yLZjuEDw1Y10Oou/ktIIo3HKtpCJiQgdtTXd+GLbhSue4fVhYebk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqlbWwhYTsqj5511CAQRELPub79QJTCzA1HpBDyL5/SiNaXT8O
	Jg0OlAFggAp6VxsZELhyu1jG1ky4NOGHlSb9VJHcwJKWcXG9DGCw6x9s
X-Gm-Gg: AZFdTZc6GIKNvBUAhc+lvgqeDZn/LAi3TA333r3RVbukUTlGLpXavuoo9jNWLJEq5hm
	YMmivQDF3so7hP0nmuwMPG3kBJX9ptcT6LeiUAIpLYYU9/jeYpWyJRiWd5oHaEkdueeSdqgE2TV
	nn1MwJpZRHCww2OEqiYO9qm7/lRT5VLm1KUkyM1nMyL+WmHhHyjio0Zsr6NDOIvZ5ai59P1fC/a
	MJeSdJmJqjKSG3ZTJ8GryTP35pe10/+kWHBR1Nujm1OsCn/9S25ygOJVOMd5g1EJTpaUfW8O7q4
	vUwmJUO1WAg5pCHDxHIyznYWmoHn3gUtHFqTy7r95Kmt0EOtyVaKnZYlBS1T/1/6u9jXlNZVI03
	uUsD8+fjVCMuaXTs3kLVVrn6Ctuj9RxvnS7RktY5TSUYk8mza7lfY+FZuaokfQ4aYEWtmqISgDV
	OXCzHRGALLQKJjOI0uyBGCz9AqdrpiZ0Y9FHt01l3NHsOg2BCFuY6pv4PFZn9fw7bmd7Ys33VYB
	2k1tvV9twK9JGZ8EmF9TyCV5WWGPTI9R5cz13F0VwapMa4ay/eMQmVMYqVblBcMn/xTIaMF65Dv
	Jn3Xw4JVz54Wmo8vIrEeIzvWj+DG3yTygWxpf/ksvwoYdu3UrAi6nTSjCVXZiVZ9qg==
X-Received: by 2002:a05:7300:e686:b0:382:61d0:f375 with SMTP id 5a478bee46e88-38b18205cbfmr34414766eec.7.1798498045709;
        Mon, 28 Dec 2026 14:47:25 -0800 (PST)
Received: from localhost ([2a03:2880:9ff:6a::])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d032063cdsm56455776eec.29.2026.12.28.14.47.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 14:47:25 -0800 (PST)
Date: Mon, 28 Dec 2026 14:42:31 -0800
From: Stanislav Fomichev <sdf.kernel@gmail.com>
To: Minjun Choi <sbfmt06@gmail.com>
Cc: Magnus Karlsson <magnus.karlsson@intel.com>, 
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>, Stanislav Fomichev <sdf@fomichev.me>, 
	=?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	Willem de Bruijn <willemb@google.com>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Jesper Dangaard Brouer <hawk@kernel.org>, 
	John Fastabend <john.fastabend@gmail.com>, netdev@vger.kernel.org, bpf@vger.kernel.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH net] xsk: don't expose the TX metadata address as a
 hardware timestamp
Message-ID: <azLlQXoOtGk_nHxS@devvm16445.scu0.facebook.com>
References: <20261228121924.1200-1-sbfmt06@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261228121924.1200-1-sbfmt06@gmail.com>

On 12/28, Minjun Choi wrote:
> xsk_skb_metadata() stores the kernel address of the completion timestamp
> field in skb_shinfo(skb)->xsk_meta, which is in a union with hwtstamps.
> That is fine while the skb belongs to the sender. But a packet sent over a
> virtual device such as veth is received with the same shared info, and
> clones for packet sockets share it as well. A socket with
> SOF_TIMESTAMPING_RAW_HARDWARE then gets the address as the hardware
> timestamp of the packet:
> 
>   hardware timestamp -47801047.176400072 is address 0xff562d33803000c8
> 
> An unprivileged user can do this in a user and network namespace. It tells
> them where the kernel maps the umem, that is memory whose content they
> control.
> 
> Keep the pointer in struct xsk_addrs, which the skb destructor already
> uses, and allocate that struct if a timestamp was requested. The hwtstamps
> field then stays zero.
> 
> The bug was found, and this fix and changelog were written, with the help
> of an AI assistant (Claude). It was tested in QEMU on x86-64 with single
> and multi-buffer packets, with and without KASAN.

This approach works but it does require extra memory. I wonder whether
we can solve it without it? Maybe for this sw tx path we can
calculate the tx_tstamp offset in the destructor? Then we'd only
need a single bit somewhere in the flag to mark the packet. The
destructor then will look at the bit and do something like xsk_buff_raw_get_data
- tx_tstamp_offset. I think that should be doable?
