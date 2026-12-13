Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797206049;
	b=kPluTxA1f8xswNt/uHW+/0YnoaAn4x10LAu+xTu3XhjhDbP5qirkquyJbJ9OrIoN8hYH
	 j46TnTg4VaNVmwE1mxdYGh+LW1UmXbww1wxS0KrB1sRDkJ183Dilb5qGZkFKfIfeVjV7A
	 plRzzWnfKwnaGvUnKDIxc5zRBECEbrRNaJg5di0UBzZltcdgS4fFexCJLFrEP4c4ZuZHW
	 4usPwMk98VS7GE7orMSbmqwoHESSydKkcQMJQOGWjWvcMAJNy/YPGukNG5vsIF73E6WCJ
	 eCCxHMjEAgMFf9dqunGMTVjGeRubwdS92SUQ3g6YXYD2KgZ3uch5/Wu69HuwHd5KMOg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797206049;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:
	 In-Reply-To:References:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=LE9DaV4ZwIStTjqWykDso4fqOgGqgvIRQqyohUw9Ask=;
	b=Rp+4IlCBV29DGVC31HrTpGZX56yKrIP2KPTQyGnErDRer63aR8KWxpRo90ituPMBOsx9
	 jKsY0HsgJYGZjuSVTnz0uW5Y0RCVoP6ogtDo5kKFtsNsujRhNMpbxc0d5mixDuIwmwMPc
	 eACMVyM1CABlU69zLKPA/hVTM4mJWEydwrt0SXxhJZKqRpoTQjrWYU6XEQ5tNqAC8vXqK
	 wWLiKUSM2H7hbIuOSSy6EHGWV/bs0ljEZ2FUC7pL1HwmNMhhX/ncdhon+EB5m/uScU8Gp
	 +eFw24CnyF62fBqiVTyMoq8eV2WA3jEwRX4Gba6FIY2f/8qxBQBacTBKZZlAN/fvfbQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Me6+o6Dh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FE9D606A338
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 23:54:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FE9D606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Me6+o6Dh
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-679a2b5fe87so2324304d50.3
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 15:54:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797206048; cv=none;
        d=google.com; s=arc-20260327;
        b=lIxUg88J9PD214uamYa55iZQt4xHI5s/xGYdtyo8QpXzaOtZYiBm6TelDG1JLDnZ3q
         MKnL59ItGgC+5GS7d1wHN0Y5QEuFO8U8n4KxXTk0atqLGOVq+sAcwZ5qkR2fLkXEIH7C
         J1hIkXEHDLtqF8vaPBuxBrwfGpZG9GC84mKPw6qAMvOIeiVGsK4UTASeL6As+6t5Qy43
         JuhoDHs+5euj5qlaePdGKVCixdjg4kABGZJ6NRTYhAix2KjNm8PAVk0NxsSkSMiCnFQJ
         f/35B/tXd2G2Bf3zL9IT8PLBdRRs+t9zysO3pvfgUqMy1Cvc6shqZPWQxJQTR2jaF7DY
         loVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:references
         :in-reply-to:from:mime-version:dkim-signature;
        bh=LE9DaV4ZwIStTjqWykDso4fqOgGqgvIRQqyohUw9Ask=;
        fh=MdFYD5YuG1iaRgxvL37aWntcQDxBJ7QWngs0hTTG3uc=;
        b=oh0qcbP4zLyz3eA1UdvcLnO0E1W8+NEV+VlORmOTmigE9s0N9MdSuweTMfhDaH1Uek
         PF8pO8IpFlMeUOsULK9MkegyCejZ37tgtKKb6hOOTR0TqQ2qNHGuyTB7qKQIjM72I/Y5
         6H9VdeHZIs8hAnoGL7daV+AvdRNbO+p/v3aFtafvSiNLY86zj/AoE96Xk8cQRJnSV7o1
         mdpkRrFeGrnM0Q/xPUcSSXr9G0j3wTv8MMOlQ+iBJns72cAiEmepiQiKqLd953CTUDqD
         5VAxzMw7vcqwWTukP60fF/lzoqx1S3aSBO1iYy0WwoBmNeF1GxGlz/DhMQZgotqZ4j65
         +dTw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797206048; x=1797810848; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LE9DaV4ZwIStTjqWykDso4fqOgGqgvIRQqyohUw9Ask=;
        b=Me6+o6Dhkf9S+Q71MIwRfwyo7rVr3znQzuj7c/Cvycp/ySX+EeOv6pTgNobrrU1YvK
         +IRHxFy2r4U36AjXcLhYG7vVGm1FiPcnXizt/EVEMraoD5u500bGGGK6SsuPsKG5gokG
         G8/Ea1047/xJxzdPrwskeCMWREIffJaVK9KcwBJCGRBX5R9gZ6wj43JXkRD3qDDZJdsK
         1itECmEGeFf+cpCG8HuSSqhMSW9KIbn06w3SjRXkq188GvpR16TZLGERfwsApU+YM1mm
         rKDdq+H4tm7Mnvp2X8xxDFAALi9qV9b4VCucHJbpNgif8CIOuyUwOs52HNz/ZsWWyBt1
         ZStg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797206048; x=1797810848;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LE9DaV4ZwIStTjqWykDso4fqOgGqgvIRQqyohUw9Ask=;
        b=2qXyRLDkmY0mhIdPqkV9gye9haaJdCPFIqJnfqXmZTZc6iiBHNtmPBIbxMK+SnsKEq
         eHcyCqTx9TenUcH1MsusFO754/YA+X9F1pOMOvC8PLZKYDmgOkbAsGwhBAHGzN8CNAcQ
         I2WM90wU3g3TAU5y3t4qk+owVSTbTzf1kVz9hXl3HnVKMAbiRoPsvx3m1+RySZl8G8lp
         GaKnNeFbs3zN/2aEaQXkjSY2ysZTgWxXsxbzB23FKAyVQ5qz02DjKCJgkU3CSqcm9zy0
         h8Eu0UkEMM3VLvyeftuQFMOwT2kbf5DnNVEuMqKScgEb4CQwgvKGHUZ5+yGujH3Utdcj
         gDfA==
X-Gm-Message-State: AB4q+uHDE1XKONsK5pYVc4wukrU4gkFiQrTPDJmMwP0UEtWrGwHo/+WB
	SFucEmr42qoZCrajgtZrS4uNrMNILShBfRFe1pg1cg8rNTOGaDOU5n1XEo334R37B7ZwxJ8Euth
	P05R9y1Gb8lfvlfhyT/oX60MhlzxSpy0=
X-Gm-Gg: AZFdTZcyLfYDqWZ+HctKs8TRJLR9ju2BzDc9vX6VAgpVL0bP6wIemTH+efA7+vh4zlk
	8LAYb2voXP5DkksVITpJfSw0+6I4a0RxU0De3xdkUL1r7PEN/84Eg6JHpuWtL4cy3iw92ohx05I
	MFBBt8FnFIM2734k3PB8al6J+y5L2KagArFQ3ogrMyaiW19UImJJ+ikaonpnWYB/XtCHCnAcWVz
	gJUGgViyZnl26kNuDvSNmwG7ywsEJw3X68oBs2t/f+0QXQ/Lb1ck+2EYvEFUa8rRlAdQ+6N/MNp
	vEkiOTs5gkLjfQOmXr1i0yK3nSm+bUT4IHOA6+6r6HxJvLDLfxYK3Pd2LRMmduje4IrSZu/8zYc
	8Q46UaHR+MbVLOf7UtVA9THpsoGHlJG2TZ5efhqNknzvp6RU2qxiGheQa5cE+6kP83rrzRByzOF
	9QW7qJP3KofRlG/Hsf5T9EZthckUM0wjl0be7jr63vbr1FAORhryCmlE7GN4XtoJy1o8p75GQZ5
	+bSTHDTPuGl/ZIWtrwausXGrTZYFr6IelfxQ430cg==
X-Received: by 2002:a05:690e:c43:b0:67d:eb6d:7429 with SMTP id
 956f58d0204a3-680644c84cdmr1447032d50.100.1797206048482; Sun, 13 Dec 2026
 15:54:08 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sun, 13 Dec 2026 18:54:08 -0500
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
In-Reply-To: <sashiko-outbox-267298@kernel.org>
References: <20261212-mt7620-dsa-rfc-draft-20261208-v4-0-a2e0513944e9@gmail.com>
 <20261212-mt7620-dsa-rfc-draft-20261208-v4-4-a2e0513944e9@gmail.com> <sashiko-outbox-267298@kernel.org>
Date: Sun, 13 Dec 2026 18:54:08 -0500
X-Gm-Features: Aa3M54pvK4vBURPfveA8l3699ZwjA3V00sKBgCIhQREZ6j4McaTLkiidqtIYODQ
Message-ID: <CAKb52URVSPn1K3h6XWeDhU0_HpHi8V8TJQO15xmFkgVUsf2PBA@mail.gmail.com>
Subject: Re: [PATCH RFC net-next v4 4/8] dt-bindings: net: dsa:
 mediatek,mt7530: add the MT7620 switch
To: sashiko-reviews@lists.linux.dev
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

> Should resets in the mediatek,mt7620-switch branch use an items list
> with per-entry descriptions for the esw and ephy reset lines instead
> of only minItems: 2?

Yes. In v5 the items list describes the switch reset first and the
embedded PHY reset second. I also corrected the reset description,
reordered the required properties and disallowed reset-gpios,
#gpio-cells and #interrupt-cells for this compatible.

dt_binding_check and validation of the WE826-T2 DTB passed. The
validator rejected all nine malformed variants, including a single
reset, reversed reset names and each of the three properties above.

https://lore.kernel.org/netdev/20261213-mt7620-dsa-rfc-draft-20261208-v5-4-=
04f79bebed10@gmail.com/

Thanks,
Gleb


On Sun, 13 Dec 2026 21:39:22 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Low] dt-bindings: net: dsa: non-canonical property ordering for
>   MT7620 switch
> - [Low] dt-bindings: net: dsa: missing per-entry descriptions and stale
>   ethsys resets
> - [Low] dt-bindings: net: dsa: MT7620 schema leaves cells and
>   reset-gpios allowed
> --
>
> commit 630e2eeb28424066e2865005e99c6f716b2983a0
> Author: Gleb Pesin <dormancygrace@gmail.com>
>
> dt-bindings: net: dsa: mediatek,mt7530: add the MT7620 switch
>
> This commit adds the mediatek,mt7620-switch compatible to the MT7530 DT
> binding schema, along with its mediatek,sysc property, dual esw/ephy
> resets, and an allOf conditional constraining MT7620 nodes.
>
> > diff --git a/Documentation/devicetree/bindings/net/dsa/mediatek,mt7530.=
yaml b/Documentation/devicetree/bindings/net/dsa/mediatek,mt7530.yaml
> > index 80cda7ec5cb63..41cfa3fa87a8c 100644
> > --- a/Documentation/devicetree/bindings/net/dsa/mediatek,mt7530.yaml
> > +++ b/Documentation/devicetree/bindings/net/dsa/mediatek,mt7530.yaml
>
> [ ... ]
>
> > @@ -164,14 +168,25 @@ properties:
> >        reset line is used.
> >      maxItems: 1
> >
> > +  mediatek,sysc:
> > +    $ref: /schemas/types.yaml#/definitions/phandle
> > +    description:
> > +      MT7620 system controller containing the integrated PHY and Ether=
net
> > +      pin configuration registers.
> > +
> >    reset-names:
> > -    const: mcm
> > +    oneOf:
> > +      - const: mcm
> > +      - items:
> > +          - const: esw
> > +          - const: ephy
> >
> >    resets:
> >      description:
> >        Phandle pointing to the system reset controller with line index =
for the
> >        ethsys.
> > -    maxItems: 1
> > +    minItems: 1
> > +    maxItems: 2
>
> [ ... ]
>
> > @@ -273,6 +288,35 @@ $defs:
> >
> >  allOf:
> >    - $ref: dsa.yaml#/$defs/ethernet-ports
> > +  - if:
> > +      properties:
> > +        compatible:
> > +          const: mediatek,mt7620-switch
> > +    then:
> > +      $ref: "#/$defs/builtin-dsa-port"
> > +      properties:
> > +        resets:
> > +          minItems: 2
> > +        reset-names:
> > +          items:
> > +            - const: esw
> > +            - const: ephy
>
> [Severity: Low]
> Should resets in the mediatek,mt7620-switch branch use an items list with
> per-entry descriptions for the esw and ephy reset lines instead of only
> minItems: 2?  Under DT binding conventions, a fixed set of entries is
> documented with per-entry descriptions rather than a bare count.
>
> Also, the top-level resets description still refers to a single ethsys
> reset line, which does not match MT7620 where the two resets come from
> ralink,mt7620-sysc and there is no ethsys block.
>
> > +        interrupt-controller: false
> > +        gpio-controller: false
> > +        mediatek,mcm: false
>
> [Severity: Low]
> Can #interrupt-cells, #gpio-cells, and reset-gpios also be set to false
> here?  All three are defined in top-level properties, so
> unevaluatedProperties: false still accepts them on mediatek,mt7620-switch=
.
>
> This node cannot act as an interrupt or GPIO controller, and because it
> forbids mediatek,mcm it bypasses the separate mediatek,mcm rule that
> otherwise disallows reset-gpios.
>
> > +      required:
> > +        - mdio
> > +        - mediatek,sysc
> > +        - resets
> > +        - reset-names
> > +        - interrupts
>
> [Severity: Low]
> Could this required list follow canonical DT property order, placing
> interrupts first before resets, reset-names, mediatek,sysc, and mdio?
>
> In the top-level properties block above, mediatek,sysc is also inserted
> between reset-gpios and reset-names, splitting the reset properties inste=
ad
> of sitting next to mediatek,mcm in alphabetical order.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-mt7620-d=
sa-rfc-draft-20261208-v4-0-a2e0513944e9@gmail.com?part=3D4
