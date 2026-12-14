Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260066;
	b=Fog9kzNbTvSLRxowUvPUEf4nUeMRiRUsIDFn6L7YNBf92kzogjJPmkDmBvWl2Rwt5zqF
	 EnIiCxkjghS7RJeZRRMyw++kR4oqWJwQ2CwSqhae5Krrw1cKQQwbj1O2zohjfFS3awzM5
	 rDsAlpV5FknEgEYU9GyW3TfcJzsl8c0AZrVoORywiVvYcuRUcIOO0UrcElxf7i/+NDPT+
	 BDXhvX4Q/c2MRXB6zPtniNpXHMBlrJb6y/tb+8NoAMYCk5vLCvZn6KGKPNtvBbV9wnrBB
	 lj1KXs0g03QGEHpgqpX/o9SR/2ATpjaLuwReBRM7ysOj1HKtFPYpqvMCTEBF13s7lxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260066;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=GRSndjH0Z+SP96AzoIDv4vWpaIrtaJIhhSDL1X7BsRA=;
	b=U4wb2X9AT62P4B5WW25fh2milP0Hw2V63bEq8GP/BuGMtdIurRI3qBfdNEFhBosvprEg
	 d8ye8WP3WAXd8l50WRQkCwDpnBSZC/ljlsZJoM4lc7s6vUAcs95zPJCfzxVo5hfZYwcxg
	 6oOOVHm/CH3do9MGO1t1HJkmWa4vzyirt3WbvDOHb6I4GrSjnwia9Jsm0ov7RyDNt802O
	 oNvSbKuL4FBNiM2liqikB4Au5ckyAaKetLXg1QPv6PKVszva4vCqu70wjEsqtUsq5r8Sr
	 PihTTvN/JpMJK9M0UwWJl+fdtKbgY6O8urPqDUA2pdtYCs5/A6lvoaIc29lyuNV/RdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="l/ixPryU";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SoYWiaTg;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3436606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 14:54:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3436606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l/ixPryU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SoYWiaTg
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjxuF962936
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 14:54:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GRSndjH0Z+SP96AzoIDv4vWpaIrtaJIhhSDL1X7BsRA=; b=l/ixPryUzXCjiYMF
	otAQCgNh2rei5iY4sGLn5wDCsqgojYuxrFUeLwAuVzjeVshkpI9mg37OG7QDRSXr
	38Swa4RzdnwXyARpsSuCST82KpZvoBIy/QhFEGUjIBGokQm55HVbgAlfGSYSrebS
	xaRxnd5YXEUnzn1Q40+CBbCtKKy3HyubVptxkwGKYVtUG8yZ9Kb3QL/YYnZpIPLb
	5dVp06BP2DGwf7BuMDjBJs4RZGQHoMSgKhwJn379ePID9sKJIcu8JdTdvqegbVoL
	aboIx39ebSS1uvC7PB0+8c6xri4HogAbtcy43ShDuRXpTjqTM1rcMFtJUf4nNxfe
	87HD6Q==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jj5vsjqae-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 14:54:24 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b5361fb600so3033201a91.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 06:54:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797260064; x=1797864864; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GRSndjH0Z+SP96AzoIDv4vWpaIrtaJIhhSDL1X7BsRA=;
        b=SoYWiaTgNDv+34i50skoXAQRDeCHCMhp4djart2+vklVe0uj01AUOqkEbac/oM+1lZ
         ds+nXtVpCMjQfio13VE0WnF+90qPL4SUZ+rSnwcPln/t59/F81/xw0eXaX/zacsMik2k
         72NItuHKkJAC7GDWC7+10bawYI7Dweq+ktZgJH3MeK9gxzarv/hoBO+igtsxzjjDbuDL
         qJOR1r+dgSVihqCXpwnrOeRipU7eTn9d1VZnwfJ8nqND68+cl6qLtR2PmS8iJW2VADFo
         9U9eic62XdGdCgN0jNrRCqrMb7r8wuNpd/kpvYkRHqWent8HYtuBe9iM3/rTQEEml9B6
         lY7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260064; x=1797864864;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GRSndjH0Z+SP96AzoIDv4vWpaIrtaJIhhSDL1X7BsRA=;
        b=n+k88NsZC903Dq0RKU+QhfzJ6KWHk3AKIuBCmk7Ed24o2Opyy5QODafiK9dHawSuLo
         YFvv1XAcH+Sn4Zh+Gq5R61o4F4JYSKfBW0c5LScbU1/wLMXvWEsoCwQYrSJ5uAHkifzB
         Zqnn2j7TN1+BHblN974wi1RY8K8MTBy0c+QDrwgdlw+NwOTce8P225pdO1jpamlbyevm
         FwZK5vV4rDdXZh3PzaivPzxGdAZCBBgmVC7Hc3ALiMC8NWkkK3waUynG6QR3c1NrFPO5
         2cthMkhn7jc8CphYjrnhuGnYxLH7ZYH9aaGGxJI85adiVx2Kh5xnhJHqlVid1j4tkzoV
         JkvA==
X-Gm-Message-State: AB4q+uHTRLkFSshRR44Qioc8hO6XEoN43IYERzoNNx75FyGKeL+zVILz
	vhAcDDDazcUn5vX7+VrWzN7Y0LqS0Uk0jEcxb4SbehqHTG6avesvWp4lnnRGBj6jbuI1mEpN/EG
	/1tg+XXOposIJIbWxdsuEhcMS99cPKsz/1qVZVuuUBHGiJ1RLT7/zloNYVPE=
X-Gm-Gg: AZFdTZdlDkaWGiYdINVQbbDosvKnGMsIYlxkIt5eBO2mFguzWkR1zivPeMY2furFk9y
	wKpyupeso4wsWk/3qsCCT1kjJpL7VbFFuBEin1md+Ff/Sqz02ZE9mmapfhnHlQSzFXu/gfqLkjf
	akkC/m9knClcw1/I82t1hUv9Zw7mTgB8je+hlHubSLVVvA/ZLFMNZBYhWXuw/HxZaEKM5AQHJFi
	RNigVcyt+J2GMvJHPAOYMDSCN5wARXeJpQ7nhYzGvYruhW6AXYLvTFwwwxMFnQPrygyjwP7LFYI
	s2D3arp8w78CwWk3fO5tAVOteTGn5a97LqIfZS+b/V6YxpswjD/a7TJSDYwic4wJxyvP6S2E5wh
	e8oFuEjdfC4ph0Losyegz1E8N7ABDqNvZIaUnuKCK11ufyChwVfna5zIItznXJMjY3N0QSTon+b
	A30Xg=
X-Received: by 2002:a17:90b:2809:b0:3b4:1359:45e8 with SMTP id 98e67ed59e1d1-3b8e9fec93dmr5090840a91.44.1797260063465;
        Mon, 14 Dec 2026 06:54:23 -0800 (PST)
X-Received: by 2002:a17:90b:2809:b0:3b4:1359:45e8 with SMTP id 98e67ed59e1d1-3b8e9fec93dmr5090797a91.44.1797260062674;
        Mon, 14 Dec 2026 06:54:22 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b57f84bsm320236a91.11.2026.12.14.06.54.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:54:21 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 20:23:14 +0530
Subject: [PATCH net-next v5 07/10] net: stmmac: qcom-ethqos: share common
 GMAC4 address table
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
Message-Id: <20261214-shikra_ethernet-v5-7-ea0221089a80@oss.qualcomm.com>
References: <20261214-shikra_ethernet-v5-0-ea0221089a80@oss.qualcomm.com>
In-Reply-To: <20261214-shikra_ethernet-v5-0-ea0221089a80@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797259997; l=4889;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=PLQW1FXte8IlsACgcutMivgNNdti0I/U3mjXWvdd6Hw=;
 b=/ifSkztFtdvbzwbov7wkpT+XvQDUxcR62rDpxgyAucuoJFfEdfuc2vCL4uVGT7hGLvRR2sw4T
 XA+EWGUYjQ9D98/v5gVOTaJfrJ0GGWHcfJyxv+piMBIga8VEhg9rgcQ
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX6pZy1tXSfbmX
 I6zm4+CxE+IKwXEr2/Rmx76I+gucYDwmWMAKy1OzWCvePTME3L+AqcP5u8r8rHqrJPV4gjv36Hg
 77kv4JO6Yver9Qm2IfdGzhzjZBuBJOA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX2kUkPNLMUKHZ
 dpAFfx7eeY4NgdemK6/OpKeyV56m7ztE9AnVqq1EPgWiaGzFtzlqXKxIw0JjT0ii7IsnHCn5aMe
 tXXonW02G9RhlqtaTdEVeroP2DvqpaSw1JcvQklAEA/nyCygh+1dOO1Pk8CVb3cpmkzVGTwE/C8
 WEsRql0stXHzncXHhA7FbHxVseKow0EPtQgGf6oILzj8oKYLkjXeLoMcPuHLAZfABotcH0Yj62f
 gAEn69IJAxljI4UdINBNa1HqKxVuXUVXWsXENx4FDaJHn2iSW+lS1kg1+tdFo1NQK9rU0Izv8t0
 Xd+MazMpsiJgPQabdzRJLC+hc1OYWDL2vPrl9AGAttp2tUY3xMD645ZtdPgIQ/bdqNUfk2kmpNZ
 usfsZo96Si2zM/GZVf5VuSYt8Q0SxHIdaFqPnIz8xx9UtMSdwJAyEZKB2qyQ5MIXuoHb56UrZMn
 i7vDYH/ioG5lAL2nf/w==
X-Authority-Analysis: v=2.4 cv=CI2/zhrD c=1 sm=1 tr=0 ts=6b200320 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=koHM5ydvv4bFC7S24qUA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: hHN-8bnbSfG4ZtTSsQ01IDieUOeseR62
X-Proofpoint-GUID: hHN-8bnbSfG4ZtTSsQ01IDieUOeseR62
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140059

Several ETHQOS versions use identical GMAC4 DMA and MTL address offsets.
Store the descriptor once and let per-compatible data reference it.

Use its presence, rather than has_emac_ge_3, when passing it to stmmac
core. This keeps address-table ownership independent of the feature
flag.

No functional change intended.

Suggested-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
 .../ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c    | 74 +++++++---------------
 1 file changed, 23 insertions(+), 51 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
index 3c5b0acbb2dd..0d626247c61f 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
@@ -100,7 +100,7 @@ struct ethqos_emac_driver_data {
 	bool has_emac_ge_3;
 	u8 dma_addr_width;
 	const char *link_clk_name;
-	struct dwmac4_addrs dwmac4_addrs;
+	const struct dwmac4_addrs *dwmac4_addrs;
 	bool needs_sgmii_loopback;
 	/* Fixed PTP reference clock rate, used on SCMI platforms where
 	 * firmware does not implement the clock protocol allowing linux to
@@ -263,6 +263,23 @@ static const struct ethqos_emac_driver_data emac_v2_1_0_data = {
 	.setup = ethqos_hlos_setup,
 };
 
+static const struct dwmac4_addrs ethqos_dwmac4_addrs = {
+	.dma_chan = 0x00008100,
+	.dma_chan_offset = 0x1000,
+	.mtl_chan = 0x00008000,
+	.mtl_chan_offset = 0x1000,
+	.mtl_ets_ctrl = 0x00008010,
+	.mtl_ets_ctrl_offset = 0x1000,
+	.mtl_txq_weight = 0x00008018,
+	.mtl_txq_weight_offset = 0x1000,
+	.mtl_send_slp_cred = 0x0000801c,
+	.mtl_send_slp_cred_offset = 0x1000,
+	.mtl_high_cred = 0x00008020,
+	.mtl_high_cred_offset = 0x1000,
+	.mtl_low_cred = 0x00008024,
+	.mtl_low_cred_offset = 0x1000,
+};
+
 static const struct ethqos_emac_por emac_v3_0_0_por[] = {
 	{ .offset = RGMII_IO_MACRO_CONFIG,	.value = 0x40c01343 },
 	{ .offset = SDCC_HC_REG_DLL_CONFIG,	.value = 0x2004642c },
@@ -277,22 +294,7 @@ static const struct ethqos_emac_driver_data emac_v3_0_0_data = {
 	.num_rgmii_por = ARRAY_SIZE(emac_v3_0_0_por),
 	.rgmii_config_loopback_en = false,
 	.has_emac_ge_3 = true,
-	.dwmac4_addrs = {
-		.dma_chan = 0x00008100,
-		.dma_chan_offset = 0x1000,
-		.mtl_chan = 0x00008000,
-		.mtl_chan_offset = 0x1000,
-		.mtl_ets_ctrl = 0x00008010,
-		.mtl_ets_ctrl_offset = 0x1000,
-		.mtl_txq_weight = 0x00008018,
-		.mtl_txq_weight_offset = 0x1000,
-		.mtl_send_slp_cred = 0x0000801c,
-		.mtl_send_slp_cred_offset = 0x1000,
-		.mtl_high_cred = 0x00008020,
-		.mtl_high_cred_offset = 0x1000,
-		.mtl_low_cred = 0x00008024,
-		.mtl_low_cred_offset = 0x1000,
-	},
+	.dwmac4_addrs = &ethqos_dwmac4_addrs,
 	.setup = ethqos_hlos_setup,
 };
 
@@ -313,22 +315,7 @@ static const struct ethqos_emac_driver_data emac_v4_0_0_data = {
 	.link_clk_name = "phyaux",
 	.needs_sgmii_loopback = true,
 	.dma_addr_width = 36,
-	.dwmac4_addrs = {
-		.dma_chan = 0x00008100,
-		.dma_chan_offset = 0x1000,
-		.mtl_chan = 0x00008000,
-		.mtl_chan_offset = 0x1000,
-		.mtl_ets_ctrl = 0x00008010,
-		.mtl_ets_ctrl_offset = 0x1000,
-		.mtl_txq_weight = 0x00008018,
-		.mtl_txq_weight_offset = 0x1000,
-		.mtl_send_slp_cred = 0x0000801c,
-		.mtl_send_slp_cred_offset = 0x1000,
-		.mtl_high_cred = 0x00008020,
-		.mtl_high_cred_offset = 0x1000,
-		.mtl_low_cred = 0x00008024,
-		.mtl_low_cred_offset = 0x1000,
-	},
+	.dwmac4_addrs = &ethqos_dwmac4_addrs,
 	.setup = ethqos_hlos_setup,
 };
 
@@ -337,22 +324,7 @@ static const struct ethqos_emac_driver_data emac_v4_0_0_scmi_data = {
 	.needs_sgmii_loopback = true,
 	.dma_addr_width = 36,
 	.ptp_clk_rate = 230400000,
-	.dwmac4_addrs = {
-		.dma_chan = 0x00008100,
-		.dma_chan_offset = 0x1000,
-		.mtl_chan = 0x00008000,
-		.mtl_chan_offset = 0x1000,
-		.mtl_ets_ctrl = 0x00008010,
-		.mtl_ets_ctrl_offset = 0x1000,
-		.mtl_txq_weight = 0x00008018,
-		.mtl_txq_weight_offset = 0x1000,
-		.mtl_send_slp_cred = 0x0000801c,
-		.mtl_send_slp_cred_offset = 0x1000,
-		.mtl_high_cred = 0x00008020,
-		.mtl_high_cred_offset = 0x1000,
-		.mtl_low_cred = 0x00008024,
-		.mtl_low_cred_offset = 0x1000,
-	},
+	.dwmac4_addrs = &ethqos_dwmac4_addrs,
 	.setup = ethqos_scmi_setup,
 };
 
@@ -1006,8 +978,8 @@ static int qcom_ethqos_probe(struct platform_device *pdev)
 	plat_dat->bsp_priv = ethqos;
 	plat_dat->ptp_clk_freq_config = ethqos_ptp_clk_freq_config;
 	plat_dat->core_type = DWMAC_CORE_GMAC4;
-	if (data->has_emac_ge_3)
-		plat_dat->dwmac4_addrs = &data->dwmac4_addrs;
+	if (data->dwmac4_addrs)
+		plat_dat->dwmac4_addrs = data->dwmac4_addrs;
 	plat_dat->pmt = true;
 	if (of_property_read_bool(np, "snps,tso"))
 		plat_dat->flags |= STMMAC_FLAG_TSO_EN;

-- 
2.34.1

