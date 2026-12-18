Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621321;
	b=iuoBlZ0nqUeQIt5xmLNIHJm8JkaQpslogidJP6He888xlUn/nzsqBju+nRbjNEsLVSp+
	 nYBxARJWtO3ogYZyQ+r/tjyxLPeE9rNS5vmgsg0amxL9G6sZYRtwYaj/KMeMonEvJBhAr
	 9CzQQ7kUc6JVBX8uwSDv8JArzYAaesADiXOidb6jBqrdZ0HmnHl0ZoX+Cw/JOnrAZ7ka0
	 uOFfPc4/kVc2/y9u0s9VnydMuzoCPdIxxuiqh6ZJvauzR0DQIh+dl3K54OneQPqpiI2kK
	 MuMzrIN2+MnodfgIufKdtbS5W4crKB7Kl4AF+kQzB6lbp+g5ejWnUEGHK0VWkUDx3Og==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621321;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cllTYZrW/r1n4T/VrUiPdCXJdKQaJLfipHhT+3Kh2DM=;
	b=cb9BhvTN5EDHdDWHJYaSPoE0KuB2pWDQjkedQMCRg6LDpfdFmjGUWgvuHKwiamVTt2Q+
	 iGtUEuK2SaG4zziFcAkm0Wbb1BC2tBXSvmInkW5wliJ78Y6CHY3MBqF6lLyUBjCck5enx
	 x5R030FCpDvHXHxc6u1pcXig6ZllxV8HPqiVkTCR+kVPuL6n25uGW7tWZbF9/gkZ3/G+G
	 QaRx4tEyFiaglQkBMGxVzHEldznSt6UFCWylgke0sC7RolPyd8K3uY0oul6uew9mQUNW0
	 TJjZYgX2kqnZK+gGZ6p1q2oTQvxumzhIcILLWNbDFKMeScq0p/N7OjUL8gicNVkwcBQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LYOvBxIN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.51
Received: from mail-oa1-f51.google.com (mail-oa1-f51.google.com [209.85.160.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43742606A33E
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 19:15:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43742606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LYOvBxIN
Received: by mail-oa1-f51.google.com with SMTP id 586e51a60fabf-483a66818edso1301533fac.0
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 11:15:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621319; cv=none;
        d=google.com; s=arc-20260327;
        b=O/IHnoVj6HtoN6KwWKmmOg16QiHo6sreJYBmwdX/TszpuQiFqdqnmxStmygO+TlVZC
         TEGuFOcXuuNHPS3Py3ULK+QkVE5Ot4rpGVJ+h+eOqb2GEu/52BuvdfASBDUM7HfUr9Lw
         /o6Vhv+MozZ/5TdEeVsAj9Il812rf9t+/LUvgHnTSH3yhNtTLbNfW9U3fVCCk73h5vJl
         NULw9mC4c2YVFke3MQ2a6w+kiyCwS+9oZxeN9vXd3VL3EMp9y84RftoObZtgt14Ghk6f
         75R9SQtxiwOx71fyvhwV2qTa+G6mFxZ4IKxT6jKcJM1LBjN2n1JoP+omnD542h5hEN0n
         XCdw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cllTYZrW/r1n4T/VrUiPdCXJdKQaJLfipHhT+3Kh2DM=;
        fh=HEDfOBRRouBblYjh1mZSr9oj5/zUbhHUGqKiUMmWDe8=;
        b=bAqhkM1m1JckeytnQ4y8Fit8eptdi/sa7RRyoTKG1AOrp1xMJDYAjckSp4d/qrcU1y
         qrmNrx3j1bKlAcpXLfmnsCd3dx4JOVToo96U7xRfLOrbm9hzeHXlx2g4GVDSOq0w8o6g
         xblgGgIKm+TA2tRwOO1ritqKaK5cyr2axStQIkyzKCKetFr8Ga1mOklsIE700ptrTTJV
         pGy3ZPgLyLVmBCn/d1JW7uy49zAkeECb7cP/vk1UgOz7Cw7MVfqj3VxKKUDthxPwR1+X
         vQP02rT5ieeJWopnGZXCvwycOT/hbvpkNvTPq8odDO8MoH/oGKDumYCT4iK+N41JBUdD
         udkw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797621319; x=1798226119; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cllTYZrW/r1n4T/VrUiPdCXJdKQaJLfipHhT+3Kh2DM=;
        b=LYOvBxINPiJVVx7U2vTO0roeS/qv/RqIa4wdzx9pNrnxpRTIpPwlFhAjDNn5nMQdiv
         SX2NvWH/wUTUlbZ5EMXgW3DCGNvnuBd+vbPlP4eQa2FwCtnBXCWiGUZRhrkIRBOHUyOk
         4lmetwNyBH5QGW577TGlue+GD2hZiVCvF5mdq3+Fye2M9JMjqG9gHACT1Y79rTbCQDB8
         u4/PiWWw7rWxgP+XuNnxuGF3Y6g3fSQ4c2uoLBCcedRTDjvhwBVclvEr5BItupVshMnH
         q1k3iJbkSCsXW7wnHRP1EOtrCShP2c56AZ/LINkGKdEx4xoqd1zLwU6/g43VKjPnAe0K
         4kdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621319; x=1798226119;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cllTYZrW/r1n4T/VrUiPdCXJdKQaJLfipHhT+3Kh2DM=;
        b=vLgChrkXLDT3eFS693YUj6Z90W5XSXW8QbxWg2CW1jSFwgJunLsb8eH6DReyQ9YIIx
         yAw4tsnUm1o1p8kUKeSQAUUy4kNRxOPDGqLlFVJs9wORBqlBVvRC4jhGZX/xijjbzNmk
         7UVVHN8VmCddpJGfjAIZFUFhWdhzzcBPnPDb295BHtEXY62TSUfCe15IRZnG21BcdOPF
         e0lGOHO7rah4bSQCgUvfIkAEOjbAcmmUaRj1kk975c0NSpm3HJMEF9iBdF0BChcS+qv+
         M4+RS5DOsEkeqxpejIbpPDtOOflKYqD/yVnbTCIynKZxx6C72qehLA2YDKVVLyMU3MpL
         Xzkw==
X-Forwarded-Encrypted: i=1; AL+hErHzcm03zAFgJD/C7eDcjqyveiGzBFTKBCfmc3CWx1kHG2xFf8NOnRzcKDAw8fYU3vjyg3g9XX4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEdUg/EVOL1daMvfrvk7gs+f4ut7fOvw/Sh8u9J/4pzM1CGe0yh
	rU2Ix9NCl626lIq9yMIHos4jhxJBzsNdUW68m14mX9pCFaXpa+DV0JqPLc7fBaZ+cMMP7rlcoVy
	7Izq+hVROEQtulzdyTS/pfywZpwW+hjg=
X-Gm-Gg: AZFdTZdWFXYKarhDd/niZFJbhw/A7YhQUNyt1w5oUbjoZiQzt2b+CaIhrnKGgFlpPWr
	ygdk2vnrCQdECuHK0XLn+ygtL6/O3lLdwVFKsAxXMZ+IXm+0dphiu/GtIfWmaHkScAynhRq9Mya
	GJD0vRwgqIZyvTQJxLZFP5SspUqqoL41/F4DA9JtDeYPn8Xro5zVxQmQedhpnb4oTBO47Ggaehb
	b3EV0iEMrNggBd5TtrZCX2ueEfKdAyNR+ArLW5PMG7noy1iVJokmrUDmZBAWMmdCS2CpSEdWOhu
	/LELIlaiUsOw5WeYoPt9gPazSQNo3RSc2epnfcmvP8uFTnGjXfGa529ahtvdhkZdFDYgzkpIRUt
	nXEFTDgrg7Nqrb2JwHGDdSUdrJ2U0CA1ntm1tzMchnvShya12oxY94ih5EJVDtn9cc+a5YIPer/
	xtzlsiAAdRfO23RFJaDoQgmhO/BeyAXsYOy44tXZfmzV9eJ0Y=
X-Received: by 2002:a05:6808:f13:b0:572:e0b1:18dc with SMTP id
 5614622812f47-58272c9df03mr4662199b6e.22.1797621318962; Fri, 18 Dec 2026
 11:15:18 -0800 (PST)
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
Date: Sat, 19 Dec 2026 03:14:42 +0800
X-Gm-Features: Aa3M54qo6IiiQzeVUUmPXNIaFhWKFblE5c_bRNDiY--vYWSrIkDuAj9Fx_Ggm90
Message-ID: <CAAXyoMMfKRzMz51xUNWRCPBmhGKzsPm+Vk36mue6sJJYA8Zbeg@mail.gmail.com>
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
> +static bool yt921x_needs_extmode_check(u32 major)
> +{
> +       return (major =3D=3D YT9224_MAJOR) ? false : true;
> +}
> +

[...]

>  static int yt921x_chip_detect(struct yt921x_priv *priv)
>  {
>         struct device *dev =3D yt921x_priv_to_device(priv);
> @@ -2279,6 +2290,14 @@ static int yt921x_chip_detect(struct yt921x_priv *=
priv)
>                 return -ENODEV;
>         }
>
> +       if (!yt921x_needs_extmode_check(major)) {
> +               dev_info(dev,
> +                        "Motorcomm %s ethernet switch, chipid: 0x%x\n",
> +                        info->name, chipid);
> +               priv->info =3D info;
> +               return 0;
> +       }
> +

Is this helper useful in other places? Better to inline it if not.

> +       /*
> +        * The final frame_size only supports multiples of 1024,
> +        * and larger than 2048.
> +        */
> +       if ((frame_size % 1024) !=3D 0 || frame_size < 2048)
> +               return -EINVAL;

[...]

> +
> +       mutex_lock(&priv->reg_lock);
> +       res =3D yt921x_reg_update_bits(priv,
> +                                    YT922X_JUMBO_CTRL_REG,
> +                                    YT922X_JUMBO_SIZE_M,
> +                                    YT922X_JUMBO_SIZE(frame_size));
> +       if (res)
> +               goto out;
> +
> +       if (port =3D=3D YT922X_SDS0 || port =3D=3D YT922X_SDS1) {
> +               if (port =3D=3D YT922X_SDS1)
> +                       index =3D 1;
> +
> +               /* bit4: means the configuration has taken effect */
> +               data =3D ((frame_size / 1024) - 2) | (1 << 4);
> +               res =3D yt921x_reg_update_bits(priv,
> +                                            YT922X_XGMAC_WATCHDOG_REG(in=
dex),
> +                                            YT922X_XGMAC_WDOG_M,
> +                                            YT922X_XGMAC_WDOG(data));
> +       } else {
> +               res =3D yt921x_reg_update_bits(priv,
> +                                            YT922X_GAC_GLOBAL_REG,
> +                                            YT922X_GMAC_GLOBAL_M,
> +                                            YT922X_GMAC_GLOBAL(frame_siz=
e));
> +       }
> +

Could this check be left for non-SDS ports?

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

Where's the offset parameter for the `n` wildcard?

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

Still mixing EXT registers and constants within the SMI register list.
