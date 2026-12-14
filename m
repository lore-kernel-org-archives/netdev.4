Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797257276;
	b=SzFJmsdx1ARaA7L32CtKAQ95nTJaC7wY5HOYFJuJNuRjs/Yx9O0/hoStY1rzBim0upFn
	 D75Zfimstl3Imn6dek7jZ/bi/ZtStlkTAvuBjCFwGpOsUlc6Pa0l3BD51jZeapfKFNeQw
	 S3BEEbIGnCAbZihrey80qALJL5DVl60BqP7zDgPnqFeAe/8iaMbnIv2FOGGVcvozgRdXx
	 DN9IRre4KoGGl4/q2IVImRPU7zL07PEP3ZSYAuAMAo6Ht4GQTrF1J/fNrg9l96/+LSJ8/
	 IyOo7eMbWgKy8JzP4NH8AU9lj41/jW3g+zk79ZQKpIP2ny5641C/qFm+WmCR0a6tOFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257276;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:Autocrypt:Organization:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=9z4eT4aX2MrrCUgv5G+1hzNztaterFGnhDym+bkN+Lw=;
	b=Iny5ZBr1KXVEepW8/GfoI2/AVgSMEVKXi3MHxBjiiZMfXTw1/ukQsuJPmUAcn5z4Ma1n
	 TO0CJdiAEXpvumbKE7fxMnANmatbFX4H9w4CcfXTEl5KTn+9L+2Sqmbr9mTmXRZrtA0Qe
	 +aIZfdy+8izwxTWBrIIjWLkYjzwhfBMwcAIOzn9NwHdFEbM2ZQqCTILh2TDC64LVPkU/p
	 TydCn1MHFI9vuq/z4kRyac3rGlGllIP/NnjMa4y2shAFz+FabtHN2wopjjowtjjmPIxDO
	 xI84/kqlFJvZ+po/qu3VYZ1LZlWB2rqN9zyuSWBkfZSAqqJYhI8p+tqyJp0QTJd8boA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=openvpn.net;
	spf=pass smtp.mailfrom=openvpn.com;
	dkim=pass header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=QoKIo7aZ;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 098F9606A327
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 14:07:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 098F9606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=openvpn.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=openvpn.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=QoKIo7aZ
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b7ddb99db4so4229848a12.0
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 06:07:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=openvpn.net; s=google; t=1797257274; x=1797862074; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:from:content-language:references:cc:to:subject:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9z4eT4aX2MrrCUgv5G+1hzNztaterFGnhDym+bkN+Lw=;
        b=QoKIo7aZc52fLcq112eCnCsr89KtR+qOtYb8pFOq3Watb7+0ArCBUHzm6ALtkO3mdk
         CQnFWDSY5iaDJt+G2ixeElizfOgyz9BJVu6JVWW/X3R0MA/SIG/lK8yrEvB9s6BPw7Kl
         XZpLyZ8GG4Fbq2L0AO8msPi9UX8DVhzT090bjCswJyMNt+VrTJ6+ZDHrA8kdPRKSICX2
         PQ4cxaq1JotjKwxp7ort5x0z1oCfqMf4pX3meDkC0F9D5Eyl8FqXVWBPZyyXXVDaH4xX
         FfRnzYycUkj7ECJWffuXAu5DT2jTEjaqQ5E0CRv9tST0fjzoKgFnA48CoQ72TGaREdZV
         M2jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797257274; x=1797862074;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:from:content-language:references:cc:to:subject:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9z4eT4aX2MrrCUgv5G+1hzNztaterFGnhDym+bkN+Lw=;
        b=CuvOsHyqpcM8CBzyQHAcyejEZUkcC0AJkyvOBptaWmSL/YUE38ssQofbcD+a/NyfZr
         Z+99w3eYp2zrheRcCYasLMgYzYb0GnVb5RzSI/Vm/Db7S9kko0pXTndcQJ2MXfKYbSmK
         Xz3tsmZitzAa5iT6ejR1oHIb97eFZKsrxd+8QQE5RU5Yg3kbisGxJWhONuU0UP3PyqyR
         1e/AOKGb09eumwZFMh4iUx6QO/3TZ82oV7RNAv/et7MBz16QRpCh/4Yo24WSQxmdFEWN
         Oxs0jx3rFHe0XII67RJ9oykdRwFd/zmH8C6bT/ZaczyEnuRsMOe6t+YDoeK7lkPUzH5I
         2B2A==
X-Gm-Message-State: APuU4Z9Ia/EqsxbV626Ds12bvymgPNI8YJh/6/r5lxCBmOLIkVpC7Fo6
	wQqrh9bB03oRIy+77aQX4YSk1lLKYrKOKfXMtHJjTQvHrdrNptew/XUjaunSXnKmFUKK1BSab2B
	1fwZxPpcuIHW77lS3AI4kN1sL5IW8GLdGG7uPOQfxeXEgISjA0CI=
X-Gm-Gg: AZFdTZcWfFjy/Vqsax25wX+S/VV100q40/Xm/aula6e5T+1RMKT/H2cu1PAb+HGcjtu
	fUT9CJJf5MyE1lwR79A7x48ofLiEhpa95arvxL2lntrBz6ZonASe/yg+NanBzL7pReSDCeRg0Gy
	o7Rd7Z9tzcune63xjntZgynsptz468lJwT+6iMvC6zx47LP909wRJ/GBpDtgVRZ/VkJPgHLepbu
	Rmauuy6Y3Cuha7uHKbt6iKGoLSEfwIfI3OE96LdUzeSNHlM+nETlw94SjoUQih5xjeDD3wK5j3i
	tP4EYGugtVTbscMioLMsN+bo2z2zb/8yqOjXApiPfRn6m5NLD4VRCodSvpQoeFfDTwE5QTOmXyF
	UMGWCPoqoBr2J94dZh0NIcd7ZqS1d5gJdOVgA+EtNBLmX80Pko0WNd1fMFF+RS3rgEpDfAg9or+
	aXUjVAkarwp3y4WBZbxBFpPZRnNH7m5Xiq88eoofWy0sJP1G9sy1iRypJ5STGA98iRIPMW4Hkxo
	XhJtjH9YSDSjMKj5FjYu1tGx4tmcdiXsIVgjpImzTCUxYBRbOINNTIg1n7c+R+8XFswJC9ojorS
	ZwmqNO+qyqgTaaRvhHnub9EuBvUCMJcfJauj2fKg2aC76ykgBBCnWNL0v59VQ0jp1wqfdRwv1MY
	KxoM/uwCoOuxpfw==
X-Received: by 2002:a17:907:9d19:b0:c55:9198:a0db with SMTP id a640c23a62f3a-c55ed62bbfamr434530166b.0.1797257274095;
        Mon, 14 Dec 2026 06:07:54 -0800 (PST)
Received: from ?IPV6:2001:67c:2fbc:1:4624:8675:7d6b:bd66? ([2001:67c:2fbc:1:4624:8675:7d6b:bd66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64cc9cdf9sm10685194f8f.39.2026.12.14.06.07.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 06:07:53 -0800 (PST)
Message-ID: <eaf8a39f-11ae-482c-8c96-6b80b479f413@openvpn.net>
Date: Mon, 14 Dec 2026 15:07:52 +0100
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
Subject: Re: [PATCH net 1/4] ovpn: avoid nesting TCP transport socket locks
To: netdev-bot+sinfo@kernel.org
Cc: netdev@vger.kernel.org, Sabrina Dubroca <sd@queasysnail.net>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, Ralf Lici <ralf@mandelbit.com>,
 stable@vger.kernel.org, Ji WANG <jiwangcdi@gmail.com>,
 Bernhard Schmidt <berni@birkenwald.de>
References: <20261214135827.1480856-1-antonio@openvpn.net>
 <20261214135827.1480856-2-antonio@openvpn.net>
 <179725692758.3294.8815172479724182781@kernel.org>
Content-Language: en-US
From: Antonio Quartulli <antonio@openvpn.net>
Autocrypt: addr=antonio@openvpn.net; keydata=
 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
 ifS0+hzvnPVD9wXa9kdjO+0H
Organization: OpenVPN Inc.
In-Reply-To: <179725692758.3294.8815172479724182781@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 14/12/2026 15:02, netdev-bot+sinfo@kernel.org wrote:
> Hi!
> 
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
> 
>   - How the issue was discovered, e.g. hit in production, hit during
>     development, syzbot report, manual code inspection, LLM or static
>     analysis tool scan.
> 
>   - Whether the issue was actually triggered, or is only theoretical
>     (e.g. found by LLM and not proven at runtime). If it was triggered
>     please include the symptoms, like the stack trace or kernel messages.

As mentioned in the cover letter, patch 1 was discovered by a user and 
reported to us.

Patch 2, 3 and 4 were pre-existing Sashiko's finding that we confirmed 
and reproduced locally.

Regards,



-- 
Antonio Quartulli
OpenVPN Inc.

