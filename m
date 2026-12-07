Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796645581;
	b=4Zi2Ko8t5vSIwtr+1IwFbzTF/5BG6G6ftOjnexHpqy8NYfPDcsAKWt/QooAvu9MV7Pvk
	 VsxxuYWSho9hx+2thp4yHmnP0kJGG6r1QwRBOLTQHBPBVaT4zsGCkFdJlPL4MjwaATF01
	 pBRZBK4UIyh/YNWscrNTkJAIzHDThoOwY9JquFeV5eIMk1JDO5ceQfyS3RAj5XVuULpKD
	 40gh4Z7YfQDyN+14ll49Duvjll1mvt0Wy1a2I/jX8WalA3POAFBmlSA0+mWpPUD7VBuY+
	 YzL2idDRSFsoCFkAZNA4WtC263jMKz1rhN8YRmGi83/KTfOHD2SsMrF8okXzXiVWqbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796645581;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ab3jc8vLZ3YA/KDW7x1hVbyNs4DT3po2vxVU+VNIWuE=;
	b=A92g2+U90mz/TPwm3+lUWHAScvbblLMZuggl+ajaLDlfMuyhA98ogsKpBlaowKlAVL7n
	 leDil7UBIWKf3/AmNXKzbF++gfEohlugexROVKvS4w4/AZ832HvbTjV7IO9+yocCttTap
	 ffIyZJ3IMJ1/Q3DO8J4e2ShtjkVr+Epv0ivnWNVHJgyOUuQoO2HtfFlYqS2Cw9lDDLsnH
	 xYbZItUkLm+yTG01XJazKFf5g+dIYeSfe1lfXOAdWEnTrjR1Uu2c9a2XmVcvVMRriS1rb
	 GoUdWfd6ssG7q4VI6aHPCpb1wgrhfYx6JzN7w4qbLLoJ8RSKs7XQKhEt7JVy+N8qmsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fIvCeGdZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hv8P5MeR;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6331606A31F
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 12:13:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6331606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fIvCeGdZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hv8P5MeR
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQGD23347652
	for <netdev@vger.kernel.org>; Mon, 7 Dec 2026 12:13:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=ab3jc8vLZ3YA/KDW7x1hVb
	yNs4DT3po2vxVU+VNIWuE=; b=fIvCeGdZtzFRvomusXxkqQIa2lGnS9UaVd497A
	SnF3x9UxZxE2/J10hi7i8I9anGV1A/ocjs/cJyjosxnUabchKVEJWgwjSBFCFjeq
	OZuBIG8fPhQkVZj9e8+pD2DxNe9IUf7HEovvgTSwhC1gcFLwFpf6KTpenNqzN52Q
	gaVURDas3pIyKa0UTbiN5+BDKarA9F5fyqQmiXUSWMzGZHwWQra7zbyGToCDsaaq
	S/YBwZGcOVU27OapagVHVRmniFScqWpxzpD/lU5kRbur+ClbfHLXJXTBdZLv58s4
	sGOB5lVvsqHBQyVhBbyQy3q7FpW2r4LbM43wX+AEl9od+LZA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbk579uh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 12:13:00 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b5dd3ea77eso3017670a91.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 04:13:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796645579; x=1797250379; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ab3jc8vLZ3YA/KDW7x1hVbyNs4DT3po2vxVU+VNIWuE=;
        b=Hv8P5MeRfRY43Z+ce8f/FrxwbU7byOIK2OtDfk/Go5xYjZo4OWNXrhF1SwgjhFlkqA
         Jb3WbQuLiRXqEGGK6G0/4g/0JJyHq+XGpLDhNzvi8cf+CanlgiEczwMCI4Z62n99jgTt
         Jf0tvsiYd3Gh1MkYpmDgn3r4WYyzy7laWH/1BRv/4l4MkWl0MV3iXPl8kOkA74WS1JMo
         fikfQ6pe0tw02nNEiBI0LG4bOuZDwx5voqbKXVJhzknPyJ6qboUZamxp2CByxa6AGnxi
         cCsjM0YEhzMIOd0M4rtScyfR2X5wEaHL9QXlReZ8JPGQe4KCXMtXegBlOfiI38C6B4JW
         cNOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796645579; x=1797250379;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ab3jc8vLZ3YA/KDW7x1hVbyNs4DT3po2vxVU+VNIWuE=;
        b=otJMaMQNNhCHSFatJ9Wi7VsQJXh6xbx4TO93pACBbpVDQOOOt7tsBqPWLZxR4e7pzz
         EMgVE/nIlL9lNLv5ssA+FrXn9We3B0I3joY2mxwGFiWQLchYzr19z/lNGLAd/i+aDlco
         SWPY5gRbHXtL3+p2UuySAjrGO8dn+YXzFSxNspOYkE85PDKQA+c20c2ACDzRxkACzHkv
         kqf8lJf492BNXgD1eW2oA3iyR5qYamPqY4VfqIXe5XdzgOtJySEFos+J7ggckFDDBKvQ
         oCMqXorSxZ/DISuyHpG5JWVP9je2ROoIJ/Cu4ri4UNxLTUhg87pCONQgNkF2bKTrbrvo
         S6Rw==
X-Gm-Message-State: AB4q+uGyYqoXVnl3f1s6Nz2zNVsUVeSSjVkFbJ97DSCH/fITMrKgPDo2
	ygYdMrkzOLqsNhQPO+QsERVagw9JRnWIuw+SvV5gcBQ3OUjlAVjXbV0P+DJqYMEYNGm7ruvMQvX
	HfaeXxmXu9q1JkOJdEzwpL5qUny9zzRMSAqOhgwDLlZ/S4mujmeHFA38t02A=
X-Gm-Gg: AZFdTZe4dfMLgWKxeISCILvFTFOuqXB84pGrAgfDGpKQt+vHsld/8Lyi8SR+3NbJKvd
	OUrOyz+v8JAQZMyL7kuj/C+dqDolgoEEtReK8f8BoygSk0763CK8WTpU/uuUdKufqRsa0RDHZHF
	p7JV3A1BnoAt+PVIec+VmgVFQFR650ba8idVLeFb0l6XxKBkAND556R/jJLNy4MY/wJDBacDLG9
	rdLyRX3ls1gnXXbNnxlG/Vk9DS/CTG9eY00/Laxv5CyI8DxFMimfTIfxcjIT37A85WnfSo6FiKK
	byrhIdLSCVMVhqzYJersKtO0QHiqBQgvTHyf4EMz2x9Fm4tquPp0CWGRnHtAuE2rH3PZHKyD7Uq
	ZrBBE4j0ef0CErb7tCqXvTf91EZqAgq7mEISY0JXVGwlQGWiceFBpFZmut3thqUALBOxv8MkTBb
	v52lcSyow/TGwfPTCHoMj7S37k28MuwDhD
X-Received: by 2002:a17:90b:3d8d:b0:3ac:17c:6e89 with SMTP id 98e67ed59e1d1-3b5e0603ab7mr8234657a91.19.1796645579264;
        Mon, 07 Dec 2026 04:12:59 -0800 (PST)
X-Received: by 2002:a17:90b:3d8d:b0:3ac:17c:6e89 with SMTP id 98e67ed59e1d1-3b5e0603ab7mr8234637a91.19.1796645578727;
        Mon, 07 Dec 2026 04:12:58 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6321a2ffdsm6416983a91.0.2026.12.07.04.12.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:12:58 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Subject: [PATCH net 0/2] net: stmmac: Fix regressions from dedicated safety
 IRQ support
Date: Mon, 07 Dec 2026 20:12:45 +0800
Message-Id: <20261207-safety_fix-v1-0-ff8edc23f44c@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAL2iFmsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIKFbnJiWWlIZn5ZZoWuclmRgbJhkkGZqYakE1FBQlAoUBhsWrZSXWqI
 UCxEsLk3KSk0uARmjVFsLAPwmTvtzAAAA
X-Change-ID: 20261202-safety_fix-3fb031b0f589
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Suraj Jaiswal <quic_jsuraj@quicinc.com>,
        Serge Semin <fancer.lancer@gmail.com>,
        Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
        Clark Williams <clrkwllms@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>,
        Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>,
        Jianrong Wu <jianrong.wu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796645573; l=2324;
 i=hongmei.xu@oss.qualcomm.com; s=20260917; h=from:subject:message-id;
 bh=2YxtjM7oe0az8mLeFDqn1cYxP3H66ZsMd0rYGZZkyUA=;
 b=3HplnLgKLXPA2mFBATInRMHRf8i3bHBtktbh8AjObsOHVzI4MiZkzZFCOhzPfVkGxOJXtoZx+
 /WhT1ajzi02CwHgH8X3iLUAk75Z9hCByi80bxConONzo69LDaf2eGi1
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=8J3IzbyuOOHSwLvktng8AEQIdStEQDAGNCSOlkASmk4=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzOCBTYWx0ZWRfX2TDTIW0v1x6P
 RzRNap0fJ2cIxn7vMGHUM5qO7SkSPdhRb+ipGnmERenSWAa3tGJlkLIHz2reauhQ+XvbODUndgw
 4mU+ecN8frLNZqzaV1kvxRziqhfFw+o=
X-Authority-Analysis: v=2.4 cv=S51MU4sP c=1 sm=1 tr=0 ts=6b16a2cc cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=IYjJZdVcGDzRIidVkBsA:9 a=QEXdDO2ut3YA:10 a=O8hF6Hzn-FEA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: 7s9mJ6ofwHwU86f_WiyVNXJjj9bP1Oq8
X-Proofpoint-ORIG-GUID: 7s9mJ6ofwHwU86f_WiyVNXJjj9bP1Oq8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzOCBTYWx0ZWRfX7b5swE+vzSBj
 xjduyhxwTrFF5JPwaeoBW7rsgy3lNU/G+5bAXOZNmLdtkRYaulR+LEODKC1FSOvL3rTbYXpMMSg
 I1pWY58i0/xU3PBOHCDb1Dsr7WMt/P8y5puqP4yECNHoniw2OuDNoj5vojJKht4ny1LmCVyOqnE
 fE1YfAK5epFBqHaaTkS+l3sJVWbz+u9ESFWrFxpte+3lKmM6y5vA/Vp28xxGsI3UsOk0WkI9yO3
 5LDJ1SQgYSsixwbhFVpIdVIrf+FGqaCHBiYlOnlTYQwRhu06PGX89InA+4+Af/drc4R6A7vWjl9
 ozwjNvcS4MC0L7v4mhWNGa4WwVeDM8Q15xEXqw1eKtJkXwEjmiqk0NbyHJhoOM5hMkp3so+Qf47
 9IykXPhpgjLK47dzepdHRaRia+GwFQb3yvyhSbwz41pIkYhaNihiUIwg40ui9lMrNhcZffAS5qy
 GywSKbgBGov5wGLCVhQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 phishscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070038

This series contains 2 patches, both fixing regressions introduced by commit
5c2215167d12 ("net: stmmac: Add driver support for common safety IRQ"), which
added a dedicated sfty_irq line to the stmmac driver.

Patch 1 fixes a DMA soft reset hang in dwmac-qcom-ethqos. After a functional
safety error (TXUES), stmmac_reset_subtask() performs dev_close()/dev_open().
During dev_close(), serdes_powerdown() shuts down the SerDes. When dev_open()
calls stmmac_reset() shortly after serdes_powerup(), the external PHY has not
yet recovered its CDR lock, so the GMAC4 RX clock domain has no clock and the
DMA soft reset hangs. The fix registers a fix_soc_reset hook that enables SGMII
TX-to-RX loopback before each DMA reset, providing an internal clock reference
independent of the external PHY. The loopback is cleared on subsequent link-up
via mac_finish().

Patch 2 fixes a watchdog crash on PREEMPT_RT kernels caused by an IRQ storm on
the dedicated safety IRQ line. The XGMAC MAC fault hardware interrupt is
enabled by default at power-on and stale status accumulates during boot. When
stmmac_open() registers the safety IRQ, the interrupt fires immediately. On
PREEMPT_RT, ifconfig is preempted repeatedly by the safety IRQ handler looping
through stmmac_global_err() -> stmmac_reset_subtask() -> dev_close()/dev_open()
again, leading to RCU stalls and a watchdog crash. The fix masks all FuSa
interrupt enables and drains stale status registers in stmmac_hw_setup() before
IRQ registration, then keeps the safety IRQ disabled via disable_irq() until
link up.

Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
Hongmei Xu (2):
      net: stmmac: dwmac-qcom-ethqos: fix DMA reset timeout after safety error
      net: stmmac: fix MAC safety IRQ storm before handler registration

 .../ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c    | 21 ++++++
 drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h     |  1 +
 .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    | 86 ++++++++++++++++++----
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  | 56 ++++++++++----
 4 files changed, 136 insertions(+), 28 deletions(-)
---
base-commit: 19c484e12ed269c1ce734f049cc5ccf12cb93a20
change-id: 20261202-safety_fix-3fb031b0f589

Best regards,
--  
Hongmei Xu <hongmei.xu@oss.qualcomm.com>

