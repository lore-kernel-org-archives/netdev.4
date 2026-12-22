Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797913703;
	b=y+yv/IuZzKOPLJsXfzZg0QM8xXDRkNtw9/1C/2tPFmgqssNz6cd0bsVqv5eXf2CKQI7x
	 a/50pvyRVFKMO3jrFrnDqdxDg5N3nwN32pVXtC6/uo8Wbh85VdSbkSZRc4Al20MTeDFBc
	 AiPJL3HHP8+oHuDKpTlgy8fcmhEoXhZ8pE3UzVe9Bqjgzbmw+/ECCk0YCkkGjMpmtdWPi
	 5MQ1RbcTIjuaHbaGeEsWU5tEFAg88FEmvWygHz42D3zfr6Ia1WzwxWzYLbDr3+H1ojn8o
	 Lzw9Mka9q0nrwnxAbPCOID58i/kl8vSY/WlRunAeyIjcr5w/hNhoCl3Dct3+keo+9EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797913703;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=slBGCIk0x7uwQ6t8jAbfNf33d1F69UFdpvDYoTg+5/k=;
	b=dxHhpVLVtGjXc2j9Vx9J9QL8NA8qrJ7criY4NkgmrJc9iqh4QUed8zXG7+jUHmW7ntTA
	 C6isuRZWgk0pHAcEiily4/5fohlJqgkyJPiNibbL15r3ralrQQpziG9MsJxYFVoDKIi9q
	 UvT2I5C/zUXx7rTqcIOOpIbT/1ZAawkDGjhU1SFMRBVNei8ef8t1VvJnaHSeTvVN+Y+O4
	 b/3BZ9TAy+3A6IpIC5PyrWaBj72uAetcroB3bmwS0SSWhT3DKmfRL8/gim5GL9xVXjtVH
	 dw7Uco5rbOEiHurmaJGg3d7otWXoKKZYQ5kmFGEE8tBVeCrlATzgtzPWoVoE9bSk2Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PtbiV4fQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OYSTK1m8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7C1E606A68A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 04:28:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7C1E606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PtbiV4fQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OYSTK1m8
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM4PHDf4153524
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 04:28:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	slBGCIk0x7uwQ6t8jAbfNf33d1F69UFdpvDYoTg+5/k=; b=PtbiV4fQolqzslA9
	CynlvHt2izWNnH+HepvCG2s9YPE7WBLeNW+Xqs5J0EgOYtPNmS1UD6kPb1L0gfXB
	Y7IfDJdmdGr5KnKsu+ndogL9S/d6xvEYNHHKYPI8Lvmsdpd3F8sh7H0AB1x3qoKw
	qwXAY3Ycgo16DWsI8SkqZ94JL9KJ6jKgFLnFwmcGzQEn6Kv1LTuVFZPwoHrvxpr7
	0twtYaKRWMEZJtil3fO+O7q42xIZo+yF225ZOIYU07wu3jO5noaN3Sho5z1L1PMs
	HCllk4tiYeY+Ku/PWCUS5n6/HxyxAZBG6ggxmAG7zJZY2drS6LVkLEDomGKvhCEi
	Zq1evA==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqj5t80b2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 04:28:21 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8f24a1c6694so384707b3a.3
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 20:28:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797913701; x=1798518501; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=slBGCIk0x7uwQ6t8jAbfNf33d1F69UFdpvDYoTg+5/k=;
        b=OYSTK1m8BA6CZTc17cMvkpGBfat/D+cg8YZYIvjnPViOkKXckxG/NXyxa4pNPEb64I
         1jq0BZdPOc6NH5qNxih1R9AUegRJreQwY8P5d1vMIeJKZThy+fJXQaU50qwLFuFs/nxi
         csOT5U3L4TA5536ifIT5l87Ik6sHE7QIKHUIquA83Xy7i9sLEexLpOpJBxrkCAj4tR3/
         XATN375l7CJu2qX/W5yp4+uugkxQijazKTBVshZW2+5+m8bXB9fj25CMeg5UEbs7CLYn
         XsBTZJ0efxrREvppFalG3KktJpQK/HOcco0E5fxNAd7azUHXJpLZ+XXL2do7Hr9mmpDr
         lz6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797913701; x=1798518501;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=slBGCIk0x7uwQ6t8jAbfNf33d1F69UFdpvDYoTg+5/k=;
        b=LMx186IOI67J4axXZG12VGcsf2feQX2YiNOJYJqdOzU5avwWZCYIWZYzwCTpUtgKb4
         cONtahrwknVp6Js1II8GaJDpd3B6FiybyEPo933diXrtLd4AwDEnv6hT+NsRM9n0hPMf
         YleaKpqZZRD8Vu3xM6C7I7XhDayEAKHPpjOKdqcE7A5XiAh/UeH8bNPoanAchDKFI6QW
         +TDrGLbWHDG9bG4PwK1y23q/ib2cOJtXqWTIF/JwomvY7ajAiEYteYrbo1GLx6rULNI6
         QYuzRtnQcBi6Nv6sDoXAwffghaG8NNA3gsU2D6aXAzzDo0KCeSdwfRBwAtIDcuKlEw/G
         dPKA==
X-Forwarded-Encrypted: i=1; AL+hErGTVFDBGSUqdp5vAtWREWlPUuXx+41BfjmH6GEwJwrYQ5dbrxhHiv0hwwXeeGNmLYgZhMNqrW0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHdONA5qL8xrF9o+jB5OakRmfDnycTsSSkYOtI1jEe0VHgKHAKz
	Be64KP+FMaWWhbCtJ7jZXf6tJwbp28/GNsMbN57ryCIbNGGe1MDf5yB5GVHPodw9ZaDdQ4PtBcQ
	6x28W2sbOXYBQbs3tXci28COH2pYz9iggyjI0CwdXj0HhygJRTtfwwMGByZg=
X-Gm-Gg: AZFdTZdfXdd+jR32MszE64B55RYXgQhi+pHChstS1KMXotlluBg+q7nxdI+rt1zR5XS
	/1bkNATCs4gwCxAwIjnOhDm61577VuUOn8eWvrURKqBqJF3PCgE2Rw5ogzW1Fv+VlYxJYzmEtyY
	evjHlIREUxDpKLdoyzWTOvO3ChhN2AgF8YumPKZr+cKRCxeSBEuyuWCYcJ4wbHR3K6GdmdAPdEH
	qojKFhDk/q59My10wFANZgmNo7H6CipSmPnjOxdPW9xNHqzqqvzBjfDXiWT2KxuaK+olSTalSv/
	YHCFRHaWPhm106BM6ktedkLT6BxEqFTsoVaJjQAamP4MwkYXRkufx1EwUHkkFEKQ7sJmk//NbWI
	zLBOfnW3ZhaZn9aVL7OuFuns2SqeX7/u/0pPzzKTfcYOiaJz29d7e9FzTE9io9nwKPu2nqvPJzn
	2clLka/tT238sDHFjw
X-Received: by 2002:a05:6a00:a244:b0:8e2:de49:804d with SMTP id d2e1a72fcca58-8f274dcae85mr714867b3a.31.1797913700386;
        Mon, 21 Dec 2026 20:28:20 -0800 (PST)
X-Received: by 2002:a05:6a00:a244:b0:8e2:de49:804d with SMTP id d2e1a72fcca58-8f274dcae85mr714841b3a.31.1797913699788;
        Mon, 21 Dec 2026 20:28:19 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24629fba4sm7062759b3a.55.2026.12.21.20.28.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 20:28:19 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 12:27:24 +0800
Subject: [PATCH net v8 2/2] net: stmmac: fix MAC safety IRQ storm before
 handler registration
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
Message-Id: <20261222-stmmac-safety-fixes-v8-2-b9c81659dd5d@oss.qualcomm.com>
References: <20261222-stmmac-safety-fixes-v8-0-b9c81659dd5d@oss.qualcomm.com>
In-Reply-To: <20261222-stmmac-safety-fixes-v8-0-b9c81659dd5d@oss.qualcomm.com>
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
        bpf@vger.kernel.org, Hongmei Xu <hongmei.xu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797913676; l=18347;
 i=hongmei.xu@oss.qualcomm.com; s=20261217; h=from:subject:message-id;
 bh=z+RF2+mDHzs1L8IWjNOLrK3zcYiZsAxiik5M5/cn2dg=;
 b=5r5NlsRZkeRTfccqwLuPK4+15hdMh9EXmaLv8tPm//JCfjERT9QkbkhYcf0phaIGP/GC4owT0
 TvXLL1hDrhpCrKt3tA6JTErN2wxOQlEKryuXNIssEZPbczVGZrsKYnz
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=rqnNBxkrL56yI2aoxg/FO85i7+bfMvJ7L9H6/wWidic=
X-Authority-Analysis: v=2.4 cv=XewcX455 c=1 sm=1 tr=0 ts=6b29fc65 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=-E0mh-E7RjvqkGbjI0QA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-GUID: EdcAsFErvUY3w0fkmaCZjJ6tGRd9GRmJ
X-Proofpoint-ORIG-GUID: EdcAsFErvUY3w0fkmaCZjJ6tGRd9GRmJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxMyBTYWx0ZWRfX5XdXJ3EyO/cN
 3bLk+D52vritikdyTz84xRkRrlwEcXACfGbCr5Kq7po86WoZdoxPqCzA+YZ1loTzUu4+yUJw1Mz
 lfUUR8HvSFK0aDENBvQ6YmWcgSQC29s=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxMyBTYWx0ZWRfX7l7ReSnfJIux
 dgkVYtPJY3H7OPH5hL3+QbEfJm6JdzjV0ai6tARtgjgaGQKDBRP32vlNDWFnnUSae9i8GDHl46L
 qT27GdXNe+LnLZ3M3DGwkTecOt6/nmCYMUkIopyLZ53uYA/xvfbqJeri1qlgSZX2cSJXXX1Jw5K
 tGNpOWFGWaXLN6xz9EvrE4vJPkQ1PJRC3wYB8rtaz02bGmKHGynIB022q1EEn/n3uCkE1w/P+Nb
 TZxfkMTE0QrBcrG9rirPjYg4+URXUcA28Rq5YdygVq/Kaqdflo7GUWh2qM3ooJENnwBZy3O2uEr
 RNLyMgqedENsrIt7UZXmp4BUGP/D2hQBb5NMusuxzNC8kLSZGYUmJTTL2NUQgybscp9hrsMpwyW
 fxkBtZf66ZUhVsCXyItwk/h2oShycPwDXUKKTN5njuhf+7+IHtmYl/5O+wzktccIMSEkeJ6HkQ3
 Cv5ZTnKnpGHRT538geA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 phishscore=0 clxscore=1015 malwarescore=0
 adultscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220013

MAC fault HW interrupt is enabled by default at power-on. Stale status
accumulated during boot asserts the HW interrupt line before the handler
is registered. When the safety IRQ is registered in stmmac_open() on
ifconfig up, the IRQ fires immediately. On a PREEMPT_RT system, ifconfig
is preempted continuously, leading to RCU stalls and a watchdog crash.

Rework dwxgmac3_safety_feat_config() and dwmac5_safety_feat_config() to
mask all FuSa interrupt enables and drain stale status registers when
called with any non-NULL safety_cfg. dwxgmac3_safety_feat_config() also
introduces per-field gating based on safety_cfg flags. Add such a call
in stmmac_hw_setup() before request_irq(). When called with NULL, skip
disable/drain and re-enable all features directly (the platform provides
no per-feature config).

Rework stmmac_safety_feat_configuration() to accept a boolean enable
parameter. Call it with false in stmmac_hw_setup() to drain and suppress
safety interrupts before the safety IRQ handler is registered, and with
true in stmmac_mac_link_up() to re-enable safety features after link is
established. Also call it with false in stmmac_mac_link_down() to
suppress safety interrupts during link-down/up cycles.

Additional changes:
- dwxgmac3_handle_mac_err() checks XGMAC_RCWE in XGMAC_MAC_CSR_SW_CTRL
  before writing back XGMAC_MAC_DPP_FSM_INT_STATUS
- struct stmmac_safety_feature_cfg gains mrxfee and hdmaee fields;
  dwxgmac2.h adds XGMAC_MTL_ECC_CONTROL bits and XGMAC_RXFCEIE;
  dwxgmac3_mtl_errors[] exposes new ethtool -S counters: RXFCES, SCES,
  SAMS, SUES, RXFAMS, RXFUES
- stmmac_safety_feat_configuration() downgrades netdev_info() logs to
  netdev_dbg() to avoid log spam on every link down/up cycle
- reorder phylink_start() and stmmac_vlan_restore() after
  stmmac_request_irq() in __stmmac_open(); remove phylink_stop() from
  irq_error: label as a consequence of the reorder
- early return in stmmac_safety_feat_interrupt() when !dma_cap.asp

Fixes: 5c2215167d12 ("net: stmmac: Add driver support for common safety IRQ")
Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
 drivers/net/ethernet/stmicro/stmmac/dwmac5.c       |  39 +++++-
 drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h     |  10 ++
 .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    | 135 +++++++++++++++++----
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  |  53 +++++---
 include/linux/stmmac.h                             |  20 +--
 5 files changed, 206 insertions(+), 51 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac5.c b/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
index f1bb981cab7c..36e1de772a1a 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
@@ -202,8 +202,45 @@ int dwmac5_safety_feat_config(void __iomem *ioaddr, unsigned int asp,
 	if (!asp)
 		return -EINVAL;
 
-	if (!safety_feat_cfg)
+	if (safety_feat_cfg) {
+		/* 1. Disable and drain ECC interrupt sources */
+		writel(0x0, ioaddr + MTL_ECC_INT_ENABLE);
+		writel(0x0, ioaddr + DMA_ECC_INT_ENABLE);
+
+		value = readl(ioaddr + MTL_ECC_CONTROL);
+		value &= ~(TSOEE | MRXPEE | MESTEE | MRXEE | MTXEE);
+		writel(value, ioaddr + MTL_ECC_CONTROL);
+
+		value = readl(ioaddr + MTL_ECC_INT_STATUS);
+		writel(value, ioaddr + MTL_ECC_INT_STATUS);
+
+		value = readl(ioaddr + DMA_ECC_INT_STATUS);
+		writel(value, ioaddr + DMA_ECC_INT_STATUS);
+
+		/* 2. Disable FSM parity/timeout and DPP */
+		if (asp > 0x1) {
+			value = readl(ioaddr + MAC_FSM_CONTROL);
+			value &= ~(PRTYEN | TMOUTEN);
+			writel(value, ioaddr + MAC_FSM_CONTROL);
+
+			value = readl(ioaddr + MTL_DPP_CONTROL);
+			value &= ~(EPSI | EDPP);
+			writel(value, ioaddr + MTL_DPP_CONTROL);
+
+			value = readl(ioaddr + MAC_DPP_FSM_INT_STATUS);
+			writel(value, ioaddr + MAC_DPP_FSM_INT_STATUS);
+		}
+
+		/* All-zero cfg: disable-only path, return without re-enabling */
+		if (!safety_feat_cfg->tsoee && !safety_feat_cfg->mestee &&
+		    !safety_feat_cfg->mrxee && !safety_feat_cfg->mtxee &&
+		    !safety_feat_cfg->mrxpee && !safety_feat_cfg->prtyen &&
+		    !safety_feat_cfg->tmouten && !safety_feat_cfg->edpp &&
+		    !safety_feat_cfg->epsi)
+			return 0;
+	} else {
 		safety_feat_cfg = &all_safety_feats;
+	}
 
 	/* 1. Enable Safety Features */
 	value = readl(ioaddr + MTL_ECC_CONTROL);
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
index f8ab347f7b5b..c7bb4d3d215c 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
+++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
@@ -274,10 +274,20 @@
 #define XGMAC_ADDR			GENMASK(9, 0)
 #define XGMAC_MTL_RXP_IACC_DATA		0x000010b4
 #define XGMAC_MTL_ECC_CONTROL		0x000010c0
+#define XGMAC_MTL_ECC_CONTROL_MTXED	BIT(0)   /* MTL Tx FIFO ECC Checker Disable */
+#define XGMAC_MTL_ECC_CONTROL_MRXED	BIT(1)   /* MTL Rx FIFO ECC Checker Disable */
+#define XGMAC_MTL_ECC_CONTROL_MGCLED	BIT(2)   /* MTL GCL ECC Checker Disable */
+#define XGMAC_MTL_ECC_CONTROL_MRXPED	BIT(3)   /* MTL Rx Parser ECC Checker Disable */
+#define XGMAC_MTL_ECC_CONTROL_TSOED	BIT(4)   /* TSO Memory ECC Checker Disable */
+#define XGMAC_MTL_ECC_CONTROL_HDMAED	BIT(6)   /* HDMA ECC Checker Disable */
+#define XGMAC_MTL_ECC_CONTROL_RXFED	BIT(16)  /* MAC RXF Memory ECC Checker Disable */
+#define XGMAC_MAC_CSR_SW_CTRL		0x00000290
+#define XGMAC_RCWE			BIT(0)
 #define XGMAC_MTL_SAFETY_INT_STATUS	0x000010c4
 #define XGMAC_MEUIS			BIT(1)
 #define XGMAC_MECIS			BIT(0)
 #define XGMAC_MTL_ECC_INT_ENABLE	0x000010c8
+#define XGMAC_RXFCEIE			BIT(16)
 #define XGMAC_RPCEIE			BIT(12)
 #define XGMAC_ECEIE			BIT(8)
 #define XGMAC_RXCEIE			BIT(4)
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
index c43e8c597a09..cd19210258fb 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
@@ -684,10 +684,12 @@ static void dwxgmac3_handle_mac_err(struct net_device *ndev,
 				    void __iomem *ioaddr, bool correctable,
 				    struct stmmac_safety_stats *stats)
 {
+	bool w1c = !!(readl(ioaddr + XGMAC_MAC_CSR_SW_CTRL) & XGMAC_RCWE);
 	u32 value;
 
 	value = readl(ioaddr + XGMAC_MAC_DPP_FSM_INT_STATUS);
-	writel(value, ioaddr + XGMAC_MAC_DPP_FSM_INT_STATUS);
+	if (w1c)
+		writel(value, ioaddr + XGMAC_MAC_DPP_FSM_INT_STATUS);
 
 	dwxgmac3_log_error(ndev, value, correctable, "MAC",
 			   dwxgmac3_mac_errors, STAT_OFF(mac_errors), stats);
@@ -710,13 +712,13 @@ static const struct dwxgmac3_error_desc dwxgmac3_mtl_errors[32]= {
 	{ true, "RPAMS", "MTL RX Parser Memory Address Mismatch Error" },
 	{ true, "RPUES", "MTL RX Parser Memory Error" },
 	{ false, "UNKNOWN", "Unknown Error" }, /* 15 */
-	{ false, "UNKNOWN", "Unknown Error" }, /* 16 */
-	{ false, "UNKNOWN", "Unknown Error" }, /* 17 */
-	{ false, "UNKNOWN", "Unknown Error" }, /* 18 */
+	{ true, "SCES", "MTL SGF GCL Memory Correctable Error" }, /* 16 */
+	{ true, "SAMS", "MTL SGF GCL Memory Address Mismatch Error" }, /* 17 */
+	{ true, "SUES", "MTL SGF GCL Memory Uncorrectable Error" }, /* 18 */
 	{ false, "UNKNOWN", "Unknown Error" }, /* 19 */
-	{ false, "UNKNOWN", "Unknown Error" }, /* 20 */
-	{ false, "UNKNOWN", "Unknown Error" }, /* 21 */
-	{ false, "UNKNOWN", "Unknown Error" }, /* 22 */
+	{ true, "RXFCES", "MAC RXF Memory Correctable Error" }, /* 20 */
+	{ true, "RXFAMS", "MAC RXF Memory Address Mismatch Error" }, /* 21 */
+	{ true, "RXFUES", "MAC RXF Memory Uncorrectable Error" }, /* 22 */
 	{ false, "UNKNOWN", "Unknown Error" }, /* 23 */
 	{ false, "UNKNOWN", "Unknown Error" }, /* 24 */
 	{ false, "UNKNOWN", "Unknown Error" }, /* 25 */
@@ -837,26 +839,113 @@ static int
 dwxgmac3_safety_feat_config(void __iomem *ioaddr, unsigned int asp,
 			    struct stmmac_safety_feature_cfg *safety_cfg)
 {
+	/* all_safety_feats is used when safety_cfg is NULL (enable everything) */
+	struct stmmac_safety_feature_cfg all_safety_feats = {
+		.mrxfee = 1,
+		.hdmaee = 1,
+		.tsoee = 1,
+		.mrxpee = 1,
+		.mestee = 1,
+		.mrxee = 1,
+		.mtxee = 1,
+		.edpp = 1,
+		.prtyen = 1,
+		.tmouten = 1,
+	};
 	u32 value;
 
 	if (!asp)
 		return -EINVAL;
 
-	/* 1. Enable Safety Features */
-	writel(0x0, ioaddr + XGMAC_MTL_ECC_CONTROL);
+	if (safety_cfg) {
+		/* 1. Disable and drain ECC interrupt sources */
+		writel(0x0, ioaddr + XGMAC_MTL_ECC_INT_ENABLE);
+		writel(0x0, ioaddr + XGMAC_DMA_ECC_INT_ENABLE);
+		value = readl(ioaddr + XGMAC_MTL_ECC_CONTROL);
+		value |= XGMAC_MTL_ECC_CONTROL_MTXED | XGMAC_MTL_ECC_CONTROL_MRXED |
+			 XGMAC_MTL_ECC_CONTROL_MGCLED | XGMAC_MTL_ECC_CONTROL_MRXPED |
+			 XGMAC_MTL_ECC_CONTROL_TSOED | XGMAC_MTL_ECC_CONTROL_HDMAED |
+			 XGMAC_MTL_ECC_CONTROL_RXFED;
+		writel(value, ioaddr + XGMAC_MTL_ECC_CONTROL);
+
+		value = readl(ioaddr + XGMAC_MTL_ECC_INT_STATUS);
+		writel(value, ioaddr + XGMAC_MTL_ECC_INT_STATUS);
+
+		value = readl(ioaddr + XGMAC_DMA_ECC_INT_STATUS);
+		writel(value, ioaddr + XGMAC_DMA_ECC_INT_STATUS);
+
+		/* 2. Disable and drain FSM/DPP interrupt sources */
+		if (asp != 0x4) {
+			bool w1c = !!(readl(ioaddr + XGMAC_MAC_CSR_SW_CTRL) & XGMAC_RCWE);
+
+			value = readl(ioaddr + XGMAC_MAC_FSM_CONTROL);
+			value &= ~(XGMAC_PRTYEN | XGMAC_TMOUTEN);
+			writel(value, ioaddr + XGMAC_MAC_FSM_CONTROL);
+
+			value = readl(ioaddr + XGMAC_MTL_DPP_CONTROL);
+			value |= XGMAC_DPP_DISABLE;
+			writel(value, ioaddr + XGMAC_MTL_DPP_CONTROL);
+
+			value = readl(ioaddr + XGMAC_MAC_DPP_FSM_INT_STATUS);
+			if (w1c)
+				writel(value, ioaddr + XGMAC_MAC_DPP_FSM_INT_STATUS);
+
+			value = readl(ioaddr + XGMAC_DMA_DPP_INT_STATUS);
+			writel(value, ioaddr + XGMAC_DMA_DPP_INT_STATUS);
+		}
+
+		/* All-zero cfg: disable-only path, return without re-enabling */
+		if (!safety_cfg->mrxfee && !safety_cfg->hdmaee &&
+		    !safety_cfg->tsoee && !safety_cfg->mrxpee &&
+		    !safety_cfg->mestee && !safety_cfg->mrxee &&
+		    !safety_cfg->mtxee && !safety_cfg->prtyen &&
+		    !safety_cfg->tmouten && !safety_cfg->edpp)
+			return 0;
+	} else {
+		safety_cfg = &all_safety_feats;
+	}
 
-	/* 2. Enable MTL Safety Interrupts */
+	/* 3. Enable ECC control based on safety_cfg */
+	value = readl(ioaddr + XGMAC_MTL_ECC_CONTROL);
+	value |= XGMAC_MTL_ECC_CONTROL_MTXED | XGMAC_MTL_ECC_CONTROL_MRXED |
+		 XGMAC_MTL_ECC_CONTROL_MGCLED | XGMAC_MTL_ECC_CONTROL_MRXPED |
+		 XGMAC_MTL_ECC_CONTROL_TSOED | XGMAC_MTL_ECC_CONTROL_HDMAED |
+		 XGMAC_MTL_ECC_CONTROL_RXFED;
+	if (safety_cfg->mtxee)
+		value &= ~XGMAC_MTL_ECC_CONTROL_MTXED;
+	if (safety_cfg->mrxee)
+		value &= ~XGMAC_MTL_ECC_CONTROL_MRXED;
+	if (safety_cfg->mestee)
+		value &= ~XGMAC_MTL_ECC_CONTROL_MGCLED;
+	if (safety_cfg->mrxpee)
+		value &= ~XGMAC_MTL_ECC_CONTROL_MRXPED;
+	if (safety_cfg->tsoee)
+		value &= ~XGMAC_MTL_ECC_CONTROL_TSOED;
+	if (safety_cfg->hdmaee)
+		value &= ~XGMAC_MTL_ECC_CONTROL_HDMAED;
+	if (safety_cfg->mrxfee)
+		value &= ~XGMAC_MTL_ECC_CONTROL_RXFED;
+	writel(value, ioaddr + XGMAC_MTL_ECC_CONTROL);
+
+	/* 4. Enable MTL Safety Interrupts */
 	value = readl(ioaddr + XGMAC_MTL_ECC_INT_ENABLE);
-	value |= XGMAC_RPCEIE; /* RX Parser Memory Correctable Error */
-	value |= XGMAC_ECEIE; /* EST Memory Correctable Error */
-	value |= XGMAC_RXCEIE; /* RX Memory Correctable Error */
-	value |= XGMAC_TXCEIE; /* TX Memory Correctable Error */
+	if (safety_cfg->mrxfee)
+		value |= XGMAC_RXFCEIE; /* RXF Memory Correctable Error */
+	if (safety_cfg->mrxpee)
+		value |= XGMAC_RPCEIE; /* RX Parser Memory Correctable Error */
+	if (safety_cfg->mestee)
+		value |= XGMAC_ECEIE;  /* EST Memory Correctable Error */
+	if (safety_cfg->mrxee)
+		value |= XGMAC_RXCEIE; /* RX Memory Correctable Error */
+	if (safety_cfg->mtxee)
+		value |= XGMAC_TXCEIE; /* TX Memory Correctable Error */
 	writel(value, ioaddr + XGMAC_MTL_ECC_INT_ENABLE);
 
-	/* 3. Enable DMA Safety Interrupts */
+	/* 5. Enable DMA Safety Interrupts */
 	value = readl(ioaddr + XGMAC_DMA_ECC_INT_ENABLE);
 	value |= XGMAC_DCEIE; /* Descriptor Cache Memory Correctable Error */
-	value |= XGMAC_TCEIE; /* TSO Memory Correctable Error */
+	if (safety_cfg->tsoee)
+		value |= XGMAC_TCEIE; /* TSO Memory Correctable Error */
 	writel(value, ioaddr + XGMAC_DMA_ECC_INT_ENABLE);
 
 	/* 0x4: Only ECC Protection for External Memory feature is
@@ -865,16 +954,18 @@ dwxgmac3_safety_feat_config(void __iomem *ioaddr, unsigned int asp,
 	if (asp == 0x4)
 		return 0;
 
-	/* 4. Enable Parity and Timeout for FSM */
+	/* 6. Enable Parity and Timeout for FSM */
 	value = readl(ioaddr + XGMAC_MAC_FSM_CONTROL);
-	value |= XGMAC_PRTYEN; /* FSM Parity Feature */
-	value |= XGMAC_TMOUTEN; /* FSM Timeout Feature */
+	if (safety_cfg->prtyen)
+		value |= XGMAC_PRTYEN; /* FSM Parity Feature */
+	if (safety_cfg->tmouten)
+		value |= XGMAC_TMOUTEN; /* FSM Timeout Feature */
 	writel(value, ioaddr + XGMAC_MAC_FSM_CONTROL);
 
-	/* 5. Enable Data Path Parity Protection */
+	/* 7. Enable Data Path Parity Protection */
 	value = readl(ioaddr + XGMAC_MTL_DPP_CONTROL);
-	/* already enabled by default, explicit enable it again */
-	value &= ~XGMAC_DPP_DISABLE;
+	if (safety_cfg->edpp)
+		value &= ~XGMAC_DPP_DISABLE;
 	writel(value, ioaddr + XGMAC_MTL_DPP_CONTROL);
 
 	return 0;
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index 39a65e9753ab..74f8eafc035b 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -1085,11 +1085,32 @@ static int stmmac_mac_finish(struct phylink_config *config, unsigned int mode,
 	return 0;
 }
 
+static void stmmac_safety_feat_configuration(struct stmmac_priv *priv, bool en)
+{
+	if (priv->dma_cap.asp) {
+		if (en) {
+			netdev_dbg(priv->dev, "Enabling Safety Features\n");
+			stmmac_safety_feat_config(priv, priv->ioaddr, priv->dma_cap.asp,
+						  priv->plat->safety_feat_cfg);
+		} else {
+			struct stmmac_safety_feature_cfg disable_cfg = {};
+
+			netdev_dbg(priv->dev, "Disabling Safety Features\n");
+			stmmac_safety_feat_config(priv, priv->ioaddr,
+						  priv->dma_cap.asp, &disable_cfg);
+		}
+	} else {
+		netdev_dbg(priv->dev, "No Safety Features support found\n");
+	}
+}
+
 static void stmmac_mac_link_down(struct phylink_config *config,
 				 unsigned int mode, phy_interface_t interface)
 {
 	struct stmmac_priv *priv = netdev_priv(to_net_dev(config->dev));
 
+	stmmac_safety_feat_configuration(priv, false);
+
 	stmmac_mac_set(priv, priv->ioaddr, false);
 	if (priv->dma_cap.eee)
 		stmmac_set_eee_pls(priv, priv->hw, false);
@@ -1199,6 +1220,8 @@ static void stmmac_mac_link_up(struct phylink_config *config,
 
 	if (priv->plat->flags & STMMAC_FLAG_HWTSTAMP_CORRECT_LATENCY)
 		stmmac_hwtstamp_correct_latency(priv, priv);
+
+	stmmac_safety_feat_configuration(priv, true);
 }
 
 static void stmmac_mac_disable_tx_lpi(struct phylink_config *config)
@@ -3099,6 +3122,9 @@ static bool stmmac_safety_feat_interrupt(struct stmmac_priv *priv)
 {
 	int ret;
 
+	if (!priv->dma_cap.asp)
+		return false;
+
 	ret = stmmac_safety_feat_irq_status(priv, priv->dev,
 			priv->ioaddr, priv->dma_cap.asp, &priv->sstats);
 	if (ret && (ret != -EINVAL)) {
@@ -3652,17 +3678,6 @@ static void stmmac_mtl_configuration(struct stmmac_priv *priv)
 		stmmac_mac_config_rss(priv);
 }
 
-static void stmmac_safety_feat_configuration(struct stmmac_priv *priv)
-{
-	if (priv->dma_cap.asp) {
-		netdev_info(priv->dev, "Enabling Safety Features\n");
-		stmmac_safety_feat_config(priv, priv->ioaddr, priv->dma_cap.asp,
-					  priv->plat->safety_feat_cfg);
-	} else {
-		netdev_info(priv->dev, "No Safety Features support found\n");
-	}
-}
-
 /* STM32MP25xx (dwmac v5.3) states "Do not enable time-based scheduling for
  * channels on which the TSO feature is enabled." If we have a skb for a
  * channel which has TBS enabled, fall back to software GSO.
@@ -3734,8 +3749,10 @@ static int stmmac_hw_setup(struct net_device *dev)
 			return ret;
 	}
 
-	/* Initialize Safety Features */
-	stmmac_safety_feat_configuration(priv);
+	/* Disable and drain FuSa HW before IRQ registration to prevent
+	 * a default-enabled safety IRQ storm during request_irq().
+	 */
+	stmmac_safety_feat_configuration(priv, false);
 
 	ret = stmmac_rx_ipc(priv, priv->hw);
 	if (!ret) {
@@ -4226,14 +4243,14 @@ static int __stmmac_open(struct net_device *dev,
 
 	stmmac_init_coalesce(priv);
 
-	phylink_start(priv->phylink);
-
-	stmmac_vlan_restore(priv);
-
 	ret = stmmac_request_irq(dev);
 	if (ret)
 		goto irq_error;
 
+	phylink_start(priv->phylink);
+
+	stmmac_vlan_restore(priv);
+
 	stmmac_enable_all_queues(priv);
 	netif_tx_start_all_queues(priv->dev);
 	stmmac_enable_all_dma_irq(priv);
@@ -4241,8 +4258,6 @@ static int __stmmac_open(struct net_device *dev,
 	return 0;
 
 irq_error:
-	phylink_stop(priv->phylink);
-
 	stmmac_stop_all_dma(priv);
 
 	for (chan = 0; chan < priv->plat->tx_queues_to_use; chan++)
diff --git a/include/linux/stmmac.h b/include/linux/stmmac.h
index 528da651ed7f..dda37b711eb2 100644
--- a/include/linux/stmmac.h
+++ b/include/linux/stmmac.h
@@ -159,15 +159,17 @@ struct stmmac_txq_cfg {
 };
 
 struct stmmac_safety_feature_cfg {
-	u32 tsoee;
-	u32 mrxpee;
-	u32 mestee;
-	u32 mrxee;
-	u32 mtxee;
-	u32 epsi;
-	u32 edpp;
-	u32 prtyen;
-	u32 tmouten;
+	u32 mrxfee;   /* XGMAC3: enable MAC RXF memory ECC */
+	u32 hdmaee;   /* XGMAC3: enable HDMA memory ECC */
+	u32 tsoee;    /* enable TSO memory ECC */
+	u32 mrxpee;   /* enable MTL RX parser memory ECC */
+	u32 mestee;   /* enable MTL EST (GCL) memory ECC */
+	u32 mrxee;    /* enable MTL RX FIFO memory ECC */
+	u32 mtxee;    /* enable MTL TX FIFO memory ECC */
+	u32 epsi;     /* GMAC4: enable parity port for external interface */
+	u32 edpp;     /* enable data path parity protection */
+	u32 prtyen;   /* enable FSM parity checking */
+	u32 tmouten;  /* enable FSM timeout feature */
 };
 
 /* Addresses that may be customized by a platform */

-- 
2.34.1

