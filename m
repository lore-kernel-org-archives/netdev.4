Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798545530;
	b=GJJTsTrG4GEliuRkaFLuonz5UV+Esb4/hyHGShMK4t2dKyI3S/9L69E2Rx3g/1HUS5Ob
	 EBL9ddT0Eowt1vb0qG3b3Gy1iEZZyL+GN0YydcShb38+eO9Xwo5X5fgWya/3l794H2H24
	 tTsaSeirfPmZdmZbeWLlGnMJqw7yi7qI+7IPLqQr675rnQBDvML8ZB3lepFdSBq9+mI2A
	 7JguDBBStY2OhV68DJSrcuKHEopUlVhzvEh8ygZHsaKLPSOOGu0+fpaYwNdmAswAJytvk
	 SIE/4aM7kWK1TcohynrxNpyoWOKhiNHn5ccnq5/8ob+H2BCInuvL/bS7+uqXuOv0zsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798545530;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=VouiFg1sL02MqiqDKqRyL+84S88kAkFCTv+0bp4SUEk=;
	b=G21jpayJ3E5IQ+7e4TLga/PbP/ovJcTOHGuBOBP5KM3o4Jaj5ZG00sK4zhPZWKdE6/am
	 CqElc22Yyrwhz/npm2zcVdivl4/MmgTtzIhIy3PpdXIBafFNWZ+aIg7nqtQE2sxwcyhK6
	 axdbfYkA+LhywU6ARaYXiMF6ey1KlDxZGnaIHrHA9ou0AEqU0dDVwaMldAEnEkEYxYsiA
	 z8XxmU0Bhtdg0bUAG9rV//fyOGSEyOP8sxeqC76VMeYWRAXED0PyycX+N0ufnUCt/34tn
	 QNov2pm969SjoB17lljsNstZdhOLlhfAFRbto0vQ4NErn3F+S1C/ocXtYTF2ZW/7eUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i70+w1pw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BT1l6ZIC;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C04E606A335
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 11:58:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C04E606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i70+w1pw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BT1l6ZIC
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTBkSvr978464
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 11:58:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=VouiFg1sL02MqiqDKqRyL+84
	S88kAkFCTv+0bp4SUEk=; b=i70+w1pw3eyFY9HCCfl2Al65CsDtYZXPJyKDTpIy
	lS+ABqcT+I7uPiKTxV7eQRXRSqLPEdiVSlJBo+06ZgFb1L9vHnXCaRXFRJjmKMzD
	rAcTEy2XfOyksaliXxhzmuzuk1sRfoWHyl1L2A4FQsdhO0HkWNmpyC/gQD+5YHn6
	AyqIkMyK5tKY3VnpbryJmaFBLEK/xikrxm5FbeH3INEPm/7+0w3CsHalq0OJ4yAf
	Ci+TiB+gE8Y+1A2kboiBRC5FVy87x2KZ79tXIUG+OUesjvXrEOIo8/+KWsxMDsw7
	uZjpk6bn+7AJx5DQi+4H2K9oZEVTCT4RyK7HySR6+tvCMw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juw58jm0e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 11:58:48 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-375bac6bd21so7158091eec.0
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 03:58:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798545528; x=1799150328; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VouiFg1sL02MqiqDKqRyL+84S88kAkFCTv+0bp4SUEk=;
        b=BT1l6ZICDaN42j/Y58bFIMoSsp7dtdsvRi8vtTPJlEe6BLhGtYewqCXTPOtetbYX1j
         uar6CRpUPZCA5bEg6B2QpWGfxCqukA2R/Dva1A/lHFHkl6aKSU+2bitNChqJOv1WkSyc
         PplIvlNbrcbU+0FhriBjhgiyCvbGPr2LEXU7brV2VY4DwY9GHAqpIKDclI29u9n7MIEA
         yQ4XdlTbPzFbFopdIkFJjvJWDXZ4Scl9vLvpbnnsfBa9zVkXAIs7f/Rn385HbrLco+Sl
         kYvLfP6vLUw79jEXDBbLvIeabHlbwnyH4xSjF7ktbH2JF332IDe4FBp386wC/YBRc8ue
         3VTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798545528; x=1799150328;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VouiFg1sL02MqiqDKqRyL+84S88kAkFCTv+0bp4SUEk=;
        b=k5ooPxzDeuLxRoylD06eLHVmb3rYM+3XZ/rhEmAKrlVCBOB997JNtF1rPLSPkBqW2q
         0mV36pxsAZNGJA1q7WI3swiyUWeEKFpYLE2mMB2k1OVjtLFxUBr9S85XrKziRMtf8q1w
         SkLRgyUgy2GyX2zEY7IJ2sVn2WmfyCZSFCKvLmQvY38yIhZ0bWD58DBSZ0V91PD6t9JF
         SB9P6IbNWbJ3Ocm7mkJC0Ql1moSmq4IYAgOQQyQc71EGy1V+86hBoCnGZMAncw+/xl7J
         /KfdLyplgy0t9hhbfzPgJuldlwi6x9k+Sb0P0wdVfw37JfrJgW2cyMC7ev/w/192IgiA
         6+OQ==
X-Forwarded-Encrypted: i=1; AL+hErHajoTjs+GW3AKOhbN+nfsMLNVahy/bTwS6a5z7dg/eu8jnI6dvb/JUZ1k1PLuLiSY4iKutRP4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGouDyLIxu1koCnUb2QwvzYMdontlGOFxTNl9v4AdQ7b99lt1s9
	zqlU/B7Iga5KAYHuqQIQX4wszXOelcu8LbYHAPjQujobicFZOm/ahb95R27kIlmNEZOeM12epaM
	PvNaXbgSMl856E6aZQiB/bHep5Uws3KBj9wP8Fu7mTxctos8wiLVgHAIGxKE=
X-Gm-Gg: AZFdTZd9mXINieGPCsOVOrnm9+wsp5dcv6OTQqV4g9mQxLi1frnN+IuIw0ErTAQuJ5B
	XuXb/wwBFtvP3v2MFaMNCGmMMvR7EdyGGxAppLgBR6iFxbMNx1pxmX3JtCiodWiEiqqoEI2Nagg
	+V9rfxiRRnQ1cARE93W7Jdz+HXCsiTvdgkpu7pFx4QIllKQTKpX3fDnBRfuSLlGtjKGyCKqFS5t
	+q3cs+NArAEDiaSZIPLO+I9NyPKvMH3EDH1pGtHCsxFRb+wVUZoUsi1ewps87g5AkFL1zqfr8a9
	MqHY1HRPkw+zbb4YCwYgAZLNJmwppx7PTppOnA9ON5qTwUnhacU3mSTHpocpiw40hV9iYoQxKWS
	zRh2fPFOc22XUj1/nwfgudO/JNPYwOshYEPNtmIn4+GdT2TsEjO7Ofxoa4zOphRkmRNedlrKfRJ
	sOpnwLSc1qJ4ImmdiE9PZ0dUg33w==
X-Received: by 2002:a05:693c:2202:20b0:38a:b07b:555 with SMTP id 5a478bee46e88-38ad4a4976bmr26510887eec.4.1798545527635;
        Tue, 29 Dec 2026 03:58:47 -0800 (PST)
X-Received: by 2002:a05:693c:2202:20b0:38a:b07b:555 with SMTP id 5a478bee46e88-38ad4a4976bmr26510844eec.4.1798545527008;
        Tue, 29 Dec 2026 03:58:47 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm57419010eec.11.2026.12.29.03.58.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:58:46 -0800 (PST)
Date: Tue, 29 Dec 2026 19:58:36 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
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
        Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>,
        Jitendra Vegiraju <jitendra.vegiraju@broadcom.com>,
        linux-rockchip@lists.infradead.org,
        bcm-kernel-feedback-list@broadcom.com
Subject: Re: [PATCH RFC net-next v2 05/11] net: pcs: Add Qualcomm XPCS
 platform driver
Message-ID: <azOgbGneVJONmj09@QCOM-aGQu4IUr3Y>
References: <20261222-qcom_xpcs_nord_emac-v2-0-8c0578d96f8a@oss.qualcomm.com>
 <20261222-qcom_xpcs_nord_emac-v2-5-8c0578d96f8a@oss.qualcomm.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222-qcom_xpcs_nord_emac-v2-5-8c0578d96f8a@oss.qualcomm.com>
X-Proofpoint-GUID: RaUEqP-f7MfnB3F2kNHnSPJpKtxwxoNt
X-Proofpoint-ORIG-GUID: RaUEqP-f7MfnB3F2kNHnSPJpKtxwxoNt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA0NyBTYWx0ZWRfXwA+H21S00+1v
 WPs69bO3q5X/9g8eZPxEohgtoVtvCcrV+2I1KEIverLU/5RDacfPe8QZjBE0obnM70C3FeLnX9i
 i8erMqTc2lDzu9fxVNUS+GKJdb+eQ8QplG21lBhEMQ42UnG8JBP2TyMtCH7a1SP9XvMFLZ3iZGJ
 s6YtJX4LYXbbs/LJwGpPtFY3iG6PYjus3GeXcnBQ3gnxl91OPxIpZclogX9Bmoefe/YWC9g4Qfb
 zKX1DrT86p8NZjhzMCe8u0/wSNp/TkefAyq5xJOPSwi5TyXI+agU5PP/gn78H0sl0zsaZfKCuxH
 OVXBxOZoPvI+FjfRdUT0ApIRLW0WdcLaS7zn+stkORTtkj4MPAdasfEd3fWTmnrpjmWqn4OoKS5
 001H91oNvGtN+cIGLr2P0gi1Vo2gSDmON2H2ECT4vQuBh0+Fv84jJ39O2T0GON44ZQFsG5V27bX
 D3sjIg7i5/UwDwq5o8w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA0NyBTYWx0ZWRfX3rWM8McyduL+
 vZzCdLHDr1xZ70ymH7GF6cpOPwobAS3RvWb1wQeTQj3Kq0Dc9smv42mSEvMyN78mTm+cy/n+btu
 z4Cax5NYQTaO8Rg/e+ueYSA2J2NppUg=
X-Authority-Analysis: v=2.4 cv=U6YHnuru c=1 sm=1 tr=0 ts=6b33a078 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=46VV1S9gDMnkbAuyjesA:9 a=CjuIK1q_8ugA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 suspectscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612290047

On Tue, Dec 22, 2026 at 10:49:51PM +0530, Mohd Ayaan Anwar wrote:
> Add support for the Qualcomm XPCS driver that accesses memory-mapped PCS
> registers through a virtual MDIO bus. It has a very specific translation
> mechanism to convert MDIO read/writes to the actual MMIO location.
> Additionally, ensure that the accesses don't cross the 0x5100 size
> aperture.
> 
> The list of implemented registers in this IP is added as a comment to
> make reviewing it easier.
> 
> The XPCS provider owns its CSR clock and keeps the optional eee clock
> enabled for the provider lifetime.
> 
> While the IP supports additional modes such as 10GBASE-R, 5GBASE-R and
> even SGMII, the current implementation only advertises support for
> USXGMII. Since it supports USXGMII with CL37 AN, it sets the platform
> flag to select it. Support for additional modes is deferred until they
> can be tested on actual hardware.
> 
> Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>

Hi Ayaan,

With this series applied, my Nord RRD board resets during boot in roughly
half of the boots. There is no oops or other kernel message; the board
just stops and XBL comes back with a reset. The point where the serial
log stops varies from boot to boot.

Setup:
 - Nord RRD (IQ10 RRD), booting at EL2 with OP-TEE, U-Boot on UFS and
   GRUB + Debian Trixie on NVMe
 - next-20261221 + Nord patches, with v2 of this series
 - The same setup boots reliably with v1 of the series

What makes the reset go away:
 - modprobe.blacklist=pcs_xpcs_qcom
 - modprobe.blacklist=dwmac_qcom_ethqos (pcs_xpcs_qcom still probes)
 - keeping the XPCS runtime-active, i.e. never gating the CSR clock:

--- a/drivers/net/pcs/pcs-xpcs-qcom.c
+++ b/drivers/net/pcs/pcs-xpcs-qcom.c
@@ -311,7 +311,7 @@
                return ret;
        }

-       pm_runtime_idle(dev);
+       pm_runtime_get_noresume(dev);   /* debug: never gate the CSR clock */
        return 0;

 err_clk:

What does not help:
 - dropping the "eee" clock from the xpcs0/xpcs1 nodes
 - disabling ethernet1/xpcs1, i.e. running a single instance
 - removing dev_pm_genpd_rpm_always_on(dev, true) from probe

With some debug prints added (__clk_is_enabled() on the CSR clock after
clk_disable_unprepare() in qcom_xpcs_runtime_suspend()), a good boot
shows:

  [16.261689] 1a14000.xpcs rpm_suspend: csr_clk still ON
  [16.262115] 1a94000.xpcs rpm_suspend: csr_clk OFF
  [17.479797] 1a94000.xpcs rpm_resume
  [17.480510] 1a94000.xpcs R 0x0008
  [17.481231] 1a94000.xpcs R 0x000c
  ...

So right after pcs_xpcs_qcom probes, SE_GCC_EMAC1_CNOC_APB_CLK is really
turned off for about 1.2 s: the XPCS drops its reference, and ethqos1 is
not holding "pclk" at that point. ethqos probes from the initramfs at
~1.5 s and defers, because pcs_xpcs_qcom is not in the initramfs and is
only loaded from the rootfs later. Once both are bound, the clock's
enable count is 2 (pclk + XPCS) and stays non-zero.

My guess is that something accesses the EMAC APB space while that clock
is gated, and that it only hits on boots where the timing lines up. I
have not identified the access, though; the serial console does not get
far enough on the failing boots. As far as I can see, v1 started the
device runtime-suspended and never toggled the CSR clock before a MAC
was using the PCS, so it would not open this window at probe time.

A related point: as Sashiko noted, xpcs_create_fwnode() creates no device
link and fw_devlink does not follow pcs-handle, so nothing orders
qcom-xpcs against qcom-ethqos at probe or in runtime PM.

Could you check whether any MAC, wrapper or SerDes path touches the EMAC
APB space without holding pclk? Until that access is found, it would
help if the XPCS did not turn the CSR clock off before a MAC holds it,
e.g. by not enabling it at probe the way v1 did. I am carrying the change
above locally for now and can test patches on RRD.

Shawn
