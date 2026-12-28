Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798448179;
	b=Wspa0qdFdUWtolKezW998NB4lFEI1Pwuw45dDhWU9f7IFWoLvr40rk9Omg9wxxkzKafa
	 MpamICmc/5kKAe+8+eC0VPVBXFP/J9zbVR5lcD6fkdmFcI8QhHohWv6Ejd5bIXjbn/Xvu
	 YzKbixafXgzuCrgoXx/FEW9c8woOGf+PrF36IPs9Af4K34S/mu2w32yl9sDoOvBeuugH7
	 kV4ympqyXK3uIzSis6yCdq0BNVgAfAdylRnFX08kxlR6yjvtQ8tbhVApLcUOXEhvcpiPt
	 ZK8QGWCodDcXC/1+20J5fFe6xp1BNBEitWnAgUqpGebdDP7qftZAQQCOtRvWkn+qVuA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798448179;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=FjIXAqzjMkL4fRni3IHi6c4PDolELWyeLIhum/FxFAE=;
	b=DJxCOjTO+XwxONP3/y4lTCC88GavvcGRYsZc6XsZlvvz92qLPwv36MVrFBAMto15A104
	 6JkOWDL4636UTcs6z5x28ZxiFG9Kw0P3BAXHmiHUGWBavO0DmXWJM5fEME/jWBq1R12xx
	 1Ff5hB5LLNRULfPPfAwXr9i88ANUlvul8oXwFoukmxoxjHFLqBRUuxv4+s+ZkIhlp6KVU
	 IttZPcpRrp676EWSk3lGJDMfw4ySw6YDJnncMp7wWV6qI6iLzswtyU5+mezcs5/niRDlu
	 banCBZCJUMj24p24XVLwW9ruqF40rZlfJ6kQtbOoHRVyx5M0SpmT0PqRHNNlOUvmxMw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EZMJiE3i;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hrrEtnlI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22905606A684
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 08:56:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22905606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EZMJiE3i;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hrrEtnlI
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7pKVV3496272
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 08:56:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FjIXAqzjMkL4fRni3IHi6c4PDolELWyeLIhum/FxFAE=; b=EZMJiE3iEO1Z8QWT
	RaLUcr0S+Kv+qLGmnckar5lai7bq8KPq0rqFnqhMB28RLk0DskTKnJN6qbjJeeiP
	nFMbsIIZjXpbF8FDvDp3Oa45AhilkGnAmPPIIWxZSXEvdegG00qGi8sSO6Odbmin
	pOqkyz6ljks1YZAefFcGmNuOZcmI1zFkvXLvDWqouVbpZeFu+7iikVGfCnfElH/t
	QEPCFI2nTmRIoklwuUd6HbRb74OiffpMyyAd0ffVO99ltU9pHRwfEzC7JNQgqnyQ
	cAWTNzy+9HC1BtFGYioSdSwaTf3t5s+Tel9QcTJKNYwWaU2Phzkwy4WY9n8mTcem
	N1R9IA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt39fcrg3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 08:56:18 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b57ee0749fso4129202a91.1
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 00:56:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798448178; cv=none;
        d=google.com; s=arc-20260327;
        b=JkhwL+DB9r4xEYx3vldqY9k0GUubP0T5+d2iMTyqfyUpP6bqfsRIOr6P6yCal6rDCk
         PB+LO2ZbPqZ/mJKeHCJEt6L/Ve/DUKYh5CVgmt8+mg/lx9EBF5LAs1NT9/NvjMxDybIm
         TENlA3hs/2aMja9UugJvnSiBO2s0x+nuhGh/BNojI8hfboBySkoei83HNHirqxcV5u6A
         qMfu+iREXpQiPcXyf3BkMjPbbcZDk8Kxvpg7Tl8Qd9zPSot6ttYRjqjD4zCStp8Q42wz
         VXHMFBc9m5lMgi/oC65CYWgxCrdHybQyOpdempOOQba01nICf/MtJEFMmbettQ96ik9m
         wbGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FjIXAqzjMkL4fRni3IHi6c4PDolELWyeLIhum/FxFAE=;
        fh=fkvo7R6y946zLwnHwfSGplz1MjglU3qutzRSflcftXc=;
        b=CCRJyt4tCF+0Uacl6E8lVZB6IueD5OaxK9/yrRYrbfNlBBBRrr1BJKr3KsmNKMHgvf
         vLHmReDdYIqR/RyihG+dfehedAnft7SrmDT+kq6WutrvXU7Ou2E09Fziu6dw+7sRAdsI
         d28DRBlwPF5jW9jNP9NMMXnUCIRMe/Jqbp7jX1sKKqR1rwR2ETxdLLD1krhV7jXzfilB
         WzSAmVySK4OTgKayVmc34UPsg7WZlIyREnfqABxhOplxSdLdaS2JVITsP6g6SXDDlG5B
         oEN/kwF5RQh/T1CqAM6tQdn1WakrxJop2zM6DEyvu3GP3R2Bp5nAOD1kYiqS/3sJMgyd
         BokA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798448177; x=1799052977; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FjIXAqzjMkL4fRni3IHi6c4PDolELWyeLIhum/FxFAE=;
        b=hrrEtnlI3N9HPqyhJk0KKuKWHyKKOCWfS2PDEKpkQbItQrcmsIpzIGeXB0JRrGAbDF
         CXVK8XgGZIWSZi4bMOLmAb1Cl7sOhWewYfQKkHF5h0n1j+LD3AdYEET0Uj/HEO722fQh
         lOa53lRPlUfH+yDGNdWrpy/0rrgcfVpGvt5NzTZpLFO7L+B2o8hFOiIbfo/XwrDwwik1
         fW0zIYMtRhqAwFXLW7FykGt70aXZ2Rway/TXqmyhZ6tt9MhVJZpNggfy3FOfDPOYjgry
         3s55g++BbO6tHZzysfeX7kn7iEb2kym+DbnXGZ0QTcF9iCfp+ByiXFgOA1yPa9UelQd5
         TkZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798448177; x=1799052977;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FjIXAqzjMkL4fRni3IHi6c4PDolELWyeLIhum/FxFAE=;
        b=FQDWz5hWStbSiYuMpN8FZVhRIPCkH6MP9eZQdZFqpiDZpL/X0M5ImZcYY7dhVDs7tp
         KE90lm1vB4w4Gwh6DJvJgZymq/Aay/9hyNj43YjLhgrrIZMC0pxL0+76mgfBsWy4ReWH
         /NEXBqPlYk/RzX82d2WuJ3pIMs6cZAi68iALBZTjjTvqITaKybNThvo/Jkd3I+mBHw1A
         Q6aRJMUEkHlwvpAWlZZPgRU7FcvTFmeetfC/P8D3GmdYj9KWQkSJutAwM7xLYX5KYssg
         t0oJMdAhM4kt2T10xunF0PJavJU7UsRDNVxJAVwqqesWY7mzUlU+2KFBmajOztMWJ6/p
         0P3w==
X-Forwarded-Encrypted: i=1; AL+hErG/pI50C3EBGWQGpV1ZRwTWlwZ10hKWQO6yu2fyFGFDH2kguq0zSsL6u+IPzrBhQyZLz3PEcrA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFk/O211cCxx3GRc2i1MY3dN46qgtPYJo43yi3JarQtnueDPmy6
	vTf9GVaTBUhTX1AL9ow/fM3fr5vLyfWdXbdMiXoSnz2okJmOHEUDdV+GZXQJsEOcfL/mq3EI/wI
	eqs+uCyCagw+G60NnitH9zj5aW30ZPcJpCwQSBwi2dYN2CrOBb+fbhbL8oGG9vy64Oo0K0HrprF
	mnfOmd22PLGlPS/Xs6H3hjBgo9dNuO6Azubw==
X-Gm-Gg: AZFdTZe8GDkAv2pBU8jOuF+JGVYnoJ+yXrdFaXIBYhkc8cFHxwxevnl2Ws/2zi+XD7i
	yRovw5DFeyYqZfCk4czGpc9PdrFlmMEsFtBQWKwUaQh+mqt4/Ragn80eYMf8GGMyPOi084E/3Fx
	8ciPA7gUWJPVPKlJfF3rm+zDC6rvNY3fyvSbsN9le2aBHEXN8SzyYBravFQpBf4vAjBXfV
X-Received: by 2002:a17:90b:4cc4:b0:3bb:7615:16ad with SMTP id 98e67ed59e1d1-3bbbb7c3c37mr14626634a91.38.1798448177483;
        Mon, 28 Dec 2026 00:56:17 -0800 (PST)
X-Received: by 2002:a17:90b:4cc4:b0:3bb:7615:16ad with SMTP id
 98e67ed59e1d1-3bbbb7c3c37mr14626624a91.38.1798448177030; Mon, 28 Dec 2026
 00:56:17 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222-qcom_xpcs_nord_emac-v2-0-8c0578d96f8a@oss.qualcomm.com> <20261222-qcom_xpcs_nord_emac-v2-11-8c0578d96f8a@oss.qualcomm.com>
In-Reply-To: <20261222-qcom_xpcs_nord_emac-v2-11-8c0578d96f8a@oss.qualcomm.com>
From: Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 16:56:05 +0800
X-Gm-Features: Aa3M54olIrouEaMbNjVMhLWYArHHaqXT1E35apTXOl21XwxxkPjxqXOsbT_2p2E
Message-ID: <CAFkd8hssezaAwAaV8EpObRsPYKhL+Rs++WjZJOhc4b+T_Jqc5A@mail.gmail.com>
Subject: Re: [PATCH RFC net-next v2 11/11] net: stmmac: qcom-ethqos: Add
 Qualcomm Nord support
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Serge Semin <fancer.lancer@gmail.com>, Andrew Lunn <andrew@lunn.ch>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Richard Cochran <richardcochran@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Giuseppe Cavallaro <peppe.cavallaro@st.com>,
        Jose Abreu <joabreu@synopsys.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        Eric Dumazet <edumazet@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
        netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Jitendra Vegiraju <jitendra.vegiraju@broadcom.com>,
        linux-rockchip@lists.infradead.org,
        bcm-kernel-feedback-list@broadcom.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: 6WbSJM42MK6_G3QXOng6-1QDNo07Ta2R
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAzNCBTYWx0ZWRfX9E8V4Z5CR98M
 6YjFRifHG6e54fAIE1DCloi7R/THlsZAlVdjDgnJrZQbrqCiT2MQBDgBjgHSTaOdEr4s9sC8qlN
 e4sAzllKPXnHbVq6Y1QARRL+9anrAJbo9OVj4PgBiqNuHDJgl8Av2nRh5BcpEwTPb78TU7nhD65
 DHGFkV2Uu601Wsew6ODkboEE/8VYW6T1O+CcXdz2s5L1HklIHTEyUkiVc9iBsnIre2UG+ejBMFP
 jD+RnjETMP6q+fmpFKkvEQsTJpJrA91b3xTFGgcauf7vTGJ8XC2fC0dryfdmm7NbLCk+6+DPFEK
 fT61S0ajHd3h8mn1wTE42b3BNHCpLUThF1ntcd9OBeA4hM0RVHsYxmH31ls1MSTC3x4aCfjfdxJ
 9gIm2vQMaoeIpYJ/U98GlmEFfefuem8L/q+n9vjaR1zB+oTy6rXTMyvvL8ndO6fDc9/nOKgPhy1
 QvMTRBubzIOsNVa9MZA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAzNCBTYWx0ZWRfX2lqhWVbtVFZ0
 uhK6h6ZqfPlEEKq0WJSUKmtYAAavtnU6pn5cINW/IYL0WDd3tjT8uQe8DMXAVSJWOt0hZ35P1lq
 vA2XkHKrPWXs1SMtiNrf0HDTUSubbiI=
X-Proofpoint-ORIG-GUID: 6WbSJM42MK6_G3QXOng6-1QDNo07Ta2R
X-Authority-Analysis: v=2.4 cv=G/OJgNk5 c=1 sm=1 tr=0 ts=6b322432 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8 a=JN-hf5tXmoubMetvxQEA:9
 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 impostorscore=0 spamscore=0 adultscore=0 clxscore=1015
 lowpriorityscore=0 suspectscore=0 phishscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280034

On Wed, Dec 23, 2026 at 1:22=E2=80=AFAM Mohd Ayaan Anwar
<mohd.anwar@oss.qualcomm.com> wrote:
>
> Qualcomm Nord provides two ETHQOS controllers based on the Synopsys
> DesignWare 25GMAC IP.
>
> The Nord integration uses platform-specific MTL queue, DMA channel and
> timestamp register addresses. Add the Nord platform data, describe its
> register layout and configure the wrapper for the negotiated USXGMII
> speed.
>
> Add the platform-specific loopback control needed while the MAC is being
> initialized, and configure the Ethernet SerDes for USXGMII.
>
> Disable EEE since it results in an unstable datapath with the AQR113C
> PHY on the Nord RRD platform.
>
> Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
> ---
>  .../ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c    | 182 +++++++++++++++=
+++++-
>  1 file changed, 177 insertions(+), 5 deletions(-)
>
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/dr=
ivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> index 8ae1fe3beffd..11fe754de03b 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c

> @@ -947,6 +1111,10 @@ static int qcom_ethqos_probe(struct platform_device=
 *pdev)
>         case PHY_INTERFACE_MODE_SGMII:
>                 plat_dat->mac_finish =3D ethqos_mac_finish_serdes;
>                 break;
> +       case PHY_INTERFACE_MODE_USXGMII:


 USXGMII needs to default to phylink in-band mode on Qualcomm Nord.

  Without default_an_inband, phylink selects MLO_AN_PHY and disables
  USX_AN on the AQR113C. The PHY still reports link up, but ping does not
  work because no packets are received (RX remains zero).

  Setting default_an_inband makes phylink select MLO_AN_INBAND and keeps
  USX_AN enabled. RX and ping then work correctly.

so
          case PHY_INTERFACE_MODE_USXGMII:
                  plat_dat->default_an_inband =3D true;
                  fallthrough;
          case PHY_INTERFACE_MODE_10GBASER:
                  plat_dat->fix_mac_speed =3D
                          ethqos_fix_mac_speed_usxgmii;
                  plat_dat->mac_finish =3D ethqos_mac_finish_serdes;
                  break;

Thanks
