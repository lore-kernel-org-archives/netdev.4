Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737126;
	b=lMoej8Xueh5NEyWr6S0zly2s8ZJfWHFbJUmILTUv0H2h9J3wyZb1WzwR7qrNO70YcZPC
	 dIft0hCPz3CzRXVGaRYmxLv+O8t9AD7h1ytBfglsGYTcEv/QSPJ621ez5D5oXsFu3xJdi
	 v5xoGbZY4qcPDDS9nJxuKEUFKMgmgDXoS9c7+Nbiyf/gOyt/oDzG5hVkGxOSus19TUkUJ
	 yGjJlxJpwgAEeLz4GCTFoMc1F0HE1uaAs0cMDJJHzpLZDb3TGvJU7toAyFDBSh2RyBwrF
	 GdedVjFiTsVAFYJqNWhI3oaOJocGxF/br5pcFDsse3V9Gtf9AWoWmJW+JMtaTzGgexA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737126;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ht52JUNi+A/E9Z4OTVyGP3/phwaQbh1mnY/ySf/VhvQ=;
	b=wnutsbRBqTT836OzVizKOhzHNh3EMtCLvVdj19AE8CcrA993wmnArmEFS/kpCElLxjpv
	 es4r980P3SG2LP0ycaX1j3A8qEjQ/91TXPb8EIrcwBSpc2V6A9f4JttfRR4AQMuOQZWmQ
	 j5yuI73s9LKyTe46QqULcI6mej6HJCeQvrv0UL2ehub0UtOwTXZaGEhwvShpoyVxmnFSF
	 qKumrwh2KcYPgy5t0p6uE7+IqmH3JiB7utFQItbe3+z1XckSPKi7RYe5SJAKytiucbuPq
	 vb9fuJGFErZKzFi1OoDPOwa6K/DV5nP4iqhlWGfK+aKHfSbGJkATwAsiSj+eR6NQ6SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AVjpOsj2;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ZgYuWUVW;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BF79606A32D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 13:38:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BF79606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AVjpOsj2;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ZgYuWUVW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796737125;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ht52JUNi+A/E9Z4OTVyGP3/phwaQbh1mnY/ySf/VhvQ=;
	b=AVjpOsj2NVH8qS2i+O+CWMtoDihQW5uwuwCArJ6gXb9P2C9GcOJ6ZWjgj6lKsdzAxXPgF4
	MW99UegdQJV6Y00dEHmFqfzvlnt8o8Yy4R8oulwNGq62cyAa3tnB69fDkvil7UZTsGLQ/D
	1FXjJcofD2m3zn4M7UzKqRKAR/ZhNXU=
Received: from mail-ej1-f72.google.com (mail-ej1-f72.google.com
 [209.85.218.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-389-SywTfAf9PiqLxtfk8sNBrA-1; Tue, 8 Dec 2026 13:38:43 +0000
X-MC-Unique: SywTfAf9PiqLxtfk8sNBrA-1
X-Mimecast-MFC-AGG-ID: SywTfAf9PiqLxtfk8sNBrA_1796737122
Received: by mail-ej1-f72.google.com with SMTP id a640c23a62f3a-c5276e8e301so427799066b.3
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 05:38:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796737122; x=1797341922; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ht52JUNi+A/E9Z4OTVyGP3/phwaQbh1mnY/ySf/VhvQ=;
        b=ZgYuWUVWhbQdsA7Rh+PkLcMXibRr1vRSC8XONW8S/bZ3I4cs69BrUfLn23QUaS22Kd
         lxjIj5sM3dz8aOn/j2F1tMxMOk4qMDrrjdkN+dCbc9Xvxxsa+kwe0YAcWzhUT+J/A+q6
         dmF5wV3U0JjaAPCaVnrLUTbeZQ8E89QXIDTFsQhXfniyMu36ipbhrAgborglRT/94For
         hbQ7kja4TxXvTIERB9wa6exqOL6s4aH3QTdMQrm7H/bkhNv3HIzbVY6MLOE50xcVFAWG
         Vjmh6hfexaeEoWUfnCDqGax3sMd7awEgei+nxAeudHMtjYuwrlGS0nbk164Swbx14DM9
         653Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796737122; x=1797341922;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ht52JUNi+A/E9Z4OTVyGP3/phwaQbh1mnY/ySf/VhvQ=;
        b=LbnDo3NPO7/dlyIUxSF5djFGbUsEpg8VrLOhoaTmec3mN/3al+8+dxnkMYhzDfpf+T
         67YeRNVNz/FmzmGG3mXkhjWMEhoWQcZjhI8PTJ28WGlbPF0v0sVfOS+Oe202QoMTGslJ
         cYr+3c/xCj+t2wDkQSymcej4pmo00HygyXTZwl/HAaygA7vbBuuHhCr0+djIn4GJBEVw
         b043JrL0YhyQKG1NCIJG4/7cZE9NubIlpXEnQARKZF01GK9C+Wj1F5j08qGioOKIXgnQ
         S58xmFP5VtEQ0A0TIGte39Bln0DaFhDpsBO7HY4x6Qt93GmTD1FMK9zRsUoK8k0yha8B
         EbBQ==
X-Forwarded-Encrypted: i=1; AL+hErE/baihV57E5uZYYpqDbIyVJJDctc7dLUBu1Bl04ORA1nLh99gzCZy6NwOSXPs6uM9JqgPmB84=@vger.kernel.org
X-Gm-Message-State: APuU4Z8SHyHY1eo5HS32tzLqa1ED77aLlhdHLEUvkiH/bD8SfVMBhMnV
	lhiwKe7nVm1DDRBcjfA7tZvjDOj8+CaMo8Sj9136QuYjQyfx2hWlvLrw5TUYHtmjY0gGggoJEsP
	QYn6w1uWZ58ANcj6ZiETOIzbDYM6TgrA6C8wXKlXLMK119ZavaaXRxKxWRw==
X-Gm-Gg: AZFdTZduZ+1hG64TdPzrk9alJDf3Pv+r5yyV89ufwN0azP4iws2lmccyAq7bbvoJt8g
	dkcuZr164hajlhPFYGkw9ZcyFODfN7/+2mNqIF+Hz/EJ+Qse8Z9oB2I2RsRz8sM5vB9fEJeuLtE
	JttnKijvHdvi6AyizqGeUq5kVzkKZqGoOzvn6UWDNL31vPqKbqCC2gIllN+cGZfE7GGNhcw1cfI
	dwIKUhkdQhLoCjg38VM8Sqf04aAUUXJuopkDa6xOeq/drX6F+Yx2CDImKs3+QB25FvWcSd2ZXCS
	SNzV0PJ34vuotDtUD5UF2giaegbK9226OMC3dJUL/wnSSl5CVaoRVTPW4TeIJmzZ3NyMPd5hiLM
	xMG8ZZKchaCeLSTS+gyFeimhpEgrnDLWkgFHL5Zg699DPgA4dU8IIV14Sckbqc5cjvjkX17nasy
	rIOFM1SES+AXKiJxN2QNu5b4WtZX9NRnL7jyWq0vkEe6s=
X-Received: by 2002:a17:907:84a:b0:c55:8da8:cd4f with SMTP id a640c23a62f3a-c558da8d29cmr54602766b.2.1796737122347;
        Tue, 08 Dec 2026 05:38:42 -0800 (PST)
X-Received: by 2002:a17:907:84a:b0:c55:8da8:cd4f with SMTP id a640c23a62f3a-c558da8d29cmr54599766b.2.1796737121951;
        Tue, 08 Dec 2026 05:38:41 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4def4e64ad8sm2877052f8f.4.2026.12.08.05.38.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 05:38:40 -0800 (PST)
Message-ID: <2adc9516-07bd-4280-8023-b21ab4dc905d@redhat.com>
Date: Tue, 8 Dec 2026 14:38:39 +0100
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
Cc: Florian Fainelli <f.fainelli@gmail.com>,
 Florian Fainelli <florian.fainelli@broadcom.com>,
 =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
 bcm-kernel-feedback-list@broadcom.com, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 linux-kernel@vger.kernel.org
References: <20261202095611.156840-1-kudzo51@gmail.com>
 <20261202095611.156840-2-kudzo51@gmail.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261202095611.156840-2-kudzo51@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/2/26 10:56, Kordian Chmielewski wrote:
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

Sashiko drive-by, broken since day-1 are net-next material at this
point of the cycle.

/P
