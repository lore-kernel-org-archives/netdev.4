Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796098636;
	b=YBoXjk36YbN/t8Ksab0nvcnJS6GU7n9p8SWodthElt//N0BmDH6ooRbZAkXk3t38nOv6
	 locsxk7cfNW5WC0ic5a9r3O1GZMSxxMrwFfmAeLufYKXQnQezRuvKSiVfHNke01AZ6hMg
	 gQ8eqI/VJ6By22MrDw7p/sG6Yc1uJeLhIREmFTOIBkYNMAXS7TVC63PsA6PbKnPDB56Xs
	 19rDo/5mDryFMpvRrupam1mhDH279eqkNXl3M8LR6l/e5o1xaCBRp8zdMHC/SyUKnpOE/
	 2APNcZXS9sULm7QIoDGZDXwzT5FN4x+6AHXgjB3FNKvKX1BNDXw0FNmzv6gw/soZeLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796098636;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=afBZhDOBLQkAc1EnkVprAjCoh6ie0ZLPu6BZ/Qx6duA=;
	b=2wBUcRPeQgakRSMZpl6sgk/yk6bZN55IsLCt9HHRTvQ5I7H6+xPsFIHDnh224e9QcVFV
	 LaQyuNXuK6/DKQfC/tBY4PXXhyWXwbATlw20ef5IHVw74u1SvGGvQrP3yV81zU62wVF6P
	 i4hkAgknlhoT7JFpRvTTqBXZhQsQ4WDdEMMWXQfHoJPAtDV1AuQ1qkmXmvPKyfzRgdyD1
	 7gIaXmTDVSVRCUwO8xyCGP6yIFDHDspQy5NjbxzBplChopeR04BCPD8UIzfiKjpz+C8/9
	 st3+ZpZnRzYagdS8spa+g2YdPIYPKcUA+8cEWECmorpPkCCndBrYJN9TVzV0NYI57jw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b="n/Wbkw6K";
	arc=fail smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFC59606A31A
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 04:17:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFC59606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=n/Wbkw6K
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso10270036a12.3
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 20:17:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796098634; cv=none;
        d=google.com; s=arc-20260327;
        b=qL0TdPzC6mbPjBSdJTGTMmkvYbAidt9rVFs9D232qALwc2efTgXxv2Ire/GzghlC6P
         oiLIIfTTuOR7ulGsOQUxkuK+TIRIiJ6QzYKJBSzvLnKroSPQ/0oF0vjdgybsaR9P4Hpl
         yutoLGPshk77/Tn+Ly8S5N44N1w/sBo48KtDJITyRxsP42/p3uYTTGeg9oRiclYSmnBI
         orlLJt7UV+MXXe1FoAbq6UNxlVRolCLA7iVG7zoYyIg2WN4lp5vczFIdPvQfmZutcKta
         IL2coeM0O99cxfthz/YxolG3gf6IQBILlAvz/f6EM2C2WpPDmyjS56cEg1NZTiDDvd+h
         16pg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=afBZhDOBLQkAc1EnkVprAjCoh6ie0ZLPu6BZ/Qx6duA=;
        fh=c5SjEYqbconRIpqhQ1YytoXkxnj701tnkzwMP3B1JEU=;
        b=JHny/KQ90Wn1XL8woWxXtPFWHtQnKcQpR54wbZpv86lSHUZuaKDQcwzau/sbXEbAy0
         gYjqJ3MnfAmJ9kL+HsvFJvVBFDyy5TyNOwjgWLOV1aZcH9LEqrltM0DseXD/o7m0eisu
         cBbp7LA5S+wrQeubDQZ08vcgVMckKtgQUH7rsDSaMyXFZuSG8o2gCTUCKX+sB9Sq9FfR
         G0vZ6zytwM2rKPCR2OZKAKWWvpCRbJOt8EsiOf5MsGlPpUalrSWOQbQJsamcye3n1ko+
         XGanwCgnNZMUHXVDnfvHIRqdYoyxgXQYlSeoyWMamphxQEH3ccB0ZPdMWNr77plkoYSx
         A3Rw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796098634; x=1796703434; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=afBZhDOBLQkAc1EnkVprAjCoh6ie0ZLPu6BZ/Qx6duA=;
        b=n/Wbkw6KnjB2v7OLgNhJUgmGLw7AXWsZJ8l5gvztP5fN/frmnrPnfAR0wPYqYJXB8l
         ZOnBqD3MPjNvEtF/JQnP62VFqGZbFOSt+197xuz7D+D6QZJQC9tB0fzvRoupVndML2Bh
         a7Y/OfFRlQ3GNwVW9pkSiWtUAw0wmcR85VjeN4sijBt8m3JnyxngYBfYpQq+/pPJJI/r
         MCexRmSjNlWnR0iKdBvcQBCdx0s6jhWFTBtV6eb5Ew/fYJxdTGiWstwmIHnRcxOFTRXJ
         BfwJnIW3ZZW33yv2/erm7pA0xOK4RS0DPje9JDLxL0DBd2sIRnXn1nOaEUoq2+byIPQ4
         o91w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796098634; x=1796703434;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=afBZhDOBLQkAc1EnkVprAjCoh6ie0ZLPu6BZ/Qx6duA=;
        b=lMmw0KFva17ORj/e7w7MbTeics2f56UvPyxo4ypdjuhPiANcTpTg/fI0PCggKzIa3n
         9XLZpLkD/HHdDLxjkL4kmeE+ayh9KWgVvyvKt9lJv2WLt642jz9LFTlmIlsrdKNxiss1
         hmhFCygP8RHSmKkrG7VJ/LSyFKa/KS5wSpBjRHvHRZcg3/pSQROLWIhqMU8uySxATmTm
         4LrFqFn7p6+cKoqMw4kfH0ceI67wy7gfPl4P6pQVlMEHgIWA2elrRvP9i31dUKw4Tr24
         /MKSFz2kUuJPe/AkEFTr5ept+BYO06ImiX1rnZ2mkozOtIB4F1TB1D6t5sQsP7IVHyVf
         zxgw==
X-Forwarded-Encrypted: i=1; AL+hErH4TEOEBFn2G5+H+SsOqyyuuyyRSlRkEKuIKbUbrnJhCBcqfUXveDCZNdWkAz5K0guNTr2Llzc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+UgqOmrwnkSQ6XmIDSLR8d8Xk+ekeECqeVxOvCybJGdcTeqeA6
	DqWyk1MnFXer9rWrPm6pGXhtOdJoNo3MniZHoZiSbckCgHv8beSKgZbgaFSIhsaPXr1C8OPWbOv
	pFengSGTFrUvTFCLSy8UuCPsWdrqF1h2VtYzw3IyD+Q==
X-Gm-Gg: AZFdTZdImMO+1OEPBVJ3ygN6Fqf+xuuBMrf/bohcNZxaxcEZEgB2js9JBsyt6CivpyP
	wLxSJajQlJOzxKBJJTOjpNsKqmORNfNAWBdkK3fg6+dCnFfzrfa/MUiW07kXPl07o3kDXGUI22Y
	g8ENrFbXuouCWcQnGGdC7g+EanmQFt0QBLxEAZbRfiiuVfzNP0qeTcrw+UW5QLbGbOFQITMouGv
	9gK+9TILJhv1QGy7cL01RwQlUrfpTA5OEBjZkXJKzHBWcIgZlcKRK+g53S3TA+nXXjKl/J5QRpO
	HiWMPr0ERTAtILbq85QBRTkMmcSDokgfsIBZuFw/I/do7PpVSRgPisFQnYQLoCyzZRLiaAMRFUa
	3zm04Eaee4BlQcxPsRsmqU3btUzhoTOkmWOmEQEPdXgZ8pKdmAK1RI6ljnAlK8MyhpEZjIg==
X-Received: by 2002:a17:907:da02:b0:c2d:c247:5400 with SMTP id
 a640c23a62f3a-c513a8493eemr2755967366b.27.1796098634356; Mon, 30 Nov 2026
 20:17:14 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125-rk3576-otp-cpuid-mac-v5-0-b3125c9a5fc8@flipper.net>
 <20261125-rk3576-otp-cpuid-mac-v5-3-b3125c9a5fc8@flipper.net> <0a48577d-32e1-4f59-8b3d-4274174bfaf1@lunn.ch>
In-Reply-To: <0a48577d-32e1-4f59-8b3d-4274174bfaf1@lunn.ch>
From: Alexey Charkov <alchark@flipper.net>
Date: Tue, 1 Dec 2026 08:17:03 +0400
X-Gm-Features: Aa3M54plSF1eA09Q0cL7WIfy0wAeuPuZ4CGP8AUtgQ--JfFStizyCdZty5LD-5E
Message-ID: <CAKTNdwFHOTjzBaFJkKpcwTsxVQUc=FG3u4o9urO6noWFCJzfcQ@mail.gmail.com>
Subject: Re: [PATCH v5 3/5] net: of_net: Derive MAC addresses from a unique
 device ID
To: Andrew Lunn <andrew@lunn.ch>
Cc: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiko Stuebner <heiko@sntech.de>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Heiner Kallweit <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Ryan Leung <untilscour@protonmail.com>, Ricardo Pardini <ricardo@pardini.net>, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 5:30=E2=80=AFAM Andrew Lunn <andrew@lunn.ch> wrote:
>
> > @@ -142,7 +239,11 @@ int of_get_mac_address(struct device_node *np, u8 =
*addr)
> >       if (!ret)
> >               return 0;
> >
> > -     return of_get_mac_address_nvmem(np, addr);
> > +     ret =3D of_get_mac_address_nvmem(np, addr);
> > +     if (!ret || ret =3D=3D -EPROBE_DEFER)
> > +             return ret;
>
> You need to be careful here. There might be devices which currently
> work because they return EPROBE_DEFER here and try again later.

But that's exactly why I'm catching EPROBE_DEFER and returning it
immediately, so that the driver core can retry once the NVMEM cell
appears, instead of falling through to the next case. Am I missing
anything?

> Also, none of the other sources of the MAC address in this function
> special case it.

I don't think any of the others can defer, because they don't rely on
an external provider. While NVMEM relies on the nvmem driver, which
might be a module.

Best regards,
Alexey
