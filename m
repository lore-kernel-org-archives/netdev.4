Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.222.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797437516;
	b=gu4jBX7QfDf6vtgfHWffo9MpTitSMplcnwYqL8X4IxfWCk8RB4pCX5jKkay0prGKKkVN
	 AEf8Mb1E8ib8rVrhVXo6Mt/E9GUgxvX3N1YSCMc8tOBeb0DnesnNeB6z61gU/lac+rjY2
	 iVZT5vGzY7fWna7H5Ur0LwfnAkYtQs/wXCHxeTO6SlKEvCngFcrkFN5lAZAgKegnPejFU
	 XSPK/dBjiA08w/zrMRCmhD4PDCtn+ydAZvvATexjXj8kEj/s5gai4AkCeACuSn9+FUUyv
	 QIelTbtdox5MlgQr4YlSZI/DlX1DiwWnHfNmZTFN1pqrNXnWCRrB+YCpcPJe4pYKYkA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437516;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NBFheaBp/3zCJQ2rEwftp6XbSNRhPj+WEOEJtHtzzLI=;
	b=kn93Y4lKOBbTWOLaGne1ml63I2QTUcTksI5miV3RfnNmC5VAiVKEBL7NIShK9m2vgcky
	 iY8YRBySLibbEgiMuxq30Gx8F10WvZgAl0R4bqlY7JwRwXdMhFLskygFkNT/ZsF97NZtI
	 j/beng6QildQH+QunSbnRR+SJL1OfmurnKqcqQ7s/I6/X8MM68ZjnDzzKunVkYm+e/CVu
	 MwSANSqrVUpL9hYR/qtr95xqyHVFm5hdcjg3EOEK8q50Mdgv8RMNUJY0if+c0UgUBMat+
	 7e/CrkqTROf9J9C2m2QUoJMLLHioOBve7bw148nY8gOquUz7C9ZLSBfdpS+FiMaAcKw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zVbVro1T;
	arc=fail smtp.remote-ip=209.85.222.46
Received: from mail-ua1-f46.google.com (mail-ua1-f46.google.com [209.85.222.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A50D0606A322
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 16:11:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A50D0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zVbVro1T
Received: by mail-ua1-f46.google.com with SMTP id a1e0cc1a2514c-99e81f5ec91so928598241.2
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 08:11:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797437514; cv=none;
        d=google.com; s=arc-20260327;
        b=kZZHICyqA9zudzeTrFtAmw94x13zc+THVP7AlRouYjUmnPgYjblg20IyhC1OneJm75
         pYEPcrUR7F9ZX8ywK8Gl6zviJdorrw10G1CxwlbU+j26QARDD6+qXGMJMAm6CNwpfTya
         UcpW9dBWY7TylsKLXD4nN4XXD1zU/Bz8Ea2q71wUwDPq0kOZbbCYUtCkqqsL65MZW8bu
         2CHg5aJ6SCt1CRWYgx7QXM8oEj6L6I5F3HP9CRC1idX9wF0pAE1wB639Q/b2O3al4Gql
         3NpYkWWzFX9vrzygTuibtfksuK2bGy1DEul68SMFlThUJUS7/Uzp/fwPrsprbDc953JS
         Ofnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NBFheaBp/3zCJQ2rEwftp6XbSNRhPj+WEOEJtHtzzLI=;
        fh=g+GXug3q45oakddm6ke/B6HQtChEP+r+i0lBcWWgf5s=;
        b=lwAL3VoUwnbO5qKgPc0FtthSfIwNfR4u6VjY83eY0DWbTW3K00GI1ddvZq/kj/oG4p
         +DWnKGX9n9jS7eVkiks9w0+PN9Yv7hpUdIbe9vb1oqZIvsbN1cWDi+/5t1v4KmIK71tQ
         sCy96Jc3784PcfdUGoaez3iz7VoXhNqK60O0Qevloqq/elwl6/HxgX9l7md6LrSqlCB+
         Ur2wuxFEZYTbxUhTx7YAISfJQxyM8Nam2DgS9Fp2EOAchaey74B4b16YXxIJa/t7RWVt
         aQRiQ4c+/Vvh2xMYwWgbdkseKb5AWaK6SOzQgAnxN9H6+v5fYlQ5S82VpdIPr2W6xcyV
         octQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797437514; x=1798042314; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NBFheaBp/3zCJQ2rEwftp6XbSNRhPj+WEOEJtHtzzLI=;
        b=zVbVro1TLhc9MeUXgLZIX22mDGfTrkeVklqmEzkY1LLmg/qVcYqWK4EMXq6QHhLJVU
         +E5LV3yt3dnwiZq78ZWp9R/Q7gd4OlZOyykM2B+Q4Qe7LCx9GpdP1oIr6FPN6sQ3NNsA
         LKZiPMHNBvLfk3Fhox1ad9GNz8IJdbBm3S7f+Qr79M2roAgYzfg3dzoDOhUMFDXAnkpA
         MUI9gExBSlPS1ejYbCxaC9HW8mMtrnhrzmVhp5QBIqaWURlShDyVr30V/l07uslP8wke
         4ef9bG6UeEvja+Dof9gcokf5hRfoDug7sLQIxldZHnYsyLnH7mXeURVsFUAe5y/+3OKN
         0AuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437514; x=1798042314;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NBFheaBp/3zCJQ2rEwftp6XbSNRhPj+WEOEJtHtzzLI=;
        b=1MUBtNH5jxLa8OUiDKjh2hP9FJiMeoB5dY7zcCC7Bq3Bu2COVsTCmq33dJeT2SI60D
         SRsy45vXRnJdmSJKimBeKOyMUa28ueU03xzRHQ5BPt5b86Zt4AGWcaGD8QJDG6elg1ft
         JosVVcShLIEw4Qz58n1b83yTB1aH7sAY4Dgkpcmh7b5nH6f2qS99gegtPVJ7wNDxwPOl
         +nljiEHKzFNDSN8umox6x3fMk0SgvsQKV/K1DoK9CTJtV9r8Zi+9RIVGC1i/tATVoYDk
         xRcpW45FAraPkt6FZWLL3DeapUY/saRgDTPXAhyfufHu9aeVI+bHnwI1lb24DO3+qsG/
         WFCw==
X-Forwarded-Encrypted: i=1; AL+hErHstzIcvEijrnT4tgApdXShbFrbAJDJSzQ0K7Z/8AVeuApH1ZyxMcKHGaSfebQdGd5OFOdO/Ak=@vger.kernel.org
X-Gm-Message-State: AB4q+uFhjGxMKYOeK1cqsKlc39p4YyEyEzLyMnM5Z4woJvGG35MhyIWO
	pi0dYcMeJHo+eSxF8ze2XTOpbuiA/BH96VVG1j7HMb4yXFFN0/NmM8bcpmCmU6SWAnH8w0r6AG0
	DGNduxTmdBkDSxX8HX3BIOycFImF2KrU=
X-Gm-Gg: AZFdTZd2PFOYK13zhzaJEtVHo1JlwDaHqIMkEid6qbG/KFDGd73dTvkMs3nC8cclwgx
	azmKa9mdnK5BTD6qvhtuT/z1RYTxZJjiNBBaeLA8jdrWavhyVkB74yz0tAjCh638GmTYcv6U986
	kzeim2wGQAWByVtMi9J0/MBwPkDAeP4paboKh3ItaSRxTg1pita27u71REexJgpD82wWREYGbA+
	sGQ/4agwF9D60aLKGvWFD25N6AaNtLmESUq8y6NHPNBy+nqXcXi9UpTksJAf5w/gxIgou/vyS1T
	lSBmUsXHUmsV5JnEMziAEPpnaL+V6ZHvpRi9ULFUt91qq+g7y983g9FeWke76vlBijN3TZNCa5c
	fu8qkwEj7hL/B3QLbNFoeGFMTfOXzVbkqasNo3KdtqOTmPmFXLQ5/zwChFjMPtNk63jB89QbtzM
	XdMP3w8gzXn6XLIn7OpvdipT46WScOYeI3sg8HvBNltL9DVW1K8IJBgksFfjBya6qUEqSoqEmi6
	BBChrYdBzLHaov5k1aBqGZ9fMOfy/Qd4XGbhXsR2FJVElC5bxL+5T0jBEKMGoIlYB0VhxUZPQ==
X-Received: by 2002:a67:e7c4:0:b0:7cc:26a8:e726 with SMTP id
 ada2fe7eead31-7dbd2622c4fmr1208306137.26.1797437514493; Wed, 16 Dec 2026
 08:11:54 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-submit-acx00-phy-stats-v1-v7-0-d32bb6de5669@gmail.com>
 <20261210-submit-acx00-phy-stats-v1-v7-3-d32bb6de5669@gmail.com> <8454f306-8224-49fe-83a3-e30460462090@lunn.ch>
In-Reply-To: <8454f306-8224-49fe-83a3-e30460462090@lunn.ch>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 16 Dec 2026 09:11:42 -0700
X-Gm-Features: Aa3M54q3YTOX-okNYLS95h1e9VsbKfq-RRF0dJYcm30Q3gIfrfCTDGGyCvcPclg
Message-ID: <CADvTj4qJHTZ2ZLdYda4wDqENgt46TUw7PEjARsRjPovvpQGFcQ@mail.gmail.com>
Subject: Re: [PATCH net-next v7 3/3] net: phy: acx00: report receive statistics
To: Andrew Lunn <andrew@lunn.ch>
Cc: Heiner Kallweit <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>, 
	Willem de Bruijn <willemb@google.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Oleksij Rempel <o.rempel@pengutronix.de>, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 6:33=E2=80=AFAM Andrew Lunn <andrew@lunn.ch> wrote:
>
> > +static int __acx00_ephy_update_stats(struct phy_device *phydev)
> > +{
> > +     struct acx00_ephy_priv *priv =3D phydev->priv;
> > +     u32 counts[ACX00_NUM_STATS];
> > +     ktime_t start;
> > +     ktime_t now;
> > +     int oldpage;
> > +     int valid;
> > +     int i;
> > +
> > +     lockdep_assert_held(&priv->state_lock);
> > +
> > +     if (!priv->stats_active)
> > +             return 0;
> > +
> > +     start =3D ktime_get_boottime();
> > +     oldpage =3D phy_select_page(phydev, ACX00_PAGE_9);
> > +     if (oldpage < 0)
> > +             return phy_restore_page(phydev, oldpage, oldpage);
>
> I guess this is LLM induced. You should consider that
> phy_select_page() either works, or it does not. In general in Linux,
> if a function fails, it should clean up before returning. So either
> the new page is selected, or the old page is selected and there is an
> error. Just return the error.
>
> The LLM currently does not understand fatal errors, there is no
> recovery, the hardware is dead, which if phy_select_page() fails is
> what has happened.
>
> In general, don't make the code more complex trying to read with
> phy/mdio read/write errors. If it happens, the hardware is dead, there
> is nothing you can do other than return the error.

The phy_restore_page() call here is needed to release the MDIO bus
lock. From the kernel-doc for phy_select_page() in
drivers/net/phy/phy-core.c:

 * phy_restore_page() must always be called after this, irrespective
 * of success or failure of this call.

phy_select_page() leaves the MDIO bus lock held even if reading the
current page or selecting the new page fails.

When oldpage is negative, phy_restore_page() skips the page write,
releases the MDIO bus lock and returns the original error without
performing any additional MDIO transactions.

Returning oldpage directly here would leave the MDIO bus locked.

>
> >  {
> >       lockdep_assert_held(&priv->state_lock);
> >
> > +     /* Even a failed power-off can have reset the hardware counter. *=
/
> > +     priv->stats_active =3D false;
> > +     priv->stats_valid =3D 0;
>
> How can a power off fail, in a non fatal way?

For example, both ac200_ephy_ctl_disable() and
ac300_ephy_ctl_disable() can successfully shut down the PHY and
subsequently fail in regulator_disable().

The existing acx00_ephy_suspend() error path attempts to power the
PHY back on and restore the link configuration before returning the
suspend error.

If that succeeds, the PHY is operational again, but its hardware
counters may have been reset. That's why the previous counter
baselines are invalidated before attempting to power off the PHY.

>
>         Andrew
