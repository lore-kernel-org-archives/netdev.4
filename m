Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620547;
	b=XnFsMM2AVVTOfFudyQA3debiLNtTGn2HxKzy3S4FcelFBye3iFnjcSgweTUJ2WdqaEwN
	 Huy8apvZ81RsDAEEZHrPuUFfB3/Z9hiBC2mWd7Xi9k5yNbFSFCh/paqATcIzUO7cDl923
	 1HN9mHDlKQhre4BPDzT4VyT593nMHzQRyxqQz09+s817NMBZwoJQRaaKVsLUvl2uq8Ijb
	 fmCl+XeBoxbwX44m2G5GoF6zNiZoOLEeo8wWT3IEWUjEpFp0rRPbHyFRqYb2mRO7/TLq+
	 8PWRC4cjVT1EmPo260j4gMUyBm8d3kpIni+G2FGJeHrF2U+q8IxlhUmbaQNuQozHfGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620547;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9YlJYeqjZheqlKGphDYMmGTOl9MA/9wrtH+4F0i0yA0=;
	b=01BmuDUSe6joy/oo9U5KuSNbKq4Bk3JZoAGfFMtyucX50EfmAEj1QUJE0Ij5bGwECw0e
	 q3unFjF9Pvab+3xGiOfRDYGzdi5GB0as12oM9odcmOmNAutQFH49r3OSahkhZl673/lIP
	 RD9lHY3/jZLiKpIkeZ1ejGtbDiDfcmsuW9ed9pMvOGSQBFCv30u+YTDC4+V1j/Ukfbj4n
	 E755rBhLKr7EAAMbjF79NVR3BFE6nQ3dEYMIDa1uWe96teWP6YgnruE/044nTCcKVwHLA
	 UzR9xJ8KhtKg73eFmZNJmtY4lZYI4ZdvLJkRvtUYUuiwYHwE7Pp+8kmCUEStGxoz37w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M9bmGMHW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KFVNDw4V;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCC8A606A335
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 08:49:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCC8A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M9bmGMHW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KFVNDw4V
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6aD362475548
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 08:49:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=9YlJYeqjZheqlKGphDYMmGTOl9MA/9wrtH+
	4F0i0yA0=; b=M9bmGMHW/sH3zng1QfE/bGktZvJ2p2cYlkPCvojIMezN+XYEOYv
	VZ9ic+wTIx/dUALzg6DiaYyiY3IXkzrV9bgkrjn+dwlGvdSnPAffNWKE0kfmYDky
	q9Vsg99KN0uOn4Afwew9mF4J96FMyTMXeIrlipjkiCoaMc4js7qssqImhkC2OfEh
	opAcdqVt1D9Loo431iCfecgdQARWZtv3iBMYC5ND40HlMnVD9VdbjHIptuplEEVm
	wE8PqTVqGjwG+r1tEmwQ/gqSZfRwjt4WCKKH6sjjO4aVoBGuDPO5qzAuFWZMaw8b
	6qp8AhaaP2TrQBD8QhDgsm8S+WTlM/HHh1Q==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjne23p7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 08:49:05 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bbcb19c339so6600181a91.0
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 00:49:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798620545; x=1799225345; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9YlJYeqjZheqlKGphDYMmGTOl9MA/9wrtH+4F0i0yA0=;
        b=KFVNDw4Vb/b06u+KhPyo/EvzmRqmx20xwtUFJLo9P70/qgRO0aFTHUYLcqwYcBz/dU
         0LFPbpP1OViU2fmVUoHNQ8qIWSKtKlJ6BD51ZqjA8q3oMRCZDzVVUHoq8tQ+ahkp59jO
         q3y++nHhLjBF693o0iPrHBh6WfEttbGvgFA4Mf6AykCSp0huuDOOd8pmLjd6zO0oy4BU
         Na1Pxfnf6eHFslLgSoc8XczfP/QQVCN25FXMVztiWKhBtmGW53hM1rI0qMY9ba5mhOaz
         inuRZBVTvt7CcEiL8MA1KnhAsMWXYlYMg9QCGUX2vXz7Dg/udm42LI2Rnb3wGbPBcEAh
         gnpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798620545; x=1799225345;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9YlJYeqjZheqlKGphDYMmGTOl9MA/9wrtH+4F0i0yA0=;
        b=vPu3GofODRGBJ6zwI4DAIh/Lsq1dgu6MI5SGK8mm7SOpDo3s/SUTI6Z7/yCUvTffRM
         exnT6SCQ1psX5cfa2DoMDnzgtBva56DRjnjVme/r0czj4FxrsZLrXJNkQzfKZrKp24iF
         qZTuirG+CR8tFMOB2Td9P3E0H9/XmTx6J4iX7hQt17KcV5vH5+Srlm09fh1BoDOXBXzt
         rAUY0jfDGaCINWUq2MXSBc17WzaOGUVqVebEiIKvEqsU6bjqw1Ga3iji1un0m89Z513z
         oli84/mqIX7RcpzPrVwbGZRLNcjquC/d2cg4gFkotM2Iq7ZP7+qscblqHMe0q6JoKx6c
         i6pQ==
X-Forwarded-Encrypted: i=1; AL+hErGsvpKJCHrygTaPXwnW2b8y/wZIeShyHg08fAqvKN4imsXsbp2rFGM9SvwxeGAOS+F81VJtJiU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHhktJuH6k8UiYggx4GQyD10tJsehDFrez4jYazoi2ArhWeLSg2
	vGY18K2cIWci5kXzHhi0sTp+tv1EzEJ+aM21eYr58l3QPMVtXXei6WzcACShI0FA8SRfohEYmaW
	1F9WX//LrsbHXCbc6gHig5mjfm7Q4M/fdnH0bDmwULutLJCausNWocFNsnAIlfuLHfcrJlw==
X-Gm-Gg: AZFdTZcvpzR9GjlI7+L+F7GlWSTIZu/Y47ruyK1eVyNxg9EldUmRimrccKWvT4yjgKZ
	mFyMm2KvGESqKHvmN1ra1jnxQnvuG965J8MV3YRoBLmIScqsrGyBeS9oso3c9Tu5SPnPO+9fGfa
	NAmtgO9b14jgGIBtnmRUOsP7omaxRkeodn9z9hkGo6aH+yvKljNQSQBGR6BcLf3D4P6ECpIgVH1
	a05gjXFne0X7dhcZ6VnhAkA3TcLGnKCtDNPM6lOWzn3ksqDVCP3WXsvGKjPWG4JI1d1W4105KFw
	sDZu+IE/QgRKt+aoo1PUGsowccLeNiNNju9tCsC7XnahAmXL2v+juH1SIM1+aUh1XiTGHqm+hV7
	YHty79KSEU50CDbgmVpAxcSs3ajl0be1QQDGL83i/N13zJRSfZ3jelFHWjnZCHly2BrfQoXsSCb
	IEk2DC6ibNUq3fblUp15U=
X-Received: by 2002:a17:90b:35d1:b0:3bb:ca6b:1d74 with SMTP id 98e67ed59e1d1-3bbca6b2668mr17859806a91.35.1798620545072;
        Wed, 30 Dec 2026 00:49:05 -0800 (PST)
X-Received: by 2002:a17:90b:35d1:b0:3bb:ca6b:1d74 with SMTP id 98e67ed59e1d1-3bbca6b2668mr17859786a91.35.1798620544465;
        Wed, 30 Dec 2026 00:49:04 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c5242847sm54923235a91.9.2026.12.30.00.49.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:49:04 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Jakub Kicinski <kuba@kernel.org>
Cc: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        "David S . Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>, netdev@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH net v3] net: phy: aquantia: read AQR113C abilities from the PMA
Date: Wed, 30 Dec 2026 16:48:29 +0800
Message-ID: <20261230084829.2188548-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-GUID: qVeYK89zr7mbOlG5PA0JPcvSl-VoC41i
X-Authority-Analysis: v=2.4 cv=Y/ZtIReN c=1 sm=1 tr=0 ts=6b34c581 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=2ZgB074CzUTD_Mc8UHMA:9 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAzMiBTYWx0ZWRfX3oaU8+9EXy/l
 6HCo7BI7VnhfmjfohJGXxNnFABkxZ4aN1Ukb93sM+HMByCjKEkK5Q3tCWLZenYGtt5acoLV46e5
 m5vu1eVy4t2gwB4Ioo3UViluwL00Qno=
X-Proofpoint-ORIG-GUID: qVeYK89zr7mbOlG5PA0JPcvSl-VoC41i
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAzMiBTYWx0ZWRfX4Ohphq+SvAZY
 5Bus79KTCzF8T2rjK1PlopcZj+gzeeRumv36HlfsQUFXhsmC3NBUPDtmo1yixjFoJv9S3C4D7lS
 zirYKpreyuPwPwYW5mrFZGyyYwiC8Yd72vGRo+j5hnU+aeeco4XFtfieSzgX50TgD20IslQctFP
 ROjl7r2ztMMxLT9lWotor0iLynyjcjYQzzmhYQika9TFT19oGgedKgS4EIGGMh3jNDe/O9PxUZP
 +fJWn1eBweoQYm+iFA1AtVfzo9L0Q891+V+eDXFh1wI++8HAehXhXXr8/4wNUpiPX9lrvCYVhPO
 18rW84pYgFlkPwrrdaQ0AQf4aIJuJN7jK+VlpH8OZf1Pt+BKhyAbsuG6LfT8xp1xnVxXPxkpCjC
 yC9vbF4jkPNfQBfIQJQMdQXfEla7YMfvi1NTaycgr/1tz8R4+Ya7Wl+FUJ9gSJRWIQYafyMftY3
 fmc+yQD4e36BSR6E7Rg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 malwarescore=0 impostorscore=0 adultscore=0
 priorityscore=1501 bulkscore=0 clxscore=1015 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300032

Commit 184ee52965c3 ("net: phy: aquantia: add get_features() for
AQR113C") gave AQR113C a fixed list of link modes, saying that the PHY
misreports its speeds in the PMA extended abilities registers. It
doesn't. The PHY in question was described in DT without
"ethernet-phy-ieee802.3-c45", so it was created as a Clause 22 PHY and
phy_probe() read its abilities from BMSR/ESTATUS, which only show 100M.
Read through the PMA, the AQR113C on Qualcomm Nord RRD reports
1.11 = 0x41fc and 1.21 = 0x0003, i.e. 10M, 100M, 1G, 2.5G, 5G and
10G BASE-T, plus 1000BASE-KX, 10GBASE-KX4 and 10GBASE-KR.

The fixed list also includes 1000baseT_Half, which
genphy_c45_pma_read_abilities() doesn't set for any Clause 45 PHY, and
which aqr_config_aneg() would advertise through 7.C400 bit 14 behind a
MAC that supports half duplex.

Read the abilities with genphy_c45_pma_read_abilities() instead, which
also reads the EEE abilities. Set the PMA/PMD and AN MMDs in
mmds_present so that this works when the PHY was found via Clause 22,
where MDIO_DEVS1/2 aren't read; otherwise Autoneg isn't reported and
phy_probe() disables autonegotiation. Clear the backplane modes after
the read: only the BASE-T MDI is supported, and aqr_config_aneg() can
only advertise BASE-T modes, so a request to advertise just one of
them would leave no BASE-T mode advertised. Keep TP, which the fixed
list provided and the PMA read doesn't set. MII, which the fixed list
also had through phy_gbit_features, is dropped, as the PHY has no MII
port.

Fixes: 184ee52965c3 ("net: phy: aquantia: add get_features() for AQR113C")
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
Changes in v3:
- Clear 1000baseKX_Full, 10000baseKX4_Full and 10000baseKR_Full after
  the PMA read, and mask the EEE abilities with the result (Sashiko).
- Mention the backplane bits in 1.11 and the dropped MII port bit in
  the commit message (Sashiko).
- Link to v2: https://lore.kernel.org/netdev/20261225023230.1236116-1-shengchao.guo@oss.qualcomm.com/

Changes in v2:
- Correct the 1.11 value to 0x41fc and add 10M to the speeds it
  reports.
- Describe 1000baseT_Half in the fixed list as a mismatch with the
  PMA read and with what aqr_config_aneg() advertises, rather than a
  mode the PHY doesn't report.
- Link to v1: https://lore.kernel.org/netdev/20261224051715.1129100-1-shengchao.guo@oss.qualcomm.com/

 drivers/net/phy/aquantia/aquantia_main.c | 24 +++++++++++++++++-------
 1 file changed, 17 insertions(+), 7 deletions(-)

diff --git a/drivers/net/phy/aquantia/aquantia_main.c b/drivers/net/phy/aquantia/aquantia_main.c
index 312bae4927a8..7b373b209b62 100644
--- a/drivers/net/phy/aquantia/aquantia_main.c
+++ b/drivers/net/phy/aquantia/aquantia_main.c
@@ -1136,19 +1136,29 @@ static int aqr111_get_features(struct phy_device *phydev)
 
 static int aqr113c_get_features(struct phy_device *phydev)
 {
-	/* AQR113C does not correctly report 10G in PMA extended abilities.
-	 * Build on aqr111_get_features() for 5G/2.5G and add 10G explicitly.
-	 */
+	unsigned long *supported = phydev->supported;
 	int ret;
 
-	ret = aqr111_get_features(phydev);
+	/* The PHY can be found via Clause 22, in which case MDIO_DEVS1/2
+	 * haven't been read. Set the MMDs needed to read the abilities.
+	 */
+	phydev->c45_ids.mmds_present |= MDIO_DEVS_PMAPMD | MDIO_DEVS_AN;
+
+	ret = genphy_c45_pma_read_abilities(phydev);
 	if (ret)
 		return ret;
 
-	linkmode_set_bit(ETHTOOL_LINK_MODE_10000baseT_Full_BIT,
-			 phydev->supported);
+	/* The PMA also reports 1000BASE-KX, 10GBASE-KX4 and 10GBASE-KR.
+	 * Only the BASE-T MDI is supported, and aqr_config_aneg() can't
+	 * advertise those, so don't claim them.
+	 */
+	linkmode_clear_bit(ETHTOOL_LINK_MODE_1000baseKX_Full_BIT, supported);
+	linkmode_clear_bit(ETHTOOL_LINK_MODE_10000baseKX4_Full_BIT, supported);
+	linkmode_clear_bit(ETHTOOL_LINK_MODE_10000baseKR_Full_BIT, supported);
+	linkmode_and(phydev->supported_eee, phydev->supported_eee, supported);
+
+	linkmode_set_bit(ETHTOOL_LINK_MODE_TP_BIT, supported);
 
-	genphy_c45_read_eee_abilities(phydev);
 	return 0;
 }
 
-- 
2.43.0

