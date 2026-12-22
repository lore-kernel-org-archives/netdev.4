Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797905989;
	b=IApZwIptEoN9yQCjL3W0vq8L0lDdpDOdrM+hWKKmHlJ9LLeVpTLxUcfqfdgVhpgBY5I+
	 MwFL7RcDLFw8KibsaWoYafVHyTVCYfBITFqWXy0lxjUFeRjIqMVXvwWaQ6WpcN6CpiXdA
	 JGjnVVrwAdezDtFAose3o5VJ705ReDLLtmvguvZoDJkax4WUs7hrIxQvFm5ZeIbog4rmp
	 h+x6t/FKgwsuLRlDqJVZmG1F+m+FA3z7sGQXmdAvLILjoStJOQ+S7IFkQGhT8rrO0Sl/l
	 2dj8d7NSZQtdQRcfPuwzPKAMj+XpbMzS51Pw9OtjlKTuvL3XNLXceiNVsJUWpgEW6bg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797905989;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=d/OKDSSrr7tMWt2rHJ+AT9nuUAcQproEkw6FMGey3rA=;
	b=f0CmYPpPgoLHYb0+y2p63YEeVtVvdW4xEFy4Sc/UHuEF4MWl1g8+gkLk52y3OVwHk7Jm
	 k/YUBmnga9PCKq5ujajtumbfa/1xukNkW5YA9LbD7y6i9hDiMSEx/HQAx/6cE/05208Cr
	 b50xECPMUGYk0soiYKNF9LBg4m35AJl7PvASmyVPV/SfkfsqxSunsbvd9bXub9C3uR7vv
	 d22cwzzxX8hCT8tHDt0Qv3p2KxyE3fFjHZDqGLt2rFrv03qgB/oKLJTGHAIG3k/gY1SUP
	 z8EKRRauJjo17X6/XA4BctDcb6a4UeMrum94OBXGViDTutcA2cRioKBQCrGoQYx/dHA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c3v1NuN0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ld8HRgxJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E851606A334
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 02:19:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E851606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c3v1NuN0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ld8HRgxJ
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM0k2sP2122339
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 02:19:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	d/OKDSSrr7tMWt2rHJ+AT9nuUAcQproEkw6FMGey3rA=; b=c3v1NuN0WVO1qT7J
	3eEO7Q6cLJSo4bBgWtFBq9Art4t9OFLJLiBSItPOQkh7BK2r1SOkkbw6wVK9DPd3
	jCJsfP98ZQkEZs9qo63rskGpQ74YON6D/6JjPjmUMsD09KMpzImLFG/WxGKN8woG
	x4vcq9Pa/aVDApmDOccWbAJcH4UIwVHElMSP2dFT7Wrpa4d3lYXYBvGJyfk5Ny0U
	mDyRGbi1zi8YR0EGWtW5cIHJiGa1FDzYYssmBsm1KhG7LZE+y8/gIkzwRgXvitpr
	unHpxLXjtEbawCGD1Byyeg6IH1KBzW5gYwyDDwwsyMg1qK/nvufauoOxigvZxO4b
	76JE4Q==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbug8q70-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 02:19:47 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b903502fabso5263407b3.1
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 18:19:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797905986; cv=none;
        d=google.com; s=arc-20260327;
        b=T0Djfxecafk4EiSIZqvmRmX11Jy0x6EZalOc7oCkwUqC76WgVJMmr0o5Te3NVf5GCY
         84xhaIM+DS2sMA2/4ri6u0zNeTt0qOD90FDcdFLVxhcv5r7Q6c8uAmPhTbc8lLxoFDqF
         f75ly6Ywq9Pkjem86p9hON4Zm41Jj4Yd4Y8bnW68gtF1hqY5bxW5rkteMist0utABCFw
         pjPafg9rjroxZ9/NsNMcklTebvlZJyv+2GSrs1KExB9Ge2HFhU7AmsmiBo14dqoY9AxJ
         YJRdvZnTiPdHdwvXAxf/7KfTMGfMmDtwr+jR778t4cBGQR8sx/Wu0rj74R6wWab6IDD0
         6aGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=d/OKDSSrr7tMWt2rHJ+AT9nuUAcQproEkw6FMGey3rA=;
        fh=O5ztaRDAagMJFDrRmQdl47iCbD6aTXyhV1Mnx1JzUJQ=;
        b=DIRNNPOOFG/dsRnYsKlSzCZ4Bo98LfJAYAHUZax8bg4QGdB/QG42l43Dfu99uxBKIE
         /cOxFHLARFYPuWtddCTlGlNMuDHMNZx6tb8P+uatRBXrOhzS7qtXC4X9cKMo84QktJ8A
         QvsLheYXo5vnk2gOYt0EPv4vON3jWkrXldKYKD0dMxu53m18eqJXUG45ZSMm1GMCGd5j
         xGUPIw1LXhPA/B0b1cCLYejUTSnyeR6jUTW7ySN6pr/rPE9o9vJdHDX2m2Q9x6htBt+/
         kbS/yiuWCNc8IcNn+4DTQ/x5CtxuPNm9F7ve0cIV7oEl07I8Y0ewQKHpJAcTCTPwe8o0
         ruAA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797905986; x=1798510786; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=d/OKDSSrr7tMWt2rHJ+AT9nuUAcQproEkw6FMGey3rA=;
        b=Ld8HRgxJMAXy67Vja04rn3Oh4+5s/mSGHvAkT12ScpFIWKIRVbo8e789zyJngDU8KM
         H7q2E+Ud4E63FPuqh0NdM5hp5oBFvVCbtqS8LRT2wAAgwqMcBaJ23tODE6oaMCeMEh8E
         73lh8D9QNX65hAnGl0/3UJqVsQyhJYCCVpy0ei71XwHGozUaag+OoQjDw4raYJP5Snca
         76Qtb/h9GasEv58q2mZqMlDsniOAI/psZ/FOiYiAS+fhxrrQ/jgkmvO4Wr15XfUj8gj+
         qVQATSJtruUH8RIboyd/pbByP+klu4Yj+BF0qwK0xjhuSYMAHc9LBVLiycBYhaGkSias
         5Taw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797905986; x=1798510786;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d/OKDSSrr7tMWt2rHJ+AT9nuUAcQproEkw6FMGey3rA=;
        b=q2fh5jrfRJh25gQWaVxTeX9pDTmx+dtEdBFRvwZ97nyb5MJE77+4O1xqFXWDq/RLxv
         o4KI4AWwvqIjptUMaTO93ebreC0JvmvY5rDSaAufWlOfTLZM3EKkHLjLKr/lWfEIDaH8
         bGWL35o0Mce3OG9uCiSPh2EX5gizLaviNHROKXyzYj/FppQUp4Yuei0TpAp5t4MOEd7/
         mwuNRaecgeGdIsiWLqqM0uEE0UeWDhE7cgnkSMCum1XsYFjD0g7rZ4L3obCPHX6wFbaD
         gnkcOLEXK2rDtogtCsNjiXszBucU/3fo5mDsRq2Z5z7mcY6r2eBnJmw7ELtdfrC6vY3i
         8NfQ==
X-Forwarded-Encrypted: i=1; AL+hErFGLxfF8K01lyxiVyt9hOdfqNy0S392FY45Mi+1RQPpklmO7Lngk8J/gaDK2BxxF93NNKcYCMQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+W61xUX3Mf/GToiusbQWV9UKtVEDGy0QprIiNpIeYBxWr/Y6R
	hhddFw7KPIPtPgkZPV36QV/i6y48YTQj7oPq240h0ouBqRir+iFq/rxW1j5VYPw+FKV59uXdPDm
	Xq6Zm/rqVPHGaz80QdqIO+x7kP16JoLWZxAu15AJO4FyGoMbZ9/YkiJChoP6J08y9A0mLp93WBw
	R+ZParZsCWVEg2dNjQPCQ2N/ypWBLVeb9rQA==
X-Gm-Gg: AZFdTZdChBJ3vhlc0pIo2GbU4uSTGnBifyQDtk236ggB5ceylWOsu+M34njqWVuqxXu
	wqTvJI3gdFMCqQDxkAOS0iytKXK8HWIIpSRegeD79pQuPQnLwAP6ehwfMxgAoMi9Du3ViuNY5mo
	LtwqD5VVaJ7CEGiND6hUh3oKvChHQBis0Lk8h48xiNko9glv5se6OwdCbdFYhQQz46DpAV
X-Received: by 2002:a05:690c:f82:b0:8b4:e905:e785 with SMTP id 00721157ae682-8b919297dfbmr2126007b3.43.1797905986112;
        Mon, 21 Dec 2026 18:19:46 -0800 (PST)
X-Received: by 2002:a05:690c:f82:b0:8b4:e905:e785 with SMTP id
 00721157ae682-8b919297dfbmr2125807b3.43.1797905985477; Mon, 21 Dec 2026
 18:19:45 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217-stmmac-safety-fixes-v6-1-faa1ed842f2e@oss.qualcomm.com> <179783995732.3147.10385315819650287785@kernel.org>
In-Reply-To: <179783995732.3147.10385315819650287785@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 10:19:33 +0800
X-Gm-Features: Aa3M54qS9KOAah4WwcPXRw5QmMy2LNqxttzD8oEP3_uG-xE0kvigEVY6vqh5X-w
Message-ID: <CAPTcHHSn6=VsbS-ehWKfw_VJmjfo+UguxEfQyVdSi6D9xuyY+w@mail.gmail.com>
Subject: Re: [PATCH v6 1/2] net: stmmac: dwmac-qcom-ethqos: fix DMA reset
 timeout after safety error
To: netdev-bot+sashiko@kernel.org
Cc: mohd.anwar@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
        maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch,
        davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
        pabeni@redhat.com, mcoquelin.stm32@gmail.com,
        alexandre.torgue@foss.st.com, brgl@kernel.org, bigeasy@linutronix.de,
        clrkwllms@kernel.org, rostedt@goodmis.org, linux@armlinux.org.uk,
        ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org,
        john.fastabend@gmail.com, sdf@fomichev.me, fancer.lancer@gmail.com,
        andrew@lunn.ch, netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
        bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: C1YfsEzPBsE8nENrkXROGXMQB_Tgb6dA
X-Proofpoint-ORIG-GUID: C1YfsEzPBsE8nENrkXROGXMQB_Tgb6dA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAwNiBTYWx0ZWRfXzmrwk/yeKHPp
 0XAgtYOSF5OS5/ijTE53XzfWGHujLnWUJCyVYZQdE9Iy4GTCnYPJgxKMsALX94LPD5tWVl9KUdQ
 Qn3wyTuAbP7OEzOtR8WQ7ClhYMfCG98=
X-Authority-Analysis: v=2.4 cv=R4KWitRX c=1 sm=1 tr=0 ts=6b29de43 cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=9R54UkLUAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=0wrxjEsnTtJ4lXzq7f4A:9 a=QEXdDO2ut3YA:10 a=O8hF6Hzn-FEA:10
 a=WgItmB6HBUc_1uVUp3mg:22 a=YTcpBFlVQWkNscrzJ_Dz:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAwNiBTYWx0ZWRfXyMucEjNy+3jp
 ZKNYs2RckHBEcpWNVfber6OsjNkPpMql2xnjCHHGZnx14WvcasI9SO0epgQYTVayAl0hM0aelwn
 S0if1wXQUSlT2h+7xk+1aL7h6w4QCxFNbRkNWRhDUAB3idgdBGTB4Sonylwh3WCLHBxCQ7b46ZW
 6PjlxAiicYas2xzi5m/1poI+RVkbb8Bx0hZS9rimNDW/7Nmv5KbwY1DcgwTruQxyCFa3cHD4H0L
 VETqEgBnsF98d6q/HKDx9DrQW59MaOunxGUuI2L4YSrcelxONou6rDMqIKhFpUO7h6LO30VF9YM
 c1qM109TdD/gJN4pW5hjgd9gJEsV9Bsg/2dFoxYlF2p5WtsfaMT+b8gqGevvrGI0LQJeuOpHA6u
 wi7Rrd8vrX1TBV/OjJDebG8lrAke+LQRVD7OFhP7+yzmqYb+ZUOkN1/vyVr5laaMzZrvtTiqH9r
 7ORfPg36NYU2fWLPXaA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 bulkscore=0 suspectscore=0 phishscore=0
 adultscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220006

On Mon, Dec 21, 2026 at 3:59=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wro=
te:
>
> Thank you for your contribution! Sashiko AI review found more severe
> issue(s) in other patches of this series. This mail is only an FYI, in ca=
se
> you want to address the nit picks below when you respin.
>
> Low priority / nit picks for your consideration:
>
> - [Low] The commit message understates where the fix applies and
>   misdescribes what the code does.
> - [Low] After this patch, the comment in ethqos_scmi_setup() (dwmac-qcom-
>   ethqos.c lines 848-859) no longer explains why the code is there.
>
> --
>
> net: stmmac: dwmac-qcom-ethqos: fix DMA reset timeout after safety error
>
> This patch adds a pre_reset hook to plat_stmmacenet_data, and
> stmmac_reset() calls it before the DMA reset. The Qualcomm ETHQOS glue
> uses the hook to turn on SGMII TX-to-RX loopback and the functional
> clock. Without this, the DMA soft reset can time out when the SerDes has
> just been powered back up after a safety error triggered
> dev_close()/dev_open().
>
> > After a functional safety error (TXUES), stmmac_reset_subtask() perform=
s
> > dev_close()/dev_open(). During dev_close(), serdes_powerdown() shuts do=
wn
> > the SerDes. When dev_open() calls stmmac_reset() shortly after
> > serdes_powerup(), the external PHY has not yet recovered its CDR lock,
> > so the GMAC4 RX clock domain has no clock and the DMA soft reset hangs.
> >
> > Add a new pre_reset hook to plat_stmmacenet_data, and assign callback
> > in Qualcomm ETHQOS glue driver implementing pre-reset setup (SGMII loop=
back
> > and function clock enable), and performing the pre-reset check in
> > stmmac_reset() before the actual DMA reset in stmmac core.
>
> [Severity: Low]
> Is the safety error path the only way to reach this timeout? Two
> userspace paths do the same release/open back to back:
> stmmac_reinit_ringparam() (ethtool -G) and stmmac_reinit_queues()
> (ethtool -L).
>
> stmmac_reinit_ringparam()
>     if (netif_running(dev))
>         stmmac_release(dev);
>     ...
>     if (netif_running(dev))
>         ret =3D stmmac_open(dev);
>
> Both paths run the same sequence: serdes_powerdown(), serdes_powerup(),
> then stmmac_reset(). By then ethqos_mac_finish_serdes() has already
> cleared the SGMII loopback.
>
> stmmac_release() drops its runtime PM reference with the asynchronous
> pm_runtime_put(). stmmac_open() takes it back right away with
> pm_runtime_resume_and_get(). So ethqos_clks_config(true) never runs in
> between.
>
> The new hook in stmmac_reset() covers these paths too. The only caller
> of stmmac_reset() is stmmac_init_dma_engine(), so the hook runs before
> every DMA reset on every ETHQOS variant. That includes RGMII-only parts,
> where qcom_ethqos_set_sgmii_loopback() returns early and only
> RGMII_CONFIG_FUNC_CLK_EN gets set.
>
> Could the commit message mention these other paths? Someone bisecting an
> ethtool -G or -L "Failed to reset the dma" failure could then find this
> fix.
>
> Also, plat->pre_reset() returns void and only writes two wrapper
> registers. Would "pre-reset setup" be more accurate than "performing
> the pre-reset check"?
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/=
drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> > index d24509a4b4d7f..6596b5b9d74ca 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> > @@ -632,6 +632,20 @@ static void ethqos_fix_mac_speed_sgmii(void *bsp_p=
riv,
> >       ethqos_pcs_set_inband(ethqos, interface =3D=3D PHY_INTERFACE_MODE=
_SGMII);
> >  }
> >
> > +/* QCOM GMAC4 DMA soft reset requires an internal clock reference (SGM=
II
> > + * TX-to-RX loopback) when the external PHY clock is unavailable (e.g.=
 after
> > + * a safety error brings the link down). Without this loopback, the DM=
A
> > + * reset bit never auto-clears and the reset times out.
> > + */
> > +static void qcom_ethqos_dma_pre_reset(struct stmmac_priv *priv)
> > +{
> > +     struct plat_stmmacenet_data *plat =3D priv->plat;
> > +     struct qcom_ethqos *ethqos =3D plat->bsp_priv;
> > +
> > +     qcom_ethqos_set_sgmii_loopback(ethqos, true);
> > +     ethqos_set_func_clk_en(ethqos);
> > +}
>
> [Severity: Low]
> This isn't a bug, but should the comment in ethqos_scmi_setup() be
> updated? It still says the explicit ethqos_clks_config() call is what
> sets up the wrapper before the first DMA reset:
>
> drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c:ethqos_scmi_setup=
() {
>     ...
>          * whether the device has already gone through one real suspend/r=
esume
>          * cycle in the meantime. Call it here explicitly so the wrapper =
is
>          * always configured before the first DMA reset regardless of tha=
t
>          * timing.
>          */
>         plat_dat->clks_config =3D ethqos_clks_config;
>
>         ret =3D ethqos_clks_config(ethqos, true);
>     ...
> }
>
> With this patch, stmmac_reset() sets the SGMII loopback and FUNC_CLK_EN
> bits through pre_reset before every DMA reset. That guarantee now comes
> from the hook. The rgmii_base mapping and the link_clk handling in
> clks_config are still needed.
>
> Neither comment mentions the other mechanism. Could the ethqos_scmi_setup=
()
> comment point to pre_reset, or the new comment mention the older path?
>
> [ ... ]
>
Will update these commit message and API comment together with patch 2
code change.

pw-bot: cr

Best Regards,
Hongmei Xu
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261217-stmmac-safety-fixes-v6-0-faa1ed842f2e%40oss.qualcomm.com
