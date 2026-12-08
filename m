Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796703757;
	b=q61g4I2Xi4e1QddZolduLy5ASOUkcwXjVEv9TxwLEgV7dgLaoLTd/mmnuvAwZlSZd6Fv
	 e1kEBeYfcPOcGeyf3vbg1X8qXilifp8YiC6YOhDbZk+Fx+z4SltwmpqBqgUffpT/z7ROE
	 K5ogZrRW+Is63Hpc91r73JBYxjPoQx4u1/2vT0b5ONC3hn8UbDfRC3FxF5EhDQ0MYdv4B
	 9owU5/7VC2kOU5ySsmdh8TYerIqnJ5NStDvAuv8aZz5OisMIdcMqVfUkes99nBEoW5ku0
	 bCtWo6sQffCamKpNT1KaOEnFHmOpLbyk9J/i1UQkR/3kwdixsOsZEUjr+Ied7Wbc4/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796703757;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=r7qtxOUlHbbZ+1MWo1xgM0w4msOk/W/aIe4dvE19Pus=;
	b=ftuoAovCkp9CumuF9y+yROsQZX0c1LJdS1nOm5Kz3oGHk8jFE3qXmknaOjqUPm98e1Dl
	 GGHsFlhIrXzZ47lE9H+6Xv1XBMMv+RZjPaNoATBq7Dap7AOddX/IrwhZ9BTlWwEnbTfZW
	 cbnQb7Lm/6Tmeq/ucIbo2Y+oEVO0Ut/4Eu15u+rMl6TiKKDOUPmbTtYImM0fEIXPCMisY
	 pSDWJNsbJ3BJahpxe49BP9m0BJalm6K8mwlN/4jB6L22PA4mo9AUBoZSntzcp3ieWgQh3
	 hYmLedqrVNnVgHu7vePD7+p3gWwUMKBAieAmz658C4K9sUuvtTfvCulpTAHiHMQ/vxw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bcGWqEqh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iOCYZzJq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EFEB606A32D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 04:22:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EFEB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bcGWqEqh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iOCYZzJq
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDOjs420838
	for <netdev@vger.kernel.org>; Tue, 8 Dec 2026 04:22:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	r7qtxOUlHbbZ+1MWo1xgM0w4msOk/W/aIe4dvE19Pus=; b=bcGWqEqh7ldK91FJ
	nWeerhN2mjisnuQKzWyE+P9mN7hWTxrWwiq4OLAsr37erH8fyAZ1rDQ+OetrmGW8
	DPWhvoeTATk7u66DoVF0ba9cON8Y69b0cciDmCosZ62O+XXBMA5a4IEc+E3WUt+L
	E4QMftXEzsFN7Ds0dnRBpYwLcCfMWtPNjhwpygVxU0mHlJuugSiQuwQDvERBdzZE
	OfzEelamdZHH1o16DA5EMLnuRJeGPiQDzfG1uDPSolnbenesoc05mEFoKOMv5O/e
	eNul3W7PYEuSRg7/Yw5f0KB6xsZluIzcfddbolb34461zrtg0q2cgzb1bLsm7GKq
	4tn9tg==
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com [209.85.128.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtauc8rr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 04:22:35 +0000 (GMT)
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b4ca583164so6998087b3.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 20:22:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796703755; cv=none;
        d=google.com; s=arc-20260327;
        b=H8VxYow9FnYOjlubrO4sJsZcHyM+1MJkTpba+6HnRqXPajTEkCFTVhVFE2HFpC3KXX
         IkZZLPQcOGyzFTATmR3OSSh0F0uEYYK5c6BQ/T7r0YldtqqYkKEwnnXSlhwiUEacESFH
         3Gh3+Yq82f//JdsbT0atQAkdJZRPT1biM5kP3sDlz6a6WKniUWtNPYY6yPoEoQVzSaZ0
         T7v4SIx81FoKtDGdhKA1mvjsNdDEwU+dBzJ5ecZpbKuJM/QlB6XLR+7y2TCeAD8PksuL
         L0b0hl8CB2GQ9c9jd73qH+c46T3xNlAuNEAkHowBcXPf/RmiPtfDbC6Q/ti1JmuXlx7G
         2BhQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=r7qtxOUlHbbZ+1MWo1xgM0w4msOk/W/aIe4dvE19Pus=;
        fh=V8BFMb9gCFxE/Ndt5WDfxHKP3t0R/bV9tppvzebt6Es=;
        b=noyIfHq++qYZ+gu9arbUBTW9tX+cVpEn7wf6AVbUKqmXlRNd1zE1gzu+h+ZzUuScX6
         UXhUOmpi3MjpV0EpvssQZU8GKdEoAV9q+xnM2VwoVL7n1NsxnZumhPM9E6kvydbgRMLo
         +mLxe1Yy7D306imMBzazevt2WsgQLQs8tH2tFipNpgLjOOZhoM/qkzg2G/D3z4S5tYOk
         f159g0xoin/3Jmj/XvUQnz9oelT+kIQoC2CAY4o7AHYWNisMqgsoVz5B43BQoY4nDUIm
         +2EGApIjbjX56ygIaKo66HaAv7Mt6h2FIuH8AWUGsJTjEUG0EaeV3i+Nx9KwiMXV/9Zj
         eGUQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796703755; x=1797308555; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=r7qtxOUlHbbZ+1MWo1xgM0w4msOk/W/aIe4dvE19Pus=;
        b=iOCYZzJq2XonWteXbiPa4sAwYPyUT15YGvdFBHM9DhSP7cJmAwBvt648rfKB1OVIiP
         dZcJPcsK/JAkTeizdMY/Eq3JEFyJqdkm/35V0Frv+0w2kFjNAvBIdp1zVOg10jj/XFXN
         9eIqXwcwfoYaWoGu9oylveHxRY14/1CJ0f66+s5ptXbgfPTXEd6cKqzHR86g7Po9UL66
         LqoRv365ZBu1JTIOx0DQTsTK5DXs4jox8QMvkHnWNZbqhbpwSwiXU9YWPuGEWWbsz4K7
         hkNB8R5NcEEOyP7V1JUw5p/bY9nviwW9syxAEhCUUj2eCCPPGbhp+gyz8fe75qsfDuTv
         AYCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796703755; x=1797308555;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r7qtxOUlHbbZ+1MWo1xgM0w4msOk/W/aIe4dvE19Pus=;
        b=1E/fDMfUW76QUdO7gE6KbX+dN8qWaMgRlxAu0DELwm/EZ2Fx9bwoFiOVk9ggPmvbH/
         T7FGaxPBjY79s90QthhI4g1kWsEAuDpGV06xF26kkWnkuZdS+9X9ogdLYDXkXL7Zt8/+
         x4wMp8PfvW2Z8Pajdf1W9LWex6Covv9DlLxK2kbFujS4XH/1JIizigw6eAoU86XYZ0gH
         idBXbO1747EH2QnUlXJsiy0wgQkz2TqKl63d/2WJ3ZAGlij7QIE0IC9yZ6i25CkeoMQv
         DRvjOH2US4p9J++LnlmW1Kb3+xkeVULIoJrb+WJOpV4Cdv1lng6Ldi6aQr7NrkEQsvRt
         LhgQ==
X-Forwarded-Encrypted: i=1; AL+hErEDAXU/vIzU2MkJOE2oPx2MjRD8UD1r5DCvmXr1QxLo+NAnLhh5rJzeQ8CA1o7PeeWt8GDU2lI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEij2hrGvEb1HKLLt3eQ5gyhHAEW7aJyH0FpkUEqOtv2r8k7K0l
	PRK3RNFFIFlrcOwif8T49N1w0e7aoMGVxoxZpQJVEFNYJWBq8wPziJ/cVLbC6Sp/idy4GbYAn1q
	XqZk7VuK6m1BuqlKjZRyhrOkQAEPVezzDaS5LjmzZUh8IqiXvqWELuTGLyu1krT1l+ExgeUs/49
	CkQoqtPX3dN0PmbXOiNqx1iTRAiMEbU+A6NQ==
X-Gm-Gg: AZFdTZdY57BNVs4iM0UJn2VhB/nmy7uSTALwt8nX7JnXwqC590n+/hmt2r+1vW9M4SU
	mu93lZx91qSaQ1DJaBdRMQsTFszOBjkG6p9RKqjMXxaINenSuhG22fQ06+b0YA+POJG7reYY9Tp
	023DaQnjTt/crzqMmkxrAnL9WmtcpQCUiNIwJkEzuR+u+cG2UdCLnubGT6rQ==
X-Received: by 2002:a05:690e:1448:b0:67d:e460:78c1 with SMTP id 956f58d0204a3-6801839954cmr1014613d50.24.1796703754726;
        Mon, 07 Dec 2026 20:22:34 -0800 (PST)
X-Received: by 2002:a05:690e:1448:b0:67d:e460:78c1 with SMTP id
 956f58d0204a3-6801839954cmr1014596d50.24.1796703754334; Mon, 07 Dec 2026
 20:22:34 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-safety_fix-v1-0-ff8edc23f44c@oss.qualcomm.com>
 <20261207-safety_fix-v1-1-ff8edc23f44c@oss.qualcomm.com> <axa8vGuT8jK6PY9o@lore-desk>
In-Reply-To: <axa8vGuT8jK6PY9o@lore-desk>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 12:22:22 +0800
X-Gm-Features: Aa3M54qMqRd-aODn7MyfFqPeMtMmBS_MmjlRU0OHCfTC5FlproyVnr-a8P6Z9sU
Message-ID: <CAPTcHHTTgTfh-rMZD0CUaiUmYJGyDaEb+NrC6n--WoYPb2qw5A@mail.gmail.com>
Subject: Re: [PATCH net 1/2] net: stmmac: dwmac-qcom-ethqos: fix DMA reset
 timeout after safety error
To: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Serge Semin <fancer.lancer@gmail.com>,
        Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
        Clark Williams <clrkwllms@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>,
        Russell King <linux@armlinux.org.uk>, netdev@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
        Jianrong Wu <jianrong.wu@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAxNyBTYWx0ZWRfX03Bud81kIiGP
 MDhmQY6xAABWtkxczL9YBCO27wqZgI3+qT4Zng8Llogbc8g998UM1+Uzw0FkPx6hs4JJVTkEQXQ
 SNUouKuWvBXcAcrndfeODjCHiDdcdZM=
X-Proofpoint-ORIG-GUID: 2iu120a_Vlf1_ik85wz23XmcbGraxou9
X-Proofpoint-GUID: 2iu120a_Vlf1_ik85wz23XmcbGraxou9
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b17860b cx=c_pps
 a=72HoHk1woDtn7btP4rdmlg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8 a=ROV0GIbgJGAQjm663cEA:9
 a=QEXdDO2ut3YA:10 a=kA6IBgd4cpdPkAWqgNAz:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAxNyBTYWx0ZWRfX6CIxvJhI5Rri
 ocn0RnlA5uWzijr8aQDDQBpn4VnnfDL8R4eTMs0MZ7AWfVUbQN9JyW5mMqb0vrPnYIgEKDTW5mn
 1MM5xW0AvYAqcxqsRxlvVm4PB0rc2S9D1jsIb5UspfCibsdQZ1F5/Bbpiu/7q3RftshnToAGzhZ
 4E5fLcUmQe19zQVcznwRxoj0fPfDYkMaxRuZ+iN7Kwzk+xO94PY+i8R3bRlTE8BRivPCvQm/GHZ
 wsgrcAd7NkbXM84nnJK0Qo5ss4qAX90178VG+W8y7wQAtbGpEuQnFx+ZGWj8xutNOgO/c6mCR8Z
 nIvR42lcpi6hr9xzMVPxWbuYn5V7Wrw7/hmWnSuDecxg/YO3t8C6piIt7rU1ZRXjzi/FV3FBdPE
 lNwb0E80sgVhq5s9Kp2NcHrFJ8QjImATAo3F6XtlAyQSZLVDv1B39tp+tDgZGXIiihvhcn6ZAfF
 vT0qW3Wu4+DXuQ1pluQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080017

On Mon, Dec 7, 2026 at 10:03=E2=80=AFPM Lorenzo Bianconi
<lorenzo.bianconi@oss.qualcomm.com> wrote:
>
> > After a functional safety error (TXUES), stmmac_reset_subtask() perform=
s
> > dev_close()/dev_open(). During dev_close(), serdes_powerdown() shuts do=
wn
> > the SerDes. When dev_open() calls stmmac_reset() shortly after
> > serdes_powerup(), the external PHY has not yet recovered its CDR lock,
> > so the GMAC4 RX clock domain has no clock and the DMA soft reset hangs.
> >
> > Register a fix_soc_reset hook that enables SGMII TX-to-RX loopback
> > before each DMA reset, providing an internal clock reference independen=
t
> > of the external PHY. The loopback is cleared by ethqos_fix_mac_speed()
> > on subsequent link-up.
> >
> > Fixes: 5c2215167d12 ("net: stmmac: Add driver support for common safety=
 IRQ")
> > Co-developed-by: Jianrong Wu <jianrong.wu@oss.qualcomm.com>
> > Signed-off-by: Jianrong Wu <jianrong.wu@oss.qualcomm.com>
> > Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
> > ---
> >  .../net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c | 21 +++++++++++++=
++++++++
> >  1 file changed, 21 insertions(+)
> >
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/=
drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> > index d24509a4b4d7..e1c8451d5371 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> > @@ -632,6 +632,25 @@ static void ethqos_fix_mac_speed_sgmii(void *bsp_p=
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
> > +static int qcom_ethqos_dma_reset(struct stmmac_priv *priv)
> > +{
> > +     struct plat_stmmacenet_data *plat =3D priv->plat;
> > +     struct qcom_ethqos *ethqos =3D plat->bsp_priv;
> > +
> > +     qcom_ethqos_set_sgmii_loopback(ethqos, true);
>
> should we disable sgmii_loopback at the end of this routine?
> qcom_ethqos_set_sgmii_loopback() is disabled just in ethqos_mac_finish_se=
rdes()
> but any failure between fix_soc_reset() and mac_finish() leaves it enable=
d.
>
Agree, it becomes a pair, enable/disable.

> > +     ethqos_set_func_clk_en(ethqos);
> > +
> > +     if (priv->hw->dma->reset)
> > +             return priv->hw->dma->reset(priv->ioaddr);
> > +
> > +     return -EINVAL;
> > +}
> > +
> >  static int qcom_ethqos_serdes_powerup(struct net_device *ndev, void *p=
riv)
> >  {
> >       struct qcom_ethqos *ethqos =3D priv;
> > @@ -951,6 +970,8 @@ static int qcom_ethqos_probe(struct platform_device=
 *pdev)
> >               plat_dat->serdes_powerup =3D qcom_ethqos_serdes_powerup;
> >               plat_dat->serdes_powerdown  =3D qcom_ethqos_serdes_powerd=
own;
> >       }
> > +     if (plat_dat->core_type =3D=3D DWMAC_CORE_GMAC4)
>
> I think it is always true, core_type is set to DWMAC_CORE_GMAC4 few lines
> above, right?
>
> Regards,
> Lorenzo
I also see and considered this, currently in upstream code the
plat_dat->core_type is fixed to DWMAC_CORE_GMAC4, but later we have
huge changes for XGMAC in dwmac-qcom-ethqos.c, that time the
plat_dat->core_type will be set based on the configuration in
stmmac_hw.
This is why I added the check here. If you think this is a concern, I
can remove this check as of now, leave it to the later patch for XGMAC
changes.

Best Regards,
Hongmei Xu

>
> > +             plat_dat->fix_soc_reset =3D qcom_ethqos_dma_reset;
> >
> >       /* Enable TSO on queue0 and enable TBS on rest of the queues */
> >       for (i =3D 1; i < plat_dat->tx_queues_to_use; i++)
> >
> > --
> > 2.34.1
> >
> >
