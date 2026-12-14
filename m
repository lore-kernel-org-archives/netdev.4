Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260074;
	b=uJOXRZMy6gxcBoB/zpTOQL672OU7Qav1S3lAeBeeC/NTnrQ3OnnXJVlg62ylVpIifC7Z
	 0VkjuyhZ0hTtJi0PMb8YeQAx5KB6YGcpcF851tDP+S0jlOO5u8uiz4w6GZHlbS5wgARCC
	 UdDKshlXEm1LUA7S51HJlIDPDZSlG/e44mdwHcERLcEkdTQogQ30r8HcgJ6BKULYGT4QI
	 eqa6EhfV3bCoAYSpKIEnEm6hkjVLtuZiLTpmYnBEX+jHV8ysfkWaqDeGJHMQRbZrCoVRy
	 6s/7/cVL/LesYbbAdrftzpPA0eRSy/IB33aOiVnnnwowKOxO4z3tuAJj3o765HNukOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260074;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=m1BkIwGHzv3Gxbo9abq2H8DkyW4TO+zneGrM6p26LP4=;
	b=hx4hKzqcF6Cc8wFeAWExcY26LaEdGETCurdGnLnO16NNilfRqtN7YhantXlC/4DK1pQC
	 JuV4q59J8OnMoXxDdXQuPoWn8GfcGh/DMXxOMnDG5CoG+0XFLGjs32ogdFwv+dhSiUD0h
	 zzsI/jUNXcGuZU/WL80YODvAfpVyK4QRzn7IZgOZCb7mYa1CO+GgEXrxzyRms6wfZQtFb
	 9Ouqdym9gwxTFwPKN1VmGapUeHGvHGNu6HuPdK0VMoYwOSMKpIickUuSyHDklC8iUPTrX
	 v/5DOVlzjM1IUNzC3pfPLR4Ft1YyNh2qRkstswjE9p1/a5BNCtDMv+Tx1naqGGFE9Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lSwlY0kl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T3EZj41o;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B52F7606A68B
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 14:54:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B52F7606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lSwlY0kl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T3EZj41o
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjrSi3671859
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 14:54:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	m1BkIwGHzv3Gxbo9abq2H8DkyW4TO+zneGrM6p26LP4=; b=lSwlY0klYZ8HjMxR
	OxjTQaGZa1VVJ+8ZWMKRzY6nLgibERAES0necZEDu4x8LzegbLzZuXH6qcZUfPbM
	xGloBlpGGnubtozwalsU++u6bg0+rmU4zciROLcp8P4ItuOnguZX9Mci3VA9714B
	oyoIP6k7GLHHyB9EpafgKEftJHYgR3QtRDM08F/sf78TkMieqrV3A7fGtRKRM+Gv
	8+lV6GwdBIbKQ2/9cPNKYJjhWCRVHxU2sEd5A8OUzts0AfD+R7qO0UWLXctVJ6ZK
	KnyTYW0aGX5CfFIoAEuf+PYsA/oBw67yRQ+R0IrTH+D1p3s+neRTMbHiBbGESOoB
	tlt+Ug==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf1kru6e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 14:54:32 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b4092b645aso2759221a91.2
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 06:54:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797260072; x=1797864872; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m1BkIwGHzv3Gxbo9abq2H8DkyW4TO+zneGrM6p26LP4=;
        b=T3EZj41oqEWsqkz2T6TcSR4hGTibcO9MgnoVteaZkdIMiuJxV9jnELXFxnk7hMB0V6
         emICPN+NWSXGTacy6Kv1yZMicZ5TrBGJ9M9pbX/v2Y56VOFOuKln8wSqNvbPeGFLGxFI
         TOOZz/0OkTQfPGBgLlwubwWFL96WKEAWd0pID9KYdkhemLhs1Uj22duYGAzA8WyrnhMX
         5zQkrtLb3TNPkThysasOtMWta7nN8u8OCsrS4hWFgTZ6OleQcRYBQug0CB4gBXJr/271
         nXYE9go4GeeAnHBR9sx+MXrPjYZM5TMA8rQjXGvEMunK88vbYjRGTRE5Kjwhk68S3cXP
         5AWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260072; x=1797864872;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m1BkIwGHzv3Gxbo9abq2H8DkyW4TO+zneGrM6p26LP4=;
        b=NIhRuqnpaFOCVXCxN7HKEW51TVCPtsEWBK8NnxOunylXH57tQY02fPZLHXuD2MxkTT
         O6zik81ybMkD2gQf3nZVLWubCH3N+NztK15+v8KmxTRKmQC+f1JSsLbbrMz9EE8NNmMN
         JHh9Xr3Vf6t8Q6IJN3zAtO+WKQzXHuukFr+S0QZIMAQkInsqtSqrxDA18qrei0dYOyeL
         4f6RIWP/kCgVSLBtGwIK+ww4n4JJnEj8StiiVjnqkLC+JojCBCPRrxyZIzI5+qGltmmG
         N4Bd1khMR4esAMpJNRvpOg2zt6bMLLwvjxMt9MdlD0DD/BryAmH59mbP/un8k8MJOa31
         1KEQ==
X-Gm-Message-State: AB4q+uESH7JH4gzItO9jofZta9Ao2I7lXrOBvVnh822gtlseUg2gSazs
	t8xZFSQ/F9aSR4jYQrzaHkwAplApgcTKa3Qe84A/my7Bn9mLuFUYUYgjKpJxqAC8vNyHB2SYxTK
	HGx3lXludoL9IDh1EPK/plKO9aEI9JZeH7LlK7qTayg7BJLiB9aHneqXHQoE=
X-Gm-Gg: AZFdTZcFqGk7UYo+cj8sd0Kt/mt8BephkODed7XxJamkVH4MYnxlijr2rHh9rsEtw8J
	thuk6kWbkf2CJzvesr7sL6Dg8vdOe09wCjhwjGDNa5EbVc9rksFdMvP5ooiSyKefaZcdDCR27+S
	gaT/t83mjNMj1kOWJLxeN6/FD6vHewKg5c3NfJsrCUEC3j91GabKstqF0KBeYS31acDpRkeOMfx
	oLgsAM5bYIVk5Etog4KQCEy5buUgpXBJ2WdeDoYyGWZBCZsRfeAp++sKnWNyK2jJdoboxm7ErDF
	u2KmYiCEskFUtUrgff3fzl5rUQkGxqrlDVHs3mSv7FZQoN/jW/9cpFGxcZjqo2Fp2JONRRrW+Wq
	lWJ7BdldefDqSSdBVaoQaiHIPEzRLmRFkRuvAH40coyv8OubiwbLsxsMlZj4pBiMaYRfm+m4s7j
	KBXYo=
X-Received: by 2002:a17:90b:1fd0:b0:3b4:22d:e078 with SMTP id 98e67ed59e1d1-3b8e0426514mr5905826a91.1.1797260071538;
        Mon, 14 Dec 2026 06:54:31 -0800 (PST)
X-Received: by 2002:a17:90b:1fd0:b0:3b4:22d:e078 with SMTP id 98e67ed59e1d1-3b8e0426514mr5905766a91.1.1797260070870;
        Mon, 14 Dec 2026 06:54:30 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b57f84bsm320236a91.11.2026.12.14.06.54.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:54:30 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 20:23:15 +0530
Subject: [PATCH net-next v5 08/10] net: stmmac: qcom-ethqos: add
 per-platform NOC clock voting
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
Message-Id: <20261214-shikra_ethernet-v5-8-ea0221089a80@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797259997; l=6787;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=TUHGnUQdiFCPP5I1K2tg78X+5dL4GL9Un8k8gwfPLzI=;
 b=mspS4HJGP1THdiPxUvTGkBCaGq4Vc05F5auYLREHpyOPng1c6oO6yl6onYyzvAvayaTo2VkLq
 TLSG7APwJssC79J4PkUMahWrOKARW2lZH+0A6ojyHac4onqF26/1h72
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfXwjd8YuYTnA7F
 mQ54vTewruIbfsNbBgiymBVdOOqS1/eyUX5Hs8eqI1B6QSGhe2YLXSSHW3N0UysIrCwuXAmxXxL
 3KEQbaUUXJoMKJdhf059bAGlpnfdcDXCiLNvn9qaSVURtAjElUmqRU3PDxjfRCFIYxyc80qfW5O
 wmep32B4KNhXR2KC/NcPdw7cxcmM4Xr1Wlj+scEjdRTp5COqNeEjLwo3BP6XozJcu1oKaQpkEFd
 l2mg80m8LsvA6L7eRyHbhbmrdR5djtO27FU2gaFu+uQ8BeBuUhDHNtj+7BJoc3jZ99sT572ucHY
 rgE7dTq0VGJSSHxjAb8yLh9IU2XdQ2V+11rjMfuDDy8CJFnR/kUnEPbOj59QLE2rz/iAfh5cIX9
 xxOGPDw1C/eFKaNqdYMCA4pkxtHGAf7D/d99XCD5nBfsa/SVfOmXIOueoOjTXWeyvKS04EfrbpX
 xF05cyo9EAdfs3GekUA==
X-Authority-Analysis: v=2.4 cv=VpS2kO2n c=1 sm=1 tr=0 ts=6b200328 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=k8d0eEfT8buLz8A-5AEA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: s4qzM3o-NGpDNEboiYV26WWjUvoLPOv2
X-Proofpoint-ORIG-GUID: s4qzM3o-NGpDNEboiYV26WWjUvoLPOv2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfXzIUEzcQLbC5y
 mTVjqAok+CM2zQE4Pfyl9c+Y9mVtTuztWchvGgvb7afUf8muOEUHeko7n5IgQRr7liEyRxghpHz
 wN8Vn8NdrOH1fp2W14I3UXbs83egefM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 impostorscore=0 malwarescore=0 bulkscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140059

Some SoCs gate the EMAC DMA path behind dedicated AXI clocks. Add
per-platform clock-name lists and configure them as a single
multi-clock OPP. The OPP core programs every clock rate and propagates
the required power state.

Select PM_OPP because DWMAC_QCOM_ETHQOS calls PM OPP APIs for
compatibles that describe AXI OPP clocks.

No functional change for existing compatibles. This will help us when
we add support for Shikra.

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
v5: pass the requested frequency to qcom_ethqos_set_opp() and pass
ULONG_MAX at the caller.
---
 drivers/net/ethernet/stmicro/stmmac/Kconfig        |   1 +
 .../ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c    | 104 +++++++++++++++++++++
 2 files changed, 105 insertions(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/Kconfig b/drivers/net/ethernet/stmicro/stmmac/Kconfig
index c6559e749c0c..15639666e837 100644
--- a/drivers/net/ethernet/stmicro/stmmac/Kconfig
+++ b/drivers/net/ethernet/stmicro/stmmac/Kconfig
@@ -146,6 +146,7 @@ config DWMAC_QCOM_ETHQOS
 	tristate "Qualcomm ETHQOS support"
 	default ARCH_QCOM
 	depends on OF && (ARCH_QCOM || COMPILE_TEST)
+	select PM_OPP
 	help
 	  Support for the Qualcomm ETHQOS core.
 
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
index 0d626247c61f..1da727fb8c59 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
@@ -6,6 +6,7 @@
 #include <linux/of_net.h>
 #include <linux/platform_device.h>
 #include <linux/pm_domain.h>
+#include <linux/pm_opp.h>
 #include <linux/phy.h>
 #include <linux/phy/phy.h>
 
@@ -102,6 +103,8 @@ struct ethqos_emac_driver_data {
 	const char *link_clk_name;
 	const struct dwmac4_addrs *dwmac4_addrs;
 	bool needs_sgmii_loopback;
+	const char * const *noc_clk_names;
+	unsigned int num_noc_clks;
 	/* Fixed PTP reference clock rate, used on SCMI platforms where
 	 * firmware does not implement the clock protocol allowing linux to
 	 * query it.
@@ -119,6 +122,8 @@ struct qcom_ethqos {
 	phy_interface_t phy_mode;
 	struct dev_pm_domain_list *pds;
 	const struct ethqos_emac_driver_data *data;
+	struct clk_bulk_data *noc_clks;
+	unsigned int num_noc_clks;
 };
 
 static u32 rgmii_readl(struct qcom_ethqos *ethqos, unsigned int offset)
@@ -726,18 +731,62 @@ static int ethqos_mac_finish_serdes(struct net_device *ndev, void *priv,
 	return ret;
 }
 
+static int qcom_ethqos_set_opp(struct qcom_ethqos *ethqos,
+			       unsigned long requested_freq)
+{
+	struct device *dev = &ethqos->pdev->dev;
+	unsigned long freq = requested_freq;
+	struct dev_pm_opp *opp;
+	int ret;
+
+	opp = dev_pm_opp_find_freq_floor_indexed(dev, &freq, 0);
+	if (IS_ERR(opp)) {
+		ret = PTR_ERR(opp);
+		dev_err(dev, "Failed to find AXI NOC OPP: %d\n", ret);
+		return ret;
+	}
+
+	ret = dev_pm_opp_set_opp(dev, opp);
+	dev_pm_opp_put(opp);
+
+	return ret;
+}
+
 static int ethqos_clks_config(void *priv, bool enabled)
 {
 	struct qcom_ethqos *ethqos = priv;
 	int ret = 0;
 
 	if (enabled) {
+		if (ethqos->num_noc_clks) {
+			ret = qcom_ethqos_set_opp(ethqos, ULONG_MAX);
+			if (ret) {
+				dev_err(&ethqos->pdev->dev,
+					"NOC OPP set failed: %d\n", ret);
+				return ret;
+			}
+		}
+
 		ret = clk_prepare_enable(ethqos->link_clk);
 		if (ret) {
 			dev_err(&ethqos->pdev->dev, "link_clk enable failed\n");
+			if (ethqos->num_noc_clks)
+				dev_pm_opp_set_rate(&ethqos->pdev->dev, 0);
 			return ret;
 		}
 
+		if (ethqos->num_noc_clks) {
+			ret = clk_bulk_prepare_enable(ethqos->num_noc_clks,
+						      ethqos->noc_clks);
+			if (ret) {
+				dev_err(&ethqos->pdev->dev,
+					"NOC clocks enable failed: %d\n", ret);
+				clk_disable_unprepare(ethqos->link_clk);
+				dev_pm_opp_set_rate(&ethqos->pdev->dev, 0);
+				return ret;
+			}
+		}
+
 		/* Enable functional clock to prevent DMA reset to timeout due
 		 * to lacking PHY clock after the hardware block has been power
 		 * cycled. The actual configuration will be adjusted once
@@ -746,7 +795,12 @@ static int ethqos_clks_config(void *priv, bool enabled)
 		qcom_ethqos_set_sgmii_loopback(ethqos, true);
 		ethqos_set_func_clk_en(ethqos);
 	} else {
+		if (ethqos->num_noc_clks)
+			clk_bulk_disable_unprepare(ethqos->num_noc_clks,
+						   ethqos->noc_clks);
 		clk_disable_unprepare(ethqos->link_clk);
+		if (ethqos->num_noc_clks)
+			dev_pm_opp_set_rate(&ethqos->pdev->dev, 0);
 	}
 
 	return ret;
@@ -774,6 +828,52 @@ static void ethqos_ptp_clk_freq_config(struct stmmac_priv *priv)
 	netdev_dbg(priv->dev, "PTP rate %lu\n", plat_dat->clk_ptp_rate);
 }
 
+static void qcom_ethqos_noc_opp_cleanup(void *dev)
+{
+	dev_pm_opp_set_rate(dev, 0);
+}
+
+/* Some SoCs gate NOC access behind dedicated clocks. Acquire them here
+ * and set up an OPP table to vote for the required rate and power.
+ */
+static int qcom_ethqos_init_noc_clks(struct qcom_ethqos *ethqos,
+				     const struct ethqos_emac_driver_data *data)
+{
+	struct dev_pm_opp_config config = {
+		.clk_names = data->noc_clk_names,
+		.config_clks = dev_pm_opp_config_clks_simple,
+	};
+	struct device *dev = &ethqos->pdev->dev;
+	unsigned int i;
+	int ret;
+
+	if (!data->num_noc_clks)
+		return 0;
+
+	ethqos->noc_clks = devm_kcalloc(dev, data->num_noc_clks,
+					sizeof(*ethqos->noc_clks), GFP_KERNEL);
+	if (!ethqos->noc_clks)
+		return -ENOMEM;
+
+	for (i = 0; i < data->num_noc_clks; i++)
+		ethqos->noc_clks[i].id = data->noc_clk_names[i];
+	ethqos->num_noc_clks = data->num_noc_clks;
+
+	ret = devm_clk_bulk_get(dev, ethqos->num_noc_clks, ethqos->noc_clks);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to get NOC clocks\n");
+
+	ret = devm_pm_opp_set_config(dev, &config);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to configure OPP clocks\n");
+
+	ret = devm_pm_opp_of_add_table(dev);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to add OPP table\n");
+
+	return devm_add_action_or_reset(dev, qcom_ethqos_noc_opp_cleanup, dev);
+}
+
 static int ethqos_hlos_setup(struct qcom_ethqos *ethqos,
 			     struct plat_stmmacenet_data *plat_dat)
 {
@@ -781,6 +881,10 @@ static int ethqos_hlos_setup(struct qcom_ethqos *ethqos,
 	struct device *dev = &pdev->dev;
 	int ret;
 
+	ret = qcom_ethqos_init_noc_clks(ethqos, ethqos->data);
+	if (ret)
+		return ret;
+
 	ethqos->rgmii_base = devm_platform_ioremap_resource_byname(pdev, "rgmii");
 	if (IS_ERR(ethqos->rgmii_base))
 		return dev_err_probe(dev, PTR_ERR(ethqos->rgmii_base),

-- 
2.34.1

