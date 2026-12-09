Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796804452;
	b=MNHPW2u/B9aK1ucRYLn3ikCcjaeqG3ycXgL/t67I76LWULe5N8ekOeP6eQMsTJtrAfI6
	 yXkKyvsh/CiXAZBes3AoSD7CSPggB9jr9ZH+3d7PkTmb14koTxz182baxQ9OQGH8JWpv4
	 cT5HWn6yJpU+HVHELiF6ccOoewn+Nwp4ZhdV4wVV9rV41ali9jGaI/wbGvegYPseRgIVc
	 ihx12dYJEvirHYA9YFZkTTRjARXkQvz8pAshWxD/HF7ENXfwS/cXLku71sx7UhkGw9pm3
	 V6uIS9oLi1dESPb6MT9FJS5LhEBg2dPLP8o8lGW3Nvhxmv7nRezLNPaJDZyA6fS/1kg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804452;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:In-Reply-To:References:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=rneGAcRE7lzlygBV4bHx4/nOH9MzIBs8xNuG12LXhUY=;
	b=eh6JjcR31LAem6JM2QofPQXnBtlAskq3QBxrw0C13u4BVjsYIBB1YVTC5jbFg9d86FzK
	 8D69saKltQIUlKYsQ+g3uLGSZjzsnh2WsNbLcfPLx2G62X7Pw88pXwgqV1OcXVaOcZOeC
	 7V101yalUAxWJ3VHlXIYNqfc37AUo7Wn9vu4aXQraMKXBYzFZqVIJ1RfvifzkLDlaRVr3
	 FJtQCZydUwIRKwA5OBTpmv/ktyypw5fjVaDWyRUTKPrWcijbL/4yV3OBWwLYq16NTjPge
	 ycdiVmr25/273Cj+wo67xOigw4ePz6gNmLOcoWKpzm4uEb26L/QthqzHvVOY13CmrWw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rnozSlUn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 823D7606A68D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 08:20:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 823D7606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rnozSlUn
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-67dabd38cdfso657723d50.2
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 00:20:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796804451; cv=none;
        d=google.com; s=arc-20260327;
        b=IFmbeRWMnNC04svPoWijQbfMecBO+qiCKY8As0FYuhDaPp57ULQFkcPHE9BoVVpBsg
         F9bLMEX9RTZotSo6d2i5yz1jRyfdoDsyo/yBRuH0pXeLdzWNmQQqTjaw4yTGz7nmA4Dd
         LIg1n5PL1BkHoivdtV9JDhbui8y3hQKmOJEEI9AhO3F8XvF+TMdfAvfhDbtQewYTJsM4
         ov/jK1rRoEkey1JnO1830u3HlJ1y0DRP2FaHAIZKYyy87DxGJvtwuIqIj3mwzM2wWowX
         pGLnb2hjXxo02FsYxn0m6W7xnhV30G5uO8m+dXSPbXYZAutJnCVluelm6ztk/VSdldvy
         dvig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=rneGAcRE7lzlygBV4bHx4/nOH9MzIBs8xNuG12LXhUY=;
        fh=kjoUgh2uYS6Z6W7GjeKpMjwqqOHwSFNrzqXxDDauuEk=;
        b=IqsGEmSx/8wZ6ZLAIBB+zWERhuFQHlNw38sHWgnRcw6TVj4rufEB5yErYpRuo08bL/
         0V+oVAE48Lx9U2KFbKYBDlYQsQBCs+kgkHuua3PnB6vj4du5JkdqV1tc4Ki7Jxi2R5MS
         T3jxEmswTTJsMnjkG73yNSmKnFMIioHr9vNhra9fwSFA9MIZFKvZ49EVUfxcsmxzRV/3
         heIQHctFTU0ObdfefNjT553srzq/6j6WO6HJhD2uUMGBcysAlIP5+5GWmng2meh5Xb6W
         3oKskP+0/hDRIyQgNb4ntgLiucwq2FKTGmRaC8YQqDDXrh140aqzJquJcpC/KcyV22kB
         +xjg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796804451; x=1797409251; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rneGAcRE7lzlygBV4bHx4/nOH9MzIBs8xNuG12LXhUY=;
        b=rnozSlUnv+t3T0EvX6zmoC7jHdGOH0r0vZFvQEYOUogagUE6DMkyuYMOX2kwAkgL91
         5qZ3ffMm3zQMIbpdyjIBwOaZJZI1AqxMV+qDR8QzDcUU+sJSfz335ugTHqh+4erUSh13
         xGTKeDvG5aUz4Lf6QCK/3VYZncOJ2t01hGtZa2ySFwZqIXfjj7gqphbpNHhDGNK4sB8F
         lc9COUeZeWUe9Jzy/6Q0gRb4fRTXqmuMvpTTRkH8Z45xx7FKeQfHH5TYpBlwkJPSfOBm
         UpEpp5Wont9S8KpVsHy0ke4mg3n/ExC/Nk/LKK75+8eqL2y4Py9xfyaPeX7BUHOjyvKP
         tQzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796804451; x=1797409251;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rneGAcRE7lzlygBV4bHx4/nOH9MzIBs8xNuG12LXhUY=;
        b=mkZFMtPA8r1Zi9+jXYmGVW6kQV6WQRQQU5Rwyp9sRHIgs6ZS12xMluuziZS3ODU9Jb
         NKwp6l7sDHI0hlh7quINsCfVd/9dxzrguFRTqbX4AzpAZxDBXJob3C38n140JuVCcEo/
         7qlcyx9S7t4USn02xcfzJs8DIIhH055LwJXIGKW6Db0HEIT/nzMWLqVahi2Fw9BAu/pR
         GOB64fp8L5NED8SHcb2TYphbg2kZIAFmH9TdHok+qpN3LqZn2reUCYofc/AKwx9jw0xv
         fULoB/OzDg1GFDxgvXvv8gpEg25JygC6hbSlA1uAKguQp4ClszEO04Y+dcI2G3gpTeHG
         GzJw==
X-Forwarded-Encrypted: i=1; AL+hErHe1G2upwyjG25eJ5G8CLIJ9ZXghQ4dCmF/90P40R+gxu68O99BHNXBNwk+szIhJBxJjm7ZJYo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8r7bDGTHP0KxI2FqWDmROsoXzYprOx/jCWc94HuEVDMkgyiOs7
	H7lXsGwxOvqsZOK8mBAUwPMrVoXpOe90GD/wTT6GQKc72PW0JKzBPVH4I/rG4Lg9JA6IcvJ+Lfx
	YUNxlQt5YmwMyuW9m+dJQoJfgRCgu7mM=
X-Gm-Gg: AZFdTZeEMTY59uiN5UYKRfAxzO4fGLrtPBhWjaLOPvrJ7JsWEXROwfbKB26vtftwDSt
	HBuZj2rDVeCkT9GI0xc8e36UmuinPv9O/k0pmP05Yg2iZweXm1fcJnJodrAy9uXRzu9BIDy5l80
	EaqIOhw2vtjDCuopYmgn+95vRnEWenkXFV1biyCBu/yraFLSWANb+ApR3uBre5KPCML3Fz/VJcv
	vdfQ26YtkUgupf9oJ2uZECLUJdW5UADF5f0KoJ2+QbsHDa+K26a+MsUiThbr+nWPuRgwJ78w9Am
	GckT+HgYqVCaCaqq933WI6tDgd/iN3kxao0/hIXRWM7RVbUYyqlNyAb33OeujWzmIWDvhQoF3ul
	e6cizhRKe59volcHkd6l9ScHtpdv09sz9x0mjSri9/i3lpMR/aWmfn9o6dpHeZw3FXIVhUOv9tp
	9OYlk4AOUW9j5+N9+Kgj/MIFaSJ6OmJ0VgneVuRUVJLoRx7QNDN23Jn2d+7zTS4/hwuOvNaw3DU
	K8aYkyUnjeZ6j76rHEJY/smgz9WGr59cxSFThY=
X-Received: by 2002:a05:690e:12c4:b0:680:2e6f:13ed with SMTP id
 956f58d0204a3-6802e6f16c4mr779984d50.26.1796804451444; Wed, 09 Dec 2026
 00:20:51 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 9 Dec 2026 00:20:49 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 9 Dec 2026 02:44:17 -0500
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <3418c0f3-665a-4b00-9768-0dd1693f0bbe@lunn.ch>
References: <20261208-mt7620-dsa-rfc-draft-20261208-v1-0-e0ae0c27901b@gmail.com>
 <20261208-mt7620-dsa-rfc-draft-20261208-v1-2-e0ae0c27901b@gmail.com> <3418c0f3-665a-4b00-9768-0dd1693f0bbe@lunn.ch>
From: Gleb Pesin <dormancygrace@gmail.com>
Date: Wed, 9 Dec 2026 00:20:49 -0800
X-Gm-Features: Aa3M54qjAoNfjlpYkaOqqq2W7UKma1e9VJWi6YUVa_UeDUhjX-MfZwz2aDSHtk0
Message-ID: <CAKb52UTTt-AgMh4U_WrAdQ0Mc20a6Xj8OFBQAhC29uxx8HXT1w@mail.gmail.com>
Subject: Re: [PATCH RFC net-next 2/8] net: dsa: add a tagger for MediaTek DMA
 descriptor metadata
To: Andrew Lunn <andrew@lunn.ch>
Cc: Heiner Kallweit <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Daniel Golle <daniel@makrotopia.org>, Qingfang Deng <dqfext@gmail.com>, 
	SkyLake Huang <SkyLake.Huang@mediatek.com>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Vladimir Oltean <olteanv@gmail.com>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	"Chester A. Unal" <chester.a.unal@arinc9.com>, Felix Fietkau <nbd@nbd.name>, 
	Lorenzo Bianconi <lorenzo@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	=?UTF-8?B?QXLEsW7DpyDDnE5BTA==?= <arinc.unal@arinc9.com>, 
	Landen Chao <Landen.Chao@mediatek.com>, Sean Wang <sean.wang@mediatek.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, linux-kernel@vger.kernel.org, 
	netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Andrew,

> If there was another MediaTek switch which needs to use OOB data, can it
> be incorperated into this tagger?

Yes, if its conduit can express the port as a DSA user-port number on
switch 0. On TX the tagger puts that number in METADATA_HW_PORT_MUX.
The conduit encodes it in the descriptor. On RX the conduit decodes the
source port, and the DSA core calls dsa_conduit_find_user(dev, 0, port).
The descriptor layouts themselves can therefore differ.

The metadata has no switch index, queue or trap reason. A switch that
needs one of those would need additional information. MT7620 is the
only implementation I've tested. I've documented the switch-0 constraint
in the Kconfig help and commit message for v2.

Thanks,
Gleb


On Wed, 09 Dec 2026 01:23:58 +0100, Andrew Lunn <andrew@lunn.ch> wrote:
> > +config NET_DSA_TAG_MTK_OOB
> > +	tristate "Tag driver for MediaTek descriptor metadata"
> > +	help
> > +	  Say Y or M if you want to enable support for MediaTek switches
> > +	  whose frame engine selects the destination port in the transmit
> > +	  descriptor and reports the source port in the receive descriptor.
>
> I've not looked at this in too much detail, but how generic is it? If
> there was another MediaTek switch which needs to use OOB data, can it
> be incorperated into this tagger? Or are we going to get into a naming
> mess?
>
> 	Andrew
