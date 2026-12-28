Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798468603;
	b=QcbdIBO6qWuFipMCWzv7YNLqJ1f4bFRjEszuema2R8bmDjZcwUJjaabRIarLHocAp5wN
	 GK0yFO5hOCjGzzE9JsdNO6/9xwc2PT7CQJGqLEgtgNLQV8oJ3XUsVWGX+OgpZtIK4ghNm
	 2lLeu/jRP2lAKdBj6xH1R4yScBRKnmRSx4rkHanYEgJhPcFOQwIHB+GdXvAgdi2KjeCML
	 FDDil+9Vc4Cytoq7DKAABPvy4ar5EgJA/+wRgrVd25jDGkVeCbsfcu1ivxaDGlX6wYB2E
	 +Oe7wIKQMeWtm0zFwbmg8CMZNQkmF6wA0g+bPoPujaIC3S00RWhAA9rut+DBURgoPOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798468603;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=8CIBrzdmgwPZBUJ3Mpr6w2RqRcC2Wr8uuZ4/J5/KPw0=;
	b=M5GGuEaSD4a9GaQV/+Ojg6GK7hh9Hk+drOESMpkXYzW4u1bkqJDHo4vT94AM2Vt2leW/
	 3pk2FrYInT8AGsXWJ0SwBHX88qooIXpY5/7HDxYLS79AJ/ODNrBaWuNnJoSX2xy5m/UET
	 yRDZU4w/6wYmzi4T13SZZiCPmsNn9W+C8xwQStKjx8LcFmqOU7X8DDQtqCuUVHiAKepXU
	 nqsi9zNIvon3vqzhDfsVj19GfsqVj9gm7v89GHONvcq95GZCPP3Kfub7/AhG5srB/hx7e
	 cgl6LKYLNw08luYh79aEAtZIxbYcTZqiHZeWEJP0wsr1/yElydtFsQEzJ99RLwT/csQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=mmc00AOU;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8262E606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 14:36:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8262E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=mmc00AOU
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so49862685e9.0
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 06:36:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1798468602; x=1799073402; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8CIBrzdmgwPZBUJ3Mpr6w2RqRcC2Wr8uuZ4/J5/KPw0=;
        b=mmc00AOUR2NKfLvon+dDFhfqXiS3kABNYd7Wb01B+K8Wq/XBdJH3vdzRGilfT/w3x2
         604kr8USEsRkybhjINXGE5BlTl0CzsiRuqtewwGXo4zRl0Wb6Lw2d6jANufwv12jON9k
         2cGoyN8F9B6ng6ImEvy4vgU5jmJUg/f5NRk7AejvCWptgw/+lSjc5scZso/uUCejzx7G
         H1qlfb8qFse5nDMV2RD5Y0oT2g9lx54fVoNoisQb2Bq1aYefCbRJJkjo8Hw6GWPi95HT
         28ZmfYnvUqH/Uq7A/HIJOPl3rNcnEW7M37K35YvLn1KE2V4iQr9gIWbSeWatLfzl+I0v
         wQUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798468602; x=1799073402;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8CIBrzdmgwPZBUJ3Mpr6w2RqRcC2Wr8uuZ4/J5/KPw0=;
        b=dd5y9T2Jnd9BEb4b/hma6fieWDNM3ZJFyx7IBLNvaF+rQw9UYo3MAurKHnc3zK+8uF
         53L/b5KR/pR/wwSXP36oRrs4GIPg+7ER5tGm6biMX2cLICeMHOxKiAN1wSr8V1Fk90yU
         PqQfZkeZHFhlKXoJKUM32quXbixHyn/ffgxUB40U8stecpHBUD4s5qVGw9841aQiUuCd
         ibj1fqVKtXylkzHJFfegLvoCPwvtKoQrCkYtnnIgZXmRZ8Srq4O/s2CZJlrn0D2UX3EZ
         3sxBg2YT3K6dHf7tEW1MeEmm4U+e/bjLHurWIxcH/uPFkilyDFlLD7LtTJtYKbYESugo
         /lfg==
X-Forwarded-Encrypted: i=1; AL+hErHWTwqtdfkQR07IloMLPueComQsQg6VENLWP/0M8OTqyF7PGnkHAuwEGSsWqDdFztAorJtizo8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGbKLBB5xYgBCrXBWsECbNeez6+hU4LKMnkA3WCexG9E5Jfl4X6
	Fi1xYyiIk29icNbWuCldDu/vaIB7DJ4tIror/VSuvlG0i1uxK1/HzjHcCnlNnUb1q5k=
X-Gm-Gg: AZFdTZcsKGGLme7CHzsbCDgalrnq06QIXUdYhyKaOhRejCqPogS5jTYV3H3Y9MTPJIi
	zVZLCNrAJl5nN7zXg9haMW5Pcz3+KjMPlP+wZMcAP+ci809OmT1BTcBBn5bbhJHmxkx9MBdGmy8
	NepexzEALrCDkC9YkEjyk3Oln5h5J05V8x5DHlPPW61lyeQccF5wlFgN7HAA9Bv8WkMaQeLloXl
	XbZrnhrCkvtFZzs377UcW2q/Sfwl0/Z/+BJ5Yv8U4HShK8pt7S0j/uci5e7W988Q7vKQgjqOhx6
	0OlwX3BN5cxeFgl90g4wy6vorayWPHiaWLoQL3qh+r7kkPPIFEsy1ddbZn+OI83OOG9Q3DG93jw
	WvKaPQ2thWhmK/yCO+umfj30lgcz5bWfoYdBm497mgz/aHd3/ls40wudAIQaoXXXZetLKvBQACl
	b13w00JECa6ccK6CRxtl4MtGeqEF+WCyfW0asqSKJVt6XLMVYk1+Y5ttWrpebUOMDNDqtko4xbB
	8UXtdFb2dPGvJfV7uVmWh14nk5UfBsQkEFnlTGhd5ovmfLNeVFTSfpN3UfvGAsSYtWwwSTk34vx
	aNmd50pLSrtXyxApNLvTFRXTKJSxt3UKnCrDN/zuIzjid/CbUm6FUlQ=
X-Received: by 2002:a05:600c:6387:b0:4bd:ca55:718c with SMTP id 5b1f17b1804b1-4bdcf8b637bmr299724525e9.25.1798468601884;
        Mon, 28 Dec 2026 06:36:41 -0800 (PST)
Received: from [192.168.0.102] ([109.160.72.185])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3a8ccb2sm495808105e9.1.2026.12.28.06.36.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 06:36:41 -0800 (PST)
Message-ID: <5ad1b42a-072e-4ca0-9df5-2d1ee724b1d0@blackwall.org>
Date: Mon, 28 Dec 2026 16:36:40 +0200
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
Subject: Re: [PATCH net v2 0/8] net: mscc: ocelot: fix the offload of a
 bridged LAG
To: Koral Ilgun <koralilgun@gmail.com>,
 Vladimir Oltean <vladimir.oltean@nxp.com>, UNGLinuxDriver@microchip.com,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Ioana Ciornei <ioana.ciornei@nxp.com>, Ido Schimmel <idosch@nvidia.com>,
 netdev@vger.kernel.org, Koral Ilgun <koral.ilgun@adtran.com>
References: <20261227034553.633508-1-koralilgun@gmail.com>
Content-Language: en-US
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <20261227034553.633508-1-koralilgun@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/27/26 05:45, Koral Ilgun wrote:
> From: Koral Ilgun <koral.ilgun@adtran.com>
> 
> This series fixes the offload of a bridge on top of a LAG of ocelot
> ports. Patches 1 to 7 change ocelot_net.c, which only the VSC7514
> switchdev driver (mscc_ocelot) builds. Patch 8 changes ocelot.c, the
> switch library that felix, seville and ocelot_ext also use.
> 
[snip]
> Tools: Claude Code (Anthropic) read the source, wrote the code and the
> changelogs under my direction, and ran the W=1 builds, sparse,
> checkpatch and the apply check on the stable tags. Three reviews by a
> separate Claude model instance covered v2: two the code, and the third
> the final changelogs, this letter and the separate patch. Their findings
> led to the present form. I reviewed each patch.
> 
> Testing: none of the faults was triggered, and no fix ran on hardware. I
> have no VSC7514 board. A Tested-by on a VSC7514 board would cover the
> series; one on an LS1028A, T1040 or VSC7512 board covers patch 8.
> 

This really bothers me, how can you send *8* fixes for a hw switch without reproducing
or even testing any of them? I wouldn't do it unless they are really very obvious and can
prove without a doubt they fix anything.

I am not ocelot/dsa maintainer, but IMO these need a real hw verification before getting merged.
   
> Koral Ilgun (8):
>   net: mscc: ocelot: do not offload the link of a LAG to another LAG
>   net: mscc: ocelot: refuse to bridge a LAG with a port of another
>     switch
>   net: mscc: ocelot: walk all ports of a bridged LAG and pass on errors
>   net: mscc: ocelot: skip the lowers of a LAG that do not offload it
>   net: mscc: ocelot: leave a LAG only for a port that offloads it
>   net: mscc: ocelot: leave the bridge if VLAN filtering stays on
>   net: mscc: ocelot: free the number of a bridge that no port uses
>   net: mscc: ocelot: clear the bridge of a port whose bridge join fails
> 
>  drivers/net/ethernet/mscc/ocelot.c     |  14 ++-
>  drivers/net/ethernet/mscc/ocelot_net.c | 126 +++++++++++++++++++++----
>  2 files changed, 121 insertions(+), 19 deletions(-)
> 
> 
> base-commit: 38541e1876059ae879107224d2e9e86d11bb7504

