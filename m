Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839373;
	b=ulo9jXhm7J0gpsnn18uxsIH89cVI32+1uIUTkg79A0ToXC1I9r+IhcFBAb8dbNeHNeVX
	 d7AeLbH1LjYyIvvOQelMfcQSFGKdV9hb59w5+yohwuhauPysBk8uiNEfx5g/pUomj/2BO
	 2iVliY1ggKpfJlI3iWxZ0BINK335MG37LIIIYaZp2O4ADMU+v0lIv/5LUIqpdBdw+Y72M
	 ySTCWm5Hq8zEZSJnAYPcYR51SEMlvxuTXO0OAs4C0MqnaEmbmSl2yBiig8Oonsqnn7tQT
	 B5UXyxj9tcfdQ3rFmIoMLqRH0VpZ1b2sUhO8b4QfYw9hx5EDhHCjI2hFGnmvo92L2nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839373;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=lAf997VfxpA1mn/RTGmhoKSY5gwnaTCk9+IKps2k0vs=;
	b=Pp1Q5n1TsDRFzRq0uGV8Rei63+wtbzboyRQa0hS/Zjy2ecN1YhbvOJuuYkQ5EyFSrCcL
	 gbQhZMbxQOq6BsHfKTvRvXvQUGBqClHQ12sao5Dx+Veedk4ihD8S8g6cC30G2xbFFvye/
	 TdxzgCNH9Za50u9Ghr7RBTbWhsWOEcIclt97Y3/RfaHCGMEK0p9ypFo1GYoPe4Re5xQjq
	 j1Zb6dfXVg/773YQnbWL+mQJpxLkCZdw8vDu6oGwTkYdNVpmo5UDqLQg1z9IRo9GSIE8p
	 qBbkcfbR2s/t4aUybA6PHZJaak0qUC2FDtkfYGTIx/sIiMHTetHYjc8K/NUJkfvQqwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OhIlsVzI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="UXkG/2ma";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4157606A334
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 07:49:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4157606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OhIlsVzI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UXkG/2ma
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL6fe0f2634500
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 07:49:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lAf997VfxpA1mn/RTGmhoKSY5gwnaTCk9+IKps2k0vs=; b=OhIlsVzI7B7dp3Df
	IKptUO83yWlGxhoqZaOJkDBnCQYwN5z7qfDkU+ilgO2jTf/K6i8C+tQ6+sCWdCnf
	inFXFQQdTYB/8mENoFYbY4Jwuua1FFxIN2SCEk+ucibnWOOzSVdOPpRLJYD8OZ9v
	qvhnBBA8cog9+28erh55BhJ/fZyG6QqSJ+uNOpOg1ZkiqGmZm+En4qzxeHYvLzYL
	N3/MMrkPxndmuTiCcAiwJlZcy1SbQgpwdsCFkir2TmxXUc/YQORFKPs7800u1wZD
	auWzJHn8qvT76SdOpFZcBKMxo4xNK2Di/IlBEQWsFsyiu3Kfa6kSkQLLolsRtpfy
	aVjWXA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy2qr7j7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 07:49:31 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b99151950fso3794784a91.2
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 23:49:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797839370; x=1798444170; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lAf997VfxpA1mn/RTGmhoKSY5gwnaTCk9+IKps2k0vs=;
        b=UXkG/2mao4r1DzAbJm+plpkq4kMkozOLtcMP3AZJ3DJKiSaHrIoGltFKJrqIgNsKWZ
         /ynj3/sVqr5sv1tTEiXL4ho9XybpsHNG4MPsnHwqrtsKmYNll73+/2xIIABfUXxcau82
         lbYO7OrkiJKeJyqtQkkX4FGJr48KAwCVKdhhfLeP4qzXRTZ7S3pcS92267nI6cpNMrD7
         b5Qu17Qm88zxWKaMxod+HG0/6XBHBAPIWbZ4cLFEBZCnXDW1ui7vymcIKDvMJLcQv3C8
         7YCW4zlvdn2Ek2jJPmMMtc6a040MgNlDcHpIsG2mM2boR0BpSFqCY56UAAKnja7gw11s
         3yHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839370; x=1798444170;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lAf997VfxpA1mn/RTGmhoKSY5gwnaTCk9+IKps2k0vs=;
        b=cK2W18QITraDNkm4UzRl8qh/U3Oap1so+y5d7o1SYZVqAH+nd0yyVfo1fKPsNoKV+N
         FKOFAOWChwLMxALt3PTtxlISU8exIwC52YI/D0H2qta1kNIWGGvsFQIlcGSW24YsICLE
         R/JNusw1TkXYVAQN/TFbMKuDt+IyAcsSl+TzmYuhUP5tGZ4iSL/WWycinsh0zNkMBLl9
         zPwHU973u9X5DTOvJN7BvOyCTflAIuDVSNgKWRM3PUK0zjVbxxNmTPlkVjNMoRoMOh1L
         TLPDkzwGk+bNJIUl+QH1CXJbeltrfV9//K8LOdW0Cj95gh2vFvC1Kva8GZa/zqzBUDGq
         6SCw==
X-Gm-Message-State: AB4q+uE27SuxwsYDPP0Ey8IMV3T3BSSjig8nOm3AThnFntkSS58LLxxH
	IS7Okbl3mMrlWNa9yug21sV+rxImgBg4dZLCxJYzEGidue1qau45GZH8Y4d7yjiGQZLv5dTY1PX
	lclRFnSG/xpYSct9VXw4dLvY5a5RnnVa62pwNa7h0Z4p1gZvxFKHJLb+WLP8=
X-Gm-Gg: AZFdTZd6P2wcf2KUJMYpGg9IEYfZSEpb3MSRV0p93x1MRkU7DdxqwgjWHeqfNPcUt92
	P9X8f+mfrBP109kCBTcAOrEBA3Faeh6MMsj54sNmzVcpERvrmLmLPW0DdjMQS9/hmrBDu+2WAhm
	XzRxOrtlJgW4QQUndHyQRbiaYKDKjPxmifHKo6POBnZX+kSRXsfhaItpCx/a4352HyKbzcV2HU3
	GkFWpQe0osnRPXjxlzDAfHzdLCOjmWSpjYEry/OE/Y1A8W5/mUlw12+7QuldEJI9DZ9c1B2iKFW
	BMudlk4bHNgSEw46JWX19pXO6Je983Yxf5/0EPmL7PaKS5zsUddtJz+rjQ2l03ITKSi55TmHdDP
	a4bqQxGq6Z7Z/+enSs42WT9KgjObVtJkFp+xdaAnC/+VLlG2mFMZTeRqtAulCzpMEUQYpkk0MCy
	svnD2lmUyBETrpqko1
X-Received: by 2002:a17:90b:1c03:b0:3b7:e592:9817 with SMTP id 98e67ed59e1d1-3b9b3afa156mr4626946a91.34.1797839370416;
        Sun, 20 Dec 2026 23:49:30 -0800 (PST)
X-Received: by 2002:a17:90b:1c03:b0:3b7:e592:9817 with SMTP id 98e67ed59e1d1-3b9b3afa156mr4626923a91.34.1797839369927;
        Sun, 20 Dec 2026 23:49:29 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f712e37061sm25892895ad.16.2026.12.20.23.49.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:49:29 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 15:49:08 +0800
Subject: [PATCH 2/2] net: stmmac: dwmac-qcom-ethqos: enable FuSa uevent
 reporting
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
Message-Id: <20261221-stmmac_report_fusa_via_uevent_ethtool_reset-v1-2-bdf8ec3767a5@oss.qualcomm.com>
References: <20261221-stmmac_report_fusa_via_uevent_ethtool_reset-v1-0-bdf8ec3767a5@oss.qualcomm.com>
In-Reply-To: <20261221-stmmac_report_fusa_via_uevent_ethtool_reset-v1-0-bdf8ec3767a5@oss.qualcomm.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797839356; l=1138;
 i=hongmei.xu@oss.qualcomm.com; s=20260917; h=from:subject:message-id;
 bh=cQyjDHnkZQOnSBQym0wf0go2P0+ZQCaT2RHh/bi3jdA=;
 b=LSS1D6iLQgQjNy5TaUffXaW0rJGCg1W6YVTQQvl+0YT3AATvUNhMaUUQQt5DT/wHGuUV6iu0P
 /Qw61O9pNvTDqS70DuoAUiLmA4VHY6+/a42XGJS1SBBojEYjQlUANyf
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=8J3IzbyuOOHSwLvktng8AEQIdStEQDAGNCSOlkASmk4=
X-Proofpoint-GUID: m2Or5awp8rkEFhVKzBDV44OMja3vwizt
X-Proofpoint-ORIG-GUID: m2Or5awp8rkEFhVKzBDV44OMja3vwizt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyMSBTYWx0ZWRfXw6+tgdEEu6zY
 bvpQqvUOreWL4WQCL8t8BQbE/zT4JLYD99YG9bSpCDJ5zn4+MOg1Us4mfze5su7dlCI7S5v0L5P
 FjhdYrnEwWR8cqYQFRn4rVehrfcEIu0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyMSBTYWx0ZWRfX4V2dq4btlUKn
 et9/zzvsgR1h7q5I5bR8gC0PbKETpT+O4GXEU/RTbbFtEnYBPh0wRaMezeZ/RpR57thScanVViU
 HFzi/t3f628mfh5PkXJgxLOL6t19XY5R6fYjlouy7yUUz9+0bssifAif8tASYf4WduTwL/M6bFT
 6yQ8Z09SS1XHRYul9wFgNy2vRrGCvOibmgFdrdLoECi9ajG/3s3F7orYfjg1H6xCFi7XUg1y/Ll
 VcaqQKmcIJKCOycA6M8Pc15TmEk7v/w6VMRLRAz3TmASTwLvZrFQcVHgIZcHIsOf0XusLG94W0t
 GAIujlq0eStgf4J+7go6WFHQ5snfoCCq+q+babAJOG1BCTkvW3TJkS7F6Z/7oJLGpygN+rmuZ1l
 64bY2kKndJyLKmG3Sm9t0AdjKDpZmIBHlF6O8rucfHEgJbrlM+3KPOeRx16YZXNjCvL8lRAGaS5
 M8sLwTDXpiCHvW5PUgQ==
X-Authority-Analysis: v=2.4 cv=GqLXaU1C c=1 sm=1 tr=0 ts=6b28da0b cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=IeZn-EEC65Et7LrU5-sA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 clxscore=1015
 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210021

Set STMMAC_FLAG_HAS_ERROR_UEVENT in qcom_ethqos_probe() when a safety
IRQ is present, enabling the FuSa error detection and uevent reporting
infrastructure.

DMA-level and RX threshold uevent paths are not supported on
GMAC4-based platforms.

Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
index d24509a4b4d7..061991e9cf73 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
@@ -951,6 +951,8 @@ static int qcom_ethqos_probe(struct platform_device *pdev)
 		plat_dat->serdes_powerup = qcom_ethqos_serdes_powerup;
 		plat_dat->serdes_powerdown  = qcom_ethqos_serdes_powerdown;
 	}
+	if (stmmac_res.sfty_irq > 0)
+		plat_dat->flags |= STMMAC_FLAG_HAS_ERROR_UEVENT;
 
 	/* Enable TSO on queue0 and enable TBS on rest of the queues */
 	for (i = 1; i < plat_dat->tx_queues_to_use; i++)

-- 
2.34.1

