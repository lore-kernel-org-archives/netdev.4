Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798903856;
	b=U/KmgbTwYxEzmYl1DS7gE2YAn1jb7x2E2zU27k/vgNgX38hl7ZOuW7d4lNuTagJXr/7P
	 fRlp0OygSDY/OPItrnPuqcTjOobGqZxpAWvwakXhlyDZ3TtgYF87ZH58DSyGBj2c3Riea
	 auHdR35R2FlNY04y1IA5Cde+TX9S8aOvIlAeBQXdMH/HvbqFjV/+Vya8DF4pWj2a/G/Xu
	 UFMnX+IYzL+fu2B1V8gl4c4uvlmvkJtfMvPw8/b8NgNMXbYE2naniolYOI0g2vc8hVSri
	 V1/I9N9geYlP3Ume4Sh4Rt1Yk4gkY5QVd3I+5wvkSmPeuNiJ9DGMSSRsQPPTtOANTiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798903856;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/7eC+IbDpX5noZ9ipWOreAFlrwpFQkIfTD3rjtATCsE=;
	b=IVFnXkxnvDNki/wPPuJm2H+gEAGMNMcOz+CAuXeUpLDsCm9ROwf6MMe/9/4/dtOngFWf
	 Lo4w/2X8b+0qergTOglArdkytah70PQXt4s8hyIOngJT8OJbdtV6ZrK9cLHQdhSj8cfuj
	 gYpIW239F3jAsf8YIENynAuwQGCFtrg8JQp1sqRz0vwR0XuD8+60eCp4YkbAaIEM5G4Xc
	 6mxhm55btL/luBo+AzJepAgyjsT0mWCOEogSxaslr/j0lhCyua7TFBfM43R4brP6zO9Qp
	 ls9ZXf2b4HNi5TDRvXs0oEIq+exyZJMwmxDhG1K7ErTVUhTEhPsF6vecA0xpVHgHPOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bN0G+yOy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NraO5O4Y;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD004606F794
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 15:30:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD004606F794
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bN0G+yOy;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NraO5O4Y
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 702FQLxh3924706
	for <netdev@vger.kernel.org>; Sat, 2 Jan 2027 15:30:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=/7eC+IbDpX5noZ9ipWOreA
	FlrwpFQkIfTD3rjtATCsE=; b=bN0G+yOyoTRaECZe/EvyiBLceqkuon2XlRhfRA
	rFhUc8pSil8k33lChH0LUrNx7FLwAslBckI/n/IYRpef0tIvSgnz3roHxnqC9q3c
	ACCZSwQSBOOV0ZFT/uMZd0Wx2E/PR8dtEUEWPk95KMVLzqzmD1l8+EUkiR32MRIW
	0f8v8azK95juHuK0MIpsaV4hKkO8ZbjzPIh6/t2JjH++SXnHrzP7s3W4IrC3LV1N
	ejsgk4fpVSpFhnzR4iqNEzxiObn5QRdXrBcjlK2OY9ymHtfpcshflNyEnKp+gZWS
	d4BSOUbXbWwfNlNRYvrrcCQ0yafajbwlj0Ba0GVkN1DMmp1Q==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jxrtyh109-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Sat, 02 Jan 2027 15:30:54 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-949b0d322fbso1356075385a.3
        for <netdev@vger.kernel.org>; Sat, 02 Jan 2027 07:30:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798903854; x=1799508654; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/7eC+IbDpX5noZ9ipWOreAFlrwpFQkIfTD3rjtATCsE=;
        b=NraO5O4YdNBsNCTufVPphTgfmHLDJYH50kkSu57r+yf9Iw+sijkGUrMHnLMZ+PpgxO
         yJ31b+KqN78zFIV+cnYfLNQYrf1svsIM1G3QVVVkdLCc0KxzPPdRzpG2TPX4NhiMUPjQ
         BIQ1vaet36Z0vcwQaXwHHVILOXeRILIz0wxRNZtm8YrlHpOyAefGBMkYbSzunFkwJvVn
         arqooIwzL4yBgMCGlImIq43AsTnQV2AsDfy0jAJmgntqOIiota31ZJ/V/OhYhJJ7YhAY
         IrGZyGVs3LnIe7uHK/T1ERPBV4ZJMXle3mnC1kCM4dIK2ZqwQQnN94IUFtnnYhDP8NCR
         Bj9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798903854; x=1799508654;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=/7eC+IbDpX5noZ9ipWOreAFlrwpFQkIfTD3rjtATCsE=;
        b=UGOtRwbBPWK3Z4Asqnn7iB7VIq4rxEe06vMoc8ogTBpufVo5ZqYzkdXoBTX5E/EBhF
         MLJaACO4AT0IOQq+WGrRiYkNv+mF/aybIxi0BSUiu12H+WLV82n1eOeYvhbbLWBPLrLx
         UKhXs8LBT8cMA+/9INUGapiikgP6NE/4SkE4l6UsAHly06e0peEImpsi9OLJaypnWeQw
         I+YK/nbJwnf4RyMmXylQIZRbIXCPohTg9Urmx23st2n9bbBOM7ZLixmtsPNXX9Q295XO
         B9RPThCcmMnJew3lZ6SSylHbOIHyB0v4cbTeLIekRWbPOuS+LNCvWFM45Htz3VIvqZ6L
         sUPg==
X-Forwarded-Encrypted: i=1; AL+hErGerQumzCkP/RAyMH2/WNDW/N3xycIgnNLApkiJChdTbRhu01bZiU9ofQIRqoMg6ru6TdVXd1w=@vger.kernel.org
X-Gm-Message-State: AB4q+uEdK2SnJz4QE1ULvgAr9Z6Bl2cJ/q28enYEw6SveeHbv7tB89xj
	HXSqYZdrgNoII5TyPxwsB70lhDvIXyV8nnsNTaYo+4tuahiyB8QoZXbbV3YGL/dOk8DgeIvm/6G
	pHo7W0RRHc+q3cm4Mi/Y+ukAbqycT6SjfNJczU/D3yy0uGr43e8PpoFjUUXU=
X-Gm-Gg: AZFdTZe+CvU99lnLBHr20P6TJgOBMv7P4G2xDB/DjFnY/b4W7J/GWnDJmyCXeQFBDF7
	4yCIxWpMSNZLA/OqAQ8caapkJFqU8ULo1Pjsq3OQWKY4eZRfHeA8hLPKSoZ65J85H/GUryIrk4t
	nIcCr4S+7ga90uSonZ+3Lam2Ihr+R3QAseBl5acNc4JyEJ59aHZ0urlF9gd7MWZ3iNKfoloLABd
	EKAQx2yDVdOW1koez2TZK9hnGqQUneqJRVA629/8QqKfPnkri27NJlX+VqLE61RK8zOag1H7fsL
	5jFDZ69H9gtRrBvTt9e5h3q9DXnqd4Yy8wk+75zwWgxRsLFG8fzE2iUqav0lBO34ghEPdQ4wJS9
	6Fhs6qZEYYI2aJ6Ntf4vv9OLGNZhvVkwTim1aNCkTIv2m/ILEbl2QU4UnrSAOgDr+vhRUTw==
X-Received: by 2002:a05:620a:2a12:b0:949:8106:3ee3 with SMTP id af79cd13be357-9562c4d96efmr6202392985a.69.1798903853481;
        Sat, 02 Jan 2027 07:30:53 -0800 (PST)
X-Received: by 2002:a05:620a:2a12:b0:949:8106:3ee3 with SMTP id af79cd13be357-9562c4d96efmr6202386285a.69.1798903852941;
        Sat, 02 Jan 2027 07:30:52 -0800 (PST)
Received: from localhost ([5.30.7.13])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6e0988b0b9csm3604042a12.20.2027.01.02.07.30.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 07:30:52 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Sat, 02 Jan 2027 16:30:23 +0100
Subject: [PATCH net] net: airoha: hold flow_offload_mutex in
 airoha_ppe_set_xmit_frame_size()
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
Message-Id: <20270102-airoha-ppe-mtu-mtx-v1-1-1567c3670c33@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQqDMBAF0KsMf+1AkloCuUrpYtBRZ2EMSVoE8
 e6FvgO8C02raUOiC1W/1uzISOQHwrRJXpVtRiIEF6LzLrBYPTbhUpT3/uG9nyx+iv7xFBnjgoF
 Qqi52/tMXsna87/sHS42pB2kAAAA=
X-Change-ID: 20270102-airoha-ppe-mtu-mtx-a1c7135aa47f
To: Lorenzo Bianconi <lorenzo@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>
Cc: Yanghan Ye <yyh94306@gmail.com>, linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org, netdev@vger.kernel.org,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAyMDA2MSBTYWx0ZWRfX/tgEWjtltum4
 Nl5Vj2ck/K/uUGz1LXEndSaNXpxMK5j0A/Slx3SRl3Y8D/1e8xC5kdF4n3c+FFT5MywYPdFVxxR
 n747oBzZTox/TV8gCe7frx0fnjfWwdPKnGj7cAP/ZfdTStXa7Jbrqrqixb9P73kmHCO9NuzxuLI
 jJiqZWI8SWDnitiCGYIMH1LoDc9Tfv/RJnBdEWSeJ7UzivpfiEKJhYcCmDzfiDTadVjeYjUD6CI
 DC4PtcatxlYj0D3Il7p3cRoSA4Xz6qTgihEBXscJ6lzwS80y9SLr6Mm4GDKxffHIJv6Cu0JNZKw
 qvxprpQBMomtTJCI28ENi5qH24EZ7V+HU4jiIje2dJeU7Q7+2LIIbDUf62+B9Maw5LR2prYH04x
 mFEwO4wO4OCqRIP6v8ZeKpX/InXNruXtw/3RJ35Rfj48SMwyNI2GAfOU5ubWwQOv4g8pTzLVuAZ
 34RRUCwOazckOEvch3A==
X-Proofpoint-GUID: ufU_3KwnfhKZbCQzGhuItEfHGO7i53p6
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAyMDA2MSBTYWx0ZWRfX0eLeUNUuUJTI
 Wen1oWut5uC2F6AWhm/TpYkmKpkudAKTNXJvTNEMlalTHSAoGoAhyFbl+TZacYTBe5uBsCQJ8rN
 IjqfOq1hQ4ivFtoNYQDNnpijx9v/Wmk=
X-Proofpoint-ORIG-GUID: ufU_3KwnfhKZbCQzGhuItEfHGO7i53p6
X-Authority-Analysis: v=2.4 cv=K9W3jCWI c=1 sm=1 tr=0 ts=6b39182e cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=V7fhSTsUpYQqxhHPvmxt+Q==:17
 a=IkcTkHD0fZMA:10 a=YY_-XKmoFe4A:10 a=s4-Qcg_JpJYA:10 a=6gVrcd9FczAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=tZ8jdbSLTkposvPx3f4A:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2027-01-02_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 phishscore=0
 bulkscore=0 impostorscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2701020061

airoha_ppe_set_xmit_frame_size() does a read-modify-write of the shared
REG_PPE_MTU register. It computes the egress frame size from the MTU and
the running state of every net_device on the same GDM port.
The routine runs from airoha_ppe_hw_init() with flow_offload_mutex held.
That path is the flowtable offload one, and RTNL is not held there. The
routine also runs from ndo_open(), ndo_stop() and ndo_change_mtu(), where
only RTNL is held. So the two paths can race on the REG_PPE_MTU
read-modify-write and program a stale egress MTU for the port.

Fix the issue by always running airoha_ppe_set_xmit_frame_size() with
flow_offload_mutex held. Rename the current implementation to
__airoha_ppe_set_xmit_frame_size(), add a lockdep assertion to it, and
add an airoha_ppe_set_xmit_frame_size() wrapper that takes the mutex.
Do the same for airoha_dev_set_xmit_frame_size(), which also configures
REG_WAN_MTU0. Callers that already hold flow_offload_mutex
(airoha_ppe_hw_init(), airoha_enable_qos_for_gdm34() and
airoha_disable_qos_for_gdm34()) now use the unlocked variants.

The issue has been reported by Sashiko in
https://lore.kernel.org/netdev/179848081444.179043.8055272419892769938@kernel.org/
The fix has been tested on an Airoha AN7581 reference board.

Fixes: a7c6debfec17 ("net: airoha: fix max receive size configuration")
Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
---
 drivers/net/ethernet/airoha/airoha_eth.c | 17 +++++++++++++----
 drivers/net/ethernet/airoha/airoha_eth.h |  9 ++++++++-
 drivers/net/ethernet/airoha/airoha_ppe.c |  6 ++++--
 3 files changed, 25 insertions(+), 7 deletions(-)

diff --git a/drivers/net/ethernet/airoha/airoha_eth.c b/drivers/net/ethernet/airoha/airoha_eth.c
index 044ad0302ef3..d3f2996d59c3 100644
--- a/drivers/net/ethernet/airoha/airoha_eth.c
+++ b/drivers/net/ethernet/airoha/airoha_eth.c
@@ -2160,17 +2160,26 @@ static void airoha_update_netdev_features(struct airoha_gdm_dev *dev)
 	}
 }
 
-static void airoha_dev_set_xmit_frame_size(struct net_device *netdev)
+static void __airoha_dev_set_xmit_frame_size(struct net_device *netdev)
 {
 	struct airoha_gdm_dev *dev = netdev_priv(netdev);
 
-	airoha_ppe_set_xmit_frame_size(dev);
+	lockdep_assert_held(&flow_offload_mutex);
+
+	__airoha_ppe_set_xmit_frame_size(dev);
 	if (!airoha_is_lan_gdm_dev(dev))
 		airoha_fe_rmw(dev->eth, REG_WAN_MTU0, WAN_MTU0_MASK,
 			      FIELD_PREP(WAN_MTU0_MASK,
 					 VLAN_ETH_HLEN + netdev->mtu));
 }
 
+static void airoha_dev_set_xmit_frame_size(struct net_device *netdev)
+{
+	mutex_lock(&flow_offload_mutex);
+	__airoha_dev_set_xmit_frame_size(netdev);
+	mutex_unlock(&flow_offload_mutex);
+}
+
 static int airoha_dev_open(struct net_device *netdev)
 {
 	struct airoha_gdm_dev *dev = netdev_priv(netdev);
@@ -3525,7 +3534,7 @@ static void airoha_disable_qos_for_gdm34(struct net_device *netdev)
 	airoha_dev_set_qdma(dev);
 
 	airoha_set_macaddr(dev, netdev->dev_addr);
-	airoha_ppe_set_xmit_frame_size(dev);
+	__airoha_ppe_set_xmit_frame_size(dev);
 
 	if (netif_running(netdev))
 		airoha_set_gdm_port_fwd_cfg(dev->eth,
@@ -3574,7 +3583,7 @@ static int airoha_enable_qos_for_gdm34(struct net_device *netdev,
 	if (err)
 		goto error_disable_loopback;
 
-	airoha_dev_set_xmit_frame_size(netdev);
+	__airoha_dev_set_xmit_frame_size(netdev);
 	if (netif_running(netdev)) {
 		u32 pse_port;
 
diff --git a/drivers/net/ethernet/airoha/airoha_eth.h b/drivers/net/ethernet/airoha/airoha_eth.h
index d270729e22ff..b40c12238954 100644
--- a/drivers/net/ethernet/airoha/airoha_eth.h
+++ b/drivers/net/ethernet/airoha/airoha_eth.h
@@ -757,7 +757,14 @@ airoha_qdma_deref(struct airoha_gdm_dev *dev)
 					 lockdep_is_held(&flow_offload_mutex));
 }
 
-void airoha_ppe_set_xmit_frame_size(struct airoha_gdm_dev *dev);
+void __airoha_ppe_set_xmit_frame_size(struct airoha_gdm_dev *dev);
+static inline void airoha_ppe_set_xmit_frame_size(struct airoha_gdm_dev *dev)
+{
+	mutex_lock(&flow_offload_mutex);
+	__airoha_ppe_set_xmit_frame_size(dev);
+	mutex_unlock(&flow_offload_mutex);
+}
+
 void airoha_ppe_set_cpu_port(struct airoha_gdm_dev *dev, u8 ppe_id, u8 fport);
 bool airoha_ppe_is_enabled(struct airoha_eth *eth, int index);
 void airoha_ppe_check_skb(struct airoha_ppe_dev *dev, struct sk_buff *skb,
diff --git a/drivers/net/ethernet/airoha/airoha_ppe.c b/drivers/net/ethernet/airoha/airoha_ppe.c
index e1f7a90ec560..13430c03fa3e 100644
--- a/drivers/net/ethernet/airoha/airoha_ppe.c
+++ b/drivers/net/ethernet/airoha/airoha_ppe.c
@@ -100,13 +100,15 @@ void airoha_ppe_set_cpu_port(struct airoha_gdm_dev *dev, u8 ppe_id, u8 fport)
 		      __field_prep(DFT_CPORT_MASK(fport), fe_cpu_port));
 }
 
-void airoha_ppe_set_xmit_frame_size(struct airoha_gdm_dev *dev)
+void __airoha_ppe_set_xmit_frame_size(struct airoha_gdm_dev *dev)
 {
 	struct airoha_gdm_port *port = dev->port;
 	struct airoha_eth *eth = dev->eth;
 	int i, ppe_id, index;
 	u32 len = 0;
 
+	lockdep_assert_held(&flow_offload_mutex);
+
 	for (i = 0; i < ARRAY_SIZE(port->devs); i++) {
 		struct airoha_gdm_dev *d = port->devs[i];
 		struct net_device *netdev;
@@ -215,7 +217,7 @@ static void airoha_ppe_hw_init(struct airoha_ppe *ppe)
 				 airoha_ppe_is_enabled(eth, 1);
 			fport = airoha_get_fe_port(dev);
 			airoha_ppe_set_cpu_port(dev, ppe_id, fport);
-			airoha_ppe_set_xmit_frame_size(dev);
+			__airoha_ppe_set_xmit_frame_size(dev);
 		}
 	}
 }

---
base-commit: a3aa9c4fb37098bc972a552399045aedb911300c
change-id: 20270102-airoha-ppe-mtu-mtx-a1c7135aa47f

Best regards,
-- 
Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

