Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797564444;
	b=Nlcz1OGAzV6hht9AI5S3lmw/e4oIvMYPFPBy/be8QGglwS+OLpTWi5BfO/Uzuiu8FpTw
	 XUxqYAZDCM4YDWqsGZ09ba8Ac4NuDhp3LbUe0Eu0LgGrXf8ASlaOBgNUdW1OZqp7E1r7D
	 xRm6iq4rDIu5/Gb7XrmEy31d5ZYrXOJx1ZhHiS99xQAfRsCRqYnX2T8eVno4qdcGv9Eiw
	 LADoC/hSGCvw0kdghIU7gqdVf6PJHzpovYMdbGLM4MTHhCkv1KMsevOw6pxfs6KYthcWR
	 JMhi4mSB8+nJhn4PuGf08K/9yKdt1Tc5Ckzyei9rPlb7192W5/vfnX39GuZxNO1OXPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564444;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Reinject:X-QCInternal:
	 X-QCInternal:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qC+S+8G6TRjT8chfxyVqZCq23aVHHjijSOAJ7GKat6s=;
	b=v0YlAz+zJXXkD8QXUV5BwZA1pvA99TLFH6XLxhdLfG0ZhNMyaV3Ct0qBwyi37ETF7LIW
	 sbUBGmi4dw4sUwB4jvvDhD0yH/tkE9ZoYcdl7b4+HG/tv62uPEj+eRdXCBdayXGAXtnVq
	 hUvLyk1JnObtfnoUA1lenLhSawX/25jlwfqYgj9Uf+/AGVacTEcIfQFvNwURJVrr1/6g+
	 YT1aaFkyunnkoqj5s2Ec1V+wqBXtpYx4D8E/oGuZg7PcYtDdOpLmVElSyhEw17drKf/9Y
	 HiWeqaZluFp0qguZhtbDll4U1dMUYVqvyni0s9Z2DFJMPxB0yHhlwVR3yQsRZEwZn3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MaNRhC7M;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BDC1606A31D;
	Fri, 18 Dec 2026 03:27:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BDC1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MaNRhC7M
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHNu5ME981606;
	Fri, 18 Dec 2026 03:27:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=qC+S+8G6TRjT8chfxyVqZCq23aVHHjijSOA
	J7GKat6s=; b=MaNRhC7M6VMqVkHYeZHKAtYAFfwNi00O58qBBt/OQpdJbZDM4GH
	LpHYb+RK9/uTPIOvpuRh2+nVUr+oYa2o+fogZTl5H+lhIvX+eYK1GXnqPqygBIE4
	c/ctl6Uun+5icU6Du+TzjqHZMW5UI82cki0+IK3nBD8APsxs2/5IOAJ5Fs48a7nq
	Kn+OvAiVttgBpVe3j2gIiw21PhnnujCtHT0Svi65Wc4gy7nYR9/aREXIkrXWNWrE
	zuslJewgzuppAgzcjtytumIdrTPwFpTzBbdFTl/K4xZK7IVQUFQcdKKxr8TD4cHF
	WzsEijKWvdxTJysxKcCm0ntlQplb8Anm6Mg==
Received: from aptaippmta02.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com [103.229.16.4])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7a9jrb-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 03:27:08 +0000 (GMT)
Received: from pps.filterd (aptaippmta02.qualcomm.com [127.0.0.1])
	by APTAIPPMTA02.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3R5XM2494444;
	Fri, 18 Dec 2026 03:27:05 GMT
Received: from ap-kernel-sh03-lnx.qualcomm.com (smtphost-taiwan.qualcomm.com [10.249.136.33])
	by APTAIPPMTA02.qualcomm.com (PPS) with ESMTPS id 6BI3R58f2494311
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 03:27:05 +0000 (GMT)
Received: from ap-kernel-sh03-lnx.qualcomm.com (localhost [127.0.0.1])
	by ap-kernel-sh03-lnx.qualcomm.com (Postfix) with ESMTP id 357014055A;
	Fri, 18 Dec 2026 11:27:05 +0800 (CST)
From: Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>
To: netdev@vger.kernel.org
Cc: andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
        davem@davemloft.net, edumazet@google.com, kuba@kernel.org,
        pabeni@redhat.com, Jose.Abreu@synopsys.com,
        maxime.chevallier@bootlin.com, shengchao.guo@oss.qualcomm.com,
        bartosz.golaszewski@oss.qualcomm.com, linux-arm-msm@vger.kernel.org,
        Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>
Subject: [PATCH net v2] net: pcs: xpcs: wait for USXGMII rate adapter reset
Date: Fri, 18 Dec 2026 11:27:00 +0800
Message-ID: <20261218032700.1024695-1-zhangfei.gao@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b24a80c cx=c_pps
 a=nuhDOHQX5FNHPW3J6Bj6AA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8 a=H0TN49Mb7dIJbRlyj1MA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxMyBTYWx0ZWRfX4vPAdkwbrIAH
 NvEb1mqvdpjOvCFQ11gB6MaXhjS4hLkOKVdhmVkJs9MpIWo7yZqvgqVqf3TUO/8aq5i1sw4LdTl
 nHkxE5ZmJsfj54AMd6esmxAavdjpp70=
X-Proofpoint-GUID: CGbvT5hbAyupS9DfaXy8VVi7pjMv5XmI
X-Proofpoint-ORIG-GUID: CGbvT5hbAyupS9DfaXy8VVi7pjMv5XmI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxMyBTYWx0ZWRfX8slQtC75FgwV
 zTKeQjtaD/18eajCiPCO4+UugX5MUJLJwuUTJTLpANgkL21d9ddxPeeyjgyhr8ycMDerRmKclao
 T2xTMa9M+FrBUwOH1Yh/JwkUq7Kw1Q8UNBqE8TDgWHOfHv3g10n8W9ecw5Ei3V4lvx1ytbqgpxs
 fccY49mX8n7Zobox92BfLxeK+yUdeSveJAXUFD6diAtYbnjZv0dSMh0GJB02PXfENrhuy7nyzcU
 hqRviEuHNRwlixyyIptiJc7/2zS44nJakHSTjc80t2BHW//I6auqoIGj5ttxiy74TFjE276CcM/
 gsxJR/DZM6qyxtALlPsxVpAGk2E+PXKyv+lRbx0l7tLP6U2cby/VQmAh3bdd05N/ytWXL5lK6Xl
 WHdNQ3jhHmpvJJrI2hkx3JwXgjgVyWZjffeczYoQFQXaAPZIuqZSwlTyRfGb8IlRGG6+sRoLB1s
 j4Q3g47khjBYIkV4a9Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_07,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180013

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

v2: add target tree (net) to the subject prefix (Maxime)

 drivers/net/pcs/pcs-xpcs.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/drivers/net/pcs/pcs-xpcs.c b/drivers/net/pcs/pcs-xpcs.c
index 6466e0ff2a98..2a46ed5226a1 100644
--- a/drivers/net/pcs/pcs-xpcs.c
+++ b/drivers/net/pcs/pcs-xpcs.c
@@ -357,7 +357,7 @@ static int xpcs_read_fault_c73(struct dw_xpcs *xpcs,
 
 static void xpcs_link_up_usxgmii(struct dw_xpcs *xpcs, int speed)
 {
-	int ret, speed_sel;
+	int ret, speed_sel, val;
 
 	switch (speed) {
 	case SPEED_10:
@@ -397,6 +397,16 @@ static void xpcs_link_up_usxgmii(struct dw_xpcs *xpcs, int speed)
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

