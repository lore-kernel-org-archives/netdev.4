Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820066;
	b=w8O0kteLSkM32cwlBqFPjhOKQ4z1bpfJii2SIV8PNBHOP+iefu2cXZzODX/P6G0dedBE
	 8cSSnBztCKHxos8WuNtQfcVyEGxzm8PI5qBlimYd2mfr1eG24/J5Xs2dGG2mfVe2Y0GbR
	 itJl6YtOEpg24rwMbGEhAbT3eAvmS8Z3/k+SjAdyXgtEUw0FGWlSTva/5PmtGRI/DQj6O
	 OUHO4b3m4XadBbKsT03ttnBz+tfiXEvGj1OfxkzNWi/Qlt7wI9oLwro5GwBW02BL+HHUk
	 mT+YIyiZ5JSJDaPaIIh1szmMkZh6Xcdio0bRRfcRkb0QavM41aUgY5pYZAX+r8keB7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820066;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=zh93GE4D8PdrMX9ja3iBjjI2NugYSfKDY1k48nJDOJs=;
	b=biIiQrWVW/mXVLhU9HaASQso7is/h7isujLnXo/3+55zKd3ywBC9Ukb1N0dqt0xRxuzu
	 WIPg7bUzulzrKT6mh99VET4hySldCJsJjZ7uAsWstI2O/ARcoDbCW/lowkl08xqpLE+rN
	 N/MOEbeM5IAnZJd+W61OceFwk21bbqgfBel/RI4DA/DOA97GXWOeMKHCdGAQDroj4HlL2
	 SgxnZ+kSY0YAYH8vh+hZvhHWDet8iqIwW6zWpAEKBKoQfhai5ZAzboWj68DiwIUimMbXJ
	 6zx7fSjGGE8Q3zqATD7Bju+J9U8yl49o0QSKzbv6KCMDUFgwwqHRHt7uR/93rMcuyCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrii.net;
	spf=pass smtp.mailfrom=andrii.net;
	dkim=pass header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b="oa/OYshl";
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71506606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 12:41:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71506606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andrii.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrii.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=oa/OYshl
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so854922a91.1
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 04:41:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrii.net; s=gmail-2025; t=1796820061; x=1797424861; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zh93GE4D8PdrMX9ja3iBjjI2NugYSfKDY1k48nJDOJs=;
        b=oa/OYshlMWRQxR9/9dNP7AydGbOooIDdWq2lqp+97QH3UU7xnCGeiR/3ys3ze8E5Ng
         xymmblJVM9CqVeNsNNE3TK3wez9D7AGOjurrvIOWTB2B1ASaYajzyETw8cjQiLfbKZEt
         FRA/wuuZYRFjPNokitQfN/9w1C/eLZvHQlXKb8icFiAv9glNQXr29Qftt9XXYdbcMHLp
         nbAFE35/qF0OhDvnx+5jvHUOJ7VtOX9S6UmXw+awguh3cUITR1TMh39xnyMzLtrZkfHc
         VH7tGPOQ3lhxfiS7dJi0IRbQr9wNjg15hUZZ23UA/hkL6ZmnTx3EIv2VLpffYvCmuSVM
         j97w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796820061; x=1797424861;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zh93GE4D8PdrMX9ja3iBjjI2NugYSfKDY1k48nJDOJs=;
        b=bE1nRe/Y4YCS5M0tn72b97mQZf5DNrmTQEgoSoc/1qlvu8XXpyqlbDk11X/ClER9DY
         8O9lCqNMwxg/db87YCqAFrLIzWvzVMKdqGM42LsxfC2qyAW/ep7oiQn0Wsf5ZfDAttJG
         N2j3hQiVks4vZCjMJAwmOgqMEKn4B1wqIj48d1D5HNSrwIcvbPls4hJfvhTTAHPVKalr
         scZ/TTmi6urB5w/aRrMP5beuI80sighbkRkZEl4rx43SugcNxoHXP51PHd52OHcpiTq8
         bETjQOHEI8ljoM+Zv5PdYm9m6RVHMou4govas8RRuGgjzBblKGwYnKsCQOtLsognN1kB
         ifnA==
X-Forwarded-Encrypted: i=1; AL+hErHYdJyOUBqPCuG9ECpBsePuyw4axH0mvvuKGNAJrG3QyqSJ+XX22IP9QEUcAmvlWQwOYznU4pg=@vger.kernel.org
X-Gm-Message-State: AB4q+uE77+gQjjYPVxLFlbiVY1K+w9Hyfil4SwWzn3YEO/mucKrZAXbN
	V/b5rAMYHGr7IyBsJIblzlw8OE2uLGBPiZy0fHHJzXRL3VNTsZYa6PIXjTsUBFoSreultmL3xan
	0WU6zdGVZW8w1G3Zh9fImyoNBuHwuNuO8IUdXebNkykCM0dW+IYrS
X-Gm-Gg: AZFdTZcPgjMd9RJV14ph/p+bS1yTHK10v2Vo6Qk7VVpM66vQ4I0PxSdXLtHewqIakSd
	1XCDSHk2RN2J/t+2nZrLXbLcptrF8FGxgCG1oeEtfWSwtWkFpz0JlZdQUKJSh80pljT5/My+O3A
	R+Wnc9MATo22Bw3Cl4LLafBDJzdzZea+r1D+0ph8/TaYfGIgiI6BNpPNRF4xCEEO+PLpfMffKOW
	VDxlsST+9Cmhg/y5OG6DrH2NFdv9bQroKmpky/2XJyyFpwmAmEo+Q+dAGl/U952Q6e1DHlsOX/b
	Y8BCOJy9s4dDYNTfIX/FkoE4Gj3CNoAPaEBn96LQ4OZwh0IKWprH7LQjGoET1eMu5YwnshmkJll
	nMwg1gaB/WyRGJk1WcxC8UIB6w2o=
X-Received: by 2002:a17:90b:2d8d:b0:3b3:bcc2:6f8a with SMTP id 98e67ed59e1d1-3b86f39c54bmr2050616a91.35.1796820060716;
        Wed, 09 Dec 2026 04:41:00 -0800 (PST)
Received: from andrii.ai (mac.hestia.andrii.net. [2602:f337:ed:4865:7374:6961:204d:6163])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b87147d00bsm649607a91.1.2026.12.09.04.41.00
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 04:41:00 -0800 (PST)
X-Relaying-Domain: andrii.net
From: Andrii Tereshchenko <opensource@andrii.net>
To: Steffen Klassert <steffen.klassert@secunet.com>
Cc: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	Simon Horman <horms@kernel.org>,
	Christian Hopps <chopps@labn.net>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH ipsec 2/2] selftests: net: test the truesize of IP-TFS inner packets
Date: Wed,  9 Dec 2026 04:41:00 -0800
Message-ID: <17b1c02c-77c7-4653-a58e-398dd18ca195@mid.andrii.net>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <axkqOPPpBt__wtZ2@gauss4>
References: <11df3eb5-b410-41bb-9198-b6c64654d029@mid.andrii.net> <94fca5ab-9c06-4319-8e48-ce3a4f5545ec@mid.andrii.net> <axkqOPPpBt__wtZ2@gauss4>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

On Wed, Dec 09, 2026 at 11:15:20AM +0100, Steffen Klassert wrote:
> Do we really need this just for a truesize check? I don't mind
> having a IPTFS selftest, but it should cover more than this then.

Fair point. Please drop 2/2 and take 1/2 on its own; the fix does not
depend on the test. If you would rather have 1/2 resent alone, I will
do that.

Instead I will work on an IP-TFS selftest for ipsec-next that covers
the subsystem as a whole: SA setup, aggregation and fragmentation of
inner packets on output, reassembly and the reorder window on input,
with the receive-side accounting of 2/2 as one case among the rest.
It would configure the SAs with ip xfrm once the iproute2 IP-TFS
support [1] is in, rather than with a helper of its own.

[1] https://lore.kernel.org/netdev/b5e4c6c6-66cf-40d2-b62f-08806661ba0b@mid.andrii.net/

Andrii Tereshchenko
