Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797586760;
	b=REnzGbQW91CjZg+tvTykeGPtubJSrZ0wbt0qlqA7IWqh70+Xd079JfvjlA+G9fRCNEsv
	 pvgxngMwjpkbteikTRfff0BOwHo2CtcxoU+6DZLm+uoY9zQP+RvgT7nGHiDikl2v/7OBj
	 FEfIaKYTlUkxH8Y8Xa/R9zjDzXltNBa+CZQ1DnAjuhFZsMXS4hootYV0gDnClz+j75KjZ
	 W/WpxT2KOtto7AsQJiNcR06La5BYGtrvUee64m37KNfM+q67GhG9fTcaJLiYIrGqpnHU9
	 hOc1ML/VjI154b5mj0PexxmqMnwTo48hCQOzS/41havkrPKc2U9+ldESSFbqvuwOgfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797586760;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Reply-To:Subject:To:Cc:
	 References:From:Content-Language:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Id2MjY0UA/vNNX8EHFahRS+n+Ie+WWgdthJAcgq6FJY=;
	b=iPM5BMIKnCB1QvW7XELu0ZBjZUoQuTVifahdP0UN5uml+qg1sx7f/2ytsAQo6T+MGQh4
	 kW2HqoMgG9mbqqqGf4NVd8ucByGs83urX5lTRGvLDE2m79HVbO+w+WmH9TYLHO965GhHV
	 diG9GBoC1RpU4PBXeM30o4B2IL4cA2ZgC7OcxU0yLsFv7tt7yb/M56EpalxAAtaXnr/6U
	 tx0l+i1FAid/5uWr5ZDIMo+ZGatnztTGq/KKSY9vdcr+SpVKz+qFbGam1NSiHs+BTiwO6
	 JaaHTXCkusrZ7e3pM2Y/ccpbjNNdVpkW0psnnp9mi27KiRyxs76T693So/xUGi1cwXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=6wind.com;
	spf=pass smtp.mailfrom=6wind.com;
	dkim=pass header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=GsigQLhH;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 304BE606A32F
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 09:39:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 304BE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=6wind.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=6wind.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=GsigQLhH
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ed0a2d5196so109056f8f.0
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 01:39:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=6wind.com; s=google; t=1797586758; x=1798191558; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Id2MjY0UA/vNNX8EHFahRS+n+Ie+WWgdthJAcgq6FJY=;
        b=GsigQLhHmCGlbk9Rz8oPP+JBYKzlA6UBuscQkyueeFxmlmyGqlVhQWh5sAmjGkfewY
         Mdj+RhwKWWRqAcTOJKf7acQNGFl1iZDJ2v5ydX9wvpWua/iYMc4jRwO22MMG1zZBqcJH
         Qq1iN6FuO32xsRG0aBFVGRnXI5bTGg1r8M/QC1hlGYeG3LjNkCR2HJ2gkR+TO/gyQgMg
         zmOt94DitFQdYzRGny/2GEOi6uR3v2hhYKH5ROkkV3FVO/zKgmrnrWyxHj4tjQFo9vFt
         2za9rHv8j+B4ybqloh9lte3AGF1ZqQJMpztbq9wGIPTA1LlS3cIRz5sK9yT9FxTHUzZa
         FueQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797586758; x=1798191558;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Id2MjY0UA/vNNX8EHFahRS+n+Ie+WWgdthJAcgq6FJY=;
        b=yTBWlg2CpJhc0TRrhzmOZ95C0kCmmtHOAlRqD4cu5saplT0j14I6cZ77IuZ0noZfaJ
         ZkEiVxWum05GWuBlTbAt+SrW+arnykoM4NQdjhbQ6ZaYSuLVV7Fczed7K+cWVJGmIMP2
         h+7WcUIboKgACs23bBeCy57rC/KSP2YOBWmd+j+RDxTxg7THSdF3u33ONwt9j26M81/H
         bT1yT/44Ij9892nvstOzW4jglM1o5CV2LAJrTC2g4d+l+BVXKKzGthUf5GQbCXiwoVBu
         mCSgqA8zhXMt10F+H0V5baK8VHEP3w8Hvl3dAokG4mA/x6nJ5JzcS9wEJaMJOBaGRa00
         WDoA==
X-Forwarded-Encrypted: i=1; AL+hErGX4jE8aJ6CS/brchJD7HcBVGrXcDaysO9nJivYqY5uXfTBwBC2Nn4ubZZxsW6megwGvSvAYHQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEBiZUzm/MRbcoUPNUL6nEw6izC0hgEwpG+00UGR8aFSXZCwFiU
	QKALnMRCvKPPZtTCHNNRd2qReFt2ZKdR0wco388oos0+SLzbWjkKgEIsM4ToslTdPv0=
X-Gm-Gg: AZFdTZcXy76Fe7R+MV3ZSE0x0G0sgKk1Xx2bS4CoaQurwP+DXib8le4Z1lTNv9AVptt
	/NlbOiWifP7mGzP9gbMhTEREHgvkrP4E7bore8nXfeisvFJljoSsHUIJ1skFxIkRBHbOfqHO/xb
	bGPA8ljsuiVDHD6QoAJNO9QV9Smg+Z3cmCWwsdq9wx+iE7xsY4hWjehjfMIvNGB4xq4W4md27BA
	9jJ24zp6FTbN77J/Xsq4FluLjzMriFkO4uxvbYzmwkfyCPQkWVGl6z627m21fUIKMgjgwv3eVeM
	WTvxRJm/nog10KxthBhL5oLFs/7dD2oThOSbwB9qc3P97wR2rCSYOAoEg+MeGDwPQQZlSAd2DmG
	mvTbWy+ELpxHYdj9Nbb2lJdH1bxrVg9CnLIniydm8UcBL1+OpWHf6ZxXk+UsvyYpPbyWAyKNWj3
	I4yUNVlcrtxq3zr7UgurKtv8MtEtCkDoENd9jJAABRKyGX54ts/yUl8Q20tyKnqHYck9AXaWRNN
	BQ7gPexlBGgKzY/vF5L3PmAtbCQb6FokoIB7eRR7hbWVIuyCXnCOltBvHTQLs7FyA5npPAE/8jo
	PDHSojEv74/eZwOOLqlc2CYSItACVk6T+szA8DEExxqdwn8afquJ2A6X0Kc6bTb0Rh0os7ow18e
	kzStWYc83LVBy5Ff9c438aquRh/A=
X-Received: by 2002:adf:e18d:0:b0:4ed:43d3:56e2 with SMTP id ffacd0b85a97d-4ed43d358e2mr3072046f8f.5.1797586758312;
        Fri, 18 Dec 2026 01:39:18 -0800 (PST)
Received: from ?IPV6:2a01:e0a:ab7:2110:6a1d:efff:fe52:1959? ([2a01:e0a:ab7:2110:6a1d:efff:fe52:1959])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ecb42d4648sm7054853f8f.48.2026.12.18.01.39.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 01:39:17 -0800 (PST)
Message-ID: <87617749-314f-4d2a-842d-41dbae65a24e@6wind.com>
Date: Fri, 18 Dec 2026 10:39:17 +0100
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
Subject: Re: [PATCH ipsec v5] xfrm: advance the route generation when policies
 are removed
To: Ralf Lici <ralf@mandelbit.com>,
 Steffen Klassert <steffen.klassert@secunet.com>,
 Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Sabrina Dubroca <sd@queasysnail.net>,
 netdev@vger.kernel.org, ipsec@lists.linux.dev, linux-kernel@vger.kernel.org,
 Antonio Quartulli <antonio@mandelbit.com>
References: <20261217094054.175616-1-ralf@mandelbit.com>
From: Nicolas Dichtel <nicolas.dichtel@6wind.com>
Content-Language: en-US
Organization: 6WIND
In-Reply-To: <20261217094054.175616-1-ralf@mandelbit.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Le 17/12/2026 à 10:40, Ralf Lici a écrit :> Inserting a policy advances the
route generation, but deleting, flushing
> or expiring one does not. This is problematic because routes cached by
> sockets are checked against that generation, and the following scenario
> can happen:
> - a socket caches a plain route while an allow policy matches its flow;
> - the allow policy is removed;
> - the socket keeps sending in plaintext even though a policy requiring
>   IPsec now matches.
> 
> Advance the generation in __xfrm_policy_unlink, so that no removal path
> can miss it. Only global output policies affect cached routes, so skip
> input, forward and socket policies on both insertion and removal.
> 
> For IPv4, advancing the generation is a simple atomic increment done
> inline (ordered after the policy change). For IPv6, it walks the FIB,
> which should not happen under xfrm_policy_lock, repeatedly during a
> flush, or from the policy timer in softirq context. Always defer the
> IPv6 update to a work item instead, and have sleepable callers flush it
> after dropping the lock so routes are invalidated before they return.
> The policy timer cannot sleep, so when a policy expires via its timer,
> IPv6 routes are only invalidated once the work item runs.
> 
> Also, xfrm_policy_insert previously advanced the generation before
> unlinking the policy it replaces, which could still match until then.
> Advance it after the unlink instead.
> 
> Fixes: ee8372dd1989 ("xfrm: invalidate dst on policy insertion/deletion")
> Signed-off-by: Ralf Lici <ralf@mandelbit.com>

Reviewed-by: Nicolas Dichtel <nicolas.dichtel@6wind.com>
