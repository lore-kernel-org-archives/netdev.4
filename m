Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797960140;
	b=rqcx/GVSEkD08I2y3vZuZWyS/uH7auFi7uP6dwARlUjKgi9aZJRLoTzfsOkdq4ka5kUG
	 d9gqUbo0WrY3jx9At/nk6FrKOyLv+v7bf+T6l5uz8gkeqoHUfqTKsyGK5HTn3qY5587ZH
	 eO6YftTbu4J33tfBImuAwL0bAq/ZJ/qoQcSMTXZW+7uDKwaMTapPzW/bRBxAxTi+9RneV
	 s8f5qFUVU528d8YJdJsPKcfiUJTlbBPg9v2YV4h/e5Rvu3nUwOuuSfYBGftVjpdGoEiM3
	 VcGvuLMe7m0p5qWQmTzf84zdqfr0KKrLjpda9Rzhp6z8EkpM1aTbhGZyD7hf5YD0Vtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797960140;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=XOmwR8TJozphjtNlRsdmZJDxMfSKyA5OaEKgOZq+cws=;
	b=Em9b8ix/7qqrylw1vOvGhQyVzI1GH4gpsqj3Vvbj0LNP5D9XjSLlgN8sZtQiI+Ak2udk
	 OfBo3kZtuUUGlt+4PceXsBr2+mh6VyeLv2krjUhYMEwU57ebt24Hk1Ereyfe6ThWAlvwm
	 CVrAszxf1cDPDK2IQUZci41luEAKT8iwjWuizM/hVnbYr08WENfMtVZI0GBaBipOsyJsn
	 lpJ/ARgeCEFMnpcAzv6zFjDetwKTnyvCDTot3uHLX7v8xwcrfn9C95WjxE6bRCYUeb+Il
	 2s/GTcuNiX6ParBFtNEaVH5HIvd4u8I0Gk/1AfuvLVTmNdIT8uanX8Lw2owpobSqirQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nGsVUlyC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UPweF9HS;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75930606A338
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 17:22:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75930606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nGsVUlyC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UPweF9HS
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMH4hbU3034538
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 17:22:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	XOmwR8TJozphjtNlRsdmZJDxMfSKyA5OaEKgOZq+cws=; b=nGsVUlyCrZcn7ZO/
	TWdPSrl9v+yxKed7FRAY7tg9nFYj24ZraPv6koAAoQvzBgrd+2O6izg0M/qKGeuP
	RKpvvKgUX5zA8zZJlaIgEVQk2avgqrz4LZQ+6Lifx0yn3wX4pWm7IL4xCkzWsNPl
	X+9cxv7fHexAgyjcTIEB0Glc2bsEW8c9EbtSFPCLcUq4tXtkinaGRahYaUblUM8W
	UEUKR7xRNku5GiqqirddqLg/Mglx6d749kC5YhQUQVqOWNiWToIDEyuc4sW00ROX
	1Lut3chVWumO4DvgbvEdNsK0BSKx/EBspSyH3UlTwZG+D25ZiLBDsYKIXIas/Zof
	k3f8wg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqr3098ph-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 17:22:19 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bb813188f1so923660a91.3
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 09:22:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797960139; x=1798564939; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XOmwR8TJozphjtNlRsdmZJDxMfSKyA5OaEKgOZq+cws=;
        b=UPweF9HS5vy/jUXz17Y3fK1+BO4jFLrdiBsLS9VDQHiM4OZtMHBmRZaMPm49JaaRqE
         J5AJCvq1SGDoNcDbPRWkq3zFIYOfM1PPzkhZbZqbQquTNd2zpLwcAbpQKGP8nBr8aUr5
         fZ7yC+XoYSocEU2dPe4LD2Lv1IKzRFun9l/gLTHgVu3NCGfNBHHNMl2tB9CPrmNVk1po
         5JFbKuhc4PW9bXmgg/BIbR1XUUfIuvS4Ct7xb6GOnJXvb2C5oPtifJDbwyASw54w7pay
         dIh1xp4fMpNRBW5DZWXOIX471PUuEIVgE/teDNOqLd/n3cFwkLnbgLtxlYJcb1xRqyjN
         2l3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797960139; x=1798564939;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XOmwR8TJozphjtNlRsdmZJDxMfSKyA5OaEKgOZq+cws=;
        b=atTzd+JF6O2r/U4MDP8im/sKQIcJTgaUZbTKCQc3qcjkIPwaqaJv9CiyM7eaUbn2z8
         YbUHIHiDgGjHYxPvIcTNdsDLpz3HFBAGAt0sgu/Lk96qYHPe+TlNUL5byKI+S2Gso6XT
         gypFeEKPsmRfFGUFelDtmkvuvWEcWVFrFXFdv1B1o2uzq1nUi3WA+TB/MbR8SMgoDrTF
         VdcCKt1ElOnMHEf0LWM8zA2M/2tTR1e0De6/oYXdJz5yQlD9IemJG4OHH3QbdqSlug+2
         WIASkDx26htRbnJZh5xTp88uoYadf+cANH0EoFx54L9QQyBGqq/ZmCrPid4vTANWIp4f
         Ei6Q==
X-Gm-Message-State: AB4q+uG5/JCxTWP1hCLkjziQpWMyEdx/wlb/Xo9WYGNzsjyrzllDDHQD
	ejgy/V1rfYuQ5j/p8sXIS+WCvMiJSSdWTZIO5HSocjQA+ruvQXhou3VK3L+qR5dF6/cd1eBZ/G6
	TjIA57C04Mhf8PeAPTZUIqlhgBXby+BVY5X75RfHjBJrOQrWZCklCL9//TlY=
X-Gm-Gg: AZFdTZcdSVpmx7HteF7pU4BwTbNiXTyeJhVi6D9NxpYE/9/GYUEb5JDXmd46m9oXpmv
	Nm58aQgK8CT9zej69SkEoBY0n5/X9zb6NsJW15ymwhIl+NmOpRXWmWDdZKfcYsG7897HrI8EtEa
	4WltWFdEUT3BXUPP9KitwA2zaXXfjSiHl4HdM8W5yI486V7c/wwf1uC0qwkQkITuY8KyH00xd75
	1RUBrGGdHum+wrdyF0tsxXAWs80WlEiVUVK1owe5lBls08drr72uKAuScgqtk++r48a8xXv71Dl
	yxgj9NQBh+W/BR8suN3hrW0q5rsrzGKr0mAuJU8vUTUudai/U2FBxl++4akGKjX9h1LedvqmHBC
	VXVAUu1uHEYdJ12DAuH7ciDNTAt4p6YjqKSXe0t41HUihWkM8PM+O6JWvt+hGemGqbmVr8Gco7t
	gQwbssYWaPvnKZJQ==
X-Received: by 2002:a17:90b:498d:b0:3bb:b709:bd91 with SMTP id 98e67ed59e1d1-3bbbaea045fmr2444336a91.3.1797960138946;
        Tue, 22 Dec 2026 09:22:18 -0800 (PST)
X-Received: by 2002:a17:90b:498d:b0:3bb:b709:bd91 with SMTP id 98e67ed59e1d1-3bbbaea045fmr2444320a91.3.1797960138453;
        Tue, 22 Dec 2026 09:22:18 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6afbecfesm14187433a91.17.2026.12.22.09.22.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:22:18 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 22:49:56 +0530
Subject: [PATCH RFC net-next v2 10/11] net: stmmac: qcom-ethqos: Select
 SGMII loopback through match data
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
Message-Id: <20261222-qcom_xpcs_nord_emac-v2-10-8c0578d96f8a@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797960026; l=3908;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=Sa5wt6zOsHZLcLn3pql0V6klYYKJvHm2MJ5hI0xbjxM=;
 b=2ySRL3iYSJU98u8F5aGcSjM1jGvXBT1BovIC2X+tjQJkjiOVN8CLhHVMqTpjfLPyvRn9ZkjFV
 qmg37HakjtpCU3PTXCpkYkl2ImphSleOw6/4f9OJSTiKcxTjuxVYcrp
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-ORIG-GUID: TCskPVV6I7eW8ooDALMSJKeTwEa-2Dv7
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA1MyBTYWx0ZWRfX3SsVh6ZvfLaf
 jdyK5Nyj/dQvgaWM6XlcQWM+oB8sLM1e1gvivbAr0sHpUqS0e7BSiaXWuVGs4/DOrlaE/h+XZg1
 dfic9C+IEACyCah5WFRVB6O1lLbF8hM=
X-Proofpoint-GUID: TCskPVV6I7eW8ooDALMSJKeTwEa-2Dv7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA1MyBTYWx0ZWRfXy2q7LB7+yvJj
 EHMAH6l1ELS1vx5DIhXLOSz10oH+6KSD1RGjTV9/6wRyGJ9DQVTtquE91xNF5RGdtaxIa9o6E5J
 b1tV9OvPez8rJ36JiT5LPzNpDHKj8zeIKztXeczcrsvBIYcz9NsyU6KJfwOBehsJhXbZ00zQMvO
 gren+W9vUjrHjTaBKeCHqFRDSoMBt0jDgfY7jBYQs8dG2XEJMTL5AEZ1agW95F5BBpIC9tFPxYk
 Npi+6O7WBK5KXTqO3k9fdBhPtQhfe3SlAnv17VcFOqu9rSDmNm/C7OZd1J3KxRFXbXYi2ZhRN7J
 ml0/Snf/pKT/7DaESI87uoWKEXYYtHOipp7rDL8d30IFmYPD52RTVRTy7UKb/iXWH7Fua9PfMUx
 WT26BUgSyflLQT+iLjdSnV3+bvucGw2gVz0tFFG6dPIi8yiDetN9UPJi59ZcdeQ7fyxmnNfwuFs
 vMYyJ78HCvNyhP6V/Kg==
X-Authority-Analysis: v=2.4 cv=CLu/zhrD c=1 sm=1 tr=0 ts=6b2ab1cb cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=VGhPvRUtp_pjF-3u1b4A:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_05,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 malwarescore=0 suspectscore=0 spamscore=0
 phishscore=0 adultscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220053

Replace needs_sgmii_loopback with a match-data callback. Point the two
existing v4 users at the current SGMII implementation, preserving the
same SGMII and 2500BASE-X filtering and call order.

This lets integrations select a different wrapper register while keeping
the clock and reset paths free of compatible checks.

Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
 .../ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c    | 22 ++++++++++++----------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
index a5f0be3dbfd1..8ae1fe3beffd 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
@@ -99,7 +99,7 @@ struct ethqos_emac_driver_data {
 	u8 dma_addr_width;
 	const char *link_clk_name;
 	struct dwmac4_addrs dwmac4_addrs;
-	bool needs_sgmii_loopback;
+	void (*set_sgmii_loopback)(struct qcom_ethqos *ethqos, bool enable);
 	/* Fixed PTP reference clock rate, used on SCMI platforms where
 	 * firmware does not implement the clock protocol allowing linux to
 	 * query it.
@@ -197,9 +197,8 @@ static int ethqos_set_clk_tx_rate(void *bsp_priv, struct clk *clk_tx_i,
 static void
 qcom_ethqos_set_sgmii_loopback(struct qcom_ethqos *ethqos, bool enable)
 {
-	if (!ethqos->data->needs_sgmii_loopback ||
-	    (ethqos->phy_mode != PHY_INTERFACE_MODE_2500BASEX &&
-	     ethqos->phy_mode != PHY_INTERFACE_MODE_SGMII))
+	if (ethqos->phy_mode != PHY_INTERFACE_MODE_2500BASEX &&
+	    ethqos->phy_mode != PHY_INTERFACE_MODE_SGMII)
 		return;
 
 	rgmii_updatel(ethqos,
@@ -300,7 +299,7 @@ static const struct ethqos_emac_driver_data emac_v4_0_0_data = {
 	.rgmii_config_loopback_en = false,
 	.has_emac_ge_3 = true,
 	.link_clk_name = "phyaux",
-	.needs_sgmii_loopback = true,
+	.set_sgmii_loopback = qcom_ethqos_set_sgmii_loopback,
 	.dma_addr_width = 36,
 	.dwmac4_addrs = {
 		.dma_chan = 0x00008100,
@@ -323,9 +322,9 @@ static const struct ethqos_emac_driver_data emac_v4_0_0_data = {
 
 static const struct ethqos_emac_driver_data emac_v4_0_0_scmi_data = {
 	.has_emac_ge_3 = true,
-	.needs_sgmii_loopback = true,
 	.dma_addr_width = 36,
 	.ptp_clk_rate = 230400000,
+	.set_sgmii_loopback = qcom_ethqos_set_sgmii_loopback,
 	.dwmac4_addrs = {
 		.dma_chan = 0x00008100,
 		.dma_chan_offset = 0x1000,
@@ -677,11 +676,12 @@ static int ethqos_mac_finish_serdes(struct net_device *ndev, void *priv,
 	struct qcom_ethqos *ethqos = priv;
 	int ret = 0;
 
-	qcom_ethqos_set_sgmii_loopback(ethqos, false);
+	if (ethqos->data->set_sgmii_loopback)
+		ethqos->data->set_sgmii_loopback(ethqos, false);
 
 	/* The interface mode is only known once phylink has resolved it and
 	 * may change at runtime, so keep it in sync for later
-	 * serdes_powerup() and qcom_ethqos_set_sgmii_loopback() calls.
+	 * serdes_powerup() and set_sgmii_loopback() calls.
 	 */
 	ethqos->phy_mode = interface;
 
@@ -710,7 +710,8 @@ static int ethqos_clks_config(void *priv, bool enabled)
 		 * cycled. The actual configuration will be adjusted once
 		 * ethqos' fix_mac_speed() method is invoked.
 		 */
-		qcom_ethqos_set_sgmii_loopback(ethqos, true);
+		if (ethqos->data->set_sgmii_loopback)
+			ethqos->data->set_sgmii_loopback(ethqos, true);
 		ethqos_set_func_clk_en(ethqos);
 	} else {
 		clk_disable_unprepare(ethqos->link_clk);
@@ -769,7 +770,8 @@ static int ethqos_hlos_setup(struct qcom_ethqos *ethqos,
 		return ret;
 
 	ethqos_set_clk_tx_rate(ethqos, NULL, plat_dat->phy_interface, SPEED_1000);
-	qcom_ethqos_set_sgmii_loopback(ethqos, true);
+	if (ethqos->data->set_sgmii_loopback)
+		ethqos->data->set_sgmii_loopback(ethqos, true);
 	ethqos_set_func_clk_en(ethqos);
 
 	switch (ethqos->phy_mode) {

-- 
2.34.1

