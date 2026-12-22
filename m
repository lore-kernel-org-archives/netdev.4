Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797913692;
	b=2Ox8OknXXASXS+XtbZzyT/S3FU0ENFjKNE64EIR3bD7i+I1/j0UIkOhq12L3KAD2KgJl
	 7BdlezQTNIIEbfBGOSKD9Mrkwl7Po5rn9zGG9mPBGT41LloP8/Djui8lVv2qus6o+wosc
	 Ij0MSuMFLoyk1S7QCDXj2T8TPQytVmNihrqXfQS+8emWzK2NN+RG3ZFawclcgkr29RFMi
	 dHD9WVg6JvF0+pe2zchsN+pRpwmet60GAgD9CymguJibmRtzwozdO0vtcyVzWtJmGJgSc
	 PtIdc1qwikbS7tl5ZoQuWzfB78B4bXCNXgWHO37LKFco4zoArKyPodbbDZuvaM38XAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797913692;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2ym93YGaw6en99o+NeeD98/SVp+bYfoFweQl9LMnzH0=;
	b=B48NAl4rf2SudxKJsauHacI9wmlX4P6uSs6mhx5146Ad7hZIwr3z5Dmfu+7a2fv+iAMV
	 QnmJvHu/PbDwzHmIq3aL91kgYh2kH8UrANgGTQK6+2SOtmb/S7pTm8us/UUAcFO5zB3sT
	 P7FKcnNX6BiTWgOkklDYi7/ppPByZbJhrFOQYOSNcJvVlvcwrbB6OCvQO8nakjyP2pfOC
	 KKs0oWdUvlzIQfQyLG9A08entK/ZMIJH0DtZBGqi1eywp7TuF2eQRw6YMIYj3dFAgR+0g
	 O2JQUFfir9b+Ke8ovMoOylTc/u5Lj5L8xLVJUoNHw295cw+66lenIvImJES41jISkjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ArMx5GC8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HtCvJQTx;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C445D606A688
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 04:28:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C445D606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ArMx5GC8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HtCvJQTx
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM0kJ54831020
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 04:28:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=2ym93YGaw6en99o+NeeD98
	/SVp+bYfoFweQl9LMnzH0=; b=ArMx5GC8n7pdbaNlEenlDid65S9hLcFPg+nUTH
	f11F+jpR/50oRJCAJr3UaSztRIe+LJnaopero53fAmY2f4+GR13O4nhM8zLY3NfK
	P4Zxo1xT532Y47foUn3g5gMVfOmzJgF4Z7twW7HefYVgnb86gUtdQcRp+u19jTfV
	BVIrY6Xq94WFZQY2p41zVK5J6Im1BI8U231DGNUMS5DuMO19kKhx9kg7LTR13f8y
	P3PleCnsxer6l/HFo8gRIQdExmveotfBQ4/znObYO5+lf0GribRa7yYICHbmCc+C
	e9OgqwI9BXEcXPX7OS90my+52ATuGP3bEDzbUrWHPmWdO/Bw==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq64s2ptb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 04:28:05 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e273be9b1aso655858b3a.0
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 20:28:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797913685; x=1798518485; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2ym93YGaw6en99o+NeeD98/SVp+bYfoFweQl9LMnzH0=;
        b=HtCvJQTxkJpkZcVtXaIgAEZWdpWsYEUX3KZ5FuM+vz1vpCD+0uK+XWUDHdkcDF8HNk
         +rnSlCaUIZd6VkTPNCILTrmSluRqCbAphAUEaSu8RVoDuIjKkyTts91BIMuflEqC9qmu
         gipmEDYkEd1SU7B/tAT9oNcW/m/ixV8iJIRCv9ksjypmryiAFcB2TM10iU//SJx41yA0
         OQzX2GbnCwK7SivWXXw6pnPPNi6WyLQMfvs8RxU3EIXZbXgNixtEG0h7x2PQ6J6UeJyi
         Evx7FL/11HAKsc6YP1UZ5OcYynw28IdXwg3h5tvPvaIT/ijuJ1oFdJ+fJxEeG4Jnwq1T
         n6Zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797913685; x=1798518485;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2ym93YGaw6en99o+NeeD98/SVp+bYfoFweQl9LMnzH0=;
        b=jXxdaxx5GaZL8tPuyP+4jfYZnF2SDbt1TAMHBMyE6FOls9ASe5v9Cbm+L/HYPAlKj5
         S7a9trB+kQDkQ8EprCgEzYfNEVI9XhCuRDck8+55J/dcLXLvhEa80ejZGQcflpA9Wtzj
         /nET3WaZm1hbejx2ECERqs45FvQuXYBTiW5klOkufFH/mRRWG8tcTXbcxwO6Q/Mx+uk+
         Omn/U0ACe747P+UNC6MjbtzhjikYV7xFR6NTdK4K6pAXPNiC7XRTuAkdOkdqnsLT4awQ
         x5bgCzOSryK5lJ26ldq+c/NF1gDKwvRQvSi6xkxSBNzhbvG62p8hmzc2TUdlzu8/TryM
         XoBw==
X-Forwarded-Encrypted: i=1; AL+hErHbLDuIoiuuU0ztxfabmX2k3QeGrcWzxDVa7gzoYoEvHhQi40Xb7GUr+TR5DqGq0i8JCAi0q0I=@vger.kernel.org
X-Gm-Message-State: AB4q+uGDmZ6SU6gZyW8wvCZV1F+3VT0AqgB9bxewKjwXCsjEWNOhIUZS
	jBmVyJ0It0YGKd7UQwSnfAbCIAIEVxY7O69tXEhqcNxiacmUocGuY7c4BFFR2ln694jKvzoHhmn
	cJyVbOUeroBR2pc21VoLd7GQ/XrHnd47KsonXB1j2Ql5SxeVS+Lt5Djtvdx8=
X-Gm-Gg: AZFdTZd1tPAYlZC4cUibyxwMrNeIwomjhkUfqNoueCESldMA7vK2GJIU9jd+4hFjtI1
	Mu+ojfwsOZeLsjw5pRkZR1n5mSirHIZU4pj1PUEE9Eva8i3xSq+b6SIMxurv2ds9oQafisCjmVy
	F99kyc0ke0XIbhcXfAALdKMfTUXHwux31NUW5GEhTR/gbCVp0hWQZKNFPnBiJ/xmd6x2DxtuMzG
	T+I4YR3vgnsPlcux+xI/dnz/OSBoigaxOScftCmB2QRrpqEEljnl8kmZ4fUIwx740EhHGpXEXGD
	RhIAC8WinT5Ze2VYHSj9aFSIepPTBjR5N7Q44maPBvb6aCykXbJEHkyL6TCEU/oZuDZ7b5P+YPP
	ITdr6jBVDqxf+R3QJ2gKudmkfEY60bQX0CZNv4wxCX3M5btr2Pxd4+bThBZ6leaH7pC4NBwsU51
	Lf8NqNT8U+J7kQzCV8
X-Received: by 2002:a05:6a00:2d89:b0:8df:49d8:9c9 with SMTP id d2e1a72fcca58-8f26fc37df0mr1284424b3a.31.1797913685099;
        Mon, 21 Dec 2026 20:28:05 -0800 (PST)
X-Received: by 2002:a05:6a00:2d89:b0:8df:49d8:9c9 with SMTP id d2e1a72fcca58-8f26fc37df0mr1284376b3a.31.1797913684330;
        Mon, 21 Dec 2026 20:28:04 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24629fba4sm7062759b3a.55.2026.12.21.20.27.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 20:28:03 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Subject: [PATCH net v8 0/2] net: stmmac: Fix regressions from dedicated
 safety IRQ support
Date: Tue, 22 Dec 2026 12:27:22 +0800
Message-Id: <20261222-stmmac-safety-fixes-v8-0-b9c81659dd5d@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIACr8KWsC/32NwQ6CMBBEf8X0bAlbFIon/8N4KGUrNUK1W4iE8
 O8WvHggXjaZnZk3EyP0FomddhPzOFiyrotC7ndMN6q7Ibd11EykIgcBBafQtkpzUgbDyI19I/G
 iKgENlFUOwGLz6XE1YvHCOgzs+n1SX91Rh4W3xBpLwflx3R7yNfx3Zsh5yo1SgLU8CCPw7IiSV
 68e2rVtEs86NBS/KLmNKiIqk6WW6bHOMoQN1DzPHz/urucfAQAA
X-Change-ID: 20261217-stmmac-safety-fixes-7b91ef19b611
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797913676; l=7129;
 i=hongmei.xu@oss.qualcomm.com; s=20261217; h=from:subject:message-id;
 bh=QEXmMPxgit1ZBHlZjrqUy8R7DekUGQ7SqYpQ/Rqw+qw=;
 b=0Q0HtiCWFnxbazXgkubuEEEB5fb2Q2FsN6SLP19uEEfOZkZFOIlzMib0gY3a0s84r4G6LRq6p
 ivaiQFmodrNCgMreqDlhJPH6qvP3fqb5hPOEAJkUUA2Q+xf1GesEfH8
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=rqnNBxkrL56yI2aoxg/FO85i7+bfMvJ7L9H6/wWidic=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxMyBTYWx0ZWRfX55eUx29zWlaY
 SOcD1P3NehHZPt5+HWpHNXi/WjSPB/YBXnW8haRYQGO2Oosm6yYQ5JWQePUbCuyXYttuIDUBRz/
 AuTWiKiLdJBhWEkJpsPVVSap3NyALgOawpAK8O9QGNhrKh1feXkAHzL3VJMjGA9Cp0ekEQw2HuF
 ZU0RAGXeeHiexxzck+kl9tREFNdy33yonnRv1l6u3vtrUPhrXytRM1LcvxpeSa5hxAQUMbrjy7k
 Tx1KWQBH5RrZXWDdSHTo+t5gTdeaq8nVmF20yfqYmFwyDyrMWRfL/G262H29wMWX0vY/ycbp35r
 ayvMA3Q0msJ9LKCXRhiWCkv1ZMkr0k/lSH9rg8DvgkDyavF+RShonWZib8fzzadaQZPySnnDkdd
 yimfQFIIByoKlfp4brLt0Yf2/R3Lu47bRAs5reBjYO6NZICl5sz571IYlN++IgEqojtbj6GyXqz
 hFIBykPtePcf2azJvFA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxMyBTYWx0ZWRfX8Vry8iaW3iRx
 FgDFv2RMqS50VrU6DsgNPbgnFQtVMopP0wdyHbBdAcllyX1GQexulXMgBHO1171G3ISbMdXy979
 5QjWFB4GIGKrFIFBwfrtEzIktTn/tXM=
X-Proofpoint-ORIG-GUID: 22I77ZqOPF78M6pHx-logxKkf_37upmV
X-Proofpoint-GUID: 22I77ZqOPF78M6pHx-logxKkf_37upmV
X-Authority-Analysis: v=2.4 cv=Yb8odARf c=1 sm=1 tr=0 ts=6b29fc55 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=CF3XPJomW-8aXntL3OwA:9 a=QEXdDO2ut3YA:10
 a=O8hF6Hzn-FEA:10 a=OpyuDcXvxspvyRM73sMx:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 clxscore=1015 impostorscore=0 phishscore=0
 priorityscore=1501 adultscore=0 lowpriorityscore=0 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220013

This series contains 2 patches, both fixing regressions introduced by
commit 5c2215167d12 ("net: stmmac: Add driver support for common safety
IRQ"), which added a dedicated sfty_irq line to the stmmac driver.

Patch 1 fixes a DMA soft reset hang in dwmac-qcom-ethqos. After a
functional safety error, stmmac_reset_subtask() performs
dev_close()/dev_open(). During dev_close(), serdes_powerdown() shuts
down the SerDes. When dev_open() calls stmmac_reset() shortly after
serdes_powerup(), the external PHY has not yet recovered its CDR lock,
so the GMAC4 RX clock domain has no clock and the DMA soft reset hangs.
The fix registers a pre_reset hook that enables SGMII TX-to-RX loopback
before each DMA reset, providing an internal clock reference independent
of the external PHY. The loopback is cleared on subsequent link start
via mac_finish(). This issue is reported from Qualcomm 8775 and 8255
devices when performing FuSa error injecting test.

Patch 2 fixes a watchdog crash on PREEMPT_RT kernels caused by an IRQ
storm on the dedicated safety IRQ line. The XGMAC MAC fault hardware
interrupt is enabled by default at power-on and stale status accumulates
during boot. When stmmac_open() registers the safety IRQ, the interrupt
fires immediately. On PREEMPT_RT, ifconfig is preempted repeatedly by the
safety IRQ handle looping through stmmac_global_err() ->
stmmac_reset_subtask() -> dev_close()/dev_open() again, leading to
RCU stalls and a watchdog crash. The fix masks all FuSa interrupt enables
and drains stale status registers in stmmac_hw_setup() before IRQ
registration, and re-enables them after link is established. This issue is
reported in Qualcomm 8797 device when performing device reboot loop test.

Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
Changes in v8:
- Remove !stmmac_xdp_is_enabled(priv) guard in stmmac link down and up
  before doing safety configuration.
- Add target tree name in the subject.
- Link to v7: https://patch.msgid.link/20261218-stmmac-safety-fixes-v7-0-389c805d33e1@oss.qualcomm.com

Changes in v7:
- Use read-modify-write for XGMAC_MTL_ECC_CONTROL in both disable and
  enable paths to avoid clobbering unrelated control bits
- Remove safety_lock spinlock: in single-IRQ mode safety and DMA share
  the same IRQ, the lock adds overhead to every TX/RX interrupt; the
  drain/read race it protected against only risks missing one safety
  event which is acceptable
- Update commit message to accurately reflect all ABI changes: add
  missing hdmaee field, full list of new ethtool -S counters, XDP gate,
  and per-field safety_cfg gating; fix "zeroed safety_cfg" description
- No changes in patch 1, resent for completeness
- Link to v6: https://patch.msgid.link/20261217-stmmac-safety-fixes-v6-0-faa1ed842f2e@oss.qualcomm.com

Changes in v6:
- Rebase onto latest net tree
- Add Reviewed-by tag for patch 1
- Link to v5: https://patch.msgid.link/20261216-safety_fix-v5-0-29d639b506a1@oss.qualcomm.com

Changes in v5:
- All changes are in patch 2, no changes in patch 1, patch 1 got
  reviewed-by tag from Bartosz Golaszewski
- Update bits 16,17,18,20,21,22 in dwxgmac3_mtl_errors[]
- Add hdmaee to stmmac_safety_feature_cfg structure and guard HDMA ECC
  error enablement
- Skip safety configuration for stmmac_xdp
- Move safety_lock to its own cacheline
- Link to v4: https://patch.msgid.link/20261214-safety_fix-v4-0-46e0555123c9@oss.qualcomm.com

Changes in v4:
- Change in patch 1:
  1. Replace fix_soc_reset with a new pre_reset hook in
     plat_stmmacenet_data structure. And assign callback in the Qualcomm Ethqos
     glue driver. The glue driver previously called stmmac_do_callback() via
     fix_soc_reset, which is a core-internal macro not intended for platform
     drivers. The pre_reset callback now only performs pre-reset setup, leaving
     the DMA reset to the core.
  2. Call pre_reset in stmmac_reset().
- Change in patch 2:
  1. Add drain of MAC_DPP_FSM_INT_STATUS in dwmac5_safety_feat_config() when
     asp > 0x1
  2. Add early return in stmmac_safety_feat_interrupt() when !dma_cap.asp to
     skip spinlock acquisition on non-FuSa devices.
  3. Remove unbalanced phylink_stop() from irq_error: in __stmmac_open(),
     introduced by moving phylink_start() to after stmmac_request_irq().
  4. Move safety_lock next to sfty_irq in stmmac_priv structure.
- Link to v3: https://patch.msgid.link/20261211-safety_fix-v3-0-b083bfdba935@oss.qualcomm.com

Changes in v3:
- Update commit message for both patches with detail changes
- Add disable and drain logic for dwmac5_safety_feat_config()
- Add XGMAC_DCEIE back
- Add a IRQ-safe spinlock to serializing safety status registers
  accessing to avoid race between draining and hwirq safety reading
- Move safety config call before phylink_start() to avoid safety being
  re-enabled before IRQ registration.
- Link to v2: https://patch.msgid.link/20261209-safety_fix-v2-0-4412819ed6ef@oss.qualcomm.com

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

 .../ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c    |  15 +++
 drivers/net/ethernet/stmicro/stmmac/dwmac5.c       |  39 +++++-
 drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h     |  10 ++
 .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    | 135 +++++++++++++++++----
 drivers/net/ethernet/stmicro/stmmac/hwif.c         |   3 +
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  |  53 +++++---
 include/linux/stmmac.h                             |  21 ++--
 7 files changed, 225 insertions(+), 51 deletions(-)
---
base-commit: 11c49aab69561fecbf7640c5e0bd6c5d74f5fa84
change-id: 20261217-stmmac-safety-fixes-7b91ef19b611

Best regards,
--  
Hongmei Xu <hongmei.xu@oss.qualcomm.com>

