Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796179395;
	b=PAIR+etWk0LPRyVwIszF4QykJF16NCbse+UtBAtBw2yD73V35Mo+FIKidyeW7EZQlCV7
	 kvAov8KAbAIeGCSXmMzextKqP/IYNwEadRn4L0tU/eSdDq2BuemktgmZZX6Bj813Hh5WM
	 VZ64339xEGguaOSFM6QVqUq/wOdGqq0kPnCH5QHn3oFmm8uTZYp5a5/NTRVu0FbAkpdWI
	 qLmqEz3xBBgHGPQjq7hLIK2XTGZgzHtXRjAXaGBIh68/70EeA5akY2c4xuq389xT0WGk0
	 /s8ZIcBVI5coAeG8hDeZqYBGmKC6lNgxgP/bYPAkjD6xUoefqR7Dy4FgHa0fwJ8eczw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796179395;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 Content-Transfer-Encoding:MIME-Version:Content-Type;
	bh=v8gflL3kbdD5oh3Q5+DO5LDa07H1vJieSKUhzUBKDok=;
	b=goXy2xJuhuPbyQQu9/P33VqfrOPhJgcRTMFcr247rNhWR5hoayJQrNTqPaQvkm5hBZxk
	 CwvW5BhOOqlTXUaoEcdryMFruUTyjDbCdQy6TwImvcM2IIHtinXi+dyhOxUVd0Rq2NyoS
	 6n382Spks66kcWm67Ty+GkJ87KsgxC+24uWgSwCoxGtQeg2Zo/16TDgkrj0l17uU59Ng+
	 +x/+aFLWr+EmL7pz+kZRrOV0bOGm7joW7l8LSRkr9SUSyfaMV1ZnZCCvApnFbV9ck+Xti
	 gCY36Mg58gyZhVPxm8FWpGAeq1U8fu7d7oj6/BHKoi3JMO6YbUkth4108BtoKEadlEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IwX84GZG;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51A53606A339
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 02:43:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51A53606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IwX84GZG
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so128442945e9.3
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 18:43:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796179394; x=1796784194; darn=vger.kernel.org;
        h=content-type:mime-version:content-transfer-encoding:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v8gflL3kbdD5oh3Q5+DO5LDa07H1vJieSKUhzUBKDok=;
        b=IwX84GZGRwlz5fWYnqai0FwQn8qg1jCPbTELuXbisz7ix0tK7AUPoGVrCDydlZ9hVb
         v+Xo0V57iqVLZC7TEejBCUUSIDQfCrbi97nz1HOVSGXrlgVHYCkLvooPEUXXQowFj0hZ
         FMgv2J8SodFuUevbNOe+yElZ2zTpyzS4wnYbrgUoCTNp76+uLpf3GBYNwwlMdnmZk3+N
         DwfY0gCbD6DVShF8dIDR3+/96ROgEaHbv8KYHJLw6GO1Pz+WOORmn1tQERCCyZOg2FOu
         Acm4C/Vng1puhv/XHdd4TD7sqm/BrN4YBCZWWjwLGyLqFxUGxpOEip6pBqdwVqmD+brp
         qmkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796179394; x=1796784194;
        h=content-type:mime-version:content-transfer-encoding:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v8gflL3kbdD5oh3Q5+DO5LDa07H1vJieSKUhzUBKDok=;
        b=sj2qa3dPJVOuZSwnePKmZIFcYTyBSPE63hMwN10YVb2hakSX10ZIqgbyjcdmb3KTdg
         dEk0rVJkfNx9GwYZjoLmN+KqWgmRIelNoIF2LXYMu8505ScmxQ43QC1Fg1cnoMhIS11b
         NNfCMQSxJ6PUUtdxOvTs++KBHcGEHFgWe9w+EHAFriFzbI8IeYjEUUr7Crdt4JzgepJR
         9eny9t7n429/pN77rTCgFfeCdQaTdtKBiUtBcLxPrL9Y7cgQSWUI5J6COSWyCYPZwFXE
         /l48BBNSaulWmHzT3bZG/aPrDq9IXC4bjI1d0VRYpOIq4kb/4CISkXTOjmLqLmr+v+a7
         MU3A==
X-Forwarded-Encrypted: i=1; AL+hErFbtopqQbv2cILS/39U4R6/rxfArRu0nE1qYv6N9+caY1t9KfRPQTQoBT4hxfZHBExfdR65pDY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/pWraFT+wad/clLe+vDJfp8yrW0ftuXk0Q3pILHyckY8m1KQbz
	58iCJ3YmT3/jzMFY1MtyE/IXDaXnbN9wdkCyV3CUd5VL5toqEPzscmtf
X-Gm-Gg: AZFdTZcNTefeG1ixCW2P/DoiK7eSiXR+pB8tKAATCuxnMToe93IM/DnDH5VUeBD1QiD
	4fWIr9anKnQa8dXBrwTUktR10fIhnRusKpLVMFPc3jeIrcyne8kUJQDuVnu1Um2mk6sexYKT249
	kGgmMD0HAulEBTDd8OSX3okZ5nAKV9581CgfctnDXkBgl59PC3X4s2IBM72SyUzO4+UD4ueZMlt
	6FAWm9gXx8a9AaFd53V4JOp0ZESKcn7LMivZpaZl0Fe+iL+rFC1ZSqXkBa7gccuRJ1WyvxPGrkO
	RLRfSCvDlGyVyPOU4DOB/JJcaiG2SmbnLbwJI/s7S2SyQmPeYRta+4XAHAmbqT5dXUCAY4KCiWT
	JfAviyVLpCuro489CBqeaXyx6sZc28RuK/+IBCxJttIHw9rluqs+b4yUYu2GMb+o39JmUROLios
	zwXOVj2ODBzgSK1CcuI8OVmvzOY1OwsxwkuAo4+d3G+inFBd71RyWJ0H8waRxLUW/PU7SWuoTRo
	ZNtGxNGj/oZ2iUurgLJvxqcpfTxcaiVKG/H3+zsMtj+uUfJjuS/WKa5Ipo20Is6jmFI+IH3kv0e
	1s+9NuJIg0+IriKSOvn0muBMw8DePutuPSRWcRZOG714f0CK116bQlkiGRDP2rJB0jMt9dy7BSH
	3bA==
X-Received: by 2002:a05:600c:6219:b0:4bb:60b1:4409 with SMTP id 5b1f17b1804b1-4bb88816525mr768962195e9.19.1796179393604;
        Tue, 01 Dec 2026 18:43:13 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853c9170sm1108336465e9.14.2026.12.01.18.43.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 18:43:12 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Linus Walleij <linusw@kernel.org>,
 Philipp Zabel <p.zabel@pengutronix.de>,
 Hans Ulli Kroll <ulli.kroll@googlemail.com>,
 Russell King <linux@armlinux.org.uk>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH net-next v6 2/3] net: cortina: Add CS7542 CPU network datapath
In-Reply-To: <8fc46e0b-0b85-4bad-9c78-58cb5f2dd2d3@lunn.ch>
References: <20261202-b4-cs7542-ethernet-v6-0-a8c1905efa9f@gmail.com>
 <20261202-b4-cs7542-ethernet-v6-2-a8c1905efa9f@gmail.com>
 <8fc46e0b-0b85-4bad-9c78-58cb5f2dd2d3@lunn.ch>
Date: Wed, 02 Dec 2026 05:42:58 +0300
Message-ID: <179617937855.5.11721813140107507027@gmail.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"; format="fixed"

Hi Andrew,

Thanks for the review. The Cortina NI has one MAC_ADDR0 register for
octets 0–3 and one MAC_ADDR1 field for octet 4. Each GE port has its own
CONFIG2.mac_addr6 field at 0x18 + 12 * port. The vendor driver describes
the resulting address as the source for generated pause frames and
the address for WoL detection. It programs a separate, full-width
FE AN_BNG_MAC table for ingress destination addresses.

The v6 CPU path classifies ingress by logical source port. Our
five-octet restriction came from programming the shared NI prefix for
hardware pause. I have a candidate that allows independent addresses
using eth_mac_addr() and leaves hardware pause disabled. I'll test
arbitrary addresses on both ports, including RX and TX after changing
just one port, before rerolling.

I've split packet handling out of the NAPI loop and addressed the
declaration order and FE return. I'll keep the ndo_stop callback's
required int signature. It returns zero after teardown.

Thanks,
Fil

