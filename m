Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.224.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797206037;
	b=4SQCr7He0P/rsFHzo+npXLYxrUMSwEKPTcE1PvBiTW2LB2nCehtkZw9ifObWtepWTeXd
	 D5A4h5L4+4bbsgR2bfUHjBDZ9jQMt177vE7D7aRlcwMxIhewIN9DoOdGMdV9zwpzhWtOD
	 w09XirTPMGgaUcqUy02lD7LrUe2E0SOWJ2wFUy67CS4hfFUQ+M2dflw790ktlJKScrBUb
	 dZcpvQy24RrOfkIuUhRvm08EEOW8mtj60mck+u3SbClsAvik75VT5xk1G7CFZCqLDEglE
	 P2Af0wMYoYBk66vYP0NW59ldh8VXu6TsclSNPMjfU4+ydN4HZrih0vJCtuqcjn6T8ow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797206037;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:
	 In-Reply-To:References:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=87rqYXU2Dr3FEV05gpvHLy0HyunYUFsp4ApW30G/rFQ=;
	b=TDsOnTryalK9SRS3wB97XvWmpkSq/l9Z1bdtOWOovb3YoBx7jK42BXYXsyJ81Sb/w0fc
	 zRJSKwo2D3xG9c+ZoMDLXdBTibQxPBlLt6B/1xalNl4aFNKjtwvjU60F1IF0dMY/UWqwW
	 Ftio3a9tEjJ1vPIvnipS4gG5WM3sGzKLSBxkoefy5LPLTuZvlc9z/5HPMnTE90swpBiNm
	 vtfCNT4WFfRlMsweo2Uk7y+62Epv6LAJTUEAslU4btqv/iZiTOBTmKYMkB99tozyYVEuz
	 jZwyEf864v+tbcvXyRT1/smHjblCjqmItcmy//MoULIKwDdLoP1xRDNtrC2SL634w/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oQk9Ni0D;
	arc=fail smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64518606A31D
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 23:53:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64518606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oQk9Ni0D
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-67da7d18f2fso2935832d50.0
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 15:53:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797206036; cv=none;
        d=google.com; s=arc-20260327;
        b=HNz1u4GE+e1y3tDTVSi8dCx6p9E32VdHY3qi/hZGDO0zIl4eoXXrf6vubh63xj8Sks
         zn3tzCih5y2HCzMQXXek9LIyi7DzkdygX77z+5JLUcmg4p/oiElyPRcphjgBdqA/3AS0
         u81OHpm+mJ6bfNF51SrEF3t6NI4BDshwmCpgEjg7Py7X8WP0EvPkiMdMjzKJTOEY4Hre
         A0uMD8dtTFiK6r8aOAx/3NVyDUYkRPZiQLjPro8ZKzfvH05EbEExEK5Wpcme/i/TWGCk
         V23L45axp50eoTLOXQc6qR3F2A8NWNKMlG3FMWnlhnp5ncr0HDChaqj+50hLpk7rnEPe
         DoVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:references
         :in-reply-to:from:mime-version:dkim-signature;
        bh=87rqYXU2Dr3FEV05gpvHLy0HyunYUFsp4ApW30G/rFQ=;
        fh=MdFYD5YuG1iaRgxvL37aWntcQDxBJ7QWngs0hTTG3uc=;
        b=Mct16j5RAsyvPdfYFxgNrrYk6whE+4MQQt4G45CyBdpCNSREq1q+6c37y91jx8CSYm
         dnCqo3ExQs6Ap4f5Zm7Np979KtvZfjlpeCUm6NSGId5+WcCes6hGajg1+GmDFj6esFQl
         LU4DCvdO5rw2O4kUTRI5HRgH1b+dW3jvyL6AFlLAw/6oIxAMtnSFpwT8DNAjhMkLqGN2
         JRgvoagZLNTzmFed324qybczF4UUUhPM9SmOuyD8TrN1aQ3Xg2Y/19zY5QnaQgX3X4Ii
         Pih/horBzIbMECrDpzZ9NzZ3booAZ6ldeOhaTeQMTu14xpxE/iDUs8y3WNBF0wj9WdTB
         e4xA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797206036; x=1797810836; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=87rqYXU2Dr3FEV05gpvHLy0HyunYUFsp4ApW30G/rFQ=;
        b=oQk9Ni0D87cJR47OR1VGX6BMgh+AfjpuctXbNQpth5vxX4dHheBiED84A86/0uX1Do
         x2kwwLc1zpv0dK6pXrQsX2nUGUffgQOf73fQxVrnH63A7wg5BpRN0sci4R3JBhWk1GjN
         YpzpDPrg4SzzYfNMtYlJff24B2SrMTkOwAXA1JrqFE/Yxj1Az3Bpmeu6bwutzQa/vm59
         FClN+9ETOsiuGJCht81yyIXNOVHL0DIEhcHE65NsbcAKsaPQyXbADA8vMIMEwCJgowL0
         XU4opaHJIEI0Za/IrTbB/iDp7PDNxq+jQhqQ/YF8644GH6wtUwBO7NBDBDuxEtqdzwA8
         IYbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797206036; x=1797810836;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=87rqYXU2Dr3FEV05gpvHLy0HyunYUFsp4ApW30G/rFQ=;
        b=TQnQDzA3NVp0FAFhC2Q0boooxuCIrIa6JU9Oy9h7yVN4atog6wbpRHDWA05fFctBN2
         jqh8v8gPWalp4SlRKEj/SfK2pu/RDkpXKzaSsOgTdyrhJ2vrNj2EVpLB9GvRGUeF/KLc
         /rxUO3BYJCZOjcAOiVvoHLsBFdh10EXAKG6YmT8Ufb9qyTeuwLJF2LOl979cOzikzhTC
         IcSbGVgBUTZNlZ0Qyl/aiWEmVGcqTEjkIiRLRo/AKVUVkyvtLrpHLtVGt70khq4EQYzf
         Pmiv0dtT2UPFV3B46Lyg8lRc6moe0s9u6T5Rpf9FkWb692ymft6GD0jk7b14MzbrAoBW
         L+VA==
X-Gm-Message-State: AB4q+uEjkeMBkPqlVBTdl4Jn0KnBfHuuQ8KSeP1ij9F4Ny894+LkMfXE
	O5ELvROixmxWGVXDOeYQfM0kWPgxEYXlF/4LQ5ULqZlbZuv2IlUUb/FaEMh59LqcViYjJTiEEY5
	elujP7psjcwKwjl6zE5zZHtFMvKaRpaDZQHme
X-Gm-Gg: AZFdTZc8dFt/lTuiFyI6jNiYUxsK4SEF/3Z5kDgGVUSaFkT/dG7QPsaQ/sQIhRP4igA
	tjYLl91/rfQap/0g9kOJLJ3eX6A0k6MREWUPGw5THl5VBOmVxjySIqLMOO9lFwJIEXGyTNJEAS0
	QmJ9NA92eO3ewx9gFniD1SdkldX2msdTZ2kecFLwIKD2lv+2VGdD/VuJZBVgZNN1KbPh61HVV/o
	Jyg2InL0TmnjtbKew1bvJnV/vu8kWyanGtWskd67ioDffBeTSDh9KQLUAho7WZehQRp+HPkKI/c
	YHcAd8JtJCYPQj5lFoiFfyO9CrBiHmhC+TI4gvMAXhAVoiV7Neo4pcOjvgU5q36WOXV8o15T2rm
	OUVBrufF14fA24tGRvAkGtwbaAx76VhfdVf7emrSTrLcGO6FkECADjOWIltEiH7QCsHNWcOA458
	+em3TY3SoqpWaAZdli4d4aTDFpRGdo87sv+cassyusr5s+aWRmnSmYgjKOMXG4E6Asf4pu+hi39
	ZWp+Lro5oxhizMJFcGY082zpbOrMF058bR9Q9+QQw==
X-Received: by 2002:a05:690e:c4e:b0:67d:bcce:d615 with SMTP id
 956f58d0204a3-6805e8ee2d9mr2169498d50.10.1797206036494; Sun, 13 Dec 2026
 15:53:56 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sun, 13 Dec 2026 15:53:56 -0800
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: dormancygrace@gmail.com
In-Reply-To: <sashiko-outbox-267295@kernel.org>
References: <20261212-mt7620-dsa-rfc-draft-20261208-v4-0-a2e0513944e9@gmail.com>
 <20261212-mt7620-dsa-rfc-draft-20261208-v4-1-a2e0513944e9@gmail.com> <sashiko-outbox-267295@kernel.org>
Date: Sun, 13 Dec 2026 15:53:56 -0800
X-Gm-Features: Aa3M54q_HxVlRwVxPeycXp_5kTmYu7XZ_NyHFQThxP2lLdeyk9gVD3STkZhtWNw
Message-ID: <CAKb52UThG71yVm8Us3GFn0n8FzxUUhoQPCphEn_H84KNeYivww@mail.gmail.com>
Subject: Re: [PATCH RFC net-next v4 1/8] net: phy: add a driver for the MT7620
 embedded PHYs
To: sashiko-reviews@lists.linux.dev
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

> Can a transient MDIO error in mt7620_ephy_init_shared() permanently
> lock out all five MT7620 PHYs?

Yes, for the lifetime of the PHY package. In v4 the once flag is set
before programming starts, and subsequent calls return the cached
error.

In v5 the driver checks init_done under the package lock and sets it
only after programming and page restoration both succeed. Another
config_init call can then retry a failed sequence.

I simulated a single failure at each MDIO operation in a host test
of the driver functions for both package variants. Across 68 cases,
all five follow-up calls per case failed in v4. All 340 succeeded
with the change in v5.

https://lore.kernel.org/netdev/20261213-mt7620-dsa-rfc-draft-20261208-v5-1-=
04f79bebed10@gmail.com/

Thanks,
Gleb


On Sun, 13 Dec 2026 21:39:20 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] net: phy: mt7620_ephy_config_init() permanently latches
>   shared init failure
> --
>
> commit e8185a961cbf02ae70fd4add87d3fd53fa7de3f7
> Author: Gleb Pesin <dormancygrace@gmail.com>
>
> net: phy: add a driver for the MT7620 embedded PHYs
>
> This commit adds a PHY driver for the five integrated Fast Ethernet PHYs =
in
> MediaTek MT7620 SoCs, programming shared analog tuning registers once per
> package and per-port tuning values in config_init.
>
> > diff --git a/drivers/net/phy/mediatek/mt7620-ephy.c b/drivers/net/phy/m=
ediatek/mt7620-ephy.c
> > new file mode 100644
> > index 0000000000000..c7f6aea866402
> > --- /dev/null
> > +++ b/drivers/net/phy/mediatek/mt7620-ephy.c
>
> [ ... ]
>
> > +static int mt7620_ephy_config_init(struct phy_device *phydev)
> > +{
> > +	struct mt7620_ephy_shared *shared =3D phy_package_get_priv(phydev);
> > +	int addr =3D phydev->mdio.addr;
> > +	int ret;
> > +
> > +	if (addr >=3D ARRAY_SIZE(mt7620_ephy_local))
> > +		return -EINVAL;
> > +
> > +	/* All ports must see the result of the one shared tuning sequence. *=
/
> > +	phy_package_lock(phydev);
> > +	if (phy_package_init_once(phydev))
> > +		shared->init_err =3D mt7620_ephy_init_shared(phydev);
> > +	ret =3D shared->init_err;
> > +	phy_package_unlock(phydev);
> > +	if (ret)
> > +		return ret;
>
> [Severity: Medium]
> Can a transient MDIO error in mt7620_ephy_init_shared() permanently lock =
out
> all five MT7620 PHYs?
>
> phy_package_init_once() sets bit 0 of shared->flags irreversibly for the
> lifetime of the package.  When config_init() fails, phy_attach_direct()
> detaches the PHY without unbinding the driver, so the devm-managed packag=
e
> state stays alive with shared->init_err latched.
>
> Every subsequent mt7620_ephy_config_init() call on any of the five ports =
then
> skips mt7620_ephy_init_shared() and returns the stale error, leaving all =
five
> ports unusable until all PHY drivers are unbound and rebound.
>
> Since phy_package_lock() is already held across the check and initializat=
ion,
> tracking an init_done flag in struct mt7620_ephy_shared and setting it on=
ly
> when mt7620_ephy_init_shared() returns 0 would still serialize all ports =
while
> allowing later attempts to retry.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-mt7620-d=
sa-rfc-draft-20261208-v4-0-a2e0513944e9@gmail.com?part=3D1
