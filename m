Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796672280;
	b=fCB13LGT7bJ+563nBuheygpgRWVFMk0OyKOVwzRUD9wa4epd2/N1bauFGhlyzGEDDfk1
	 zBsXresum4nCqbkCy8Zm+vENoDNnaQquHv5MqRNRPs93w/kmsZy7zE0vCBE99w+oMAVKV
	 oz5aF2koRC/vPJsMgiiyiiOm9SNYEGS02YCo9tmtWqxs8Q+eUqejVlBqLOddaYBvvYkod
	 v9UYS13TVEa0+TKoXUL7oIDUAqc8NjIuUwoY9DDGlmpuTh/7CPf6/AiCncfbewLN1ztXo
	 EIMeelguhZs7LuOPWWLR8LIG7SA8qVGDQQnhVc4OCoCL7Svni5RylFaXPikaDFRT4ng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672280;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=bTt7ZbFw6HLrOeTDnGPY6Qhk/zY2Wvu0k/RJpBq3HyA=;
	b=MVDJLKHKI/H2E1zUmKC5zLFX5bmKhecBLhoQtxUJZpVFytGi75aMOMwhBcjiZXRbaxaa
	 FJ0D+2vTSkCDzNPgua53JC9aAkrtj7CZgFlD4OalX5nDNvmJjxOcWm3U5a9VRPaELGEus
	 6UzH0I4svnURkBH7gDtEbGAe9AP0lN45XFCKePS5vtvtH9zpGw+QHgt7J325NpZp9bg3D
	 U7JrFgE9NdYGRS076Ertio3hHL/9Bwq9PqmepFQSr37ylYqu32oCkVALRA6iGqZitKLcz
	 7ipQKVSccKcnynK1p9wsI5Nzid/yJYqjHXY4RvYFsh6GPappgM0LLawld2wUI+1x/Sw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f81KBC35;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B42D606A32F
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 19:37:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B42D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f81KBC35
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3afe9073bc3so29885381fa.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 11:37:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796672278; cv=none;
        d=google.com; s=arc-20260327;
        b=q/CKgYwqqsGgxT6bJ4cD8DeiGwzRGCgBkhd5BRQk8GpapKFdBO2KVAQlOI2xNLX3vH
         pNYMwyFD6eagzSiEP3lmWY4ZrSrpp/WTRIaI/9oivgvmPtuDgw/lJTF0TzbtE0KdhaG6
         di/MXA9tC0KLl2Kv4EY5wiPHgBadqph3VTwFLuE0Gkc+k+hA+H6ar6oECPfjpzRdmz6Z
         92uFBfQuTlcZ6vWEbuQTXELwIRs1CDlu48BZZypoJQr24cMZdYy1C33Y12GfZHJS2b7/
         JXqF+tSPpalPwDmOAX6gQFFIxBy7zPHEcuFlWMv7NMsvvlj53dXK1+3zGLaXTHfhgR6Y
         wrCg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bTt7ZbFw6HLrOeTDnGPY6Qhk/zY2Wvu0k/RJpBq3HyA=;
        fh=c7/2uDAzZZpNbdl6My2LQRM2RqcjwQMaNEgevEH661Y=;
        b=ASDkjF4DIFcgWq3uhfhfgIVSr4A8ubebF3jrDl7uj9gTHFn+CG9OjGdyLDjQLFFP04
         DU1DcnmuXlnWlwsw6wSFW2eUcedkzy7bQt6DqbLVbxXUSmNUrkoBOUBoOO8/N6KRT6HR
         O4/w9oa28M8FBpav8t6i6NlpcDIi2jFJ0GFrXFg/Z44pbdutK0ZjSqYPM8biPpQLXUy4
         GEWiE9qPcvpEjjjIKYhC/8+OCGHqRL5VZRuShU1vCUOw9NlJME3+QdAGR7QYAP25tS2p
         AX4HBCuYhT/t2rePDWvaDKvRr4sGfa0XBr0g7FvxpyPzXA8wxLzrjWXaNLGU458KDRVH
         xqkQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796672278; x=1797277078; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bTt7ZbFw6HLrOeTDnGPY6Qhk/zY2Wvu0k/RJpBq3HyA=;
        b=f81KBC35849FPVIvp8j9TtjbY+QE9Dw0DmMfhRbi9AKupUvQad34AvXsEO9YYPzFd+
         j5qYqyRsCETz1cIaAU/VSJEdnwmEpwathcxThgTD8BfwOtbR66Eq7uS0djGaF6R7oxJu
         z9/PPg4PXt4mTXczixBpm9Q+Nixfrhpzt5w0vobN19o5XsEiMMTwxKo/ye+/bCeQoPn+
         tp9W4Ue++BBz6vF/NFPyU/3h/JJWvG0kFXyRpciWxbv7HetGAi2nVVBQmlxB0mhu1j0t
         kKQQDEu+dFKCtdl773F1CwD5L/LqEdqZ6knadFOpsbt6mJHP1c1RALcG10UY0rrwH8cw
         +mqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796672278; x=1797277078;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bTt7ZbFw6HLrOeTDnGPY6Qhk/zY2Wvu0k/RJpBq3HyA=;
        b=pHfl5lT/jLz58D1pGZc5y1YHU33DsqeVckibyN+MtlUwrpNC1NV/jTTzu2zHLrClh6
         8Nf11xFbAhy0a5iTXQG9F2Vj3BWNR+nnldrrK1ESjyT6VfI9zniV9Otxq+eYONOyvQT3
         ggg89H+SU9QnjN0Dj6hZTGGevQeTXKwMLHqgg6Sw2XlQi7QSaRkfqwHAbrn9v8YXbMil
         yUsf9jw0pr4VW8PL3OIHKSIFRGt81T2U6FE4NAOKrdD+VsfXQa5CuhJO0alj3uhonG5j
         TFwIXnjWgex1P08gqzwdamS/jhMM9crw/Bz3eEKxw7DSSFR90ZoNRea0SVgNtmLGNTzO
         OfqA==
X-Forwarded-Encrypted: i=1; AL+hErGPwIBv0ZdNKSqnVLkpOH3TxRsPb3XqOhJgPG9CPDs2oSak14ObY/EtQTHuyzmSNZYFUUy/Z30=@vger.kernel.org
X-Gm-Message-State: AB4q+uF2Lk0uiXoZGLG43irLTLoU+6rWte8TRYgsOPbHl2xKE//CW09y
	1ayNDOQ3h3N5W2CHLFiiTT0Rj8e25ofmLo4BvIMVhJ3Pnniolsx4qr486Odt08ihkjpq3cF2Htd
	I7hb0eqKumoXVvxoTT3DTD4ACUNt+2Ww=
X-Gm-Gg: AZFdTZfk3W4crXjwfjH3blav4m3zYwc+IQi41Vqv+VgDWdLtfVq7VmwLepPcFMYeuTh
	SX0bJIXb0gdRKb+8hg8bxBq52Ux38vSYyPGw0fUw5W9iE0pc7lfBlQ83NUWhrCJMwXI3QcuQ4Qf
	sUSiO+gc8GFdiKvyu7rkwo6td19abqJL4WBpZkuFOmaMHwjgIdJoPgEwb46F3+Pit5xoXEL2mW0
	RrIAhI8NIVCPLsBJyE92448P6dFy9YvqGWTqUJgkLp323izgiNthOP/fBYTSEopC7F1fre6R2X1
	gPr1gCSUcJn7z2Lw64Lu2O7X50RK+dJW3ZGpxChPwp+cwkIGl6kUjVlRlqmkvfHVaHP93HTNYjw
	aA3gFPGTHrni9JCRR73bRCE4ch+SZdNTZhdXbpuwASUJcXrYruefecsTd4oHe466TvvH35pvXFe
	6CRuzKM9Woiih26+aTjdRKtsbVmw==
X-Received: by 2002:a05:6512:a86:b0:5c3:35fd:125e with SMTP id
 2adb3069b0e04-5c3861aa30fmr2529771e87.65.1796672277978; Mon, 07 Dec 2026
 11:37:57 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1790693249.git.stefano.r@variscite.com> <9a0f70dc168278a484bb336835bf2e419a9d089d.1790693249.git.stefano.r@variscite.com>
In-Reply-To: <9a0f70dc168278a484bb336835bf2e419a9d089d.1790693249.git.stefano.r@variscite.com>
From: Fabio Estevam <festevam@gmail.com>
Date: Mon, 7 Dec 2026 16:37:46 -0300
X-Gm-Features: Aa3M54q2buQNnGKrMBlpWjhKORxAwk96ChiiYUqeUPeceK4yMDRS2-oCjf3-9G4
Message-ID: <CAOMZO5CEC2x=6wTFNnzE+iD0Ok3pTx_gr_n814vBdppWdD-Mqg@mail.gmail.com>
Subject: Re: [PATCH v4 05/13] dt-bindings: net: micrel: Fix RMII clock select
 property type
To: Stefano Radaelli <stefano.radaelli21@gmail.com>
Cc: Frank Li <Frank.Li@nxp.com>, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, imx@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, pierluigi.p@variscite.com, 
	Stefano Radaelli <stefano.r@variscite.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Heiner Kallweit <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>, 
	Shawn Guo <shawnguo@kernel.org>, Joseph Guo <qijian.guo@nxp.com>, 
	Josua Mayer <josua@solid-run.com>, Ernest Van Hoecke <ernest.vanhoecke@toradex.com>, 
	Mehmet Fide <mehmet.fide@screeningeagle.com>, 
	Francesco Dolcini <francesco.dolcini@toradex.com>, 
	Markus Niebel <Markus.Niebel@ew.tq-group.com>, Hugo Villeneuve <hvilleneuve@dimonoff.com>, 
	Stefan Eichenberger <eichest@gmail.com>, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Stefano,

On Tue, Sep 29, 2026 at 12:17=E2=80=AFPM Stefano Radaelli
<stefano.radaelli21@gmail.com> wrote:
>
> From: Stefano Radaelli <stefano.r@variscite.com>
>
> The binding describes micrel,rmii-reference-clock-select-25-mhz as a
> boolean. dt-schema requires properties ending in -mhz to contain an
> unsigned integer value. A bare property therefore produces a
> property-units.yaml type warning.
>
> Describe 25 MHz selection as <1> and keep the property restricted to
> KSZ8021, KSZ8031, KSZ8081 and KSZ8091 PHYs, which have the RMII
> reference clock select bit. The driver checks only for the property
> presence, so this does not change runtime behavior.
>
> Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>

In linux-next 20261207, I still get:

arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto.dtb: ethernet-phy@1
(ethernet-phy-ieee802.3-c22):
micrel,rmii-reference-clock-select-25-mhz: True is not of type 'array'
from schema $id: http://devicetree.org/schemas/property-units.yaml
arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto.dtb: ethernet-phy@3
(ethernet-phy-ieee802.3-c22):
micrel,rmii-reference-clock-select-25-mhz: True is not of type 'array'
from schema $id: http://devicetree.org/schemas/property-units.yaml
arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dtb:
ethernet-phy@1 (ethernet-phy-ieee802.3-c22):
micrel,rmii-reference-clock-select-25-mhz: True is not of type 'array'
from schema $id: http://devicetree.org/schemas/property-units.yaml
arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dtb:
ethernet-phy@3 (ethernet-phy-ieee802.3-c22):
micrel,rmii-reference-clock-select-25-mhz: True is not of type 'array'
from schema $id: http://devicetree.org/schemas/property-units.yaml

Could you please take a look?
