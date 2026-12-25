Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798165966;
	b=n+VNLkXCU8DFvVV/0audfWSd2T8cw4/Mghh3zd2gxtoFfGzkd573r4PaTPTmGy1NeX9A
	 f2tCeO9vBWpM92Aj1S6ycjGXPOV2un7ASDfCHnlALrMi97qcItOdy07vcgO/AcE1C2x/b
	 hUy3P/elito6Iyl1U5PlIp5ZB5Y8wYc9aUvPs1j92/roWZ1AHWsuWDxbp+FJSSMHbc5Tb
	 qm2gu1V3ZdFz6saac/+hP25SPsKsYIsL+jOIZmAd2cdlUCWv3KUC841KRYzZE2gsLVdwb
	 5RzaFe3ssnf1y+qhZsefbp302ev3jFPOa9+unlsERpleSvik9gydJABhKQTepeOIMpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798165966;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6BJPrg0P+3igMIN8i9ui+R/t7X0a9tUrCib2R8n5T58=;
	b=obwsrU4AWl/RQRUxzJ35s3SY/e0grzp7JED1IAi0c/NSB8QcMwmiB14SvN/uEGySqJwS
	 l5zVBFkHDSTMNpbxyBuhpRCe4UvPYBJYzIf5V2WfSfjkglz3xX5jrfiJEKA9Ic24pt+NA
	 T4yp9Awx/m1DHFYXPobprdRVC4VLw3Gr/MNcXzLepSMUOitLFbj2Lizy6SsslwuJXAFJe
	 fZ/HBRAPI9FCQek8lGT8Ki4E+KEYU4f6y0cJeYdP4YnyM6HahSMnfMRbo53F3KuUJvVKu
	 9BemRUTeT4rZMo6Zce8xrFftaDzW7/rpuCrNafMIKRW2WE+TdX5623ZWW5D/FZzXpJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JA77ryDW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cBxhBtsQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 780A6606A320
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 02:32:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 780A6606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JA77ryDW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cBxhBtsQ
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP0RTD02736969
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 02:32:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=6BJPrg0P+3igMIN8i9ui+R/t7X0a9tUrCib
	2R8n5T58=; b=JA77ryDWHTaxRZM6SvOXyxnCxp+Nk4nEYDr/mLmFvbecUDsxKlV
	djnvad9BXUAgbGi3xfFO5RAbdfiv+lKBJIagVTZd4pUHP4A2t+pZsHpWYl41rVhy
	L/szM3JHa/pJXQxGN2gtx1sBKjlu8wmIT8OzfYCwdJr9fJd0VfudSPwe37CKIup/
	jO+2Fqq5JNodQoQBkVQXL22gHgnCZb7fkPmbHrx6pPnZftNRTFyEXH8Um9cev3gE
	bkUMIO5tP1a14fXqwwLRa0L6lsgIUPF8OEu0fmnkK62FeF5PReXohRL86Y26Xukq
	UWzinIUVkPsXMJsDnJEgGROe7x+LEksxhxA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js26wa06s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 02:32:44 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38aad61c18cso11048907eec.0
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 18:32:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798165963; x=1798770763; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6BJPrg0P+3igMIN8i9ui+R/t7X0a9tUrCib2R8n5T58=;
        b=cBxhBtsQap09jJW2getPoJyyuxvvQSdShqmemKBE67uvldvLSTqpdyrvNo5iPgXoVa
         BoVE5EjKRva8uqVsCdhYtRLGwAXwfVyk6/5gVCxZq0jXrtkXe+jUx+u1EwNyHZ2pbk0/
         BXItyV1VUMBXRI6alXeoTLSmS4lkJFRoWONqjEBJhlIR59PPp2Wc6e05agcQrT1o/5Yb
         F5YmMnthgrP1PQPju9mD3gnk0CzIrOSPBKbEWFxUS3pYHRgAaDI19Fkgr2sIAwSIKORO
         +5Tgo+k+gY3RGlWL6azitMHzwoISiBh1/oc7rOItMuE8bpi9QvePhG9VrucucYSwR5uY
         WElw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798165963; x=1798770763;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6BJPrg0P+3igMIN8i9ui+R/t7X0a9tUrCib2R8n5T58=;
        b=j17ADve6dYma3MDWdAu6yDy9sIIa4L5dF0SXeZ01rgi7IAy3G9433OejGb81LmV/w0
         hZdVRZcQ5MadgqYszz56/4y37ixxUogaZecyAnXQ7WGFVfPZarEOlVjYmmh/3XVmxVsl
         Ogj5agiqOwlZmktJvIj6HVyFLe/kIGLgY0SPetiJoyDC3tJu/lVi3P0e7M+ZoB//LVxs
         e1Vm4RLqiUq3qPWlDXlIQhmg7ZjHp/ngTHSaZ8zoyLPbkDZcCdPyjRKLVAvT23V6V8Xq
         KZuc7GAltsUFzM0qOlQZATzorogY1IVJRRN0Z40tn7paar8CtD9eBphj+yKUDIXSutZQ
         OUUw==
X-Forwarded-Encrypted: i=1; AL+hErGB9J6J2pW4C/rd+8yeqzchaXJs+9EtfizplNvwAZkMFLeNAW+JB4NrFyN8kfKvXWkmZynsElw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvOiA4br5MRIdpmWhsgrulXbVj4fQr6tn/RTOUzdSMxR7K54o1
	PhQzYhe8uxdH1swilxo5c/PNi4JYULI0Ksf7Cm0JPyaZJKGJPfGN+FxuAcpw3khJxrMCPa5sNQG
	57YTbhYqJR/mQewbMKcOlIA/GtIfeCLKtNsqINwn5JU99SdNdhA0Yw++JK9o=
X-Gm-Gg: AZFdTZeVMjM43C7ocxVZHucW+aEiedpOSCtZP4sWmr9ZDdczym76xsUquwZPUJAS72E
	LcdxkfeSAgJ+iLfwRDQLghHDpVEcXirG2wISlaKMl3B1DKo38aylj9rJ+Y+qwZ6fLqZRs/ce/d9
	PIGaNouDkRmxeKsdKtGWy/qxRFSXUsFFGHu5ofY8ESgIvH+5tOq+wNTJCM1dgTtif2ZIgdF+FNV
	u9FX8CtVTo3L1yk7zAjE2JJ8VeW7zFeRPJ3hw+H5FdnMPjbbOjZ+oY/mI9I4St2dJ/A8vYFw5BI
	UXuiFKGorp82Ev+6V8W25eU4mXAVt2nbbsSiLS+4+atSmaFNgYgR5WHTMLNaW6YR7Mff7+kSb1X
	VqglxbKl6IGFiRt+V2oTV00ToiWvjQUfBCb/+32ObJedOF42aXoZYZRh5AembHz6TifQcxtd1pp
	ztwEuUW4BkfZV3hd6ZAbZpKtV5D/5L6t37XCH0L5RtFwU=
X-Received: by 2002:a05:7300:3241:b0:387:464a:9778 with SMTP id 5a478bee46e88-38b2790ab45mr16145204eec.13.1798165963317;
        Thu, 24 Dec 2026 18:32:43 -0800 (PST)
X-Received: by 2002:a05:7300:3241:b0:387:464a:9778 with SMTP id 5a478bee46e88-38b2790ab45mr16145153eec.13.1798165962582;
        Thu, 24 Dec 2026 18:32:42 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm59918240c88.8.2026.12.24.18.32.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 18:32:42 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Jakub Kicinski <kuba@kernel.org>
Cc: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        "David S . Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>, netdev@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH net v2] net: phy: aquantia: read AQR113C abilities from the PMA
Date: Fri, 25 Dec 2026 10:32:30 +0800
Message-ID: <20261225023230.1236116-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: BI01207wBJ6Jyh1vld2ElrTKPR3Hj9QW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAwOSBTYWx0ZWRfX2CUbNgScgJ0S
 X1Kvupu9rqDhp1v8p5/vS8fadJaPxHpdq7MRqGXYlEJ5m1lUlqryDJASdNT34dBUVF+JKH3TqqA
 w7w6z+LJL51Q0fw4v7muBBIahUHTj0k=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAwOSBTYWx0ZWRfX2O6Gc+r/23kv
 fHce32xkEyqzPi/Q9dEWWo8krA+ce8NYBLwcC2K0yrBZh2YMe9Kzz1D9FuJd+8wx3xgEmrZm/Ag
 xy2RGR8nD3UvekrePhn5ygq1c0YUCcafdXLhZrpjj99On1H3TSKcbm3fIL1TDbTg11qLMC13AdU
 MntWNnM988NiIf7k5pMVe4S5Nr7q9e9lN2PS1wShFfRSYlhn4BYQki+IrzJbqgRzieeqjPNUm7T
 DyJORt20w1xMSextOZoJIaearD3jwrKoWYFcCt93QQdGEEooofKsNS7vakcEpwoi6eK6PORLTgK
 nUjgZn61oIcW3Edk7Qy2G0N2R2K5aK7hTVBmLYioQf4Pdsy3apHA7aWi51Nlb2Inl7//lnv4aDO
 D/srW9A4FY/gbSheqqDap7R0oyRpQV/a66/6MovScaI8dvZC/lpz86YSA+OSC0uXE3p5wgoJh0T
 6ZthxsZaxv+bsh7ZKyA==
X-Authority-Analysis: v=2.4 cv=He6B3SE8 c=1 sm=1 tr=0 ts=6b2dd5cc cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=hgzmBza8Oh7QtKqmOmcA:9 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-GUID: BI01207wBJ6Jyh1vld2ElrTKPR3Hj9QW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 impostorscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250009

Commit 184ee52965c3 ("net: phy: aquantia: add get_features() for
AQR113C") gave AQR113C a fixed list of link modes, saying that the PHY
misreports its speeds in the PMA extended abilities registers. It
doesn't. The PHY in question was described in DT without
"ethernet-phy-ieee802.3-c45", so it was created as a Clause 22 PHY and
phy_probe() read its abilities from BMSR/ESTATUS, which only show 100M.
Read through the PMA, the AQR113C on Qualcomm Nord RRD reports
1.11 = 0x41fc and 1.21 = 0x0003, i.e. 10M, 100M, 1G, 2.5G, 5G and
10G.

The fixed list also includes 1000baseT_Half, which
genphy_c45_pma_read_abilities() doesn't set for any Clause 45 PHY, and
which aqr_config_aneg() would advertise through 7.C400 bit 14 behind a
MAC that supports half duplex.

Read the abilities with genphy_c45_pma_read_abilities() instead, which
also reads the EEE abilities. Set the PMA/PMD and AN MMDs in
mmds_present so that this works when the PHY was found via Clause 22,
where MDIO_DEVS1/2 aren't read; otherwise Autoneg isn't reported and
phy_probe() disables autonegotiation. Keep TP, which the fixed list
provided and the PMA read doesn't set.

Fixes: 184ee52965c3 ("net: phy: aquantia: add get_features() for AQR113C")
Suggested-by: Andrew Lunn <andrew@lunn.ch>
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
Changes in v2:
- Add tag of Suggested-by Andrew.
- Correct the 1.11 value to 0x41fc and add 10M to the speeds it
  reports.
- Describe 1000baseT_Half in the fixed list as a mismatch with the
  PMA read and with what aqr_config_aneg() advertises.

 drivers/net/phy/aquantia/aquantia_main.c | 16 +++++-----------
 1 file changed, 5 insertions(+), 11 deletions(-)

diff --git a/drivers/net/phy/aquantia/aquantia_main.c b/drivers/net/phy/aquantia/aquantia_main.c
index 312bae4927a8..a3c57350d0d7 100644
--- a/drivers/net/phy/aquantia/aquantia_main.c
+++ b/drivers/net/phy/aquantia/aquantia_main.c
@@ -1136,20 +1136,14 @@ static int aqr111_get_features(struct phy_device *phydev)
 
 static int aqr113c_get_features(struct phy_device *phydev)
 {
-	/* AQR113C does not correctly report 10G in PMA extended abilities.
-	 * Build on aqr111_get_features() for 5G/2.5G and add 10G explicitly.
+	/* The PHY can be found via Clause 22, in which case MDIO_DEVS1/2
+	 * haven't been read. Set the MMDs needed to read the abilities.
 	 */
-	int ret;
+	phydev->c45_ids.mmds_present |= MDIO_DEVS_PMAPMD | MDIO_DEVS_AN;
 
-	ret = aqr111_get_features(phydev);
-	if (ret)
-		return ret;
+	linkmode_set_bit(ETHTOOL_LINK_MODE_TP_BIT, phydev->supported);
 
-	linkmode_set_bit(ETHTOOL_LINK_MODE_10000baseT_Full_BIT,
-			 phydev->supported);
-
-	genphy_c45_read_eee_abilities(phydev);
-	return 0;
+	return genphy_c45_pma_read_abilities(phydev);
 }
 
 static int aqr_gen4_config_init(struct phy_device *phydev)
-- 
2.43.0

