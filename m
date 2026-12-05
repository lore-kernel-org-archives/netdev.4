Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491891;
	b=1l87lvYwMYX4qvyjMR+dpq6zVVQ9kEEGXXN0C0vRRlcaMdv+OJjJ3PQXzLOzwiUGnhCR
	 Om1E74LPnKVpXlY9YXJejkNaL/AU75WOJzt1t8NTW/Tg0teWX9tqFZSry3gs3fimuN3BR
	 nm6IBkjQN2U2L4+bzdsGth1rNOa5XCBmrTcCBHBW4JB+Hzgv5Xt1hD8zuLaHcKpoe2C/a
	 UMjKdJFwZgR61LgQmK+O2zseoSTdemxZiZWWzjCAirOA/kanjX3u+osknQxQqtS6rpMU3
	 GZrhhe+k6W5bUIdQTfGzbnHXZZ15rhdnKa8Xcp/cyeC/uPc080TTH7WVEOkrm0CU62A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491891;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=r0Fe1o1iMZPmsFUe/4ReCYbcm56dH0U9p6QOZcUko54=;
	b=WsJZvzgdaeuqNRBCDQe3jzqlRVp8K2PqWQDC91wXybifPyQ6tpMtUAAeSBmBdGv+bBUL
	 LCrX0tGHLR8ytqRsVXBWE2iUYGIMCt2XBbcs0eD6rfCTMQdYB4G+c4vSrEHQhjUQhyfo7
	 5X2Uw0+3vSk0OWDEJwOhK5C3FMttgu/seUP0m2hH29Pbx8uWtMvwPaRVV74B9k2RdoeFi
	 aJfe2c32IZAjxwx72/R5YIJZUpXEHtBHYwe+HAY26AIaes+/2+lC1EWuYD1vj3xduVmVI
	 4PsfPwrGs4M584JCRj6VJg+5NgSw8k3yXeb4sH6y0r67M4Yl5+n/Ty4rlfWTVFWpQdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IRGUEAmi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g5EcYwFp;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A100606A33C
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 17:31:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A100606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IRGUEAmi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g5EcYwFp
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5Gn1jp350224
	for <netdev@vger.kernel.org>; Sat, 5 Dec 2026 17:31:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=r0Fe1o1iMZPmsFUe/4ReCY
	bcm56dH0U9p6QOZcUko54=; b=IRGUEAmiS55mE1oILDdUt91xD4sfFc3ZKxVOWw
	ZqQRVGSs4FWPJrV73JIIRCUB9mz9WU64Jg4k2ER+V4F8akQJaAG0/jdmVTh0dqZ4
	Lm1VkfaO1WFsHkPt8vs+1j5z0movoD7wTIvK6c3MbxnilZfrIQ91epik85uh8U7o
	bx2my3Pso4nCnlJiOhf6/d3Vrnps21UwChJiEGUYSd2CultDdjz2+/1JcS4S3tO3
	doCf84pbO9YyGqudap3qGCjfrmQVQ2K8VXbfsbhqqu1DSWXluNY3iDC805PeA6dJ
	i/YIndJxTKdvN/n1XVElLBaHuHkb8oSPoLGRDo/js8/uDKVA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnvshmx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 17:31:29 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-946038e22f5so440875585a.0
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 09:31:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796491889; x=1797096689; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=r0Fe1o1iMZPmsFUe/4ReCYbcm56dH0U9p6QOZcUko54=;
        b=g5EcYwFp4/GNLMeWlRxhkf3C/d5P3Bbw4dxrZsXCH4QkRBT1KAwP2MpCCvc2PVrqdL
         k0XlyFLqN2CovaGi0pw3N8k5U1Cutp4VYNqPn/NYJyHDmk4++miuDoqA/1L8XGgIJVH/
         XsLs4u2nFdHUleXegR+U8G6tp71QfqKgP4rPdiIZ64oJnUrsHgv3iBIrMcVe4FEktdEI
         ms/Jyw7FedxakqZNf94Jgn4+QsFNTWZEVhw30Ej+OE5zIZKK6G/UgLSDUyWOOrImfSwb
         h+jDJ85PtVjVC2RGGO5vSQdMH0BwQfcMbPPS2NiR6JDxTjb761aMmGP02uwCIUBb/Y9M
         uz8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491889; x=1797096689;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=r0Fe1o1iMZPmsFUe/4ReCYbcm56dH0U9p6QOZcUko54=;
        b=GuoU9Kvck6TFaNFS17Hfe1cTI8toTF0jqhu0LLEfPc2OnZBqLgpU1QzQAsZS2vr/86
         HwH4u6mnmc9V1tkZnVlvMmxIhCIa3y5bWffOvwTYMtLaIr/CZrK8fI45Wbff9DInxEDl
         2d7MLS/LRJ1g2a6SozIMrf18f5qVPev5dLG86U5lWRgaCdY5iVNeOG1ih733q0HgkRmE
         dmhh/hKxqiVZ61v/EVpAS8+aqO/DmCiG+oEGgdvjWkUBGSdwUPUdgDztDMU6QR7zz+1v
         dT9oi7JXhpEmGToIyFEuIPrQBtvYTOHIedtD2lk8eehDHop/RpQQ/2rRrliNmRhhKSyX
         LqKw==
X-Gm-Message-State: APuU4Z8H/9TbzFpscJjAyn6+8DbwWpvUbj5Gj6Ec8/dGCAXcGgOOU1xO
	WNK57adWDGrfyD2fUXH5jDba71vJgFZF2agxbctTgTaJ6pdc/YRK3BBQjprsbwzAlPCKGJEBXqW
	lBzxpWn838o1QqXmC04EH288tT2jaBurAQ+cTPI4Cg981w0vYh0RmC6EozJc=
X-Gm-Gg: AZFdTZelTdmwVF6KEUfiuCQCkgx/NSAkIUEuBsJSiLWnXJrpMuAtaGa/mov2Du0a2k9
	igdezy42tSqrxZGs2yX3HRWX+j19/633geNwSdJ27pXRt4GyNvdhVX6FKdufOX1CYAwCylzIDuG
	gd6xEoCjdwDNcaYxq4Sy07moKi9Ie7jQS2lGjSXeRLq4mqh85g+EjZ5LWXMJBYiiPQqCXlkx8MV
	Fj3TLuDg1F/JJOyQ3Mk2+jWOaozHstuMT0fZwW2h1WuWhQTzkNu2yJ0Hxx8xSUhQ7qbTtNelWmz
	dA66AsIRrLQGbXsSEBa0P1qTqT2M7ubfXX6g+8jbU3oqqX1i4KUlHzkbCAKm6UnAGcUIvsywvwy
	OS9htiG57amHMtegWQgrH+008+sB5/a49mbcD4o0WIXXURVy86IbLYiUf5qoeVzc=
X-Received: by 2002:a05:620a:4008:b0:949:66eb:77eb with SMTP id af79cd13be357-94a82698ea3mr938463585a.10.1796491888647;
        Sat, 05 Dec 2026 09:31:28 -0800 (PST)
X-Received: by 2002:a05:620a:4008:b0:949:66eb:77eb with SMTP id af79cd13be357-94a82698ea3mr938459385a.10.1796491888140;
        Sat, 05 Dec 2026 09:31:28 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8ab8sm12135785f8f.20.2026.12.05.09.31.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:31:27 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Sat, 05 Dec 2026 18:31:08 +0100
Subject: [PATCH net] net: stmmac: keep RXC running for atomic filter
 updates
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
Message-Id: <20261205-stmmac-keep-rxc-running-v1-1-35f8cb71cb98@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MUQqDMAwG4KuE/9lA7ZhsvcrYQ0mjC8NMWh2Ce
 PfBvgN8B5pW04ZEB6p+rdnHkajvCPLKPilbQSLEEIc+hiu3dZ6z8Ft14boL183dfOL75RbKGEo
 WGdARlqqj7f/5AdcVz/P8Ab02fsRuAAAA
X-Change-ID: 20261205-stmmac-keep-rxc-running-9380df0dacc6
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Russell King <linux@armlinux.org.uk>,
        "Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>,
        Jacob Keller <jacob.e.keller@intel.com>
Cc: netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-GUID: LY0a29j3YNMjlJkjDDGZ-lu4YjTaMDUA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA2OSBTYWx0ZWRfX4kHiGFw1NM+V
 RO+iS0YYEUeSih1PEyPKmbaiLwghb/0uN99a91BmnSa5svrwl87A3eTe9cyq22J6x+sX7rgBFPd
 XGinWopQY5JVqdX8lZx4Z9qDsNlSrLalhzywVoqEcumbpenY4jK4wcvyFZe6VE3WgqyNRo9TDwB
 2aGSAW8Aqn0xtKmgKcENoMgJK7Bx3gVNIJPspkIENORxuTLNu67bhkUeydzERV4iWBlJDMsqYv9
 uP6ACCWc9jZhcOGbYAGsSYP5qb/k4S6BBXQTA2jeC9BH2tOxTxIc3Es9MQq/wbTkSwAUCDZE7Zn
 m9O471Vw7eoYP7mJ4VSH1N2cE0G8wk9UmQ1tprB3imTl5mMR+R8dXDR79JVG7TU8QXMNqqRtFk8
 dV76LI759rTSGU+BFqKyQHljcOViswELuAWlR23x4fe0B1/xSP+ILBBIEfBa4UtGYJjKA1UEPx1
 YVFYSsJlJNl4hxKZnfA==
X-Authority-Analysis: v=2.4 cv=N5e8hG9B c=1 sm=1 tr=0 ts=6b144a71 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=PZYtC_A0ng-RrBA5IF4A:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: LY0a29j3YNMjlJkjDDGZ-lu4YjTaMDUA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA2OSBTYWx0ZWRfX6DBiI75XTNgo
 YpINoyPwFKWnsFZUOkgxjYgn4dk54Kw3h+zcLoASD1dNpbv3hhBxhVUBjcLsEg+WN08J/vNMxuv
 pOBLSVVnYMV28ozwDlMXgdsv3DCWf70=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 spamscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612050069

stmmac_phylink_setup() allows the PHY to stop the RX clock in LPI
whenever the platform does not need RXC in LPI and no VLAN features are
advertised. The VLAN feature check was only a proxy for "the driver may
program RXC-dependent registers from atomic context":
stmmac_set_rx_mode() and the VLAN filter callbacks run with bottom
halves disabled and cannot use phylink_rx_clk_stop_block().

That proxy is fragile because it changes with the advertised offload
set, and it does not cover CONFIG_VLAN_8021Q=n. A filter update while the
link is in LPI with RXC stopped can be lost, leaving the hardware filter
out of sync with the software address lists.

Since the driver cannot know whether a filter update will happen while
RXC is stopped, keep RXC running and never let the PHY stop it during
LPI. A platform that has verified its filter programming does not need
RXC can restore the power saving in a follow-up with an explicit opt-in.

STMMAC_FLAG_RX_CLK_RUNS_IN_LPI is now redundant, so remove it and its
qcs404 setting; keeping RXC running everywhere supersedes it.

Fixes: 4218647d4556 ("net: stmmac: convert to phylink managed EEE support")
Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c | 2 --
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c       | 9 ++++-----
 include/linux/stmmac.h                                  | 1 -
 3 files changed, 4 insertions(+), 8 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
index d24509a4b4d7..b5cc68fa4014 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
@@ -942,8 +942,6 @@ static int qcom_ethqos_probe(struct platform_device *pdev)
 	plat_dat->pmt = true;
 	if (of_property_read_bool(np, "snps,tso"))
 		plat_dat->flags |= STMMAC_FLAG_TSO_EN;
-	if (of_device_is_compatible(np, "qcom,qcs404-ethqos"))
-		plat_dat->flags |= STMMAC_FLAG_RX_CLK_RUNS_IN_LPI;
 	if (data->dma_addr_width)
 		plat_dat->host_dma_width = data->dma_addr_width;
 
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index d32d3e7b1b8c..4199e3c2d038 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -1418,12 +1418,11 @@ static int stmmac_phylink_setup(struct stmmac_priv *priv)
 	/* Stmmac always requires an RX clock for hardware initialization */
 	config->mac_requires_rxc = true;
 
-	/* Disable EEE RX clock stop to ensure VLAN register access works
-	 * correctly.
+	/* stmmac_set_rx_mode() and the VLAN filter callbacks run in atomic
+	 * context and cannot block the PHY RX clock stop, so keep RXC
+	 * running even in LPI. A platform that has verified its filter
+	 * programming does not need RXC can re-enable PHY clock stop later.
 	 */
-	if (!(priv->plat->flags & STMMAC_FLAG_RX_CLK_RUNS_IN_LPI) &&
-	    !(priv->dev->features & NETIF_F_VLAN_FEATURES))
-		config->eee_rx_clk_stop_enable = true;
 
 	/* Set the default transmit clock stop bit based on the platform glue */
 	priv->tx_lpi_clk_stop = priv->plat->flags &
diff --git a/include/linux/stmmac.h b/include/linux/stmmac.h
index 00be2df63d22..505337365d5a 100644
--- a/include/linux/stmmac.h
+++ b/include/linux/stmmac.h
@@ -205,7 +205,6 @@ enum dwmac_core_type {
 #define STMMAC_FLAG_EXT_SNAPSHOT_EN		BIT(8)
 #define STMMAC_FLAG_INT_SNAPSHOT_EN		BIT(9)
 #define STMMAC_FLAG_EEE_DISABLE			BIT(10)
-#define STMMAC_FLAG_RX_CLK_RUNS_IN_LPI		BIT(11)
 #define STMMAC_FLAG_EN_TX_LPI_CLOCKGATING	BIT(12)
 #define STMMAC_FLAG_EN_TX_LPI_CLK_PHY_CAP	BIT(13)
 #define STMMAC_FLAG_HWTSTAMP_CORRECT_LATENCY	BIT(14)

---
base-commit: e9d78fc6741ac06d438cf64e314c28e57014432a
change-id: 20261205-stmmac-keep-rxc-running-9380df0dacc6

Best regards,
-- 
Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

