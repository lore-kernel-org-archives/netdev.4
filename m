Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797257524;
	b=UCat/wDznZLlL2lTtdatPLEh/O50oQMP9jl/wGIKZ6c54EV9mcDDBu/jo92i3Dwphysi
	 JcSvs+EV5znNoLRMXUR0zHihFUhXDqnP/ZuRHXDjYz6DG+VEkwNlVzpS+KFQLBPgrjEXq
	 CPXLBN+cMF42AQE+TM+G1U9C8gMVCoZHZWk5vaVejlzYbmqNnjjaIHGcdjyvgGQLDEz0L
	 QOcRkCW3gKhwLVd5B+aSRJv9YavVfZWmZppC3g6OmMzPiKLZUd62pw7M9jOfxHs5a+076
	 /oiFTfdjUwKRyTI6lRjOeHgBzLGN5G5CdY/Uy/+PzWrM9CL+HPx92fUA9wTycXcklDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257524;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:In-Reply-To:References:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=LMmSETfXznVW4Sd/VKKO9q2nq8o2xTclFmfXq0pFYTs=;
	b=kisRWkIt0RSKmW1sUo3n/nxJCKtyZ8oIq534G2FGQBHIyYmS2YkAVg8GWmFlPQqiYKpl
	 RiM7lNE9qR8BW7lccMOdPxt3yFY1SjgF3Hvm7qaDEzzJ1uVjJtLZhrRpRlpD5vIfroJQm
	 i5U3i8xDLoa2kYFDSSJ92+isQItSEdxnViisMzWjtfz9qhZxb9MzeMOBJsXliIjAsQLZ5
	 UBbZlbWRAlJdsOOpChmQTRbubuQLt4lXhke9QriYVUUOdFA2jq1nYICbOAd5VdVLvS7i/
	 0KdlONpn9Tle3KnroaMBRscMAZBOOXzUVraRs4OBN9Y9P8pY7cCRVlEKLXmkBHNhQhg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u+ApLo0C;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C258E606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 14:12:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C258E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u+ApLo0C
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-67db23d8892so2742502d50.2
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 06:12:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797257523; cv=none;
        d=google.com; s=arc-20260327;
        b=a7+1KosVt4t0cRBvWAwOhT07xVqKEQ7G4kf29kgiPFaHBz/TUXGYxfevbcUGD6T5Cl
         rrQVoLadveATDQKgSrchsCJ+/tdFq3c5/7fB/8c3SiS/mC4mgjA8PU38KNSIH7rAURon
         St+X3MxxlPDrbxD3DXPLVReEW/ub1aDsVYwiMyJ1/vCoDSSq9UyvMJT8Rt9mkn15j67Z
         X/ledmcgLFZFiL4I/iOhULq1hYncffXkTF9OZRpB9chxPqFqM06rwuQEnp4ccWeCHeov
         WqoodBsYWWs6KOsPEx9g3uatEp5oF1J+K1/HvXoiPqe1QF8JfJlyLaALoMctPO0upqWU
         Jdzg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=LMmSETfXznVW4Sd/VKKO9q2nq8o2xTclFmfXq0pFYTs=;
        fh=O2aa2kn6DYHvQTMPJqxnIfj0sHkVRV6FqH6lWvReX5c=;
        b=qfQgW9um3VRP2tkGurAVzA3AFrn4Pu//eVUOR2t76fmU8en9N2BYG4RpDKtG8VY9zn
         QB/LtI4rvERhjgA/EHUZdTdj9TKg7TmxsPCScvulWEr/dbBrmLcZaItszi8vaQuwYspR
         7FE8VfHvTw/zWsQK+XnodUElkZWWzaWquR/E6zbiiOoqK5nFucnq+DIrLfwbaG9w96RX
         E7YSxF/vMYZbRcthR1ZuKRKAXLH7TjKbzeUPpJ0ao7K97ydgPUBj3gpMneFNtAzmXaLV
         gEuAyX2azEdWU80RNwkMRQltK8H59ze6IAm/RqAYYPT/elOoI2TkyjMTlnHZrc+vWsXK
         0m2w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797257523; x=1797862323; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LMmSETfXznVW4Sd/VKKO9q2nq8o2xTclFmfXq0pFYTs=;
        b=u+ApLo0CGNH5esb5PVx4FrPuWFQh/+1V+XHPgGQcg4O7JhEpA/H2rMj0xX58cn53e1
         r+mi5NM8a6eWPRqu4CJbx3quhyUT2D4rk6SLoiPZvcIkVG19Epj1fk2TZS5IpchHJX96
         aYI8lEBI8DKsG3Hlphasc7U1m4W7PwCUdBRPdiE+CDCBtltJZDGFskb4zG69sPRZDamC
         CYSexwsJWaqb8PaDFbu5PKTGGgl4uaFDAZHn9knR+0zXFZ1I+gt8RGWWol4GpUrF9G0G
         HQ59DToIHLagr9tJ1jdWxilpL+StvGZ+tzVkFVLTRZXqqO6Ib1x+KF6N5Oh8XZku/aHI
         LiCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797257523; x=1797862323;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LMmSETfXznVW4Sd/VKKO9q2nq8o2xTclFmfXq0pFYTs=;
        b=UKREF5CQq9EOvTK8tVJJEg8aUUeyVTQlqzjUBAae/IGTB+eNSeG7+EqbBjISyxy4yy
         IV/yQ1kkL05lFfVKRQ6CCgISSIfkIQW18/EZPa/ssMSUWVgd8k87xyyyxO+XB+yj8yIh
         N4yfrc6WcivMArRHcwaxg8SiVvKjyj4RIx1o7K/81pU69sdekhGp62lhRl7CfuHdS0lF
         v1zkAdQHf19es98+WuJB3Q0QyzYSdIGl7QJORtGwoNHzDIJNco0rBHhJzFo5wU+gGhzI
         OOrtuQfCZmuq8KTNBKsSINynq0vD3VBiHnFtTOPTUshC14kCcPl3SFUZZjxBP3Rdtga0
         Rzqg==
X-Forwarded-Encrypted: i=1; AL+hErFZ7T5Zi8qP2EjTIYIr5Psci/mDuvJUxBL3QYw3CTUBD4VhyvyVh3igK8FxEMFZJ/h5Fs5TicE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGbli7n/paikWYSJS6zsRwIhuUZWOewNhiqQdX0lK2ii3AhW3S5
	3irBFoRXfqjsa2pxa5PW/hUINm23lajJ5Jqm4JIfis+5xfZ2syygxCkFGtQ/O1MRCbFrQhkGy4s
	wVHpL1COG+Yef2MuzDYsPyErQwCuw510=
X-Gm-Gg: AZFdTZf9aNLs3q8kMZBtI6AUGL38y2UCYt9Qb3GXN0IvTmoXqlZYSgoZ4+47eBhnWsS
	mICwb+VYMHtXUqwDMeUvMFJf8ewHijZMxpfEC5NLzVq4YVObYx95wV09IDKCRXgDf8o074GG6gf
	34Z27uiB60j9LXDoD/QvfFukCBIhJOATGMNWodllX2OpG2wduK/U8WlQrlB11XUhIFFCEJ1Giv9
	FzpqQvKYUaWT4u0PIErxRtcsT8kcsAUJpq6rDLcQs1gfGNR0SMmPILTl4md9XndGpvVlAxw9fv3
	DrF1hmdGtCar7Lz0imLV4Fr7Ysm8Ik2c9zVC5CcFTVk0GU4fODCQsGIicPPjo7RiZ8Ic1UyVonY
	WsTlLxz4mYjJOOI14QLo205YnaU1ALwGeINcchC0bZwDnQevg9msIEglgeuzvXbDzKjwi16ufNq
	dgyYhYtB5yi4oHgxE/4X3A5lJ3mqRNyIj2gO/fjW8HA+aKwTdm0euEERjN67xdi6dBZSm/BymA7
	qqcs71sWVg0+n1OSrZsEgW+j0U4quLHKe9/LR4CSg==
X-Received: by 2002:a05:690e:138d:b0:67e:64ae:90be with SMTP id
 956f58d0204a3-680644df6f1mr3546831d50.66.1797257522894; Mon, 14 Dec 2026
 06:12:02 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 14 Dec 2026 09:12:01 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 14 Dec 2026 09:09:21 -0500
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 14 Dec 2026 08:09:07 -0600
In-Reply-To: <af1e2928-07e2-4963-a326-8254076cd265@lunn.ch>
References: <20261213-mt7620-dsa-rfc-draft-20261208-v5-0-04f79bebed10@gmail.com>
 <20261213-mt7620-dsa-rfc-draft-20261208-v5-1-04f79bebed10@gmail.com> <af1e2928-07e2-4963-a326-8254076cd265@lunn.ch>
From: Gleb Pesin <dormancygrace@gmail.com>
Date: Mon, 14 Dec 2026 09:12:01 -0500
X-Gm-Features: Aa3M54okZH2H9HcFdsg_mFzDzxA616kA00NWqi-Ml_LbzfHptDRFIIvMu6h-c6s
Message-ID: <CAKb52UR1XUjj8W00o4tF8RvX=nkYpdCTL=NvT7KjHe=2CzZ9dg@mail.gmail.com>
Subject: Re: [PATCH RFC net-next v5 1/8] net: phy: add a driver for the MT7620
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

> This did not apply cleanly to net-next. As a result, none of the CI
> checks have been run.

I reproduced this on net-next 5522001ea087. Patches 1 and 2 apply,
but 3/8 needs the MT7620 frame engine support from the Ethernet RFC.
I'll submit the PHY driver separately against net-next so it can go
through CI on its own.

> Is this because of an LLM review?

Yes. I added the retry logic in v5 after Sashiko's review of v4.
I only reproduced the MDIO failure with fault injection. I haven't
seen it on hardware.

> Generally, there is a call to phy_package_init_once() here, in order
> to initialise share registers.

I'll drop the private init_done flag and use phy_package_init_once()
in probe after devm_phy_package_join(). I'll keep the per-port
settings in config_init().

Thanks,
Gleb
