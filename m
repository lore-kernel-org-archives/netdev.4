Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798170935;
	b=0q0LP7lzlA71RMZTB3oeRwtr+sPBcGvpNHJmG4pinRlSC9zUD158bG3fYol77YAHcuE9
	 rDcRwTpbPPs2DIJwQA/mmmvylCqV0BcwlO3P4g+0k63zBO7f1CQH9X7Z6qFyHpRrUFnkl
	 twjcSqZFVxi2P5ilQdMEn8fvDUgvnmAegJ20K/5luGtQol5GAm4+rtjS7ksnwaXCAImsb
	 0FRZqCspNNIwWAmQYHu7buLWOBgzGjHuoEQ05wTmbC3DnVkrwxD08W0ptrilByDb2RSKb
	 UxSpG+dVhuz+1G+yC50/mXiHK5FOpr7sXQ1j39f4SWk7vsN0xVw++j4o1CJsbya7pBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798170935;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8dlAU3xs/9yP7m6w4Ef/2pkrGjkFpVDnwOH8xZxgRLY=;
	b=GGAWKyvT2D8B6crPfhakHIHf9IMxgdKNO5f7l8dcWzg7NF0jrLFE9BtbRoKGAYtI6ta7
	 8G/5rMfAQE+8yNjaAJC8IjA/26d8LPUFOSbbANdmlxi63qZlCf9r8BflGgUeWTRrSOVIU
	 vwjE6rpvmNqa8giVMgq33hC6waeiEE5lBVpjmIU4JGu0h7MNqFa/93Mr0vciPri8clVtF
	 oo+fyHLwTprJ0X5eKCEDjU9uPzFg87Qp+j/7XsYw5dtTVcKmntYWiPbDcrQYasRXU+dII
	 Och2WMdH/uELD/4XwpwZgXKp8FAGRqF4idfLajIdnqnb7dfxpvtvSHGrFVGbM01QW2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="M/b7F0DQ";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S0c8H8Gh;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7539B606A31A
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 03:55:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7539B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M/b7F0DQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S0c8H8Gh
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP0RXgi2737053
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 03:55:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=8dlAU3xs/9y
	P7m6w4Ef/2pkrGjkFpVDnwOH8xZxgRLY=; b=M/b7F0DQM5N3ZxqZC7my6oK3MZZ
	26JYSiUQREzUyAPtsc7Nu8mMDg/cUVwDWzmlqIFN9j5oeLNoSUgxFBWyhcUcO5B0
	6I9CKVknvTttfKS9hazNI8tgRxMJVPsduNF8/StFB0fX3JNcXGPWi4IefRytz4Dy
	XOnNfORTfabJdqMoR89BuSHaQnwDCrw5D7RhVDsVS0bm+pSObK0GlpAXgQBalDCG
	ic+7MJdLcKV8mloUqQhJs4u2eqjOlMnWjIR7RiH2f3WYtQbx52bHZ9cQQFcV1ArX
	UhSzGsYu0J2h5ksO20kaV7TjnAvGhsjm2iUfuHBFGZyAOs9B3avvZlNF9VQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js26wa5bw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 03:55:33 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-389fc8cd3c2so4590654eec.1
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 19:55:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798170932; x=1798775732; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8dlAU3xs/9yP7m6w4Ef/2pkrGjkFpVDnwOH8xZxgRLY=;
        b=S0c8H8GhmtpqFu2hRrfwJ6q0hs3pxN6sLWtyNfYsE2krIlQI4lgoqvu3Yw33kcT2gn
         z3Epc8L318z29PP4x3fRiVVSwncCWz0fNbPgUqxAPMiBI8VuemlzTvutQqAZSw1yhmQ6
         qGYXyPMDbLV2GRjyzHA5jydIhccWJX+CSl1fy0pbIGu/8O7mhU0RrD0GwSLdl0sJOD4i
         6Uf/kZeZ7+nlVDsb4dKYcsWfvjW5QU2MqRjHCCFFUUK7Ni8lFewsiLhdSye0x169oaNJ
         S3uJatTzaXSIMq7rnL0rUjm4bIJ5RYDJytKOGYFWUjetJLt9Js2vVIybBGd0dcHlz6Gz
         ncLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798170932; x=1798775732;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8dlAU3xs/9yP7m6w4Ef/2pkrGjkFpVDnwOH8xZxgRLY=;
        b=FRpHsu82r6Gl3NvJsdZkCzJf9N3e8n0KYOslZAtJh3rnrY7OXcggRtGX5g6ZMdjlnM
         7H95jZPEX1+WovyzkknjWaY4ZFdrrf6URcBckZ9Xds/PVZh9xp1Trb5lJ5/Twf2zJ+p2
         F8do/FuqmYrqEFb0HX7hkoHei1yjsI0HU6tPiLtNhDVrBfa6NojP2SEttlKe+TKHs5Hh
         woVdTENcFxyNHqZn3SSxqqa2Rpjs5oCdGNCdBIptkVhCwFdREzC3Vdnrvq2JQAmaF/wd
         JQfB0kvjQF/GCYzN76L2VR80nKA8LwHp4n9ZPXvjX5EyvSSLrmUl2FTY6Q6ZKfsZPe3D
         jRUw==
X-Forwarded-Encrypted: i=1; AL+hErH8KM7L8/QEC2vNZAgM/Y/0K0B7XPb+e0uGA7Y+FzINgt9ZiCttplhOCmtpSHv1nY1cq2If9qY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXruBgvGBptmSQmXln9q63T37PUVSi9yiWzWhoaz4w41UwSEYe
	IbK9/cXksU84hkItmpTfiNrOABMzak4U7XKJVrdvh80vywutx8O3rM6zdIraVuoSb5RiW/GAAST
	UreSLlX/FZfFlOJt7U5dl5uzwqMakFYkYoBtTjfIHqXeJoNiLUTY0kAttzx4=
X-Gm-Gg: AZFdTZf1VyFL2Y7B5Q9ySFtlW6GjlhJ/j4ZKN6f509Xv/pbatK8K+bpQflEvIrMXrMl
	DWdzdyvi+TgVvz83NuHechmHR9OPTWn7e5vjmbebApKuxrRWRAwk1pQjb7bv/BR+aLZoLpAdClH
	C6gHxszDl0+Jo5lqTYXkZnRUq2QQfM/2Ds0LOx7ntnSbs5q996UE8HMeOXTrw9qZkWDLhM0aOv8
	aYPBGQYPMLFSOow6arq/kSSzZ4gyiV5HWWGBUMcM0dIZi0Cd6tC5zG0z8u8ZyKS1dTngaIeadJm
	A+wJ09P0SaNu6HZ7F04djY/wXYMUazdNcIcTMLZJ8E92Ex7542di7I+NASTLY0+Mqq+8Awl4aqr
	U1fo6j63EyVk3owtZRif30aCErxXHGS/u9tGnRJ3RfdSYV8QN4+18aYoRektMyLEsA8WyHGfVib
	NgDnoIw/yDJCrTai89djvAp07fTv6M2kmFmIIek/Y6n3I=
X-Received: by 2002:a05:701a:cbd8:10b0:1b7:7753:28a5 with SMTP id a92af1059eb24-1c9b6883f67mr8912154c88.7.1798170932067;
        Thu, 24 Dec 2026 19:55:32 -0800 (PST)
X-Received: by 2002:a05:701a:cbd8:10b0:1b7:7753:28a5 with SMTP id a92af1059eb24-1c9b6883f67mr8912134c88.7.1798170931533;
        Thu, 24 Dec 2026 19:55:31 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm54277095c88.14.2026.12.24.19.55.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 19:55:31 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>, Jakub Kicinski <kuba@kernel.org>
Cc: "David S . Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        netdev@vger.kernel.org, Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [RFC net-next 1/4] net: phy: separate C45 register space from C45 bus access
Date: Fri, 25 Dec 2026 11:55:07 +0800
Message-ID: <20261225035510.1254120-2-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: nWuaDujwXceRi-IveaIk8-w3ifwiDNlx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAxNSBTYWx0ZWRfX7Im62YKD1FRd
 CwxIBzVrDemh6C7NhIspc+tSk8cOwu/qX1+xvIxwpcPZzbOgyeOfwIwggBI4HeyB/w/7DiBIqqS
 78cHik2NK1fKd8UYiN2iTC9v5VoRdT8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAxNSBTYWx0ZWRfX5dAm094QoxtE
 NFYN/kCPXCXG1+8d6blxXNNL77a5Vlqw0zgFhdpZWvP4nW/RJU3uJJtCMAtWPkKhfrnb9Nx5GD7
 x+dSKLZqu6rWxmQODPxkyIqQGztjBvfnpSB9rFGDlP2GqrgtwO+roxIaQJPTL1tLIrrodZBGDrJ
 vzRD3gN2591Tk5PonwgUE0KEclFDakzxmMLLNlh05Wrn2s1HWmEk2FZ2lshCn7zlh4c6arcMaZP
 NkcI6LRLtAX0l9Lg3P53M2NAyXo267FbSGbDY82qgMWcExq6oACWODSn8RwoWQ4phHW933kdsyO
 8BgOPaJy0We1ytlvDePTl5vFOHSgd1jvuDVTE0hema9HHUSXPETk4ClFtoPX0TOUWcAzmnFztlL
 ArB6rakiV79hqMFbxzgEOE1Kn6Ppz6eYVflRfbul8MjFTddzuj+A0Os9Z8tXaL450kKYDvXMC15
 ZulCtHtwMRL6Lb+53hw==
X-Authority-Analysis: v=2.4 cv=He6B3SE8 c=1 sm=1 tr=0 ts=6b2de935 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=4JXDeOIEL7rzYaopQeAA:9 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: nWuaDujwXceRi-IveaIk8-w3ifwiDNlx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 impostorscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250015

phydev->is_c45 says two things: that MMD accesses use Clause 45 bus
transactions, and that the PHY has Clause 45 registers which the core
should use. A Clause 45 PHY found via Clause 22, e.g. one described in
DT without "ethernet-phy-ieee802.3-c45", has the registers but needs its
MMDs accessed indirectly through registers 13 and 14. The core only sees
is_c45 = false and treats it as a Clause 22 PHY.

Add has_c45_regs for the register space, and use it where the core picks
between the Clause 22 and Clause 45 helpers: reading the abilities in
phy_probe(), and restarting, configuring and checking autonegotiation.
is_c45 keeps selecting the bus transactions, and still decides driver
matching, module loading and the c45_phy_ids sysfs group, which rely on
the IDs read at discovery.

has_c45_regs is set from is_c45 for now, so there is no functional
change.

Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 drivers/net/phy/phy.c        | 8 +++++---
 drivers/net/phy/phy_device.c | 3 ++-
 include/linux/phy.h          | 3 +++
 3 files changed, 10 insertions(+), 4 deletions(-)

diff --git a/drivers/net/phy/phy.c b/drivers/net/phy/phy.c
index 079c53516f42..43dfdde321ad 100644
--- a/drivers/net/phy/phy.c
+++ b/drivers/net/phy/phy.c
@@ -185,7 +185,8 @@ int phy_restart_aneg(struct phy_device *phydev)
 {
 	int ret;
 
-	if (phydev->is_c45 && !(phydev->c45_ids.devices_in_package & BIT(0)))
+	if (phydev->has_c45_regs &&
+	    !(phydev->c45_ids.devices_in_package & BIT(0)))
 		ret = genphy_c45_restart_aneg(phydev);
 	else
 		ret = genphy_restart_aneg(phydev);
@@ -206,7 +207,7 @@ int phy_aneg_done(struct phy_device *phydev)
 {
 	if (phydev->drv && phydev->drv->aneg_done)
 		return phydev->drv->aneg_done(phydev);
-	else if (phydev->is_c45)
+	else if (phydev->has_c45_regs)
 		return genphy_c45_aneg_done(phydev);
 	else
 		return genphy_aneg_done(phydev);
@@ -992,7 +993,8 @@ int phy_config_aneg(struct phy_device *phydev)
 	/* Clause 45 PHYs that don't implement Clause 22 registers are not
 	 * allowed to call genphy_config_aneg()
 	 */
-	if (phydev->is_c45 && !(phydev->c45_ids.devices_in_package & BIT(0)))
+	if (phydev->has_c45_regs &&
+	    !(phydev->c45_ids.devices_in_package & BIT(0)))
 		return genphy_c45_config_aneg(phydev);
 
 	return genphy_config_aneg(phydev);
diff --git a/drivers/net/phy/phy_device.c b/drivers/net/phy/phy_device.c
index 4730105b15f1..a9f3d2489386 100644
--- a/drivers/net/phy/phy_device.c
+++ b/drivers/net/phy/phy_device.c
@@ -692,6 +692,7 @@ struct phy_device *phy_device_create(struct mii_bus *bus, int addr, u32 phy_id,
 
 	dev->pma_extable = -ENODATA;
 	dev->is_c45 = is_c45;
+	dev->has_c45_regs = is_c45;
 	dev->phy_id = phy_id;
 	if (c45_ids)
 		dev->c45_ids = *c45_ids;
@@ -3869,7 +3870,7 @@ static int phy_probe(struct device *dev)
 	}
 	else if (phydrv->get_features)
 		err = phydrv->get_features(phydev);
-	else if (phydev->is_c45)
+	else if (phydev->has_c45_regs)
 		err = genphy_c45_pma_read_abilities(phydev);
 	else
 		err = genphy_read_abilities(phydev);
diff --git a/include/linux/phy.h b/include/linux/phy.h
index f1b1ad1dd82f..9ab5264defa5 100644
--- a/include/linux/phy.h
+++ b/include/linux/phy.h
@@ -588,6 +588,8 @@ struct phy_oatc14_sqi_capability {
  * @phy_id: UID for this device found during discovery
  * @c45_ids: 802.3-c45 Device Identifiers if is_c45.
  * @is_c45:  Set to true if this PHY uses clause 45 addressing.
+ * @has_c45_regs: Set to true if this PHY has clause 45 MMD registers,
+ *		  independent of how they are accessed.
  * @is_internal: Set to true if this PHY is internal to a MAC.
  * @is_pseudo_fixed_link: Set to true if this PHY is an Ethernet switch, etc.
  * @is_gigabit_capable: Set to true if PHY supports 1000Mbps
@@ -704,6 +706,7 @@ struct phy_device {
 
 	struct phy_c45_device_ids c45_ids;
 	unsigned is_c45:1;
+	unsigned has_c45_regs:1;
 	unsigned is_internal:1;
 	unsigned is_pseudo_fixed_link:1;
 	unsigned is_gigabit_capable:1;
-- 
2.43.0

