Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260089;
	b=D54mYiveSGRoB3IGg2yZ4HHMkEX6OJw84FtQG7RbVWtjvDCxStk0XEOTgKnCN/ZCu2z9
	 7VPW9/CCGgrW8P4dEBGMq/e+IhuW6C4/f8UGh6BoTBtMGiNdJ3vkWb/axiDgI3vEYoTGP
	 8q/032V41k3XcO32Cr4GlTPGPOoCQj9JTq0dm77vzUOCqpW+3zjG/iTVgpi2JPxjcLDrF
	 BMq+cpen5ErHb84/gxYetx7+LSJu41ja0P5hE/CCY9I7YC58G9vlKVFnCbiwGkp0qkTmA
	 W6V59PEnyz+w6UI7Opy23fU8ofeioNzIoV2TpYQofKSVrB/X+nesNo6gfxeZWrIhjTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260089;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=xMpcDczKYzVAmulceJx6HoqviLUuAf+mIxItaPtmGNM=;
	b=EDXr/RyIf5qtOz0ECBQp9x/70LmZ1HX2b+Jj8xsDOsF6sTPuYVW4WYLf+GNbQgVfdidN
	 7mI2R9Gsq8o/8YvLdog1aNg6YcAhS6HIiQrR5hlPD/HzYSeQFprLmXNPcSkDtkLkXT8Hl
	 +cCy8wXhsWnShPBT+FoHwP9fh4ZtiMoveZddY59BWGGS1GCfaHFoyTH4MKyRXalVFatrf
	 vCVfJHd8kx0EySMrb+urxmWxVOXYRX7LL+IuA1ZVJxcC8Etm08jiC9JQ81kHwlKEnlMdC
	 qCnnl1T9AdEpBogTzxFplEM3++Xmfxu3yfNk37U9odohjOvVybvrK+50Xj+T90DlOeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JRr0jioq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cl4A6HQJ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA06E606A684
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 14:54:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA06E606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JRr0jioq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cl4A6HQJ
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDk89V1920301
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 14:54:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xMpcDczKYzVAmulceJx6HoqviLUuAf+mIxItaPtmGNM=; b=JRr0jioq6WDINneq
	s6ikYQtt4BJ59dI7KI9CxHx4cokA3O1TfCD/LNSCJHolIdzLEOFHv2dciGX6YXY/
	IjA4Mzeu/zHGQ3NTWI9h+CbhZZ+wvanUjVv6l3sCI1dqjsHwU5JfptCCzM7G0VLs
	LCuqCkVNEgBuy47jNCiSByfsnH5TNPvu0bD6jpewsMea+nHmpDcQ0HRHDl/ElJas
	70C7mBIvap3kgkz5PyTOTw8GP+liQr24kD+Af9NXONHsaT+wENQImDJkOsSmGcNE
	qi8A1uYPWCDSXQC/gNQjx7OLvsZ7es93wIJuuxU6XZyWNPcPMFL71mZxXF8JQv8o
	8O8exg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jje9892bx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 14:54:48 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b427e5a37dso3107409a91.2
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 06:54:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797260088; x=1797864888; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xMpcDczKYzVAmulceJx6HoqviLUuAf+mIxItaPtmGNM=;
        b=cl4A6HQJ5SPRc9eIAw9mrP83RhVj4rULd4V/rtz+Jcd0DI8Y+7D844JOHK1aN4N0PT
         iEiLbusN3AsPSRlC/vphNLG4DOJbLVLB810hHfrJb1/uSc5/oQTRtns4tL4DSG3H9G20
         dtRkP80cmoQjWuCeMdGaDpCk5K1nhKORL334LwtfK/jupa1WnD2H4D4anhmGeiv7RLnC
         AkQBSg86qexw04bKWUBmI/KltzvOknSG5HgLZg1cJIR4wNcHLVnNWv1yTXX7KzjDgTjg
         uOvWJ5Qmg28UyPxnhhjYYfOBuyLeqScTUt3CT53qLtKEPHBq9o5Dgv0WSl3tHX9SgI1Y
         iRaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260088; x=1797864888;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xMpcDczKYzVAmulceJx6HoqviLUuAf+mIxItaPtmGNM=;
        b=rICyIDR2n4vTX4nkNdwl+RHEbbXOJ6GrdoRotSoP+hN/qRej5Poe7h6VrN0tBIYtcp
         +kbvvxOJiZGgNF3uD/EDAuZy9AlxEMlF5SWJUKz6aebdn8hekNZxbtDQu0wfRsqGNeq6
         7ZYhQkNKiFLjPEJeJ44ymO3U2ohygK57iwn7BYnXSQkzGZZlNxh7FynBWNewCQ3f/wWF
         YXoRClSqBQT6hv6Y6rb2mAColkJRhT+Of9onkqEUOTl3kwS7u22upfmujEmnxsYIbvNU
         sMuSaUyPMauh+pTm0Rln/kWz7GaUSdVuuJpDjWXWC8UNEdgLGPjOtfnuuie/kHCMY31+
         f/iA==
X-Gm-Message-State: AB4q+uHwWJxx0R/nmVDuTXcllQhCFMdn+JkrAlyFkb1sFEmBI+iba3rC
	x+TRkenN8J/Mr41BkdJBjfn4Cq3ZOxyEfOWWjgGXo0CDZHs6gKIWtAQz9z5kp1/knVvpg/D/kxj
	q3bpU2AZTOSH1XG59FZQT9uU+VapgdBdRMjh+qSUCpHS29OeU6FUEcPMx414=
X-Gm-Gg: AZFdTZfqpPIOF2/B4ewbaGDqFn+nnuqDUrZfVQpsC4e2/CbCdVRAPRV02jYkCFwyLD4
	Zh33Il0KstrsKk3DvWzhUFA5Wn+PYBDfmVdp/G7QXSvCkKiDxxPI0tiblKGQM5hoyeJu2+DwThx
	Cpfk0GOYM42LgLd176XEOsqxQVPyI+o3M+p1/ynuql7F56iC5YNK06lP7aDhpQMWsoAi9srvAMM
	EJ74aUe97/PpWZfEushXTHaR5RrgCKKq5UNUpACKxvlaLaUvk86Lrha/NZKkQQfPKuTpzjkZSjC
	VQQ1tsnS9PCJgk7oQzsJ6uqZpGCZvMcqYQUZBiRgz3xP0iLl6M3087kCdnVxE0KR31/0ry05Nt1
	08hgLFhbjEkLiMc+znkSMppOmVSIU56FZYi8CRIlfHDWsKpsX83Fnir276JJBeQlkEZfBYNgd5X
	wlHDU=
X-Received: by 2002:a17:90b:33d2:b0:3a8:495b:d64b with SMTP id 98e67ed59e1d1-3b8e9d2c240mr4574319a91.4.1797260087513;
        Mon, 14 Dec 2026 06:54:47 -0800 (PST)
X-Received: by 2002:a17:90b:33d2:b0:3a8:495b:d64b with SMTP id 98e67ed59e1d1-3b8e9d2c240mr4574271a91.4.1797260086968;
        Mon, 14 Dec 2026 06:54:46 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b57f84bsm320236a91.11.2026.12.14.06.54.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:54:46 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 20:23:17 +0530
Subject: [PATCH net-next v5 10/10] net: stmmac: qcom-ethqos: add QCS615
 EMAC support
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
Message-Id: <20261214-shikra_ethernet-v5-10-ea0221089a80@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797259997; l=2581;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=AmQJ8x/iBSbu4fy4rRLJyhI7ZvUK+JhoXfTMdxM0OF0=;
 b=RziZucnilnl7mZfaiLIafu0fSJmsHyaPnQ+Zs4afIxJV7hVoE7dxhCp+VUa304wOrqN+5pVZX
 7uxEUKFyF1JDD9lSYSrJUWRiGyhi09zVs19qpV/D6KWIVr5v6gzimdw
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Authority-Analysis: v=2.4 cv=b9gncdGx c=1 sm=1 tr=0 ts=6b200338 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=xWMM28fyptsBQFLFCwEA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: EYSqXLUXOviIoxvZkZqQ6cGDyvOYStr7
X-Proofpoint-ORIG-GUID: EYSqXLUXOviIoxvZkZqQ6cGDyvOYStr7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX7TodLTA3QB2E
 78ITaDZa4+1mzRl4G8cHEEj/n1Q5kVEcuUFZ0y/RgyCExlMK1L6pgy+h1mjwSKIlxDKORraAqR/
 U/bPVkvzlbQJTh0STyHAjgWGv9YQZ/DO1U+k1yJ9nfemkkzaeFg0xJb/r8WoYBf3Cbtiig3dHOF
 yjTw2ZaDyjDMDDGfMM+5YLBsfi/peGJbB3EdvjIevMlni7L4aDUxy9uDjV1TswLikZxV+mgpq6T
 ixAdJT4YD2773BKKKiCZCuuduX+Wy7m2VpSx8bY7l+XDruUf84gsWiwF6gSBBYXfQVpfTRupjUK
 9ugbNoRQKzmCLn1g/jX7VbvFJLUwjAS8x3Xm2OiicvjwNxWXI5nr7QymwPOyoQiQy8afffoisF+
 Q0BYwCc+CT8uPfHE1hzIaWgtiRGLmRbjeITgEiTEr+kCC3edUs6zJBkHtTllyVTZXIL0hUG+Grz
 ba8kEt6mYgyUEF9dyGg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfXxUIxNZSwn3SP
 HXm2W79jHLiQZpzXN6FKZA5i4fj+jR6bnCvbTw7CExh+oTCRBVzgthYa3efIQHTFU9Etzp2ncjF
 xvHTDtoiiYK1pR39AsMyw5jMjD1Iz4E=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 bulkscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140059

QCS615 (Talos) uses an ETHQOS controller which is extremely similar to
the QCS404 version, but unlike QCS404 its RGMII clock source supports
the 25 MHz and 2.5 MHz rates used at 100M and 10M with PHY-managed
delays.

Add a dedicated qcom,qcs615-ethqos match and descriptor and enable
phy_managed_delays so rgmii-id uses the DLL-bypass configuration. The
descriptor supports RGMII_ID and does not use the QCS404 POR table.
Other RGMII modes produce the shared probe warning; their initialisation
is not implemented by this descriptor.

The bypass sequence has been tested on three QCS615 board designs,
two with a Micrel KSZ9031 PHY and one with a TI DP83867 PHY. The
existing compatible binding and qcom,qcs404-ethqos fallback remain
unchanged.

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
v5: clarify the dedicated descriptor's RGMII_ID support and POR
omission. Other RGMII modes are covered by the shared probe warning.

v4: this is a new commit which ensures that the phy managed delays only
affect actually tested hardware (Shikra and QCS615).
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
index 0201ba2e3158..d6dd0d510f09 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
@@ -251,6 +251,13 @@ static const struct ethqos_emac_driver_data emac_v2_3_0_data = {
 	.setup = ethqos_hlos_setup,
 };
 
+static const struct ethqos_emac_driver_data qcs615_data = {
+	.rgmii_config_loopback_en = true,
+	.phy_managed_delays = true,
+	.has_emac_ge_3 = false,
+	.setup = ethqos_hlos_setup,
+};
+
 static const struct ethqos_emac_por emac_v2_1_0_por[] = {
 	{ .offset = RGMII_IO_MACRO_CONFIG,	.value = 0x40C01343 },
 	{ .offset = SDCC_HC_REG_DLL_CONFIG,	.value = 0x2004642C },
@@ -1124,6 +1131,7 @@ static int qcom_ethqos_probe(struct platform_device *pdev)
 
 static const struct of_device_id qcom_ethqos_match[] = {
 	{ .compatible = "qcom,qcs404-ethqos", .data = &emac_v2_3_0_data},
+	{ .compatible = "qcom,qcs615-ethqos", .data = &qcs615_data},
 	{ .compatible = "qcom,sa8255p-ethqos", .data = &emac_v4_0_0_scmi_data},
 	{ .compatible = "qcom,sa8775p-ethqos", .data = &emac_v4_0_0_data},
 	{ .compatible = "qcom,sc8280xp-ethqos", .data = &emac_v3_0_0_data},

-- 
2.34.1

