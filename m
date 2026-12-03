Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796290818;
	b=sJ+F3UbANIE8J1XDy6bCljDtX2KQCzlf9aA+Mx+thlLFWagSJKrggpJGAqm1aNFp/i+9
	 ATKmHos5tN5DI22whx/6X5c6x6wANhpQFpsmIj7WtGg3YbR8wqh/Buj+VF7TUIPpyc1jL
	 /sVGBItKeRPUUmOTXm1nmdRCYaUWFfp1ex1CJhk4kaRtkA7EW2A39MBPmlwuzxn8vmwA1
	 QdGYqfZisoBTqj5enWOA3TGJtXeI0yJC7+JLFTyf7L9j3tagxoiodr3bdz6nxV5x3HbwZ
	 PUn4ye/QEnP9ILACybTOLMd6gxBBgcnAm/WUuqfuo2URNJ21uX24eKuGO/sJw+2Db3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796290818;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Reply-To:Subject:To:Cc:
	 References:From:Content-Language:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=+JXbsJz8zutJBBoi6nJj6LXYWdH7Lt10+uEHN7Dr4NA=;
	b=mvPKGm+iiSB7BvLwebEAejIvSrZsb++tGDdPk+36OackZPsk9IAuZHODxZN60Gx6/ilp
	 WaNPQs6fZQtMnnXkJvCd+ZhgP6BM8nWPCEDraLBB9zmd/dEVidsbiPer+xlzqkt8KNocT
	 z7RqQ3veXnc7uNC4xqO/AMbrNU/gkRAZ2CWZkW1DB+KD+SNlVCW9BvqW/6u48Xc0lEu0k
	 +wJCvWKBfkRxP1e74RxyYnI1OXa35pqoC5mbHZxNiVWXxPFb7KLM035FrPGtC3j0ngOxe
	 tZ8IAgzpN9zT07jyXqAOfxwW8KJo8Ti2YUhKdcdqaXYmHUNh8oeXfYqyaSXPeoLpk0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=6wind.com;
	spf=pass smtp.mailfrom=6wind.com;
	dkim=pass header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=hdZt2KFy;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DD03606A32C
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 09:40:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DD03606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=6wind.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=6wind.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=hdZt2KFy
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb995ade6cso11770595e9.2
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 01:40:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=6wind.com; s=google; t=1796290816; x=1796895616; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+JXbsJz8zutJBBoi6nJj6LXYWdH7Lt10+uEHN7Dr4NA=;
        b=hdZt2KFyY13IkVtbOLXkEb7PlODGNL/UiV6lqj+xibC2Flz5E/R6xr2nOyDkktjIEH
         FQkfR+9BIDw3hEwBk7ADVCeDCwLOJ/X9C178n1NAf6BH2fmd27msDWkXLA7kR0aPsk67
         iLODyJX9ChE0EdPxBG2XpiN+Qe1ME2mWGH4/wbBHczOf+7B3G9267vhHG2q/zW/mhUEb
         mc6cQHXh+WARcv1B0fRA4v8wdYfTVX1lcahafgEbGE5UDhRUwRuzF5QthyhslM6sP/+M
         Gkvct9WhHLGtBYSfmJ9rKRzdUWmgGdlVxJz7PNg2lxp2PP8FErf0yKeHk4RjCQLjYRiG
         Co2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796290816; x=1796895616;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+JXbsJz8zutJBBoi6nJj6LXYWdH7Lt10+uEHN7Dr4NA=;
        b=C0T2r8Smm2LsCp1iVNr4SlyMA1Q7oS1lq1QBqxnB1T5isYZNy+8gzXHvwjRQzPKccL
         J9zNEJm84738kFcCNSjCd8yLZzUNoNzI2X68SouLFnUnMX/04aABFo/6VhE+TFZQEjL2
         zUc1Pha4ruJLlN4IT4tl1spNFLmQ3SUb3itfAnBYxhLH+Ge/dS9jSetdxyDTomq15LON
         uZAdNGCfgdP5uLNMc/xAmcSrvgsFXOObpJBxmxdZEJ2k+sWa7iG+6KtRSrOiGAbaA/mH
         ZwBsmiWCVBmhs/64XB5StdoR0I2hhTxx3Sqjy2eIanPrgHtJNgFMC8pKpBZiLNe+6I9I
         kGeg==
X-Forwarded-Encrypted: i=1; AL+hErHg0YOOVsr8KhxPXQn2PF0DyK9Bsu92XobiQfA+4q9HsB0al7ewEMJ5VdzVe7G4Upb2SXQtZvE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9DNqw4xt0iaJdCPRoM046z194HKi5su6o5ZUBWzlxu05g1Wzp1
	A2TWuL8+P4cEYJRdntBrp8pvnpKcoguN8MzspUgoamCt0tAh2nxpdk2B9xGlyOfPaQSJj33YVaw
	AM9HbkDE=
X-Gm-Gg: AZFdTZdZEBeARAer8n9UOmOoUG2yL3TAwYGDWg9yM4GvI5MRUlk7DuHwZirGtMl3hue
	0WqZgRz9ZM4XYvOTbGBKDGt7ijvJDNFu9QU+/xOJQaqpuIywBD4df23jmGi3yaUfkjMNGES8yT5
	pnPiClHMHahV+3NQMwzOHuKiFPSZjmYHWts12kf5UzY+H8Ee1HHuSl5Sj7R7jeQZbNEa+BFz195
	8LLUrAWT3cwtEBtCFmbPazmOxq8BHiQ5iUAoiD9+LlJ6QEpSpLJNKY9d+qX/+1yjEkh0c9/qXer
	HN7J80DIDagqbAXEQaeBC1/0LgUmpv3fEW6HZuifx0wJIaUfQ69KjO5WLMh29yjRxG5mXcvph9G
	97UR9Xh5kFOavR/7YU9O8bpZzli/Qg77lCAXlLSk2KMHZyoYELI+D10wgz8x9zrsbIAtinBXKz4
	lb7RMFZN8Fu2LGRIohp1On3FrqhOxpPk6Qln9heRkQU8kEjassKTb2jwDWs/cTODMV7vJjfQLGH
	F+exDT1/EB1EWvA8POPj0TrrmJF+CfwsJGFQ6qMfrKwhx8ibbxBmfumd9CDRnF8i59k9wHczUrm
	vcHO+jW9fZdG6Cgc+z9kAFN2YXiUhV0o1DkzptagQHlzJIsrbXIFsd7hCy5t0KY+IaiuLIrqaZ0
	Gj0nj
X-Received: by 2002:a7b:cb42:0:b0:4bb:b631:92e3 with SMTP id 5b1f17b1804b1-4bbe2ec4eddmr11993775e9.2.1796290815881;
        Thu, 03 Dec 2026 01:40:15 -0800 (PST)
Received: from ?IPV6:2a01:e0a:ab7:2110:6a1d:efff:fe52:1959? ([2a01:e0a:ab7:2110:6a1d:efff:fe52:1959])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe005543esm66182145e9.5.2026.12.03.01.40.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 01:40:15 -0800 (PST)
Message-ID: <46e0e7bc-a521-464c-83ed-5e119696064f@6wind.com>
Date: Thu, 3 Dec 2026 10:40:14 +0100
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
Subject: Re: [PATCH ipsec v3 2/2] selftests: net: add a test for xfrm policy
 removal
To: Ralf Lici <ralf@mandelbit.com>,
 Steffen Klassert <steffen.klassert@secunet.com>,
 Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>,
 Sabrina Dubroca <sd@queasysnail.net>, netdev@vger.kernel.org,
 ipsec@lists.linux.dev, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <cover.1796200887.git.ralf@mandelbit.com>
 <1894c17e6f839d233000b58186131d442d3e9672.1796200887.git.ralf@mandelbit.com>
From: Nicolas Dichtel <nicolas.dichtel@6wind.com>
Content-Language: en-US
Organization: 6WIND
In-Reply-To: <1894c17e6f839d233000b58186131d442d3e9672.1796200887.git.ralf@mandelbit.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Le 02/12/2026 à 09:52, Ralf Lici a écrit :> Check that a connected UDP socket
that cached its route through an allow
> policy stops sending in plaintext once that policy is deleted, deleted
> by index, expires or is flushed.
> 
> Signed-off-by: Ralf Lici <ralf@mandelbit.com>

Reviewed-by: Nicolas Dichtel <nicolas.dichtel@6wind.com>
