Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796565970;
	b=lIhyHmYiVICZdq1/BHI4TMcYRkyA2oKcp8OJRylXVBN5zdQlr/tQURMPMSagSOaMKk8B
	 KpFImWzqmWX1/r/iBPtH1RipLCWiZZhAmAkI3/agZl6r3kW3v+2dezF5S/GWu7vH68rfO
	 RqJUwUR/mlxiPFhRHtaARIJMv+hQ5AZt1JjqAXmdwkTFx4sJ8KYy42JDeti0KYNHXtrYm
	 FE7Y99LHndZ/Vl8tWdwT9v2rOBhKRl70qE9802mFg85u9YG2V3pYDvRl2QLS/grJLgwoM
	 8/j1PJFHuHPGV++KW8hm9IANy+BUbpw4BAilzKh5G75L/aOGVcmwg1w7pHVfH5/uPtA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796565970;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pmSCOJ5Z8+cxUwkvc5hNgU5ROcWlDgQKGoWB8zoh7sI=;
	b=YmdA6y2PwBFUhsPtI9V3bEPWLYHud8RbujE1HNCA4YaSS2ZCAP0GPzNaFSDHx7tkDRDK
	 22XJOe8lsrA3+MVe+4JN2ZCZ0cHshXyJx2yhNEVK2XOp2AcD9DPTEZxYb207tRP/TaDM7
	 q/iv0tH5O0oTKzl22WI9KywkaPTvZSwpYnrfFb/UCFNi8pkFT7ClcPoq3m3c+cOK7XPCH
	 w6OSkdymieanPqWEhUQ/2HKeND+9lX16RfGUQ47FjOzM4TnEAa0h5kPobwTJErcFJ/tvN
	 xBoPeb6QarXjnMfQO9DbO0leUwW+gS47uiwgafBlLkTw2AT7OjLxC9wg20F18Vt+A/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o+VpXbSb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6951606A31F
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 14:06:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6951606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o+VpXbSb
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b86fcbd647so3507458a12.1
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 06:06:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796565968; cv=none;
        d=google.com; s=arc-20260327;
        b=hbGWtTBU9EPYB42pPvKbFBWwpyCIbgvVvPC4cJ1bbtzJpbYNYm6CkMpKAcYUt5LpuI
         igMGRmiND1AHwJvZzDo5OiU9fTGf2x8C9GKLGi7YWncLIYof4zyLkOqQjizIKINqHtcl
         YsO6CdLx3l2KmP33GeIvtOaQhxOzl6me5lCCGg5Z757u5VKDHIGw3axH8bacoQ/SYsvW
         6mE0Eu2LBWUoBPBM1b691fdLYSF6ssa/oEW0sewy1+2gdb+591+BcfE3LPscChmArt4o
         Qtim0UBAom4t/iLtMFBaZ0U1csuc9Ve0MdDLl2vT6/bokYB8CMmG6T8aIagBAt4VXEOi
         PLCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pmSCOJ5Z8+cxUwkvc5hNgU5ROcWlDgQKGoWB8zoh7sI=;
        fh=apVYY/yNOIlXggW50cv0DGgRyLXnlWoKFbTn0yN0uzI=;
        b=hfWl9q5QhzqLbzyF5j5Dn7dX8AH4Ew88UaCj+hhixbVVTwh8FGaJp8LpPsRUGetPzq
         sGlCmtBTDxFRGWag/Nvt5MK6sYjorxBFMhx0oCMmhqwWcQtBZMlYZaWUB69PbiVEOoUH
         Nz1tYagE3i4KrhNFGu+oiE2Bw1Pp7sSzLIGucwPPd+HTk6e5FZ3vjje4JFeNKNmv0+iP
         nWVzau5RAJy0NpKDqi6w4vnXyO22mNc7PT9iySV2gEpPXrN91i80mUXHQR5gBIh+08HN
         yc6EJ85Vm1q1GvtWkMT0DsfSMtgL3q8hSMXbxHZSPBthJRyiaQXkcvSlRqdLSGjvTO8p
         zzwA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796565968; x=1797170768; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pmSCOJ5Z8+cxUwkvc5hNgU5ROcWlDgQKGoWB8zoh7sI=;
        b=o+VpXbSbyn7yNK68Or3wWZKuKpj3aqR3x3Rg7vRHgUpyrXAX3OyQWWHU2u8RMbUAwP
         xBw5FcqczAz7hGoyREfERxgmMvVb79QyckOARzHzdVoPk+v5wNy4F3/cEVHj5SuLqD1Z
         NZibBWtCmAl9+X15EZBb1s80CRsGR6u6v+f578hXIdbJd5+a/EIW/pdVX4kCftoGFR8q
         9uIBbWpqvEQjlHzPMhqZIQ0v6nyQT11TuQHIhfuqzZ1lVyDxR2bOxpCEXbe/7tMNLbLx
         kBmPC0iXXPSAYPzHGm85HifWs4zNIYXsBl5R0bfsoeL86bk//ee7DWG7xekUegi9YoIN
         Cqzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796565968; x=1797170768;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pmSCOJ5Z8+cxUwkvc5hNgU5ROcWlDgQKGoWB8zoh7sI=;
        b=Tu/dbTJTKmW79myRlP6r+jbSAkkISS+Z8wUlopy6FfYhAHmyEMgtiSliUrbMj8J+zc
         6hmRDrRZcS7delFteBbTFQO7AWFtV1vS6HjMBOVyN07j4lS4LRsrNSmZOLoh9MVxOSTz
         bnWe+PprrsN4Jx9hb5Jo2wg407k7aIyC0rx/C6ebHzvr97AKlMJwCSRYBHyvgXg+jSXk
         Pr3hurWwUXLW5mVaRn+qV6IzMVXr/WHeyc083WOPA93KAI4cr36d6DfCEko8cD8wemEM
         JD7iA4sqiWPqWqxs9RxkQ0+DieH8EAiWSgV6hxgH+j+3R1AJm/4IU34kqJZrcSnEq1Yl
         7Hbg==
X-Forwarded-Encrypted: i=1; AL+hErEkLtsOlIBClGedrNVBm5Wm0iM6MdKjhT7b6KhnvEqklNL+exI3pGclvQw+lNIszfpKUGqX1kA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGfn2LbN6eZF1HwMXd9HXBkjKW7jkgLYifGLwDuKlNLpWTr8iJo
	sgaD18gX064GK4V3MxHrnJpYX7K3HUAl7iDuapRDQq0Rp0IFnH95I6vRGHddcEMVFg3GvVvuz6P
	MdfcdGd4FmMBzPHiIN1FBBjEMJzLu/Nw=
X-Gm-Gg: AZFdTZdaPppWwl/yti25lU3i6qwUL/dwEnLqcCoPcxHRI5Y1TusuWuRQ9JHv48AQ3DS
	u5nCVp5w2wAvmOWbKCv6w6hFx7B6RzS9d1GaBWwxdZPu3/yUXhmxslJbips9BqndfgktQv8tEZc
	s3WaP5xSEg37o+YqWjTyht/ULHw0mQYyau7/i7IoSHAXtjlmb3HKRIRb/cQwhScFfT0QXG1WR7F
	1UBCeLdQvXjdGGTYHsZhIFkmo+BJ+2Svb2aCOyPBE0ZDahZVm1aD+woWl4oYer01RJ8h+Kf2le1
	7KDaxbKPBGM9O0JGCSjdfJD/LU5m02xs7Vdfr26nRczGbRCdoMGE2ZMjoQTVoXxwNEY1fJPNxj9
	/L+N6tfVZyZjcml/KSWZjDBEO4nDrmuSkPTN/FgJaIZUz6zRvmPqecRW49wf1epEq756cw3dSgb
	OYoSziwFijnqj9T9xhcZwmaLw=
X-Received: by 2002:a05:6402:24a2:b0:6b7:f00e:5e56 with SMTP id
 4fb4d7f45d1cf-6bcc04e33f1mr4541298a12.1.1796565967977; Sun, 06 Dec 2026
 06:06:07 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204093408.1391147-1-pawlik.dan@gmail.com> <179646526871.3146.3818479234866295749@kernel.org>
In-Reply-To: <179646526871.3146.3818479234866295749@kernel.org>
From: Daniel Pawlik <pawlik.dan@gmail.com>
Date: Sun, 6 Dec 2026 15:05:56 +0100
X-Gm-Features: Aa3M54oToDsMFlAu52iCbKgk4S08UprFW_ESpY2lYSh83MoInjroMnnHZCOshhk
Message-ID: <CALC2Apj7c6yQLjhNZmstH8EDZ0ynPh2wAi1nEbaah0bAav5mfA@mail.gmail.com>
Subject: Re: [PATCH net-next v6] net: sfp: probe RollBall bridge with one MDIO
 read before the PHY probe
To: netdev-bot+sashiko@kernel.org
Cc: kabel@kernel.org, andrew@lunn.ch, hkallweit1@gmail.com, 
	linux@armlinux.org.uk, netdev@vger.kernel.org, willemb@google.com, 
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, petr.wozniak@gmail.com, 
	maxime.chevallier@bootlin.com, olek2@wp.pl, szymon.datko@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

> Can this turn a retryable probe failure into a permanent one?

Yes, thanks. f333eb1ccd33 ("net: phy: Map C45 probe read errors to
-ENODEV during bus scan") landed after v5 was reviewed, so -EIO no
longer matches the full probe. v7 returns -ENODEV for 0xffff, -EIO and
-ENODEV, and fails only on other errors.

> This isn't a bug, but should this have a Fixes: tag?

No: the module never worked without the stall, so this is not a
regression. Andrew asked to drop the tag during the v2 review.

pw-bot: cr


sob., 5 gru 2026 o 11:07 <netdev-bot+sashiko@kernel.org> napisa=C5=82(a):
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
> - [Medium] In sfp_sm_probe_for_phy() (drivers/net/phy/sfp.c), the new
>   RollBall pre-check turns every negative result from=E2=80=A6
> - [Low] The commit fixes a user-visible bug but has no Fixes: tag.
>
> --
>
> net: sfp: probe RollBall bridge with one MDIO read before the PHY probe
>
> This patch adds one MDIO read of the PMA/PMD PHY ID register before the
> full RollBall PHY probe in sfp_sm_probe_for_phy(). A 0xffff result return=
s
> -ENODEV so the existing retry loop runs again, and the full probe no long=
er
> times out on every register under rtnl_lock. Any other negative result is
> logged and returned as -EIO.
>
> Link: https://lore.kernel.org/netdev/20260624084814.20972-1-petr.wozniak@=
gmail.com/
>
> > Suggested-by: Marek Beh=C3=BAn <kabel@kernel.org>
> > Signed-off-by: Daniel Pawlik <pawlik.dan@gmail.com>
> > Link: https://lore.kernel.org/netdev/20260624084814.20972-1-petr.woznia=
k@gmail.com/
>
> [Severity: Low]
> This isn't a bug, but should this have a Fixes: tag?
>
> The RollBall probe path in sfp_sm_probe_for_phy() and the quirk that
> forces MDIO_I2C_ROLLBALL on the bridge-less modules both come from the
> same commit:
>
>     case MDIO_I2C_ROLLBALL:
>         err =3D sfp_sm_probe_phy(sfp, SFP_PHY_ADDR_ROLLBALL, true);
>
>     SFP_QUIRK_F("OEM", "SFP-10G-T", sfp_fixup_rollball_cc),
>
> That commit is:
>
> Fixes: 324e88cbe3b7 ("net: sfp: add support for multigig RollBall transce=
ivers")
>
> Without the tag, stable trees may not pick up the fix for the multi-minut=
e
> rtnl stall.
>
> > diff --git a/drivers/net/phy/sfp.c b/drivers/net/phy/sfp.c
> > index 915156743701b..1253beba53d7c 100644
> > --- a/drivers/net/phy/sfp.c
> > +++ b/drivers/net/phy/sfp.c
>
> [ ... ]
>
> > @@ -2263,6 +2264,21 @@ static int sfp_sm_probe_for_phy(struct sfp *sfp)
> >               break;
> >
> >       case MDIO_I2C_ROLLBALL:
> > +             /* mdio-i2c reports a RollBall command timeout as 0xffff,=
 both
> > +              * for a bridge that is still booting and for a module wi=
thout
> > +              * a bridge. Retry after one cheap read instead of a full=
 PHY
> > +              * probe, which times out on every register under rtnl_lo=
ck.
> > +              */
> > +             ret =3D mdiobus_c45_read(sfp->i2c_mii, SFP_PHY_ADDR_ROLLB=
ALL,
> > +                                    MDIO_MMD_PMAPMD, MII_PHYSID1);
> > +             if (ret =3D=3D 0xffff)
> > +                     return -ENODEV;
> > +             if (ret < 0) {
> > +                     dev_err(sfp->dev, "mdiobus read returned %pe\n",
> > +                             ERR_PTR(ret));
> > +                     return -EIO;
> > +             }
>
> [Severity: Medium]
> Can this turn a retryable probe failure into a permanent one? In
> sfp_sm_main(), only -ENODEV is retried:
>
>     ret =3D sfp_sm_probe_for_phy(sfp);
>     if (ret =3D=3D -ENODEV) {
>         if (--sfp->sm_phy_retries) {
>             sfp_sm_next(sfp, SFP_S_INIT_PHY,
>                         sfp->phy_t_retry);
>     ...
>     } else if (ret) {
>         sfp_sm_next(sfp, SFP_S_FAIL, 0);
>         break;
>     }
>
> So any negative value from this read other than 0xffff, including -EIO
> and -ENODEV, now moves the module straight to SFP_S_FAIL.
>
> Before this patch, the same failure on the first RollBall read went
> through sfp_sm_probe_phy()->get_phy_device()->get_phy_c45_ids()->
> get_phy_c45_devs_in_pkg(), which maps -EIO and -ENODEV to -ENODEV:
>
> drivers/net/phy/phy_device.c:get_phy_c45_devs_in_pkg() {
>     ...
>         phy_reg =3D mdiobus_c45_read(bus, addr, dev_addr, MDIO_DEVS2);
>         if (phy_reg < 0)
>                 /* Like get_phy_c22_id(): returning -ENODEV doesn't stop =
bus
>                  * scanning
>                  */
>                 return (phy_reg =3D=3D -EIO || phy_reg =3D=3D -ENODEV) ? =
-ENODEV : -EIO;
>     ...
> }
>
> On -ENODEV, get_phy_c45_ids() then tries MMD 0, and it returns -ENODEV if
> that read fails the same way. sfp_sm_probe_phy() then hands it back as a
> retryable -ENODEV.
>
> -EIO looks reachable on this path. i2c_mii_read_rollball() maps only a
> poll -ETIMEDOUT to 0xffff and passes other errors through.
> __i2c_transfer_err() returns -EIO on a short transfer:
>
> drivers/net/mdio/mdio-i2c.c:__i2c_transfer_err() {
>     ...
>         else if (ret !=3D num)
>                 return -EIO;
>     ...
> }
>
> drivers/net/mdio/mdio-i2c.c:i2c_mii_read_rollball() {
>     ...
>         ret =3D i2c_rollball_mii_poll(bus, bus_addr, res, sizeof(res));
>         if (ret =3D=3D -ETIMEDOUT)
>                 return 0xffff;
>         else if (ret < 0)
>                 return ret;
>     ...
> }
>
> Adapters such as i2c-algo-bit also return -EIO on a data NAK.
>
> A single transient -EIO on the first RollBall transaction could happen
> while the module MCU is still busy or coming up, even after the password
> write in i2c_mii_init_rollball() has succeeded. Would that leave the
> module in SFP_S_FAIL with no PHY and no link until it is reinserted or
> the netdev is brought down and up?
>
> The v6 changelog says the -EIO return matches "as the full PHY probe
> does", but for -EIO and -ENODEV the full probe returns -ENODEV and is
> retried.
>
> To match phylib, could this return -ENODEV for 0xffff, -EIO and -ENODEV,
> and keep the -EIO/SFP_S_FAIL path for other errors only?
>
> > +
> >               err =3D sfp_sm_probe_phy(sfp, SFP_PHY_ADDR_ROLLBALL, true=
);
> >               break;
> >       }
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261204093408.1391147-1-pawlik.dan%40gmail.com
