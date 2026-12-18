Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797569377;
	b=y+vhhOB+J4OojqU1J4xxYz8DD0/OSBro7D1A9+UiyukYdXR/mB+yvSBmIv2NmYHab97e
	 3kOJf92765FPe7utADxJ+ae+vYK25q7MCpmIPJR0/LVyHB0JSSLr9GwGgz3dS/DyGtTZs
	 ce+5LFuBuM7t03eEsT5lDwUMoChg7JxURla/aS2IAnCLHl/+OPvle1gqQvszGsqVC54aZ
	 SU1tqcocanshEMEuZ2kHyzAdeFB1pROdMe9qblF2X1QDnov73g/eD6ihXVfyY6ni4ltpQ
	 dS21IkfJWUCtaihxmVzJZiLfz+QRUj2EpAeSgocShzlYdwNJffVyFlfT7slz68K+LHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797569377;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ntLtlUtjRLgAGQfPFbQAHagZBv/Y68SrqmK36Aa8iT0=;
	b=De6pU5wNwFqty41rJ9Cfr9UOH/FMtc4midjC6T6OFdqzSg8MPCAaMNyTw8Kj1viQSmM7
	 yV3wLr5M68rzdXRalbiNMzo86evzpV8VFczJpb3+hE2ISddMqEZX2CIROrB+gvIFe5wES
	 21ClWFPFkdhlrhDgwZUrCxekovakvNsDVVUsziIds7bEASn3Ulngzhqhay22bIF3twPL6
	 aidyPiWzOAS47BQCO51fIiqsZe/tQYTbKeglprJDjnRze3bqa9MQNiHBv9HXxW4Y78pVk
	 K9jPnNWygGGu4N9/pYQRkRv5H4OCeiVZZjlCckOuV+PT4ymhHLLTNOnZjkABfkzgMdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=azldxaBL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gUcwtQhd;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 885B6606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 04:49:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 885B6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=azldxaBL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gUcwtQhd
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3bBV3938262
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 04:49:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ntLtlUtjRLgAGQfPFbQAHagZBv/Y68SrqmK36Aa8iT0=; b=azldxaBLXKvdsC2F
	ceW0Zg5Cd4JLl6nxuzhzFwB8RC2mLJI6usF6ld8HCTcVC638ap+QbgSJbE8uk79N
	fvkfHOXKQCVca1514MeK0QciM2G4ST1CVU0lrtMt2QMYnD2az9w5bvDeCar2miTj
	ajYaX9Dq471bbi3R8uuethuioFcCj6GywT897/Rn+Pjoea2e/sH+zz83ZmywSKHj
	xNqihMHJ/X+X6UgX2MwKh4WMlPEhpEanCQT63/HGKg7s8lBKCGoKxh8ZvjpwtKQu
	YGmassdiwNjeL4zHoSGRL5142ReNp1zdyC3ty+Z6FrdkaHEu8JhykwIhMxjSokfM
	T72I/A==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum58ft1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 04:49:36 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f1e7e3d078so14085385ad.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 20:49:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797569376; x=1798174176; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ntLtlUtjRLgAGQfPFbQAHagZBv/Y68SrqmK36Aa8iT0=;
        b=gUcwtQhdLjZwmfOeBPGfrdrFFz7odOAA0Fxp16j+0NdRnIQmHz5Ispk5iH6xbKLKba
         vv4Jn2Ywkf0KLlxCfc/GTPL1SXlL6dLJiRvpvuJAH4h9mi2IyJBv2m4unAaINRDtaMVQ
         vaJ5gWiiDO29pGRAXr3CYYFzNHCXDUPmBUeJFzDGwGo6h1yz1p0KJTlTgEjxRq0XUZ4y
         OuJ5qoaUtkMANIp6/9Zxvu9G7vGM3mgCDQ5gZjqIoxFRXV91fRYIE+OZPdYbqLoFb5sU
         cjqFigfxeQLxr3GnuUCaRD4obPhHKOJQgkeD349nwK1AtDmbfepf2W7S59AvnU8o5qIv
         rkvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797569376; x=1798174176;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ntLtlUtjRLgAGQfPFbQAHagZBv/Y68SrqmK36Aa8iT0=;
        b=hleCq3p/qw2hrdaARzIEOv8AV3K3LLzHHlJePLqJLHtbeqfFI0klC2dSEMLoTDjRMD
         yFvX7pAbnzsKvfHcB45ljBCDNpLjgrvQbwY9LQ5JE5J02b/P6rNkIuBZMI07Xx/qKEMj
         zThrSaULL7KXWsMBHBHN6uPpTV+H9B5ih0VFAw9J7AcZOOBwrIuytBsvuW9MdM6SSCzN
         PF7TSP1HVWIiL1xFSditmtA5nSTsBh3ZoMqkfdZW+7iZPi6E9y1WqJ6DwUOWppZby/P0
         60lAZWK8MpTobXQRDtg9eeTZxIQg7XeBa3WGJQZjhZSKkIpl7xZF4QIB5j0wHgAi4kzw
         ujTQ==
X-Forwarded-Encrypted: i=1; AL+hErEY9hlK/zngDw6VpUK2XP9ySfRUS1LZ7s7Wev8adKqDsME2iYpk5isd8po8LJtShsP6vLaCnEI=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/+mfvpWQVTC07Sbpx2UR1BG3nNNCH8o6U7bZ+TP3plmtd+25p
	KgbCwnMptVpYXG+ndawexQRHggrZ/+zeSvAMJnbN/wc7q6Yo8lAp91emjVPoqAugjVSUbIXT9d+
	wcmNcXjdzUrnobGdQbqbE+Fsito1WNqiW+N027828Fs2Db3/n3fxH9Gt/Y5Q=
X-Gm-Gg: AZFdTZdlRPu/TxdvqnhOX4huaNUnRLNdyCYldsmFLFwNrlMahqannjvBE1rk0mXI8oN
	JUOovmarUMhLQO84Ine8eR0lO/NJRT0+KRYsQal7zKtTPZex3pSqsj7xQuJAUz6/7VGw3lZ6N6E
	2NWK7pl85rRSm9J9VgZ73nX9CJxBh9aCBtotF3qZEsM5eNFm5BSbD3a/PdHGm9DUzGpvO7HPMaV
	fC4ySjN6unhT5n3pW1qZRxlqDPidPjyljPCxzgP17hZH9Yr7I/uWMT1J4tS3D+a1CDXfUavEmi+
	x3lsWMzBW1s3vm9CN6LfxS6gcLAjXz5K0Ea47JJ1DSJy6XdOK2bF5FKMfR2GE2NNKTnH8jRkI9c
	Q9D210ST4ZJMdE50Qfn/fMuvR50xk7goj7pbNm/WbB0C5y8YLsW1hhfmx1AgO9oUOpTMdo3DsIz
	WJ8c5+W5tmy5WoDy3s
X-Received: by 2002:a17:902:c407:b0:2f5:339f:951f with SMTP id d9443c01a7336-2f54926ef9amr39341805ad.45.1797569375602;
        Thu, 17 Dec 2026 20:49:35 -0800 (PST)
X-Received: by 2002:a17:902:c407:b0:2f5:339f:951f with SMTP id d9443c01a7336-2f54926ef9amr39341535ad.45.1797569375103;
        Thu, 17 Dec 2026 20:49:35 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28e50sm86827235ad.26.2026.12.17.20.49.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:49:34 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 12:49:16 +0800
Subject: [PATCH v7 1/2] net: stmmac: dwmac-qcom-ethqos: fix DMA reset
 timeout after safety error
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
Message-Id: <20261218-stmmac-safety-fixes-v7-1-389c805d33e1@oss.qualcomm.com>
References: <20261218-stmmac-safety-fixes-v7-0-389c805d33e1@oss.qualcomm.com>
In-Reply-To: <20261218-stmmac-safety-fixes-v7-0-389c805d33e1@oss.qualcomm.com>
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
        Clark Williams <clrkwllms@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>,
        Russell King <linux@armlinux.org.uk>,
        Alexei Starovoitov <ast@kernel.org>,
        Daniel Borkmann <daniel@iogearbox.net>,
        Jesper Dangaard Brouer <hawk@kernel.org>,
        John Fastabend <john.fastabend@gmail.com>,
        Stanislav Fomichev <sdf@fomichev.me>,
        Serge Semin <fancer.lancer@gmail.com>
Cc: Andrew Lunn <andrew@lunn.ch>, netdev@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
        bpf@vger.kernel.org, Hongmei Xu <hongmei.xu@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Jianrong Wu <jianrong.wu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797569358; l=3907;
 i=hongmei.xu@oss.qualcomm.com; s=20261217; h=from:subject:message-id;
 bh=jl148LvMZbq4muGBWZT7y50pObcPYEa9kRMWzlo65bk=;
 b=5xWL2OaUXeTdffR7nUGbmRV5GzJKrBP/Cl4jooa++Z98W5TwGHZUhe9i046JUnwPXDY/QLO0H
 Auy4bEq1ZQRB4JQCCrJ2cyIvbWh0vxPekoiR8hI2yG3YFgr2sApsNcv
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=rqnNBxkrL56yI2aoxg/FO85i7+bfMvJ7L9H6/wWidic=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxOCBTYWx0ZWRfX3qxJvgE2ScTr
 SlHRv26Hqw2ZyIVjuEYRS8Ap53/SE4k81R+vXWKECdagrDu8rtbgFdAs1Sw6rBwlM4YCzf9vT/t
 gSyBGpx/jzj4EX2BORgwUpQktWSTwoJUdgFI7XZ1uqv2lR2HZROzg0/Gl+jPsfFSdjeSfKIUt4W
 CJ4XNFaz5fw8dkCDgLUm/oNqlWIDymQuluEaqJowS731o798gw/yGA8RGR8O5XVyoJYtketiKn0
 Tu2VTBKPES8RsDKIY+ncEsYas7i+i0LY5PFuhHrAULufeFl6lLU6svEP6FsiZjtAWC1xKaUyiGH
 OfYy8FGuijijQV+RBhqEqvBJnsQqSOWz67m+i/hMSE28l1dftamBL4kRnEFpYYmvRoTrIaO/QvY
 Kkc2JpcdFhOB8AkeoIWuVq2q4cofsRSZb+Fh3NDV0AjKrOraQ+mLhuZBkilx7dzqKVsQ/iu8o0R
 rP8hRwLSRiJTbKwbGlw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxOCBTYWx0ZWRfX4P5Sg/CIqZDZ
 xqnYPNIhUm/SoEqXi7Fmi9p5IsiE6BdVw9CHDYVHRkGAv3OTVQU8IN3rQNVfgao6TOuVcblHwr4
 wNQESXw8qlflF1dw8MQiKDLie/pyvD4=
X-Proofpoint-ORIG-GUID: yoaUpddj_JVmDan7OJTuNHBwQ3k5Cij_
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b24bb60 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=jfQH1lpeWI1w2M4j8u4A:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-GUID: yoaUpddj_JVmDan7OJTuNHBwQ3k5Cij_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180018

After a functional safety error (TXUES), stmmac_reset_subtask() performs
dev_close()/dev_open(). During dev_close(), serdes_powerdown() shuts down
the SerDes. When dev_open() calls stmmac_reset() shortly after
serdes_powerup(), the external PHY has not yet recovered its CDR lock,
so the GMAC4 RX clock domain has no clock and the DMA soft reset hangs.

Add a new pre_reset hook to plat_stmmacenet_data, and assign callback
in Qualcomm ETHQOS glue driver implementing pre-reset setup (SGMII loopback
and function clock enable), and performing the pre-reset check in
stmmac_reset() before the actual DMA reset in stmmac core.

Fixes: 3c466d6537b9 ("net: stmmac: qcom-ethqos: enable SGMII loopback during DMA reset on sa8775p-ride-r3")
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Co-developed-by: Jianrong Wu <jianrong.wu@oss.qualcomm.com>
Signed-off-by: Jianrong Wu <jianrong.wu@oss.qualcomm.com>
Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c | 15 +++++++++++++++
 drivers/net/ethernet/stmicro/stmmac/hwif.c              |  3 +++
 include/linux/stmmac.h                                  |  1 +
 3 files changed, 19 insertions(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
index d24509a4b4d7..6596b5b9d74c 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
@@ -632,6 +632,20 @@ static void ethqos_fix_mac_speed_sgmii(void *bsp_priv,
 	ethqos_pcs_set_inband(ethqos, interface == PHY_INTERFACE_MODE_SGMII);
 }
 
+/* QCOM GMAC4 DMA soft reset requires an internal clock reference (SGMII
+ * TX-to-RX loopback) when the external PHY clock is unavailable (e.g. after
+ * a safety error brings the link down). Without this loopback, the DMA
+ * reset bit never auto-clears and the reset times out.
+ */
+static void qcom_ethqos_dma_pre_reset(struct stmmac_priv *priv)
+{
+	struct plat_stmmacenet_data *plat = priv->plat;
+	struct qcom_ethqos *ethqos = plat->bsp_priv;
+
+	qcom_ethqos_set_sgmii_loopback(ethqos, true);
+	ethqos_set_func_clk_en(ethqos);
+}
+
 static int qcom_ethqos_serdes_powerup(struct net_device *ndev, void *priv)
 {
 	struct qcom_ethqos *ethqos = priv;
@@ -951,6 +965,7 @@ static int qcom_ethqos_probe(struct platform_device *pdev)
 		plat_dat->serdes_powerup = qcom_ethqos_serdes_powerup;
 		plat_dat->serdes_powerdown  = qcom_ethqos_serdes_powerdown;
 	}
+	plat_dat->pre_reset = qcom_ethqos_dma_pre_reset;
 
 	/* Enable TSO on queue0 and enable TBS on rest of the queues */
 	for (i = 1; i < plat_dat->tx_queues_to_use; i++)
diff --git a/drivers/net/ethernet/stmicro/stmmac/hwif.c b/drivers/net/ethernet/stmicro/stmmac/hwif.c
index 8d26b43ab2a6..bfbbfa2aa0dc 100644
--- a/drivers/net/ethernet/stmicro/stmmac/hwif.c
+++ b/drivers/net/ethernet/stmicro/stmmac/hwif.c
@@ -102,6 +102,9 @@ int stmmac_reset(struct stmmac_priv *priv)
 	struct plat_stmmacenet_data *plat = priv->plat;
 	void __iomem *ioaddr = priv->ioaddr;
 
+	if (plat && plat->pre_reset)
+		plat->pre_reset(priv);
+
 	if (plat && plat->fix_soc_reset)
 		return plat->fix_soc_reset(priv);
 
diff --git a/include/linux/stmmac.h b/include/linux/stmmac.h
index 00be2df63d22..528da651ed7f 100644
--- a/include/linux/stmmac.h
+++ b/include/linux/stmmac.h
@@ -280,6 +280,7 @@ struct plat_stmmacenet_data {
 	void (*fix_mac_speed)(void *priv, phy_interface_t interface,
 			      int speed, unsigned int mode);
 	int (*fix_soc_reset)(struct stmmac_priv *priv);
+	void (*pre_reset)(struct stmmac_priv *priv);
 	int (*serdes_powerup)(struct net_device *ndev, void *priv);
 	void (*serdes_powerdown)(struct net_device *ndev, void *priv);
 	int (*mac_finish)(struct net_device *ndev,

-- 
2.34.1

