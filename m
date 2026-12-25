Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798186506;
	b=ARS7665mJ9ZPA1LREqWhmoYuDqbdKqcGy6O/CaWwlsjRQob+mWz4KImPUqSPWcUUWBGo
	 BQEw526GGJ1enurFCwezROgwNWlwSoE/lr8RdtSbbofIizyCTyWLJ2V3yC+2WxJLzSm8p
	 zN7KSnXlHVXbGjBShFQ5Uc4++2Fq+/LVrWcTsLVGMerJw1DH8CrazELUKpnp5zUUI+xmu
	 B9zoldcXF/S/ZXcQIIF0ctlcQBIJNh+Sn7tptRTNJVctpD6MM2b3007Cwu7oOaLPA7tIU
	 WLTMPhkhw+ODGwr7CNHb9oV1oLczo1BchWAX/EniZO+sZ5kJo3/mL6dFUc2fdxLT2Sg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798186506;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qYFbES5XC568WoLNo0H9dFm4sXgVvNA1ljw7eCvVN60=;
	b=VuIzrBQ5ylYwbYWj2r+qi3DGhbcy0LAH7Pb8reF/LnCj0mXtwHVTSHkmDBQBReHoXoEf
	 Fe0Z3DSGLd1HlhFc0a8rib/vBAzos8YwLtTJdrmPgAJJvLfzmrGl65Uq4ssZdZbvBNEbY
	 X99fl8H13vRGSZ+RLFAIYEZD9D07i5hMJabp3lApGHoiffxBHem2orojtEuzt0qLKdxLr
	 WWj9wZ+fGN6pKcGqK80DSnVLH7LbNAxQZCVUNobnKWnqf0imY0SzgvGzeadkgXw0dvMfs
	 KB28/sP+Un6jUJfMNj6fmBV6kZPvG3nZqI8mF0USf/+lz6iKcmdPS+A8JWLxmIFtTuQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QUrdAD97;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UytKNJzK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA7A3606A33D
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 08:15:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA7A3606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QUrdAD97;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UytKNJzK
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP86F9A4171826
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 08:15:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qYFbES5XC568WoLNo0H9dFm4sXgVvNA1ljw7eCvVN60=; b=QUrdAD97pni5DNQg
	MiHnp7pk4jaRl9nxfsXVP1q7aS7rN2f0gA7qOLRG2IbXk1I7ET/KDT414O8HCYCL
	/vS+vJXpu1MtROIgMDfVHyE/JtlbFnH0301fuzdW/YzJ84cBTM5rH3tNfd4Mo2ex
	a62XtfqRxO3ljSvAScCf/76P2CnnJocBtgMwZ5ZAc1yA6txV5JPsz3vmo3Utf+3G
	D1iUi/eIp8xd7rJvyzHSCI4v7LzmnxDR2U5h4bxxXK8z6XzwSFrE5PZnDiXLdB0W
	zMtji9jYCFyhbxqhiYB9j8zH8f57WbrCobVZOuYXiya0WhU5YGtaKhtHYQkypC1p
	b/dMVA==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js86b9ma0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 08:15:03 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b9384b4076so20294247b3.3
        for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 00:15:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798186502; cv=none;
        d=google.com; s=arc-20260327;
        b=heDVW8lcdJ6wMlgbItDez6u75Q/gKN9Egjfr7Vv4feUoGOXVJIwAfvN6Dkz1UGRuA5
         7ZcMzjjd8QCk1p7AMh0buquHV4Mn1eEz5ga53Q/5K9O9sAk43MADVmQaXq+ssGQc9TUq
         8c6ah2fu03GNHd8C9aazzHt5ZW09xU9HPN6lkbgquQ0reU+MU0pW5qo3XLaK1iT7S6Ou
         +12Zz+JbTuoU7zBDNj+gQQnKSuRBGvAvyUz8ZxlpxxDPo2aiSiI9xZtI8nF+nUEDvDKh
         idqNJYPEoap+CYOKSkYBwspnqhE+16AIKF+gOzuJhVp8AVfVEacGpX4AYf4bNlrs1LfN
         B8Yg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qYFbES5XC568WoLNo0H9dFm4sXgVvNA1ljw7eCvVN60=;
        fh=Wbp8YRtaM3+ZL47gCQsUWg9VTu7O2pHD5uZV/Ode5s4=;
        b=OZDTSXUBufcwhqYEfLO3cFsSc6FbK7a+zvqMecoeOX4GduJ0NzHLdLG6GEZIMvfc2T
         JyPHxTJGd/zzQqUFs3S9C4Axu87uGE+t/0Y8hxgish9OVhSKe2BnVygOMEnmv7PzQdf3
         K4dshbojkHLrSKUtV+Oq1juovqhqQiC7+7Tmyd4EM6QnqqgcicllpNTdqWLXrDCuzXd5
         UOiE4GSOrX5NlVGG8wYLl3vQfSaYOnKqHanjuIed122hEcbHcvFc14mdMhV2tnKubNpT
         DW7O+cTXaMV2zTzKNo4/jphZP2LX1C3mhbQSrp0tjKxhHqKV+a9XNzg/FpDkJTy+mAaZ
         iTjg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798186502; x=1798791302; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qYFbES5XC568WoLNo0H9dFm4sXgVvNA1ljw7eCvVN60=;
        b=UytKNJzKu+OnDDM6Sp3phKwbiC/4adlXAtPuY9+cOl23EgZoCf7ITAMxaiyFePR38M
         EXMvEZygh3g6zYGAWd2WP6PGxV7tXxB3uVCTI41LU0YiHGamoH9hMqrSNwfaWw9AHIn8
         sQUQkBWrdlCkhb5UZwBs7C1C3sVT3DDK5ri7FsD4w79HHjFIk9mihPri0DgWvrG16b+7
         GMXpG9cXzPnJYFYgg41fkZNJzSJSDBK0/jyDYO6IbTur0EXoXD32bnt3maVeqiS/z+xs
         ysKuA/HJFvJB+mmXInP76mhSInQt576Sk8Jtk+C2uKoQV81X36YpafhSobEfGczjQyNH
         Woww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798186502; x=1798791302;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qYFbES5XC568WoLNo0H9dFm4sXgVvNA1ljw7eCvVN60=;
        b=x/YC705qcurWg8TgdxsKvr12k4yCR7yrqukRSCrnM2Y/DWCdmLEMfrOeKU63apLUN/
         ynJQ0x46qwYtha9JbNm/FyHT21zAfJ7pzcADQuEEiVJY954f1bzm1iJpEN8nnidt0Cqw
         Zc6Fjr/xhqTN80ZGmTvz69fSGILvIiAH9wo9bSh/7P/lLZCxrYFgwSC3O488WxLD0wRs
         wa/amf8rgVFZTAqJJgHCDi5XvX/orrZqjJvexIPBoKPXatjPwv6ShAQO5a6oDZRLLxMe
         UgewySoZwRGWbl9pXnXiWkHvl2AL6IZc6OtsdfQzLwl1rt6VV1axUMAfoLULvGX8YB7Y
         hSiQ==
X-Forwarded-Encrypted: i=1; AL+hErH4BsmCoEagxa5FAN9OMSlnQ74d2ZJ5qdJxHa5xdJPKcEl8LNzWqhzFO/Wco8KPfZ6rshzSxj4=@vger.kernel.org
X-Gm-Message-State: AB4q+uF49hg1PzU52v0r0lTDkFr7TSSSKFC++RfGXaXwLuSGGSUA+TJd
	F6Nk0nAgGU9ON5DMXG5fWqei1keekBERdtciRwPYNj30Hc/49mDAQUA3zD0Xjbi5xoKWtQ9/G4T
	fz+KTyuz+TcXtsFrtGukkxGnz7ZBOzaF6/yuYTdCnFcQykXczaFyZ6S6uG3MqWapx1urwgHBeeE
	m4ce5QDIOtesxxovkb340Z0UvWBN5ZWaMr8Q==
X-Gm-Gg: AZFdTZdJazhsFcnyguw4qkXUbvi2Mo1KA14zQdPVvS6gvGDkl/pvZpH4yOlN6jOH8gn
	3j9JJUg5T1MsPSYORSb5CdtYWDFoUlb2bkNopxp66ccxyUnKUye8PoLGvaNwqBTomxVbVHIPHb8
	9mmlL6hqiMB7SvqTU5Z4WgiL7lHcZ6XM5mLLLli30fZTJqZZ2tUNBJDGtcQDETRUS4S4q1
X-Received: by 2002:a05:690c:6605:b0:8b0:f0cb:80d9 with SMTP id 00721157ae682-8b91931f10emr33956027b3.29.1798186502235;
        Fri, 25 Dec 2026 00:15:02 -0800 (PST)
X-Received: by 2002:a05:690c:6605:b0:8b0:f0cb:80d9 with SMTP id
 00721157ae682-8b91931f10emr33955987b3.29.1798186501823; Fri, 25 Dec 2026
 00:15:01 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-stmmac-safety-fixes-v7-1-389c805d33e1@oss.qualcomm.com> <179803881974.179043.3418396988199386561@kernel.org>
In-Reply-To: <179803881974.179043.3418396988199386561@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 16:14:50 +0800
X-Gm-Features: Aa3M54oga-IFQ5uef-Z-Rpg64J4RKkfoYAupNmUV7hecpnlELQzb8m0_nFiswLU
Message-ID: <CAPTcHHTyMK84OGaetPKjZepuqc4KiMu_1AaNTXk=0u4iKRW79Q@mail.gmail.com>
Subject: Re: [PATCH v7 1/2] net: stmmac: dwmac-qcom-ethqos: fix DMA reset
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAzMiBTYWx0ZWRfX+/0dVOPdfyZV
 oJkUadR+UcuLg5WZjH01mHYGaPMVhMf2M1rtLub4PPmkZ2I2oJNPqjE8J33mTiR5RPX4/Jmt8Yl
 kEykIvB6x4Lgs8d7dRYPK792p5JiONE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAzMiBTYWx0ZWRfXwOqKi3Om53nl
 zLPaOwDLFEHXgHrzLxBQQZE3Fl7iU2v2fM6uq8q1q7eogMgEYYL2CAjSDWsaK95fNrxR2cg2Oxn
 dikXXwMKLWE2fOGyJhTPBExYBAlIcNq0UfBQke5JnfvMXenPl+akhUdKs9MJUCHaSDaAOefsc8j
 ShkYC/1Uqa9tqb56IETe/1UKjgoSpUOmMXqlG4zOmdNEDgusABjM92m29ZGonHODU6TGISXt2vp
 tydw0JWrkMpTvXDf8oS5jQdBIpkmrEsjyHJKkqPrBNrxJfUV3GFbHyKFPX5EC/itSu/i0sfR/DG
 5liMBjZi8lQ3/3mJezT1vH+NT6JFcM96kcNNccnmWXyQ/bClrSVJjf5ghXdamzeKVJjfSqJHo68
 bAzinYq/iQpc/9NVjh2dgyI8STVUsldts0eqOf6Ncx8QuwQd+C7EhnpHgQEkJuD7IfubPVoJWrj
 acNuzqkfeFswPDVaqhA==
X-Proofpoint-ORIG-GUID: JxuOENlI-hfnYroGEjC6RsE6yfVRLxOY
X-Authority-Analysis: v=2.4 cv=Cr8q4X4D c=1 sm=1 tr=0 ts=6b2e2607 cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8 a=0wrxjEsnTtJ4lXzq7f4A:9
 a=QEXdDO2ut3YA:10 a=O8hF6Hzn-FEA:10 a=kLokIza1BN8a-hAJ3hfR:22
X-Proofpoint-GUID: JxuOENlI-hfnYroGEjC6RsE6yfVRLxOY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 malwarescore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 impostorscore=0 clxscore=1015 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250032

On Wed, Dec 23, 2026 at 11:13=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wr=
ote:
>
> Thank you for your contribution! Sashiko AI review found more severe
> issue(s) in other patches of this series. This mail is only an FYI, in ca=
se
> you want to address the nit picks below when you respin.
>
> Low priority / nit picks for your consideration:
>
> - [Low] The commit message does not explain the real precondition for the
>   failure, and part of its wording is wrong.
> - [Low] The comment added above qcom_ethqos_dma_pre_reset() (dwmac-qcom-
>   ethqos.c:635-639) says that "QCOM GMAC4 DMA soft reset requires an=E2=
=80=A6
>
> --
>
> net: stmmac: dwmac-qcom-ethqos: fix DMA reset timeout after safety error
>
> This adds a pre_reset hook to plat_stmmacenet_data. stmmac_reset() calls
> it before the DMA soft reset. The Qualcomm ETHQOS glue uses the hook to
> enable SGMII TX-to-RX loopback and the functional clock, so the DMA reset
> no longer times out after safety error recovery does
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
> Does this description leave out the real precondition for the timeout?
>
> ethqos_mac_finish_serdes() turns the loopback off on every phylink major
> config:
>
> ethqos_mac_finish_serdes() {
>     ...
>         qcom_ethqos_set_sgmii_loopback(ethqos, false);
>     ...
> }
>
> Before this patch, the only runtime path that turned it back on was
> ethqos_clks_config(true). That function is only reached through
> stmmac_runtime_resume()->stmmac_bus_clks_config().
>
> stmmac_release() drops its reference with the asynchronous
> pm_runtime_put(). stmmac_reset_subtask() then calls dev_open() right afte=
r
> dev_close():
>
>         dev_close(priv->dev);
>         dev_open(priv->dev, NULL);
>
> The device usually never runtime suspends in between, so no resume runs.
> This path then runs with the loopback still off from the last mac_finish:
>
> stmmac_open()->__stmmac_open()->stmmac_hw_setup()->
>     stmmac_init_dma_engine()->stmmac_reset()
>
> Could the commit message mention this runtime PM dependence? It could
> also say what was incomplete in the Fixes: target 3c466d6537b9, rather
> than only the PHY CDR lock.
>
> The subject and body also tie the problem to TXUES safety errors. The hoo=
k
> is called from the generic stmmac_reset(), though, so it runs on every DM=
A
> reset. That includes any quick close/open, stmmac_resume(), and possibly
> stmmac_change_mtu() via __stmmac_release()/__stmmac_open(). Should the
> description reflect this wider scope?
>
> The phrase "performing the pre-reset check in stmmac_reset()" also seems
> off. plat->pre_reset() only writes registers and doesn't check anything.
>
> Finally, the hook is installed for RGMII-only compatibles too, where it
> only sets RGMII_CONFIG_FUNC_CLK_EN again. That looks harmless, since the
> bit is already set after the POR writes and nothing clears it. Could the
> commit message say so?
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
>
> [Severity: Low]
> This isn't a bug, but this comment reads as if all QCOM GMAC4 hardware
> needs the loopback.
>
> qcom_ethqos_probe() installs qcom_ethqos_dma_pre_reset() for every
> compatible. However, qcom_ethqos_set_sgmii_loopback() returns early unles=
s
> needs_sgmii_loopback is set:
>
>         if (!ethqos->data->needs_sgmii_loopback ||
>             (ethqos->phy_mode !=3D PHY_INTERFACE_MODE_2500BASEX &&
>              ethqos->phy_mode !=3D PHY_INTERFACE_MODE_SGMII))
>                 return;
>
> Only emac_v4_0_0_data (sa8775p) and emac_v4_0_0_scmi_data (sa8255p) set
> that flag. On other GMAC4 variants such as emac_v3_0_0_data (sc8280xp),
> the hook only sets RGMII_CONFIG_FUNC_CLK_EN.
>
> Commit 3c466d6537b9 limited the loopback to sa8775p-ride-r3 on purpose,
> because its AQR115C PHY gives no RX clock at reset time. Could the commen=
t
> say that only platforms with needs_sgmii_loopback need the loopback?
>
> > +static void qcom_ethqos_dma_pre_reset(struct stmmac_priv *priv)
> > +{
> > +     struct plat_stmmacenet_data *plat =3D priv->plat;
> > +     struct qcom_ethqos *ethqos =3D plat->bsp_priv;
> > +
> > +     qcom_ethqos_set_sgmii_loopback(ethqos, true);
> > +     ethqos_set_func_clk_en(ethqos);
> > +}
>
> [ ... ]
>
Will refine commit message accordingly

pw-bot: cr

Best Regards,
Hongmei Xu
