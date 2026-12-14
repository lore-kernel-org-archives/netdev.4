Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797223251;
	b=lqLllPBPLT0a+9qBGGweVGM7Ccmf/zUDAwB+44OkqnFoVpPBuvzO4Mm1HRd7Niftgnxn
	 Rgchu36G6N4tqtzQ+ZlLQbepTkJ1aGdRLhtSZLlaXbbWXD0dlS/0xNANGn9ebN3NhMYX2
	 B2TlJBnHx2BDVErOItjfH6XPZTt1wZJsbNjC7OhPzbNzA+ECJtNiPNEGxNHi+L5EuMgW3
	 bbXgo0kVvUDcQM+yLaEuW9nxw7j+UKXx/qEFKv1qT2/aUnzdQ1cpfYsvPfRGZtzqlSph3
	 za1k6RrqpSo0VwxFNb/UHeNGpRR+9jJOWNrh2nqn5SPfWGpnZQHsGJmuNWRDWkbGjjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797223251;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Reinject:X-QCInternal:
	 X-QCInternal:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HbUfbdVG+sokRZKzRsiXFPsymxzTNS3OufDuKaVAVg8=;
	b=NT89Js4LV/UmqkHZjE+UknusYi21QYr29nRPeVH73suDZVA0SaAkKsHf6uqV68xNaL9j
	 9UtwwJb66GNL36lMzwzbW74IatvOnA3jfvgl6KD6QVMEk/i+9JDx5FUPI1VgEwtwZBIqw
	 0C8gCd0k2BsAZQmRZJ71rEaFA4rGZMEuN3IyDwDNt6SO9aLVKdGPcclJ7ey2Lp4jnFYjg
	 ZKgByLRKCbSKnBTzB6PYPw6lX+b9wHRmjhfytWbFWy3I2/zNYuEfvZ/sEeRWoUlPZmYzd
	 GabeiDl9hF6wnLksppO1xAtCjVAswCGxib0beKUg/V93YGLKF6ILG5rjcKm5yRmGSjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Nl4J7qSe;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52414606A31D;
	Mon, 14 Dec 2026 04:40:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52414606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Nl4J7qSe
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE3fBXn2898588;
	Mon, 14 Dec 2026 04:40:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=HbUfbdVG+sokRZKzRsiXFPsymxzTNS3OufD
	uKaVAVg8=; b=Nl4J7qSesVQsALZlifdAc4oE/Fa3mmoqgIEt/Ov3p+DbEJg5+2S
	Z0m8qI9G1b82pqwtOfBfV/n9QTO9brtRn1r4BhvB+MmSSanku5mEALkm9WJIeqJw
	HC3McjTvQmIY9IB8PNTa1Dhg7ej4r8xFiQ43ZMyuTEHKO9EgTBwnew3nSzJD0Ww9
	sFrFjQsQw1PonCI5XJUKEnJYYSqoQxa1vYBY6eFg+T/jmH67eZxYXrv2azde4noD
	sXSHdCYqoNBWiwQkjN4TCrf9+uzGNPkPb8lgPNfI/oL0hCNHJtkXs67AQugvUq86
	4Jv/Eui0v7wupCDv7DLyvXOwpo1pDN7Ni9Q==
Received: from aptaippmta01.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com [103.229.16.4])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfqvbhj-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 04:40:34 +0000 (GMT)
Received: from pps.filterd (aptaippmta01.qualcomm.com [127.0.0.1])
	by APTAIPPMTA01.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE4eW3x240491;
	Mon, 14 Dec 2026 04:40:32 GMT
Received: from ap-kernel-sh03-lnx.qualcomm.com (smtphost-taiwan.qualcomm.com [10.249.136.33])
	by APTAIPPMTA01.qualcomm.com (PPS) with ESMTPS id 6BE4eWWp240481
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 04:40:32 +0000 (GMT)
Received: from ap-kernel-sh03-lnx.qualcomm.com (localhost [127.0.0.1])
	by ap-kernel-sh03-lnx.qualcomm.com (Postfix) with ESMTP id 4687E4054D;
	Mon, 14 Dec 2026 12:40:32 +0800 (CST)
From: Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>
To: netdev@vger.kernel.org
Cc: andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
        davem@davemloft.net, edumazet@google.com, kuba@kernel.org,
        pabeni@redhat.com, Jose.Abreu@synopsys.com,
        shengchao.guo@oss.qualcomm.com, bartosz.golaszewski@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org,
        Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>
Subject: [PATCH] net: pcs: xpcs: wait for USXGMII rate adapter reset
Date: Mon, 14 Dec 2026 12:40:29 +0800
Message-ID: <20261214044029.39567-1-zhangfei.gao@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Proofpoint-GUID: 98iVnFBZAIOVgZzKvM5pUO2BfAly03f2
X-Proofpoint-ORIG-GUID: 98iVnFBZAIOVgZzKvM5pUO2BfAly03f2
X-Authority-Analysis: v=2.4 cv=Yuya1IYX c=1 sm=1 tr=0 ts=6b1f7342 cx=c_pps
 a=nuhDOHQX5FNHPW3J6Bj6AA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8 a=H0TN49Mb7dIJbRlyj1MA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAxOCBTYWx0ZWRfX+Dv2kHgL4HvJ
 4bsQdNTHSMLriidrG8I9mxyLpLkAYyHI2DAW+M0Zefa287trcw7NGTGhJ5gOMlcMVyo/j2tsofJ
 Hs9WOUekxvWXKdiqbAKoIv+64n5O9PM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAxOCBTYWx0ZWRfX87XxvDoYkJNP
 sUSkr0n/wB2agatIh04txJ47eHBmSvQGhTCb8hl4ln2+f9Dt7hemGff7O8hMUwfN4Fhc+PGvtrP
 DneKGQBr9mhub1R25UI5m6DtU/O9cgQxgQiVX7+UP4Y3jbn4mNtjuktlsNO+0U3W+0vXxX/h/Ks
 otG7wo2XZIpw8szfVuU30HRyK4+977V4R0sgWt1m/NTyr4GU3lgGD0T9NrB0xAGmyOKkFNSKVtF
 R20d/iMjWKj489FPICveBpNMNkWtZ4oNvP4xkvFLdI15htNWaST44nR3jGu0htLYwj/f6Lg+rW5
 +KhBGGpxzrGTzCn0nZPmg81fMpGg68hnMJJ4RbwfHiUEqPKPz+Sd5g9mfmAwv8l/moPeGfwQP3O
 VPT1yymCNtOZ10QIVYQuAFlgq5jpo55LXGvguSOWEiHfGccdd0I7biHIvckuUI5PEnLZ+XxlXDy
 Hl4jiO1SXqyxCF8ZXgw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_01,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 bulkscore=0 malwarescore=0 adultscore=0
 clxscore=1011 lowpriorityscore=0 phishscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140018

xpcs_link_up_usxgmii() sets USRA_RST and returns immediately.  The DWC
XPCS databook 3.41a, section 7.6, step 18, requires software to wait for
this bit to self-clear before continuing the USXGMII link-up sequence.

Without the wait, the PHY and PCS can report a valid link while the rate
adapter data path is not ready.  This was observed with an AQR113C on
Qualcomm Nord: the link came up at 100Mbps/full duplex, but the receive
counter remained at zero and traffic failed.

Poll USRA_RST after setting it and use the existing error path for read
errors and timeouts.  Waiting for reset completion restores receive
traffic on the affected system.

Fixes: fcb26bd2b6cab ("net: phy: Add Synopsys DesignWare XPCS MDIO module")
Signed-off-by: Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>
---
 drivers/net/pcs/pcs-xpcs.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/drivers/net/pcs/pcs-xpcs.c b/drivers/net/pcs/pcs-xpcs.c
index 73c24c589dbc..88bee825e0f9 100644
--- a/drivers/net/pcs/pcs-xpcs.c
+++ b/drivers/net/pcs/pcs-xpcs.c
@@ -416,7 +416,7 @@ static int xpcs_config_aneg_c37_usxgmii(struct dw_xpcs *xpcs)
 
 static void xpcs_link_up_usxgmii(struct dw_xpcs *xpcs, int speed)
 {
-	int ret, speed_sel;
+	int ret, speed_sel, val;
 
 	switch (speed) {
 	case SPEED_10:
@@ -456,6 +456,16 @@ static void xpcs_link_up_usxgmii(struct dw_xpcs *xpcs, int speed)
 	if (ret < 0)
 		goto out;
 
+	ret = read_poll_timeout(xpcs_read_vpcs, val,
+				val < 0 || !(val & DW_USXGMII_RST),
+				1000, 100000, true, xpcs, MDIO_CTRL1);
+	if (val < 0) {
+		ret = val;
+		goto out;
+	}
+	if (ret < 0)
+		goto out;
+
 	return;
 
 out:
-- 
2.43.0

