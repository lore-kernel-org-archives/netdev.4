Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797142522;
	b=ipqC8gQ6udm3Ggohvcv2/zvQBTjPdEpk0xwXeePBpI2i3OPHq2B/iFuJZt8oM815gvN3
	 OnTBEvGN9kiZtXKi9SZRVWhxeP0F0q8gjUcDmoKMdgSE5NDxQtkh2Icgyol9Uphykq0zp
	 WX2C6/brPw0ZRZL6a2rmniiGmlIEf0G3A8qQlDAblz/DH7wiLiOMYvHctdWTpC0DIGTYJ
	 eJkPgzR3LtHI4oVHYyY+Wq7cjU71OWL+ji4vyD67c2v1wChGPJ8plchSN2C56D4YwwPHN
	 Xrtlq2q8TdaBj+9Pr1ZCIb71Ns7wmCAOZFzivw4EYGsJeXUKITAOBRa4ZWjUIIrH97g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797142522;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=1AuuYRbzXgajSWM+3zDGu5BIlBk3Wljqq5mjmzBQSi8=;
	b=rZ4DEBZM84tvRUVMhCBy/U3F3aK1j0Oknze5CHt5zB6n+SZcbcj9xLxB/rCmKAmDZpMh
	 UZz+zBSScU1cILQQyyM1nA1PipOaWc49RofCaQS6vmiKRwweHSwSRe3SXUd2LTolB+2hw
	 RD+7u6qsI1n1lAHIKgZT7QfQeBcX+Rw51PRPbsgAprh8KmX+XnbcT84Kc38YP+BHnOJtc
	 9LLg2SX9jomLQJHRYPaIKZIPYdYP6WNEptXl/RUn8LEgyYemLkGHHlCo+kAA7eEeEhdll
	 ikn3J1mBLPcFDZqXZbSk4OWioqSqTuA0jao80nE3OG9Jp448w1V8JxCdfF5Q7RY77iQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QqvrdRob;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F4BC606A68B
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 06:15:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F4BC606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QqvrdRob
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c0a520df2eso1541887e87.0
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 22:15:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797142520; cv=none;
        d=google.com; s=arc-20260327;
        b=nMnHqwAulZRU1Ta2HOSFKg3iP6Hea0hQgIB4StssXXy/IS8x/uGdfMj3/k5ws6Sl0i
         tvBEjuA5CJnx+C+3cxkAd0koWf4ljgf+J74F+ZyLZ9EtDkUD/EvI416CeH6ionlU1UiO
         apaWc9LutrEN7iswp5DwWmScXRjtVWM/JbS2xHWsnmgWDtZPnOm6zZ+lUF4piTvOvE+z
         muDG/Xz97L9GM3gEPfhGV98OsEl1L4sKjrHRAbkCEAe6gDO0z54eQFqHwOnU320oPCJ8
         vKUXr5xfZfbLHpwsQ8wB/gxRW1WPG24w3GcI+EJCWny0SYlUtWUyOj5P5RJYxiVGpAqF
         RdIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1AuuYRbzXgajSWM+3zDGu5BIlBk3Wljqq5mjmzBQSi8=;
        fh=QZVXN51eLHA2/2BwggbATu6Tvu70VFZeRTG7jwY+7gs=;
        b=nkABthpjFzdIpBEEXkdfeir9Zta5FWuIVT0N6WoL3frVO9b/K8RxV109+mMzsGKwRK
         Sy+PypgkWyGPzBN+4zVfPsqtwyJTLFIjvVOfXqWJEZR9BH942Kc+ppv6szsUfOsZrKx0
         6853eq5EiY54rI38uvWaYts3mEi5A2n9iugWSi+VFsefU4P0udadkzEH6rIyrcbor0yb
         AKtr8PLGdjubb7xjFs32LfhAwwe7gOhw4eCnEdQXIyNfPo2wIk7rP+Youo4gUyFrXDtM
         xUmO7EGXhQDHO36Jg7IdN9ih3zASI3dggKX7uycv1dGxNcX+fAGWHyT7w9cDCZllXyKC
         GPQw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797142520; x=1797747320; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1AuuYRbzXgajSWM+3zDGu5BIlBk3Wljqq5mjmzBQSi8=;
        b=QqvrdRobcHkgDF8k5998cH9ZeXWK5XlhezAKlJmcUM2iDKQ/ptPNhvPydWu8p1jEhb
         uyFNOa00MA6yWdfH6t7+7ZPxNp0o1popIohbGslQaj7v4+sMLxkfsK6DBdKgN6x9moHV
         t5Zqk4g/MSaX8OzX+ssixXOkDLjOxuvRFmk35CUrHF/yjYPqVDyylzs53qwQJ+gO3cpG
         EcF51N9t0P2ZrLDOiGhEYyIMCLM5kHpc3OTv9lPdEP5WtCbcMkNyQT9UApGW1Pp1gbDY
         jjWRksaBBtRlE59/G50NJCZ2qxwmSlmpn89YJlH7ql0zEfg7MuM9f7R4P09cgwnZjAZg
         pZow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797142520; x=1797747320;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1AuuYRbzXgajSWM+3zDGu5BIlBk3Wljqq5mjmzBQSi8=;
        b=X4ddoqoYSvNTHgnhYxUkASJxI51m8D8l/UFuzC+6mAvTip4VnbpY1Bml2phZSRQBFI
         IMEDnCYAzbI4RJZBuxBNw3qMPnSpkTbpnCSBoFZtxEoePKJWlRt2uazK5l+dNVPhneto
         Q97zWIuY/Zbw42ji5dAy+f6cGo0wPHKRxloxnIfU/5hZD7VMTb4MYfJugk9iO6y5QM2P
         gCZPPc3a5QMh2GWw7LYGtaOs2P5TS7QyeBkk8+73Vs/GhdFCHThGqu7eQFc0QKITexN8
         bwBOgTrOkQxZG5cny2TG5liRKm6LrL29g5L63owmFgMBPxDhAwP3LUdPQRyp+6xE/sBK
         U85Q==
X-Gm-Message-State: AB4q+uGRsEQXB6pY0X+FNqsJsyU9R33HrPpxQDbv8w7zA9q6Lqoyycw1
	FY/8dtAtQ7sn70pU//3+8RcLkXLQwBroM8xOgrXyebfKGi6tx3NDkllpnuOuhudsqzTUepREucW
	O5RfxqoPUAli5S65iRpwtnklw7g82IUc=
X-Gm-Gg: AZFdTZd8FeG4KB+zeDJ8lZjvqjvZaz46g2fOgk/QA8ChnlR5qajMMF7Gf4sLfZdhB0f
	4T+7DOOk/YqriCK4LQgMvdUBYe3hqT75NgJECijcaNcYR8v9ZKTZC3uBgOXBBn3JWW7BRk2ifh1
	VvqovpY0IvO8a9MU5/L6VWAPM43/cSyaBdkZJKklCxwONkCkp+ax+F1/GzUCEsXW4Na1XDaRjMU
	TmsVOj16qen4eeWo2i9qzX3Pj85XCRSsaF7yOMf8zQKvv+bbHCkuQMqfuGmyFX8Wefid4xEcWVf
	dV6VuJZq5p83KZGLo4Irj9yHj/eTNlRiLSNULUDSiSu/uzTIyytvbD+E9/sGdWCu5CZ+SazhUkx
	27dv1Ko7rdOcOMYCZSYyLiIOyEpym5ozAQ1M5N3f7O9p7UVWoUWCwoXTJZHqthxsn40GRyr7acJ
	VUz2DD/v4+KGFaok6KW281B5yg64pqE2afhESSXFS5oyOlxYlngXnW
X-Received: by 2002:a05:6512:1103:b0:5c5:14ec:cd89 with SMTP id
 2adb3069b0e04-5c51897cb0bmr665602e87.48.1797142520074; Sat, 12 Dec 2026
 22:15:20 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206174843.34371-1-tomasz.figa@gmail.com> <179683144895.3148.8337214551887910303@kernel.org>
In-Reply-To: <179683144895.3148.8337214551887910303@kernel.org>
From: Tomasz Figa <tomasz.figa@gmail.com>
Date: Sun, 13 Dec 2026 15:15:05 +0900
X-Gm-Features: Aa3M54pLkTuNvBerz0B9bNsSVpz0sPyGvpKrOQe-HGm9pBLSCopBzvP0zrtGrYQ
Message-ID: <CA+Ln22GxG6gxNxsegcyLwFXXFyzWTaJFqoVDcmnPvuKB3h+JDw@mail.gmail.com>
Subject: Re: [PATCH] net: dsa: qca8k: Fix EEE_CTRL_LPI_EN bit definition
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, ansuelsmth@gmail.com, 
	andrew@lunn.ch, olteanv@gmail.com, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

2026=E5=B9=B412=E6=9C=8810=E6=97=A5(=E6=9C=A8) 0:50 <netdev-bot+sashiko@ker=
nel.org>:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 1
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] The new macro BIT(2 + (_i) * 2) has no port range limit.
> - [Low] The patch fixes a long-standing, user-visible bug, but the commit
>   message has no Fixes: tag and no stable Cc.
>
> --
>
> net: dsa: qca8k: Fix EEE_CTRL_LPI_EN bit definition
>
> This patch turns QCA8K_REG_EEE_CTRL_LPI_EN() from a bit index into a
> BIT() mask, because qca8k_set_mac_eee() uses the result directly as a
> mask. It also moves the fixed offset of 2 out of the argument expression
> to address a checkpatch warning.
>
> > diff --git a/drivers/net/dsa/qca/qca8k.h b/drivers/net/dsa/qca/qca8k.h
> > index 9563388930325..c33871f63cb28 100644
> > --- a/drivers/net/dsa/qca/qca8k.h
> > +++ b/drivers/net/dsa/qca/qca8k.h
> > @@ -174,7 +174,7 @@
> >
> >  /* EEE control registers */
> >  #define QCA8K_REG_EEE_CTRL                           0x100
> > -#define  QCA8K_REG_EEE_CTRL_LPI_EN(_i)                       ((_i + 1)=
 * 2)
> > +#define  QCA8K_REG_EEE_CTRL_LPI_EN(_i)                       BIT(2 + (=
_i) * 2)
>
> [Severity: Low]
> Should this patch have a Fixes: tag and go to net?
>
> The old definition has not changed since the driver was first added:
>
> Fixes: 6b93fb46480a ("net-next: dsa: add new driver for qca8xxx family")
>
> qca8k_set_mac_eee() uses the macro value directly as a mask:
>
>         u32 lpi_en =3D QCA8K_REG_EEE_CTRL_LPI_EN(port);
>         ...
>         if (eee->eee_enabled)
>                 reg |=3D lpi_en;
>         else
>                 reg &=3D ~lpi_en;
>
> With the old macro, port 1 gives 0x4, port 2 gives 0x6, and so on. None
> of these masks reach the per-port bits BIT(4)..BIT(12). So ethtool
> --set-eee has never set the real per-port LPI bits on any kernel that has
> this driver.
>
> Without a Fixes: tag, stable trees may not pick up the fix.

Fair enough, happy to resend with a Fixes: tag if needed.

>
> [Severity: Medium]
> What happens with this macro for port 0 and port 6?
>
> The macro has no range limit. Port 0 maps to BIT(2) of QCA8K_REG_EEE_CTRL
> and port 6 maps to BIT(14). Ports 0 and 6 are MAC-only CPU/SerDes ports
> with no internal PHY.
>
> The vendor layout appears to define per-PHY-port LPI bits only for ports
> 1-5 (bits 4, 6, 8, 10 and 12). Nothing in the tree documents BIT(2) or
> BIT(14) as LPI enables.
>
> These ports can reach this path. qca8k_switch_ops sets:
>
>         .support_eee            =3D dsa_supports_eee,
>         .set_mac_eee            =3D qca8k_set_mac_eee,
>
> dsa_supports_eee() returns true for every port. qca8k_phylink_mac_ops
> does not implement mac_enable_tx_lpi, so the only thing
> dsa_user_set_eee() checks before calling set_mac_eee is whether the port
> has a phydev:
>
> net/dsa/user.c:dsa_user_set_eee() {
>         ...
>         if (!phylink_mac_implements_lpi(ds->phylink_mac_ops)) {
>                 /* Port's PHY and MAC both need to be EEE capable */
>                 if (!dev->phydev)
>                         return -ENODEV;
>                 ...
>                 ret =3D ds->ops->set_mac_eee(ds, dp->index, e);
>         ...
> }
>
> Take a user port on port 6 (or port 0) that has an external SGMII/RGMII

Given that those are CPU ports, is that even possible?

In any case, I think that should be a separate patch adding a bound
check to qca8k_set_mac_eee(), if really necessary.

Best,
Tomasz

> PHY. It would end up in qca8k_set_mac_eee(ds, 6, e), which toggles
> BIT(14) in the global EEE_CTRL register and returns success. The MAC LPI
> state for that port most likely does not change.
>
> The commit message says:
>
>     so LPI enable bits are set and cleared properly per port.
>
> Should ports outside 1..5 be rejected, for example with a qca8k-specific
> support_eee callback or by returning -EOPNOTSUPP from
> qca8k_set_mac_eee()? Or are BIT(2) and BIT(14) known to be the LPI enable=
s
> for MAC0 and MAC6?
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261206174843.34371-1-tomasz.figa%40gmail.com
