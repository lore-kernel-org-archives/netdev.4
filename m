Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796283054;
	b=oTh2gUtMo20snScdvVJB7p7FxJeggx2NqqmN3wj2xtoidMrP0eKdbWSJgmXC5s58Bhl0
	 PxZb0twTB6uxAU45LeQrCRxQ9CJN+L3x0HvPHPr5pC7xihZE+4Hq4wAAhgCxJDKCuLYF3
	 ZJ1nqv348M/pOnw5/cYwEka4nDwsaLqaIqxJ0ZN1hEH16i5omA9uUVS8PTt3q5gCfPham
	 y+4w35OOvRBLfwpuY1w7lwqAP8/XCMehnYyNDZpqE4NyOw4CruOOze9F5zLxz1jYRMiX+
	 B3zX83NJP6ZuxO+kTP8bWwb1XMt0WmqRSbGsjPeaod2hrNnlO+eJfaNCRl93B9dMkQQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796283054;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hvCNoRUcQ+AAWV+dpgvxdCgONbfximnH9JA27/04xFo=;
	b=dcYBnA9JdYTz1FrS1Pm+6vX/bw8nLQwB8UPIMq72gJXBD5staIEOXIP2Dl9r3ObPHChY
	 o2cYIJh316YMy/XBuYy+SXLF/vrKQQiquUSIDCZI3KgbFip+0Aplgp6MsJ2luwjKzS+Ef
	 VPILCsUdh2VAPQq+sZgqGRZQkSoO7zFYqmz90aIQvRkstZcJHMyVHJeKD+KahCdIh38Dw
	 3f6QBp8evP3g3s/Rk5ry6kPum9YCbz1G2cs6uYZ26ExZEk2dTqNeNnp6XQM5gfC+Ie0Bv
	 roRmbhGhkuE3Ga3iYWZOwSiPNJ5m6S0xKjXfzSAMmvjrpUrQsfNE43q8gK+qIIMOzUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hDZ2GqSD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48C9560A2603
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 07:30:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48C9560A2603
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hDZ2GqSD
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c4cac7a7d3cso2102476566b.3
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 23:30:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796283053; cv=none;
        d=google.com; s=arc-20260327;
        b=nFkBkj/XP5KwovBuDvPqB/Crt1VunTZJP4AKUHYgDW6Sad+jWkSujjDreA6mb68MPM
         MwmGpG+5Z6LQ10Pv549nAs+XeKqtDBCm6K0QpNxIm3+DYumu1ITmh75wtLRLLiOXmhPX
         YPNl5Z4AJ39dRsCW4PNNzYNNcfJfY8Qez70iE6yoaK8EjlclV3IJFi5p2tNRwD9M4ED8
         7BjFXKaCMynk6QR2ZMPgWAS13Dioq32dGtHYOrhjCRzyDRB6jh90rfk+hBOUWE8ur78P
         SSmWWdjgPkfecuewHlNHnDEf3GznnJYo7S80+ALuPS+7vh//iSG2CP55dqkpRVIDfB5H
         BfDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hvCNoRUcQ+AAWV+dpgvxdCgONbfximnH9JA27/04xFo=;
        fh=emwc9UND+SLwBxtQ8+kcpoFYLPOUJT68k2yTnEPCxvA=;
        b=aIWaSDCMhZjyxC37FT1AaH0tJ7jTijnR8EIGUYwjnuwBGvn2QreS+4MoZnAdKE1pmE
         Ff/s8PyiPQqa9JpQnuIDea16V2hPOQFYG/FAo/6ByG9o/XjWEMp3txq1kZ83PznPuwUe
         i0ixsdRWCcwKrU8IxPj307hB0Z2Pd4yryRnyaAiE0Lq5ojemJrAgbflokiVxmw+4MCc+
         dNnAzRz5DlnneWt+/XEs+2CpRGsYd8R/7NvzL5ByFZ+bHdLy2qKXgUS82vvpmmro9rX8
         V1bpoxjJPBxqdws75VhVClC23vtrfVdkiCNfmW2AwrAnhMG4LpCW5QgZaV28Pzr9YCDR
         AtTw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796283053; x=1796887853; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hvCNoRUcQ+AAWV+dpgvxdCgONbfximnH9JA27/04xFo=;
        b=hDZ2GqSDxfwJW5QRM5Tb2vcF0B01gTQMGLefmqa8LW5pC3c4sNmANJ5zWnFz/EMngu
         5ZaILuvLLXi6on1m3F+Rj2r2GBG6F8mpoaGynLv0PxuWtejdGOC5X1Ucf0SDE5y/J7xu
         Xfi0hWyGNBjj/uBXq1ZOKB40w3pmOMvlwhVHqjCULyEO1LKcejDv1i1+n+TbiAaeMrm8
         ybg6l8twQ79nl7d5jHyhG7anDRNMBGPiQgUvBt/fVzSZ2CftIoQgJoFHb7GtSb5+Fxf6
         MLIRTtOUC//YoixIfWV0M/ivNHA/Xf+var31e29qZRNe4q8fUv23m6SkMMFZPbaS6EXL
         uDAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796283053; x=1796887853;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hvCNoRUcQ+AAWV+dpgvxdCgONbfximnH9JA27/04xFo=;
        b=JDUEprMc61SzJaNKHOCmyK7ij+f+YLVjA8CSut1zmAmSUsNiSgEeZ+zn7oGuIhZKjE
         d2nzVwDwEk45unDJYEIVzJa11lFVdole8X0AB2wP0e/S70U7Sx2Md+IlaO2E6KvJc/uW
         eZF8dJUEOUAE3nL34LpkoelfEm60I4zoA+1ndHxL710aQVtxqOOlKhhf5GDQINnEq6/U
         4HYdta0FWT+EO2WWvmB3oBANittIkZZWdEMS8qLumskhtGI4EG4zN5ShsygI+IEmpRIM
         zTh51pdneYy8Lq095yH9kDzDPYC1rfq7bYI57vfXg+yiA555npMq7+J7Zh5RPK5eB6GW
         utTA==
X-Forwarded-Encrypted: i=1; AL+hErFRwiEeHOl7bpVC0ypmS/gdXi4seaBvW1oYnA4R1Dxg1uEA2We6fZ4zTkIw+dXGEUYjrQbJaEg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9cobim10lwvgGUhgksLkWZJnnuzegYtSp07wmRYNG2fk+LuBB+
	OP2MyNEds6X+0b8+AR6ZduKfWluIDnbZyMzu+9AdrA90be23VdfVR0Q+dQ/J1t6zUMRnQeXYtBi
	F3GwAXxWBt+R/QXctdDyliK1lXkkjsKs=
X-Gm-Gg: AZFdTZeyRHhn+Acuf3jxQ8ZHjcZqrGytvEGW5vaJWrFlOuXITwWQiLHL49UWoUl+RUV
	Yuawwr+A9zAx/gLulAUH+jkR0VXeREiA6WXjq+dJTzj/9jscCZHRueHue6TwoxPAjnIi1eqhGPA
	wdh3kl3RZ0BD3hjDWqVAlZDus5OHMj09HHAfuvXpktbrN1UUpPPtvnxsI2KQvqDnnUUexkv8jrG
	JkWTxL4zVSHIjaoXQTxw7PI0iYqlvQ6opWp8EAJn9YlZzO59LCs3VpFt7D2oKPEkUs/v6Y4CGjm
	wxWuIy+ZrkrPyohaOKZCmbMHZxqKGhngwHe4DTg1n0yk5/Vyp2YN8aWccD2ZWntOq1t+TtQP+nK
	/9j0zv1xeY23sXkG3vjimEHu8C1dwUOLM2Favmw==
X-Received: by 2002:a17:907:1b0c:b0:c51:e6ed:9e0c with SMTP id
 a640c23a62f3a-c51e6ed9f6emr1435486666b.12.1796283052603; Wed, 02 Dec 2026
 23:30:52 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202144329.3167956-1-a.shimko.dev@gmail.com>
 <20261202144329.3167956-3-a.shimko.dev@gmail.com> <6bead654-3177-4326-909b-c7b52fa4a4ee@lunn.ch>
In-Reply-To: <6bead654-3177-4326-909b-c7b52fa4a4ee@lunn.ch>
From: Artem Shimko <a.shimko.dev@gmail.com>
Date: Thu, 3 Dec 2026 10:30:40 +0300
X-Gm-Features: Aa3M54orhhWg4qLKwoH2VQPwEAYExSF3hC4NvRp8vtZn8eDonszx2DlDJT34Do4
Message-ID: <CAOPX744wYc7JLrjcePWWpAyU_Uzbd37hsxBfjwAmUYRwu1nWow@mail.gmail.com>
Subject: Re: [PATCH net-next v8 2/3] dt-bindings: net: dptel,dap8211r: add LED nodes
To: Andrew Lunn <andrew@lunn.ch>
Cc: hkallweit1@gmail.com, linux@armlinux.org.uk, davem@davemloft.net, 
	edumazet@google.com, kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, 
	krzk+dt@kernel.org, conor+dt@kernel.org, maxime.chevallier@bootlin.com, 
	pavel@ucw.cz, linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-leds@vger.kernel.org, netdev@vger.kernel.org, andrew+netdev@lunn.ch
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Andrew,

On Thu, Dec 3, 2026 at 2:45=E2=80=AFAM Andrew Lunn <andrew@lunn.ch> wrote:
>
> On Wed, Dec 02, 2026 at 05:43:25PM +0300, Artem Shimko wrote:
> > Document the optional "leds" node supported by the DAP8211R PHY.
> >
> > The PHY exposes three configurable LED outputs, each of which can be
> > assigned a color, a function and a default trigger.
>
> It this needed?
>
> >    - $ref: ethernet-phy.yaml#
>
> contains:
>
>   leds:
>     type: object
>
>     properties:
>       '#address-cells':
>         const: 1
>
>       '#size-cells':
>         const: 0
>
>     patternProperties:
>       '^led@[a-f0-9]+$':
>         $ref: /schemas/leds/common.yaml#
>
>         properties:
>           reg:
>             maxItems: 1
>             description:
>               This defines the LED index in the PHY or the MAC. It's real=
ly
>               driver dependent and required for ports that define multipl=
e
>               LED for the same port.
>
>         required:
>           - reg
>
>         unevaluatedProperties: false
>
>     additionalProperties: false
>
> It seems like you are just duplicating this.

I was initially doubtful about the necessity of this commit,
since neither maxlinear,gpy2xx nor other PHYs (realtek,rtl82xx,
motorcomm,yt8xxx and etc) have LED descriptions in the yaml bindings.

Yes, let's drop the dt-bindings patch, as ethernet-phy.yaml already covers =
it,
and the number of LEDs is verified within the driver itself.

Thank you for your review =3D)
--
Best regards,
artem
