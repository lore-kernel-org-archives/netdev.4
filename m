Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797024615;
	b=G+BlEGe25fPM0Yx6IXU1+llvmrff5ZXDGNnri1Los96MX0SncZA61QPWLEhVzN0yTUkJ
	 hmQxG3U7NrHxAy0Apz+zg+exl6P5YoneRmjHHsMFHoVyKwirA99RGDFaZJBtyrwyEEkzZ
	 Ils00tq8mh4vAVaWR6v3hVMhQ2+38Q20P1SEzFsDFdSwxsisFliR9y7DgLrA/hjTQUVzf
	 F6SHxQeqm8cljwcXBhW0QLY7NjkDJD9b30zzA9f5qUTjHECNHgHqz1GVpOAfjja0OqpkK
	 zQGi8hreX/QGGzkFBPHWar5uv2IVhKABDm7u+jkULm1tvXwbZZmYeTLr3CuTMOBDxjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024615;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=DVY1f3Bl0Tp2HogskkJ9jaCed7mI54Q5P5S4B4hPB+4=;
	b=P7TyetSo/exo9DE/myKFfW7T4mgZ+h263UXAM2L01AzBYc0vYfr+9EyxtdqTCICgFMtm
	 NgXvRR1KQsujdiDvx451ehanxBAHxErHYttsDgm9Yy6+DCddfdD36VjRpzlxgQAxorNcA
	 m/tq99egtwhOrhn7gn2RWbNg3/xBjx0Pz/E2LcUDguB6u4Yme9SCecj7KA79YU0lcb3vD
	 P8emUXPokc9SAzdfZ82kNc1PxDl5Jfqi3j2h4hMFt4oa+KNB90fvOPYBMdcv5YEFH63n3
	 U92vBF/cik251jywm2PfnvYk9v7NiLbLtQXGwNUVn2CSxH18psGE6taarVZp+PtJtFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Vo9m84dN;
	arc=none smtp.remote-ip=209.85.219.72
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDDE9606A327
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 21:30:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDDE9606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Vo9m84dN
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-92179251e32so19879136d6.1
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 13:30:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797024614; x=1797629414; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DVY1f3Bl0Tp2HogskkJ9jaCed7mI54Q5P5S4B4hPB+4=;
        b=Vo9m84dN0mSKUNFX5XD6ylL+PG9XK6Jy6Ft29VTzFxrgkwMRoySCcZ2tlRR2T6hMn9
         LWTwCIih91PzcmamKLuIBCIgczNoMtqDaLpBFsxGSjF9fcD5ziiyyvziMAUGfQ16GxH1
         7o8NJ3zTpn2Vnvskl/JpPkTQUHlOxEOgxyrvcYGgJiZ0JEhMXQ2Uyj877TOUwhfTwo+v
         4i4rB4OFO71ff4Y1p0AykBfIDDWT/tXf0prVeZu+tFzamXP+boyJ/Kmm/BsUcsaQHbAn
         h3x4RE+kr1EPjpaY1tvSAE1+Fmrr5B3+930KsPt65rJJRh1JMVrOgH7cy2Bc7VNOcITk
         FMzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797024614; x=1797629414;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DVY1f3Bl0Tp2HogskkJ9jaCed7mI54Q5P5S4B4hPB+4=;
        b=VBBjLsNtwMLhVvWExSjBtZ9xXjt2wdJYzDoPVjoMxWgEWz57fSfSmHAsFDX02hGg0o
         P1+el78ySWX5bIevKyn+2m32UIIdZXh4zYzS1FVH3MlT9hWY4UVWqn05opMQKKwfCYI8
         PtecAok+N3ZnQlont+AwrgCzjQuWCeg1zQuuChCMtBPWqGpqE4b6KUH+wpWDE9DjmOdM
         +jOu/aomRpNK1NCTHO9Rg5eXuxLiYR0z/Wdj0BYm1hi4JABPrVwXUtaRRcJy/CzDoqvS
         2AaZwXcJYLg4rUr2i4yySeBHwXzWVo0pmLgTyE49d33HtS/DjZjydf2OYEutauKD43Mz
         ao2g==
X-Gm-Message-State: AB4q+uEwqcAGWMyTG/bjPOvYZTMuBMboAzhjo2u+zuuVvQuS/91gq/mm
	aExy3SuUJ27DvU7hfb7kQYndvoSMs/ZQAyRHQRE2Uymq34mp71DNNnXuWL2D2czFYXowpR4I448
	Cdx4WwHO8rw==
X-Received: from qvbks24.prod.google.com ([2002:a05:6214:3118:b0:921:dad1:8136])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:ad4:576d:0:b0:921:a6be:8f56
 with SMTP id 6a1803df08f44-923e5789eccmr52909866d6.57.1797024613384; Fri, 11
 Dec 2026 13:30:13 -0800 (PST)
Date: Fri, 11 Dec 2026 16:30:12 -0500
In-Reply-To: <cover.1796460469.git.jjc@jclark.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1796460469.git.jjc@jclark.com>
Message-ID: <willemb.11d09d14f2bbf@google.com>
Subject: Re: [PATCH net-next v2 0/2] net: stmmac: dwmac-socfpga: route the
 auxiliary snapshot trigger from the FPGA
From: Willem de Bruijn <willemb@google.com>
To: James Clark <jjc@jclark.com>, Maxime Chevallier <maxime.chevallier@bootlin.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Richard Cochran <richardcochran@gmail.com>
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-stm32@st-md-mailman.stormreply.com, 
	linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="utf-8"

James Clark wrote:
> On Agilex 5, an external timestamp trigger driven by the FPGA design
> never reaches the EMAC. The EMAC's trigger input takes its signal from
> an HPS pin unless a bit in the System Manager selects the FPGA fabric.
> Nothing in the kernel sets that bit.
> 
> Patch 1 adds a boolean device tree property for an EMAC whose trigger
> is driven by the FPGA design. Patch 2 makes dwmac-socfpga set the bit
> from it.
> 
> Tested on a Terasic DE25-Nano, where the trigger can only come from the
> FPGA. External timestamp events on XGMAC cores also need a separate
> series, which will follow.
> 
> I used an LLM coding assistant to help prepare these patches.
> 
> Changes in v2:
> - Patch 2: set the bit in a set_phy_mode() for Agilex 5 (Maxime Chevallier)
> - Patch 2: note in the message that fpgaintf_en_3 was disabled during
>   the test
> - Link to v1: https://lore.kernel.org/netdev/cover.1796106489.git.jjc@jclark.com/
> 
> James Clark (2):
>   dt-bindings: net: altr,socfpga-stmmac: add altr,f2h-ptp-aux-trig
>   net: stmmac: dwmac-socfpga: route the auxiliary snapshot trigger from
>     the FPGA
> 
>  .../bindings/net/altr,socfpga-stmmac.yaml     | 10 +++++++++
>  .../ethernet/stmicro/stmmac/dwmac-socfpga.c   | 21 ++++++++++++++++++-
>  2 files changed, 30 insertions(+), 1 deletion(-)
> 
> 
> base-commit: 62ae6527877e8012d85942763a8f3e9a66839e3e
> -- 
> 2.56.1
> 

Commits 9974fd11f05a and 92c4366a7bc8 (Agilex5 TSN GMAC support) have now
merged into net-next and conflict with Patch 2/2 in struct socfpga_dwmac.

Please rebase v3 onto current net-next (checking whether
socfpga_agilex5_tsn_gmac_ops should also wire up
socfpga_agilex5_set_phy_mode) and obtain a DT bindings ACK on Patch 1/2.

pw-bot: cr
