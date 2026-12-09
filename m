Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820338;
	b=UYgTLfdVWa6JBLFb/4pVdef6Otmpv7aQFVZQl+K90jKsbjDWHdVxgEAE9LlUFxw6l8vv
	 Y0O9ND8Sa6klD9IUbAYH6e/fbkmNbBDF+afdhTViTwAwk3zkPBeemLpxsd7z8Sy2U8gfH
	 oD7ZbvkaU+JRVJdCXPnHPS8PHeTRRBwnLFTv1ObrDzI9ETksUeYnrm6nc7C925YNiWBpy
	 6hV5qVd9US9VnQN+7JNTB6IQ4+LMrsoojAOiY4MFKPlMkSHkQ7RMkdbcMRU8xm67275fd
	 u/wofBlAab/TWcYiK2vAP5go+hn2i+r79egGyd9Khr96Z3R7DErH2VN0B/bbB1SJrpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820338;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ZQUDlDAUyF3z0TKTJh6YrZBmHqUaETGpPV1QEdfpp7c=;
	b=jYQ1eXlfCZN9bVxLI6RXloFpCijYq+PRmC6kQtjUqsNP66zIKXAhPyJbHoiBcJYNE/55
	 UgjJOitmR/wG1wg9actoEPKWh19GMOAxXHihwC0wqr+QAFoTpnhMfYzAjYsYekELJuWo1
	 3wFkAQYlbFI/d9lEYSjyF42ZWMziQT3Aks5yrvpgw+YbczFNqAtvSKpMvgxbU0e4SfZ/m
	 YCDprKOkC1hVICBcunKznQujlDxW/iYt5p3gGDDsLbM77ioIv5w8lTTteluR+f+no3tgk
	 fPa6LqH8ueI35krtgc/WarilEAvDT8sEZ2n3AFCeCiMBiH8Eo+6bYL8gsJOIq9npGCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XEFrUVLW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FIy0HLbT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28C8D606A32F
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 12:45:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28C8D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XEFrUVLW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FIy0HLbT
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ATBV8010231
	for <netdev@vger.kernel.org>; Wed, 9 Dec 2026 12:45:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=ZQUDlDAUyF3z0TKTJh6YrZ
	BmHqUaETGpPV1QEdfpp7c=; b=XEFrUVLWjHgeeDoAjaIpY6YwnoosLHPA2b9+yE
	Kex0wNWSlhRqWsklOO6YYYkShBKaa1/N9gRzgySX85/zfQ5y71sqpVk9UeSUvGA4
	42NOOJMI6UC5t4x+xkjsAjgiHtIynLp9vGtY/w+FryU+LzIHWa6+ma9k9t0huHHv
	7IEy5pn6M9c79gmPOA6tU/3g+wE9B1tED5PlZDdxYaySGGXcZ0va1RGfs41rQH3E
	hrpouNyIRnSQrcIL5bxcuL1rc1UXjdEexHAAfF8bHIqHjIaQGAkKT07bqp94Wll5
	+Ylc47GriXpGGu/zqYQ5WJK6oe9Cbebgsg7CKFiiI0rTM86Q==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf5918fg2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 12:45:36 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f04004edf1so6271465ad.3
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 04:45:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796820336; x=1797425136; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZQUDlDAUyF3z0TKTJh6YrZBmHqUaETGpPV1QEdfpp7c=;
        b=FIy0HLbTIDJWkTZvZREFCKpT1BvhAD2G4luU6JrnsvyjGT8wfvs8J8nGRtAmqMs+dk
         gepmsf9fbGrgECTbJiAFw5JbdShzAcRXAceofrMJeRMGP213FjAkBv+kXWhSHdWVA9ue
         uFY6Ysl0gocoSChBaciDo1/ssh7KT4HJ+DtKOKHUDfcmJ7qLKbZC6kykHC2bhguw6z/F
         KQYLiW+le32FdcO42r0u4u+f+3Xd5xvJ2KHyIjlK/btUJswW0rhimAM8ZHP1wWBB1UO1
         ti3CnMWDWnir1pIhx3l+NtN7Vi9j9yqU0xRLd63ksQSaDymzD1HqpcyQ5JPOeAPPtwGX
         iHAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796820336; x=1797425136;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZQUDlDAUyF3z0TKTJh6YrZBmHqUaETGpPV1QEdfpp7c=;
        b=eobBIODazgGLgsgHL25lTF7OgrEPWtUAiUWcytsI7nhZVOEXIncoDbxOfQDeod+iEW
         RLA1nsNfsX4h2GOt4iVtGA1DB8aF79QS36Wn/BiXB/HPPEEmC28pPnVJZdDgxjvaLTHC
         xs/OJHCGNrS3BS9OUtECEWHo4Rc2Mkt6j8MY0y5NSa31D2UuJbh7/UkFaj83M5sBEKF1
         wnSWc8r2LGX501L0g7+k28gryXWV02MBSzknLL+GdvpLikHMvScygUy/Kyd1aEf707V0
         lWbwP4IY81fbeUVQ2WvJTpTFRj8NQ/PDSr3w9dwmqEfWIzT3N1cSADDYTCNhJR90oh0d
         xY4g==
X-Gm-Message-State: AB4q+uGZzH05M4tA30HPxNm6sbSfcmKkDebyf92SjtUPRx1K7EfJDKBF
	sve57yk8idWORsGEQcy+f1OGmkaGQQmDDHbj2ZwQWnN8qrG3GsgxzCBMz8EjbRwFJqmGGJ2DXEi
	o5DzCUNlFSjVSpOyr2+M+YuGeyY+kT7VuUfiSq5PhbpvJTTJMobashYfMKzI=
X-Gm-Gg: AZFdTZfAOCmZsEvOaiDkoZi4nA32n3LUvaV54eJqsGwHMEQtUIJJFvYdZKik1b5LNM8
	IM6MWCjqz5nX1k8YexBAQA5H+f78g44aoPHYRNFsoSgnAAngHlt01Fv+v/fXYZYPNBKJL9nqYyh
	Wi9IwNAnmBoRj/hoTpoiU/D52382x6jnPKLLhhYkR+lMpcqdMr9JAL8ciPi8MSnDbvbNFnleYE2
	/QVvFGcU6aGucu2vYOFxCF4BAWD9SCzNe9jWVYgryCK1oX1+wzL7YSnBsDVT7URfJ7tKx5poJJf
	E4bUQXbfgavZItb0v/MVuIIOVhXhLOBDCpi+IU8PGrNhpSBSDAI5CDh3jvQ2EFtMVfrE4UJzfD4
	kYioYjRxjSDONemBlyiBUsHYjo629GKShuSINUm6lI8vSntN520KtgqrP9XedXBdFAttuHcKNrP
	DBjX7uovfJyj9VKaa1WxWdGKCDJR8qW4/Q
X-Received: by 2002:a17:902:d2cc:b0:2f1:9359:c2b7 with SMTP id d9443c01a7336-2f42c54587dmr25994815ad.59.1796820336244;
        Wed, 09 Dec 2026 04:45:36 -0800 (PST)
X-Received: by 2002:a17:902:d2cc:b0:2f1:9359:c2b7 with SMTP id d9443c01a7336-2f42c54587dmr25994525ad.59.1796820335739;
        Wed, 09 Dec 2026 04:45:35 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b59f9sm16029915ad.14.2026.12.09.04.45.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:45:35 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Subject: [PATCH net v2 0/2] net: stmmac: Fix regressions from dedicated
 safety IRQ support
Date: Wed, 09 Dec 2026 20:45:18 +0800
Message-Id: <20261209-safety_fix-v2-0-4412819ed6ef@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAF5NGWsC/02NwQ6CMBBEf8Xs2ZK2oKIn/8MQA2VXaoRqtxAJ4
 d8t6MHLJDOZeTMBo7fIcNpM4HGwbF0Xjd5uwDRld0Nh6+hBS71XUQSXhGG8kn2LlCqZqkrSLj9
 CHDw9xniFXaDDAMU35L66owkLZqk1loPz43o5qLX8ox/+6YMSUhDlWBudUpaZs2NOXn35MK5tk
 yhQzPP8Abse6G3CAAAA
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796820330; l=3639;
 i=hongmei.xu@oss.qualcomm.com; s=20260917; h=from:subject:message-id;
 bh=mnKdMxziuxmjqh3ca4SKVDr2FQ7ELhT1m+wAQ7kPtZY=;
 b=3GCSp8LfH+CVqHjvSNPNmtB3qVYSk8Eg3Bq9UKQFZatGUJmISDYcfnn3zHUggYBuLAZn7t7if
 S6fKHqxcNUaBfhBspg1QnKPYvYnZh8RnriBvUKmQ/zx7k3VLMi+PUz5
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=8J3IzbyuOOHSwLvktng8AEQIdStEQDAGNCSOlkASmk4=
X-Proofpoint-GUID: 5BbfHCuKMtINvk9cfLMFjYF_KZ0FdBcg
X-Proofpoint-ORIG-GUID: 5BbfHCuKMtINvk9cfLMFjYF_KZ0FdBcg
X-Authority-Analysis: v=2.4 cv=B4MsQ+tM c=1 sm=1 tr=0 ts=6b194d71 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=DVlsCH7TADcPKz3ODAIA:9 a=QEXdDO2ut3YA:10
 a=O8hF6Hzn-FEA:10 a=1OuFwYUASf3TG4hYMiVC:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0NyBTYWx0ZWRfX+Z75sfU3drN5
 rsHAMBhnDWC8yULwcVsDCnY7wc4t5bEox+gvfc6n0G37RiyzdiOa7YpwJt/CTmclTYA8Ye5Idct
 Ums5UUJ1rWphG9ATVkQeuo54xZKF9FI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0NyBTYWx0ZWRfXy/blt7abCY6Q
 B9EHuT6dwvFVnHA1Kc2VtOW9dXebmpflcE8drYgF0eD3Ix5RaXetwuuAKfZy6F1FMfRXK6jtSa2
 yPiUq+cdVKMvsdV3OOmUAnPBGp5hesQsun9Am1BvQ5eq4lD0k1+jIEaqxJ+FymyC49s0BAl7Y2A
 dOwNdSZ1Vh0Y6hwdkF5aNq2Ke0OPcMYZNwGw1IncFN9l8HVVDtsn7X04HZ/7MGIE3WfAOlP8wVR
 xvWIIvS64PDxtKkDnbZWBULEZCPGE0H0yw7Pr0EjDvQDnoV1IFoWYZA1nlIgm/l47WFcicWFVHE
 WiwCGGAZx4pTHi4yW7J1CIqDCDT+F97mjQJhaRHZkYsXarvCdUopMFL6TQoIj7C7vFipz75IZWe
 z0ErvH24mlFV0OUCFGwV17coP3JhgpRLU1ZwZdnCgi7UyJ4E7R2k1a0q6D9TWSlnMOpec3qd1Dg
 o53LlkVH4LNxf/W/MiQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 phishscore=0 adultscore=0 impostorscore=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090047

This series contains 2 patches, both fixing regressions introduced by commit
5c2215167d12 ("net: stmmac: Add driver support for common safety IRQ"), which
added a dedicated sfty_irq line to the stmmac driver.

Patch 1 fixes a DMA soft reset hang in dwmac-qcom-ethqos. After a functional
safety error, stmmac_reset_subtask() performs dev_close()/dev_open(). During
dev_close(), serdes_powerdown() shuts down the SerDes. When dev_open() calls
stmmac_reset() shortly after serdes_powerup(), the external PHY has not yet
recovered its CDR lock, so the GMAC4 RX clock domain has no clock and the DMA
soft reset hangs. The fix registers a fix_soc_reset hook that enables SGMII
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
IRQ registration, and enable back after link is established.

Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
Changes in v2:
- Rebase onto net incorporating commit ed3135d0881a ("net: stmmac: program
  the FSM timeout timer") and 9c9863f9b9f1 ("net: stmmac: re-enable on-chip
  parity checkers for XGMAC ASP 0x2")
- Change in patch 1:
  1. Call stmmac_do_callback() directly in qcom_ethqos_dma_reset() instead of
     dereferencing priv->hw->dma->reset
  2. Remove plat_dat->core_type check before assigning the fix_soc_reset
     callback
- Change in patch 2:
  1. Change error status clear to be based on RCWE
  2. Add mrxfee field to struct stmmac_safety_feature_cfg and guard
     XGMAC_RXFCEIE enable on mrxfee
  3. Disable MTL_ECC_CONTROL in the XGMAC safety disable path
  4. Enable MTL_ECC_CONTROL based on safety_cfg settings in the XGMAC safety
     enable path
  5. Add early return in dwmac4 safety config when safety_feat_cfg is non-NULL
     but all-zero
  6. Remove stmmac_safety_irq_configuration(); HW-level FuSa interrupt masking
     ensures no spurious IRQ fires before requesting irq
  7. Check asp in xgmac safety disable path, skip DPP/FSM settings if
     asp = 0x4 to align with enable path
- Link to v1: https://patch.msgid.link/20261207-safety_fix-v1-0-ff8edc23f44c@oss.qualcomm.com

---
Hongmei Xu (2):
      net: stmmac: dwmac-qcom-ethqos: fix DMA reset timeout after safety error
      net: stmmac: fix MAC safety IRQ storm before handler registration

 .../ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c    |  17 +++
 drivers/net/ethernet/stmicro/stmmac/dwmac5.c       |  10 +-
 drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h     |  11 +-
 .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    | 120 +++++++++++++++++----
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  |  52 +++++----
 include/linux/stmmac.h                             |   1 +
 6 files changed, 172 insertions(+), 39 deletions(-)
---
base-commit: 83b32e3aedf0b12c2f07f35819d3c227132c17a5
change-id: 20261202-safety_fix-3fb031b0f589

Best regards,
--  
Hongmei Xu <hongmei.xu@oss.qualcomm.com>

