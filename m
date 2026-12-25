Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798170937;
	b=Mgmo9qf9Lc7uoXZ6RRd+8rOlNdjQKGVqkS5eqVWWUV5Y3RPAhcn3w9sNty3RbG4DVDUO
	 0ZAsOkhLYozCKRAi+x31ZzCi1JZgXYsYjsi6NZYhBogI8WKF8LrZF3vtf+16alBwNyDgh
	 fjraoa4waNLRvtinbZTokd/3tKETxPdSKNewYPYP4jobK/nrbFeiLUl8DTrE0Htu4OYXS
	 f5gOOhqo+irmtlsefKnJypVKCPMh5xVz7UevgL4+SSkVHCilmjr2y0Y0dhZgVZitStTNX
	 dUD4HquYRVMOK4A3Bo3gNdPqa28Xe5VSUfBFplTVH/YJ0U8z+cS1AzPFNWHmBpLupgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798170937;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=psH1RaJ8EnUDk/YtbwYUOpvthQVP1fm6qPY11glXsIg=;
	b=BP72vvHfPMRHzg9ArG7Pmu8nAEmxYVFG1x/tO7eK6+Y1qpL6qC3LzYYfrFG4mcYckfjh
	 HyU4rOXgEcDwJFTHjEhOC322WMsgW/HII7462O8JJtOEFlTnHPmrr7eU6vebg9LjLJlJj
	 +GFA9gWN71lJVnfYvjMEUXnIdghf9/1RBShKcY31j7kukmzudujVZEROH0pAvLEDblO8J
	 KsrJOW6wVPzE/Q3vHWv7mIN6TEI8BSuDWrvvCMO2vbJaZ7tvPe6kruqJnmiirZ+/J0X3M
	 ZiWC4n5iUPPNzCzVQcDvwPVRf5ptoacW/KnCmob+KLqidJLYS2O8PXl1i35Lmd6Ia8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="h/3xEtqL";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AVpAeGex;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4904B606A31A
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 03:55:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4904B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h/3xEtqL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AVpAeGex
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP0QvDo538658
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 03:55:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=psH1RaJ8EnU
	Dk/YtbwYUOpvthQVP1fm6qPY11glXsIg=; b=h/3xEtqLcc9J82R0LjtnvCr4xik
	hmfxCfFnQLlihFzD3MOCYBl0cKror6BMJ6q0MUZphifpqa5dTdOICBs0nOPmSYe4
	dRrrvHXGNqP+V24XDucpTQFSAqVDdGszwigs5TWCT30RguwSMalhhpoW4rShoDpP
	VbFdSyWOL9XR5FddaKFdAq04JYuuYBuR1uK8zbZRaWlSPwIQr8vaaig9jaE7kYqo
	GiXotO9uVAzrXfUJZ1Gx+zZtNTuZR5wfA93TKYL945Css1VfBn/obqXV5beV/RG5
	dS7rQ9/Z6ZOeWztrpjilB4IaYAr+Ak+vw82+rmBTxadnGmlYqLYAkiBDm3g==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrnw74d87-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 03:55:36 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b620482f7dso1667366c88.0
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 19:55:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798170935; x=1798775735; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=psH1RaJ8EnUDk/YtbwYUOpvthQVP1fm6qPY11glXsIg=;
        b=AVpAeGexgawf+Vj38M6Ud46r22CiG/HdoXPC3RQy/owkRBLj93XFZQYmD4A0y6IRHh
         +RQzhpOCUOFEp5q2ovzInquTZEQK9BfwreK8VsqQiHLVkq5E44g/QQyuF21XjWymowhN
         vBJqh3bMxpmUqRfv/RUrxDLhCNyVHAirzAN5tie1tvaH7smy6RWmA98QC5VfFrMCLxoA
         LzP2jVA2zJQUqnM8/HrAUlTX6IBsI1+fkOkjhNVDDHof4fM9oUwA4iyp9UvKK3+gy2S6
         E4YjAUtt0TagvFQbkKYLTRKFFmcz3XsRsZLe0WQ5zyB6lIzCqGc5i980+xSmTRzTX3ng
         ztzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798170935; x=1798775735;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=psH1RaJ8EnUDk/YtbwYUOpvthQVP1fm6qPY11glXsIg=;
        b=RxSz4llGYq1e9F3hiJkTgV/K2l1cczOkoy0/go8pAh0CI3mpLSdg7MDnucP+FuuNBM
         PldoMMhGYQ2lSAmClRBlwIyQ4UB2y+chQdKPVmuQfWJqFFzt+oxA4oy7EZ6fn0MVSY0+
         4loiKxkvc1IUaElFE3E06mPVpc9mVW/pw0O5qMRrDX3o2Bf9fLFZu1kF7pVKRPF6CM/H
         0g7AORXYcs8tia2ylaDV5WijbUftECVslz+nQdaAW6wXC1oW9mOXQ8NMsrzX99m4EAR6
         xCNzWs4MlQxAij1ncx6HEXTXNL1D34xk9dqmQUSuV4levOEcw2BQiiN7Y/DfqPRK3cEs
         CNJQ==
X-Forwarded-Encrypted: i=1; AL+hErHHfqo19TjJt1qE2eU6yrNEJXh3r5LWIvkXC6X/nKApZT+6LEJjUn+yU9ttlyZNmuWWmFNPvNA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFGvAD2MrlSN1bUwnrHfHjG6jxl9K2w8h/44AWXigTgtF1hf8i0
	tS+AQ0pbpD9Ec+35SMeYyUsNiVou7qM6nVLAO19Ymvn0dO0GcHRK3XweREtEHfLGro8QCKR2hl6
	vUPBYKy6nLAd2ZL98yc5mR/aOmdgs6a88FgAAbPZdFbRedcXEv3m46WmiSbQ=
X-Gm-Gg: AZFdTZefRh5gJUNFBC5kX0NQ5cNniPy9ZxTVlyc5geGDdb6/8eykR8Vof/KckXO50hX
	UqbDErwwLKcX/OhxcoXKAXyhygvazbjoJqgl8vqB0VIhojRYHN/jUQkV6z2IeXajgQ4BnKEwwT3
	ezK5v0Fha4ZIxWi8laWQfW7XL4MCeYdAFySDnzSu0lOfvcsumX0XTo74Gdv9OWaVIO8X0eyiNyx
	HebsvFHvzF50iCIEmkU+B7tDupYqs9Fh9r9y1HBs+O9G28Z1WWguT7Q3910NVG6+8TNaHJpuwMJ
	Pn6uCphMBjsqzhyW8bxyb7PsPbzJeYPJNAyx50f9UsKJB/T/qMQqIRopyrbY4v6fC0DBIJvqgYW
	hClWfa0z1Z0uXk6CvFCMDNobyqFsYDw7hXS2gLtWNilKRVau8HmXXizrTXHgGNss/3xOTdZKqUM
	5TwMU1yrP/ZO5vJ8nYKie6EO6K/VC7vaZjMhrJYw5C+wo=
X-Received: by 2002:a05:7022:b1a1:20b0:1b6:1917:4c98 with SMTP id a92af1059eb24-1c9bb0c3aadmr10097435c88.11.1798170935107;
        Thu, 24 Dec 2026 19:55:35 -0800 (PST)
X-Received: by 2002:a05:7022:b1a1:20b0:1b6:1917:4c98 with SMTP id a92af1059eb24-1c9bb0c3aadmr10097418c88.11.1798170934572;
        Thu, 24 Dec 2026 19:55:34 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm54277095c88.14.2026.12.24.19.55.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 19:55:34 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>, Jakub Kicinski <kuba@kernel.org>
Cc: "David S . Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        netdev@vger.kernel.org, Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [RFC net-next 2/4] net: phy: let drivers declare Clause 45 registers
Date: Fri, 25 Dec 2026 11:55:08 +0800
Message-ID: <20261225035510.1254120-3-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-GUID: 2LIEBTj8wIzd6aRllXa2EZhxPUwXyfMH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAxNSBTYWx0ZWRfXxKsQDEgXmAsI
 3im89Nuu57ak65Sv8NOsPxha3/MBV/aI+3YVqFcTf+Zzes7NCHg8OIzWtITwLx502C9WTK5elxs
 FL2kLtCHOQeMD1vbewDvKLPqr9cd4ZqFhq9/YLE1+cSLE+0eolRY/xjDRbfsU34w1To7TS4kqeV
 Lith8uzuuZRXOeP+PIII6YEenWmhXtEatLZnoebOwJ78uGs/K4CFIyK/3gXI6Cn7AoQwR6ChYtM
 XqujM08Ky4QIvf43sDKKcSuUrfkbEysC2/ryOK2G5/bNttiY8Jg7CPmid3Ue9PWDihoDbejtmFR
 1fyHsLm44wP1zly7Spjg7weCyBvAdKIXlyNHVE/MwwvyQ4GD7Nw+iTFYIbuf754ECBoaZ1sVoHW
 BvWog7KyLPCxqDWUzxorPDIOziAARk24pzQdpINDRkrc46J2LoANBUcXUyVKicVqWpHcO+jJV9i
 XWf8BR0M3wdbmM/6FjQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAxNSBTYWx0ZWRfX1htrXj8/eEP9
 FbJtYzBWUD85AGsHsJ0e+ksuDufrb2iZwpmIQjdWdKWRKRp3CWqxJBv4zc/jvev1RgVgOzpMJsT
 +MDwD6HQGd2xVOzghyC9kx5Si+dRl0c=
X-Proofpoint-ORIG-GUID: 2LIEBTj8wIzd6aRllXa2EZhxPUwXyfMH
X-Authority-Analysis: v=2.4 cv=dNQzC+Zb c=1 sm=1 tr=0 ts=6b2de938 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=obIGqrS5sET6xDr1gg0A:9 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250015

A Clause 45 PHY can be found via Clause 22, for instance when it is
described in DT by its PHY ID without "ethernet-phy-ieee802.3-c45".
Its driver knows the PHY has Clause 45 registers, but the core doesn't,
so phy_probe() reads the abilities from BMSR/ESTATUS and the
autonegotiation helpers use the Clause 22 registers. Drivers work around
this in get_features(), by calling genphy_c45_pma_read_abilities() and,
as c45_ids is empty, by filling in mmds_present or calling
phy_get_c45_ids(), which needs a bus with Clause 45 transactions.

Add PHY_HAS_C45_REGS for drivers to declare that the PHY has Clause 45
registers. When the PHY was found via Clause 22, phy_probe() reads the
devices in package from the PMA/PMD through phy_read_mmd(), which uses
indirect access over Clause 22, and sets has_c45_regs so that the core
uses the Clause 45 helpers. If the PMA/PMD isn't reported, the PHY stays
a Clause 22 PHY.

The read happens before the driver's probe(), so the driver sees the
MMDs too. has_c45_regs is reset from is_c45 on each probe, so a
different driver bound later doesn't inherit it.

Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 drivers/net/phy/phy_device.c | 47 ++++++++++++++++++++++++++++++++++++
 include/linux/phy.h          |  1 +
 2 files changed, 48 insertions(+)

diff --git a/drivers/net/phy/phy_device.c b/drivers/net/phy/phy_device.c
index a9f3d2489386..1f26d4058bf4 100644
--- a/drivers/net/phy/phy_device.c
+++ b/drivers/net/phy/phy_device.c
@@ -3825,6 +3825,46 @@ struct fwnode_handle *fwnode_get_phy_node(const struct fwnode_handle *fwnode)
 }
 EXPORT_SYMBOL_GPL(fwnode_get_phy_node);
 
+/**
+ * phy_probe_c45_regs - find the MMDs of a PHY found via Clause 22
+ * @phydev: phy_device structure whose driver sets %PHY_HAS_C45_REGS
+ *
+ * A PHY with Clause 45 registers found via Clause 22 has no devices in
+ * package read at discovery. Read them from the PMA/PMD through the MMD
+ * accessors, which work over Clause 22, and if the PHY reports a PMA/PMD,
+ * set has_c45_regs so that the core uses the Clause 45 helpers.
+ *
+ * Return: 0 on success, or a negative error code from a failed bus access.
+ */
+static int phy_probe_c45_regs(struct phy_device *phydev)
+{
+	u32 devs_in_pkg;
+	int val;
+
+	val = phy_read_mmd(phydev, MDIO_MMD_PMAPMD, MDIO_DEVS2);
+	if (val < 0)
+		return val;
+	devs_in_pkg = (u32)val << 16;
+
+	val = phy_read_mmd(phydev, MDIO_MMD_PMAPMD, MDIO_DEVS1);
+	if (val < 0)
+		return val;
+	devs_in_pkg |= val;
+
+	if (!(devs_in_pkg & MDIO_DEVS_PMAPMD) ||
+	    (devs_in_pkg & 0x1fffffff) == 0x1fffffff) {
+		phydev_warn(phydev, "no Clause 45 PMA/PMD found, using Clause 22\n");
+		return 0;
+	}
+
+	phydev->c45_ids.devices_in_package = devs_in_pkg;
+	/* Bit 0 doesn't represent a device, it indicates c22 regs presence */
+	phydev->c45_ids.mmds_present = devs_in_pkg & ~BIT(0);
+	phydev->has_c45_regs = 1;
+
+	return 0;
+}
+
 /**
  * phy_probe - probe and init a PHY device
  * @dev: device to probe and init
@@ -3852,6 +3892,13 @@ static int phy_probe(struct device *dev)
 	/* Deassert the reset signal */
 	phy_device_reset(phydev, 0);
 
+	phydev->has_c45_regs = phydev->is_c45;
+	if (!phydev->is_c45 && (phydrv->flags & PHY_HAS_C45_REGS)) {
+		err = phy_probe_c45_regs(phydev);
+		if (err)
+			goto out_reset;
+	}
+
 	if (phydev->drv->probe) {
 		err = phydev->drv->probe(phydev);
 		if (err)
diff --git a/include/linux/phy.h b/include/linux/phy.h
index 9ab5264defa5..afe6eaff908c 100644
--- a/include/linux/phy.h
+++ b/include/linux/phy.h
@@ -65,6 +65,7 @@ extern const int phy_basic_ports_array[3];
 #define PHY_POLL_CABLE_TEST	0x00000004
 #define PHY_ALWAYS_CALL_SUSPEND	0x00000008
 #define PHY_BROKEN_FORCED	0x00000010
+#define PHY_HAS_C45_REGS	0x00000020
 #define MDIO_DEVICE_IS_PHY	0x80000000
 
 /**
-- 
2.43.0

