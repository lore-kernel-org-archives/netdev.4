Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796222724;
	b=OpGVwVm/A+zIkNvS1PRNZp6e52i6hw6wDmHBcSSz7lvclNeUPp6SEXDmKaXm2Gj6drWs
	 JP3+rIz1C9M2OwxZ5hgOjsyRQofcZjJSfDcFEaYLJx/O5uqEFW60D4T3a4m1SU7bBERv6
	 26I8Y1SekgANCQkK6czxcVEX8Ui14OxP9hu6+d1ko4HGjfuOm0nxYM6jjTF9JW+Rc/4oq
	 6yKmxuDlhrboIJI1LRRtH9yzb1uag2+ZDh3KvLeiPo2Upt2+IlFIK2EpFkWgfSqJPU+ic
	 B8N4EaIT2UiJfdZr4+h9JFCpvS96OZbpKAUcj3yxijqSxzO7782RF3Cw8eFAEehH6pQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222724;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4LDXwa01e2wQfeX+qvgn8R/Tx1KLVCcR/ajOGQtNfyo=;
	b=fp1tg34uQ9gh464pj+r1J3vdKFjN/1zh+J/j8ktnHIJfVehFWnVCkcN4arSc+vARZRQi
	 Qixd/ylJyYDK93vq6iLsJcyc5/gDgKu80X3QfruvDSsEIZi2VQwzPyl8mRgez7I2oHUQx
	 e/pc6dJMBMNtums57Lj9J4EuvtQsXFmQBzZoAVFYwRz9RKdMrkMLzP6NnWojBRqHrPP+H
	 uJqBOHGVjpeyMLErwBZP590ADqu26BQiSJGZ1Lry3rbPCMv/WzFI89E63GTu2PZ+OwmnR
	 IF1QqfmO5l5mCHYcdolWfojKzmF7gMlK6YWol0G7QyxgAT8X7eRyyvavZn82VIY0T0w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qd2Sttb+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02AA5606A323
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 14:45:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02AA5606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qd2Sttb+
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c5118deebcfso1980586866b.1
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 06:45:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796222722; cv=none;
        d=google.com; s=arc-20260327;
        b=O71DS2T02y5SRHbf9x9BZBwEttejLV6yBTg97isnnLmAe4+JlObIpzVbBc1S6KvqQ0
         s8bTsD40n1Nf5DJ1uY1M5tQrGIonBPWwRnwurtlC6TLauSJn7TvsnsuQS0RPo5XOKAvM
         Mi3fAKaZS38qkMp+dXwFR5JrJNr9Rlv7X+ZFkjD3VcF4CGQ5LvBiRm4rktffqtDs8rx/
         bNBnMFJxmFG0ZyHbfpwweVIyUnzrokdua6KCEpOWu1Qvz5cJ91sv6KNRVA1Ibf53I/16
         LM0nNeSPgaE3UVFc7NnwQ8C9eucppjjN4TKM4U3Atl/pHkwR/8zcYp+YvPL0Tbb4w45K
         YU/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4LDXwa01e2wQfeX+qvgn8R/Tx1KLVCcR/ajOGQtNfyo=;
        fh=oeZI2lEIMJuSSM/0ZYNy2E1HMbRmtm9X3QbMN7DKfqM=;
        b=kWr4FJTXnDpoUpVSxLdPHvr1FXxYnedua/h0EWjASqMP5VjoNtMa+r1Lzf9nj0wdsX
         8g0vLn9fBLquxM8hNVpfQymvSgJOV6ON/Cd7pMKnEZz/oZGEu5K7XPpwOCp1PKwfJMEV
         TdnxnS2j4ELodXGGxGMZk0GS+eifunEKCyvXKl/vw0S7sqnooSRDM6GaEmdrXKgZvK8C
         OaVn7KZycpelr0TN8+FH5jjEJsiT/7p38KTKfW6cVySRzXXhhfQMMg8+yWHbBO/eghAv
         YmKyQWeiNK9kPgz63FnxUClypStCiexTD+6YsJPTzfRPfsa050fTVkuYUoPtCQHZXAN0
         Yn2w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796222722; x=1796827522; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4LDXwa01e2wQfeX+qvgn8R/Tx1KLVCcR/ajOGQtNfyo=;
        b=qd2Sttb+IiA0eT8Vo+YfXE0tDYlAKhpzysBlhRsP+HLS83dftvX3J163UJLdZ6Vx5q
         gvuR65xK7Y7HQA0kPk/oiqLVk2oVOMGQRXk6JWolrq1SmqHU5Hwdu1oogK/gDuUWbxV5
         XSUaRoqbDphpAAkGxJC3INUW9TcRlXDyTkOr3ItAkE2qDTdgoGDniR5MS0BUJS7WuWv2
         Luc0IUiGVtkgHCSYtJZean0czybK51nH3nGJbI9eNZPPrbDR8OJOSvPyA83LCJB0wfMB
         gamRuV5auf114ioaCGbC5ZVQpjXaG6f+Qs18WBwTT6moFpWd2fh6XUZgysFV/CU76Ge6
         028A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796222722; x=1796827522;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4LDXwa01e2wQfeX+qvgn8R/Tx1KLVCcR/ajOGQtNfyo=;
        b=2BPRXqf2o/+0yIJweWvg//Sgdv7NKv/d3cv+FhnpOnWwSWQ3bIflBIRFpMYL9eZ/0E
         VD49vtB+DmrjbaDrENOwceHL5Qxp8Z6HUF9XWJ0QCy+qJRBlk2BWDho33z0w43tQpu2p
         T1zkTEDTG0ju5b0BCTyuKlSvvp3WGtbsiKmVAhyKqaoVshHPAEUGBx3mYC/PR+f9ZzQf
         wXexIMmee9nlSfm/ndaDiDr4Z6xG3PS5aYcdvWksGJ0ug90VGT3gGnWflfwLd6YbQdSd
         wbJGYcvmMiH/4vXk0RrtPQoOtHnltZlPjyUyErVJkw7YYXZBK28NesxJCrqIjgK/8T+S
         KOGQ==
X-Forwarded-Encrypted: i=1; AL+hErHZ6JKnjmpUEXIIXYFfElF3Tp6NiQNB+AT23RDUqZ66QQdyQ8dmcYFk6viy1dlvI64wXhNdq2Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z8yJf3yEvRuDCawgVX4FKyAjuP+k9CZrPKOGbHsVMY2RUsZtrKt
	TF6/nLuEsISQ+5R2WP8ntGmGZ2WLWpst78HF5kByP5ewaHN06J6zz8Yhg2oQ5KMCMlGq9mfgKhE
	nYOmQguycHq3fnJSETUHx5FNSxtbqjN8=
X-Gm-Gg: AZFdTZdpM6dKVdNwN6LWsFLeiTrLgDRLpGKDyKhNwP3CL2Zz1cyqnv5ji9HJFoVHD4T
	ZhoNnrSiRvsb3IGam3KGY+SR80ul3nAsouJm/0WhFqjFqiZGKvykazn8xX3sz0IGTDHUW35AsbL
	ciNCD90wbapyCf4dxygBHQl5LF5malrOHDvZ6osmbzkxvqljUGCsUinWfEtyN2ZlDM4etsoa1o6
	TDKvkCcpwT6wI3pWVPFNNAYm4XnSFM+qNGA0PP/k0gIQaERqwQ9oFcfSdCnOenGv+uuzOpQBQBu
	vdKnq2X5LS1UWRb4Vke556jGrnWny0sjmpEVMPtlNbVDZbymtZMDV4bYavN0c1kL0PDILyAcf/5
	ti/MWyc13GcxdM6fIN1OApihtROW+/F0qXS1ctQ==
X-Received: by 2002:a17:906:81da:b0:c51:1d9a:323c with SMTP id
 a640c23a62f3a-c513a88b0d1mr2627973266b.15.1796222722017; Wed, 02 Dec 2026
 06:45:22 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127063708.3074433-1-a.shimko.dev@gmail.com>
 <20261127063708.3074433-3-a.shimko.dev@gmail.com> <20261202-vagabond-metal-hyena-8a2bfd@quoll>
In-Reply-To: <20261202-vagabond-metal-hyena-8a2bfd@quoll>
From: Artem Shimko <a.shimko.dev@gmail.com>
Date: Wed, 2 Dec 2026 17:45:09 +0300
X-Gm-Features: Aa3M54o_ewgoC_avJGMnXc_ErQELb3oFJxxkc4XCGMte6lecyKQB0BzC0lkbrWw
Message-ID: <CAOPX747Csn-J_pBnDVQCNfxymw0_6DRMC+9-e4QrQuqmCJWgQA@mail.gmail.com>
Subject: Re: [PATCH net-next v7 2/3] dt-bindings: net: dptel,dap8211r: add LED nodes
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk, 
	davem@davemloft.net, edumazet@google.com, kuba@kernel.org, pabeni@redhat.com, 
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	maxime.chevallier@bootlin.com, pavel@ucw.cz, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-leds@vger.kernel.org, 
	netdev@vger.kernel.org, andrew+netdev@lunn.ch
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Krzysztof,

On Wed, Dec 2, 2026 at 5:12=E2=80=AFPM Krzysztof Kozlowski <krzk@kernel.org=
> wrote:
>
> On Fri, Nov 27, 2026 at 09:37:04AM +0300, Artem Shimko wrote:
> > Document the optional "leds" node supported by the DAP8211R PHY.
> >
> > The PHY exposes three configurable LED outputs, each of which can be
> > assigned a color, a function and a default trigger.
> >
> > Signed-off-by: Artem Shimko <a.shimko.dev@gmail.com>
> > ---
> >  .../bindings/net/dptel,dap8211r.yaml          | 41 +++++++++++++++++++
> >  1 file changed, 41 insertions(+)
> >
> > diff --git a/Documentation/devicetree/bindings/net/dptel,dap8211r.yaml =
b/Documentation/devicetree/bindings/net/dptel,dap8211r.yaml
> > index 4cd0f9730d95..84efee27400e 100644
> > --- a/Documentation/devicetree/bindings/net/dptel,dap8211r.yaml
> > +++ b/Documentation/devicetree/bindings/net/dptel,dap8211r.yaml
> > @@ -20,6 +20,7 @@ description: |
> >      - IEEE 802.3az-2010 Energy Efficient Ethernet
> >      - IEEE 1588 SyncE support
> >      - Internal packet generator and checker for link diagnostics
> > +    - Three configurable LEDs (link, speed, duplex, TX/RX activity)
> >
> >  allOf:
> >    - $ref: ethernet-phy.yaml#
> > @@ -45,10 +46,31 @@ properties:
> >      maximum: 2250
> >      default: 1950
> >
> > +  leds:
> > +    type: object
> > +
> > +    properties:
> > +      '#address-cells':
> > +        const: 1
> > +      '#size-cells':
> > +        const: 0
> > +
> > +    patternProperties:
> > +      '^led@[0-2]$':
> > +        type: object
>
> missing additionalProperties/unevaluatedProperties false
>
> missing $ref to led common schema
>
>
> > +        properties:
> > +          reg:
> > +            items:
>
> Drop items.

Thank you for your review, i'll fix all the above in v8.

--
Best regards,
artem
