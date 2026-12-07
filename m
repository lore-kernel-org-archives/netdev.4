Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644953;
	b=mCT6uRy6LWpXapsXwgJ3PEXhCl8TS62XtvnkNRQ7R/ykKGeihvqwCIOsa3QXAVULEUXA
	 qy0zCj40rugHy+Np1B/tHTYxBG/I8IOjt74sSQCkWjRx9uBKiU8CGBt2sfgDjeInCaHVd
	 WWQZ7+0D9frve3gwHQVhmiGDOXqSQeEMUwpC18iUAknh+mzPHHacNBaYyPZ9nnaqke5y+
	 UA7O4rQGhK7UxBicOh6DbDS9Ltfq1T1qMOV9lCwwve4+zLldt/7c3Sm1Kyk+aMyM/0y6c
	 F597KgORBu85MpHkbvYOCSAyNgoLYZpBMqciCLP+wdnPPZvPvknPxRtYcvpiNZfQm5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644953;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PzLnO6Lu+q73T6gfL07DG/mPzjhM0v8r2TKqSXCdycE=;
	b=OehzyEeG+qo66V7r4tdt9yF4oq1LB6Aw4WZdtkZforRXpaZmag9SN2v43kYtyM/DffKJ
	 DznRuVxUv/J8OUFlvSuFP+Mak0P2evwWg8gSPQ/g33P2V6utBuvpD4mNQYGRTIx6jtS3O
	 Kt+VCNtYis4S6qhDWW46czDVi/gQj1Xyzjuin8rmbFes3xFvE9pOMtzKk2LGpuZ7xiEi9
	 9YO6i6VRNjwBFu4u5GourBOfQcAx0JWbHV3g2KTk3jlNQ1D7RMxkn8sZit9ysCeBS4exD
	 u559vHg9lcSRf1YcX34Rv9LvG4xK7ViKopCUer63TytDjt76HWzYEAslgR4xJmP2e3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FTR1elGD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dMLtreu1;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 776AC606A339
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 12:02:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 776AC606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FTR1elGD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dMLtreu1
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7B7qWT3530191
	for <netdev@vger.kernel.org>; Mon, 7 Dec 2026 12:02:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=PzLnO6Lu+q73T6gfL07DG/
	mPzjhM0v8r2TKqSXCdycE=; b=FTR1elGDwMXskPlp+I3AR1Dlf6Tmxy3ZmTWB1B
	hmzbqKAkVVs2rl1qy9DmwOUyvDO/S7Mli8owYwMHGKpx9Yanj50pf82M4KXU65QI
	qQc8xWvBwb0+4PFFUY+9cIo0vqmQgnRxKTynT8sRE+GXkUPGPjB0HTdsUeOHQ0oq
	00NO0tONPe1bSXgATNhgsrxLgSCpDRYYXhecseSBaP0fRE1DTC6El10CRzl8uNmb
	5CtAo2k6tOlo3IrbX/vEgzMMYdZDmHd4GMPZSsFnfU+AghGfD5R8SsQYrRFKlUde
	7JxpeQVWcN5T4tqX5Uoph7PuXR/8F6eWW/7Okl+u29K05cHA==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdunh06ht-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 12:02:31 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-990835cec5aso2279821241.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 04:02:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796644950; x=1797249750; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PzLnO6Lu+q73T6gfL07DG/mPzjhM0v8r2TKqSXCdycE=;
        b=dMLtreu1Vn/bAgAUo90t/rlQK5MT94AAKOHEEwH/DUEuAkrVhivkau0b992O6alY3k
         JCKAf2fWnRmD8AEcQDRi9SAZF61N4kbELd+8UxKhylnwGMfSYHqoMrEpVcBguK3V0+GL
         vlHZnJNOSQ2lDz8Njz5e+VhON3tOhdNOwVC5X73CVfn75a0rw5ZThWrbfIRs3oimqFlH
         IvX9dmL4QRHUfn6Pn7uhEYUzWYpscTSbJjEX1EK4SjJ438Zn7sPCTuzIR0wo3jcpHmTh
         oZHgd4TKw0uHgl0Vh8gCmDLYZgiwatSbI8BO0SvbJQKPzXdkeCbd4bFjDgFkfrouzyoG
         QnJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644950; x=1797249750;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=PzLnO6Lu+q73T6gfL07DG/mPzjhM0v8r2TKqSXCdycE=;
        b=TkzG+MH0b9vcaKiInw4wAAIVlwk1gLaw9jW4PBHXyz2Gv3488pVNlOau+v/7MbT3k1
         RJ204dNKlHrYGKuMCB9IrpJCRvovn9AmqYGUZ6Dl3piig6byAKXXCbR91eGfZpkIT4P3
         5UJF0SeHzhaIoS+KdQCj3bNIJ1jqhNX4pefiydhbDotx4g/tRHXs/ncbxE8LFeZI18jq
         /dVPcXtAxBlbSSPR+6+4mQPWlH0sI7EvMySFgHs+Cc1TKcbxcU2cIij7eedS1Sm8Vgit
         MLi6LB5HkYuC7NtsfVM2k7rKadrmCVGxkAABJNxmX7AngsTt1c0xywviBuNwKiieRrZ9
         pG8Q==
X-Gm-Message-State: AB4q+uH2L4jfVxWYMkyzttKFAv/6qDdoA5gSP5Q3dOMqdG5MCw7w/kuM
	0zgUoyYvmbtLHXAxMRAwN2kSel0RbLggw8hRr+KYzbE134fKby/hLuJX151ADSmiInERVSWBVzQ
	iM5S/0HCe2LFFb2c5O0pDHKzXBa7QdItVrNwaXcNq2ACcLCTRaoi9h+Sj9AI=
X-Gm-Gg: AZFdTZdbojtsir0/gdbitex940wMnbLfWyVPj+FZ/yGffUTSuHhVb9ltpk27ZUWPq2n
	8jkGq1VU7s5iOEIdf9qBDKYknsdb1IQi8J2w5ClACKiRsaTZv09xg5R+mypE+oCVTnf+BOKlIhq
	uxZbV0hTWgu+ns3KXLy2nEc1viAWZu8PLEFPoTYhpHOmMhzRR6+kCUlnGhCHcCTIod2bHGJXp/B
	8K49ttDAdQJRucYSrr0QDnJChBpZZoPb254aXw4ozLTMToRiSl9rvgImsMrR7AlECxivKjPHeDq
	euv4yvt/RhtNslz1vRNiK7ysnooH+yZcR6HYScUL/NUm/nhJAzB2xSWfHcpcSoHMicE+Y9RWBMx
	bOgBhLtcYCpK15BKpjw48kFzfXMN4oEnl944SD/LOQnlbLBOUlPxxxBqMhSmhO1Q=
X-Received: by 2002:a05:6102:1608:b0:7db:14ec:f6f3 with SMTP id ada2fe7eead31-7db14ed0d1emr2338840137.19.1796644950310;
        Mon, 07 Dec 2026 04:02:30 -0800 (PST)
X-Received: by 2002:a05:6102:1608:b0:7db:14ec:f6f3 with SMTP id ada2fe7eead31-7db14ed0d1emr2338793137.19.1796644949505;
        Mon, 07 Dec 2026 04:02:29 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8aadsm24238310f8f.18.2026.12.07.04.02.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:02:28 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 13:02:09 +0100
Subject: [PATCH net] net: stmmac: reject XDP TX frames exceeding descriptor
 limits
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
Message-Id: <20261207-stmmac_xdp_tx_unmap_fix-v1-1-061724dd4624@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQrDIBAF0KvIX0dQSxLqVUoRY8Z2FlpRW4SQu
 xfyDvAONKpMDVYcqPTjxp8MK/QkEN4+v0jyDitglFm0UatsPSUf3NiL68N9c/LFRR4yrJuPy+2
 uNj1jEiiVIo9rfiBTx/M8/6BHiQRuAAAA
X-Change-ID: 20261207-stmmac_xdp_tx_unmap_fix-c7baf6390b15
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Alexei Starovoitov <ast@kernel.org>,
        Daniel Borkmann <daniel@iogearbox.net>,
        Jesper Dangaard Brouer <hawk@kernel.org>,
        John Fastabend <john.fastabend@gmail.com>,
        Stanislav Fomichev <sdf@fomichev.me>,
        Ong Boon Leong <boon.leong.ong@intel.com>
Cc: netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        bpf@vger.kernel.org,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-GUID: 78s8PbvOaj8FM74DdmblASZAT0PLucAo
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzNyBTYWx0ZWRfX1JJmsHn4T6fA
 8l0X91/tCZa04oKAPmZCQvc1BznIX1Nq40e4pgOfEURqYnkRMt0H+d8GgNbkAdLzJCMChqLK91r
 xCJKXK6Jw7m2dZcrlfMk9woAj1EhlFs=
X-Authority-Analysis: v=2.4 cv=QeTzLcbv c=1 sm=1 tr=0 ts=6b16a057 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=nokd3mTk8RsuPNLMIUAA:9 a=QEXdDO2ut3YA:10
 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzNyBTYWx0ZWRfX09lwGldRSQ8f
 VzlJcH+1GsrbX99cTygzRrGihSU/zrWJzOuPu5fnVMOEUbG2tuv1MSIi5AXF5Des6YAuYpGUO1+
 wuP1lHtUC4KH3vGRFioo3TUzgnRWBnhCWw2LkjCMD1CX8sjmC7jqgIiHG5eDjd89Ka5hKBJ1bCn
 a/SpeZ5V/uc9dvu2xOaLHmznC6o0QC03e4Deh+jH5IWOU/COq7AYZXfTB6FswzfCHzkvfbT3q3y
 ruvPnh+OEDankA1CKJLz73Sf5YB4k5nJT4mjL370B6cVuPNVRR/zs5hOWaUNqqZs6ZLlmr3QIQj
 gNMAMCrhnbiLTieMXoCR2/Md6pyvmg9zqrEusvd9hsSZw9SbqupGIJqEU5Rmkh/D3iw6xCTL+SW
 FCOkH6iWN2cUEOhqo4fNjN8n4PsUbkDQ+jJ0fjqles89yHH3EIKujcBudu0rDe8aV00eFmYztsL
 /6HbWvJWcR2xNd6yY9A==
X-Proofpoint-ORIG-GUID: 78s8PbvOaj8FM74DdmblASZAT0PLucAo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 priorityscore=1501 impostorscore=0 phishscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070037

stmmac_xdp_xmit_xdpf() maps the frame head and every fragment to its own
TX descriptor and stores the buffer length in the descriptor's buffer1
length field. The width of that field, and whether a second buffer is
available, depends on the descriptor type and DMA mode:

 - GMAC4/XGMAC use a 14-bit B1L; the driver caps it at BUF_SIZE_16KiB.
 - Legacy enhanced descriptors use 13 bits in chain mode, capped at
   BUF_SIZE_8KiB. In ring mode a buffer larger than BUF_SIZE_4KiB is split
   into buffer1/buffer2, but the XDP path never programs des3 (the buffer2
   DMA address), so the DMA would read buffer2 from a stale or zero
   address.
 - Legacy normal descriptors only have 11 bits (BUF_SIZE_2KiB - 1).

Frames received through XDP redirect can exceed these limits because they
carry the source device's buffers, and the excess is silently truncated
(chain mode, GMAC4/XGMAC) or misprogrammed (ring mode).

Validate the head and each fragment against the maximum buffer length for
the current descriptor setup and drop the frame when one does not fit,
rolling back the descriptors that were already programmed.

On GMAC4/XGMAC the total frame length is additionally encoded in the
15-bit TDES3 packet-size field, which the per-buffer checks cannot bound.
Reject frames whose total length does not fit in that field as well.

Fixes: 8b278a5b69a2298055b99895ddc5b5f4ab430df5 ("net: stmmac: Add support for XDP_REDIRECT action")
Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
---
 drivers/net/ethernet/stmicro/stmmac/common.h      |  3 +++
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 31 ++++++++++++++++++++---
 2 files changed, 31 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/common.h b/drivers/net/ethernet/stmicro/stmmac/common.h
index a972bee66504..d7eea0629806 100644
--- a/drivers/net/ethernet/stmicro/stmmac/common.h
+++ b/drivers/net/ethernet/stmicro/stmmac/common.h
@@ -525,6 +525,9 @@ struct dma_features {
 #define BUF_SIZE_4KiB 4096
 #define BUF_SIZE_2KiB 2048
 
+/* Maximum frame length encoded in the TDES3 packet size field (GMAC4/XGMAC) */
+#define STMMAC_TX_MAX_FRAME_LEN	GENMASK(14, 0)
+
 /* Power Down and WOL */
 #define PMT_NOT_SUPPORTED 0
 #define PMT_SUPPORTED 1
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index 39a65e9753ab..7b30914702b6 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -5294,19 +5294,31 @@ static unsigned int stmmac_rx_buf2_len(struct stmmac_priv *priv,
 	return plen > len ? plen - len : 0;
 }
 
+static int stmmac_xdp_max_buf_len(struct stmmac_priv *priv)
+{
+	if (dwmac_is_xmac(priv->plat->core_type))
+		return BUF_SIZE_16KiB;
+
+	if (!priv->plat->enh_desc)
+		return BUF_SIZE_2KiB - 1;
+
+	return priv->descriptor_mode == STMMAC_RING_MODE ? BUF_SIZE_4KiB
+							 : BUF_SIZE_8KiB;
+}
+
 static int stmmac_xdp_xmit_xdpf(struct stmmac_priv *priv, int queue,
 				struct xdp_frame *xdpf, bool dma_map)
 {
 	struct skb_shared_info *sinfo = xdp_get_shared_info_from_frame(xdpf);
 	struct stmmac_tx_queue *tx_q = &priv->dma_conf.tx_queue[queue];
 	bool csum = !priv->plat->tx_queues_cfg[queue].coe_unsupported;
+	int i = 0, max_buf_len = stmmac_xdp_max_buf_len(priv);
 	unsigned int txq_thr = STMMAC_TX_THRESH(priv);
 	unsigned int first_entry = tx_q->cur_tx;
 	unsigned int entry = tx_q->cur_tx;
 	unsigned int num_frames = 1;
 	struct dma_desc *desc;
 	u32 tx_coal;
-	int i = 0;
 
 	if (unlikely(xdp_frame_has_frags(xdpf)))
 		num_frames += sinfo->nr_frags;
@@ -5321,6 +5333,16 @@ static int stmmac_xdp_xmit_xdpf(struct stmmac_priv *priv, int queue,
 		return STMMAC_XDP_CONSUMED;
 	}
 
+	/* On GMAC4/XGMAC the total frame length is stored in the 15-bit
+	 * TDES3 packet-size field (TDES3_PACKET_SIZE_MASK/XGMAC_TDES3_FL).
+	 * Checking each buffer individually is not enough because their sum
+	 * can still overflow this field, for example for a multi-buffer frame
+	 * received via XDP redirect.
+	 */
+	if (dwmac_is_xmac(priv->plat->core_type) &&
+	    xdp_get_frame_len(xdpf) > STMMAC_TX_MAX_FRAME_LEN)
+		return STMMAC_XDP_CONSUMED;
+
 	/* Disable TX checksum offload for jumbo frames on cores where
 	 * checksum insertion is broken for oversized frames, matching the
 	 * stmmac_fix_features() workaround used by the skb path.
@@ -5336,6 +5358,9 @@ static int stmmac_xdp_xmit_xdpf(struct stmmac_priv *priv, int queue,
 		enum stmmac_txbuf_type buf_type;
 		dma_addr_t dma_addr;
 
+		if (len > max_buf_len)
+			goto error_drop;
+
 		desc = stmmac_get_tx_desc(priv, tx_q, entry);
 		if (dma_map) {
 			if (frag)
@@ -5347,7 +5372,7 @@ static int stmmac_xdp_xmit_xdpf(struct stmmac_priv *priv, int queue,
 							  xdpf->data, len,
 							  DMA_TO_DEVICE);
 			if (dma_mapping_error(priv->device, dma_addr))
-				goto error_dma_unmap;
+				goto error_drop;
 
 			buf_type = STMMAC_TXBUF_T_XDP_NDO;
 		} else {
@@ -5407,7 +5432,7 @@ static int stmmac_xdp_xmit_xdpf(struct stmmac_priv *priv, int queue,
 
 	return STMMAC_XDP_TX;
 
-error_dma_unmap:
+error_drop:
 	while (first_entry != entry) {
 		desc = stmmac_get_tx_desc(priv, tx_q, first_entry);
 		stmmac_release_tx_desc(priv, desc, priv->descriptor_mode);

---
base-commit: 62a62abea3150f4ada4bda942e5b520a3c54dad1
change-id: 20261207-stmmac_xdp_tx_unmap_fix-c7baf6390b15

Best regards,
-- 
Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

