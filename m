Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797960152;
	b=4XkiD2k2uDr+N3gW3fj/WOS3E1eetPTwRJuVeR4iUsPDJL4aKeA5GyCQHboi75ZuppnO
	 0W1QQZXTwwhhUKieV9c7fl+siUQVcM5igmBHwLqxb6O+w+KWUAfQg6fuOhiKeNS9EljP5
	 iKn8lvnNofhOBIz1tcjVcG5T3C7A0n7VlaUAkNzgB7CUcN64gyDmcJjRVkWzjP0in4z63
	 ngofjlBB9KabhQIm6VHs/21KqlX2ZQok/M6yU8kcrZYeS5hALFDbrY257oOj7Vh1pZUWN
	 fqMwPnX48trklS4lIl42vaUMIky1F4qeVvRTAy3Y4Zj455LM7VAqUGT5AagaH17Nzrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797960152;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ClPQe/yLwwjae7d/hgV3Gz1AQ+9neyTFRg/1CUc7t+Y=;
	b=McR/tPuAx4C6jeL76AqiMQlkXvcT3pH8TgMuFvfKXnmatEwHXJJVZsBZX8N8RHMOYWB/
	 GNi6G1xZ5f/0Ia+Iky9M8H9M5BbjVelkobBO6cyBly6ZkZc0byiVZGhM69Tn9U4xaG4bz
	 7G4AkzFfP6lm2xevtIPwiGsJ+RaIhPh9EPY2cxML844k8YUgFjZO5kXqSm0SqRbyBgJoI
	 ujHZMF2RDdv0D6cE5fWQDrQid5uPXAYYiMYnloTkyZeCCpm787G1VsbusJNMQngHfU+Bx
	 qLkhTPlnF57AOx3nw2CrmPnEu+phGrtz1mne5FuQPtVafNigbSHvBPn6b8p4ooxGeJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AAA3F654;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QdlRrvz0;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF0AA606A33C
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 17:22:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF0AA606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AAA3F654;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QdlRrvz0
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMH4Z2H833705
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 17:22:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ClPQe/yLwwjae7d/hgV3Gz1AQ+9neyTFRg/1CUc7t+Y=; b=AAA3F654A47oUp7t
	vG0lWqPTKt4Wr1jFotcUs2M9ix2/t445rGJNj2u//TSjiQCRTqLGV4PG09I3+Du3
	n45+KZxOKfAgSyZAhNZ6TME4s9UE0nNenYtrnAhONvghBp7eBwlHhiPBgJycbd72
	KWW8yGtXYkTecMtrh7el08D3QphoVoJJmx/bgHnJ2YBVq5wVqCI1qO680nZfGPWm
	xlCBPe3vKGXXkAdn98rNuyo+mIZa+m4s/J+DE9j1L1T/yf+VRnY8bindXIaUV4cw
	1XIMEh4uGYor+o5XwQGH7RR1I1zobnwhZFm8tG9BscgDS87WqaqfJvQ2cFeM9RL4
	1FexdQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqm1tj8md-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 17:22:30 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b57ee0749fso922972a91.1
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 09:22:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797960150; x=1798564950; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ClPQe/yLwwjae7d/hgV3Gz1AQ+9neyTFRg/1CUc7t+Y=;
        b=QdlRrvz0TaKGWvbEqoILBtzEdzhJ4ctpxhTNg4F4THE+52ZDb44lFjnHMSV4jYPiuK
         O7wvkgF9KfTvUkmDLELb9+hxzd8IljMKORHcuHNp27P6UhKw10LtaTMKd5pYQ/3BTUfi
         lBENO66iclY2ig5VCEgDr28v+gZwyPKGemhVAaluH+lv/TvOJgAFPOciUFUJWEC244Yf
         4Av88/9cJU7tg/FAvIrpyRrPRYokPjBe3BicWzIgXkwv1iB8NRJlvHXGVptszfSIxQu0
         0R/SCXeQfPaaqEdQk4GKB/PM03O0iLS4qI/xt5y+RPxz3am26Wr41YZHIyMrgox+bPVE
         KplQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797960150; x=1798564950;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ClPQe/yLwwjae7d/hgV3Gz1AQ+9neyTFRg/1CUc7t+Y=;
        b=VKvi7JweIbd7XoieWcDWzeN8oyGTObdQmDj5bcAEihhUqL21C1pgu4pj72rqyeTbxT
         WXWNyCOKrOzsXD5wA0XvW3+IT2lRgKPExaNXOr0NrdHKCdvHpYQoJH6Dr7Jo0rptuqn2
         noP3XdERF06C9pt3ZIOpbt/zW8AMAij8fuOcwgW6G/4jlzYxGz5dGMtBWhju1MrDrEkG
         wUzcnsXOfYrBICafvcs/79NPcfYYV+zHyfiz9vthUulmt4hzKYAVTAR0nJtnnBkMGwHc
         BJNHJVlHiYs3IsYO4ZyFHsYAxFrs5zOCGfRlZSSurVf8NE6sx0VOrnOZHC+TCv/7PiZu
         lzNA==
X-Gm-Message-State: AB4q+uGDTlA3+mx5Kuo+voz8cB4FC60bxkaOcXcwlnwXwx7LtcAi8Qmv
	4drDa6h+xf97G42LE/ZeYZXGhGQR0VDmd09tQknS8v0I2jrPBWO216eb8Xo4HbQdHTihTxXKiJH
	iF4timAo2Gb+hHLZcHRy47YVH4ttNVIniMf8OyLcLOLK/rnnTdn5Ez/dRDmo=
X-Gm-Gg: AZFdTZfI0NO6Ijd3qr+hUIpFhgYLlKkZQNrxAv8wLdBK8voYkOg7rGE9GUW2M6n4LPR
	JIiIKVSwN1MaKBeq+tXxrcwLglHVja00c20InSrjDDlAiw/0aeFTEQXJNMFns8HX8A8YwtDrz5K
	UNUdcspe1VjBA8rlZRFY6gAcm9Rb9ZTr+NT8RtSefDIrOPKy6BdLpxhIBlvxEFUAOeJAQEHcbvC
	iwAKWABnvIKNE532qmWl8ljCSR2Lrj4KUlgkIPlavH06QSE0vKkpmMqlbEUgt2qrNzzqD3uQSp+
	gR3p1cpIyGXpJYtmxjJnUVx675qOQyc6mssPE29Ckcj+OFvrDi5kjNQCsBDDCKgnWpMtS93MFIZ
	N3+zPTbhJxUWSqnVBESZdzMaJPXX383qO2NuaxA4g5KMXbzrZEI3xpCDYsl3F5ujqdM2YGfedzP
	slqrKN2dQMo3gjNA==
X-Received: by 2002:a17:90b:4c92:b0:3bb:ad97:4c25 with SMTP id 98e67ed59e1d1-3bbbbbd0e86mr2469420a91.67.1797960149189;
        Tue, 22 Dec 2026 09:22:29 -0800 (PST)
X-Received: by 2002:a17:90b:4c92:b0:3bb:ad97:4c25 with SMTP id 98e67ed59e1d1-3bbbbbd0e86mr2469385a91.67.1797960148586;
        Tue, 22 Dec 2026 09:22:28 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6afbecfesm14187433a91.17.2026.12.22.09.22.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:22:28 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 22:49:57 +0530
Subject: [PATCH RFC net-next v2 11/11] net: stmmac: qcom-ethqos: Add
 Qualcomm Nord support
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
Message-Id: <20261222-qcom_xpcs_nord_emac-v2-11-8c0578d96f8a@oss.qualcomm.com>
References: <20261222-qcom_xpcs_nord_emac-v2-0-8c0578d96f8a@oss.qualcomm.com>
In-Reply-To: <20261222-qcom_xpcs_nord_emac-v2-0-8c0578d96f8a@oss.qualcomm.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Serge Semin <fancer.lancer@gmail.com>, Andrew Lunn <andrew@lunn.ch>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Richard Cochran <richardcochran@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Giuseppe Cavallaro <peppe.cavallaro@st.com>,
        Jose Abreu <joabreu@synopsys.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        Eric Dumazet <edumazet@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
        Eric Dumazet <edumazet@kernel.org>
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>,
        Jitendra Vegiraju <jitendra.vegiraju@broadcom.com>,
        linux-rockchip@lists.infradead.org,
        bcm-kernel-feedback-list@broadcom.com,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797960026; l=12979;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=BN+2nwhCr/I6GGXB09+ky1ip2lPzNKgEwWlUrk5pHZk=;
 b=/gYomwim/mRacSDR1CsAnVZbtRmblYE8Ecjzq6DfaaJaCpdc+578Ibaq1WlMW8rcaib5K7o87
 MjyMfdEGpZBAqX6VJOqSXTSfLX16aV3+qILC/GRlOUPHxzZ76Fic95a
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA1MyBTYWx0ZWRfX3MgL63E6b4oe
 h5Yx6x7/ielxyfs7vsAM5GJR64G/HCE2QlmNmxi5skkPWtcNWiOc5MqwZa+8xDScOe8gD4U4Q8f
 S3n5zQNf07/W7q6wvH6InCK+X/bKpLc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA1MyBTYWx0ZWRfX8jD1HvyVH+Rx
 CKWJK5iOLKTHmQgQJ6K/oxfvVlOJPSR4/kJX2QViRsK2P5FuqkS75XPesHKjKdkYffceNGlehmw
 igJeIByWEazP7mbBgU2joZXpWv5cjN+7f7ONegVRrNGTsxcqECzOQOD8De6STQYFS6ip1iOWj1E
 iB3zj3BJbaSmObLh8YKxu1L+LMqWE+uBWj+winDmeHsf6mYScQVE9/KAiM5i9+8Ex6aY7m9nEOD
 +PNA88IM0AIdJirWkNy+ASmGiZtQ6rMfHzdWrlNKojLed40wQ27Alw5/KYdOqoRE/FkYxYILufi
 vt3e9Wo9gvYUqEKhRKzZPA3E5d8D8s6z6y7LpgXSbJPT30Z81UTGBUOyLvgEfvBSmTvdpQRrVAF
 Rq04dflAlgx6YWoXK/YrHip26oPRT5kUq3FgOopjrdbKGE3qLX06a0ixQQRC6AKDl2R++bPdZhU
 RVJ4cc1O+yiT3DU5mYA==
X-Authority-Analysis: v=2.4 cv=FpuQbGrq c=1 sm=1 tr=0 ts=6b2ab1d6 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=W1Kl1fOvpwHinUpCIZkA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: dhQS1zDbQbJGRKCnDxo7B3oXGhBML2xd
X-Proofpoint-ORIG-GUID: dhQS1zDbQbJGRKCnDxo7B3oXGhBML2xd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_05,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 bulkscore=0 adultscore=0 malwarescore=0
 spamscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220053

Qualcomm Nord provides two ETHQOS controllers based on the Synopsys
DesignWare 25GMAC IP.

The Nord integration uses platform-specific MTL queue, DMA channel and
timestamp register addresses. Add the Nord platform data, describe its
register layout and configure the wrapper for the negotiated USXGMII
speed.

Add the platform-specific loopback control needed while the MAC is being
initialized, and configure the Ethernet SerDes for USXGMII.

Disable EEE since it results in an unstable datapath with the AQR113C
PHY on the Nord RRD platform.

Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
 .../ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c    | 182 ++++++++++++++++++++-
 1 file changed, 177 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
index 8ae1fe3beffd..11fe754de03b 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
@@ -24,8 +24,14 @@
 #define RGMII_IO_MACRO_CONFIG2		0x1C
 #define RGMII_IO_MACRO_DEBUG1		0x20
 #define EMAC_SYSTEM_LOW_POWER_DEBUG	0x28
+#define RGMII_IO_MACRO_SCRATCH_2	0x44
 #define EMAC_WRAPPER_SGMII_PHY_CNTRL1	0xf4
 
+#define RGMII_IO_MACRO_BYPASS			0x16C
+#define EMAC_WRAPPER_SGMII_PHY_CNTRL0		0x170
+#define EMAC_WRAPPER_SGMII_PHY_CNTRL1_V4	0x174
+#define EMAC_WRAPPER_USXGMII_MUX_SEL		0x1D0
+
 /* RGMII_IO_MACRO_CONFIG fields */
 #define RGMII_CONFIG_FUNC_CLK_EN		BIT(30)
 #define RGMII_CONFIG_POS_NEG_DATA_SEL		BIT(23)
@@ -33,6 +39,7 @@
 #define RGMII_CONFIG_GPIO_CFG_TX_INT		GENMASK(19, 17)
 #define RGMII_CONFIG_MAX_SPD_PRG_9		GENMASK(16, 8)
 #define RGMII_CONFIG_MAX_SPD_PRG_2		GENMASK(7, 6)
+#define RGMII_CONFIG_MAX_SPD_PRG_2_V4		GENMASK(9, 6)
 #define RGMII_CONFIG_INTF_SEL			GENMASK(5, 4)
 #define RGMII_CONFIG_BYPASS_TX_ID_EN		BIT(3)
 #define RGMII_CONFIG_LOOPBACK_EN		BIT(2)
@@ -78,6 +85,27 @@
 #define RGMII_CONFIG2_RX_PROG_SWAP		BIT(7)
 #define RGMII_CONFIG2_DATA_DIVIDE_CLK_SEL	BIT(6)
 #define RGMII_CONFIG2_TX_CLK_PHASE_SHIFT_EN	BIT(5)
+#define RGMII_CONFIG2_MODE_EN_VIA_GMII		BIT(21)
+#define RGMII_CONFIG2_MAX_SPD_PRG_3		GENMASK(20, 17)
+
+/* RGMII_IO_MACRO_SCRATCH_2 fields */
+#define RGMII_SCRATCH2_MAX_SPD_PRG_4		GENMASK(5, 2)
+#define RGMII_SCRATCH2_MAX_SPD_PRG_5		GENMASK(9, 6)
+#define RGMII_SCRATCH2_MAX_SPD_PRG_6		GENMASK(13, 10)
+
+/* EMAC_WRAPPER_SGMII_PHY_CNTRL0 fields */
+#define SGMII_PHY_CNTRL0_2P5G_1G_CLK_SEL	GENMASK(6, 5)
+
+/* EMAC_WRAPPER_SGMII_PHY_CNTRL1_V4 fields */
+#define SGMII_PHY_CNTRL1_USXGMII_GMII_MASTER_CLK_MUX_SEL	BIT(4)
+#define SGMII_PHY_CNTRL1_RGMII_SGMII_CLK_MUX_SEL		BIT(0)
+
+/* RGMII_IO_MACRO_BYPASS fields */
+#define RGMII_BYPASS_EN				BIT(0)
+
+/* EMAC_WRAPPER_USXGMII_MUX_SEL fields */
+#define USXGMII_CLK_BLK_GMII_CLK_BLK_SEL	BIT(1)
+#define USXGMII_CLK_BLK_CLK_EN			BIT(0)
 
 /* EMAC_WRAPPER_SGMII_PHY_CNTRL1 bits */
 #define SGMII_PHY_CNTRL1_SGMII_TX_TO_RX_LOOPBACK_EN	BIT(3)
@@ -97,14 +125,19 @@ struct ethqos_emac_driver_data {
 	bool rgmii_config_loopback_en;
 	bool has_emac_ge_3;
 	u8 dma_addr_width;
+	u32 flags;
 	const char *link_clk_name;
-	struct dwmac4_addrs dwmac4_addrs;
+	union {
+		struct dwmac4_addrs dwmac4_addrs;
+		struct dwxgmac_addrs dwxgmac_addrs;
+	};
 	void (*set_sgmii_loopback)(struct qcom_ethqos *ethqos, bool enable);
 	/* Fixed PTP reference clock rate, used on SCMI platforms where
 	 * firmware does not implement the clock protocol allowing linux to
 	 * query it.
 	 */
 	unsigned long ptp_clk_rate;
+	enum dwmac_core_type core_type;
 	int (*setup)(struct qcom_ethqos *ethqos,
 		     struct plat_stmmacenet_data *plat_dat);
 };
@@ -207,6 +240,18 @@ qcom_ethqos_set_sgmii_loopback(struct qcom_ethqos *ethqos, bool enable)
 		      EMAC_WRAPPER_SGMII_PHY_CNTRL1);
 }
 
+static void
+qcom_ethqos_set_sgmii_loopback_nord(struct qcom_ethqos *ethqos, bool enable)
+{
+	if (ethqos->phy_mode != PHY_INTERFACE_MODE_USXGMII)
+		return;
+
+	rgmii_updatel(ethqos,
+		      SGMII_PHY_CNTRL1_SGMII_TX_TO_RX_LOOPBACK_EN,
+		      enable ? SGMII_PHY_CNTRL1_SGMII_TX_TO_RX_LOOPBACK_EN : 0,
+		      EMAC_WRAPPER_SGMII_PHY_CNTRL1_V4);
+}
+
 static void ethqos_set_func_clk_en(struct qcom_ethqos *ethqos)
 {
 	rgmii_setmask(ethqos, RGMII_CONFIG_FUNC_CLK_EN, RGMII_IO_MACRO_CONFIG);
@@ -231,6 +276,7 @@ static const struct ethqos_emac_driver_data emac_v2_3_0_data = {
 	.num_rgmii_por = ARRAY_SIZE(emac_v2_3_0_por),
 	.rgmii_config_loopback_en = true,
 	.has_emac_ge_3 = false,
+	.core_type = DWMAC_CORE_GMAC4,
 	.setup = ethqos_hlos_setup,
 };
 
@@ -248,6 +294,7 @@ static const struct ethqos_emac_driver_data emac_v2_1_0_data = {
 	.num_rgmii_por = ARRAY_SIZE(emac_v2_1_0_por),
 	.rgmii_config_loopback_en = false,
 	.has_emac_ge_3 = false,
+	.core_type = DWMAC_CORE_GMAC4,
 	.setup = ethqos_hlos_setup,
 };
 
@@ -265,6 +312,7 @@ static const struct ethqos_emac_driver_data emac_v3_0_0_data = {
 	.num_rgmii_por = ARRAY_SIZE(emac_v3_0_0_por),
 	.rgmii_config_loopback_en = false,
 	.has_emac_ge_3 = true,
+	.core_type = DWMAC_CORE_GMAC4,
 	.dwmac4_addrs = {
 		.dma_chan = 0x00008100,
 		.dma_chan_offset = 0x1000,
@@ -299,6 +347,7 @@ static const struct ethqos_emac_driver_data emac_v4_0_0_data = {
 	.rgmii_config_loopback_en = false,
 	.has_emac_ge_3 = true,
 	.link_clk_name = "phyaux",
+	.core_type = DWMAC_CORE_GMAC4,
 	.set_sgmii_loopback = qcom_ethqos_set_sgmii_loopback,
 	.dma_addr_width = 36,
 	.dwmac4_addrs = {
@@ -323,6 +372,7 @@ static const struct ethqos_emac_driver_data emac_v4_0_0_data = {
 static const struct ethqos_emac_driver_data emac_v4_0_0_scmi_data = {
 	.has_emac_ge_3 = true,
 	.dma_addr_width = 36,
+	.core_type = DWMAC_CORE_GMAC4,
 	.ptp_clk_rate = 230400000,
 	.set_sgmii_loopback = qcom_ethqos_set_sgmii_loopback,
 	.dwmac4_addrs = {
@@ -344,6 +394,32 @@ static const struct ethqos_emac_driver_data emac_v4_0_0_scmi_data = {
 	.setup = ethqos_scmi_setup,
 };
 
+static const struct ethqos_emac_por emac_nord_por[] = {
+	{ .offset = RGMII_IO_MACRO_CONFIG,    .value = 0x00C04D03 },
+	{ .offset = SDCC_HC_REG_DLL_CONFIG,   .value = 0x2004642C },
+	{ .offset = RGMII_IO_MACRO_CONFIG2,   .value = 0x00222060 },
+	{ .offset = RGMII_IO_MACRO_SCRATCH_2, .value = 0x4c },
+};
+
+static const struct ethqos_emac_driver_data emac_nord_data = {
+	.rgmii_por = emac_nord_por,
+	.num_rgmii_por = ARRAY_SIZE(emac_nord_por),
+	.dma_addr_width = 40,
+	.flags = STMMAC_FLAG_EEE_DISABLE,
+	.link_clk_name = "phyaux",
+	.core_type = DWMAC_CORE_XGMAC,
+	.set_sgmii_loopback = qcom_ethqos_set_sgmii_loopback_nord,
+	.setup = ethqos_hlos_setup,
+	.dwxgmac_addrs = {
+		.dma_even_chan_base = 0x00008500,
+		.dma_odd_chan_base  = 0x00008580,
+		.dma_chan_offset    = 0x00001000,
+		.mtl_chan_base      = 0x00008000,
+		.mtl_chan_offset    = 0x00001000,
+		.timestamp_base     = 0x00007000,
+	},
+};
+
 static int ethqos_dll_configure(struct qcom_ethqos *ethqos)
 {
 	struct device *dev = &ethqos->pdev->dev;
@@ -524,6 +600,92 @@ static int ethqos_rgmii_macro_init(struct qcom_ethqos *ethqos, int speed)
 	return 0;
 }
 
+static void
+ethqos_fix_mac_speed_usxgmii(void *bsp_priv, phy_interface_t interface,
+			     int speed, unsigned int mode)
+{
+	struct qcom_ethqos *ethqos = bsp_priv;
+	unsigned int i;
+
+	for (i = 0; i < ethqos->data->num_rgmii_por; i++)
+		rgmii_writel(ethqos, ethqos->data->rgmii_por[i].value,
+			     ethqos->data->rgmii_por[i].offset);
+
+	ethqos_set_func_clk_en(ethqos);
+
+	rgmii_updatel(ethqos, RGMII_BYPASS_EN, RGMII_BYPASS_EN,
+		      RGMII_IO_MACRO_BYPASS);
+	rgmii_updatel(ethqos, RGMII_CONFIG2_MODE_EN_VIA_GMII, 0,
+		      RGMII_IO_MACRO_CONFIG2);
+	rgmii_updatel(ethqos, SGMII_PHY_CNTRL0_2P5G_1G_CLK_SEL,
+		      FIELD_PREP(SGMII_PHY_CNTRL0_2P5G_1G_CLK_SEL, 1),
+		      EMAC_WRAPPER_SGMII_PHY_CNTRL0);
+	rgmii_updatel(ethqos, SGMII_PHY_CNTRL1_RGMII_SGMII_CLK_MUX_SEL, 0,
+		      EMAC_WRAPPER_SGMII_PHY_CNTRL1_V4);
+	rgmii_updatel(ethqos, SGMII_PHY_CNTRL1_USXGMII_GMII_MASTER_CLK_MUX_SEL,
+		      SGMII_PHY_CNTRL1_USXGMII_GMII_MASTER_CLK_MUX_SEL,
+		      EMAC_WRAPPER_SGMII_PHY_CNTRL1_V4);
+
+	rgmii_updatel(ethqos, USXGMII_CLK_BLK_GMII_CLK_BLK_SEL |
+		      USXGMII_CLK_BLK_CLK_EN, 0,
+		      EMAC_WRAPPER_USXGMII_MUX_SEL);
+
+	switch (speed) {
+	case SPEED_10000:
+		rgmii_updatel(ethqos, USXGMII_CLK_BLK_GMII_CLK_BLK_SEL,
+			      USXGMII_CLK_BLK_GMII_CLK_BLK_SEL,
+			      EMAC_WRAPPER_USXGMII_MUX_SEL);
+		break;
+	case SPEED_5000:
+		rgmii_updatel(ethqos, SGMII_PHY_CNTRL0_2P5G_1G_CLK_SEL, 0,
+			      EMAC_WRAPPER_SGMII_PHY_CNTRL0);
+		rgmii_updatel(ethqos, RGMII_CONFIG_MAX_SPD_PRG_2_V4,
+			      FIELD_PREP(RGMII_CONFIG_MAX_SPD_PRG_2_V4, 3),
+			      RGMII_IO_MACRO_CONFIG);
+		rgmii_updatel(ethqos, RGMII_CONFIG2_MAX_SPD_PRG_3,
+			      FIELD_PREP(RGMII_CONFIG2_MAX_SPD_PRG_3, 3),
+			      RGMII_IO_MACRO_CONFIG2);
+		break;
+	case SPEED_2500:
+		rgmii_updatel(ethqos, SGMII_PHY_CNTRL0_2P5G_1G_CLK_SEL, 0,
+			      EMAC_WRAPPER_SGMII_PHY_CNTRL0);
+		rgmii_updatel(ethqos, RGMII_CONFIG_SGMII_CLK_DVDR,
+			      FIELD_PREP(RGMII_CONFIG_SGMII_CLK_DVDR, 3),
+			      RGMII_IO_MACRO_CONFIG);
+		rgmii_updatel(ethqos, RGMII_SCRATCH2_MAX_SPD_PRG_4,
+			      FIELD_PREP(RGMII_SCRATCH2_MAX_SPD_PRG_4, 3),
+			      RGMII_IO_MACRO_SCRATCH_2);
+		rgmii_updatel(ethqos, RGMII_SCRATCH2_MAX_SPD_PRG_5, 0,
+			      RGMII_IO_MACRO_SCRATCH_2);
+		break;
+	case SPEED_1000:
+	case SPEED_100:
+		rgmii_setmask(ethqos, RGMII_CONFIG2_RGMII_CLK_SEL_CFG,
+			      RGMII_IO_MACRO_CONFIG2);
+		if (speed == SPEED_100) {
+			rgmii_updatel(ethqos, RGMII_CONFIG_MAX_SPD_PRG_2_V4,
+				      FIELD_PREP(RGMII_CONFIG_MAX_SPD_PRG_2_V4,
+						 8),
+				      RGMII_IO_MACRO_CONFIG);
+			rgmii_updatel(ethqos, RGMII_CONFIG2_MAX_SPD_PRG_3,
+				      FIELD_PREP(RGMII_CONFIG2_MAX_SPD_PRG_3, 8),
+				      RGMII_IO_MACRO_CONFIG2);
+			rgmii_updatel(ethqos, RGMII_SCRATCH2_MAX_SPD_PRG_6,
+				      FIELD_PREP(RGMII_SCRATCH2_MAX_SPD_PRG_6, 1),
+				      RGMII_IO_MACRO_SCRATCH_2);
+		}
+		break;
+	case SPEED_10:
+		rgmii_setmask(ethqos, RGMII_CONFIG2_RGMII_CLK_SEL_CFG,
+			      RGMII_IO_MACRO_CONFIG2);
+		break;
+	default:
+		dev_err(&ethqos->pdev->dev,
+			"unsupported USXGMII speed %d\n", speed);
+		break;
+	}
+}
+
 static void ethqos_fix_mac_speed_rgmii(void *bsp_priv,
 				       phy_interface_t interface, int speed,
 				       unsigned int mode)
@@ -643,7 +805,8 @@ static int qcom_ethqos_serdes_powerup(struct net_device *ndev, void *priv)
 		return ret;
 
 	if (ethqos->phy_mode == PHY_INTERFACE_MODE_SGMII ||
-	    ethqos->phy_mode == PHY_INTERFACE_MODE_2500BASEX) {
+	    ethqos->phy_mode == PHY_INTERFACE_MODE_2500BASEX ||
+	    ethqos->phy_mode == PHY_INTERFACE_MODE_USXGMII) {
 		ret = phy_set_mode_ext(ethqos->serdes_phy, PHY_MODE_ETHERNET,
 				       ethqos->phy_mode);
 		if (ret)
@@ -686,7 +849,8 @@ static int ethqos_mac_finish_serdes(struct net_device *ndev, void *priv,
 	ethqos->phy_mode = interface;
 
 	if (interface == PHY_INTERFACE_MODE_SGMII ||
-	    interface == PHY_INTERFACE_MODE_2500BASEX)
+	    interface == PHY_INTERFACE_MODE_2500BASEX ||
+	    interface == PHY_INTERFACE_MODE_USXGMII)
 		ret = phy_set_mode_ext(ethqos->serdes_phy, PHY_MODE_ETHERNET,
 				       interface);
 
@@ -947,6 +1111,10 @@ static int qcom_ethqos_probe(struct platform_device *pdev)
 	case PHY_INTERFACE_MODE_SGMII:
 		plat_dat->mac_finish = ethqos_mac_finish_serdes;
 		break;
+	case PHY_INTERFACE_MODE_USXGMII:
+		plat_dat->fix_mac_speed = ethqos_fix_mac_speed_usxgmii;
+		plat_dat->mac_finish = ethqos_mac_finish_serdes;
+		break;
 	default:
 		dev_err(dev, "Unsupported phy mode %s\n",
 			phy_modes(ethqos->phy_mode));
@@ -977,8 +1145,11 @@ static int qcom_ethqos_probe(struct platform_device *pdev)
 	plat_dat->clk_csr = STMMAC_CSR_60_100M;
 	plat_dat->bsp_priv = ethqos;
 	plat_dat->ptp_clk_freq_config = ethqos_ptp_clk_freq_config;
-	plat_dat->core_type = DWMAC_CORE_GMAC4;
-	if (data->has_emac_ge_3)
+	plat_dat->core_type = data->core_type;
+	plat_dat->flags |= data->flags;
+	if (data->core_type == DWMAC_CORE_XGMAC)
+		plat_dat->dwxgmac_addrs = &data->dwxgmac_addrs;
+	else if (data->has_emac_ge_3)
 		plat_dat->dwmac4_addrs = &data->dwmac4_addrs;
 	plat_dat->pmt = true;
 	if (of_property_read_bool(np, "snps,tso"))
@@ -1007,6 +1178,7 @@ static int qcom_ethqos_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id qcom_ethqos_match[] = {
+	{ .compatible = "qcom,nord-ethqos", .data = &emac_nord_data },
 	{ .compatible = "qcom,qcs404-ethqos", .data = &emac_v2_3_0_data},
 	{ .compatible = "qcom,sa8255p-ethqos", .data = &emac_v4_0_0_scmi_data},
 	{ .compatible = "qcom,sa8775p-ethqos", .data = &emac_v4_0_0_data},

-- 
2.34.1

