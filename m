Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363650;
	b=V5QI7CEScEZtW0gH5y4RixD0HsgxVsyD3lzXhzVb/uukTlhNZAgxbJ+PVSkF0NOBk/4m
	 QXSOtK4JaLlkFTI4eFIhIKk1DMPTxhVTVv9gUMSjL00xPcHCDNxwixpFDGQmk1q2aap3/
	 mHIKJvfk+PEPyNhhp5sjS+ccGV9TskFcHNw8qXrsNvek5B5AGVmkwdx8ZQbrDofCr5HUR
	 /6FBlYEJ5UNdQuu4arbwwCivsR+6Ve2JlLYYXE6WCNwa4G2bt38LX0Fl3v3E+89JGcyNW
	 evWan+Oaod3WjWTOlEavhojXh/ifu64RJHgVOgheTA6WibXpw+rG/GWBNnc/p+2Hr2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363650;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 To:Cc:Subject:From:X-Mailer:References:In-Reply-To;
	bh=rHzAdaGPqbgUDahTRWp3thl8CuSWDwEN9hRBIhuDiy0=;
	b=tqAv4rLiTUUK3RpgM0HNMFs3flDj8Ze+Wqq8SwM+zHLM8c1ig2yQvbl7RiruZN9Raatl
	 qS8maG07yloV/Ww0zO35ClvCCG//9OTLPtpO5D5F9W9jsVl1aaWk+wiDru00NUQ5q6c6a
	 OhAVJulJwg5jYzIKp51z9JPJJNRgqUmjIz3eWMLLtY8s3IgemLenLpPbo8uoXLEEYflJA
	 FjWxwVmNsodd+9VS+WtePKeTvIh0KqXbf8wrWMvWzprDHGWvT3APjT1Ow8PYg9bpC2OYq
	 b2lFtOdSLW+tNo3SqieVye+PfR43egCiNEqggS0DcXWVA7RGVeafu3WL7b+bGmQdvyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=eAmBKobg;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4010C606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 19:40:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4010C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=eAmBKobg
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-48e09aa5264so786322f8f.2
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 11:40:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797363648; x=1797968448; darn=vger.kernel.org;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rHzAdaGPqbgUDahTRWp3thl8CuSWDwEN9hRBIhuDiy0=;
        b=eAmBKobg8gwWuHOWKjgJrsE39nq6/3k23uq/FJqdmeDVnara5SxnXlV/tJ3rkRCYM4
         cSNwKG7kDU3Ze0Aw/mZ8BJskN+UoZTee09fmSgWmEAGmzQf+jPHgDIzFdJ9x0CnH1Ltx
         MpneEQDjklxoTpemY/XNkxTMVe/DudUfOgqAc3Z/VPmNvMSGoTGHwlW2R05rdW8shYUO
         W71iidKyln88dEq9m1NU4hx7oQxr1RodjWA/OuJOnmwqcbCJRJn9Yfm/UhTVVG7iksJ9
         FmiwQT8bhVqCSwXO4zhesXFb2WrcAau2skpJYgmml8pyQRTxX5JRR56uTgsoAWEQPkua
         JbWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363648; x=1797968448;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rHzAdaGPqbgUDahTRWp3thl8CuSWDwEN9hRBIhuDiy0=;
        b=q034INViP6Owy0+oz388xkQwyMfz6z+1gmZ65dCy2TPsmZFeq9yjK/IbzLTgZvoHg6
         IpaTgbgofttNYwrvXRw+MEJq51lbn/3EONQ9Yqe9Wd6qlaZZb0V2cvGmAPwSWgzvXujL
         aEeettaCTfMadhUlLdDxarJQEruviqj5jON518XJ97UOXbv3WaQX3ECGTJ1G4MYlvhn3
         yDXFCSSHRmVP73XeNgvzlXHzVCI1fvQgwM+H0CcvS+5WbFTWNwsGeSHD47lEuqltErPc
         92NBnkQjsFk2GpCUxJb4VMLuplokPAlIqEQDWxXvYLuNqf7uwZB8d8azL8iZEe+7Krjo
         Xz4g==
X-Forwarded-Encrypted: i=1; AL+hErF1K5lU/J7it9zSOEdEI16on2EiXHh7HQojY2Fy2XT3Q730F7EKXP9eX4G6MY4tsbgCB332ExY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEl0yGYTfBFFxJg20uUFnzpzAqTKMIGnXx4Mh5b4ewZBLP0bYOB
	a9eRTanvxPEqXXmAVrZqYZDwEwxUNB/Jk9dcs6QIbdgNRJX0VSoAJ0P3DaT5j7Fcog==
X-Gm-Gg: AZFdTZeMnNyoYCEJItBJb9Qb5hAe8ofLv0+sP4OLU9I6ksxBUsNCesh228QIukHFncg
	JUI1ayGATVzIALNrukMsitnJAzNcu+leE694FtOa6zTbhmR6w2tIfCoVvXxH5IdLkTAZZCBSUG6
	q+5lqM2D05NaaP+9ilbFMWU54bjLHPqsh1Gfj9lycWZz3mK5XAVcnIMD+J19VVTTMrgkOIguZcC
	l29vZRlaUNcQEqiDeNGjlQuCTzmy9Yf5eV/hiqT/bisk5UDSyLgY1XMnm6Uh1+cyPYMBXWxe3bc
	IaPbwaRr3uL/gMPTcIrAZVmo8YJTHydxV/ruu5reaJRfLuk4cFRc/xwszRXYh0pBKiAxbs+t8xX
	JoHBw9Il+raBL12uOjSqMD7HDx2rZkHXvXOgbRjxBDJw+ypfUytKOLL/srmlMKwYsq0NfcmTBfb
	Ez8fTGwQcwnUWCtw75SxuZPpAiLYCe+FF3JWjX1KpLaZBIWQHLVS89izEvisft7ysL9uzCpBIST
	4cR1Jl+g7XOoBh3BFvCBFRsqbuVQwkOV8ypd2Bhh/V2OzGnv8TMhgsRcMlPuEhJpsY4Gle93DB/
	MlaLOTnzXph9Ih/gzl0OAl1m4PFpW0csRPQGYQ==
X-Received: by 2002:a5d:59c5:0:b0:4b4:510c:519e with SMTP id ffacd0b85a97d-4ea5d18a771mr529112f8f.27.1797363647785;
        Tue, 15 Dec 2026 11:40:47 -0800 (PST)
Received: from localhost ([2a02:908:1578:7a40:3fc3:ae4:1500:f645])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c41cf49sm449352f8f.43.2026.12.15.11.40.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 11:40:47 -0800 (PST)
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
Date: Tue, 15 Dec 2026 20:40:45 +0100
Message-Id: <DNLK8K325Z2Y.2H94BB2EA7IWM@9elements.com>
To: "Andrew Lunn" <andrew@lunn.ch>, "Conor Dooley" <conor@kernel.org>
Cc: "Jean-Marie Verdun" <verdun@hpe.com>, "Nick Hawkins"
 <nick.hawkins@hpe.com>, "Philipp Zabel" <p.zabel@pengutronix.de>, "Rob
 Herring" <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>, "Andrew Lunn"
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>, "Paolo
 Abeni" <pabeni@redhat.com>, "Heiner Kallweit" <hkallweit1@gmail.com>,
 "Marcello Sylvester Bauer" <marcello.bauer@9elements.com>, "Russell King"
 <linux@armlinux.org.uk>, "Tan Siewert" <tan.siewert@9elements.com>,
 <devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <netdev@vger.kernel.org>
Subject: Re: [PATCH net-next v3 3/5] dt-bindings: net: add HPE GXP UMAC
 Ethernet controller
From: "Michal Gorlas" <michal.gorlas@9elements.com>
X-Mailer: aerc 0.22.0
References: <20261215-umac-v3-0-8197af91cffb@9elements.com>
 <20261215-umac-v3-3-8197af91cffb@9elements.com>
 <20261215-hardened-wilt-936ef44e4a49@spud>
 <f8685bf0-0e88-443e-968d-7097119e8139@lunn.ch>
In-Reply-To: <f8685bf0-0e88-443e-968d-7097119e8139@lunn.ch>

On Tue Dec 15, 2026 at 8:28 PM CET, Andrew Lunn wrote:
>> > +  use-ncsi:
>>=20
>> Missing a vendor prefix.
>
> The concept is generic. faraday,ftgmac100 also has it, due to aspeed's
> BMC chipsets using the faraday MAC.
>
> It should probably be made generic within the DT bindings, added to
> ethernet-controller.yaml.

About that, should I move it up to the ethernet-controller.yaml as a part
of this series? My initial thought after the bot mentioned it was to do
that as a separate one (which then also adjust ftgmac100 bindings).

Best,
Michal
