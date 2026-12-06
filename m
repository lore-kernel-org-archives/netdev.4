Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.160.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796541798;
	b=IUJeA6UFA6Uy/Xb24iovociZKmPvXeqzfecPLYCM+hNxxHvdOLtvPSvvKEnzo3olc7qI
	 I47LDguA7lRWDPOrHizZIFi98T5BXRqKrWeC50XDKezUUd/tJAm497bliR36ZTs/i+Yp2
	 O7Z5u2J4zzDrEuOkLj+nduZVY6bbBiqIv4F8hz4X7R2pMXUrD4/SCtNWMe2ns+lM5ZWzu
	 9xBnQCOQuaX/gFWMK+AXrZEOGKH1vcgWZQZ/EGtG3SQiL6EC7Sm/J/BYQnfWue/Dlsyui
	 OOXTefKZKysEPecDgJZYn1Suq26PhMcOdC1MPirlJUanllIE16dRZNijz3QPn1teJTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796541798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=oyh3V8K6vfZ2zEndFqWfNMWC4BbOqmfxTfj0X49zMGo=;
	b=jWEU0C58g43gHBBqDj4Z/smlMo7DReRjuFPwB8tLipYZxPeatLQnmKyADCfUZfRboyYq
	 MbN9QNAibkuiN3/xv7aMe4+0c3OQZL0Y1MVhIAscHzj7FaPumZijUQzJ/TqaaMBPOEvBD
	 43RlrDdNmrsxKk8bam8MpK0llBC7v35h76VPm8qs2ho96pHSqaN3+0S77/KmEPhnv++rX
	 2MesrBACrwaRbldM8obtpEOaqnDwjFCuebk+QrCCU/gvALTkn2O2aOrz/krZTphsl8nic
	 Ku+6vNy4DXZ2Hzo5+8hiHhG1UPQkllTi9c4KcyKcJxYEGguJrXO89JOFhycH9SDESyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HDk9K0a8;
	arc=fail smtp.remote-ip=209.85.160.47
Received: from mail-oa1-f47.google.com (mail-oa1-f47.google.com [209.85.160.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F486606A322
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 07:23:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F486606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HDk9K0a8
Received: by mail-oa1-f47.google.com with SMTP id 586e51a60fabf-48e2d5a69c4so1167991fac.3
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 23:23:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796541797; cv=none;
        d=google.com; s=arc-20260327;
        b=F+X8IY97m++lfMkpIZ0BDFg9BjPXjIzmWsHeBlQR27KY14KAM5NyS+e+kR598VTNGH
         oyv2l5beLs5mxnqmGR075hkdJ0XDOYWfS/XSb8Btpurae1LyHc1x6pZUZgLei0spYeE5
         +JwWUCZvnQ7CynalHgNcq9Efb74bZvjfPMeyEu18kKsu/2MhlSRFrAAYoc69UT1QBsqs
         ivT8kQD5PHOMbdbYQq4g8fNomjJM77fe7OUuW7pgDGI3qMiqOug5R+84FFhXNQOBOKHC
         AqEpgMDlgRPCy3ovAk62ZrkHUk8wjEsqEyhoAkS2/A2YBzpnyT2wlgSZFkrlS4nYpzgi
         gJag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=oyh3V8K6vfZ2zEndFqWfNMWC4BbOqmfxTfj0X49zMGo=;
        fh=fqqN+cVDZhp9l5okM8bmCJCUymgkYfwRDmazHo7Ebvw=;
        b=QwWkUfqYKyM12pb/rOgB+bdvXXT0bLU/dFggrZZS2OX6TBzrdcVsatdGN9mHcWIJ5T
         gr00TB/xxl/fC9RBbFitjCDuig+Zp3dVxU9ccrJz3pHqMdrLyuiOTljh7eleYFHTL7OV
         fB/VUZAJ0fZryZ4Wc1X+57kOeqr2p5eZzzYH9q9ZrNKW4hVh26Hd/n+s/A8IS20MUalP
         wzWtJdfkV4lB7iHpZbP08Vs201gwr1PgnFJB+StPg0oMsiNfLdATFoUIFWFFCYHBV/ae
         ECmUwPj0mLgHZ/ZcvAXItOIRMrAbYfDI1SEKu7zIvqNl/1k11D5SVI8hSCcqksq7v/F5
         Bfmg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796541797; x=1797146597; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oyh3V8K6vfZ2zEndFqWfNMWC4BbOqmfxTfj0X49zMGo=;
        b=HDk9K0a8QbKuY18N56pcud2wyWXIBHChmEhzOcnuKCD7carRgRMmbimkQsERA+g3po
         0WeYASoCzM3OQiwiT2ulCR+jv4TCbbEoAqpBgc+EZj27syf476+l2VY5AyYro87fOrBT
         TOxNpaOVlro6hkVYDsXoTxwFLN7PZ43+ZaH0KKVKJK1JB5UcDSbh1mHAtc1ObsONtLen
         ksaXU1KoZGH9qy6CoISzIQirW/b6z8Uv+aQMNNsOhRkG4ztB1yw3zDrLTqs7fLtuv2JE
         gTnFS0mxzoE7Rpqf1lO3wKtnSAPTG9wCfyLouLY0RHNPNoSaSxUV4COVSmWYqzG0psBG
         2u3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796541797; x=1797146597;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oyh3V8K6vfZ2zEndFqWfNMWC4BbOqmfxTfj0X49zMGo=;
        b=sc9GOqi5yP+M98Y7rTkLe80Uzcep4H7BfuqPIDJLr5O2lM6GdcfUmFAAUQPbNmQQfX
         FKAJBvGWDE8k0WEQ1zO04bHPkqAi6qql3TURJ4v2qoY7aetDTjVPFsZfdfxRTu/FEAj+
         XTy13L1gjMl8pWpyYwwzxjwvqHH8xuR9RiZvm6rFrJnNdtq0VjAtM+vqxCVT6GgcJIDU
         lWTp5SFugFNPwh/vm0ehQN0CiwS55fQY3e4V8J+/UQqvBKvle1Lga/aKm9cfwEdelbih
         NuA7KQN2MYV/5pfxT5KWR5Dd7zdIxamGpbMxGZboeh3+VJf/f9wu7JSNLL9IicwFTg2M
         64/Q==
X-Gm-Message-State: APuU4Z8wfEzGdeXxTJ7f90twbu+m2y85NMB+pghg893moWjowa+xTL6o
	ZK5cNILyNMk+NT7FXBP7d+8QhwYBvQdHWjQG47UwC9JNfuMTmqciP2Uvgfs49JYO1Rbf1QPs4X+
	S0fUcEDoLm83i1/ScCsi+USLBmkVXVBc=
X-Gm-Gg: AZFdTZe0M9v24XXjN6mplzmZ5/LMUTnS8Pf0aSuZlp17iHOWxOKCLTWzwVKT6TGM+/K
	mYmrHaFj90B+vZBhogRvS+8+m90LQlpc61mim3b9XQodxxSI0tCI8UDYmqNkyZZrKgdtQd998fV
	cPS3LxR+Vlpfm7R92KQYb+vBDu9TTK44/I2RyWyqO80jcY5NZuXPoqUg5B7q2YOZ4yI39IGP5O9
	yuA1KcWj4Lg7j1IQHGDhNyX1dC812fLtc7R8QnSwj3vjToXfswV31a74wGUkiYwT4d+Jvp0HUiM
	BXDnyHsyLZS2njkiX2Wk/Ci6D5cmV5ZDXxOjF1y+ZVNfQB8s+8DzKUJw1nRY+TjFTjVZ1fdRlPG
	x7UZUR6JFG5ws5QMCLTqrTeFyMLTp/IJZxYwIwMSRNafNaob1HTWL5+xwmbYlzwuqmPpUOj2C5w
	GQX52kXZBMzOoLOabQQPs8cFuT88ZscyE=
X-Received: by 2002:a05:6871:54d:b0:491:a2d5:ab31 with SMTP id
 586e51a60fabf-4e3d4e69112mr6233969fac.12.1796541797081; Sat, 05 Dec 2026
 23:23:17 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204143652.386911-1-wafgo01@gmail.com> <20261204143652.386911-2-wafgo01@gmail.com>
In-Reply-To: <20261204143652.386911-2-wafgo01@gmail.com>
From: Jie Feng <hjf3108@gmail.com>
Date: Sun, 6 Dec 2026 15:22:41 +0800
X-Gm-Features: Aa3M54qfB2PDcEfG9OMQd4l5KDhjsFohIkjy43ggTjK-EeoWGI7bhf1GtUDuPHk
Message-ID: <CABOQOSVZ+NbE62q_3SNxzp1yXk5CH=ODVBk9JmzWukv0WKp0qA@mail.gmail.com>
Subject: Re: [RFC PATCH net-next 1/2] dt-bindings: net: Add Broadcom BCMBCA SYSTEMPORT
To: Wadim Mueller <wafgo01@gmail.com>
Cc: netdev@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Florian Fainelli <florian.fainelli@broadcom.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	William Zhang <william.zhang@broadcom.com>, Anand Gore <anand.gore@broadcom.com>, 
	Kursad Oney <kursad.oney@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Russell King <linux@armlinux.org.uk>, bcm-kernel-feedback-list@broadcom.com, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, 6 Dec 2026 at 15:17, Wadim Mueller <wafgo01@gmail.com> wrote:
>
> Add binding for the SYSTEMPORT Ethernet controller in BCM47622 family
> SoCs. It uses the same UniMAC as brcm,systemport but the DMA engine is
> different, so it is not compatible.
>
> Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
> ---
>  .../net/brcm,bcm47622-systemport.yaml         | 57 +++++++++++++++++++
>  1 file changed, 57 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml
>
> diff --git a/Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml b/Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml
> new file mode 100644
> index 000000000..0fcb6d086
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml
> @@ -0,0 +1,57 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/net/brcm,bcm47622-systemport.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Broadcom BCMBCA SYSTEMPORT Ethernet controller
> +
> +maintainers:
> +  - Wadim Mueller <wafgo01@gmail.com>
> +
> +description:
> +  SYSTEMPORT Ethernet controller in BCM47622 family SoCs (e.g. BCM6755).
> +  Not compatible with brcm,systemport, the DMA engine is different.
> +
> +allOf:
> +  - $ref: ethernet-controller.yaml#
> +
> +properties:
> +  compatible:
> +    const: brcm,bcm47622-systemport
> +
> +  reg:
> +    maxItems: 1
> +
> +  interrupts:
> +    items:
> +      - description: RX
> +      - description: TX completion
The block does have more interrupts like the WoL interrupt. Based on
vendor sources:
SYSPORT0: INTRL2_0..4 on SPI 96-100, PHY/WoL line on SPI 101
SYSPORT1: SPI 102-107

Could be added later when more functionality is added
> +
> +  interrupt-names:
> +    items:
> +      - const: rx
> +      - const: tx
> +
> +required:
> +  - compatible
> +  - reg
> +  - interrupts
> +  - interrupt-names
> +  - phy-mode
> +
> +unevaluatedProperties: false
> +
> +examples:
> +  - |
> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
> +
> +    ethernet@80400000 {
> +        compatible = "brcm,bcm47622-systemport";
> +        reg = <0x80400000 0x10000>;
> +        interrupts = <GIC_SPI 96 IRQ_TYPE_LEVEL_HIGH>,
> +                     <GIC_SPI 97 IRQ_TYPE_LEVEL_HIGH>;
> +        interrupt-names = "rx", "tx";
> +        phy-handle = <&phy8>;
> +        phy-mode = "internal";
> +    };
> --
> 2.56.1
>
>
