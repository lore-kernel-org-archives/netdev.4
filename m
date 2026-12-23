Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798030790;
	b=Mte0qcoeXXvwiIiFGx9i3ZFiigUXWezNpHU+EbsEvoZ/7lctSwk1thAVAr2FFeZ2AeT0
	 mx31BwJJUP06UGM46N5iCFCFYnzuRYDEP9fuIZs9fIn9Hqpx62dFQ/tF2A/RrDHY4B7F4
	 yx1GQW9NdpX+jQfIx9VFkoqqaH4W4JSyZ2Y1sbDsMMvfpp2BTPA6XYOa6MbsFXd5Yfa9O
	 nWbhuxJDiTsDF/6djEnMbobWifHJIZ/gpK/6L4+KOxk0PD4ppCoQsNJNQOMxPmmLjrnkv
	 R1qyuw4DE/KEUmhPwLKThtLriVkA/YvDmHO9yYA1daAGzISUJCsohsBJAEVEBgHezpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798030790;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=aJ5tEozKqZ4pAIISEO1EIvxzkaoM7QY63k1HPq3Ilec=;
	b=cobJjWE5Aw85CLkCcyizGsyWsoWtqalHr5eevFem493wqv1PhoILsqfIpKab4HAvEk9B
	 wn7NaSl3tv5dw0ag0QqcOlh9H/bb5fAHrAoJXqr70saJV8gVa4khRNP8eveadeK5B+ssA
	 ZSOt9+2yx0d3fq417dO5PaWPjxpHuYTRrhZKmFUGn6ey/aUeBjI2BXoPaf77nobTyNwb1
	 peyedo+Zi/cSvu9WAbEtGPietXcMWxOcXBNwj+cN6O35jiBEhONolqUYKVybLYiv2yW3G
	 WgDIBh9lL4P/DMmIrnib+6uP9L042JiAb38EUfePFezISiFp3bYF8o4Nf2bRmBtFXaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d2iXSLwL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bNR9IjtA;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B463D606A337
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 12:59:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B463D606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d2iXSLwL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bNR9IjtA
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNCbXBr1664458
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 12:59:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=aJ5tEozKqZ4pAIISEO1EIv
	xzkaoM7QY63k1HPq3Ilec=; b=d2iXSLwLKwhf+jp9kZR3Q4FsRS1LUaoD77hzqq
	/rZqNXdDRZgMqVbrShe5hnf47WFnWb2U1oSdB6PrCDy2ptnIT09IObCoNm7iDDMb
	XalV74n0S/Rpeaq9AHUYXNxPDfy9223WOYnRq83c1QREKqJdKbRziaRRrliSOYHj
	Ej01D7dEKe/HgM2A5hPfI8qWvtWStWoETNtAhn5CIIO1NVypHytXmujchePiX5Cu
	cf9XED9rm+EftkurJva/PTGH9kwvjfkEZLr8HVx4oyOYAzGPVoYQZZHU12WfV5Zz
	E5f3sAxOrIW6nHa5cqlQcD3q+mNAu7vClhnnbuNPbk8TWl5A==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr8q1sc4t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 12:59:48 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-9248492aa75so29102776d6.2
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 04:59:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798030788; x=1798635588; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=aJ5tEozKqZ4pAIISEO1EIvxzkaoM7QY63k1HPq3Ilec=;
        b=bNR9IjtAPKlYdv05Rh0jxecUgpaXiGs822zlty+JPpSrQxtdj7WoTF/NPaFhvaepUv
         +ph9K2YCUXabMq3KtU8aMJ0lqexINHKY3nLz6on0VDI2PV8jqpEnqN6RN8NEy0AXTISs
         GiibosANHNP7DuhHFqyKzQhjqTgHZc6D5pN5O5Ghm5RVO9T6OEVIitLOZI7mgf9SWuEc
         7Pq+NewIa5+8CHFSzHIZw2V/fXgDkr8IIikI6DtO/d+qvhDrFvdKJysdUXvFxkYUeIQb
         FvmaYIamTlfVGUbJIujVS/pWSR2iYABOyT41J31Z4BxBiHEn+L8+atlrViLntBpQ5UGF
         uBzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798030788; x=1798635588;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=aJ5tEozKqZ4pAIISEO1EIvxzkaoM7QY63k1HPq3Ilec=;
        b=MPSMVn4AIWRyFoJxAPm+0iP/1X9oSEuKD5dA1/KrENZ4NnHlqUKL+R+Cv7tr8zLtum
         w3cJdw5S1aSnJ2WxdEU0oLyuTsEWByeSOIvMKKjFab8pXorqhjR1A92ckTcFa9YGPATJ
         5sXUDdIR/kzMYCF7pPtlIWY7FLXQ68xoQQXwzfDHmsTmAWozzod3v79Qp9vzbHt81STu
         fBrQ73tUqoHaMVtJ1idrrhhwX+3WLGupNFHaO1i+nlIiVoLpqZMTk3bT5SdFChCNY0vA
         8Emxe+QDt8XUjdX7T7nNN0PqkiKi88Y2Hg4QzJ1yhd9NsEMPSwcjJTfVtv2h3hRovvUt
         Qc2w==
X-Forwarded-Encrypted: i=1; AL+hErFhY4BNq5SfzhoqnyeGkYujewoibdP1drsOTcOanqIqPgLqD1iILX+TtZErmj1CUOpV4mJur7U=@vger.kernel.org
X-Gm-Message-State: AB4q+uEcAf9qcpmz78VbGbWGNZvdBoXOgBzdvaskKru3nCXRP0hxbSvq
	0Ku7piaImxXJI26lSfSlcfvADtfegt/dC+eICUQRVd/Nm1ERGRwkEuW5YLaUrMzmzcQDezYstqK
	h9tfJHYXJeZkhK7d3R+xsRwHA8jW5xXNfj7Zcg2WJ4wZ02YwWuQUdPT2siP0=
X-Gm-Gg: AZFdTZeC8Fu8cleqS7Jx2QS9TtW3K5WYvX9cLb1BsWvEPb/Zn0ywdKQer599VXSJgr/
	GACkkm/p3dXjOMx2/7qhX0EcDnUAFpR6IoknbUApnCnrZDW2ZHKl24v4UJfDTSOr/KtCKeHcosu
	I69BGWZKjmaer15/XZ76m5kYXRXkEn5r9f/97jdhdAgwPKAtyynD1uESYNHswJfIdmJNBa448lB
	r63Y7XJ6ysAxIS1iyasT0fNGsAFuTPZEU/zaB26AmBscHzvVtJ/6fKuv9J0pPFVqwQaI5xaY9vR
	cGszdhOxb7NYPka50HFS6B8lSPr+k5v9HqwEv0EUOalAcuibHkhQEAGjkTbkNrnV3AtoV8g/YoK
	zndVOlNn/jdrp/1xtFjsMUEbMz+4l3FMsiEHMEXEHYiQxFmxFNPrbBKIWuOd4O9/oW+QcIemC5w
	g=
X-Received: by 2002:a05:620a:410e:b0:953:35d7:8ab8 with SMTP id af79cd13be357-9562cf91738mr983757485a.67.1798030787402;
        Wed, 23 Dec 2026 04:59:47 -0800 (PST)
X-Received: by 2002:a05:620a:410e:b0:953:35d7:8ab8 with SMTP id af79cd13be357-9562cf91738mr983751485a.67.1798030786697;
        Wed, 23 Dec 2026 04:59:46 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a20esm300581615e9.11.2026.12.23.04.59.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:59:45 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 13:59:27 +0100
Subject: [PATCH net v4] net: stmmac: bound XDP TX buffers to the descriptor
 length limits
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
Message-Id: <20261223-stmmac_xdp_tx_unmap_fix-v4-1-b0358259cbd8@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/4XNy2rDMBBA0V8Rs/YEjV4mXvU/SjGyHo2gslzLM
 Q7B/x7wKouari+c+4Qa5hQqdOwJc1hTTWWEjqmGgbvZ8Ttg8tAxEFwYErzFuuRsXb/5qV+2/j5
 mO/UxbejawUYjr3wgDQ2DaQ4xbYf8CWNY4KthcEt1KfPjuK10pH/hlZCQG2qF8l4ZoT5KrZffu
 /1xJeeLK/mgV/HGET/nBBJ6HqXz2uswhBNOvnP6nJNIKGlwSpuraWP8g9v3/QXlq/wUaAEAAA=
 =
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
        Ong Boon Leong <boon.leong.ong@intel.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: Chen-Yu Tsai <wens@kernel.org>, netdev@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, bpf@vger.kernel.org
X-Mailer: b4 0.14.3
X-Proofpoint-ORIG-GUID: yOVnXF7XcKHyhUnwId4LLofoef9VFehB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA0OSBTYWx0ZWRfX6YBL9rGS0Urn
 V8sEe9SqfNr61/xlmEgGThsjfaw7Za/ZgAlFORj2dEiz2nT0VtTStIee3Bx4MfnBIjNNGv9tqHq
 m9sJ8F/CaDgsZCtqUiT5VwljEjWLrwQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA0OSBTYWx0ZWRfXyzrDv6GQU2AH
 P7qmM3Uj1TNzhvCYO9d5pwVJUBih1lbwtC1DWNIjUVTAJKvfwzUTIotSkubaylf1JxZx/DUZs5i
 BetwejBOPa2Y42vnxnEF2V3AiwmLITkiWA2NTjzZ59fZO7c903/Y9xsE38zfysY8xoFyoa0BY3/
 IGLwiKeeOQQf+fhvbTbMAkfKIh2ug7h9bLpKPzAUFzPowmHUhpqavqUC09pz3A2SzdFCFQxAvRA
 JFlmNUaRMaat9L/Cu3eFcTRVLgGFdSRsN2L9yl+zMzFFIsA7QWZDJOceNhCDk5YgsVbbLYH8h24
 QJk3YXYRJQlVqcRWSoph8lp0ASumfuyL00fOcB5snDxjQVUyGLd+CNoJb6jHMTF1dMS4JB4Cb90
 v+R75Am9QWYPBKiAo80FV+T205FRVGuwkhbBByjRWn1jnKBCG9X8aSuZO5g6Bj4kTo5KSFuMmNA
 OHrQBCEl1LnGRohcqsw==
X-Authority-Analysis: v=2.4 cv=eZ6o7LEH c=1 sm=1 tr=0 ts=6b2bc5c4 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=B-hbbbUf9gRVdXzWTMgA:9 a=QEXdDO2ut3YA:10
 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-GUID: yOVnXF7XcKHyhUnwId4LLofoef9VFehB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 priorityscore=1501
 lowpriorityscore=0 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230049

The XDP TX path programs each buffer into a single TX descriptor and
stores its length in the buffer1 length field. The width of that field,
and whether a second buffer is usable, depends on the descriptor type and
DMA mode:

 - GMAC4/XGMAC use a 14-bit B1L; the driver caps it at BUF_SIZE_16KiB.
 - Legacy enhanced descriptors use 13 bits (ETDES1_BUFFER1_SIZE_MASK) in
   chain mode. In ring mode a buffer larger than BUF_SIZE_4KiB is split
   into buffer1/buffer2, but the XDP path never programs des3 (the buffer2
   DMA address), so the DMA would read buffer2 from a stale or zero
   address.
 - Legacy normal descriptors only have 11 bits (TDES1_BUFFER1_SIZE_MASK),
   and ring mode has the same buffer2 problem.

stmmac_xdp_xmit_xdpf() does not enforce these limits, so lengths that are
too large are silently truncated (chain mode, GMAC4/XGMAC) or
misprogrammed (ring mode). An XDP_TX program can grow a frame with
bpf_xdp_adjust_tail() up to the RX page size, which exceeds the
normal-descriptor limit with 4K pages and every limit with 64K pages.
A devmap egress program can grow the head of a redirected frame the same
way, up to the source device's frame size, after the MTU check in
xdp_ok_fwd_dev() has already run.

Check the head and every fragment against the maximum buffer length for
the current descriptor setup. If one does not fit, drop the frame and
roll back the descriptors already programmed. For normal descriptors,
cap the length at FIELD_MAX(TDES1_BUFFER1_SIZE_MASK), which also matches
the ring-mode buffer1 split threshold, so buffer2 is never used. For
enhanced descriptors, cap it at FIELD_MAX(ETDES1_BUFFER1_SIZE_MASK) in
chain mode and at BUF_SIZE_4KiB in ring mode, so the buffer1/buffer2
split never happens. On GMAC4/XGMAC, also reject frames whose total
length does not fit in the 15-bit TDES3 packet-size field, since the
per-buffer check does not bound the total length of multi-buffer frames.

This patch only fixes the XDP_TX and ndo_xdp_xmit paths handled by
stmmac_xdp_xmit_xdpf() (page_pool backed XDP_TX and redirected
xdp_frames). The AF_XDP zero-copy TX path, stmmac_xdp_xmit_zc(), is not
covered and will be addressed separately.

Fixes: be8b38a722e6 ("net: stmmac: Add support for XDP_TX action")
Fixes: 8b278a5b69a2 ("net: stmmac: Add support for XDP_REDIRECT action")
Fixes: 74c553648fb8 ("net: stmmac: add XDP multi-buff support for TX side")
Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
---
Changes in v4:
- Rebase on top of net main branch fixing conflicts
- Use FIELD_MAX() of the descriptor masks for the normal descriptor,
  enhanced descriptor chain mode and TDES3 packet size limits.
- Update the TDES3 total length comment, XDP_TX frames can now be
  multi-buffer.
- Link to v3: https://lore.kernel.org/r/20261215-stmmac_xdp_tx_unmap_fix-v3-1-31bc456967ff@oss.qualcomm.com

Changes in v3:
- Drop XSK fix for the moment.
- Link to v2: https://lore.kernel.org/r/20261210-stmmac_xdp_tx_unmap_fix-v2-1-d0f3cd5d5ebe@oss.qualcomm.com

Changes in v2:
- Add missing TX max buffer length check in AF_XDP path.
- Link to v1: https://lore.kernel.org/r/20261207-stmmac_xdp_tx_unmap_fix-v1-1-061724dd4624@oss.qualcomm.com
---
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 38 +++++++++++++++++++++--
 1 file changed, 35 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index c311f4e5d2d5..6c208f97f81c 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -54,6 +54,7 @@
 #include <linux/reset.h>
 #include <linux/of_mdio.h>
 #include "dwmac1000.h"
+#include "dwmac4_descs.h"
 #include "dwxgmac2.h"
 #include "hwif.h"
 
@@ -5338,18 +5339,36 @@ static unsigned int stmmac_rx_buf2_len(struct stmmac_priv *priv,
 	return plen > len ? plen - len : 0;
 }
 
+static int stmmac_xdp_max_buf_len(struct stmmac_priv *priv)
+{
+	if (dwmac_is_xmac(priv->plat->core_type))
+		return BUF_SIZE_16KiB;
+
+	if (!priv->plat->enh_desc)
+		return FIELD_MAX(TDES1_BUFFER1_SIZE_MASK);
+
+	/* In ring mode enh_set_tx_desc_len_on_ring() splits buffers larger
+	 * than BUF_SIZE_4KiB into buffer1/buffer2, but the XDP path never
+	 * programs the buffer2 address, so stay within buffer1.
+	 */
+	if (priv->descriptor_mode == STMMAC_RING_MODE)
+		return BUF_SIZE_4KiB;
+
+	return FIELD_MAX(ETDES1_BUFFER1_SIZE_MASK);
+}
+
 static int stmmac_xdp_xmit_xdpf(struct stmmac_priv *priv, int queue,
 				struct xdp_frame *xdpf, bool dma_map)
 {
 	struct skb_shared_info *sinfo = xdp_get_shared_info_from_frame(xdpf);
 	struct stmmac_tx_queue *tx_q = &priv->dma_conf.tx_queue[queue];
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
@@ -5364,6 +5383,16 @@ static int stmmac_xdp_xmit_xdpf(struct stmmac_priv *priv, int queue,
 		return STMMAC_XDP_CONSUMED;
 	}
 
+	/* On GMAC4/XGMAC the total frame length is stored in the 15-bit
+	 * TDES3 packet-size field (TDES3_PACKET_SIZE_MASK/XGMAC_TDES3_FL).
+	 * The per-buffer check below does not bound the total length of
+	 * multi-buffer frames, e.g. XDP_TX of a multi-buffer RX frame grown
+	 * with bpf_xdp_adjust_tail(), so drop frames that do not fit.
+	 */
+	if (dwmac_is_xmac(priv->plat->core_type) &&
+	    xdp_get_frame_len(xdpf) > FIELD_MAX(TDES3_PACKET_SIZE_MASK))
+		return STMMAC_XDP_CONSUMED;
+
 	while (true) {
 		skb_frag_t *frag = i ? &sinfo->frags[i - 1] : NULL;
 		int len = frag ? skb_frag_size(frag) : xdpf->len;
@@ -5371,6 +5400,9 @@ static int stmmac_xdp_xmit_xdpf(struct stmmac_priv *priv, int queue,
 		enum stmmac_txbuf_type buf_type;
 		dma_addr_t dma_addr;
 
+		if (len > max_buf_len)
+			goto error_drop;
+
 		desc = stmmac_get_tx_desc(priv, tx_q, entry);
 		if (dma_map) {
 			if (frag)
@@ -5382,7 +5414,7 @@ static int stmmac_xdp_xmit_xdpf(struct stmmac_priv *priv, int queue,
 							  xdpf->data, len,
 							  DMA_TO_DEVICE);
 			if (dma_mapping_error(priv->device, dma_addr))
-				goto error_dma_unmap;
+				goto error_drop;
 
 			buf_type = STMMAC_TXBUF_T_XDP_NDO;
 		} else {
@@ -5442,7 +5474,7 @@ static int stmmac_xdp_xmit_xdpf(struct stmmac_priv *priv, int queue,
 
 	return STMMAC_XDP_TX;
 
-error_dma_unmap:
+error_drop:
 	while (first_entry != entry) {
 		desc = stmmac_get_tx_desc(priv, tx_q, first_entry);
 		stmmac_release_tx_desc(priv, desc, priv->descriptor_mode);

---
base-commit: c7e9456f54e0ca943a63b627386add955565b9fb
change-id: 20261207-stmmac_xdp_tx_unmap_fix-c7baf6390b15

Best regards,
-- 
Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

