Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797276256;
	b=AkDxFR0HtAsr4Yb7TcbNt8cU+EcKOsrUxtUB9FGyFpVWYDgKO6Vtm/280SCFBT0H20pB
	 ee8UAI5ocfx1zVX980PCHxadljkaYSxmNB7mHmXzILj2+2Q4mM1FeyBUtHTzgrrq7EarX
	 i5M0A/ayQprc6rR8stGAOQkTmSbbzbruJxVCVisD16fMrppkc3QgEkL+nOgWZgZxhP4tG
	 Ng/jBWx04TPsrPo+kJUObEcFNCgAwwsYQWy/L41Me7QJe0G8VqWo250I0WGjDr3vqmipB
	 1e6di3LiNturshLXk8oHWyOyMJ+HjUCBl6CgkUUbsV/eXybY3MGcoSrTRVbLoNRjS2w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276256;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=erxgSyKpSmY2FS165deWrvExkMaWDjK+wTY9/ZBaOjk=;
	b=uB3bcTH9exHYvWHYgYHtH677RSGXXFiYnzeVeYVLGTI8Vv+/dqdkFsRzD6Ax4c6ORfg4
	 k9VqOTuQ254gNQpSJtPOeRvcFVHPc7qcipks3hElsWbzur7djr2Tu2qaOIV7mqK0lIST2
	 H3WzcyLkV8KaahGKuHcHLbNOeyqa15HquWw95PkEyE9pbHc+/aAN2SYqdSSf19Z+KcfOA
	 aFjqAPEUaEB44U2rzYzmPuIwzkAA2N7x5T5CXk1ivzMEy+amp4/LhcqBywoBixFW+qdRk
	 try8QkumIG1/rJSBxCtCrGcKctIoxg9cu8AfsZ15OTjhxNhyea7uaFneci4GqOXW9VA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AS1WUmnx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA62E606A324
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 19:24:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA62E606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AS1WUmnx
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4c84abcb549so2774613f8f.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 11:24:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797276254; cv=none;
        d=google.com; s=arc-20260327;
        b=GEaDu+lXbPME/zN9O+pZNjyCOXbceT6bX16Zo32t23RsljM85iCIeYdvx8WlVgohQ+
         7PJkTw6fbct/INBBTwxi8u90dB/wopaew15YQAc5cl4lusGPdpGGXpp+CWH1D661jEpt
         f/tISc8zfeakUa6VUdvD4q4vKr0ntGFM5VkzDxhCvO8vDtengDGBAhQUZalbn24pi8XK
         6V7Xx3zkreRY2DGH83u3v6lmco3NRPI8ob5fxPVh1kBYSd3qjjbhV31McvdLUb2LHqi+
         DeAeLj0ccPS4QUq7qDs3UUor24u8UoazD6HcZWLIb/ftHEOmBZAm8FASFByPD2KQbW3s
         A5sw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=erxgSyKpSmY2FS165deWrvExkMaWDjK+wTY9/ZBaOjk=;
        fh=fBTLfPT+AetsjwI3oWjA8QRRYmQITJcJpxAoY2eEUMY=;
        b=RbapFDoBopIYcEqpjO3tu3nW7HflyGPcyis6uE2LLvcqIMIq8TwPuhMsUUmAEo+TYk
         P381HUFb7/xq+BGBFrt8Px4s2pgeId+UtAXmr9sFrZ9sI6IjVYAPECGwvoqgmWET4jeN
         E8pbINvByvnyrPVy7lmJgFRzqNLaOpkAfPDhoo36aZML65EDB8aKjv19u9tGpOEZYPR5
         tyBn8ppn5njOZpTD7s8mgd9tFVZ5kajFQnJHOVhrSH+9Qo5xVf8ScNehS+YBKcnCGQ3A
         hIRKWcVDzEK8TWiWHKHG7CHi+hYGqRkDirN/Mjr2/5D81cIWpaMIApTIj1qTlXBR3ueD
         MHag==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797276254; x=1797881054; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=erxgSyKpSmY2FS165deWrvExkMaWDjK+wTY9/ZBaOjk=;
        b=AS1WUmnx3mVdYuHlzW9Vz8u8r5kmGuq2DuaF5SAvtHc7fBr76TNKPTjsn3teDGB2o8
         nkSCoqn19l1NrY5mQCzGqSYLihffrRtEK9OhjXxZ5vNP/FMjHpR4K1KY85ZAXhRr82eo
         7HuGb8G/pVgTCX4sZtPRlQB1OUpWBrxlIQg0CiZd4ne9qa+nIb+1mUhxCgCG1r5Uz9wH
         UKUETdq8STdqFbSbzxwoQ3ZY3TmV1k500mL1HNSeJqW95VRA2SvPZCxup6gZdal9geog
         sgkABuEdn55sU58wsTpojNEg3m98wiq9AZd35IjZ2yFiqzc2kheNq8ZTaaPAmfum2opZ
         Kcrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797276254; x=1797881054;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=erxgSyKpSmY2FS165deWrvExkMaWDjK+wTY9/ZBaOjk=;
        b=jh9ynWh2PigJWa5kvFgFvT9laybxaLCIDuju/EZScokAxbd3XE0nvXw/iXpgMs+017
         bqP9GZyvJnCVubPEIVreU35vQmtoTA08SdxCIa6curBcVATNO+vk43gDrolCvtYDQ5TA
         ZPIpQ2Gl4Rm0SJmToelGP83L5zHsj5/j9fXOMELpXdX0+IUCxSJrsolKTzMgAY4FpXis
         Dv0yn3RhV2PDFh3iVH9F1B2jXTqBmxz0VJxdp2HFNny4KHQedQ/LmNM/bgIImQ4Xd5G1
         3k7a2B3E8zHAcY0UkZUAdB45aBnFxke25+Sr5Z3x//QcdY8LZv+EiKHJYWCdWS/5ugSG
         qEtw==
X-Forwarded-Encrypted: i=1; AL+hErFWaX5wiWMHnsbksVY+gqiYaeOBBSuCjis5Vrq5IWwzbb9Z+UGe4yKEhoZgg+E2Ah05HtDfCjU=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+pDDHvZrcsJWy0mHZSlp1nC2CNIJgMqiyW2ZAjGgA1FaR9bIl
	tChvZ4C9GPSb1gFRt3jnffYRnapWxl0+PJtEPMDTHjyZft6AMDjaWjZxz52kzTcLUENsVxpj9ju
	yacqfi9xx+evCEDBAvYs6b2meHkjDJhA=
X-Gm-Gg: AZFdTZdp9GLd9Z7tX0xTEplHVkdDFCmRATGg231kCVUUcCcF5l4JMdRSWWv+2qnqhs/
	f8cXxR2UotKeUC890M03RyFIUEQ8HUi/KMo5YfQ+NvBK4GoRectjY+VLZUuRn6Ua00SjIDirVw+
	Cmj3fo9zdLGQpubHqvuNgTg1ObMtMop/LnVXwjZHdBCMbeBbKzYH/ioX5yG3SQzFjBEgFB78hY1
	55jUmXNf6wCgsyL4sZRoNJIOSFXtWya5DU2QqSrBN2IByloSF4k7uu8xf6ewMvoepQqU7srWoVY
	qPiHWzTkTHYIckgezK0sXD4CmCh5qD50ZVPDfn/KEQ/UQ8MTEvd8UBm5I6ijA4FKrcLqE3113FB
	/bJmX9N2xjKqimun0wWOCSq3zX07B+4YyMlYm1TXngbp8q/LZm/z8uI15Y5rlD16kg6AsChGg2c
	75jPsRLGBnihy0Q7M=
X-Received: by 2002:a05:6000:299c:20b0:4aa:f8a3:3cf6 with SMTP id
 ffacd0b85a97d-4e4e6010926mr10676377f8f.30.1797276253966; Mon, 14 Dec 2026
 11:24:13 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-dwmac-tegra-v1-1-59cafddab58b@gmail.com> <179725897422.3136.14641696732595368036@kernel.org>
In-Reply-To: <179725897422.3136.14641696732595368036@kernel.org>
From: Wong Steve <shyckless@gmail.com>
Date: Tue, 15 Dec 2026 03:24:01 +0800
X-Gm-Features: Aa3M54pCBRuyRZZ0MNdV8lzUzNz82jN-YUH-EtatlXZzHbcS_lIHk2_lOaoJTIY
Message-ID: <CA+X8SdjBrYJECsOYyEyEu6xU09UYHyjNQTxjqbb=JCKZijxvKw@mail.gmail.com>
Subject: Re: [PATCH net] net: stmmac: dwmac-tegra: Disable clocks if reset
 deassert fails in resume
To: netdev-bot+sashiko@kernel.org
Cc: maxime.chevallier@bootlin.com, edumazet@kernel.org, andrew+netdev@lunn.ch, 
	p.zabel@pengutronix.de, pabeni@redhat.com, mcoquelin.stm32@gmail.com, 
	kuba@kernel.org, jonathanh@nvidia.com, thierry.reding@kernel.org, 
	davem@davemloft.net, alexandre.torgue@foss.st.com, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-tegra@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
	james.hilliard1@gmail.com, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

 Hi,

  Please do not apply this patch.

  Sashiko pointed out a problem on v1 that also applies to v2. When the
  system resume callback fails, the device is still treated as resumed,
  so the next tegra_mgbe_suspend() or tegra_mgbe_remove() disables the
  clocks again. Without this patch, the clock counts stay balanced on
  this path.

  Sorry for the noise.


  Best regards,
  Suyuan

<netdev-bot+sashiko@kernel.org> =E4=BA=8E2026=E5=B9=B412=E6=9C=8814=E6=97=
=A5=E5=91=A8=E4=B8=80 22:36=E5=86=99=E9=81=93=EF=BC=9A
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
> - [Medium] The patch adds clk_bulk_disable_unprepare() to the
>   reset_control_deassert() failure path of tegra_mgbe_resume()=E2=80=A6
>
> --
>
> net: stmmac: dwmac-tegra: Disable clocks if reset deassert fails in resum=
e
>
> This patch adds a clk_bulk_disable_unprepare() call to the error path in
> tegra_mgbe_resume() that runs when reset_control_deassert() fails. It
> follows the cleanup already done on the TX lane timeout and
> stmmac_resume() failure paths.
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-tegra.c b/driver=
s/net/ethernet/stmicro/stmmac/dwmac-tegra.c
> > index f786b6ce4480a..102faa960d0ca 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-tegra.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-tegra.c
> > @@ -79,8 +79,10 @@ static int __maybe_unused tegra_mgbe_resume(struct d=
evice *dev)
> >               return err;
> >
> >       err =3D reset_control_deassert(mgbe->rst_mac);
> > -     if (err < 0)
> > +     if (err < 0) {
> > +             clk_bulk_disable_unprepare(ARRAY_SIZE(mgbe_clks), mgbe->c=
lks);
>
> [Severity: Medium]
> Can this cause the MGBE clocks to be disabled twice?
>
> If the resume callback fails, device_resume() in drivers/base/power/main.=
c
> has already cleared dev->power.is_suspended. It logs the error, and the
> device stays bound and is treated as resumed. Nothing in the driver
> records that the clocks are now off.
>
> On the next system suspend, tegra_mgbe_suspend() disables the clocks
> again without checking their state:
>
> tegra_mgbe_suspend() {
>         err =3D stmmac_suspend(dev);
>         if (err)
>                 return err;
>
>         clk_bulk_disable_unprepare(ARRAY_SIZE(mgbe_clks), mgbe->clks);
>         ...
> }
>
> tegra_mgbe_remove() does the same on unbind:
>
> tegra_mgbe_remove() {
>         clk_bulk_disable_unprepare(ARRAY_SIZE(mgbe_clks), mgbe->clks);
>
>         stmmac_pltfr_remove(pdev);
> }
>
> Before this patch, a failed deassert left the enable and prepare counts
> at 1. The next suspend or remove() brought them back to 0, so the counts
> stayed balanced.
>
> With this patch, the error path already drops the counts to 0. The later
> suspend or remove() would then hit these warnings in drivers/clk/clk.c
> for every entry in mgbe_clks:
>
> clk_core_disable():
>         if (WARN(core->enable_count =3D=3D 0, "%s already disabled\n", co=
re->name))
>                 return;
>
> clk_core_unprepare():
>         if (WARN(core->prepare_count =3D=3D 0, "%s already unprepared\n",=
 core->name))
>                 return;
>
> netif_running() is also still true at that point. So the next
> tegra_mgbe_suspend()->stmmac_suspend() would access MAC and DMA registers
> (stmmac_stop_all_dma(), stmmac_mac_set() or stmmac_pmt()) while the clock=
s
> are gated.
>
> The commit message says:
>
>     The later error paths in the same function (the TX lane timeout and a
>     failed stmmac_resume()) already call clk_bulk_disable_unprepare(), so
>     the clocks stay enabled only on this one path.
>
> Don't those two paths have the same problem with tegra_mgbe_suspend() and
> tegra_mgbe_remove()? If so, this patch copies that pattern and adds a
> third path into it.
>
> Would it make sense to track whether the clocks are enabled? Another
> option would be for suspend() and remove() to skip the disable after a
> failed resume.
>
> >               return err;
> > +     }
> >
> >       /* Enable common interrupt at wrapper level */
> >       writel(MAC_SBD_INTR, mgbe->regs + MGBE_WRAP_COMMON_INTR_ENABLE);
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261210-dwmac-tegra-v1-1-59cafddab58b%40gmail.com
