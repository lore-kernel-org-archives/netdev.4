Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798170943;
	b=g3GyULSXupxz309tERIzTbk48d+FnqCBm2Ij8fb6tc3SA8ge1XnSk5RcGYHW+kUxptRA
	 ROIADSYQduUu4eRe8dAPzM0wXaxqGynaaVmD13iMAxoLfRXLoDIIXZOGFjzmxSEAjk3gb
	 JFdNm6Y0JnyIrqBMVp3lF4tBFfkKr5vIPqYUtrvTEg9YaXLrQs8sDj9QX42ZYQoZHkPBV
	 nSX/5FZAWsyuLnsQSsMsktFVVpfkjrDGJjx3+7gU/u53rjiLazsSk9iA/f83r+zlx2lBd
	 8zKAgegfVqbeArM5ADfx9AUKaX0uwh5KZKYZJmk+vF/EaAk/kfQSGMxX6UzqREFshsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798170943;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=eCV1bzasaY+Xc0aiKMUtoOjKw+YhUP6kCEpOHLTnOEM=;
	b=uZRVPy3MvpNabjWc7py0h53bA9oxqPIla2Dvbfo2ETZSy568naxMUie1nLH844IcA2zP
	 NZbnX6a1GoMyk/WS+ypBifeJX27SM+daAcqFWs2HOgvbyRkbisITLw1fdAP7GWLC854CN
	 G1oJwDCxsGPtv5y6Cw722iguXnL5XLyCCsEduNXgw6sBFMTG/eS7fKHxKAVHq5NJi6305
	 EiAXyekwP7zTfsxfyl2SAfZcFSO2pqGODmCAvBKl250L/u5hXJJ2/8CtW/22MKV5pKXtE
	 ToJase4J6d0GG+rjs9fucXp9kJ+HX7+Ebfbwu0b6VmbRzZqBLfW6PZ4B7jLERPcafow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GM9jYQLY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e9dIsHT+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59A2D606A31A
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 03:55:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59A2D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GM9jYQLY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e9dIsHT+
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP0ROQe2130206
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 03:55:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=eCV1bzasaY+
	Xc0aiKMUtoOjKw+YhUP6kCEpOHLTnOEM=; b=GM9jYQLYmoj0gwMMFBGxWncIVge
	8DYdO58bCjc6G5EbSoKi6NVM2dBJSchnzaGcZY/h8TbDqCSGVm2R9EEllORYG13f
	utN/y/iJtrPFMfIA3pUaWiutrTVsPPH3l6XP617mYTS9vM9Jy84wzp4hDMIcdDiS
	HZlZJFOEuFy6yLYu09KP8JQceAuuXkx3PWmSekX7yMEG+PFlDtHHXWCS6ZVU6LAH
	xbn8m5tTi3ZhdYwA7JXv/xGQTXqFIFsdKQ9C6pQKy0FB2IApvttYbQM6gOCd9lUY
	pD2nH1ZKBHyzxhiyBVkNBAjwYItmRPv4ZJwO1BXFFH+nujvuy57xffYNqVw==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jsbug8jby-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 03:55:42 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-139b62317d0so8824684c88.0
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 19:55:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798170941; x=1798775741; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eCV1bzasaY+Xc0aiKMUtoOjKw+YhUP6kCEpOHLTnOEM=;
        b=e9dIsHT+alsm3DI56Lq0sx2AsNuTZiH8JUB62MxptgwHukQY/xDvk6d2vjpkhyaFou
         G/KTIBSynhlZsNJtJ9hN6ss7ssqp78/s0XfjbuIKjIranPCkXvA3TjVCGiV3R2BB+GwS
         A/1PVZxAe+n64yVYffiKxgS9u4Q2UEQr+mR+riv3wz58lM14ITUJvzt7MGXqxv76ncVe
         HCYh403Gonre6oCHoq6nzGyYd6O0lPhxixg167lHKm3QZ8t6jtRaiJXBobllbIL06AHM
         4X7IAe746WaejS3NuLPsNYC/MgN6vWrmeLwFpKCcZRyF0LkdG1ikZCJLWRtH6ONi4QQf
         fKQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798170941; x=1798775741;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eCV1bzasaY+Xc0aiKMUtoOjKw+YhUP6kCEpOHLTnOEM=;
        b=1Ypl/+njxTpRbNBIlD/koEP4uKV765AXY31opEyGGHA2Ki2BT8vnWRsJctGvVg+XX4
         uZVjBDOHl66Pzufh7YVmmRVicJKIImXl9UiIP9bScr6SNfREmT07ezY6smfe9nR980qg
         GPviMbRaoliVsMpjkNx4+4RdM3dKqZA31KAqAnW+Wjq0vrUVKo3qN17xPbydb7La8+/9
         cDuSzhEWTi2r1yErLjRJl3w5Ee8Fj4YRrZ9waPexk0Ee6glm8Q1513sTaTiDR01453fr
         B7XUwzK3Pnmgxc5/p0yhIx00FkSe42z9eFwv0ci1dzMuK6TELMO+qcNxhbP6kbCOa0vx
         fvbQ==
X-Forwarded-Encrypted: i=1; AL+hErEpSREYhudl81XsApVsuBHlFKhu+SbvnIyOqz6XYANBBlwTQRrOqL1OFjWSq2tgIv1ngQb/Jtw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSHomtFRPwX6QRCLeCQCN4GmgAsfuThbHZ5XRpSP4K9OcszLm3
	pW5lxKX4HzOfwYNDJIIsvUVR2FY1/uLxQKCPPiqEDLIlt7Aj3j+aKG6HkfmzP4CSi2dzzoi4bdz
	Bl2plT4vg/yTIIx24fQcPPpLUxFS0iPNL5VJwS1mv86Umb3UYJbwpmTO0Y62Gz8JFsdY=
X-Gm-Gg: AZFdTZcC60gjGscoFAXyXjxSDe4WRGVuDVFsq9urZQW7dzrFzoRUoonAVGfmLZRQYop
	RYMf+h5AlkKLU5Qu6h7AlA73ErAJyUTOSd9hLAh+Y929yVSYHK4wg3RKoY4v3xzXbVXKznyAHD2
	ZVmiNB82C+KLd4aA3wZC4grGJUPgmK/xaZATvmq/beaY6eyYbXei/csPNAN+8mGQ+gdz8+rM4In
	iLWWoukh6IO117xQxec1rSaZftR7gGsU98WKZFeP7Dtajt6NvhPzJn6uXHrlYHxOPE6cnHyeZDD
	6EJMh15Ac9Vnn4OQwEQrSbqxYnfj9wI2CBdv4L47SsJqex4o3ASoSJfmafDb6baOMy2EER0Ktcz
	4+56FuEKDekBcdhFTr0uD8ejQX+bDZaMM4hZTgOCNJtcXbQjtDZ1RnP8agoQVJwuvwWuSv9RVRv
	bMGiNb4y6bSqcW8CJciuh+LuxvfNBKxmr3wrOm/9qmgYQ=
X-Received: by 2002:a05:701a:cbd3:10b0:1b3:a8a3:c6de with SMTP id a92af1059eb24-1c9b7413ccfmr9966879c88.5.1798170941141;
        Thu, 24 Dec 2026 19:55:41 -0800 (PST)
X-Received: by 2002:a05:701a:cbd3:10b0:1b3:a8a3:c6de with SMTP id a92af1059eb24-1c9b7413ccfmr9966857c88.5.1798170940619;
        Thu, 24 Dec 2026 19:55:40 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm54277095c88.14.2026.12.24.19.55.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 19:55:40 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>, Jakub Kicinski <kuba@kernel.org>
Cc: "David S . Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        netdev@vger.kernel.org, Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [RFC net-next 4/4] net: phy: aquantia: declare Clause 45 registers for AQR113C
Date: Fri, 25 Dec 2026 11:55:10 +0800
Message-ID: <20261225035510.1254120-5-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261225035510.1254120-1-shengchao.guo@oss.qualcomm.com>
References: <20261225035510.1254120-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-GUID: mNhIrZjBROiYNUbd7TjZD-BusK0hbWmg
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAxNSBTYWx0ZWRfX/3GenbDAamy/
 g81z97R1FrRcPznnY1o7d1nR3IXlCONm4sRnTgPvRyeaLhOZrhi4/fi5uKgh/zuPrseoG5qkqN7
 9jBjviNnAT6B7665t1gKbrw+cuEiRTPxmu2hzxIHwWrn4OPQeFNMtDkhCZPNuea93s0d/zuYQ/n
 zSCrYZjTPLqewBxIyVx2DakcoOna0pGaKPh+fdcAhPKtO1ZN7CVEJA3dMLQ8d88eIYA2O2uXka2
 9Z3CUIjBwCJKjPmaqjGN3+TmJzbE+Ih1plQAojd8mhcrVgf1nvRscyMMeV6q+d6d2pFnEGNX9nJ
 odqH+xjyvPOxeMQZmT53yjJTq4spEGVfqrZtxCXi+KT0gckYagZiWpmbHgTrW29YYL2Ppf4ZeuC
 n8SkPMYJRb67/VYg7FW8oZq9hBct9X5a3DNjRSGsDtqiMp1L7HgKhd3I0rFHp5W1zq5MBHe2q0E
 oijjmZX34KIOMTy4F4w==
X-Authority-Analysis: v=2.4 cv=Yq+a1IYX c=1 sm=1 tr=0 ts=6b2de93e cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=am-6NfWgcwCTI8AbCs8A:9 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAxNSBTYWx0ZWRfXzJyNkEMA0RMl
 JizpT+at+sLjZ5zByFZZm6lUmPVaS5KbVjQHXAYYy1aeXTbPzwlsovW/2ewtIEmNS0dQhiuA0mA
 H0wKMSMgOqf8tAgsjSgm/ehta6fv4GE=
X-Proofpoint-ORIG-GUID: mNhIrZjBROiYNUbd7TjZD-BusK0hbWmg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 clxscore=1015 priorityscore=1501 impostorscore=0
 malwarescore=0 lowpriorityscore=0 bulkscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250015

aqr113c_get_features() sets PMA/PMD and AN in mmds_present by hand so
that genphy_c45_pma_read_abilities() works when the PHY was found via
Clause 22. Set PHY_HAS_C45_REGS instead, so that the core reads the
devices in package from the PHY and also uses the Clause 45 helpers for
autonegotiation and phylink validation.

The get_features() callback stays to add TP, which the PMA read doesn't
set.

Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 drivers/net/phy/aquantia/aquantia_main.c | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/drivers/net/phy/aquantia/aquantia_main.c b/drivers/net/phy/aquantia/aquantia_main.c
index a3c57350d0d7..193b753e3165 100644
--- a/drivers/net/phy/aquantia/aquantia_main.c
+++ b/drivers/net/phy/aquantia/aquantia_main.c
@@ -1136,11 +1136,6 @@ static int aqr111_get_features(struct phy_device *phydev)
 
 static int aqr113c_get_features(struct phy_device *phydev)
 {
-	/* The PHY can be found via Clause 22, in which case MDIO_DEVS1/2
-	 * haven't been read. Set the MMDs needed to read the abilities.
-	 */
-	phydev->c45_ids.mmds_present |= MDIO_DEVS_PMAPMD | MDIO_DEVS_AN;
-
 	linkmode_set_bit(ETHTOOL_LINK_MODE_TP_BIT, phydev->supported);
 
 	return genphy_c45_pma_read_abilities(phydev);
@@ -1481,6 +1476,7 @@ static struct phy_driver aqr_driver[] = {
 {
 	PHY_ID_MATCH_MODEL(PHY_ID_AQR113C),
 	.name           = "Aquantia AQR113C",
+	.flags          = PHY_HAS_C45_REGS,
 	.probe          = aqr107_probe,
 	.get_rate_matching = aqr_gen2_get_rate_matching,
 	.config_init    = aqr_gen4_config_init,
-- 
2.43.0

