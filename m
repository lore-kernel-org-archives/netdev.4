Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796759219;
	b=elvF3XdMsr7nlk6ZmR9omQt4+3gSiKkLqeHo4fM7y7BxHmGezvfuY69WPr3s+AcmdFHH
	 KuHc7EXreIYGfn3Io0v8Jx6XsLc4Kb6q1EjHYk6R2lPgOGoprnRRnYtgXkFjlwUsDHhdx
	 eCcmePyiU2jF1jM2X4ET3Z84mgnULqCGPUbhadtK6ISX3dRyN8zbmPrA2BT0GGwuXPvO1
	 OA1EIQDZB9WoSXFnheo214BmEeXbFH8WKuwYEKMLCWIGR811fmQVAKf1jv119bG8xFzZl
	 y1Hp4Utwrwgj2KS/rKKDy1X6z1raQh9J7upaf4LVDNYAMKA1oZLdPHx6pJhaHrNFbPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796759219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:
	 In-Reply-To:References:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=Gln42LV6UFfiMn5F9PPoPxdL9ykz9AyIavTgho4t5oc=;
	b=Sgj92bLpLs5bQDU7KTwJ3D304pZ12CRXTHioKDqq8Cam7k4vKguWf8YsvhoAiwbWYkUV
	 P/0z6oN1YzBDn9TTImS+o9jP+Hg1UTJeHCLbm1tGG1LZzHbpZ+HkO1CTBb9qTh709N/sw
	 0OboOVgLg3qW8pUgzdOFQFH+es3lPaHHX7D/lSh7uv2+b1bxi87PDarOwjtI4hYG//Dg4
	 8EbBBvVp7YAj/5QllZLj87qmZo1dP5wP1XIXZRSTU71Cnf47z/9QrE8ZKh8kMuwjsmuFw
	 kzwx7Enr33Y2k8/5GzhWMKimqddZrElZ1lSEyxdJbTvjDXsBlb1p2XHG8F0YqXBJ/7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lRWsb4Oy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14327606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 19:46:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14327606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lRWsb4Oy
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b595601695so2587637b3.3
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 11:46:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796759218; cv=none;
        d=google.com; s=arc-20260327;
        b=PnKCwt0EVorwxFMgoDDwUslNbp5iQkkr6+wmDu8YeqLJkSGPnbq9EvyhobHQIB3fhN
         B1z3GNRk9uLfuEc+9JhoXhUaOshQIUq9rojfJJQ30JsijfcSBG76cIaWdZMWGfPiXlgG
         y31elgji34IxqfY3LYvKaDJH2Oa4p7KdMGwR6gtIs4H21us+s6pEMrTNxRa4ENTXDeV1
         eFAEIVIwcnNXRRmgk0RjyUKaRDvef0FP8K43Q0XaV5OAcwLsWPszxTKC6mHgXVw/7DEr
         G+aZOwTI6ZYoc7UUhBisGRaSm9chgiZsEVQ3VzV/Wiif7D5Kbl0ajg85+1HsWY7lny5e
         EaUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=Gln42LV6UFfiMn5F9PPoPxdL9ykz9AyIavTgho4t5oc=;
        fh=ubAlBQlFdvmXWErmeWz/ihxdmT5WqAocpm8gmsbrRzQ=;
        b=CQQfzRtCNWrnyoGxBkwFGy9k624ShCwh9Z7Cs4DF+K0vOhfUX+rHZdx1jSja9MTSEI
         I/vLpDAyMZbnRSCkPhIrA4KXMO9QAs2IZIQtoBm+nq+vh/zQrIK1ytF7bttXv0spmv7N
         K/pXR5Yu4NIknlXmQ+UWlz8Fx4jeQnKSYoC1JelY48WrZ78lcOSkWwk92FKUmUJh1dBy
         eFkjP4u00NTgIyz665ock5oiy4XcLGN9mZj6z3lMXNYN54QX6rCG840i4yeqGH0OJKzb
         e9L7jxJY4d/Kc611VsEiaF+/Ub95GLzJKIL6thhBKwe2LWN2GvMd3MERitkdbjkNsvEG
         Iakg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796759218; x=1797364018; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Gln42LV6UFfiMn5F9PPoPxdL9ykz9AyIavTgho4t5oc=;
        b=lRWsb4Oyd/HmSGigQf4KT7q+9XDZtk+hiKCxdU6F/+HmyMPdRu67vmgYi7oEXkClz2
         TaDFyPoeZHdhkZut5g96dxPk/omycbedYTYKNndY73XU+Wa6OmrlSE4crJ9MdrY/2Bg8
         +edhmx52nI1INT8AtTqr9hcDFz3ls5ldDQxrwKkH+P2E4odqW7FOmK9HGP8IENLIX2Y4
         DHWcj4E3ZFibMw7GZ5BG8hq/VHu/f9viCVCUVPZWx2B8WFXvwJ12XjG1KOqS8gjYKdfg
         3G75fF6aM7/xp++R9Xx3j3CfhllGau5nGefg1JBR/vQKUAYvg3w2XXmdLWz9RfpN/6kv
         hc3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796759218; x=1797364018;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Gln42LV6UFfiMn5F9PPoPxdL9ykz9AyIavTgho4t5oc=;
        b=nA7O+nDkk4FP3g58qMKui6hAooG9OElkNnarYMEggrjkJMXVFBRErgrUDeAglD2oiw
         S047x8X4O1afFYTejG7XpU12tV1fL0D3Ym3OF5vaIVsj/s1qKtkR7w2OlZjiy3CC1Ri9
         i8XxthA337TZJ3HydVHjoCmIRq7RBi5Bu+/YO0mjYDwwvT2neylFe+V6hxL1N6Z6YLc9
         zRfVuOBhOQxwkCx3MkDcT/I0zuNGdfmbEy7TUaGzelRUOtj20Of1UY52S1EY2dCaCetM
         bJGMozmL7wv0iEd0kYpPLkKGAvdkgpeYYrmAuKKY1udtBSIxXxRWj1CompLYg6YUi3lf
         xZSg==
X-Gm-Message-State: AB4q+uEGbMg5UZDjzuMLbsf5GaowfK1xBmSalvtV1YE9nyPRXLFSU+qB
	m2y3NzI1Y2Bant+eX2kf7FTHA/5OsI5hsnhiw+gnQuLnBCa0RuqfP8zOWyAfnO1P06LKKxksofi
	AvEjhoFhEbevrEtFsco7/xm8UZF/kLhs=
X-Gm-Gg: AZFdTZfTYTnDaqj/h4P3Ok1Da31QbBSGnl+JIgOhHfUt/99GWzSKw+hA62untqXJYoC
	KA7M+AwWHPeMHIztQGrsHGQvgMwjqkAR27xAQqDky0pZB5o2eRcjpzJa5A6RlYaZ61tr/2se0iC
	cXKFpeTHCWuKsQyQZc1yp4WBvoeh+gv3iTl6pju3eRwFloeg+MPiKooEa6zppk3dRKeXXqUBC6O
	14z5qAxs/+iAJlE+9EZLnfmMlUcL9Q6e5JVhQKfbFqiJlW5kqsKvbJEFGHtO97HPGNIz1EL4gcw
	9sFLNAy2l8xriIBOXt2W9iVP1AkOrIki9fmgNmF51a3CQh3BBXp1S6m17mYfJ07rUiehZOxr2oc
	zMQdaodfDp60ady5cg+s3mc6XfWAH0SWDc/XW7kldHRHXaaIxXI7Sl/U1blfvzUcR7NTX/GLs/U
	KT0tzJenuywDO0lMwCdKTgqU8Ko6lb2jCHMkSlViFMhUorL04s0NSsRkbVJxeNG0E41hwMqJ5jX
	LBc9wiLUqPDbV5Tcwv3N8bcy2r85x27FBUwIgiaRw==
X-Received: by 2002:a05:690e:43c3:b0:67d:f3eb:9e80 with SMTP id
 956f58d0204a3-6802db2bdc3mr25212d50.61.1796759217631; Tue, 08 Dec 2026
 11:46:57 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 8 Dec 2026 11:46:57 -0800
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261208-ankle-evacuate-9c03c9379d2b@spud>
References: <20261208-mt7620-ethernet-rfc-20261208-v1-0-44b4251d6e6d@gmail.com>
 <20261208-mt7620-ethernet-rfc-20261208-v1-1-44b4251d6e6d@gmail.com> <20261208-ankle-evacuate-9c03c9379d2b@spud>
From: Gleb Pesin <dormancygrace@gmail.com>
Date: Tue, 8 Dec 2026 11:46:57 -0800
X-Gm-Features: Aa3M54rXTZ4x39eZdnc3I-n9RgwerwdRf9O3mGSb1mriM7CFplr8M8jvKeL5yXM
Message-ID: <CAKb52UTgQhgqJ1zNHT4=oib-rX_rxsT2-pBNfRS4WJ-WLxx5Uw@mail.gmail.com>
Subject: Re: [PATCH RFC net-next 1/3] dt-bindings: net: mediatek,net: add the
 MT7620 frame engine
To: Conor Dooley <conor@kernel.org>
Cc: netdev@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Lorenzo Bianconi <lorenzo@kernel.org>, Felix Fietkau <nbd@nbd.name>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Russell King <linux@armlinux.org.uk>, 
	devicetree@vger.kernel.org, Ho Jie Feng <hjf3108@gmail.com>, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"

Hi Conor,

Thanks for the review. I'll use maxItems: 1 for the MT7620 reset-names
constraint in v2. The common list already requires "fe" in that position.

Gleb


On Tue, 08 Dec 2026 19:00:13 +0000, Conor Dooley <conor@kernel.org> wrote:
> On Tue, Dec 08, 2026 at 03:46:07PM +0000, Gleb Pesin via B4 Relay wrote:
> > From: Gleb Pesin <dormancygrace@gmail.com>
> >
> > The MT7620A/N frame engine has a single internal MAC in front of the
> > integrated switch, one FE clock, one FE reset and one interrupt. It has
> > no ethsys syscon, and its MDIO bus belongs to the switch.
> >
> > Add the compatible and describe these resources. The single clock and
> > the single reset are allowed for MT7620 only. The constraints for the
> > other compatibles are unchanged, and they still require
> > mediatek,ethsys.
> >
> > Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
> > ---
> >  .../devicetree/bindings/net/mediatek,net.yaml      | 49 ++++++++++++++++++++--
> >  1 file changed, 46 insertions(+), 3 deletions(-)
> >
> > diff --git a/Documentation/devicetree/bindings/net/mediatek,net.yaml b/Documentation/devicetree/bindings/net/mediatek,net.yaml
> > index 6bbd83c6aaf7..ef8e98f3e914 100644
> > --- a/Documentation/devicetree/bindings/net/mediatek,net.yaml
> > +++ b/Documentation/devicetree/bindings/net/mediatek,net.yaml
> > @@ -19,6 +19,7 @@ properties:
> >      enum:
> >        - mediatek,mt2701-eth
> >        - mediatek,mt7623-eth
> > +      - mediatek,mt7620-eth
> >        - mediatek,mt7621-eth
> >        - mediatek,mt7622-eth
> >        - mediatek,mt7629-eth
> > @@ -31,11 +32,11 @@ properties:
> >      maxItems: 1
> >
> >    clocks:
> > -    minItems: 2
> > +    minItems: 1
> >      maxItems: 24
> >
> >    clock-names:
> > -    minItems: 2
> > +    minItems: 1
> >      maxItems: 24
> >
> >    interrupts:
> > @@ -58,9 +59,11 @@ properties:
> >      maxItems: 1
> >
> >    resets:
> > +    minItems: 1
> >      maxItems: 3
> >
> >    reset-names:
> > +    minItems: 1
> >      items:
> >        - const: fe
> >        - const: gmac
> > @@ -137,6 +140,47 @@ properties:
> >
> >  allOf:
> >    - $ref: ethernet-controller.yaml#
> > +  - if:
> > +      properties:
> > +        compatible:
> > +          const: mediatek,mt7620-eth
> > +    then:
> > +      properties:
> > +        clocks:
> > +          maxItems: 1
> > +        clock-names:
> > +          items:
> > +            - const: fe
> > +        resets:
> > +          maxItems: 1
>
>
> > +        reset-names:
> > +          items:
> > +            - const: fe
>
> Instead just set maxItems: 1 here, since the first entry is "fe".
> Looks okay otherwise.
>
> pw-bot: changes-requested
>
> Thanks,
> Conor.
>
> > +        interrupts:
> > +          maxItems: 1
> > +        mediatek,ethsys: false
> > +        mediatek,wed: false
> > +        mediatek,wed-pcie: false
> > +        mdio-bus: false
> > +        sram: false
> > +        mac@1: false
> > +        mac@2: false
> > +      required:
> > +        - resets
> > +        - reset-names
> > +        - mac@0
> > +    else:
> > +      properties:
> > +        clocks:
> > +          minItems: 2
> > +        clock-names:
> > +          minItems: 2
> > +        resets:
> > +          minItems: 3
> > +        reset-names:
> > +          minItems: 3
> > +      required:
> > +        - mediatek,ethsys
> >    - if:
> >        properties:
> >          compatible:
> > @@ -473,7 +517,6 @@ required:
> >    - interrupts
> >    - clocks
> >    - clock-names
> > -  - mediatek,ethsys
> >
> >  unevaluatedProperties: false
> >
> >
> > --
> > 2.53.0
> >
> >
