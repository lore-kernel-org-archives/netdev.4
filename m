Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798294395;
	b=jCGcl+UQaLNXsr6kYdFP9M1BzVbd52YJe0RnCeiubS8pByHcq93eDF4bjLr2f5e3QtaS
	 grU/XY78fUj34o1UZbvdbbujipUdJnpCon+ajZPWyenaAuUHSrKrRT/qptJNIEeNkapGh
	 XwMlp0cP3OLAky7CKJ7AE3EX62AmEHzUF90grTOMcvDPFn7vP1JYfvDtnLkEqxdkqJf4b
	 B/sDE0pZeZR/hl6kp/e2iqWRK7EGh28R03vw4miZz2U4PZKQllp8Hq4hSPtaTUXboMDSd
	 xtiJn12CQcOXXQ9wDJ7FEZubBHqpRYRwcnFgEYcnI6VJPdDYBmrv8d1AZ3tIyIMCPNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798294395;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 From:To:Cc:Subject:X-Mailer:References:In-Reply-To;
	bh=b9XcaaqB602lEFRDvBmePQ3I4M5057dBNgvAmTNXdDY=;
	b=fGpkMeRzRLZq7g/93NI+23r5JHweHgxj/Vy5y1Ohhr5TYLeL7VkoaNnYl/GmpcoNtwxX
	 hkm4U8FfJayxO/oCyVqJRWylYUbLiGF098zx/5QEgdzzPYSlJWBDaSohH2vzr9hLFHYuy
	 1ycrfSj30gmBDWu7beFLRWOZKItwKXSH0IZRYvz51icmaxqHw1SnA0efwErpL0aKkYWYs
	 anjLk4M0UgJWZG8LIaoDJkPusercdrBL9mVfu4awKd31r87jFSzxgcW0poIExepw+JkQe
	 qzY4jxGRN9bmeik2rYUr+MRtyflJmBVME/gxqEaXckERSK/jqmCDn/ItF1AgeHUlULg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=LPFAxNH8;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 324DC606A320
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 14:13:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 324DC606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=LPFAxNH8
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4f14dee8137so1263387f8f.0
        for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 06:13:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1798294393; x=1798899193; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=b9XcaaqB602lEFRDvBmePQ3I4M5057dBNgvAmTNXdDY=;
        b=LPFAxNH8XTzKw5esXHY+5rnl1bRCSNU7Kj2qXaoBZE2AKDqzAJOt7eor0CyhgdVds2
         sctfDCX+RwvwW0DTJl1MKCJO6Yy7/Q2LHjNLeaQAXTxXN/fn8aBqe4ImlVW94XaPM4mS
         OoAjP6eC/re9zByHzXVcFTYrd1UT6RQNrc2xf6Gjj+PO4qCpi/KkF3CCzFTf6ovo/zT/
         UaOPKJfUOU3dvzx+fQJuB0ZBwNjYv8dTDDjPWpnZK4rr44Bdah2i/70X9rE5uYBM8r/4
         y8aQYbHczKYUbIi5Aaum3ZBZktVwL4u7Bm5l3kMs8bzcYr6RMuScfZ7ElDw/YSaLpOx/
         xEng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798294393; x=1798899193;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b9XcaaqB602lEFRDvBmePQ3I4M5057dBNgvAmTNXdDY=;
        b=uBHtaIbv469F/qic7l5BhtUwbppj+MlhpOm+vD/sSZ4jRlGdI1h9aI/FJJ3YWfPx/h
         fgSwbhYCX0HXLNfYzgcx3SKrpfLr3gGuCVK3NVYNCd654MxiWkxsdb+jTUSugafUccRv
         QfmW5B+kLZ91M/7pTx8dcG7bUz1edMS1uNm9qub8UupEykZ1L1LXoMCSw5KbipZ56/v8
         jeKriD0ZvIV7TU9TSgCq5EA86omLRlg8Bsc8j8QoKIBsS9zhAcz7bKftNqTWGCDmv39b
         lpcABy6opA5jLa5cDpXqDcWWZka/X6u56eox6IoshXua3i2BevcqWgIlBeM/gWzQqnYr
         WzGw==
X-Forwarded-Encrypted: i=1; AL+hErFAcsZAEGWzmHC0c3B4NjXEb93ar3giUYTLUu9jVF6DYYUEGooc9Jiu1sYzEvyx8zYLDnvKOVo=@vger.kernel.org
X-Gm-Message-State: AB4q+uECjGjmUZ3wQdsh6S3Z4Is1zzQpJ2FyQCFqwrkb/FzbS4Z3+G+9
	eJWkocBOQsi4MHWGBSb1yaDQquIJV9B3Q47whJm4aBHYuAbg6PkuDATG056eGpo5dw==
X-Gm-Gg: AZFdTZeCrdxigxZ4H+x6znP+8h0iBfD+QJz4tBW5otYnqKM+QuSxo75/G/rccFnzB3a
	wJ+Mi7sE0bLPGtHCq66T+IR1ojpvJWl715VuSU9x9gZwrMVByW9MwCXTg9LYuB3f9OYYb2De7fA
	WGFW2owtGVBSdyVkmFjUacG6aSVshw8dW9f2Xa19pGBBDeT/IyleKblpdrTN9F0oDBiGlTgkTKn
	djcwZSK5JQ/QxpkyeBS3T2aK0/P+IEXyifOL+iDOrzTqMO59gu/84a/aVlEfwY/sbg1F45L4cRX
	Vnl5cQ5k9RJvWa6DQ20Hx67kttYoOUdeAbLz0vAU3PV2/dQquJSRzHx7BE4f4RCgkRfiwWOnMlb
	cVMmm+1lcgSfzKXoqUZ5crjzN923h3P2S+SK1AR/FZpf4GBrsH/fyeqA/GB7+HZwIIw0YtamQOw
	XpYyMn9BM4xIhm6veEJJGhtqqnelnujMSnmN0ZgSUk20Qggb8PY4+MqU9YxQEULZ4Z7b91TTQbe
	OMxAzGXE4bePZSDD+lVM9Vu2I+jGVfglZnjWdyRQoF0T1aDpq+d6ouA+xiqn2TX9YC6x0PLOdSL
	qU3ghVLYl2NCNCfAQmv/uOA34l+zsECDo1DUg3eg/+n7HcSVjt2Ez4E0vyYT9K8mzc6Da+AN
X-Received: by 2002:a05:6000:220f:b0:4f1:5f15:6ff4 with SMTP id ffacd0b85a97d-4f15f1572c3mr4794560f8f.37.1798294393490;
        Sat, 26 Dec 2026 06:13:13 -0800 (PST)
Received: from localhost (c131-94.icpnet.pl. [85.221.131.94])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13c5eb94asm22289812f8f.43.2026.12.26.06.13.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 26 Dec 2026 06:13:12 -0800 (PST)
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
Date: Sat, 26 Dec 2026 15:13:11 +0100
Message-Id: <DNUQ5QOLZYHH.2PWFE2U25PY9A@9elements.com>
From: "Michal Gorlas" <michal.gorlas@9elements.com>
To: "Joseph Telaak" <joseph@telaak.dev>
Cc: "Jean-Marie Verdun" <verdun@hpe.com>, "Nick Hawkins"
 <nick.hawkins@hpe.com>, "Philipp Zabel" <p.zabel@pengutronix.de>, "Rob
 Herring" <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>, "Andrew Lunn"
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>, "Paolo
 Abeni" <pabeni@redhat.com>, "Heiner Kallweit" <hkallweit1@gmail.com>,
 "Po-Yu Chuang" <ratbert@faraday-tech.com>, "Marcello Sylvester Bauer"
 <marcello.bauer@9elements.com>, "Russell King" <linux@armlinux.org.uk>,
 "Tan Siewert" <tan.siewert@9elements.com>, <devicetree@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <netdev@vger.kernel.org>
Subject: Re: [PATCH net-next v4 4/6] dt-bindings: net: add HPE GXP UMAC
 Ethernet controller
X-Mailer: aerc 0.22.1
References: <20261217-umac-v4-0-5b09ed224277@9elements.com>
 <20261217-umac-v4-4-5b09ed224277@9elements.com>
 <20261226061322.76856-1-joseph@telaak.dev>
In-Reply-To: <20261226061322.76856-1-joseph@telaak.dev>

On Sat Dec 26, 2026 at 7:13 AM CET, Joseph Telaak wrote:
> Hi Michal,
>
> Heads up: Jakub applied my patch that moves nvmem-cells and
> nvmem-cell-names out of ethernet-controller.yaml and into the bindings
> that use them to net [1]. Your example uses a mac-address cell, so for
> v5 hpe,gxp-umac.yaml needs to list the two properties itself, as the
> other Ethernet bindings now do.
>
> [1] https://git.kernel.org/netdev/net/c/ac2d0345734b

Yep, I saw the thread.

Best,
Michal
