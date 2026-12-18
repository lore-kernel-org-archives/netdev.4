Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587804;
	b=11Jo5qv2KoFA/ZBybKucTnPqBfasUyIAL3nPpd8LxtAZT/52pyHuJ55wih/7U8/9pcKR
	 PjizbSABR+55XxA3LZx35UwBmNvAkuMfHtQaU9DuVfrDElacCth3Cnfe+68WUrR8LWoby
	 6zeUwaxnj+M06xHThLmjbA1ny6B2va/OLS094YKXUrienwMZ+3gfANUJAcRzYcxI78DaV
	 37pxgg3XoKDOORKbcziYWWpnksH7g3BakJ07XDH5EHu96xH6s9jKkLo+AS/srEEs1Zvb5
	 nPfDjk/8Ze6jUUr0i1olm/fePRALMBPwcuAuX6h3XSUUs1/UNxWN7tyUK58bELgVNNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587804;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=axGLWmtidPhO3L+75bMr1aFJDxlJul/pLSoRq58+U1g=;
	b=xo99BW3zvRJKY/HXpBDKGNFC1JKs88q6TsuO3+BZ98nyMKyUC5iA14kOn097aSD4y9lu
	 MMH1VUTH3MbExJ/sFMHgVUWgcZKJ0tIglJ1nzynaPhsEHX+vJkC1rDIfxB95cHUnY44We
	 LyPGekzrkDdnmSaqNNcfwo01/QM2OFt00OemykPiztgw30eETFRp+baPSO+yy16r6P73Z
	 KIYrAcuDhISB6DqsH48iiN+YuNqsjC44WMJjf5RaEYYNV2SafnTuCFlsu403FIGVAfLXy
	 82qZXX71E0Yn5ehUyNFqT5YpT/DY5UML2Ktd9y5AkqXeMcyWUDNt536tV8VJrtfSQfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZFX5ydEx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FfuCbSHs;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A0C0606A68E
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 09:56:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A0C0606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZFX5ydEx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FfuCbSHs
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7PrjR1844128
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 09:56:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	axGLWmtidPhO3L+75bMr1aFJDxlJul/pLSoRq58+U1g=; b=ZFX5ydEx95NY8U3h
	xc5Kl4cQt7hil3hw+wf9sqX5ImmhDKiCbDjNaWMU3ux8n0qeaPcyNa1sLdE0aIZi
	LtsCtFLMBnv0X9F1gJdmPbTNXEeOGcT8USxvOGrK/dPtERIqjyJljo/pv9N+61/l
	xzMacJYdWjRbIoHSXWIPzqKSPOv/aJ9AFxrVAZBeCTMdqNz58/0fLU6+MB3CFgz6
	UNT825wFHNPHJCMrW0z06RRusqby+i4VsYQXaCXPeWM4S3xOcKzBqH2YQ8jB5LrI
	Qt+p00lluu7KnNc/FGXVcJrgp8q/9hQctPALtAclOJfqJuynmOZA9EHdGn/PBaP0
	lN1oFw==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp0vg9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 09:56:42 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f20fbb4420so7396455ad.1
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 01:56:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797587801; x=1798192601; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=axGLWmtidPhO3L+75bMr1aFJDxlJul/pLSoRq58+U1g=;
        b=FfuCbSHsXpJ0naxCuCW67THASvc5toUSsj30ZWwN2iTVqth+1GriLZ/Rijlb4j55qv
         WCFrKUmzBBxkdOr8NaEaEniVBaLL2vbBJ94yBZ3jaSeQfC5K0IHGDihYGIgv7hMxKydG
         eGLZjfopgaRMJkC7Qk+uPKjDMTL8NjOv7U7QexWnAETzYCXG7cEYcZ6kFV6FsWwPPZyl
         ABQ9bx5BuWWgrK3VMG9EPijyPxmauPRubeuJ2FoqJ6XLKsWDV9amjK9D5HoYYeLj2fnl
         lElfI3uWh0gez5VUkmcV2jlaTF106Rv9Jnf22sAXk4XXetmFsPgMYD8sn3+Yg/cTudez
         FVOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587801; x=1798192601;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=axGLWmtidPhO3L+75bMr1aFJDxlJul/pLSoRq58+U1g=;
        b=xwOR328XJsT4Ym2Ar0f+l4q4PCnj3RfLTUkbpDEfL0PusQBr/vqRPeLxOPaIvU2PUb
         +VDHrjcU8iagBqXTvY7tKPMrucT1yG2hfSmrkfWAbpTeIQ6DG9hc97KDusmDuopywTHu
         ciZympabRRqWsmz2Ad73BNlqhcyVvRZve8u2mD5WbwUHgcOzZlV/wIEqh3e1pisBQgzw
         lL/N9JtacyaU78o4cwpcyztaTPvf1iZn9pjbaG9ROJ07lXkgI2S+uAw93tbeMKdC8uZ0
         BHcmXebOttHxRmOqo2lY3eYPTVEtoeS71HMmoFktE3e3rpNBR80CDWEQ5nkIkWqnTZvx
         15Xg==
X-Gm-Message-State: AB4q+uEmrq/6mBy1fg4nLmmIcSiokZVz7QlFGm1ZwH96Ami8xvt9uiBo
	ftIKqNh9CNnzSAygxg0ilQL/EKijkiegjX1ODgHXmlal9LEslPYALBDFaQReNBuUaEtDhO48IRa
	yXaeIcVwnmskWQB/Y+JT4K/dlXoO+elHWQ3srOXIT5n+cb0Acf98Lmqtaq80=
X-Gm-Gg: AZFdTZePHa84ZGHc5KOmQlV5NH5inukn5yeFIZTKEnqTQOT/eb6yz+6xcNIb9taDz2e
	IOePHPbK+Ajz++VGpy3vLgZQvtfFf+B4AdJdhVJU8V6b83B+XYDqAXegIMgcijtvYYLXliZAvWE
	BaqL6Oac4+4OO5AOkRApdoF6fDhEdGyE+lLSC6Jufvw9EsKO2qsUGqsnNYH/68OhjuaCrZ4U0ld
	/0odQ1qQSIxky+6lTsEsq3TcXA6TGemaDKHak3bdlLkibuJIxtXoStPwiN7OhylCUc7A/yZd0nx
	3hvYEtPAWZBvAuZBRj0fLwysf2Q/SgPTky64/eDWXWekLZkiubaDzAEbJJOwpsAM9Xbg2u9Az7z
	Ah/Izrn7Zj6+3Rx/JZk+YlufvnlyYavIpVSJ/2jhMYU8WNDZTkqN0xpcm2hkDPTvR3VyJktWXJp
	+l7iU7j7Ui32tB
X-Received: by 2002:a17:902:ce08:b0:2f5:331f:f60f with SMTP id d9443c01a7336-2f53b454cf6mr42288575ad.17.1797587801175;
        Fri, 18 Dec 2026 01:56:41 -0800 (PST)
X-Received: by 2002:a17:902:ce08:b0:2f5:331f:f60f with SMTP id d9443c01a7336-2f53b454cf6mr42288215ad.17.1797587800646;
        Fri, 18 Dec 2026 01:56:40 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f52901d98fsm66469815ad.14.2026.12.18.01.56.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:56:40 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:25:47 +0530
Subject: [PATCH net-next v6 04/10] net: stmmac: qcom-ethqos: convert
 ethqos_rgmii_macro_init() to void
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
Message-Id: <20261218-shikra_ethernet-v6-4-c0f7e076b0b3@oss.qualcomm.com>
References: <20261218-shikra_ethernet-v6-0-c0f7e076b0b3@oss.qualcomm.com>
In-Reply-To: <20261218-shikra_ethernet-v6-0-c0f7e076b0b3@oss.qualcomm.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Andrew Davis <afd@ti.com>,
        Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Richard Cochran <richardcochran@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Giuseppe Cavallaro <peppe.cavallaro@st.com>,
        Jose Abreu <joabreu@synopsys.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797587759; l=1924;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=h8iKXwGfP4z+zw3C5X6I1w9ChDSEwoK8RxfNrBe96t8=;
 b=+RVvc3LtDXptJ2P2LQr6tUS+SJL7uHmQrS0q5pg7x8FZ8ae4KDRRcFDhM/jVZE8Ymy3ej2dGF
 Pq1bSCyP/jlBYSz4OjCqYsX1X0SudubWHrxbe7yKg+/jLKtrzRPja6l
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-GUID: nU0vv1SisOHV1xTKhFsIMYyDAS-JzjIl
X-Proofpoint-ORIG-GUID: nU0vv1SisOHV1xTKhFsIMYyDAS-JzjIl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX8c+GqQN6zxGs
 O0qSee8Z51w+xettqpU/Tl+aKSyixecEVA8EvfMbrbTWhOmRhBXCJBP2PIBXRVfK1vNa0Hghj/X
 7etYULFkq2pVYwmtwCRY6ReX6sokLIRYFXuZ73lQGzr6DzWEbmTVlB5eopHIBmMvVPC0YVrkEtW
 gFaXoadZhx9WOJORttegPRAKZMhOBRUfqPZhiWffOhrXqNQt2joWT6mxRSuN7MtAzBkBS+CGHht
 tYwp+kZrSoUrqe0WUdQ56CWlv+FWCdg2KWZnHX9Yv8pMbUH/Dhj8tuWN0UrCqzaz5VxyyDoO6wb
 kldiQ5J0ivEMl9Lksqw9oKoHAgP0NkHu1Yidzx2sUz2UqvkbSUDt9LSxMPaqV0SMWMPzpkIVymf
 rm4UtqiXAbHg8dF/UeMMkae8rsnJSs/DD8M3dJo4NyLYpW5vTudUsrcuQxnJOcnKXJmzgoV5qDd
 x26VL00OqsqrJSeDi9A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX4YHgOpurwYnI
 svmDTTxgYBavgWGsgJ7KrxSim2D2FXhLO/ixfMJVn+GqEShgp6aFAdkwLfaHbHP0JTfo27dySGN
 1rYsrPtVK9gkNPqshjR/SrKGxYeNODQ=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b25035a cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=P-IC7800AAAA:8 a=EUspDBNiAAAA:8 a=Vjzh3eGJV6Wj_RHhdNYA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22 a=d3PnA9EDa4IxuAV0gXij:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180039

The return value is never checked by its sole caller and the speed
validation duplicates a check higher up the call stack.  Convert to
void and remove the dead code.

Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Acked-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
index d24509a4b4d7..f2428f0467bb 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
@@ -411,9 +411,8 @@ static int ethqos_dll_configure(struct qcom_ethqos *ethqos)
 	return 0;
 }
 
-static int ethqos_rgmii_macro_init(struct qcom_ethqos *ethqos, int speed)
+static void ethqos_rgmii_macro_init(struct qcom_ethqos *ethqos, int speed)
 {
-	struct device *dev = &ethqos->pdev->dev;
 	unsigned int prg_rclk_dly, loopback;
 	unsigned int phase_shift;
 
@@ -424,11 +423,6 @@ static int ethqos_rgmii_macro_init(struct qcom_ethqos *ethqos, int speed)
 	/* Select RGMII, write 0 to interface select */
 	rgmii_clrmask(ethqos, RGMII_CONFIG_INTF_SEL, RGMII_IO_MACRO_CONFIG);
 
-	if (speed != SPEED_1000 && speed != SPEED_100 && speed != SPEED_10) {
-		dev_err(dev, "Invalid speed %d\n", speed);
-		return -EINVAL;
-	}
-
 	rgmii_setmask(ethqos, RGMII_CONFIG_DDR_MODE, RGMII_IO_MACRO_CONFIG);
 
 	if (speed == SPEED_1000) {
@@ -519,8 +513,6 @@ static int ethqos_rgmii_macro_init(struct qcom_ethqos *ethqos, int speed)
 
 	rgmii_updatel(ethqos, RGMII_CONFIG_LOOPBACK_EN, loopback,
 		      RGMII_IO_MACRO_CONFIG);
-
-	return 0;
 }
 
 static void ethqos_fix_mac_speed_rgmii(void *bsp_priv,

-- 
2.34.1

