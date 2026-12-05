Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491604;
	b=GBNt9kCH7zX9gyebvEZO6S6MUY4c4hVSVHiPnKxLm7C0uNZbZq//V+rU/g/bU5ik3OYW
	 bzeGVZb+0DTLXJ5V7YKRJx/ENJWdbTweUlmZKpUUcK9qVjNpUwwhjN3e3/yuDRRTNIElb
	 59j974MfOyVpcUKs70Q63Txiy6uPrK2AYCTJL/a1RKZxGkI4KD/cQN5TorTx2d33O8o7d
	 Oz3o4gqoi4WtOF2sduUu13VhBik75Sf/l3PHGiDJ8ooqMo4Gt/vTAt7an2x3jbfG8uPsY
	 t2Gszxlku2mTQrMwNjsMJYlrRAiVrDrrCrSRuLIRa7FJni8uB1ZhiWJEKc3aHU9BExA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491604;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=M0BTTaYx2P2jLHlzg6rtghDfNc0LeT7e+66YmceAZM8=;
	b=iRITXFtGRuS54rGV+HZDrjBckqDyGz3FIFkbXLpfPZATJM0OjvOvxD0lxMoQPIQVn8vc
	 FMmR6ZK6nuxr9oykgb2hIqMrGUH3xV6QAmDCOFjLZy4D7BM5Mdyc0zEAWV1dkjcIeykCJ
	 WlNJbGgUbH15pJVQIPsMdue+u5QFJyCxZ3/erxiUjtg6HGTCqTR0HUJ6Pm1SS4C0me/eA
	 cKpmZwspNipVmWOois7y+ciMPncbF6BQXja7q3jQqgDbONV4413qki+dsyoIhm4RXLQMg
	 tcGi4jeOF+6+Om+fmHY8/0SRVC6tGKpp/WpK3gngqRTbuge08ndN1lSkAtTUiwhcybA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eHSk3cbd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=acnkQr+A;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22079606A31F
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 17:26:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22079606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eHSk3cbd;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=acnkQr+A
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5Gm7si3209009
	for <netdev@vger.kernel.org>; Sat, 5 Dec 2026 17:26:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=M0BTTaYx2P2jLHlzg6rtgh
	DfNc0LeT7e+66YmceAZM8=; b=eHSk3cbdM1lOustx2mtECKDjcUz9R74Q5GuYnK
	OmZ5rmuJ1J4gpzsy07WXrGSs9rlz9K0fH2ZLCIQIYiyZA+pjNbfzxSfczBHCKIK6
	Ed/5+/HPAJwxQFzRimz1fPmB08Itwek+sW2gOF38AZ28bAV89uoKPcYbRh95UMXh
	7Sktsw4QsXBWZznPtkrCdHn9sYBrU9NgPlVDQcS186Lw3Bu14xsBoTkw5XjBGsmG
	2L6ibbfbH0YcegeqncdGFPiD4UgDqlqOWe2aKW2ToIzHxkIUPTbUjwd3Sot8FKh6
	ikGZLh7s0w3ZFk+VTpK6pee7PgaQfCd6hCVbX/2Zf0jSVtPQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjh1h7p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 17:26:43 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f26dd2165so549681285a.3
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 09:26:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796491602; x=1797096402; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=M0BTTaYx2P2jLHlzg6rtghDfNc0LeT7e+66YmceAZM8=;
        b=acnkQr+A8xArAs3zhghPhKLuAGIhQXCm2+JJ2TRtSdtEyhIGSS8Q2lVVHbKRwwfxI9
         Cym7R72Yk1wV9ky/P2/8t3lbxXwMctPa/IqM2JL1mw1ZuH5FybuVRDg1dS9gx+pXszEV
         UoCGbfgYw6VNXvj5JVxRpyoYe06CH75g2MwWstQ06FvhU6MWtwzYgq49U9uy8G+HKC2N
         URS84/5QPmNgR2WBE0aHaPyd/k0T2BRssQ25mjllck7QY0J5VcKcY4TIl0fiKdIluYpo
         WBsMkhjoK0S9tg07FiBf0WG3pr7cQYnthH9aKC9itDCTFC9x+skidQBfTvBvbCsx9DxO
         oAzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491602; x=1797096402;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=M0BTTaYx2P2jLHlzg6rtghDfNc0LeT7e+66YmceAZM8=;
        b=bBJZmBiLn1GCeFRPO0xvoIsXhbTqCxPTAkn8qFj2VtK85udw9/NNbLfnXaw129/BNg
         Q25FtCS3BnJBDPoIpCa7kOIhCl8f7ne6wXSOni6gvazw4X7SmKcniEOq1h/Ra4dLW3HJ
         pmezYUhKDnx+2+dK6fgB/LikVlWpFC5HND0Yum0FLlEW79hyYHzvoXb7GV8KUTVwgoMY
         lrqNMWNP9fwQzm3Yf4QKAx9xMONpZ1p/k/4ycMPiNr03WzwNV7c3XDy7y6/Qw8DMSFW3
         evUFk1L1E3xJKg1P5tJ1wBOr6TtNjH9BP9PwPgPtLoevF5abrcRNVYvB0UZqJ1mlDPnP
         4ilA==
X-Gm-Message-State: APuU4Z9+tJqe7V6NuEwRlHdtiHeyypZJhTLQ0mH401UvVsQdaHtfw0BJ
	kubLbw3UR1QQprpGLYUaN0nRGaZOMV0g3vCNqqSdT0UwfLOyGCsGT1I4viVOmXjp77n+Jw11Rtm
	UlWug466G3tuK7WSEtVTDENzIHyjxx4lSOxTwCqw72SlscklssIl2QH7VSZ8=
X-Gm-Gg: AZFdTZdiSr83pXaFeXd16yy0d2zaxozraVC7jBiPo55IREbmQd1DToant+6uxCnjuJI
	83YkdCqaEOxgmJc3cdKeHVSWMybknflUWWNMF9iIvkhJ8Q6R/43BOj8drK8ASglcdY4cMd4v7ec
	pKiLwJnQLIKF1AazcFYgjwqvUBosAv0JTAb4s6ZHTNmYEcw9X2JVWjMOZacP/O4jiYYd9T1Sd39
	cfPxRM/rx/bhNdqMNeYHDdB7ZyZdoNGKgjTZjtI5edQpkwko9L29qOI3CnTZUOXpRV6cjclgh86
	qCaCapjWvfGfvK3894mTKNnE95C4wD15r0n4M9pwn1ADaoudbnoTGxZh1u6j32b3e1b++xCeg++
	7KZuKRjlxHCi5u1aUnFgIj88ldXgKqbFnNWQUwkoLVauXtR2rGcudoknueYK9aZ8=
X-Received: by 2002:a05:620a:44d6:b0:93f:11ee:ba5f with SMTP id af79cd13be357-94a82f410a2mr896375485a.79.1796491602039;
        Sat, 05 Dec 2026 09:26:42 -0800 (PST)
X-Received: by 2002:a05:620a:44d6:b0:93f:11ee:ba5f with SMTP id af79cd13be357-94a82f410a2mr896372185a.79.1796491601483;
        Sat, 05 Dec 2026 09:26:41 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00890bcsm230502835e9.7.2026.12.05.09.26.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:26:40 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Sat, 05 Dec 2026 18:26:11 +0100
Subject: [PATCH net] net: stmmac: do not toggle RX VLAN offload while
 running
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
Message-Id: <20261205-stmmac-do-not-flip-vlan-offload-v1-1-5b3fa52c306b@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3NUQrDIAwA0KtIvhuolgrzKmMfmcYtYE1RKYXSu
 w/2LvAu6NyEOwRzQeNDumiFYOxkIH6pfhglQTDgZuetm1fsY9soYlKsOjAX2fEoVFFzLkoJvV3
 oESn5ZX3DZGBvnOX8D0+oPOB13z+WMtsrdgAAAA==
X-Change-ID: 20261205-stmmac-do-not-flip-vlan-offload-613a9cad635b
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Lai Peter Jun Ann <jun.ann.lai@intel.com>
Cc: netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA2OSBTYWx0ZWRfX2BJZgwUJQkZl
 bpI61k7NPVH2ANt+tJZJpik+p60JT0yjya1k47kP3qKY51hOHSTnBDumOFUMdr4y8ptK1boP433
 JyGLse5NvdcEjA8JknAXlkwpOjfSejbOKxm2P7FzsgmgMuo5LpR72fwWEAejNn/0HQDuLb1vLsQ
 L6hUDvwlioHFUQD42sdkPNkKZoHLtBD/XVGWBW+DkiYtt1WAfGduXBOVXuSEdlt4L8hHKHpcg2y
 b2ijCcLPqF3vPoAbTPrsJKi6NaVNYGRKJU0/zem+mVh7oZxAzBz7zHV6xv79gb2Q4ZaFgpJ2MCP
 sh28vHCh5A/n8us2Fucp3T6ePQjEm7SyTc+Nu9FFfx8Nny68T3+z+GmsWVsCWtyrkQ6rmxcfmwW
 7+ikTfFEskcZdPPCZ6XHcFy3L7yLTncIflVXlmc9QX9uttBKOX2CbxoJyJut1AUeUFwcfABOZCy
 +9QouFzgblUj1DjSw8g==
X-Authority-Analysis: v=2.4 cv=NYpzRGD4 c=1 sm=1 tr=0 ts=6b144953 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=RN5EJlvXaMzx-Mg2h5AA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: ats2AUtH6TFdYzw5hLI4wyBxWb618wAH
X-Proofpoint-GUID: ats2AUtH6TFdYzw5hLI4wyBxWb618wAH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA2OSBTYWx0ZWRfXy0Kp5w4aN/0M
 UNrWWxboCuEjnBZn+obyGQI5Ijmxh4KvMrAPTA7idu721Rtkc4/ugE3hgmQMPgvkmZj4tlsnvnw
 tj+yuNBgz6QMHMIX5lABrThWpl84CBU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0
 adultscore=0 priorityscore=1501 phishscore=0 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050069

The RX VLAN offload mode is consumed by the receive path: stmmac_rx()
and stmmac_dispatch_skb_zc() use hw_vlan_en to decide whether to take
the VLAN tag from the RX descriptor, and the software stripping path
uses the advertised RX VLAN feature bits.

stmmac_set_features() changes that state at runtime, while RX NAPI can
run concurrently. A frame received with one setting can therefore be
processed after the setting has changed, which may lose a tag that was
stripped or duplicate a tag that is still in the frame. The MAC register
update also cannot be made atomic with respect to frames already in
flight without stopping RX DMA and flushing the descriptor rings.

Since this is an RX offload mode change and there is no cheap way to
synchronize it with the receive path, only allow it while the interface
is down. Mask the RX VLAN feature bits back to their currently advertised
state in stmmac_fix_features() when the device is running, so
ndo_set_features() never changes the mode under a live RX path. A request
made while the interface is running is ignored and is not deferred to the
next open; userspace must bring the interface down to change the RX VLAN
offload.

Fixes: 750011e239a5 ("net: stmmac: Add support for HW-accelerated VLAN stripping")
Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
---
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index d32d3e7b1b8c..b978e64399d4 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -6371,6 +6371,8 @@ static netdev_features_t stmmac_fix_features(struct net_device *dev,
 					     netdev_features_t features)
 {
 	struct stmmac_priv *priv = netdev_priv(dev);
+	netdev_features_t vlan_rx = NETIF_F_HW_VLAN_CTAG_RX |
+				    NETIF_F_HW_VLAN_STAG_RX;
 
 	if (priv->plat->rx_coe == STMMAC_RX_COE_NONE)
 		features &= ~NETIF_F_RXCSUM;
@@ -6393,6 +6395,15 @@ static netdev_features_t stmmac_fix_features(struct net_device *dev,
 			features &= ~NETIF_F_HW_VLAN_STAG_RX;
 	}
 
+	/* The RX VLAN mode cannot be changed while RX is running: frames
+	 * received under the old mode might otherwise be processed with the
+	 * new one. Keep the current mode and defer the change until the
+	 * interface is down.
+	 */
+	if (netif_running(dev) &&
+	    (features & vlan_rx) != (dev->features & vlan_rx))
+		features = (features & ~vlan_rx) | (dev->features & vlan_rx);
+
 	return features;
 }
 

---
base-commit: e9d78fc6741ac06d438cf64e314c28e57014432a
change-id: 20261205-stmmac-do-not-flip-vlan-offload-613a9cad635b

Best regards,
-- 
Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

