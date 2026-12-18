Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797632231;
	b=msJzwzrHTsHGcxWJHrnT18fjUlPADdASDwphQApAhQr7u/wHkFJtdcNH2FnNO5wReTUM
	 WznGQ23SCzwPuvVd4fb6sqr8B7dYXC5yBnxng7uXgVRm6AK2QzcLpbUYTbONH+fviAgaC
	 hf2p6aDVUS4b+a/btbvPvIdz614pgk854prHVFU+Hf4JDhivme6mG9f3VTO36KXAIgQgK
	 UnSF8P9wGrfGgpOvZe2FKpTNJ/q+ZgeDJFthK0B4tDr5dZ5q8AtClcRllhUPL0UW6ahaN
	 KEFr9WIxK2/JxGKdrTIhY+lkM4Zt0sFjd5hSk5CeaLlDfJ4OD0XzEwI7S7Tr7iPNB2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797632231;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=jh1GxUSifzLvPncg8YMyynK/+s1uxbFyAaQA3d6xUTY=;
	b=34z0kD9UGkBNgm52C8ynBRMM9d/LIQGdXHuYdcqiei9Jv2ToKN0P0x+IZQN7wX5vVB1/
	 azhOB09gDinG1WRSSPU/QRWmAMatl1qwfxKLYJr8LIjRryQ42yQKeZYM8GdYL70QXDyZT
	 aVzZIDuhgS45w/x/5WtcNGhgmEQZT91DBLgj6TwB+Yv9yyU6nYgVM2AJWQ1j/JjlA8dzh
	 ypJBAxtvJvOtrTh9rBWfJgoYjLxdNl84E5WjKQW6yhlZPjthjfIC8cWjFEPHaIHjnnM7s
	 P7ZsR9yp1+L9R1aQfWRzww50i1ix00B2GUzrVYtQKB9VDt2pjCV0F4ezvYVQyzYFN4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=JO+KwcEi;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB517606A684
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 22:17:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB517606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=JO+KwcEi
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c5990c7b0cdso71310566b.3
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 14:17:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797632229; x=1798237029; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jh1GxUSifzLvPncg8YMyynK/+s1uxbFyAaQA3d6xUTY=;
        b=JO+KwcEijdHbexYgJ7htxpa+X6lBojs1zGQfAT2zqGOQ3lmCKlLg5ffKl8Uw0IzTTd
         lGU93NlczZWlW5QVUk5L5LAbRnWSkVr/3UDDiXPAQ1lEM6txdYgBDFsLcgBvVi3YcbLo
         +cUuH3+62QnDLANHq1zoXvDyymtn9P4m+5dYXW6Yt4He3YlYCN5yPLVk4+xsoJJcarqo
         DjiR2Q7/fSE8701DdSoVh+tEGHxC4oM2Wo1ytPDeM0Qil4xU6/13E9CDly0mQSprXwPu
         48NTtlZZolSNXgPY6f29tJP9F2u5uDHGsC09m1usHS5KZ5ULVMjrFpoHOu3UATYsPbiA
         Tw/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797632229; x=1798237029;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jh1GxUSifzLvPncg8YMyynK/+s1uxbFyAaQA3d6xUTY=;
        b=zRr7tre6bPCOYLPl/sQRr3HGucmhU3t5sWOwFIyQHgQ8Vpca/z8Zr0QkX2/zaNA5rn
         WbXQbYqDkoOq29oliHemVgE6EiwcMI073b+YXfKro6G/qh279FOW2kygTBNKFqx7C4QI
         K7Vyu5rp6X/DmvgZ7Mn72npuYc+kBgZk29+ESMJkQRnspsZM+867rz5WgMzWotUEwGry
         sYFi+pctosauhhG6sAjIdLc9AyABkM7IK+QkB4WgmjQQNIQey74GoLQDehjFqFxJWw25
         uB+39JGxFOBki1+fXqER4dqlycE9HUO1VB4i6/0Co7+RPKVVJ/tzAy1D8zBtIOKzasdf
         fAYg==
X-Forwarded-Encrypted: i=1; AL+hErGoJQjFz572ySK0/mD4jJOEB/oI9vg8WAYS2RXbsIKd3LZQ0aeg2OOyl/t2BzVBgPh9JB2lU7s=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUSoixbsHCT0PHizoFYo87eEBK6GCvG4MvLanibW+JusCnf1Hm
	6gIs0ciN4bY/3gjsApJwdrb8JY9Rh+ocZTr/ck24q6cH4nmWjaw/HgbXAOLF/2uI8g==
X-Gm-Gg: AZFdTZdIKVZkhgN6pEXtBLrcRo8xvaGCjr7HcsiEVZg6P0E8htowQ+SKU/U0RummWlD
	Xs8f8DLmezVKWGlX+NU55DUFcLuNKsgHwoSNmKbJkBu/dGzze1pjYF+5cc2rF2tauAHRrFrF+Cf
	UnVOOWxct8tsEvJco9oFJAl2d8l3fu9houa6hxYRFtjIZV+QajZTCmQ+sgh3cA3UGECInAgwJ7L
	NGQObNqrLBjxH+wr8PUE2NvI46fojA6wss69kvLoN2+D4E1IdngGctCQdDJxnqtHIgMibLi0UVD
	dmR/V3d5ZRJ3Dae5IXp59Xc6eCEZ3fRVoy3cLsCAJ9l9TMADVhHVszRu/7ryQKw2V5RwTNWp8Fx
	Qqc0H9Zx8aTjygytuXOVjT67EVL3A80UCpfr1csO90OKLTmc9iGVpNAR/5es5OdYWtmS6ipNICS
	rRkzHoDr1XiAPoqwKS8rD933AhxfP1FU/E2Omzx9EL9Csra+Sf1ptY7bRiOyGKBfKDvkXoboWKS
	SFuRzptROCfelIJ4JkxeJW3jy72fZi3yQMjfsErtSxgN/quPu/NsbwBxm8mBV/WRigOmUxdyzbI
	8BwsTvajL/R7k0GgPSF7I1/vhRqXcR596ZLG3o+cXPRMdbmN1o6QTq4cHe+pXA==
X-Received: by 2002:a17:907:9691:b0:c59:97a2:fbb with SMTP id a640c23a62f3a-c5997a212d5mr19626466b.8.1797632229041;
        Fri, 18 Dec 2026 14:17:09 -0800 (PST)
Received: from localhost ([2001:1b81:8ef:a200:ac85:6e10:d7ed:5f11])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670f16e7asm288709366b.86.2026.12.18.14.17.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 14:17:08 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 18 Dec 2026 23:17:07 +0100
Message-Id: <DNO7FWK7BPRS.2HJY8MELSCQNQ@9elements.com>
Cc: "Jian Shen" <shenjian15@huawei.com>, "Jijie Shao"
 <shaojijie@huawei.com>, "Andrew Lunn" <andrew+netdev@lunn.ch>, "David S.
 Miller" <davem@davemloft.net>, "Eric Dumazet" <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, "Paolo Abeni" <pabeni@redhat.com>, "Jason
 Xing" <kerneljasonxing@gmail.com>, "Nikolay Aleksandrov"
 <razor@blackwall.org>
Subject: Re: [PATCH net] net: hix5hd2_gmac: linearize TX SKB if the
 fragments exceed the max
From: "Michal Gorlas" <michal.gorlas@9elements.com>
To: "David Yang" <mmyangfl@gmail.com>, <netdev@vger.kernel.org>
X-Mailer: aerc 0.22.0
References: <20261218201612.93817-1-mmyangfl@gmail.com>
In-Reply-To: <20261218201612.93817-1-mmyangfl@gmail.com>

> +#if (MAX_SKB_FRAGS > SG_MAX_SKB_FRAGS)

This could be also plain if w.o. preprocessor, MAX_SKB_FRAGS is always
defined, SG_MAX_SKB_FRAGS is defined in this file. So something like:

if (MAX_SKB_FRAGS > SG_MAX_SKB_FRAGS && skb_shinfo(skb)->nr_frags >=20
					SG_MAX_SKB_FRAGS)
	if (skb_linearize(skb))
		goto drop;

> +	if (skb_shinfo(skb)->nr_frags > SG_MAX_SKB_FRAGS)
> +		if (skb_linearize(skb))
> +			goto drop;
> +#endif
> +

Best,
Michal
