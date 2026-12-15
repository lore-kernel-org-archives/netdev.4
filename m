Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797340192;
	b=3a3hAGhj14VyFWqR+fiuLBtTkpMkUhVllkZZfjeIxw1O4M6nzQBPpLbF7E+Wj4vE3tEF
	 cen8AHFAgWG5lTAxL50CPkZKWZV5bHFfPyug3DLwlcW5lZTCnVs+Kahv/nBGX3eC7XWcs
	 4m2RW+6Izi7Ic3sQWOROZlwbU1aI0FlOddtDzmBQUZl49wmnhd1stb6/KJMSnsFCORtYu
	 DXKbuAZ2Q8eatvSZ1czcKhpk9KPX4L/KZpKLUHDNwSvzwNZOEJAsJrZ8Xm5Lle86USH5D
	 zM9mCvLWaH+HPeeGFUFHVSgL/a7wXb6Onvp1FSY6evXUZ8czE8jl0MtCKVGdQqsIEaw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340192;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=OQxk7Uqsg7fA/zDdXS+CDuoVykF4qnKpTiQl+eyOOqk=;
	b=lKw+NPp4AfRVU+YkZuE5XuLUqQ3A7Fxpr4pWLkAZiztxkHM/WjhM9bjKu9xOEcvBD2of
	 oE2T2lMjYQyiZf3gudzPyqrfw9cXpLWIPylU9YqTM2z2TRK+xkj6x4fpWfP9TCU7alJzl
	 3Ywg0uqZTXKyJUedYSQl/FOVoHtk8W6QNweYOE615fLKmV+iIQAaLSMwk8VfjaLf8BWnL
	 J7x3dHO9JeHkGkwVLTIOPSchdgNLa/Q9rdeOsW90aD2dG0GZ7KEFQOuypbFcLE33W+CLA
	 gl3dHCAU8tI9nAtnnUIPok5BeiUAumD9jMXg5nR4Mj/JrvziNzgc0MmUDorabi7wdkw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q3ICJrQM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.50
Received: from mail-oa1-f50.google.com (mail-oa1-f50.google.com [209.85.160.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21EC6606A33C
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 13:09:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21EC6606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q3ICJrQM
Received: by mail-oa1-f50.google.com with SMTP id 586e51a60fabf-490d838b425so396624fac.3
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 05:09:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797340191; cv=none;
        d=google.com; s=arc-20260327;
        b=phWt2TdkcSJ+AByN7LOtcuQ/I2GVi4THrdqtl6OPk2gVo0bKrNFqrzidYGPQjfC4bg
         X7SI5FAHO21J0sVvwR62N07VtldJIDDXf56//WvBm1QmOfystjvICpw0QGXZ9lEBuE51
         00BukYH6Q5v8h9MOnUTdWPVSaBiOCmgkElACWTsgNczBaDm2eX+ZsjE/eQAaVmqsEuH8
         GLLBb/yA6+o2GKSEhFV9rYD4XdVJrepZotvlcGnK4/GcE0mGSEHU1NddFcN4O5IVU8Ix
         SUI6KhmbRtA6ymsPOq/S9Q33pVbsrvkTpnbdWlusCW16WkkACI9UDvMTYkgSPF7FoGxm
         jrnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=OQxk7Uqsg7fA/zDdXS+CDuoVykF4qnKpTiQl+eyOOqk=;
        fh=33sUE2ACLF265mXHXA8dRd9TQyeHpiA/JZCDNa0peqo=;
        b=GQEAp9+f0X6WppaVBfCS8l63ya+qPGNLXFderOe/ZQCLFk/oJ8htqueIi+b18fyFyJ
         NihIJnhjUniTsZYGZUZVl48Z6mrd8pkFGKFyi+0hb/wRvxXcd3h8qixOXM19QeQJ27oQ
         xX3d9DW1B7M05IFVqX/NK0NCSPo7AM9s9VKQWmY1q7vuPPb/dHxjkhq/OaCTD7Zjv1Yi
         qZvtucg8WoAHXaf6rGNhunt1CoL04DM0oKw9hlkX/DEsm2CSLgW7sU5rb9qffdpLJeP8
         LLWsRhLF/cHFA0AkhDBs+O+pClUE/qFZW1CUA/u8NUS5nYo04VG4uoED/gZn0vMboGwI
         zRuA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797340191; x=1797944991; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OQxk7Uqsg7fA/zDdXS+CDuoVykF4qnKpTiQl+eyOOqk=;
        b=q3ICJrQMW/G75q3AdZVtTc/jV39k6eiwenGtGkuwNZlwbTcSscKKweg8dnvCJ+X4WF
         qSArvhyoWSEHQeq9ZWKTqssQ+PZ2Sm0SZmmDgEFK54sbQ328SmJrpTACBGauV0JLC42P
         7vvNC0Frq8Kv0MnK+pBZDFhU1J1BJ8Y7H8vIbseKRBmqjWFpHXUshnalF0cHWanH5U5t
         R41GSi3ks6mxzWM3dYFxm6arF3+3T9cM2nc9iBV8s+lnAuKWFGlNk/x5q/U0Ev8aBngx
         UAqayx1FX9+9roWwWO07NOvBKFOO7cXFnO2xMoB1TKJFahbesuFAL0vVlKcoASyrkihl
         cpdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797340191; x=1797944991;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OQxk7Uqsg7fA/zDdXS+CDuoVykF4qnKpTiQl+eyOOqk=;
        b=anQYZaVpnvPtVo5Z0Rb623sQk74AntXTQDz1SWCSFZhfcGd15PvEj31ipDQxW+j6SV
         7NYEd3hkzzAcUD2jQbGv023CjkyfEQPkpyQ9JNGxZ/Nf9GA34Wu1pPBMb6oUzVX4z4ny
         vNxktN3gaSkqxTDZIZ8r8HEpNC5Di1yHYStmlY1UxXYDePlU193aFguKOb5wUJXzPPHq
         tR5chhgGMyFE/TzLurIyJeshVJH0Q/6t34Ydr9brOyzvdrb91S0Sf0X1GgqVxN2d6QtZ
         OZNzCUMu+jiBbgzr+AIYRFn6QZVbACYlt/cV7IGB/oBla/z8yQ2GXFujDDEEkbgCmeRw
         IpQQ==
X-Forwarded-Encrypted: i=1; AL+hErE9wCZOxmLX8eVUb8MAAK+n9p1I+KJ6Ecx0DmnvFBUF2Ks/b/QqWjpCRKy0PyKQzEQ+6IOXxV0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/IEV693wErdffULIL4QlNT8Jieo/K0n7byzptS1eBLl/4u4rIu
	YJm6Cj6RPTgW0K+HhUIlVLXoj2Mn2WBtRPPog2fP/tD+sxBqc7bFzgNCNPdc/GJEfJZG1EoJCcC
	h4YxztdDR8GwWmqY4tMl4qQGISt3wufQ=
X-Gm-Gg: AZFdTZcboDwWsgxDN0uLQkvujYXE2SkkPxvV6tevul93V/cdw7V6d7SFw8LLezJ7Ucz
	lE7s0L3L8UiVV31KJQRkd1iTfn59NLhJ0qLF6D4l2OuL8M4vFizayUpHNLP8Sd2D2DtfiM3DsVJ
	uSZeTruXri8Aeg9xjeG8Id6CR8dbXgi0iZsNuiPTNgCjG+OGS+kTo8XrOkHrmigvn5GeHe4gDCW
	gUzOdezn5XK0yet6dnIa/IUAvJ+4GjIcRkloFLx/UOObvE6RMMollJxGZ99lz8e+lZonlhcdsas
	gKQsdx6YyzCPhYFh9Y9NE7tG3KQIYAJ/OGr7LPlsl8etgI+XRtAD15s2pz7LvD6XlyNiQYPn5Ef
	CamPUj8CMdCn4z62VvHeGbojk8oIDkOq1o+6QkaOPN1nWcOd3fCwbrSzrgEiXD+GSxAqfVUOf
X-Received: by 2002:a05:6820:81d3:b0:6cd:3ffc:ad01 with SMTP id
 006d021491bc7-71c624012ccmr9041387eaf.81.1797340190957; Tue, 15 Dec 2026
 05:09:50 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215064004.2133749-1-kyle.switch@motor-comm.com> <20261215064004.2133749-7-kyle.switch@motor-comm.com>
In-Reply-To: <20261215064004.2133749-7-kyle.switch@motor-comm.com>
From: David Yang <mmyangfl@gmail.com>
Date: Tue, 15 Dec 2026 21:09:13 +0800
X-Gm-Features: Aa3M54qapvws_LCu9LaFn56glFc6Yl4PHmWuIEXnEipE2Rw6G6lenyqy0roBXYk
Message-ID: <CAAXyoMOwx4wgnFfUFiLiBy79VRf7bCKkKAWbSpw-iL9TVxmPtw@mail.gmail.com>
Subject: Re: [PATCH net-next v19 6/6] net: dsa: motorcomm: Add support for
 Motorcomm YT922x
To: Kyle Switch <kyle.switch@motor-comm.com>
Cc: andrew@lunn.ch, olteanv@gmail.com, davem@davemloft.net, 
	edumazet@google.com, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, 
	linux@armlinux.org.uk, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	david.laight.linux@gmail.com, ming.xu@motor-comm.com, 
	xiaolin.xu@motor-comm.com, jianmin.wang@motor-comm.com, wei.zhang@gl-inet.com, 
	sijia.huang@gl-inet.com, robh@kernel.org, willemb@google.com, mail@tioan.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 2:40=E2=80=AFPM Kyle Switch <kyle.switch@motor-comm=
.com> wrote:

> +/* yt922x register lists */
> +#define YT92XX_PAGE_SELECT     0x1e
> +#define YT92XX_PAGE            0x1f
> +/* CTRL: force op to make soft configuration effective */
> +#define YT922X_PORTn_CTRL(port)                (0x80080 + 4 * (port))
> +#define  YT922X_PORT_FORCE_OP                  BIT(14)
> +#define  YT922X_PORT_CFG_TX_EN                 BIT(13)
> +#define  YT922X_PORT_CFG_RX_EN                 BIT(12)
> +#define  YT922X_PORT_FC_AN                     BIT(11)
> +#define  YT922X_PORT_LINK_AN                   BIT(10)  /* CTRL: auto ne=
gotiation */
> +#define  YT922X_PORT_LINK                      BIT(9)  /* CTRL: link sta=
tus */
> +#define  YT922X_PORT_HALF_PAUSE                        BIT(8)  /* Half-d=
uplex back pressure mode */
> +#define  YT922X_PORT_DUPLEX_FULL               BIT(7)
> +#define  YT922X_PORT_RX_PAUSE                  BIT(6)
> +#define  YT922X_PORT_TX_PAUSE                  BIT(5)
> +#define  YT922X_PORT_RX_MAC_EN                 BIT(4)
> +#define  YT922X_PORT_TX_MAC_EN                 BIT(3)
> +#define  YT922X_PORT_SPEED_M                   GENMASK(2, 0)
> +#define YT922X_PORT_SDSn               0x400
> +#define  YT922X_SERDES_MODE_M                  GENMASK(6, 4)
> +#define   YT922X_SERDES_MODE(x)                                FIELD_PRE=
P(YT922X_SERDES_MODE_M, (x))
> +#define YT922X_SERDES_MODE_SGMII       YT922X_SERDES_MODE(0)
> +#define YT922X_SERDES_MODE_REVSGMII    YT922X_SERDES_MODE(1)
> +#define YT922X_SERDES_MODE_1000BASEX   YT922X_SERDES_MODE(2)
> +#define YT922X_SERDES_MODE_100BASEX    YT922X_SERDES_MODE(3)
> +#define YT922X_SERDES_MODE_2500BASEX   YT922X_SERDES_MODE(4)
> +#define YT922X_SERDES_MODE_USXGMII     YT922X_SERDES_MODE(6)
> +#define YT922X_PORT_NUM                        9
> +#define YT922X_PCS_LINK_CTRL           0x11
> +#define YT922X_PCS_LINK_STATUS         BIT(10)
> +#define YT922X_PCS_AN_COMPLETE         BIT(11)
> +#define YT922X_PCS_WRITE_PROTECT    0x4be
> +
> +#define YT922X_LAG_NUM                 4

Do not mix constants within the register list.

> -       /* Ports with integral GbE PHYs, not including MCU Port 10 */
> +       /*
> +        * internal_mask marks ports with integrated PHYs,
> +        * excluding the MCU port.
> +        * YT921x integrates 1Gbe PHYs
> +        * YT922x integrates 2.5Gbe PHYs;
> +        */

Just "integral PHYs" for short.

> +#include "chip.h"
> +#include "mdio_bus.h"
> +#include "pcs.h"
> +#include "smi.h"
> +
> +#define to_device(priv) ((priv)->ds.dev)

yt921x_priv_to_device().
