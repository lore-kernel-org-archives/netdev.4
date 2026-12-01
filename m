Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796134680;
	b=L9Z9txeA1FX/O29urXwIuWTdDIUTaOf75jCEy7EzvXVqwgHMciok0OqWNPgIaXf+5mOk
	 fGN2deZmpKSAvvRzp8mh7QA7ItN1m/ApSe7hrGkG1n0b3kK6UqrsCL/aWYyRBVlRGynBJ
	 C3bliCBRLIQHlE9GecnAheBLOc/DGGre33izo/QLXTC/zjq57V8h40Fys1Osh4BnszFS7
	 1xf2ry9u3n3h34vjuuckvdvrummgzCIhD8r/hh0G2zCUgCg+lT4Ja7TVbcU6niv176Km/
	 614/UUYj6nXk2OIOCmujj9vpuXHZq/gNffBZ8VdE7b6dAdlCts36o2jSF+bxut66efQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796134680;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=6bH8VlyU6EDFQzA1AdGZbDQKUdO9MC12ySCCsciDF8w=;
	b=jqjO8ZP4CVjO2grq//tUmoYZ7Ar1sPxZODI8UqizwZdsE5lP4sX/GC5OqUhhgYEYkJ4q
	 nJ/DFEEcwSPSPdV3UnC3UUoNkOAv8wTISJopd6I/BESbzzsup0Y1DTFqqMmyBaXk7THrE
	 AdiKaFGPQ/F+4FLIqnkQRVqB8OGGWoC3BXeneDSTMzuoVUHXCR9o58JUCA60A4hTxboL2
	 NF1ltIsv1ah9kjo3Iqc1E8AQHgWiNTgboXAor3ylbXG/8+CobrMy4LPidV2jNT2GSwNQI
	 C5hmzy58LsDpLI1W3pZcQvB69FkLQ7xlyP59BtqBzsSmGVj8TuzfDsuL4i+8moP3LcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RlGZRzCb;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=IghL8E+3;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77F1F606A31A
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 14:17:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77F1F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RlGZRzCb;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=IghL8E+3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796134678;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=6bH8VlyU6EDFQzA1AdGZbDQKUdO9MC12ySCCsciDF8w=;
	b=RlGZRzCbrvg+IahxcNVp1XBVGlFhIn3BVf8FxHHiemBh6DaNM9mFKJIJ86XNaqB9h0B6EN
	eqmqD4BQMm0HdsXAWaelQOxFQ7T9JCyizOD8rnm4QHEwoEyZY0UMm8vgov/wiPm+tFD3L3
	+Hh1tN7efuXTP0PZtYt7YBJxkVfj2rM=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-422-fxBUdY1wNryxOirSMGCeAQ-1; Tue, 1 Dec 2026 14:17:55 +0000
X-MC-Unique: fxBUdY1wNryxOirSMGCeAQ-1
X-Mimecast-MFC-AGG-ID: fxBUdY1wNryxOirSMGCeAQ_1796134675
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4ba01393800so36909095e9.1
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 06:17:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796134674; x=1796739474; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6bH8VlyU6EDFQzA1AdGZbDQKUdO9MC12ySCCsciDF8w=;
        b=IghL8E+3OUN0aAmqTvPxqrfydZWwT7YpWc7uDshWt1/tn/cS8da741nVWbzElFp9mC
         swCCH4wXjaYNomrQO3tL7UUbXZKTaJFZPyhpzLwsd4eVH+lfciuTjyTKe1W4JrT7eZSn
         vw+YekQeEF33KIAlIk0iu8w/a5R0Iqt1y6KQG29+5fUWVyScCSocszhZx3qPTar12Kuf
         OrDlQ4cXjRgvV0ZA6bOqjxQfpgBzQ+7lLv15l/eEVYrFPYgQHkCNQGo2TTB8rIUhkUaw
         CJdhf9emf6IIbBHBdglAR2Et631jSExDgNXmQBjWvGH4OIHrS60FhXsdyApHVlktbUZB
         HG1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796134674; x=1796739474;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6bH8VlyU6EDFQzA1AdGZbDQKUdO9MC12ySCCsciDF8w=;
        b=a3ei/Da8vySE5JfumNIt0PrUMzpr6Sd6gVJC62mjgwi5JfU4CgR1xqBgFkyjf1tbX6
         I4Diwm4XBKDNylYK3VQg8RrL9pF2ssKqRhmqhcdlhpKFTqBx7WGq6adoNBg0rR7udZM2
         FVjoWPahhoy8HqvAmRtmTGsc7HaUmxOe+PylthLFiPoMJCCu46qQwTH1WbcYy2GyTVUP
         l0sIJMv+WGti9xhGFgWbBSAIJZIteCeXtBR/tXP77LugNnPGXdR7zKR/q1tY5GTs1cmq
         NsntOrZFYjlaD3KG8LcErpU/WUA1/1aMbsqTb8tJaS2n1gMtoBbwwsKcuixFmlmfV6Rp
         DqsQ==
X-Forwarded-Encrypted: i=1; AL+hErG63mz7tf+8hMo9bnpT1v9hXw/NsUDhhe5Iq+XZ6len+KIYQWOiJb1PaUhsWu5j1lnSxo4gT0w=@vger.kernel.org
X-Gm-Message-State: APuU4Z8RHjfeekVAw/wor2VaJ8RmRSWFOdYrU5oVP+4sCa01IfScLiuO
	JO6Yr2K+/ngWkii7+iueXmx2WZCkWkGEqm2FpbFtmSZAyL1yWfD6jdWWOsVwGQCnQLv3P4INvsm
	mOHT+qEADcKYpj0RCmGfDVdZVSQJDdnumheyn+piL6byMUSYTLXw8imsMGA==
X-Gm-Gg: AZFdTZfVnpC9iyd60QbGp7e/ukDLQn2wVwryvXnbsRYIjIW9gktsyA1iWGXtaNIZx37
	3heYwzDNqj6eA6n4n48nfJDwe72dJQg0yADe+aVSaiwaZEZ6/k5vb14WMJ/KsKKf+dc4LCNwbHs
	yciyXPYYWUlZLbEeGiDoXU69RCXPKOBS9NTzNeEApv/Iei02syJPxqzmK33BrwMeoFSOK1YMzwT
	2cXHnQv7ZuOtuhAKxHPSg1oQk74dOYJzllHaiQC43F8VI1zJl7JYaCYT1RSU3Ye945raBKM9sgv
	ueAp0imlX2E79ZGa1ZV1ih+EKVOL7oH/Kc1uvBLAFNhe50H6wr7qQj8sEdMuy+1iOEMuh5q1kUH
	PwhK36jUv4lLuI4QirvNJsAaaf3RyrkTJZnkqlJqgC6uY128xPbcOOn0ccc+9gh4LAa7bFE5Xkz
	Kh93+cKbrNh+nonNQfPcZSNpmG39QEF+K1BcBh2MDP430=
X-Received: by 2002:a05:600c:1d09:b0:4bb:73d5:ab33 with SMTP id 5b1f17b1804b1-4bb88816acemr815098825e9.22.1796134674373;
        Tue, 01 Dec 2026 06:17:54 -0800 (PST)
X-Received: by 2002:a05:600c:1d09:b0:4bb:73d5:ab33 with SMTP id 5b1f17b1804b1-4bb88816acemr815098015e9.22.1796134673874;
        Tue, 01 Dec 2026 06:17:53 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf6804sm71016267f8f.10.2026.12.01.06.17.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 06:17:53 -0800 (PST)
Message-ID: <a9514378-c467-4045-8357-2579b4b654ea@redhat.com>
Date: Tue, 1 Dec 2026 15:17:52 +0100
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
Subject: Re: [PATCH net v2 2/2] net: hinic: Zero-initialise the VLAN filter
 request
To: Jinjie Ruan <ruanjinjie@huawei.com>, cai.huoqing@linux.dev,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org
References: <20261124030946.1229396-1-ruanjinjie@huawei.com>
 <20261124030946.1229396-3-ruanjinjie@huawei.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261124030946.1229396-3-ruanjinjie@huawei.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/24/26 04:09, Jinjie Ruan wrote:
> struct hinic_vlan_filter is filled in only in part: func_idx and enable
> are set, while status, version and both reserved arrays keep whatever the
> stack held.  The whole structure is passed to the device as buf_in, so
> those bytes are sent to firmware.
> 
> Initialise it to zero.  Requesting a VLAN filter change is rare, so the
> cost is irrelevant, and it keeps reserved fields from carrying garbage
> across the management channel.
> 
> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>

This one is really net-next material. Applying the same series half
to net and half to net-next foul our tools quite a bit.

Please resubmit this one for net-next.

/P
