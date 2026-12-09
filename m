Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796804451;
	b=akqeyJL/vS87zRUD/KGz3kLjrQAxPR6ALXHwuUYnaiO5ZezPhYjgpX9XvWC6WlP9qoFc
	 L1tqtg8g2oHeGEh7fVToFzG4Jmg1UryNkWKe/uSZjJSFPNLF1OdjBO1FCYLExYZzjFbC8
	 eUbCCSUjzToBkayZw1aovXX5gvMAtPdUu7EOvrvsvNpq8ektVPTUaO6LXR7e9Rp3gwlWA
	 jlUZrnjVSiOhUyvkbUS9xBKWMyUN/Me3F3XWstUokexnctmyhO2WKR3YUb8ueBmvu1Saj
	 kkxs4FQOnVFtdCvOrFqxW6M5LDEphYosSQfoZiaFAq4LQZd1ak8gZvjn3OVbylnakWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804451;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:In-Reply-To:References:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=D622I9vHNBO3+w4fC+eYXm6504c+SrKsqm2M2UR4s4o=;
	b=3tURWOf7H8q4uSTb3pQWa8/t7lbyTd0uxLZmmtEKptMIKChxE4HhojsY3EEY+nT2151c
	 FNHuQFwwbJULihB8Kc0jCpkbMa1m0NEBlQPd9PDsaHj5S/+Kja2WCZN/MZtJ+hUwtMipl
	 Zmzcz1/14I9PkCTSCGULnnOZ5hu5SNQl81A8p1Ou64EhOV+d1IWmfT+wb+ndUSve/AXS+
	 5j16snVkFjBN6JMJVvn5qQ38RfuIVmtLVRN54zaW626KjHG4ir582PHxFfRYJR1c///qT
	 QYP1A70AdLDbN4j8vPSM7B3lWmKPwTa+nmPuFrqU3g73XXF3BJgbULWvqoOSOx3tlgg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z1dR5xRC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEBE9606A336
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 08:20:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEBE9606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z1dR5xRC
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b4e18369c8so2920037b3.2
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 00:20:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796804450; cv=none;
        d=google.com; s=arc-20260327;
        b=Fgnkqk8HYLtVIRZdh5RRzmdam/pp3//LCvrPoqKK6KsJ1Mfa0hZpVCRsbDRPklO5IT
         hzMfh6RNLmFrL9rJLG+G/IiejwVlngUsxCilrfyz/H3yncwzHmUGhXsQpu/P7kx/0E80
         pZnDf2dU7eZpG1P9vB5ov1lzbrvg2mj574XJ15PogOvQzztw14n/Zn4/YHpngLKQeyvH
         9nrxPXuMe2TLfh1utc6SeGf6X5STJE0qvUtIRveVtCeFxfwcR7ro2WBi5x3NrLuJiie8
         m5Rb6dLecDxhHI9ZPCzYjqFFmlCQaW2wgWCVNEb4StkIZ2WRHhuxjbE2msS5WODZ0+wt
         FPJw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=D622I9vHNBO3+w4fC+eYXm6504c+SrKsqm2M2UR4s4o=;
        fh=dk9AdOR0E3JRyCjkUGUu5vOEt7FGeBOVvsBrEy4K8lY=;
        b=ovbO7Z46zX7gDZ2oGyjD1NpfwOUDCf2G+/OwG55R4w0toj6BKd9a87Gpx9O6gD48ly
         fo69QDBHN+6zcEwNi71spJ0AmDCZNCmWfoJAhUAuuEqd7b4iVSpSEtNH+21e7lazl4/n
         0HYcxHSuPg1IyxXpQueOddxLfyYqtofiKURU1wqeBdSOrJzoQ96nUvSYKmYHei8pXXVe
         NanH+8PJO3J+jInwF8Vd7mMlNglkgLdrRo7YuYfnKatHTfqcVdxHeYdKTARg47My1RJl
         LVghVEL5V5kbrLGs8LLeHDg7EqV54ic3FfnLDMSc4R2a6BWehuOnqw0sq0WzdnPIkgpZ
         EPkQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796804450; x=1797409250; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=D622I9vHNBO3+w4fC+eYXm6504c+SrKsqm2M2UR4s4o=;
        b=Z1dR5xRCXnhEBjtf5c957OjBcgMFU7K74v1wtQ7hDNtFuVyYZKRqwcmKTs/a6A5yRk
         LbskXyrl0VkvnSoW/TOFhmdkBLPn4OXnD6Sv+5c9JvQQDKYEw6yGUc312q/UexARlbFX
         TBLa14e93ZMmR2dRoA/bjRkx5FkVsWHqO1V0HymEk5cCihq7PhVEuK0eE0tlR/w/Upqo
         y82ioW0n0/nlx1kbmzc3makc6uhy/w4+Aid8XErDJR+fbhgK6x/HdCEldfHW3kIyWw3k
         i1cH7fhqma1uusvXRKzw82HX+ueR7kBlFBP8uvn9vN9F1vtirAA8eb5nbwAWDUCr0mzC
         f1Nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796804450; x=1797409250;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=D622I9vHNBO3+w4fC+eYXm6504c+SrKsqm2M2UR4s4o=;
        b=yT67+YL7EKjm1b0wkCzV+dwLTMXBRWF6nEWG2KQTvZezkH3z+tGxIq2W2Nmv0CHnyt
         dEAf38ySXnFbwnSb/sZuyxLIQdMwd/IawfPOoAsjxVzCXcAD6/9ekTDEIG3joCeUUuw0
         dxaSaRiQSTTrx7GT+q+70FogI1brdUb1ndixWC+F0CclDKfHK97vKL70ajExb+tPB++W
         bbV29JLuHe0x2RU+kwqmxlr/2Y5sQpEFn88rLx2EJd1xE1ia3jS83IFaOuSJk5E1gQ/q
         cRpQx55ceHUDJc3+7mLa7aA6UUjNk2F+jMJADKNXiLW1AjmhHaGTfVncxQ597SecRDKD
         /dUw==
X-Forwarded-Encrypted: i=1; AL+hErEH3Et8+tchp1v14yEOpVWgXi0wdu0lxKZkefzoBjqfC6HnYXHO27dUDD3b4MVn7P/An+3T1qA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ZuElIaHNfUFLi6s3OuyDIBYEN1dxTOthBxtQbMmA1mE2pvGx2
	twyXcPbGuZst47QD41s0ugQfqiepGk5QBjOwFz6EdkSpL6jpdTXrHaCaZtK5wAOVfa50UajCmjn
	DqoKiD6saJgQd0n6+PK5mtwMNc+i3vv8=
X-Gm-Gg: AZFdTZdMBJJ4LO+HtFH1IS7ymghqcy2Vi9qqdGYXTGGaaSSRjs2/otMsxLL+MVlkzY3
	zZPx2W/uQT32bexheyw4obKW7DTKpK/Hu8U90SRaL3yZkebpt0Ps29G5EgNZ4qNp6tNQrTq8lQ7
	obwWjBr5BsYGEv+p5D6yuFpdhR/SVUenLUYFaEDo+Zh26ifNxl38RY6MhUDwzdXjyXHDs/NcYBV
	n7jezqhCF8FM8Gu3hshfFtM9RJ1Bz/hvI/9Rhg0zjVM8Uyv+9+vfAKdAdCPiP3qa1LjWajd5lnC
	7My3U70cwtG0XApD5zivXwV8eCmrYK3ynlg8fcdJjQeN7qebCfPYZeToJsbN8U4yxZw+VNQivKd
	g7PUR3GiF9xgeEi4YlYdNEr3NSV9w2lx0XJ3MX6A7hdvGcG0iRV/0DIh5YoVFpFh3AYN7lX+cDZ
	b4VJ0aIOR0bGUPrkeG0nqRkTVA3LD/BahrFJzBih6iXEG3LGQceZohgJwOE5V9Vg3Eq17A0XX/w
	I0wZVCOMD92+2fhjg==
X-Received: by 2002:a05:690e:1304:b0:672:99e0:ebf2 with SMTP id
 956f58d0204a3-6802db9b8cdmr674770d50.138.1796804449688; Wed, 09 Dec 2026
 00:20:49 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 9 Dec 2026 03:20:47 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 8 Dec 2026 23:44:16 -0800
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <dd5e9271-138c-4478-9bee-44bcc75ae592@lunn.ch>
References: <20261208-mt7620-dsa-rfc-draft-20261208-v1-0-e0ae0c27901b@gmail.com>
 <20261208-mt7620-dsa-rfc-draft-20261208-v1-1-e0ae0c27901b@gmail.com> <dd5e9271-138c-4478-9bee-44bcc75ae592@lunn.ch>
From: Gleb Pesin <dormancygrace@gmail.com>
Date: Wed, 9 Dec 2026 03:20:47 -0500
X-Gm-Features: Aa3M54rcTcM9Ylo_T_yjPBeQI5girr2KO-AeO2P2Dh5qsIgpi-O8-eoVHd8Qh5s
Message-ID: <CAKb52UTBguhB8QDtfjTD2DKkGE7V34N0tK=YYDAaMHoWDds4ZQ@mail.gmail.com>
Subject: Re: [PATCH RFC net-next 1/8] net: phy: add a driver for the MT7620
 embedded PHYs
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

> Normally, we would not hard code knowledge like that here.

I've removed the address check from probe. The five per-port analog
settings are still indexed by MDIO address, so config_init checks the
table bounds before touching any registers. An address with no known
setting returns -EINVAL. This leaves discovery to MDIO and avoids
applying another port's calibration to a PHY described incorrectly in DT.

The tuning tables are now at file scope, and the Kconfig entry is sorted
by its prompt in the MediaTek directory.

Thanks,
Gleb


On Wed, 09 Dec 2026 01:19:59 +0100, Andrew Lunn <andrew@lunn.ch> wrote:
> >  MEDIATEK I2C CONTROLLER DRIVER
> > diff --git a/drivers/net/phy/Kconfig b/drivers/net/phy/Kconfig
> > index 30e9d22c8d1a..c52a25c98993 100644
> > --- a/drivers/net/phy/Kconfig
> > +++ b/drivers/net/phy/Kconfig
> > @@ -366,6 +366,16 @@ config MOTORCOMM_PHY
> >  	  Currently supports YT85xx Gigabit Ethernet PHYs, YT861x PHYs
> >  	  integrated in YT921x switches, and YT8821 2.5Gbps PHYs.
> >
> > +config MT7620_EPHY
> > +	tristate "MediaTek MT7620 Fast Ethernet PHYs"
>
> When you move this into the mediatek directory, watch out for the
> sorting. It should be based on the tristate string.
>
> > +static int mt7620_ephy_init_shared(struct phy_device *phydev)
> > +{
> > +	static const struct {
> > +		u16 page;
> > +		u8 reg;
> > +		u16 bga;
> > +		u16 qfn;
> > +	} tuning[] = {
>
> Strictly speaking, this break reverse Christmas tree.  You might want
> to move the table out of the function.
>
> > +static int mt7620_ephy_probe(struct phy_device *phydev)
> > +{
> > +	const struct soc_device_attribute *soc;
> > +	struct mt7620_ephy_shared *shared;
> > +	int ret;
> > +
> > +	/* The integrated MDIO bus uses the hardware's base address zero. */
> > +	if (phydev->mdio.addr >= MT7620_PHY_COUNT)
> > +		return -EINVAL;
>
> Normally, we would not hard code knowledge like that here. If probe
> has been reached then one of two things have happened:
>
> ID registers are address 2 and 3 have been read, and match this device
> driver. That means there really is hardware here which this driver can
> drive.
>
> There is a node in DT, with the compatible set to indicate this
> driver. Now, that node could well be wrong, and all reads which this
> driver does will return 0xffff. Bad things will happen eventually.
>
> We might put checks in the MDIO bus driver. That is a step closer to
> the switch, and it allows the PHY driver to be reused by a number of
> different switches which might have different numbers of PHYs.
>
> 	Andrew
