Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796990909;
	b=h4MkYJnWGzjEaEnJihs0tOsHPay/6mopjVhTG8jbB+WsnjlnkOyAVx13haNuz7nueFRW
	 4j+wcgVZmS9gOzTAGZS7BrnmEX2+mLotIDPJjbNCZEw/kA5QzVcN82o/ou1ci4jNOpqeo
	 cN4DoxQw3+Li9kKUqNcErAGyTVlML79zb1DM/pSJXq3WXJBebtIQBvpCfeN9pOrWvmsLc
	 lsgBBLOGuDe6OGJdloYY9WS3+LIYE9dVG5srx7FXhSqesSLvGIjVe7Z6QCcIiUJ3cUTHJ
	 1S8yH3szRMP4IrTCwcJqOBw8D3JZErMJuPh96Xj7blfkHpl82SSAiQ176cnUmJcFNmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990909;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=S6zFdwRGktm8Ye0M/aY7bB1OEMiVCGCSRHudXFXfOdw=;
	b=wQvjTEzF7vVhaiqK46jF2T221Byb0ddDwybroRzQFfGL0QKbhFmMcCvKI88kz+atfx9y
	 9x9+ydFYzJKohAuXR9xShrAnsnczvmivtp/Gm+baCWHgxN9jezraeNu0keMxMqXgM3R/r
	 AhEk79J25vs4BPc6lUClZ7fEAycGJXyaYs8DridIHibbR15afP6hIAAnTCWwEffeZiLas
	 xUqAHfoZuTbH6Du9hKHV948bFg0Y/y7q3mdCZTmGs+7xHCzaU09Bgr6W4OBz/Nbn0hOuJ
	 XQwfMdKgQ0WIEVsXMpKTaeXzixQ1WeAWlIYemycja9u2tK1tQxZQ9dGFozItKO17qQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uWe3yTcA;
	arc=none smtp.remote-ip=74.125.224.129
Received: from mail-yx2-f1.google.com (mail-yx2-f1.google.com [74.125.224.129])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93977606A31D
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 12:08:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93977606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uWe3yTcA
Received: by mail-yx2-f1.google.com with SMTP id 00721157ae682-8b70fa0f163so2033187b3.0
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 04:08:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796990908; x=1797595708; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S6zFdwRGktm8Ye0M/aY7bB1OEMiVCGCSRHudXFXfOdw=;
        b=uWe3yTcAdE10AVxPRTPish+M6uND8waLHavc0UA0ClUf+c++lrawg9rQHpPcLgwwLv
         fiPt01BrsJAljdBo8LggmMWGtUsOwUQsWOM9QIy68R5drYoTeOGBYOZ44LLJFz+vlfjx
         ejZfAwvr4BqTYFdFs9Y8yamGuU0GYlw4TyqOvUw7ffC+NoX3wxQDupOH3jxnJ2Slk5gG
         4NVhVp5TW+IF9xBGN2m7XFZNkKbmkklfl+k9M+jH1w1iAoXFimpnqVc/HrurcY0uwUxB
         b4do5qn5TbZh8YH2QHpUYy6tIxHulAcz+xwYC1IU4+P87bdE4e5o8i0i7+faVfo0VHIY
         UToA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796990908; x=1797595708;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S6zFdwRGktm8Ye0M/aY7bB1OEMiVCGCSRHudXFXfOdw=;
        b=NztifnYS6sBak8Kp1HzEJUfYed4VhKkZiqjThZGgPaFZTgSlKo3V8PP0IENltnKeT6
         aZziKrxc46B4wHkhmTpb12MfvVT9UNn3zmKJrIjb8Vbg5ye50f67AhZSxuebyDYzptkH
         pzQWG/oRq3ua2YCzk/pRggy6QlWjEtEyRu1Rk01Up2oA7r+RoqDsBTACci8XmJ2RYM8f
         x7TA0mMZbR9zqD9xw7NFzxfmV+P1zb41h+CRCx20F7nVJUrv9XvFiKPx59vql8hrrhRO
         2FJaKEqXe2hQWH32XVlOuRC+AgQiSjlSSu+glQ8BlO9asDOc8MhV6Or8sjFGd+ojMDqs
         XZSQ==
X-Forwarded-Encrypted: i=1; AL+hErGwOASvE/KrotahaFmBzGPHdxZophuQb5UgiTVMpdJ80WKcWpbPvek+iNIK5xu+B7MzaxQJNEw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHdXxVXvJDMKJBZScA+MUEbuGf47vFeNGDw1u2v3GLgiceYt7wr
	BVwK6WNWz4uHYe5FzrrezwFmLf1pXbYNpI7/lAIgo2rBXgZG3VFGhIdk
X-Gm-Gg: AZFdTZd4dZzA8nMWsaCFYlcljaVh4LP3+2OnGuV+ajKidazPABvs8avYWUcLZ8RFxsW
	gLlfFAxqWavVJ7JX+3S0N3W6z4GwCgbOqGxUyQMFFVqngap77xrESTvGk+ISyZGNv4fVGzi+l8g
	JRlvCS/3P6MkQQSTqXQJp4Sv6wUgnlmqTzeont4FoL3dQaUcpEwJ2O9XuPE/IAaTF7AP9qwqRf6
	Nwew0fE24kbLFcLGzGH9nLGglt1jtutWOQQGdX6p4No38SvJeM1zAi9bOe1OjCPiYc/RqO9iqku
	c8yp4LuDPVTXCdj/rd637Fq3TFpBUouehh+LNv7wfmKvXcNgv4Ku/YdOFNr0pI/NyStCkKLkglN
	aJgrVG8Ssfn7KLJpneo0TV4CRrxACZFlR+XbGwlTYA2AANX4VyMYd2wEWic2xr73vZJbxUiLyxK
	lJjOkPAq0+2OI2lRAiGYhkJ9sJ6hTFbXtRAvg6IBcbIHAJUa4ZAhwWGdFeA+MdN18tt17ArSkFx
	w8wuUny/gZQnt4l4nbuOKNxhAIDcO3d7haXI0EWEDuAWJ6AfMMqLpdOWud/rCjurvSxJzxC1fgW
	qvvhdL/cpwaPRaH/J3ePGafTz1AmVfaDnc2Z1FzrxJAuoYmadyvArEmfgA==
X-Received: by 2002:a05:690c:6608:b0:8b4:ef8d:88a9 with SMTP id 00721157ae682-8b75e9ab039mr10862437b3.12.1796990908500;
        Fri, 11 Dec 2026 04:08:28 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ebffd57sm9270707b3.38.2026.12.11.04.08.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 04:08:27 -0800 (PST)
Message-ID: <9c3f0b58-1c9d-48b4-8aca-59b80dad5196@gmail.com>
Date: Fri, 11 Dec 2026 07:08:26 -0500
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
Subject: Re: [PATCH RFC net-next 4/4] handshake: perform TLS 1.3 KeyUpdate
To: Hannes Reinecke <hare@suse.de>, Sabrina Dubroca <sd@queasysnail.net>,
 John Fastabend <john.fastabend@gmail.com>, Jakub Kicinski <kuba@kernel.org>,
 Chuck Lever <cel@kernel.org>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>
Cc: Willem de Bruijn <willemb@google.com>,
 Donald Hunter <donald.hunter@gmail.com>,
 =?UTF-8?Q?Asbj=C3=B8rn_Sloth_T=C3=B8nnesen?= <ast@fiberby.net>,
 Hannes Reinecke <hare@kernel.org>,
 =?UTF-8?Q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>,
 Eric Biggers <ebiggers@kernel.org>, "Jason A. Donenfeld" <Jason@zx2c4.com>,
 Ard Biesheuvel <ardb@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>,
 Alistair Francis <alistair.francis@wdc.com>, netdev@vger.kernel.org,
 kernel-tls-handshake@lists.linux.dev, linux-nvme@lists.infradead.org,
 drbd-dev@lists.linbit.com, linux-crypto@vger.kernel.org,
 linux-kernel@vger.kernel.org, Martin Belanger <martin.belanger@dell.com>
References: <20261210-keyupdate-handshake-rfc-v1-0-42c927f5b26c@gmail.com>
 <20261210-keyupdate-handshake-rfc-v1-4-42c927f5b26c@gmail.com>
 <3b5f0d99-a4f9-4e1d-9ee9-a63ba7f19b66@suse.de>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <3b5f0d99-a4f9-4e1d-9ee9-a63ba7f19b66@suse.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/11/26 06:39, Hannes Reinecke wrote:
>> +    buf[0] = TLS_HANDSHAKE_KEYUPDATE;
>> +    buf[1] = 0;
>> +    buf[2] = 0;
>> +    buf[3] = 1;
>> +    buf[4] = request;
> memzero()?

All 5 bytes of the message are written here, and only these 5 bytes
are sent (the function returns HS_KU_MSG_SIZE). So no byte of the
buffer goes out uninitialized.

>> +    u8 next[HS_KU_MAX_SECRET];
>> +    int rc;
>> +
> memzero(next) before use?

The first HKDF call writes next[] before it is read, and the
function wipes it with memzero_explicit() before it returns. If the
first call fails, next[] is not read at all. I will add "= {}" in the
next version.

About max-len 48 on 3/4: the netlink policy is static, so it can only
give the upper bound (SHA-384). But you are right that the length
should follow the cipher: handshake_keyupdate_attach() accepts 32 or
48 bytes for any cipher today. v2 will check the length against the
negotiated cipher (48 only for AES-256-GCM, 32 for the others).

Thanks for the review.

Martin
