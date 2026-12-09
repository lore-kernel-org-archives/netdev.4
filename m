Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796797463;
	b=vOHQT8mbtpstFfIljv1uIZbEQPun1rqR9Ir8sMw8oIPtfusWRyFnvKCpgNA3WSXKYsqq
	 oBcS6TLmo0hH1fULkO9GoDRt0wwVC2FCmFEclHak2C0BATPn/Dfq/qnyxSIsiovs6hLYO
	 dMq+NPQFvfzPSDbjEjynZ26RH+cyq0Afi71Pk84OxsBi7YWmTXnjYxZSET+2HseeIUg9B
	 WgBlM8CtLk73kD5wX6IVeUvnWoNr5MozQS2mC67LsSoVnUY+QOt7l9U2toMWZHF2SzN/M
	 nFvLVkx/27aVN7seJkPcA14dkqwx6bdvPORN/CgnV/i4uvN2FTzNBjfzx5y9Vrhu4Bw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796797463;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+1Ujt2h3RMZanl/zHtw220XH5CkkRzIEIT8WqIaPVMs=;
	b=R078aZ4lv6qX0lR0IROMhf6T6cogsb9YeaGLkRc/vz272KZJ83kGzN49g3DpEk+hrYef
	 cbuQZixj9t6z863yj5RL+tmiA4MFvyhvfOza8SIva7GBQzAvYTWZ4uDfFsSelMdoI4wcC
	 gG7xSMhN9vNvNQhlP/UyRoBsKiUGgYuqJorKY73TYt+6oUKVQ2yXX6cTywK4gAj8UwGZC
	 GxG7T0/dsadRcKIi+pvUdkALpauXwCWK2AknWO84C9w8VO9fWS2UTNcSUAx188TPhaNKX
	 JLgDgDYJhX7mgj/ukxZ9s1pUlRx7b5wBj2IGO26TCTQmVCdhNJb+Cn+9r8+tJvHZwXg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j9RaS8zN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 859EF606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 06:24:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 859EF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j9RaS8zN
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-93f2049ea7aso44941185a.2
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 22:24:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796797462; cv=none;
        d=google.com; s=arc-20260327;
        b=T57imVe05WRyLBQDXvp+Ho9zFkFCgWFFbddevzcZNtXHOcEHJAw6qsQ1gFeeYPD/LV
         iA2LTYxc/m/oaFb2BUX29Lr+sUMW6exQcnyVPW/rFVKMkaam5+Pe1xpnUkWVETuDTf0Y
         /hPQ7kqLotW/ZaNxu63t1KsEqDcNiaOmIWRjwv5xCSBAR19dMu6kHwQ3ZzNyBiZuWWPV
         4dejOwg2pMWUCew5ZWgogNLozMPseFM45177gabwajxgyNGGla1zmTOUF1DHNDVESJx+
         vykxVLQhNwhSuaCL+cv5ssvAR1Vpf7B75pqf+jjyPck15xzEAlzVqCeUvkbXzl3qtfR8
         Knpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+1Ujt2h3RMZanl/zHtw220XH5CkkRzIEIT8WqIaPVMs=;
        fh=URimoUNu6W8pcOVSa+0Hhi1LfqltUSPXZpPGEVox/Os=;
        b=YKMKA6ydrejOM/o2GIOjggDrRrZB7BSwURUKNiAVCFN+N9GGcHqbSmxXYVgjNGPOIV
         JvCVQKq0wDgSDeV6gMOUUWbx4XeHTkzAivfzWK8j4mdEsug0XIhKv+bovksVfZ455+NQ
         D9spiBpuOzVt9wjOqBzkUZl62fLmlswiRORgDoGn0uaEvF3C68kpX+qtysplHC7guOxj
         RJv837CDb02VBgG9ucyMjETzjRMpMbtii+7Hmc3AzJ5mogvKgXYBZ198nqoWayGu01dW
         j+awbNrZ+DRMDAiwG+CgKivyLrEPDfTG5J76lkqRQb5a9+mlLvN1bNwwYr142+0Z5th5
         jPzA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796797462; x=1797402262; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+1Ujt2h3RMZanl/zHtw220XH5CkkRzIEIT8WqIaPVMs=;
        b=j9RaS8zNhc3PEqi80Y8WnDVA9Xihb6aXxrtQAs79OfVkHdz2fOHx0XyLfDx6xRenY4
         FBoryRprs12YmLy0ygY2w8nifBSMEl8hSdMq+Xe3g56fe1HEbwjrGlris3brtGwbEBsZ
         hngZyqxDVJPbzHT/2JWxnJ49wMvydbB3uoUhcHy0wrPQ0chET6/1XKLMfa6gfySGKUby
         OPIBOacGePBKFd50f+Pv6QezpAOdy/pUMKQ00PVB/UKc/Ry+MP1toKOvyjk26pFh0Wds
         Y1pKgPoOT/twz3oc+VoHBttpB3sUGlwqiJx0y5iiFWoLUnINMrR8Mmey5CK0+scnezDI
         855A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796797462; x=1797402262;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+1Ujt2h3RMZanl/zHtw220XH5CkkRzIEIT8WqIaPVMs=;
        b=K0KD/3qPBizQ74NytiJK4tJDymun73NZbBWNh2+rhn0FxeVL/OJxUA5pBIRK8M7/gp
         odLDLohTCqXT86j8pRtVGQbbss97yIDwJAge6205QZyPky5awtEiianAI8wfycmy0Q6E
         eUVnZO5ebK37eckZYkNUhWttVL9msShNBW9NS3+UjOvQT6m5ahurBznkrBB72IMz/uUD
         YXDUJ2xKCAxT2dDO1vfmvPtweB95x9v+lenUdgOD2kaRyPdjNZkcvZMpt/FxiX7EwEX0
         0z5pVmriHaAVY+4P5nXKcTJ3RCnjd0socNB1Rap0PGSJTKOUSDq+5vFgxuxGWTsL2W6i
         909Q==
X-Forwarded-Encrypted: i=1; AL+hErGdZ9UXHlmmB+30bW9SJpoLYdPxf8N9C4mh45zYJ97F7wd/jiS/aoMEr31LYToc9wogB/ajwcA=@vger.kernel.org
X-Gm-Message-State: APuU4Z85xVfoE2q/LDLST0Ec52ubQ8Stc0rGU9MaNBJpFrfg1+I71Iin
	oEGigfuGuZCPOBKITcrvzLD11pkrD/Gx1oTwrMI3RCuEoUdGZ6+QMbbjqfhwe7jxodUTGVcsk/9
	ZNUAmeQ1sxTRYSOdhQmPiO+V2nD8BO4U=
X-Gm-Gg: AZFdTZff6in50Lo1uym6qG9juVL7pQGQP7cIkzyDtswoSO4UhIa0FJkHXUwh5i9rsK6
	DS4kIlfueega8ZolabuVtT9/PZkBd9ezqvpSdnmc3aE8ZOdKgJVBPZqxQllXlzTuVuDUGtpUEKJ
	Wf3aj4p+rk2DzHU4RTnwmNvl8OgAyR1g6iJEwcBdOMmVBWuC3Z14IgqCdh9hRmNFJHSLxb0pz1s
	6WDRE5PPvoVM7IxQaEuxhsa2GigqTm++z7ipsCGemtv8h5pM1DdRX+mk6U3rRo+RYNA7Fx6XBJ4
	NIk0gnzmGezj5tHXqOSFe18Tn/iaGvY27bpwoIkzB0JKu8K3iI+9QAQssO5kSIYj3h4ZdG5w1/b
	tgkBJAz/bdRvo88YTe7x19PQaodjRhxPcwKqC
X-Received: by 2002:a05:620a:6c06:b0:93c:6417:f9c8 with SMTP id
 af79cd13be357-94ac2ea5f08mr316526685a.29.1796797462319; Tue, 08 Dec 2026
 22:24:22 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796744156.git.jjc@jclark.com>
In-Reply-To: <cover.1796744156.git.jjc@jclark.com>
From: zhu xin <zxyan0222@gmail.com>
Date: Wed, 9 Dec 2026 14:24:09 +0800
X-Gm-Features: Aa3M54ovKJ322qttvr-tyOH3K5Pu2Y8CjPmf3XXVvyoJ6nAYG6-5-AI-8aq0AbM
Message-ID: <CAP7veTJURz6S-SeAaQidgeMKg1YjM7Fye5e993LanJXY1W0M3g@mail.gmail.com>
Subject: Re: [PATCH net-next 0/3] net: stmmac: xgmac: deliver external
 timestamp events
To: James Clark <jjc@jclark.com>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Richard Cochran <richardcochran@gmail.com>, 
	Nazim Amirul <muhammad.nazim.amirul.nazle.asmade@altera.com>, 
	Rohan G Thomas <rohan.g.thomas@altera.com>, netdev@vger.kernel.org, 
	linux-stm32@st-md-mailman.stormreply.com, 
	linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi James,

Thanks for posting the series.

Tested on a DWXGMAC2 (core 3.10) board: EXTTS, ptp4l transmitting,
and TSIE arm/disarm hammer (and combinations), no panics, errors,
time jumps, or event losses.

Tested-by: Zxyan Zhu <zxyan0222@gmail.com>


On Tue, Dec 8, 2026 at 11:36=E2=80=AFPM James Clark <jjc@jclark.com> wrote:
>
> On an XGMAC core, external timestamp events are not delivered after
> being enabled with the PTP_EXTTS_REQUEST ioctl. There are two causes.
> The interrupt handler reads the timestamp status register at the GMAC4
> address, and the timestamp interrupt is never enabled. Patch 1 fixes
> the first, and patch 3 fixes the second.
>
> But a local Sashiko review of the fix for the second revealed a further
> problem, which was confirmed by testing. With patches 1 and 3 alone,
> with ptp4l transmitting and an external timestamping channel enabled,
> the XGMAC timestamp interrupt fired continuously, a CPU stalled for
> about 20 seconds, and the TX watchdog reset the adapter. This is
> because a TX timestamp waiting in the MAC holds the interrupt asserted
> until it is read. So patch 2 makes the interrupt handler collect TX
> timestamps and hold them for the TX path.
>
> This is joint work with Zxyan Zhu. This patch fixes the critical bugs
> that completely prevent external timestamping from working on XGMAC; it
> replaces patch 3/3 of his v10 series:
>
> https://lore.kernel.org/netdev/20261109134506.2794160-1-zxyan0222@gmail.c=
om/
>
> The other two patches in his v10 series fix other less critical bugs,
> and these patches will be sent separately. In this series, patch 1 is
> based on patch 1/2 in his v4 series; patch 2 is new; and patch 3 is
> similar to part of his v10 3/3.
>
> Tested by Zxyan Zhu on a non-Agilex DWXGMAC2 board. Tested by me on a
> Terasic DE25-Nano; this board needs an FPGA design that connects a
> header pin to the EMAC's auxiliary snapshot trigger input, and a patch
> that makes dwmac-socfpga take that input from the FPGA instead of from
> an HPS pin:
>
> https://lore.kernel.org/netdev/cover.1796460469.git.jjc@jclark.com/
>
> A suitable FPGA design is at:
>
> https://github.com/jclark/de25-nano-debian
>
> I used an LLM coding assistant to help prepare these patches.
>
> James Clark (2):
>   net: stmmac: xgmac: collect TX timestamps in the timestamp interrupt
>     handler
>   net: stmmac: xgmac: enable the timestamp interrupt for external
>     timestamps
>
> Zxyan Zhu (1):
>   net: stmmac: xgmac: read the timestamp status register at the XGMAC
>     address
>
>  drivers/net/ethernet/stmicro/stmmac/common.h  |  10 ++
>  .../ethernet/stmicro/stmmac/dwxgmac2_core.c   | 111 +++++++++++++++++-
>  drivers/net/ethernet/stmicro/stmmac/hwif.c    |   6 +-
>  drivers/net/ethernet/stmicro/stmmac/hwif.h    |   5 +-
>  .../ethernet/stmicro/stmmac/stmmac_hwtstamp.c |  12 ++
>  .../net/ethernet/stmicro/stmmac/stmmac_main.c |   4 +-
>  .../net/ethernet/stmicro/stmmac/stmmac_ptp.c  |  11 +-
>  .../net/ethernet/stmicro/stmmac/stmmac_ptp.h  |   2 +
>  8 files changed, 148 insertions(+), 13 deletions(-)
>
>
> base-commit: 05827910a89999b962ed9ac21026b881b3f11c24
> --
> 2.56.1
>
