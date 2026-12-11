Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796980224;
	b=Y0YjQq5NWuNEKuKg/DocOPXmfK4VWMxMS+2j5fs85GKjdP/vS6P8z5qV6M4GODcH8JyZ
	 VyBsdnSHTRVhckmAI2JY3pj4bjGTMuM2VhUxsFnpoXKWPdQznstPiF85wwrrYEsaNQW2/
	 Ge2AF0uc12zSYGk86NpC+i9v1MFndNtCxuT91mJeIrpI2UshjIBImvD5DAGiwM1EGZqV5
	 OhSr5zsm1NDm8QlhKtbsP0L94yfr/lfyy6XR8TUWIv9prUVapIBcwkMAgo5yRGxKYe57P
	 Pep2tuKsfaTNfhMBqTLNUMkQWolZRjPdBVqvQnoBw4FxEHptYzKWmivybm28nrTw4+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980224;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Z1KNvsz3+5vhbyEriJD1wW1nrN6Z/BAQgoNlxzbD1Xc=;
	b=tyJAVggzvfA8Sql5ZTpw5VK3A2aebg7rX9bFZNqetI93kefHRqwueqzPVXUEnf0T6vwK
	 rArxXXYEQnuAlYKW4ekuNTGrjwaDT3OLlFz/QaqHLsEMwc8gQ/M5skgb0l808nI1QeZrU
	 dlD93N7djIU0sr1gxg1OWaaQMdAp3kqZ9h0WCyVPdDJNVffYT74Iz69h3WdKfq+mEYbIP
	 g/B/Q2gZvjf4J4LItCCVt7Bnrehm0ltic9r4AStFG29p6NmjGcuVc2yX8yIpVZ8go3fx/
	 vPHbgG7IyAf71gFHz9syvtIzdchwmidTok6aK/1ty2PhkTXLPtQuuODqgApw4FAclow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=NADDQJKI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCC63606A31D
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 09:10:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCC63606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=NADDQJKI
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c5587af3de8so74698366b.2
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 01:10:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796980222; cv=none;
        d=google.com; s=arc-20260327;
        b=fysF99PmG0srT0Q3OMGmK8nwOQug211LYb2GJSgF9SLkfdOZl5gG2QQyAEXWHHMkbK
         NY0KC3V0QHmu5vHfxBfhdnj/wnyn2x2JqfsM/FGyJez6fW5zkZQ4bXdNv8VZ1W3f/LtZ
         IFxaH5R9dTI9jTNNJFLMW4KWXmg4HlJa5cbULnNxjiJF0NOHfu8F4UcLF9wrV4+Enr2r
         Lbj8LWlj/cpE40xONLhqyJY62edyzFECephHmIq0Mr8OzaWKDCHnBt6hY20IarA7Ahgt
         vA4Ff8mo+0epfF2DF3Ok0bnid17BtakR5jGThsTC/gvAyuMa6HsBCkXLYBnl4/XNhCgL
         hQ9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Z1KNvsz3+5vhbyEriJD1wW1nrN6Z/BAQgoNlxzbD1Xc=;
        fh=xSCziF+Sv8qkvCNPitPnsHve0x7FxpQq6wIGhLcKGJQ=;
        b=kXd9j6ZLbXBPxbeq1nLVTxW5+1vMx5DfwFqquG3SySK7XK7eRPtKYx1D6bd3dygD02
         dQBDgEI2GxTXSwPtl2BfGAFFcavWzLxRs4gQFP5ZOMfNrhRmUCIqu4mJJmbMfOBT0Tdq
         1IhI/AHmHGvwvnR0jPfR4jcfHG0UEk6UlzrLBxP4BF+EruQ3OogVARTXoR7kFVWDejmK
         AtpBrsC3uUd7HVXc7GyrEROuIu1sdy9KoSO4m1E3y2Mad7id5iroBdTBXtfTemxG6ma4
         CgDINV8uyeGwCAyT9+/h0lHWJkH/+/KopqEkkpSbVbV2p2e5alZZKdcf7PxpTkQ2dNG3
         gPxw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796980222; x=1797585022; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Z1KNvsz3+5vhbyEriJD1wW1nrN6Z/BAQgoNlxzbD1Xc=;
        b=NADDQJKI637nSk0mD+1/7z60L5KcNf1g3Wkj+39aeZ2IQHtMz/sX1nCogabvIvelj4
         DNZNEZIxdDQLyOBjDyqvgjY4uajoU8Mu1TKOwsDyyGwo6LYy8VosrE6dYDTtx7j+DVZZ
         qyX4k9BgdPHt8scBwDfT6t0mZSM4x2fomW7hniiAI5qxOYoBbSGY3a1MKACWRcIM8aEc
         ODZpZqgMyW8eOkPKKUviwwmALD66jKlBY5zn6Hd923qOgvdtMxU9e3xeYlg0ICH5awaT
         BBdDY0I7g5P07QB4db87FbmetpWcb0FjkVGHUN4o22UA3SwSbJeejpJ2IcBsbSvvWo9G
         +5sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796980222; x=1797585022;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z1KNvsz3+5vhbyEriJD1wW1nrN6Z/BAQgoNlxzbD1Xc=;
        b=RViLVmBayP6sibH3sUuDkol9vd9tMrI/SAcpsVEatO81rAqLp9FUZf3T26Jz1ewNiL
         gOpbrIPLNaRdErT47T7pHAy1EF8G/Ss3W4KuoTWpL7Of4nQuHGP6wASocWpLe/79HFBb
         3z9p2eUQWYeZn/GUjlYd2dYhGjg/SSyzDUuG4CRmFoIFXW/ekBy41jYX8doqigJiAw+q
         6FPoc1zANj0P8RRol4UpkA4gtuiJTSPKeqTaJ/Nc1Eq1cPC1sWzgH4Zee1ryas6jJnUW
         j/Oh0lCMXhT9M9/cBcx3Uf9O4O6TmMIdXOkLoM2urysJUiBsNzIFCON2hvHn438Sv1Qs
         /hlQ==
X-Forwarded-Encrypted: i=1; AL+hErHvimuRFhecXlFkBTJZY3oBYzw2hDH7FhAgDNd0qnzvfC29DFyHc4wC64U0Cw+7R4AbiHidkpo=@vger.kernel.org
X-Gm-Message-State: AB4q+uERSHVnMNHa2Lt1OqeH9eJmEM4ohpsXEuXVEin+qdKoEJJABvaH
	dwoLNI5dD7THrdfYRQQjgzRv28WbjZVi/i0bdSaSAdBJHNYPwOuVLYyomsxuSPcWHCZf2BOGNKr
	jX1CMqsjrLj2JbMZ2XqSR7qaRDiU3CJ2kV6m7lugrVw==
X-Gm-Gg: AZFdTZe9GdhdrJ970AtSqY1Cj8O9PAdSAFDtWjb9F7Hq870v0Qcau8J2d2vT//PZA+c
	TIPLFxdvgo8YhNV0QBN2MdW3MUzX3FFSDItI8Y10gebZnlNcwsvy9itog6RMiez2lUvDBco30Oa
	Or7sTbWRRwz3ZCb0ctkbg9IQG19uYmWjbgD/8BVA4khuFqJeDAsGHwEPCK3pInZPANf6GjJbDD/
	EEVOPZMhnrWH5kdPYkcEm54vUzHbsiRwObZTxmzpjQc+SrP3Mnv0D5GLEcz8qocZ57xuCImmfvg
	7axnhBOcdXWMUDJ6RjddBPtaksiAN8I0Mtg6Kh5+Q7kqJPWvioUK9hft4VynvW08l9B57mn7lkY
	14ewcCcgUIpgWUmvo2ZMcWRSdnBSqfMOBop5ovcj9nbRpk9DvDGjGl5n0srqRX31UKY4W7IwC0b
	oyZ25H5FAKVnO7ldA=
X-Received: by 2002:a17:907:1ca6:b0:c55:48e6:d65e with SMTP id
 a640c23a62f3a-c55d11832d2mr117359066b.34.1796980222192; Fri, 11 Dec 2026
 01:10:22 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-rk-dwmac-shutdown-v2-1-712cef3a9764@flipper.net> <3261c7ae-9fd0-47ad-98f7-0acfd77f17ff@bootlin.com>
In-Reply-To: <3261c7ae-9fd0-47ad-98f7-0acfd77f17ff@bootlin.com>
From: Alexey Charkov <alchark@flipper.net>
Date: Fri, 11 Dec 2026 13:10:14 +0400
X-Gm-Features: Aa3M54rvlOczYqxT9M0pokKvRL9DK_2gin0uIv-Gh1W5u17n_U9v6LQKilQPzkE
Message-ID: <CAKTNdwEZMaXtS+qdG7Z=XqERJvVWcaKaCX+inXMZ2gb2TfCNwQ@mail.gmail.com>
Subject: Re: [PATCH net v2] net: stmmac: Stop the DMA on shutdown of platform devices
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: Heiko Stuebner <heiko@sntech.de>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Roger Chen <roger.chen@rock-chips.com>, Frank Li <Frank.Li@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Fabio Estevam <festevam@gmail.com>, Keguang Zhang <keguang.zhang@gmail.com>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, 
	Jerome Brunet <jbrunet@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
	Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>, 
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>, 
	Romain Gantois <romain.gantois@bootlin.com>, Jan Petrous <jan.petrous@oss.nxp.com>, s32@nxp.com, 
	Chen Wang <chen.wang@linux.dev>, Inochi Amaoto <inochiama@gmail.com>, Yixun Lan <dlan@kernel.org>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, Emil Renner Berthing <kernel@esmil.dk>, 
	Minda Chen <minda.chen@starfivetech.com>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	Drew Fustini <fustini@kernel.org>, Guo Ren <guoren@kernel.org>, Fu Wei <wefu@redhat.com>, 
	Jia Wang <wangjia@ultrarisc.com>, 
	Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Giuseppe Cavallaro <peppe.cavallaro@st.com>, linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, netdev@vger.kernel.org, 
	linux-stm32@st-md-mailman.stormreply.com, imx@lists.linux.dev, 
	linux-mips@vger.kernel.org, linux-amlogic@lists.infradead.org, 
	linux-arm-msm@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
	sophgo@lists.linux.dev, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev, linux-sunxi@lists.linux.dev, 
	linux-tegra@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-mediatek@lists.infradead.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Maxime,

On Fri, Dec 11, 2026 at 12:49=E2=80=AFPM Maxime Chevallier
<maxime.chevallier@bootlin.com> wrote:
>
> Hi Alexey,
>
> On 12/10/26 09:42, Alexey Charkov wrote:
> > Close a running interface on shutdown, so that the DMA stops before
> > kexec hands its memory to the next kernel. Do it in a helper shared by
> > the platform glue drivers, as none of them but dwmac-sun8i has a
> > .shutdown callback and nothing else on the platform bus stops the
> > controller: received frames otherwise keep landing in buffers the old
> > kernel had posted, until the next kernel probes the device and resets
> > it. Leave the PCI glue drivers alone, as the PCI core clears bus
> > mastering ahead of kexec.
> >
> > Don't rely on userspace taking the interface down first, as kexec-tools
> > does by default but not with --no-ifdown, nor an initramfs loader that
> > issues the kexec syscalls itself: on an RK3576 board with the link up
> > and LAN traffic flowing, the next kernel then fails to unpack its
> > initramfs ("ZSTD-compressed data is corrupt") or oopses later, with
> > frames sent after the handover found in its memory.
> >
> > Leave an interface armed for Wake-on-LAN alone on power-off, as closing
> > it detaches the PHY and asserts its reset, while a running DMA is
> > harmless once the power is cut.
> >
> > Hook the helper up in every platform glue driver, and call it from the
> > dwmac-sun8i shutdown callback ahead of the PHY power-down there, which
> > leaves the DMA running.
> >
> > Cc: stable@vger.kernel.org
> > Fixes: 47dd7a540b8a ("net: add support for STMicroelectronics Ethernet =
controllers.")
> > Suggested-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
> > Signed-off-by: Alexey Charkov <alchark@flipper.net>
>
> That's better, thanks.
>
> However I think we should split that :
>
>  - Send to -net the new helper + rockchip using it, as it's the one
>    you've tested on.
>
>  - All the other glue conversions should go to net-next in a separate
>    patch (once this one is merged in net, then net merged into net-next).
>
>    We can't test on all these and having all of that in one
>    patch will make a potential revert break RK again.

Sounds good, will do. There are also some valid suggestions from
Sashiko, so I'll resend v3 for -net with those folded in, and then
follow up with non-RK platforms separately.

Best regards,
Alexey
