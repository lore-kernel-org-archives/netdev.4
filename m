Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587812;
	b=rvU697MLkm2AneHvLefuMTlYRY+2mtVQHvu+bRw5CirYLsLMJGMeD/3R2yVlnk7BiILJ
	 DakI5u+ayF7hdZdwJ/r6V0B5JHWx5MnMpMEXdhYIZJmjYHmCWPnaxFgvEbm8hL7PoIiKh
	 Nme4n2eONua+z+Jn/hOTEM8ll/0TtmJkLCs3F0026ofRWvK5ZFPzsA4zNTxFUbxM3Rc33
	 EN76woUMidFAACHOCZRX2c+4FnEBn7+mLJjRIc6lkjj3V4OZ8d7FppxtauGaQ/Cr2+IjR
	 oSdeCdiwdWAbcRjv0LMUfQoTHoQGpalbiP0LpuSC3guxD11PRfMEU96ixp+0hBpTb4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587812;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=eEk4q1I1UNUWW+x/hMbPkzAb48aZnE6ShU/KkQSszVM=;
	b=3XaoJ/A16xcrtoicLp8KvRtNpzjkdBnVbu9yExo4BGsV0xLhm5Mg0Fk8JvlIOkCKhNFw
	 tU8lHm/bIWz+5Wu8XfODgvYCY5K7yvkj06AhCdxDfyGXGuEFjhfo1t4OSgps2hs+KlaCz
	 LgvsS0DdPlT6yso5bkK4lAOovcmKHm7E1blvq+sfg7R0xz2Jbx8TTsyB/8Fr9hyE7mTii
	 FqqqV97/s6poCeLdsydbYZwD1BM7VDLpmkyzPzUK28hVc5rY2oFbSIDqSCQ8HCcHEzMoU
	 D15bMsCeEaxQ2KVdj5N50kkFC4j8YpBMP6OMeVLCEpDJF0u1ZLx5axe0p19AJlxy2OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iAxtyJE1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Jt2rr/S8";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7A72606A684
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 09:56:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7A72606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iAxtyJE1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jt2rr/S8
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QIDR2017003
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 09:56:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	eEk4q1I1UNUWW+x/hMbPkzAb48aZnE6ShU/KkQSszVM=; b=iAxtyJE14XO6Blw8
	rAJLtIL7gYvXR1sjY0lCvnkVdGUC3Utw8N1t827ETe4r0xdH5QWGIabbNp1InTIk
	txlhOCk9UvcsIsqHyLIkcLXO3yrbHMky1ywSFlDiGY4q5n/O3WNqNSdfp++RVJQX
	KnaHQ/iIgc6C3tm1R4/wOlfdaHzEBXsOH+Fj5xoRoZIVUAT65BvzopQxe1PUQ0Tf
	/3i5JQmZsjBLCNVKkEMF3XnD+83/yci1Kiw+Z1DJZ/WaLoh66ZkHcJXgxY0kUisW
	sQ0D6FVw+OGB3bZHMG+ajKNhgJ5LkWpFM0m5Vin85KklkgGU98frlZhYqXbM14/R
	sBsPbA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7ab2jc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 09:56:50 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f531930252so24646645ad.2
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 01:56:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797587810; x=1798192610; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eEk4q1I1UNUWW+x/hMbPkzAb48aZnE6ShU/KkQSszVM=;
        b=Jt2rr/S8UkYVUDgCRsyNRe5CE0ve3dwxBJAlqQaH40pJzhpwzuI4SVzJcRe8NchDmq
         HsGnCmA6W+/h9LT2tbpOaq6yjJG/iWR6jxJcbSPfeu+qYWwzIcIwgSLEJ6Q+WtkFOM+h
         RKLHhcjx/n/BXV1h1Ux0qqJwwhIIrkFxn+8mQ1JfAA4GWtLJq8/MzVXPu1dQOOv8ztcH
         GJ1OF+5IZYWxlXDRa3r7j3wq5lvSfHpvOGxINMI0+7IjFOo6xgRAORWYX0yvsE3l/36O
         RJA1z1snJUSoak4FiQLCzQy1g7xxel3SZfccIobo17NZ8cFojMx6S+eLXtvDCmOWC50Y
         4k4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587810; x=1798192610;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eEk4q1I1UNUWW+x/hMbPkzAb48aZnE6ShU/KkQSszVM=;
        b=u5P7vpBgtCDqboKiWgUly9f/4SvOlWgzZwwxXr62IGbjluKOSpO+1CVS5fA28jcsTS
         OA8hV7JXCgvKQrHf0KqfsjYACeQOCzoBB5vsKdhq6ifBQjHjBjno3SCkwbK39dn0JFu3
         5vB91XZs2fOSUfLbHndakq9hhhSPrOxulShhhNgaYumAy5y4pnqkHPjOAb5AiNWFpif/
         hRp3qAmOEMugt6gr0PoxOJfVYjbiWjGXdMxrzT+E5G94MW6vqcjH83c45mS+0KqAhh10
         bYsX4VaGiTTzxJjaJOqlwVqqbhvfAYIrYfNepRf6WV2dZ6j2sF7awgco51kIqCSNOR04
         Y+rg==
X-Gm-Message-State: AB4q+uEVJHp1R0JvkcKeml6abnWFkleW4zw6OTeFPX6PA7X2tsPiljNl
	UFUQiEAAtvSR+h8KSiw5UMnyNYlsBCzsaJOW5bNxR6WwC65lIaDWEi4LrCEZ1J6EbG1BQXiPrCs
	iM6dGHOCM+yLe4vkzT41enhuaBeHpy/GyAUHLN4AYLIS5O21rA12Kvuywtms=
X-Gm-Gg: AZFdTZdaC+Vn2iqNm5vvoXzeZDplYu1jdh/MxBVcVvfMnJ7TOoPhI1Lcq2K9M7LbxgJ
	C90ZhFbcgRAIbo8KkGcLUhd4Po/JVdoz2zNE2WLIzxc7FH6PsSw8uLc9SJNxNDBG3gVq0oweQx1
	aZdHyQWh38RxeIY4/3LlEmGeTUgNrdVUwBkKvDeXGi+YnLODvjKecf5oVJd4bQGoYjCVKRv3+yE
	ri/PkHPulbj0vuKSyNpkuSy/b8KlD4xPOoWVbINTIY8RwI7qBolnBUbwE88YC33I0fMsccsvahi
	nNMP9B8Fl//5vIbZGkPHerYD2l5e+WR0IcMWS9E+4KZU05dx5A50+v5HosQwfUUTx8gPgZo2RUq
	G3nvm3wsLw02VrV77SDObEMJMXSM5ANMN1KI2nK3meOWAY6/ZPTXb+aUp2EuZnMdAKK4HyeN+Xc
	Jx3Vxan70sjE0d
X-Received: by 2002:a17:902:db03:b0:2f1:3a0e:e66a with SMTP id d9443c01a7336-2f56b6cc36bmr18737365ad.61.1797587809570;
        Fri, 18 Dec 2026 01:56:49 -0800 (PST)
X-Received: by 2002:a17:902:db03:b0:2f1:3a0e:e66a with SMTP id d9443c01a7336-2f56b6cc36bmr18737025ad.61.1797587809002;
        Fri, 18 Dec 2026 01:56:49 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f52901d98fsm66469815ad.14.2026.12.18.01.56.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:56:48 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:25:48 +0530
Subject: [PATCH net-next v6 05/10] net: stmmac: qcom-ethqos: add DLL-bypass
 for PHY-managed RGMII delays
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
Message-Id: <20261218-shikra_ethernet-v6-5-c0f7e076b0b3@oss.qualcomm.com>
References: <20261218-shikra_ethernet-v6-0-c0f7e076b0b3@oss.qualcomm.com>
In-Reply-To: <20261218-shikra_ethernet-v6-0-c0f7e076b0b3@oss.qualcomm.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Andrew Davis <afd@ti.com>,
        Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Richard Cochran <richardcochran@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Giuseppe Cavallaro <peppe.cavallaro@st.com>,
        Jose Abreu <joabreu@synopsys.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797587759; l=5260;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=SwVlwRVshl2FEnOut9pw97eaInXtPDqRGf48hWhCSKQ=;
 b=AN7e2aHB96pDyIWignNVwXxxA9HF10d3k0RzdJRBr7fEet21cmVrcyZk39pIPcC2FRcpfbuNg
 JND4AoSYqRGDmOnDER4FxlWS9CrpVa3C6TpW63mu/oKHuDNclKX3z0A
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b250362 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=y9CSv5gv4jFG-QK-busA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfXyyQg1bc2gmQ2
 ytmuX8yIDC+K8zvXeoDCg55PMA0hH/gMjVPPp2Y0i6yAjDslx6UCYdKzZZ0GRouNl1gBSTCyPWH
 eF2dzxHvL1CT5h4t5/IqZZcm2KEiGkk=
X-Proofpoint-GUID: -tkjooKx6K_I135_A952zlPcO0LVd40y
X-Proofpoint-ORIG-GUID: -tkjooKx6K_I135_A952zlPcO0LVd40y
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX8VLAFWaYtRBC
 g3/yqA1+DJ4Xu7dg38Kvqafg6m2mbvnlZBI9GaKA6a/k6DnS3Ac43ais2mkRGMBZPYAUhm75N86
 wCMqfz7gCWqq9sIHf9L7jifTYuHfin7ccXPSc8zWyme+3dtFlgRn0kKakz/W+zoCOy4mU0fn5LY
 c3OPQwnrgJea56SPGQf4Sj3xmWOF9oEICOnjauzX0LsDEDn1tdP3V+8UqpeH2xi7VyGKmo7fVR4
 4wC4d6eA2OKyaPjYh4cKdDoA1MrBPnyMda82kdH5f+7txy/mIy2TD5EbGeXAC98UsniYl2RMFI8
 4MGfokagoBIGNrDAuMA4JOWUlySu888vowWSL0iQ2HeYHO78sOvRjjWkZtmqVAZnp3Iel2epz4r
 iNgZS3pP9+ccmaABZz+tSxdOiz8u/5LyXSzlcT1NB17tX6987DkTzkcsg0NGnpB07lMIn2NPK1o
 3mQGsQRYabE6o/lfzXw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180039

On platforms where the PHY manages the RGMII delays, the MAC must not
add an internal delay. The selected interface mode is passed unchanged
to the PHY, allowing it to configure the requested TX and RX delay
combination.

Add a DLL-bypass configuration path guarded by phy_managed_delays.
Power down the DLL, select DDR bypass and program the IO_MACRO for
operation without a MAC-added delay.

Also avoid doubling the link clock at 100M and 10M on these platforms,
using 250/25/2.5 MHz for 1G/100M/10M. Platforms without the flag retain
the existing DLL configuration and 250/50/5 MHz clock requests.

The bypass programming sequence explicitly configures all fields
required for no-MAC-delay operation. Retained DLL and DDR delay fields
are outside the active timing path while the DLL is powered down and
DDR bypass is selected.

Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
v6: select the DLL-bypass path using phy_managed_delays alone, pass the
interface mode unchanged to the PHY and remove the non-RGMII_ID warning.
---
 .../ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c    | 72 +++++++++++++++++++++-
 1 file changed, 71 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
index f2428f0467bb..3d9117481639 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
@@ -68,6 +68,9 @@
 /* SDC4_STATUS bits */
 #define SDC4_STATUS_DLL_LOCK			BIT(7)
 
+/* SDCC_USR_CTL bits */
+#define SDCC_USR_CTL_DDR_BYPASS			BIT(30)
+
 /* RGMII_IO_MACRO_CONFIG2 fields */
 #define RGMII_CONFIG2_RSVD_CONFIG15		GENMASK(31, 17)
 #define RGMII_CONFIG2_RGMII_CLK_SEL_CFG		BIT(16)
@@ -93,6 +96,7 @@ struct ethqos_emac_driver_data {
 	const struct ethqos_emac_por *rgmii_por;
 	unsigned int num_rgmii_por;
 	bool rgmii_config_loopback_en;
+	bool phy_managed_delays;
 	bool has_emac_ge_3;
 	u8 dma_addr_width;
 	const char *link_clk_name;
@@ -189,7 +193,14 @@ static int ethqos_set_clk_tx_rate(void *bsp_priv, struct clk *clk_tx_i,
 	if (rate < 0)
 		return rate;
 
-	return clk_set_rate(ethqos->link_clk, rate * 2);
+	/* Clock Rate Requirements:
+	 * MAC added delay: 250/50/5 MHz for 1G/100M/10M
+	 * No MAC delay (DLL bypass): 250/25/2.5 MHz for 1G/100M/10M
+	 */
+	if (!ethqos->data->phy_managed_delays || speed == SPEED_1000)
+		rate *= 2;
+
+	return clk_set_rate(ethqos->link_clk, rate);
 }
 
 static void
@@ -515,6 +526,60 @@ static void ethqos_rgmii_macro_init(struct qcom_ethqos *ethqos, int speed)
 		      RGMII_IO_MACRO_CONFIG);
 }
 
+static void ethqos_rgmii_bypass_macro_init(struct qcom_ethqos *ethqos,
+					   int speed)
+{
+	rgmii_clrmask(ethqos, RGMII_CONFIG2_TX_TO_RX_LOOPBACK_EN,
+		      RGMII_IO_MACRO_CONFIG2);
+
+	if (speed == SPEED_1000)
+		rgmii_setmask(ethqos, RGMII_CONFIG_DDR_MODE, RGMII_IO_MACRO_CONFIG);
+	else
+		rgmii_clrmask(ethqos, RGMII_CONFIG_DDR_MODE, RGMII_IO_MACRO_CONFIG);
+	rgmii_setmask(ethqos, RGMII_CONFIG_BYPASS_TX_ID_EN, RGMII_IO_MACRO_CONFIG);
+	rgmii_clrmask(ethqos, RGMII_CONFIG_POS_NEG_DATA_SEL, RGMII_IO_MACRO_CONFIG);
+	rgmii_clrmask(ethqos, RGMII_CONFIG_PROG_SWAP, RGMII_IO_MACRO_CONFIG);
+
+	if (ethqos->data->has_emac_ge_3)
+		rgmii_clrmask(ethqos, RGMII_CONFIG2_DATA_DIVIDE_CLK_SEL,
+			      RGMII_IO_MACRO_CONFIG2);
+	else
+		rgmii_setmask(ethqos, RGMII_CONFIG2_DATA_DIVIDE_CLK_SEL,
+			      RGMII_IO_MACRO_CONFIG2);
+
+	rgmii_clrmask(ethqos, RGMII_CONFIG2_TX_CLK_PHASE_SHIFT_EN,
+		      RGMII_IO_MACRO_CONFIG2);
+
+	if (speed == SPEED_1000)
+		rgmii_clrmask(ethqos, RGMII_CONFIG2_RSVD_CONFIG15, RGMII_IO_MACRO_CONFIG2);
+	else
+		rgmii_setmask(ethqos, RGMII_CONFIG2_RSVD_CONFIG15, RGMII_IO_MACRO_CONFIG2);
+
+	if (ethqos->data->rgmii_config_loopback_en)
+		rgmii_setmask(ethqos, RGMII_CONFIG_LOOPBACK_EN, RGMII_IO_MACRO_CONFIG);
+	else
+		rgmii_clrmask(ethqos, RGMII_CONFIG_LOOPBACK_EN, RGMII_IO_MACRO_CONFIG);
+
+	rgmii_setmask(ethqos, RGMII_CONFIG2_RX_PROG_SWAP, RGMII_IO_MACRO_CONFIG2);
+}
+
+static void ethqos_configure_rgmii_bypass(struct qcom_ethqos *ethqos,
+					  int speed)
+{
+	ethqos_set_func_clk_en(ethqos);
+
+	/* For PHY-managed delays, the PHY adds the delays requested by the
+	 * interface mode. Power down the DLL and program it in bypass mode.
+	 * Program the IO_MACRO as per the settings recommended by the
+	 * programming guide for bypass mode. This will ensure that the
+	 * MAC core doesn't add any additional delays.
+	 */
+	rgmii_setmask(ethqos, SDCC_DLL_CONFIG_PDN, SDCC_HC_REG_DLL_CONFIG);
+	rgmii_setmask(ethqos, SDCC_USR_CTL_DDR_BYPASS, SDCC_USR_CTL);
+
+	ethqos_rgmii_bypass_macro_init(ethqos, speed);
+}
+
 static void ethqos_fix_mac_speed_rgmii(void *bsp_priv,
 				       phy_interface_t interface, int speed,
 				       unsigned int mode)
@@ -524,6 +589,11 @@ static void ethqos_fix_mac_speed_rgmii(void *bsp_priv,
 	unsigned int i;
 	u32 val;
 
+	if (ethqos->data->phy_managed_delays) {
+		ethqos_configure_rgmii_bypass(ethqos, speed);
+		return;
+	}
+
 	dev = &ethqos->pdev->dev;
 
 	/* Reset to POR values and enable clk */

-- 
2.34.1

