Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796890764;
	b=3LxEs0wYoy0mCpUUUH9Hs5J8C7cVdc5d0RFT+iEBtmS87F9OeMB+w7L+PkiqJ6c+kEs2
	 lXByvsTGpOg+s5VskF5TaQLsawga1IOHJFVVzwq3L/CU8oPPsDcREqwjJydovB9TeFfBF
	 WmRoZzWcIWu/UufTkokMCVLQq/lvzz+n1Wt9bk+HlhzXIUsOZAL/SJDGOyf4PCg4sWP0i
	 IhCO5wzpl3z+FLP2Z2w0/z4QpfZFUGjiVAI848vJ7dNE+/e9Wvq4WVwPns0P+3SJYt+x3
	 KMLGGf+EzUpiXuPKV64iuJhAgRX9sQyJygWHQt+jSi4OY8FeAvQh/3/HxIBXtrnVcog==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=h4xspLyLUxlUFuZl6+nniDGKWBJH/trqqs2G6yed4sI=;
	b=BGxuzS8D/mVvs0D2H3IBLEKqtezMCqAIqCuXqlp2Cjqmbjdk4jwecUyvXAhfCEnns4Q6
	 Hw4nQGz6b5WkfzqcjR+bsArR+/aF0YlXtb5SezLALSVDqtz53ykExvWMhPsClaSwuQeFX
	 Rs8zB0WCNDudWkVrcjdak+SfMYgyW//DMXwlYg8Fpw/azzpK4T4EY+EQpReLz+SajDMqM
	 kBS6BISb6hPSDYAkqfVs5y9wo6cIlHaKnnMBZs8wtQmbxuA32bIaXw372UdODN4g8bb5P
	 z8MG3AW9OZOwiSiZNlLw5HYqRVQETT9H39MjJR9uXenwd2sUlpWYd2v+KgDbRC4g+uQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="VMy3TP/u";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.170
Received: from mail-vk1-f170.google.com (mail-vk1-f170.google.com [209.85.221.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F01C606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 08:19:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F01C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VMy3TP/u
Received: by mail-vk1-f170.google.com with SMTP id 71dfb90a1353d-5f04c29b1aaso226738e0c.2
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 00:19:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796890763; cv=none;
        d=google.com; s=arc-20260327;
        b=aS+Q9NII8n8hf2NORMfDsd68xTEI7sidKHVfdUaftzmB78EhTEUFjb0fQsFsCXO62W
         S1bnZDwIsf8hChkVvw9ulx9izEa9buZC20djBG7fopvLKUQqfGwy3QyT7JVTHmbYZi/4
         bnpEQI5gosbafB2oJngbrU1WLsKqb/qV9aC+RSTRwJZbtsaQiugOadNdKiyfeWZNvQ3V
         MB8dXHhPJjAOAcMskqgGRGPVF5YekFtw1G15ExcTjViwPhbgvkUjlorV5S0G6jLCt18n
         jIb5TotAkmfpJoL3n0mtG0RgHzah+nlmp+I3iOmwXgisngx57qHYqu6fP6XnQIXzJrW4
         mrHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=h4xspLyLUxlUFuZl6+nniDGKWBJH/trqqs2G6yed4sI=;
        fh=kQHv0Jzbf1w+58EVXHn/LxjLYaIh2Mo5XA8F6Un7dV4=;
        b=EHKkMDvqauqkchDJwz3Qw/oXBlMTAIkoCYHubN3sJA19oBL13wlztvwC3RMqai8fgG
         i9EdT9CCQf7+2s9ZcFDAWb85KVexMAcCdgXPgnjhLq1Muvu05O1oAO7HQPLDQOEhdDfv
         VCDc901AUSwyBwhXrs669wORgNDTtIWa/mumWyxexmzDaF1mWz8hckox1fP4TUByNECw
         r8Pb11pCuA/8DlX/LZGO8BxBaSDbypaXETN4WjmLwE/Lpg/03Lb2KncBoqS7PIExDWr+
         J7qoOlrdxUDFdtgQowoOLe7TE8YXbJ55pCXFm7sDpYijvC05lfCk/9UfElkPgUYohpAO
         6DzQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796890763; x=1797495563; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=h4xspLyLUxlUFuZl6+nniDGKWBJH/trqqs2G6yed4sI=;
        b=VMy3TP/ujoOXeQ9IgUSQQyQBtUPgFzPZLEDvdpnm4lGbMd+gWg2ET6oUwOr5WoaW76
         pYFpkIXeFmozwFC7kV0KRRnYLS4MXGswK9sx7d7cubnv6gfrOUxmehNHYFsCrkWheFAr
         leQi+g9tsN2dFCVKpTDFWXhH3dznHreRUm14VoZ6U0NE8KegfhPpHFR1to7RO8X8rt8y
         COBVnBUVq/UG8zEy5/mMP1hfTOB8MNMhSfSqo0UKzoKLj4h3NMibrs9f0dlL81SjTFne
         SVviLYKaJh4m2KhxiK0wptPaROPSYpe5fHYp776TjYu4TfWwrjDxN7rzdgeG5ee3sCMN
         2p2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796890763; x=1797495563;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h4xspLyLUxlUFuZl6+nniDGKWBJH/trqqs2G6yed4sI=;
        b=gde6NmzVtzdBmz52lH2EUovBWj9b2mB/ma0YMhMuDce/oRv8NzvtyEcr1bcS0ZnYgH
         r2/UcIK5jq42qIPK+UVd0mR3qM/OPAjo9OIrR4q77elds/CHr6Cu7kKkXWcK84OotL0B
         V8W2EErIVtV08IYtUcrtY+NRb+y/eh7+rgUrGlTWTCDbxBssGYG4rZTkehfNBPQsQU0Y
         uM9HwQQOHp0o0nsUjShQvlKxZIZGekWGd7cYWC8S4/hjJMUmzFI5b1c/zOu+rg21Lr7L
         EN8RzFGivzP0kECEYDcQpZFW5h2AQXdhiUPRcvZcdRe1ZiJ4hNYuPG+WAhXZQIj2VDl/
         HzZw==
X-Gm-Message-State: AB4q+uG8XtwjomZIs1WAn5pcWZoI4+uYE7YEomfeyLaxWWJSgcBwq+qs
	dWxvrrZIW6Qa2lwXJcvK085GHR2jJQNs+9JhSF2+ldIEqb3utmXUGfssHPWAlJqY6ZqVSsRhAdC
	a6ztI38dKjCS7REO05vWps3C9tqNsmsc=
X-Gm-Gg: AZFdTZddDDNPiNBdzGILP6FQqLxi6lCUSLwyV11l+HsMxszJXAB6Y48+vleBLkg0QGI
	WBNIddE7JOte8gJZP8cTUJzQpNxhM+MEKzlTOD65xyPRRNgDSLkthRU3BNhn/aD6kgNxgHy5I3b
	UqiQqrGO6FSS+2eA3Zjoyv46kz2wAq9iNAOz1FhxPgQAQctxPTeZXSyGzVHn0wYMR8eBQorTFmt
	9FvYSDR2Gg07DJGTA5GlA7YyD1jvvu9Praxj0fuZG8GawUtLYnMuhn2suEI2ymCpZcYQqwjvkbZ
	RMoP6m7F9yZ659ydHy2u/fjM5R3343KKk9dsrpjIPO0aVBU3QhQdxtQIW7YHSc6IF/rSuHC0gNx
	6XHH/KkzykJd9qG/MGXdrCkZxSDqYgFDimU6rlP2hEddUFgFWKne+fBtcEwPUgcB87vCbwKKBjj
	ZC5S41ie/gTTcfR2cTfLHZFPyWzPDCWG46biarwXl6lWjQquVAYNTq5OucSM/LMLjigVY3z2K08
	IPCOCZWn60zFXImL8x+zWHtzzchJ7GLNPSipQMAGKwzqvk/Tt9x
X-Received: by 2002:a05:6122:1d0b:b0:5f0:4596:8a3f with SMTP id
 71dfb90a1353d-5f0532cef06mr2991820e0c.5.1796890763235; Thu, 10 Dec 2026
 00:19:23 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205-submit-acx00-ephy-tx-trim-v1-v1-1-ff8d0f6499cb@gmail.com>
 <179686165523.3148.5258650109280079462@kernel.org>
In-Reply-To: <179686165523.3148.5258650109280079462@kernel.org>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 01:19:11 -0700
X-Gm-Features: Aa3M54rqWddk1w82k0t3HzBjn1sIWf97Yq8Db52wP-CgeeLvr31O8gAc1Y-1eCk
Message-ID: <CADvTj4oREHzE6rpTE_h9xU-ONCzY6nq+WLON-tvB+Na-B=-sJA@mail.gmail.com>
Subject: Re: [PATCH net] net: phy: xpowers: prevent TX trim wraparound on
 AC200 and AC300
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, andrew@lunn.ch, hkallweit1@gmail.com, 
	linux@armlinux.org.uk, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, vaksick@gmail.com, 
	linux-sunxi@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 5:14=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wrot=
e:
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
> - [Medium] The patch is titled and tagged (Fixes: 6cc2fbceb49b) as a fix
>   for TX trim wraparound.
> - [Low] acx00_ephy_tx_trim() replaces every negative factory trim with
>   ACX00_EPHY_TX_TRIM_MAX (+7, maximum TX amplitude).
>
> --
>
> net: phy: xpowers: prevent TX trim wraparound on AC200 and AC300
>
> This patch moves the AC200/AC300 EPHY TX trim calculation into a shared
> acx00_ephy_tx_trim() helper, which decodes the fuse as a four-bit two's
> complement value. Any result outside 0..+7 falls back to +7 with a warnin=
g.
> The patch also drops the +3 offset on AC300 and keeps it on AC200.
>
> > diff --git a/drivers/net/phy/xpowers/ac300.c b/drivers/net/phy/xpowers/=
ac300.c
> > index 37e40c16cece6..68534e6f4d194 100644
> > --- a/drivers/net/phy/xpowers/ac300.c
> > +++ b/drivers/net/phy/xpowers/ac300.c
>
> [ ... ]
>
> > @@ -370,11 +369,9 @@ ac300_ephy_ctl_create(struct phy_device *phydev,
> >       }
> >       priv->sys_control |=3D AC300_SYS_CONTROL_ENABLE_BITS;
> >
> > -     /* The vendor driver supplies no transfer function beyond this of=
fset. */
> > -     bgs_effuse_code =3D (calibration + AC300_EPHY_BGS_EFFUSE_OFFSET) =
&
> > -                        FIELD_MAX(AC300_EPHY_BGS_EFFUSE_MASK);
> > -     priv->ephy_config =3D
> > -             FIELD_PREP(AC300_EPHY_BGS_EFFUSE_MASK, bgs_effuse_code);
> > +     bgs_effuse_code =3D acx00_ephy_tx_trim(phydev, fuse, 0);
>
> [Severity: Medium]
> Could this lower TX amplitude on AC300 parts that never wrapped?

Yes, compared with the old driver. On our H616 AC300, programming +3
and +6 gave 100BASE-TX idle-level spans of 106.3 mV and 115.2 mV,
respectively. Even when it doesn't wrap, adding three steps is a
measurable increase in TX amplitude.

> AC300 parts fused 0..4 used to be programmed 3..7, which matches the vend=
or
> driver. With an offset of 0 they are now programmed 0..4, three trim step=
s
> lower.
>
> The commit message says 865 of the 1,694 AC300 readings were 5..7. That
> leaves 829 readings in 0..4, roughly half the parts.
>
> acx00_ephy_tx_trim() already clamps to +7. Wouldn't keeping the +3 offset
> with that clamp be enough to fix the reported failure? Fuse 6 would progr=
am
> +7 instead of wrapping to -7, and codes 0..4 would keep their current
> settings.

It would prevent the wrap, but it would also program the strongest
setting for all four factory codes from 4 through 7. We compared the
three choices on the same AC300, fused at 6, changing only the TX trim:

  Programmed trim          100BASE-TX outer idle-level span
  +6  (factory)                       116.1 mV
  +7  (offset, clamped)               121.3 mV
  -7  (offset, wrapped to 0x9)         70.7 mV

These are single-ended readings at the scope input, not absolute cable
voltages. Viktor independently measured four H618 AC300 boards fused
at 5 or 6. At their factory settings he measured 1.00 to 1.04 V on one
cable wire; forcing +7 raised the level on every board [0].

> The only AC300 evidence in the commit message is one board at factory cod=
e
> 6, compared against a different AC200 board. There is no measurement or
> link test on an AC300 fused 0..4.

Viktor has since tested v2 on an AC300 fused at 3. With the driver
programming +3, it passed 3,000 1400-byte pings at 100 Mbit/s with no
loss, link flaps or RX errors. On a second board fused at 5, restoring
the old setting (-8) caused 10 link flaps in 20 seconds; restoring the
factory setting (+5) gave no flaps in the next 20 seconds [1].

> The commit message also doesn't say whether the measured AC300 board had
> ACX00_EPHY_CONFIG_CALIBRATION_LOW set. That bit changes the TX level in
> __acx00_ephy_config_init():
>
>         if (priv->is_ac300 && priv->use_low_calibration_tuning) {
>                 afe_eq_rx_detect =3D
>                         ACX00_PAGE6_AFE_EQ_RX_DETECT_LOW_CAL_VALUE;
>                 tx_level_value =3D ACX00_PAGE6_TX_LEVEL_LOW_CAL_VALUE;
>         }
>
> So one board may not cover both calibration populations.

Our board's SID word was 0x0506, with CALIBRATION_LOW clear. We also
swept all 16 trim settings with the low-calibration tuning forced on
the same board. The amplitude still rose from -8 through +7. That
checks the effect of the tuning, but it isn't a measurement on a
second board factory-fused for that preset.

> This is tagged as a Fixes: for the wraparound. Would it make sense to mov=
e
> the AC300 offset removal into a separate calibration change?

I would keep it in the fix. Our measurements support programming the
AC300 factory trim as-is. Keeping the offset and clamping would avoid
the weakest outputs, but we have no measurement showing that the AC300
needs the extra gain. This conclusion is specific to AC300; v2 keeps
the offset on AC200 [2].

[0] https://lore.kernel.org/r/CAFhCxo26-PhhA8aGoU7hPq=3DN_yL6DYm-yzCf5x3ArE=
CosAv7Aw@mail.gmail.com/
[1] https://lore.kernel.org/r/CAFhCxo258TdNj_AfUWg2MivaHMw480FnkD7tHGCiUFGF=
Wm+xaA@mail.gmail.com/
[2] https://lore.kernel.org/r/20261206-submit-acx00-ephy-tx-trim-v1-v2-1-d2=
c799a52f2b@gmail.com/

>
> > +     priv->ephy_config =3D FIELD_PREP(AC300_EPHY_BGS_EFFUSE_MASK,
> > +                                    bgs_effuse_code);
> >       /* EPHY_MODE and BIST_CLK_EN stay clear for normal operation. */
>
> [ ... ]
>
> > diff --git a/drivers/net/phy/xpowers/acx00.c b/drivers/net/phy/xpowers/=
acx00.c
> > index cee6c7ff0278e..5fbf384710134 100644
> > --- a/drivers/net/phy/xpowers/acx00.c
> > +++ b/drivers/net/phy/xpowers/acx00.c
>
> [ ... ]
>
> > @@ -93,6 +95,24 @@ struct acx00_ephy_priv {
> >       bool xmii_rx_clock_inverted;
> >  };
> >
> > +s8 acx00_ephy_tx_trim(struct phy_device *phydev, unsigned int fuse, u8=
 offset)
> > +{
> > +     s8 factory =3D FIELD_GET_SIGNED(ACX00_EPHY_CONFIG_CALIBRATION_MAS=
K, fuse);
> > +
> > +     /*
> > +      * The four-bit two's complement trim wraps from maximum TX ampli=
tude
> > +      * at +7 to minimum at -8. The offset can also hide a negative fu=
se
> > +      * value, so check the factory trim as well as the sum.
> > +      */
> > +     if (factory >=3D 0 && factory + offset <=3D ACX00_EPHY_TX_TRIM_MA=
X)
> > +             return factory + offset;
> > +
> > +     phydev_warn(phydev, "TX trim fuse %#lx (%d), adjusted %d; using +=
%d\n",
> > +                 fuse & ACX00_EPHY_CONFIG_CALIBRATION_MASK, factory,
> > +                 factory + offset, ACX00_EPHY_TX_TRIM_MAX);
> > +     return ACX00_EPHY_TX_TRIM_MAX;
>
> [Severity: Low]
> Is +7 the right fallback for a negative factory trim?
>
> With a non-negative offset, a factory value in -8..-1 can't wrap. On AC30=
0
> (offset 0) the sum is the factory value itself. On AC200 (offset 3) it
> lands in -5..+2. The only case that actually wraps is factory + offset > =
7.
>
> The commit message says an AC200 fuse of 0xd "encodes -3". Under the same
> two's complement model, -3 on AC300 and 0 on AC200 are both in-range
> settings.
>
> Here they are replaced by +7, the maximum amplitude. That is 10 steps abo=
ve
> the fused value for AC300 at -3, and up to 15 steps for -8.
>
> The comment says the offset "can also hide a negative fuse value". That
> doesn't apply on AC300, where the offset is 0.
>
> Would a saturating min(factory + offset, ACX00_EPHY_TX_TRIM_MAX) handle t=
he
> wraparound case without overriding negative fused trims?
>
> > +}
>
> [ ... ]
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261205-submit-acx00-ephy-tx-trim-v1-v1-1-ff8d0f6499cb%40gmail.com
