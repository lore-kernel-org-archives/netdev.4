Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796806277;
	b=FdeUomFBLQ7Xxmik4Kdg2Sh+fBino576KY+ltngxu1zkNx+2SOrFtV8dMAeHtAoxU2XS
	 d9dHF95ATF/qQZaGa6z3LU+kQJfYYwnjkJyXEyWGIcYNfqgKyqO2NfP04f6GD07nZS6JA
	 +8x1rqhi97QAyD6vWy+PperTceO5V0U8gXZZ0muEgKSjawBEEL2xIuhYUja6GepO4PwKz
	 32wkN9VbFtdAzsOYCGO68DO/LxRSUcPUVSS8HRK2BjP0iYA0uYNIfpcnHW1lDaagYgUaJ
	 nA/4NA++bBef+CNXkCl2n3/r1oDwo+SPANSUxV3AvbxNek8lLB6FGSkZ8WtRRdISwRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796806277;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=B33/3Kdifnti0CLdZoNYV7wnxLEmlwiRKmJKSRCQZlU=;
	b=F4kJi04GwSP+6059lW0SEuboCJLXwuVGE7D0G+19KFG0+jXD3BVw1oFghzQpjS/eWnIk
	 jzPb7zShinHwqNZ5Xy8XJ6MNbyUg8WT0Yxreq+4SdmMpOvS4FoSG2u+eo8MIyxrsKm0Ue
	 khWpzpFMBM/00VMd2buPPwVa+FEKFWkSuKedLFHXRyIS/hkCyVa2zqnyz1AvMKTlDl8UF
	 Ejqz/92rNkAQr1IgFvDaUM0DiQJJxpC0/BLLu1nUhbw48T76ijhZs23mi+lEqi4YZeg/P
	 Lyhja6507e93nH9bSsOWx/9LcRCmYhc/pHea1nNvPq/AplOJWyrwrc6O63swjgfiI7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R3hAJisS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.52
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E854E606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 08:51:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E854E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R3hAJisS
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-91f0274f88cso6937916d6.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 00:51:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796806276; cv=none;
        d=google.com; s=arc-20260327;
        b=Z0HzBSbe/1DGMGela9AuyzV6KmUxlrKAyYLodARZwrcVjp6K+gNqrs4h3c2z0I30c7
         JyYRV9y3wgAPOVufo7WfaRmYqmHAsKab53vBeB8JtqDnD6KqF3h7Vu/z0EFLxTRo1CRL
         mJ5MtpADLYLW42pBemOGhjvSEYXeiM8/VwDS6nPqiCY9osVifVNF4NkQ8XKgIf585cwc
         7aO4llMw8U/u9VAjCovelETDMMndmXip6LmWlwW5uAOuZp2L0j55fSk8Aq414TtmV2gC
         KUubkN6g7bhS+ad/KXPWtDsZnlnfsqIqawNkWFUE05tSLSPiG1n7a+Cu25gl2RYPyIwn
         wyTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=B33/3Kdifnti0CLdZoNYV7wnxLEmlwiRKmJKSRCQZlU=;
        fh=bzmL3LeJUevuACkpcIKztsETa4n51n7xJnNYrjkD4W0=;
        b=O+Daq9N6eDvbhFMAlzOp5RyM6OcqpscEtiabe09Hy5D/V7blv4qIZrhtoPJ3kfjHOF
         UwKReiQdcuwMvBWSAmwBgq+K+fF86TioFTzxnw8gzkSdg3+tBupu4nn3lBaxmAY274ZO
         wfBVKLWGNvWOuBUv+kmOBpSPacWQhvanNLyz6hp5Petp9GCOuhnhjFW6LI1TjV6B7JeH
         Z5pkvwJdYtNy1w+GkdQRKmfOnzO6n7iVw11Fb28kIvBsI/KDiLH5vJlR1GZ5peRO2acM
         xHaiWiwW4B95Whwb0OpaK4L88Fiu5xFYaBvzb/5KLLLGjGZ6apV4lSDYN6zA9j8ZzUFP
         IRnw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796806276; x=1797411076; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=B33/3Kdifnti0CLdZoNYV7wnxLEmlwiRKmJKSRCQZlU=;
        b=R3hAJisSgnpEQMFjeOdAWAI0QgmetoKBr8FspUwGYdXDdY+ramsuy0VhZp4CEvCbSF
         fcU1TYvzztfbzuVT10fcknh+OWAq9905WkJaUXHLzh0a7ZBV/Jukl4KMtHzjQ9G4951z
         grMc7lzGKZnhZhS/gzYUsso9o3GOv/pQoRHR6WIt8MaeRECAUWzVjKZysKQ+W3lXnCoV
         LYFX5RvPPUwMvITffyJ9jZp/hg69tr6FG1URViNYWbDq2GTJxoAaqqPK8KaGZi+XF+Qz
         MR0lo9MM3Qbg1rmKxUSNE1kQ/K2SfnTbK0AhuS+CHM7pztK3sn70gV0dgObHAL1xMbSx
         H16A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796806276; x=1797411076;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B33/3Kdifnti0CLdZoNYV7wnxLEmlwiRKmJKSRCQZlU=;
        b=lehjJlq4fSMwvd4qxxdnuPs/20kR+qTuBNzvklv/cr8DQw8tQGy/zJWUFsDUnE41Yi
         VdorLHRk9iLvxHjkmPlCg8K8zxQZV4L3xoevdfNi3A/75yQr9uBL4tFItH2YvHCZdCU8
         EE0wuDGCYKJRpgkbkMgdVk7ubbrf+y4jCwuE5Ju3j1GgaElKOYDMsIqJP3gAOl9U5bY+
         CLUsLD/LXMeKOEG42ZGd8ISOfJ9sJO4UJeARj5ldnZa3QyxYd1UnGw8BVZNAcaUkIqCe
         6d77RnJwRBNi4QFtP2xycl5qt4yEnn6jAXE1eQx3BfWSq3QVZP2mWfOa8KhnUYWOCZKh
         DF+Q==
X-Forwarded-Encrypted: i=1; AL+hErEl5hdSB/ee9+/drCMz/U8w8Qnl6I9J/y4yms0Lt8IOhAe0ZCI0nplCzMiO89hXoZc2C+3sWPE=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6Bsush7oxXKiZWhJrAblNVSkPxTXpLfim5+E8/JmW2AWE4jmZ
	SzVJeBpNI9RQQspfb/c7NsA8QmPADSAkCFy7jvkbGbQTYe2zNZAT6ExCiH4nwlwmL8vD4kh/sEV
	/yvrfaXn8jxnvntSM+bkQ3bn5BPfyG9w=
X-Gm-Gg: AZFdTZf+UuUmIcMSUdP2XLFF/rcLLSzN3iM6HYlPTWwTzsOGB+zjpX+sfDwJUynSp7o
	RKApGABMwCsAU5XylbbkY00ahlHBZviDF9QV/AvxsFGvbEN/oGb2AKdCnBm2G3IyGFUUktPvykN
	CCtLVkWxcnBnRxOr1aRYnRAAS7uhDm+ElLRQ/GI74rVA0bsG5P2D/RE1BcP8A8DmWNRzoaNS96h
	0IaUDT2OMDtQOoRb7FGwvQ2eHU+xXEt+kMznECI2MebNxvK7WB1Gy1Vul7ScE4XLIyzvKr7udAV
	RCpP6zEXsSUI6CuA5+HPGMPFxbm0y56kThdz5iO2Nq6N4UkXJqPDLTJ+WT0/cTP/5JLZ0TkRueN
	3bLkiuiA8LNblI0m6omWCgS0fPbKEnzYy2vQE
X-Received: by 2002:a05:6214:2a4d:b0:921:e572:ddb9 with SMTP id
 6a1803df08f44-923c370460emr24491256d6.40.1796806275527; Wed, 09 Dec 2026
 00:51:15 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207080058.1529334-1-zxyan0222@gmail.com> <179680331364.3148.9003989757012024433@kernel.org>
In-Reply-To: <179680331364.3148.9003989757012024433@kernel.org>
From: zhu xin <zxyan0222@gmail.com>
Date: Wed, 9 Dec 2026 16:51:03 +0800
X-Gm-Features: Aa3M54qk1i_xsFsi-YbnkUAlVWbWY-rMfzeisJQz3ZveNnErUPh5-m8ayejzvL4
Message-ID: <CAP7veTKXE2VtRs5qPGQCNvMdprNB5ue_-Q=hEMb6+LL321AGQw@mail.gmail.com>
Subject: Re: [PATCH net-next] net: stmmac: enable the XGMAC CSR parity checker
To: netdev-bot+sashiko@kernel.org
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com, 
	netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
	linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Wed, Dec 9, 2026 at 4:01=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wrot=
e:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] The patch sets CPEN (bit 0) of MAC_SCSR_Control at MAC offset
>   0x164 in dwxgmac3_safety_feat_config()=E2=80=A6

- The DWC_xgmac databook revision history lists "Automotive Safety Features=
"
as added in v3.00a, and the ASP field's reset value is 0 whenever
DWCXG_ASP_ALL is 0 (safety package not selected). A 2.x core therefore
returns early at the `if (!asp)` check.

- For XLGMAC I don't have a databook to confirm its register map, but the
same function already enables FSM parity (PRTYEN), FSM timeout (TMOUTEN)
and data-path parity (DPP) under the identical ASP gate. Those have been
applied to XLGMAC and XGMAC 2.x since commit 56e58d6c8a56 ("net: stmmac:
Implement Safety Features in XGMAC core", 2019) with no per-version
handling, and MAC_SCSR_Control (0x164) sits in the same 0x150-0x16c
safety block as MAC_FSM_Control (0x158), which the existing code already
writes. If the ASP gate let a core without the safety block through, those
existing writes would already have been hitting the same non-existent
registers. CSR parity is therefore no different from the already-enabled
PRTYEN/TMOUTEN/DPP and needs no special treatment.

So no additional version/dev_id gate is warranted; the ASP capability check
already selects exactly the cores that have the safety registers.

>
> --
>
> net: stmmac: enable the XGMAC CSR parity checker
>
> This patch enables the XGMAC CSR parity checker in
> dwxgmac3_safety_feat_config(). It does this by setting CPEN in
> MAC_SCSR_Control at offset 0x164 for every ASP configuration other than
> the EASP-only one. The commit message says it was tested on XGMAC 3.10
> and 3.40 cores.
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/driv=
ers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> > index d5bcbd6dfadf0..3aa61e37a9f29 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> > @@ -889,7 +889,12 @@ dwxgmac3_safety_feat_config(void __iomem *ioaddr, =
unsigned int asp,
> >               writel(value, ioaddr + XGMAC_MAC_FSM_ACT_TIMER);
> >       }
> >
> > -     /* 5. Enable Data Path Parity Protection */
> > +     /* 5. Enable CSR Parity Protection */
> > +     value =3D readl(ioaddr + XGMAC_MAC_SCSR_CONTROL);
> > +     value |=3D XGMAC_CPEN; /* CSR Parity Feature */
> > +     writel(value, ioaddr + XGMAC_MAC_SCSR_CONTROL);
>
> [Severity: Medium]
> Does every core that reaches this code have MAC_SCSR_Control.CPEN at
> 0x164?
>
> dwxgmac3_safety_feat_config() is used by both dwxgmac210_ops and
> dwxlgmac2_ops. In hwif.c those ops are bound to every XGMAC core from
> DWXGMAC_CORE_2_10 onward and to every XLGMAC core from
> DWXLGMAC_CORE_2_00 onward.
>
> The only gate on this write is the ASP capability. There is no
> synopsys_id check, and the testing covered only 3.10 and 3.40.
>
> On a 2.x XGMAC or an XLGMAC core, 0x164 could be reserved, in which case
> the write does nothing. If it holds some other register, bit 0 of that
> register would change silently.
>
> If the CSR parity block does exist on those cores but expects a
> different programming order, could the periodic safety read raise CPI?
> Here CPEN is set after stmmac_core_init() has already written the other
> CSRs.
>
> CPI reported through MCSIS is always handled as uncorrectable:
>
> dwxgmac3_safety_feat_irq_status() {
>     ...
>         err =3D (mtl & XGMAC_MCSIS) || (dma & XGMAC_MCSIS);
>         corr =3D false;
>         if (err) {
>                 dwxgmac3_handle_mac_err(ndev, ioaddr, corr, stats);
>                 ret |=3D !corr;
>         }
>     ...
> }
>
> stmmac_safety_feat_interrupt() then calls stmmac_global_err(). The
> restart path is:
>
> stmmac_hw_setup()->stmmac_safety_feat_configuration()->
>     dwxgmac3_safety_feat_config()
>
> That path sets CPEN again. Would this cause repeated interface resets
> on such cores?
>
> The CPI bit has been listed in dwxgmac3_mac_errors since commit
> 56e58d6c8a56. The neighbouring safety registers at 0x150, 0x158 and
> 0x15C are also programmed on all of these cores without a version
> check. Both suggest that the 2.x register model includes CSR parity.
> Still, nothing in the tree confirms the 0x164/CPEN layout for 2.x XGMAC
> or XLGMAC.
>
> Could this be gated on a minimum synopsys_id (and the XLGMAC
> equivalent)? Alternatively, could the commit message cite databook
> evidence that this register exists on every core that uses these ops?
>
> > +
> > +     /* 6. Enable Data Path Parity Protection */
> >       value =3D readl(ioaddr + XGMAC_MTL_DPP_CONTROL);
> >       /* already enabled by default, explicit enable it again */
> >       value &=3D ~XGMAC_DPP_DISABLE;
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261207080058.1529334-1-zxyan0222%40gmail.com
