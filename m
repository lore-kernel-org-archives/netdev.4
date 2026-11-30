Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796033305;
	b=QbLOTk8w13dq6JOEliKm24xN7F/ECCoPiaOExaWavPC1mSNBYyATp3XBIbqLsy/HvK6g
	 Hc6afO08g4OxC3GSvnnvDWWtdaz0AYrD08SeY1mlF6O+ZyZh99C7t2EfNffwU8ZhiYZe3
	 KOeU2PNobRo172OzgmWk9cvOOkvWYN1vxHwC7Eybs8UF9vH6O+/dWODPRzT0fVOnD5Li9
	 VD2Q3jaIxaHbtSW4G/26qwD1bWYr7464W5cJjFNcX4xVO/Py0+EphpDWX1mfvL+0R6zrw
	 ZnS3dkpxg14idwSf3ZJKuVzznm2DgOETwdZfancI3brFbtQUmxgQ8TT2RKXfoka4Oig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033305;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Reply-To:Subject:To:Cc:
	 References:From:Content-Language:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=NcdEKVKDPgxxVVqbw65DamAEw5HVFR1VKpERYWSv1yQ=;
	b=H7GoHoMjgYwaWIDsHE9OaD0O/4PsiaLuheXsv2iW+kb7wkG72rTfuc3yVpeU+vpg429H
	 ZlW1kFmv8ssLN7tJfHo3EQa5KA44rmdkMLShDXwQWM20znNTa/X+bHdnaazUJBn5JfcZA
	 oVypRnsmrZgfjNRykvMln9Qa8SQYKsqywKQRPaX7ni7bhARcBDbE4Cm9uUqk4jLuQqHwF
	 pU379WvRvH/nbAslxOz3barXgV4c5pJMkEKRAShK//EAhN1+bvMr6erKBHi1Djb+gywZ6
	 FRzCrVh/FyfWfi60rGk1zV1AH+uz0H77Gtllqx2tNtKvL3vC5bSO7dtS7COJWAuwmHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=6wind.com;
	spf=pass smtp.mailfrom=6wind.com;
	dkim=pass header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=Za7rr+aO;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC304606A325
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 10:08:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC304606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=6wind.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=6wind.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=Za7rr+aO
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb6756bb1cso6611915e9.2
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 02:08:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=6wind.com; s=google; t=1796033303; x=1796638103; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NcdEKVKDPgxxVVqbw65DamAEw5HVFR1VKpERYWSv1yQ=;
        b=Za7rr+aOL+NKklQbDmM63GKWEwCkzmzKtRhw8vEKid/DRr+iQSIyb6I9w0oVtkZu62
         tzJNcmxUoQCToAjB5Lv5LeeKwxH3x7HKbaNQTXz57ze06F4yQpsml1Knzbr1p9JOI/xL
         /eBUYcftvaTAzZXRg48Y1MpDctUZRb7SMPnMzUm+opg2pX2jI/1yJmt99inSjLR7ZkWn
         YPWV2iYLVDKykvH6tKmpqaVUnAqaPpa+b4jFuDY2H1mEt39PPk39UsSRlj/8l4ANp49q
         UA9gtjHWaYbHMQ8MvCOC+RPZ71d/mKQiwEcGU3ROznMfboMWErIVqc+rJxtb0c6UKi4P
         +orw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796033303; x=1796638103;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NcdEKVKDPgxxVVqbw65DamAEw5HVFR1VKpERYWSv1yQ=;
        b=gexrMUY7S7Wb8jO/XSrLnFeqdABIHCAgMPNd7uGegeDvNraSQdb3Z7dGUW22aGRuJP
         PmSRLOzzruNb00+yrAwfnYbyqErYl/+X0Ftvqcpdho3p8dfbjWzmMGCRlRek0j8chCPl
         S//ZNsRD+c/GCuf3TetR7fFlxr4WjvyBGi5xyt8RtdgrBDgMr5whhZkFwomwmGqOuLiR
         gyxkjmP1+6Jkirx9mIzQYLQnWMyeZToxtQ10RHX+AbtNsosDlLBQoNPa2+KNYLC79qvp
         GX26wO9Ej/fkBrw3fDxC4L+69c3xZYuKJK5cxwGRbZWOTLt610EVwy8HuaOlTKBFw6Bc
         VUrQ==
X-Forwarded-Encrypted: i=1; AL+hErGXbybQDYUAR9GzWb3QiIbM8ZljzJAjczysN/v/y2dYdCTOIMrJx5vJWVilQCOhNf6oo+g31Ng=@vger.kernel.org
X-Gm-Message-State: APuU4Z+6tU8vA4ADOSnFKS12kO1n5LSTR7le1Sq/8N4kdR2kS3DG6s6C
	GKm3mo+P92JHjqRWRRv6xGdsNJ2KZqU2FkCAQDgreSZjeVnIKtBAUrONULmveHKaawo=
X-Gm-Gg: AZFdTZcH52OF4nQCv3yb/QL10l07EN2+dB6W23mr8xjXS6xGyFS0Y/SlYLF40JO2UaV
	lHnZxMWX3omcilChQAAFOGWY8olrfV+hEt9VcYjOH2Wn2ghwDtZyKQeHuvDcYJOWKtagqIRaFrZ
	cA1BgwH0xYKeFfflzJ4fWyVjD150AMtiVog6gKR3l3ZXVhd9skyo0Doq2o3QAlv5hY8lvvWa55h
	seGSCTQ6ePmiJ023y5X6Bk1o4Jgr33IIQ39j4NyIzrLL31TkYCkCDnoAu3nHK5odySvQmki1z6m
	8qklpPyFwWQ/Pr/8RGb5c8j0Kj+W+85Emym6H0S4Se4p0nuUTpNpRf2jdhZvgSG0BXJGZHjVUK1
	PzAtB64qNHfox1Xjh0YD+Bu652AN9jAjGTf8nOYYKI1pM2FXWIIPe3c3cId3RWyIGcBQx4Jnima
	Zqe5XsKLt9YsDWCHW30UlW3i4BBvOY6w2m5aKzGBhW2XlJKUyp1SQoVJcEYsTbGPQe8mhNbBtFV
	4asORhE0LUP9mpbkzWkIJD8S80VQ/an6ADHRpAonopfon0uUhg7kj+4tDAMUqaFWv9llYE9wVZM
	9gu1rYtiyJCK5j9BLselV1EmE0vIHMRo5ALWssoCskyEaZK7h9SHY8H7gJNQUr60bFNhm3kZRsK
	ef6fS4w==
X-Received: by 2002:a05:600c:1113:b0:4bb:a9f6:8bbe with SMTP id 5b1f17b1804b1-4bba9f68bc2mr201581195e9.0.1796033303189;
        Mon, 30 Nov 2026 02:08:23 -0800 (PST)
Received: from ?IPV6:2a01:e0a:ab7:2110:6a1d:efff:fe52:1959? ([2a01:e0a:ab7:2110:6a1d:efff:fe52:1959])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8533579csm782108585e9.2.2026.11.30.02.08.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 02:08:22 -0800 (PST)
Message-ID: <2027ff78-c342-4ab2-a289-c343f0c4a457@6wind.com>
Date: Mon, 30 Nov 2026 11:08:21 +0100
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
Reply-To: nicolas.dichtel@6wind.com
Subject: Re: [PATCH ipsec v2 1/2] xfrm: advance the route generation when
 policies are removed
To: Ralf Lici <ralf@mandelbit.com>,
 Steffen Klassert <steffen.klassert@secunet.com>,
 Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>,
 netdev@vger.kernel.org, ipsec@lists.linux.dev,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
References: <cover.1795797791.git.ralf@mandelbit.com>
 <3c91d1fc49e074fea1e87a7fdb8d4157fc42b342.1795797791.git.ralf@mandelbit.com>
From: Nicolas Dichtel <nicolas.dichtel@6wind.com>
Content-Language: en-US
Organization: 6WIND
In-Reply-To: <3c91d1fc49e074fea1e87a7fdb8d4157fc42b342.1795797791.git.ralf@mandelbit.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Le 27/11/2026 à 17:48, Ralf Lici a écrit :> Only xfrm_policy_insert and
xfrm_set_default advance the IPv4 and IPv6
> route generations. Deleting, flushing or expiring a policy does not, so
> a route that a socket cached while an allow policy without templates
> matched its flow keeps validating after that policy is removed, and the
> socket keeps sending in plaintext although a policy requiring IPsec now
> matches. xfrm_policy_insert also advances the generation before
> unlinking the policy that the new one replaces, which can still be
> matched until then, since the new policy can be linked behind it.
> 
> Advance the generation once a policy is unlinked by a delete or by its
> expiry, once after all policies are unlinked by a flush, and after the
> replaced policy is unlinked by an insert. Socket policies only apply to
> their own socket and are left out.
> 
> Fixes: ee8372dd1989 ("xfrm: invalidate dst on policy insertion/deletion")
> Signed-off-by: Ralf Lici <ralf@mandelbit.com>

Reviewed-by: Nicolas Dichtel <nicolas.dichtel@6wind.com>
