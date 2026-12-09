Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796856047;
	b=GAL6pHPgJRKRtoXfDy8G0BYzJ1NM9wrfRpxnFY2F+omyRIQSgKuwgYc16mAi2pFOSfnj
	 9s1KK3fj9q/MC4gq0E3lIGJ8NFTCtk9+hoLq/crXfDBBbKU2zOlP7++bBHwcB3BCZ/h7k
	 huwl9WEd7v5lCB5T4bs5UQomomGumowkWS9bpIamD8UFRRjkI2eKERcztjqRn3Ggky7lg
	 czVmhfh7W1ps6qf3VKg3o1MxN6vQZ2GwHQd96ze2b9WgXnlRiXpVfDC7t5laMsRQjTDqa
	 1TCI/7NGF/daFVQPgawWa9b+/CQ6Mfb8jw5vBQqEu9HTHD79Xg68BvwWBlEWt4U99oQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796856047;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8FAD9tuR81LNzaXh5HBmgrtFZS5uVAircg8pn3OLO7w=;
	b=Vd/8RWMKNS9cJIOZ6aCt5l4NH9vxH1+aeCu1l08tZxffuPXDZhE6Xt0kvfvd4HpBK649
	 7Zxlff/+K39e0gh2lAjp9VhYqfqDuIzxpDHKryQKl5bJHyqUsdpjzKtP2ulVg7bz66j1l
	 98IHsSIe6oC2B5Hl30V4hrLxYVttPloI4shgvw5zFc1oJ0CTJfmBf5TnZwLTEQyJL77G5
	 ks1qdaK7GxtYmSKR5Jw6yQWWfaguxn0ss8sT/P/H3RHgwjTVDX5LJb13XYgS416N0XKuf
	 hAqtJfcIEiUNjlAWcWbHCuBdMHgQ0HURw4Ogxbp8OAKRjKm9ePIANu4DiLX2jEIdkYg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v+E7xpV3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45C74606A31A
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 22:40:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45C74606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v+E7xpV3
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so869208a91.1
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 14:40:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796856046; cv=none;
        d=google.com; s=arc-20260327;
        b=WtMNxZhXcQTd/DhFNTc1PIGsb4KpP9+3s16ip3oy9sYkq2xLO0QmBGAOPwM0WJ7tac
         B041PqM1O0Eh7IlKMRKdVt7Wki7+bagDjCKFqtGDiY0FFCLpBn55Wz8UFvn/2RIVsmdc
         oBysegUG8FFnx4QR8jkpbGcDGJqrDUlkhYmtET55h3rra274SVsgDqYQtU1YaoQKP4lR
         KDbruGgFvsAWrjUKyPVKqvq/DYU2Jyd/a1KUQCBAplzjQ2dEkUu1Fr0bWjkvapp/ptCw
         /s7U3q20tFS/v8Hb+/xfQbZsB0C9UvBi/V7eiiO0kV8Ms+rihNKka6pw5Yd1hx3m2OgB
         uzzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8FAD9tuR81LNzaXh5HBmgrtFZS5uVAircg8pn3OLO7w=;
        fh=VNfJUOlhLNl7B4IlwdOMnWw7Ra3+NTLUYN5c0MpqJIc=;
        b=FH8RiMKwEE+hkDY8bfgsUOwN6gFyg0spdo/6BxG+SRltOoOeuF3V8Zn/aWokXdlSvr
         jQ8qERcyEoTPL1xkv9vaCS93hCRg7tlSVS0p2lc+nJueNuAfLdtDlRLRA5WRKT+k2vA7
         lQWn/Sdsrx34RdELoBBDeWjs8hbF8Dl6at59wFO2weuA2qOVBYeg93BROM47h95vQ8jT
         PD5NP0a4kGyxTSfc7PBhijhKbJAqDMdAr3xfPuPO0dNpa6qlf7wexDtbDOEMUFvoA/+o
         Lhq+quxWWg3+AuZPgE+XrGnxQwPBRwfUUoRvrQGJ2ett2J0kGqUYBw2ZPFuL5LHvBYMv
         qaOA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796856046; x=1797460846; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8FAD9tuR81LNzaXh5HBmgrtFZS5uVAircg8pn3OLO7w=;
        b=v+E7xpV3K2aob2qfRcFLBl70rZzOGJ8uIJiIIiPjPHGBPcM5AdMx6LhlmEINz6dILS
         4KoYY3LxBG+/4+ub5nhbwtTH+mfRHunGx3W5K+UvUN79OhIXssFY7EvXJyBG9zoQ38fM
         8+J3lpz+tpFZpIrcIfndULLBpGWAXypX9VM7kiSecld6sfOClYXyp5OkqkAbB9XKm5q+
         7G/QzT7BblFhq94bohzg9A4RTlf9pd+0+vbLa7bK0oLg2DIG93BRuPKl7zYr1xbVZpmG
         oteJBVnvAtSMQnnRZny7/IsntC9IpRiZ/3UcEVN5pE4l+Yr++nt1YZM04LCf541gETUT
         8fJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796856046; x=1797460846;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8FAD9tuR81LNzaXh5HBmgrtFZS5uVAircg8pn3OLO7w=;
        b=vRT+6wyFn1ov2IRKpsAPL25VJqbhWbWpspX7ftHloILvG7lcdlTN1wnJXXEcneWNhf
         AqlDDVD67VMN5WOnva6r4av3DfWVebhxSCeut7n1mWeRMFeeXY3z2DK1s+C/RYYak9aN
         X13eLD1vRZobePF7mK/qXjs3vDoo0+XzIFAZXVGndsZ6rgu+IgOHeZsgs2YWOm7l57do
         LLlcHF7+9R+7byxA8hG5/j7W6DYCilVSMwt9eYseObCbpQroSR5CVkEoqN5jyZzpjsab
         t8bD2+DLQLi+6CPqvIrau6YKzfce5zlmv2EPd9x5bER+02wAevyhBKLIVsryAyjooHgY
         zPxA==
X-Forwarded-Encrypted: i=1; AL+hErG9ihZzkdSJaGfiMAF8NtT4OKWxFrO44Zq9pSIdmGSFqO5CYc9QDwaEtk5SEY0evtJS6DJZcF0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGqYTnG5KIXvu5Ou5yetoJGuCvL2unLa06RzuQybeUxWzBll1c1
	f7RT6/X5Wz0+vKXpNm5VqkNOrD4NHW3VHgkrmYovnVXN4iYn2MyfOvzDAI4WG3tvrNddJqnEjQF
	5QVcxax4upd12oEjbFQfyIS6acjPqrg==
X-Gm-Gg: AZFdTZdwtw8Bf8DPo8Fa+IclOMV0uWbQCKoSUYELoxHc1cWWkX0XthB2NQ/ja/xzkY9
	UuOZSOeHSa+LxQwEEnXsZIrcmcM4Xg4ZnP/ibbwPCILWGA+ChsYy2u++Tk9b0Xj40a/Ipofrejq
	t0U9kB2MASZfeCXFJUCif+3E+q1jHPTNkldj9ceUpgUx0KzmJ4QV1NHoc70jGyc46tNffxADcNu
	MwWgZH/+/GeFdGIIqrSK19qgoPaNlVWjh+E5LiUQtTpN1+9TJ9RUnqxJkqfU6YvNJkGBRZFbbxN
	JArAUTNR08sF/tYD4HBEFFMsKZs+lbniWqpfZrqyg4fpin9+P5wSnH7AjBqFrbscp4Lpitod3SI
	J2/ycY3pIqLkR3EdHYkGagbwUt9nklRMxQlnj
X-Received: by 2002:a17:90a:c2c6:b0:3b4:625:3d2f with SMTP id
 98e67ed59e1d1-3b86f4f2d80mr4252585a91.55.1796856046583; Wed, 09 Dec 2026
 14:40:46 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261112-m52xq-nfc-netdev-v3-0-725a61ce4148@gmail.com>
 <20261112-m52xq-nfc-netdev-v3-2-725a61ce4148@gmail.com> <5b31dcc8-8fc4-40ad-8c09-aad8d77965f0@ixit.cz>
 <CAARotke1QDxr1XAHZhDBtq8nSqXzrbZk8pmdyy7ceK9ObBHNWw@mail.gmail.com> <CAARotkfmv3=4BtFCmXS+gDxv11ikFJUo3y-gE3Tviu7GzEa6Rg@mail.gmail.com>
In-Reply-To: <CAARotkfmv3=4BtFCmXS+gDxv11ikFJUo3y-gE3Tviu7GzEa6Rg@mail.gmail.com>
From: Asdlerto Korry <korryasdlerto@gmail.com>
Date: Thu, 10 Dec 2026 00:40:35 +0200
X-Gm-Features: Aa3M54q5TbWEoWBS07GSET5azLvgQKPQk6p0017GDOVAZTdlhZTsfoTKcotGUYw
Message-ID: <CAARotkf1HFaoLn18tYOQsqGz+t4cKZqQyV0UryNA9eokRkcDPQ@mail.gmail.com>
Subject: Re: [PATCH net-next v3 2/2] nfc: s3fwrn5: i2c: Enable the pvdd supply
To: David Heidelberg <david@ixit.cz>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, oe-linux-nfc@lists.linux.dev, netdev@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi David,

I went with your suggestion after all: v4 documents all the supply pins
and the driver enables them as optional supplies.

v4: https://lore.kernel.org/all/20261210-m52xq-nfc-netdev-v4-0-b757b24adcca=
@gmail.com/

Thanks,
Asdlerto



On Thu, Dec 3, 2026 at 5:14=E2=80=AFPM Asdlerto Korry <korryasdlerto@gmail.=
com> wrote:
>
> Hi David,
>
> a gentle ping on this one. Is keeping only the optional pvdd-supply for n=
ow
> acceptable to you, or would you like me to change something in a v4?
>
> Thanks,
> Asdlerto
>
> On Sat, Nov 14, 2026 at 9:03=E2=80=AFPM Asdlerto Korry <korryasdlerto@gma=
il.com> wrote:
> >
> > Hi David,
> >
> > thanks for looking into this and for the schematics pointer.
> >
> > I don't have schematics for the Galaxy M52 5G, so I can only go by the
> > vendor kernel's device tree. Its NFC node describes a single switchable
> > supply: PVDD, a GPIO-controlled fixed regulator that the vendor driver
> > turns on before enabling the chip. None of VBAT, AVDD, DVDD, PLLVDD or
> > TVDD are referenced or controlled there, so on this board they are
> > presumably fed from always-on rails that the OS never touches.
> >
> > With only pvdd-supply wired up, the chip probes and reads tags fine on
> > the M52.
> >
> > I'd rather not add bindings for supplies I can't verify on real
> > hardware and that no board would use yet. If a board turns up where
> > e.g. AVDD/DVDD are switchable, they could be added then as further
> > optional supplies next to pvdd-supply.
> >
> > Does that sound OK to you?
> >
> > Thanks,
> > Asdlerto
