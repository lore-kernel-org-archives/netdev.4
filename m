Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797715437;
	b=ah7iiDkq2maqHDXYgt85ZPd7d3nGRn/3Z4ydgDhTYcly/QgJH27osOdNR6ZddjLvErG6
	 MBYgEy2XXXwKpQQ1Kq3VSeFKDNyjoyZ84AOi+vFFpzayTgYRXWvxziOU6oZEWkPJmGNpD
	 70TG/6B2ECqtR5kEyFqX4XVeiZdcSyyqNQnI6zVwoQ+yYpfYwhtqYBWa3L6RPay6ltzQe
	 gFRGld9v8gkLj+TRdGBhSu7KaWPtfbYg0JkDh75lqZUPBiQUbK0E7Fdh3ZtjG3czZFfeG
	 kOXEFaqyuLV5Ho1LjMj5D16nWH8dC2rghr9Vqn7vIdHz+GsSg7h5YWM3pDkbiDtTs8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797715437;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=SgIrCeJZZb4NvcwK88gYOhJltA2fH3wsxP722acIHBY=;
	b=zVHKHMxDdszMVeojasV6GzE17lP3i5ZmSlDRNTJuHQ3lz11K1E482CpFEqVqGKr3Jfqn
	 L9cytE9U4HSS2uEHacX746I9EU87AB9ouPJq7eFgM4W7cyy2Od29eeqtgz3QvlKayOBwj
	 kiNsLKToefixEEifRNaj1evy2xx0QSautVeNgQv4Pe9+KSMIZ04iCGQJ/RSZ0NLMiZVoL
	 vR17lhTBQk9WW+zTafcitufxI2t7Xs87h/gfoWx4T2SOGrSESWtEeS9y0nw1/5A+pKX9y
	 DusBCm9PANzYJvCFeoqvhaeaiqdXu8KnFi6SNct78SVwORWfIPGV3MDGMW9HKOX4W8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XCqHLSiv;
	arc=none smtp.remote-ip=209.85.222.200
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DF48606A32F
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 21:23:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DF48606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XCqHLSiv
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94b075c37d7so747931285a.2
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 13:23:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797715436; x=1798320236; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SgIrCeJZZb4NvcwK88gYOhJltA2fH3wsxP722acIHBY=;
        b=XCqHLSivkgVnk/yRBu6eBUII39gvKPvJPi3aUS3Gv8noi5tBqkwiEK2nOqqA0As9hX
         co9kIJ+5xJAXTciMZkuXBzFcnQPqIg39MSUc1B4vAtX9AodzNm1gCpCJ/G7GcMeSqitC
         XJywu+QfcCokKvW6gYcAAm6j+JaaXoAX5Ab39+dQ65c5jUsDTu5rluCamoOTvxZCgZvg
         CZCjx0cTxCHjuxb0qvgjdr7AHJG/V9glKpZX0qC24kSse1zNp0u6f3H5PUN+aTEuD6Bf
         241/WzwtqSyuEIthjkPi+J3kMSoNXtpO/Eah68lk9Otm5Em/JA4E4+U7HfY5528NKH0F
         ueBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797715436; x=1798320236;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SgIrCeJZZb4NvcwK88gYOhJltA2fH3wsxP722acIHBY=;
        b=g+TBXatBC8XYqf2Oyxfhg3qM/5bY9gg8oguu5G+YBMJWWjDlHOglR5zCICFbh4GqFP
         mC056O7+pMtjbz3beAIBySJWrTR8HKUHIYA7NfGK4xcTBVOncbtl+FlUoQ657WyWZL9m
         1LXaY3TjqyiIwYnfLoKjYBn3C9HwfWLtjyLZtAKZcZe5p7rWr9SkffBxEhYz1OtBhya7
         fQWPrZs2y1vUTW9Y436TZc5jkCt5YSDf9X6Brluq7ic7Z8KWvArtotrvMCaw5dUSJa1L
         BYtb0fy/K+uqI3UHUDypxzMHsCYz0TCOM9bMKvKB5UJhqXYbneS2LH504uMWzyqxHxhN
         WvVA==
X-Forwarded-Encrypted: i=1; AL+hErGnQY17evWG9cOJrzR94tihnv9QpDxexCrrhBDqQV28spvUrxScD1c/gGwM42Z7tNa60R+ihk4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHlp+0Xe7dZCVMii7OzPJ86Zdq++pvN1JRLQ6mHFcI09o49haA1
	7tnwLDk3tkK8cJ2zhpBEaLudgUMl/8iUTqomeNwBF2HGcFqK9F7SrpHszjoWBa+ZZpKcf1eJW4Q
	Pryg25tH1oQ==
X-Received: from qkaj5.prod.google.com ([2002:a05:620a:a45:b0:94d:4212:406a])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:444a:b0:94e:49e3:b2f2
 with SMTP id af79cd13be357-951ddf94b6emr508102885a.71.1797715435960; Sat, 19
 Dec 2026 13:23:55 -0800 (PST)
Date: Sat, 19 Dec 2026 16:23:55 -0500
In-Reply-To: <179746423748.3147.12737221103205365881@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214-phy-mscc-mdix-v1-1-244db579f20c@solid-run.com> <179746423748.3147.12737221103205365881@kernel.org>
Message-ID: <willemb.129a6e3851f01@google.com>
Subject: Re: [PATCH net-next 1/2] net: phy: mscc: don't disable polarity
 correction in forced mdi modes
From: Willem de Bruijn <willemb@google.com>
To: netdev-bot+sashiko@kernel.org, josua@solid-run.com
Cc: andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	netdev@vger.kernel.org, paweldembicki@gmail.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

netdev-bot+sashiko@ wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
>=20
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 1
>=20
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>=20
> - [Medium] The patch also removes DISABLE_POLARITY_CORR_MASK from the
>   auto-MDIX (else) branch of vsc85xx_mdix_set().
> - [Low] The commit fixes a user-visible bug but has no Fixes: tag (and no
>   stable Cc).
>=20
> --
>=20
> net: phy: mscc: don't disable polarity correction in forced mdi modes
>=20
> This patch removes DISABLE_POLARITY_CORR_MASK from both branches of
> vsc85xx_mdix_set(). Polarity correction then no longer depends on the
> MDI-X setting. The goal is to keep the link working in forced MDI or
> MDI-X mode when the link partner has inverted polarity within a pair.
>=20
> > diff --git a/drivers/net/phy/mscc/mscc_main.c b/drivers/net/phy/mscc/ms=
cc_main.c
> > index e8b0f64377955..95ff53b531526 100644
> > --- a/drivers/net/phy/mscc/mscc_main.c
> > +++ b/drivers/net/phy/mscc/mscc_main.c
> > @@ -231,11 +231,9 @@ static int vsc85xx_mdix_set(struct phy_device *phy=
dev, u8 mdix)
> >  	reg_val =3D phy_read(phydev, MSCC_PHY_BYPASS_CONTROL);
> >  	if (mdix =3D=3D ETH_TP_MDI || mdix =3D=3D ETH_TP_MDI_X) {
> >  		reg_val |=3D (DISABLE_PAIR_SWAP_CORR_MASK |
> > -			    DISABLE_POLARITY_CORR_MASK  |
> >  			    DISABLE_HP_AUTO_MDIX_MASK);
>=20
> [Severity: Low]
> The commit message describes a broken link in forced MDI or MDI-X mode,
> but there is no Fixes: tag.
>=20
> Both DISABLE_POLARITY_CORR_MASK lines in vsc85xx_mdix_set() came from the
> commit that added this function. vsc85xx_config_aneg() reaches it with
> phydev->mdix_ctrl, so anyone who forces MDI or MDI-X through ethtool hits
> this path.
>=20
> Should this carry the following tag so stable trees can pick it up?
>=20
> Fixes: 233275ecf3c1 ("net: phy: Add mdi(x) support in Microsemi PHYs driv=
er")
>=20
> >  	} else {
> >  		reg_val &=3D ~(DISABLE_PAIR_SWAP_CORR_MASK |
> > -			     DISABLE_POLARITY_CORR_MASK  |
> >  			     DISABLE_HP_AUTO_MDIX_MASK);
> >  	}
>=20
> [Severity: Medium]
> This hunk also changes the auto-MDIX path. Before the patch, auto mode
> cleared bit 4 of MSCC_PHY_BYPASS_CONTROL, which made sure polarity
> correction was on. With this change, does any code in the driver still
> clear that bit?
>=20
> After this patch DISABLE_POLARITY_CORR_MASK in mscc.h has no users. The
> only other writer of this register is a read-modify-write that just sets
> PARALLEL_DET_IGNORE_ADVERTISED:
>=20
> drivers/net/phy/mscc/mscc_main.c:vsc8584_config_pre_init() {
>     ...
> 	reg =3D phy_base_read(phydev,  MSCC_PHY_BYPASS_CONTROL);
> 	reg |=3D PARALLEL_DET_IGNORE_ADVERTISED;
> 	phy_base_write(phydev, MSCC_PHY_BYPASS_CONTROL, reg);
>     ...
> }
>=20
> The accesses in mscc_ptp.c read the register and write the same value
> back.
>=20
> The bit could already be set when the driver binds. A bootloader or
> firmware could have set it. So could an older kernel that forced MDI or
> MDI-X before a kexec or warm reboot.
>=20
> If the bit also survives genphy_soft_reset(), polarity correction stays
> disabled in every mode, including auto. The link would then fail against
> a partner with inverted polarity. Before this patch, auto mode recovered
> from that state.
>=20
> The commit message only mentions forced modes. Would it be more robust
> to always clear DISABLE_POLARITY_CORR_MASK in vsc85xx_mdix_set(), which
> turns polarity correction on regardless of the MDI-X setting, rather
> than never touching the bit?
>=20
> >  	rc =3D phy_write(phydev, MSCC_PHY_BYPASS_CONTROL, reg_val);
>=20

PTAL at this Sashiko comment

pw-bot: cr

