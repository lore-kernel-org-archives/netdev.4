Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797671061;
	b=U1H0T0Vqjgl+bl2I6OOi6ERrXuY/ONqwX7cm2fIip5JGhVKmguQMynRdgHIblJXAqneG
	 Z2Cwo6Zz2rFDg5L/GQYMDOU064U477/gyuvoJ37lsd47x0zaTVUaDWfBYn2rYemVoK1Ik
	 xkoG0CLtAcQtEKTHHzgrmbdvfZLo5mWSSy1HO0hXAY7znE5z6lCuViDiTj5NdfeFVPDxO
	 vhoRPGWGq1tV2bLViXUtO1uTMBlkx+BXY+9tSUHA1R0cKyehJwWzxH+HifARUVx7QD4ii
	 kNY1PdB9AlC6Y/EZHaMVRtqC6dp4xHET21kZBqs+MACtzGU946HzDX0mCMLlQnCgAJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797671061;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=088TSaX+j5omkJzim3zQM/2cmphygxBcD97iPzuGzhM=;
	b=qLoWGK2b2zx66l9MIhdKKeAyegAhnk+b8CTdzqaI4A/JjbRRGMjrlANOrHWCeZ+e91pf
	 DJpiGKhHhAEekenWoUoHj4H6S8Uv+jBHrs18c1ydDLFo40mxKLYGrDgg8ZMWSPCAkZ8f+
	 OrEBpL1oLVqzsndO66m1gt6FKBj45bfezGkCBrVvKN2Qt2giQMWYOQ7eMYzYyyn12S8De
	 d0sT1PW3cs2ZUVADhaoXuqhye0lvmanRy3zhKBPoqXdElll7pjxoL+m2g3EkSQCNqgaz4
	 Rhc2xC+Fh3LC9QdgjvHlOP93GoxXrJV5FdQpAoVJ5xFfxyXUDjDelh15IWyTFkdBsDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="f0/mgdue";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ImakaC6r;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65111606A32F
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 09:04:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65111606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=f0/mgdue;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ImakaC6r
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797671059;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=088TSaX+j5omkJzim3zQM/2cmphygxBcD97iPzuGzhM=;
	b=f0/mgdueq7mSbptXqAB/T+dXt6S2/CIF51WUH3hZREyRJP6gCaRlPlTRu0RsJoTCfFyv/D
	bvPLWloK9e4R/Ymkein9jmef7oYsz8X5croN3FVqvL6U/jTw4OV8VFXs7CkoI9m5CfWwxJ
	7iH2D9MFgaBxmhn+r7j46jxaV0mNb5Y=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-543-yfHEyJvBP4mS9kiLgLyTXw-1; Sat, 19 Dec 2026 09:04:17 +0000
X-MC-Unique: yfHEyJvBP4mS9kiLgLyTXw-1
X-Mimecast-MFC-AGG-ID: yfHEyJvBP4mS9kiLgLyTXw_1797671056
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bbc325f62cso17532355e9.2
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 01:04:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797671056; x=1798275856; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=088TSaX+j5omkJzim3zQM/2cmphygxBcD97iPzuGzhM=;
        b=ImakaC6rPK9SpL28sX/2qFZOj9CU2s9Ni98xxxxp5yCzQ3Sp25Q3tX1skPZYfhhUQs
         OQFeUQDzq/PDhnvo6RrYhYFOpaLJnuvmILS68xYMywFX2/HoXGejDWBGdXfgs3pMsOX2
         a76WJWwEbxPMmHQz+6XY7QaQwde4gZvdtHqYVxENdeaMP6yeszjYf3U4ijPaZqGFZj8S
         KY7FpGA1ta9EM6iE2GafuMw6+z+5S8x/6H880qX4BjHK/KWAudP2QfAcfRK05utqnpRT
         gqqhinWJ97nIMjWmr0I5pKxUSJO3u0KzHcNZBiDnICWvAaE2ig+34PVvjjB2Jqe/mIQg
         OLRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797671056; x=1798275856;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=088TSaX+j5omkJzim3zQM/2cmphygxBcD97iPzuGzhM=;
        b=IIYrvFCuo2D5woBKTgVqSUsGcPB34YY3SWyq3iFH/JMzs+M5o3309QrA5M8Za5oL5e
         lMEtHTwnZghm6zZpV20eAOolLEhXToIFWtulKlmn1Z3Y8tjCDkJub9XbNYatOsQu3L4e
         WuPSxYPy9Uy5Vjd1aBp4+Fdu4F5EjY/WuRXRi7yGEZmfeL4epyAGUDz+ggIjPDjINt0W
         nSvZvjhk3ogSTfr3+7igzn+ilvf+06LRYNYKDsCC0a3dMbxqB8R0Bt+0AY7Qc61e6ug5
         Qx5/6GShq1NzF8v0F+FJKhCewz7OkAi50MJ/2YRU1iRLCOPeVW+oKqQygM2FG1lWFoQI
         tPMg==
X-Forwarded-Encrypted: i=1; AL+hErFQ6644vGqww9BRwwwoaP+nO4zhudIECcA5KoI1icwzAaBiOaLWJJYADXll2GE8co3GQ3dbmaY=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0xevAZdqd1rWEGHqFCX8UsKSAT1av6bEdC9aI1ZDqV+JGGxJQ
	w1ZMXbZih+OL7H5N8S+J1+qwIiwqtimErO9HZB3fmhfyr0MkkuuEt6EokAgdnaXblsFW5eWHs6T
	68pAsNE2Z5z7mQGGLB1YREmkc/u5yb8LiKlE9E0e+DLUFBbb02aLFKFidkA==
X-Gm-Gg: AZFdTZcuXcnm4qUM/esm87gY90Z/LvXbE7ItQx2SNxLhcBTtUG4SavhhvfC5y9bvMhS
	z0SIWFlsFSyDPTO+AfMuiuMkUY7621UYmCA3QovuSUxh59PTCgE7pAayFnp3hXvQ1Xk0SLhTIK5
	Doy1cTo7od+KJLJC5U6SX2L//WFJsieCZF8fQSOSS6SGGqCJtILDVhFejXVN0UewSoeg0OjE32C
	k+gMzkHX/8oCymfqqWj8+LKGRM3GlCtandCRS1tIHEQByf3g6mNKV0T+kqiMJ3oAejim5RvRz+h
	qGuovlTB+sQL1MQtmXSTnQT9+k1fECjhGD7QTPVvCPKyvqnp6M31Ex9+cn7zTql+7NBsL1Egf2A
	IJRCT7in1R9BUVk8/kltwmR3PK0stnxqbYo/R/zL2PJWZVoqRpXAF3NfnOk5I8gpNJPuaa+yulO
	6MV4inW9TCUcW1L7QrrYgqL2HoN2GLu2r/SHO6uAmODflxRq064fM4wZw=
X-Received: by 2002:a05:600c:8284:b0:4bc:1564:93f6 with SMTP id 5b1f17b1804b1-4bdb28d35a8mr11959005e9.35.1797671055954;
        Sat, 19 Dec 2026 01:04:15 -0800 (PST)
X-Received: by 2002:a05:600c:8284:b0:4bc:1564:93f6 with SMTP id 5b1f17b1804b1-4bdb28d35a8mr11958475e9.35.1797671055470;
        Sat, 19 Dec 2026 01:04:15 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm31152245e9.1.2026.12.19.01.04.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 01:04:14 -0800 (PST)
Message-ID: <431e76b6-ae49-46db-bac7-fa1e2aac21c4@redhat.com>
Date: Sat, 19 Dec 2026 10:04:13 +0100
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
Subject: Re: [PATCH net v3 2/3] net/tls: publish offload state inside
 device_offload_lock
To: Anant Garg <anantxgarg@gmail.com>, netdev@vger.kernel.org
Cc: john.fastabend@gmail.com, kuba@kernel.org, sd@queasysnail.net,
 davem@davemloft.net, edumazet@kernel.org, willemb@google.com,
 horms@kernel.org, jiayuan.chen@linux.dev
References: <20261210122938.75109-1-anantxgarg@gmail.com>
 <20261210122938.75109-3-anantxgarg@gmail.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261210122938.75109-3-anantxgarg@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/10/26 13:29, Anant Garg wrote:
> @@ -745,16 +742,12 @@ static int do_tls_setsockopt_conf(struct sock *sk, sockptr_t optval,
>   				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSRXSW);
>   				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSCURRRXSW);
>   			}
> -			conf = TLS_SW;
> +			WRITE_ONCE(ctx->rx_conf, TLS_SW);

I must admit I find the mixing of WRITE_ONCE() and smp_store_release()
for the same field in the same path not nice, but even using consistently
smp_store_release() for rx_conf will create an asymmetry WRT tx_conf,
amd using smp_store_release() there would be even more confusing.

TL;DR: not nice but correct and better than the alternatives I could
think of.

/P
