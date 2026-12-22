Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797960101;
	b=ov+cH+/zX30lUoNPtfkkUodILAYlzoXvml4/JCSxuAaH2MUPrb9APVgfulCFaVNLs1gW
	 bOn474oeRbPwzQ2kIWOiVNSzpz9g+dLx/2DQQgVagAzxjFBnKMH8/wIvVBvjCAJpridF5
	 SiKaQyGdoZoBkyAgK0RJ7LtTdHao+mAGoTvODbKL5c8QKdDClNGXtI9KvD/oQVyDTnP4U
	 bTt0sxUw4t5x9br5kB1j/OfIIfWmooD1t+RnGB1eC9rOKsYdk3UL+pT3f3G/XUQrSFKns
	 jDPHuVOBgRoTirpJLclFwpcdYBVvqfZt1Oa9ExA3c+xfkkZzZtuUmC03wk05ktQ6btg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797960101;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=reka7yCIbdnvjMfHrMkHOQIVtmq7pbeZgj5XBQQdzI8=;
	b=lywU4nz8vJtXI1uDEQ3YWz6iWNRUY/iS+qLvDcsk57NeDc7VwAG/hTzfOLhwZ4+A1zu0
	 /I/dZnjYSkLbOhlSZqfYxO04/VJOMCYHLXBUQwzz5k2mG29ReQqU5syjmVv/lDYj89jke
	 jvoCmZdXJ5ybRp/BAIj+TMD1bMGEaLNaWJgJ6CdP/64LFFvezHcHs+0B4diE18BUz9h7L
	 dz+TTUtlBZjCzKiOuleW6c1treHAPyQzpga/UwZqimsCs7fYU5duuYpMlkfTvSCzxZr0l
	 K0M7EhP6yib5Nz5EScBxAZxPL1feD2yJUR+dc1gkHaHnsZliglITMsGfAIsHfM3sOZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VlL50iFh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GwFLwouT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D852B606A337
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 17:21:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D852B606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VlL50iFh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GwFLwouT
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMH4BPA191886
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 17:21:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	reka7yCIbdnvjMfHrMkHOQIVtmq7pbeZgj5XBQQdzI8=; b=VlL50iFhV3H2gaOJ
	+OtXWybqK1SXSsOPm3LgFE091LC6bUkY4vabyn9Pmr8OuzmaZ4ftEOTRjdMPj6E0
	EArQ30LFz/ObQamf2gZ5No8ojvdw1rFOH+gjzB40BcDpJDOR5pFIkY1APiM9pzs4
	I8qdLPOfGZtWWCeV3Yn5i2ndi54yJQGHw3ML5/2IZluyNRmioNJnawGL5BBFm95k
	TEHsk4YybqMgvVrYnoRPFHHdWVpOQ175ExZOR8MxrUYOyIbX92E5uPUNmAC5J7N3
	0GjcBuUtBZefRxaBJc0ybkPqoYjHROf1+5Efp4WJPae+XQnbYZt+irm3Er1n3m2q
	2+8tqA==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpww1g29-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 17:21:39 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e0d2faaaccso870277b3a.1
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 09:21:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797960099; x=1798564899; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=reka7yCIbdnvjMfHrMkHOQIVtmq7pbeZgj5XBQQdzI8=;
        b=GwFLwouTEBKWLKiytaf63DhRYeve5WPcv0nXjbwEcz3e+ZqJvjO2+J6dYDQWGzoUL7
         9i6RinrUWIiAl2/UXPz2lfWntGASKHcKqRXlAnHgm5H24BImYDtP2T1C0RrFcdutMVKv
         FAE8p32H/0ZFU1r7+v3EVWOwdEk7imLQAAgx9hrZy/J15WCJz1DO6P4kXHxNUjG16BCH
         Mya+tFGVMHVqt0ytTUMVJzOAmpmjpA/MlIO6WBVC47zikqNuNQcmA7eY0Ud+vpYb51nG
         o0CIiEGl+csUz9HbweWpHiuWtTkdzF2sQalkwue3dxn3LSNlIIACZsMxddgjT1USKcgR
         SsLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797960099; x=1798564899;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=reka7yCIbdnvjMfHrMkHOQIVtmq7pbeZgj5XBQQdzI8=;
        b=z7bY6Wxb4LbYFptN2rgU71tf2xaQe+xmbfSgM/TcNoGhIsWCs9LYhkF9jXWWt01oUh
         Y+sHt3Y1gKq5oxKHSSGYdM+jsggs+r8BwS7SudJBjm0yuGF510cuTvdytk1J+a9oexKb
         TcOtc7u/0nF3F1Rc/VqgY/SIPn/wsI2pqMnpqkCsGbwgbbsRb8SPqG7WS5iG88b4LWMN
         +lwvICv4KvbTZCIwLJoIACXn7yD5Oi/OsQMla6d4aJj1JDsvGO3XsEtE6jeTH4raVEa3
         Z2ayOWzN35tgFKraZzOJ/Kdv5k1onXRkvl/8a1nwz4Ol0iBuEZcTEX7aLW2Pn+mPvDae
         fCSQ==
X-Gm-Message-State: AB4q+uH2wqOJ1gDUlvYF9MY0aSBdpvqFDE19q1J5cVHsgIhzajeGW+Hx
	P69/rygiIMc78T/X7Oo13fIFaIYJnWBDpSx6rO4aHW6pAFt4iCUoavMNMVGmDd8M0MqdDAt32eJ
	cdqKGrEwUU/TOseMFeXgNpqRh5C8ww9WyXLG39iapg/4iw9CvCQVo3fg2+BI=
X-Gm-Gg: AZFdTZdPmXSb5Iw1Y7iYA0y887y7lBZ5ebbqvN7L8JCaniOCJrGQjmZa/D5bznpqSRg
	w5LQ+oIYeUf/LUXO7GSQ2MKfJd/1sTiQFQl/TtNUmPm6IXsmSPFDZE2LZfEYHic4FcknTAdaMsw
	G9tcUBRIuNasXlvVtbbt1ltYpn2gSKeaGkXL23e7gp/bhlIS90efE/R2R2Ov74kNRWgI6vefhF3
	3dpaPMLjec+GgZzhSeA2ZVdBUlkMT5gOUoh83zL2MyWb8zOZ99HAD5HssdG0y7H+3E8jRt1J1Za
	hz/7LTDmlXm2B+/v14zki9S9KISg5nvGToNoNpeTUyeRk4G/1OZLv0960BIi08noTzIKm62NkHE
	81JLeBGed11kR+coxHKpdFJ925dM4LyteQNOvAO+vFHF5XtXrerMjbv6ZWyPDCJulMvPZhV6RYP
	OcS870n/NvOE4cNA==
X-Received: by 2002:a17:90b:3811:b0:3b3:fe22:273d with SMTP id 98e67ed59e1d1-3bbbb7d25aemr2491662a91.41.1797960098541;
        Tue, 22 Dec 2026 09:21:38 -0800 (PST)
X-Received: by 2002:a17:90b:3811:b0:3b3:fe22:273d with SMTP id 98e67ed59e1d1-3bbbb7d25aemr2491627a91.41.1797960097898;
        Tue, 22 Dec 2026 09:21:37 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6afbecfesm14187433a91.17.2026.12.22.09.21.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:21:37 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 22:49:52 +0530
Subject: [PATCH RFC net-next v2 06/11] net: stmmac: Support relocated XGMAC
 timestamp registers
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-qcom_xpcs_nord_emac-v2-6-8c0578d96f8a@oss.qualcomm.com>
References: <20261222-qcom_xpcs_nord_emac-v2-0-8c0578d96f8a@oss.qualcomm.com>
In-Reply-To: <20261222-qcom_xpcs_nord_emac-v2-0-8c0578d96f8a@oss.qualcomm.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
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
        Eric Dumazet <edumazet@kernel.org>
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>,
        Jitendra Vegiraju <jitendra.vegiraju@broadcom.com>,
        linux-rockchip@lists.infradead.org,
        bcm-kernel-feedback-list@broadcom.com,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797960026; l=8267;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=FEq3y1Rdq0gZNEsGrUHunKOsErSZeNzdaoL4LsqXck0=;
 b=GmcDCseVtrV182wZSNDcotOhIQeLsOZTNS0LHMJ6/W+UGn1aBXVfTq8GB5pPqJqJdx69nPKmw
 UGQynSuOevKBUuo6PLhhxdeghK2W1hhgVAl4fZOspAayZ2QTd/PgtYg
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Authority-Analysis: v=2.4 cv=PZxqFShd c=1 sm=1 tr=0 ts=6b2ab1a3 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=xEKev2wSPUfvsQHNuvUA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-GUID: MvJ7AAWSpkmkeHP-jav0vO-JHTznAJ7y
X-Proofpoint-ORIG-GUID: MvJ7AAWSpkmkeHP-jav0vO-JHTznAJ7y
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA1MyBTYWx0ZWRfXzuVjHCUeakMQ
 Mswgg5G0ampt9ZnFaD7cEWYErjxsFVN16OecPQTJNr2aU3C4ENWm05PDlE66f1iyChLvOL10g4J
 QXgURUUBEufOVxJIHduyGuRFoxQBySw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA1MyBTYWx0ZWRfX2Mccj/dRTUAe
 M1MaO/+BqBfYK76vEH0Gnx5L5QgeCn1LabvpIFrnQUFe99jmTk2HGCu4LGKL0tgNsrZyS11f70k
 /qPDdVrd1UMg3gZvrb9foyk0j6jqieS0NnKXDc8humYYM6tpsLOYw0I6lyztph9zORe93/mEPjk
 xIKDBfcTG+G+ncpSukBmm0fsIYY50IIj3lKWzhCwsnZ3eAlle3HKX4zQZxjd5kyKk7UFb5QbBpl
 ySzzxPSNUYzeTn83ng9mcWMW4fn4wpJK8eLj5vuFrPBCW0faGDOTkFzZme3TgbQcblPcfJ32CsO
 Z+0YN+D5VdU9ymQlKQt1DFRBmpqXQEcZSfOCoxgEWW3Uv2n5F8KbBbsn9+qGSlKLT8bWNDBAlq2
 zYDC0hz+ACR7s1DTpxMOM66UkYpapJpoF6bEekIu9JbKXychg1mlQXO/dz3T8f0XFmkYdtFq6wi
 8U6a3W6VkSFrgx/7w6g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_05,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0
 bulkscore=0 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220053

Allow platforms to override the XGMAC timestamp register base and use
offsets relative to the resolved PTP base for timestamp status, TX
timestamp and PPS accesses.

This prepares for Nord ETHQOS, where the timestamp block is at 0x7000
instead of the standard 0xd00 location.

Update the dwmac-socfpga cross-timestamp status read to use the resolved
PTP base. This prevents a regression when XGMAC_TIMESTAMP_STATUS
becomes relative to that base.

Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c |  2 +-
 drivers/net/ethernet/stmicro/stmmac/dwmac5.h        | 11 ++++++-----
 drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h      | 17 +++++++++--------
 drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c |  9 +++++----
 drivers/net/ethernet/stmicro/stmmac/hwif.c          |  5 +++++
 drivers/net/ethernet/stmicro/stmmac/stmmac_ptp.c    |  2 +-
 include/linux/stmmac.h                              |  5 +++++
 7 files changed, 32 insertions(+), 19 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c
index f4277896484e..d1051d2d6d23 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c
@@ -370,7 +370,7 @@ static int smtg_crosststamp(ktime_t *device, struct system_counterval_t *system,
 	/* Poll ATSNS instead of the transient TSIS: the ATSNS count is
 	 * the FIFO level and is not cleared by reading the register.
 	 */
-	ret = readl_poll_timeout(ioaddr + XGMAC_TIMESTAMP_STATUS, v,
+	ret = readl_poll_timeout(ptpaddr + XGMAC_TIMESTAMP_STATUS, v,
 				 FIELD_GET(XGMAC_TIMESTAMP_ATSNS_MASK, v),
 				 100, 10000);
 	if (ret) {
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac5.h b/drivers/net/ethernet/stmicro/stmmac/dwmac5.h
index 734e7630f28d..14ff815198b7 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac5.h
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac5.h
@@ -14,7 +14,8 @@
 #define MAC_FSM_ACT_TIMER_TMR		GENMASK(9, 0)
 #define MAC_FSM_ACT_TIMER_NTMRMD	GENMASK(19, 16)
 
-#define MAC_PPS_CONTROL			0x00000b70
+/* PPS offsets relative to the PTP register base. */
+#define MAC_PPS_CONTROL			0x00000070
 #define PPS_MAXIDX(x)			((((x) + 1) * 8) - 1)
 #define PPS_MINIDX(x)			((x) * 8)
 #define PPSx_MASK(x)			GENMASK(PPS_MAXIDX(x), PPS_MINIDX(x))
@@ -26,12 +27,12 @@
 	GENMASK(PPS_MINIDX(x) + 3, PPS_MINIDX(x)) & \
 	((val) << PPS_MINIDX(x))
 #define PPSEN0				BIT(4)
-#define MAC_PPSx_TARGET_TIME_SEC(x)	(0x00000b80 + ((x) * 0x10))
-#define MAC_PPSx_TARGET_TIME_NSEC(x)	(0x00000b84 + ((x) * 0x10))
+#define MAC_PPSx_TARGET_TIME_SEC(x)	(0x00000080 + ((x) * 0x10))
+#define MAC_PPSx_TARGET_TIME_NSEC(x)	(0x00000084 + ((x) * 0x10))
 #define TRGTBUSY0			BIT(31)
 #define TTSL0				GENMASK(30, 0)
-#define MAC_PPSx_INTERVAL(x)		(0x00000b88 + ((x) * 0x10))
-#define MAC_PPSx_WIDTH(x)		(0x00000b8c + ((x) * 0x10))
+#define MAC_PPSx_INTERVAL(x)		(0x00000088 + ((x) * 0x10))
+#define MAC_PPSx_WIDTH(x)		(0x0000008c + ((x) * 0x10))
 
 #define MTL_RXP_CONTROL_STATUS		0x00000ca0
 #define RXPI				BIT(31)
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
index 8acacf4d9f59..c637ff62d521 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
+++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
@@ -226,13 +226,14 @@
 #define XGMAC_CT			BIT(1)
 #define XGMAC_OB			BIT(0)
 #define XGMAC_RSS_DATA			0x00000c8c
-#define XGMAC_TIMESTAMP_STATUS		0x00000d20
+/* Offsets relative to the resolved PTP register base. */
+#define XGMAC_TIMESTAMP_STATUS		0x00000020
 #define XGMAC_TIMESTAMP_ATSNS_MASK	GENMASK(29, 25)
 #define XGMAC_TXTSC			BIT(15)
-#define XGMAC_TXTIMESTAMP_NSEC		0x00000d30
+#define XGMAC_TXTIMESTAMP_NSEC		0x00000030
 #define XGMAC_TXTSSTSLO			GENMASK(30, 0)
-#define XGMAC_TXTIMESTAMP_SEC		0x00000d34
-#define XGMAC_PPS_CONTROL		0x00000d70
+#define XGMAC_TXTIMESTAMP_SEC		0x00000034
+#define XGMAC_PPS_CONTROL		0x00000070
 #define XGMAC_PPS_MAXIDX(x)		((((x) + 1) * 8) - 1)
 #define XGMAC_PPS_MINIDX(x)		((x) * 8)
 #define XGMAC_PPSx_MASK(x)		\
@@ -246,11 +247,11 @@
 #define XGMAC_PPSCMD_START		0x2
 #define XGMAC_PPSCMD_STOP		0x5
 #define XGMAC_PPSENx(x)			BIT(4 + (x) * 8)
-#define XGMAC_PPSx_TARGET_TIME_SEC(x)	(0x00000d80 + (x) * 0x10)
-#define XGMAC_PPSx_TARGET_TIME_NSEC(x)	(0x00000d84 + (x) * 0x10)
+#define XGMAC_PPSx_TARGET_TIME_SEC(x)	(0x00000080 + (x) * 0x10)
+#define XGMAC_PPSx_TARGET_TIME_NSEC(x)	(0x00000084 + (x) * 0x10)
 #define XGMAC_TRGTBUSY0			BIT(31)
-#define XGMAC_PPSx_INTERVAL(x)		(0x00000d88 + (x) * 0x10)
-#define XGMAC_PPSx_WIDTH(x)		(0x00000d8c + (x) * 0x10)
+#define XGMAC_PPSx_INTERVAL(x)		(0x00000088 + (x) * 0x10)
+#define XGMAC_PPSx_WIDTH(x)		(0x0000008c + (x) * 0x10)
 
 /* MTL Registers */
 #define XGMAC_MTL_OPMODE		0x00001000
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
index 3d2e2792a0f4..672842c360a2 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
@@ -1183,19 +1183,20 @@ static void dwxgmac2_timestamp_status(struct stmmac_priv *priv)
 {
 	struct mac_device_info *hw = priv->hw;
 	u32 status, num_snapshot, acr, i;
-	void __iomem *ioaddr = hw->pcsr;
 	struct ptp_clock_event event;
 	unsigned long flags;
 	u64 ts;
 
-	status = readl(ioaddr + XGMAC_TIMESTAMP_STATUS);
+	status = readl(priv->ptpaddr + XGMAC_TIMESTAMP_STATUS);
 
 	/* A waiting TX timestamp holds the interrupt asserted until it is read:
 	 * read it and keep it for the TX path.
 	 */
 	if (status & XGMAC_TXTSC) {
-		ts = readl(ioaddr + XGMAC_TXTIMESTAMP_NSEC) & XGMAC_TXTSSTSLO;
-		ts += readl(ioaddr + XGMAC_TXTIMESTAMP_SEC) * 1000000000ULL;
+		ts = readl(priv->ptpaddr + XGMAC_TXTIMESTAMP_NSEC) &
+		     XGMAC_TXTSSTSLO;
+		ts += readl(priv->ptpaddr + XGMAC_TXTIMESTAMP_SEC) *
+		      1000000000ULL;
 
 		/* If the queue is full, drop the new one, as the MAC does */
 		kfifo_put(&hw->tx_ts, ts);
diff --git a/drivers/net/ethernet/stmicro/stmmac/hwif.c b/drivers/net/ethernet/stmicro/stmmac/hwif.c
index 656050c0fa07..5594fbadf219 100644
--- a/drivers/net/ethernet/stmicro/stmmac/hwif.c
+++ b/drivers/net/ethernet/stmicro/stmmac/hwif.c
@@ -394,6 +394,11 @@ int stmmac_hwif_init(struct stmmac_priv *priv)
 	priv->hw = mac;
 	priv->fpe_cfg.reg = entry->regs.fpe_reg;
 	priv->ptpaddr = priv->ioaddr + entry->regs.ptp_off;
+	if (core_type == DWMAC_CORE_XGMAC &&
+	    priv->plat->dwxgmac_addrs &&
+	    priv->plat->dwxgmac_addrs->timestamp_base)
+		priv->ptpaddr = priv->ioaddr +
+			priv->plat->dwxgmac_addrs->timestamp_base;
 	priv->mmcaddr = priv->ioaddr + entry->regs.mmc_off;
 	memcpy(&priv->ptp_clock_ops, entry->ptp,
 	       sizeof(struct ptp_clock_info));
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_ptp.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_ptp.c
index 1881149c1243..1aec003747db 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_ptp.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_ptp.c
@@ -198,7 +198,7 @@ static int stmmac_enable(struct ptp_clock_info *ptp,
 		cfg->period.tv_nsec = rq->perout.period.nsec;
 
 		write_lock_irqsave(&priv->ptp_lock, flags);
-		ret = stmmac_flex_pps_config(priv, priv->ioaddr,
+		ret = stmmac_flex_pps_config(priv, priv->ptpaddr,
 					     rq->perout.index, cfg, on,
 					     priv->sub_second_inc,
 					     priv->systime_flags);
diff --git a/include/linux/stmmac.h b/include/linux/stmmac.h
index a67f1f71eb28..fc7f468b8e10 100644
--- a/include/linux/stmmac.h
+++ b/include/linux/stmmac.h
@@ -188,6 +188,10 @@ struct dwmac4_addrs {
 	u32 mtl_low_cred_offset;
 };
 
+struct dwxgmac_addrs {
+	u32 timestamp_base;
+};
+
 enum dwmac_core_type {
 	DWMAC_CORE_MAC100,
 	DWMAC_CORE_GMAC,
@@ -361,6 +365,7 @@ struct plat_stmmacenet_data {
 	int msi_rx_base_vec;
 	int msi_tx_base_vec;
 	const struct dwmac4_addrs *dwmac4_addrs;
+	const struct dwxgmac_addrs *dwxgmac_addrs;
 	unsigned int flags;
 	struct stmmac_dma_cfg __dma_cfg;
 };

-- 
2.34.1

