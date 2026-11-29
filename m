Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795973580;
	b=Fs5poxzcWqzX6yijEixV1JCb/evmEadnfLpLCD5Yk6a3jARQftBG24afaF4au+Ho6e8U
	 HXvIUBMSskXLpo7leAVIhpdRxBaxk1d42AH2iHQnGjte1+QLokEyVk6GvvT2yH7AXlf5P
	 dnXg6rD5E1JgAu0tv4POrgyUvieBMIlfhJ7j3KswPMoiWXqBdKqBR+mfXM26hqC/wdan/
	 rXB7GELbkNcXIrAMmx3Lr3JjamDB6fOVl5CUEPmUiCweXU7LnzHWuaLyFR0zfTzXb3hF/
	 RXOhXkohjR7eQpqYvN6tmPIY13LN1e8Qw8dnmyY2vO1MDmR86L/VNTwDiDffj8x/XDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795973580;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=CUn62US8ErW0qc3MVze5YGN+6hM7OtkIFT9rJrSTP8g=;
	b=5ae08ZvzcAtwqJ8VFqBNiUty0mQMJZPbwDm+CdhWc1g0GWxISSmBzBpz1ll12UzEeHWB
	 9ku1tnVbAcbIUSqnJNqQ8xfwRy7949I9KwWqH4g9vzKj5jJ1Ln+hp1dz6uQD3+FmrHsp1
	 d2DFy+gU95p1FqcTrTGUAImxT8ahZsNxlbU7wsq+X30WuKOkv5gXzrr1m3SvBogsub8op
	 0uAlsM4cKEfPCreJB23aTHilbSgtnUp5Bau792yBGc5V5oq3SvF3yFaaI7oNE7mCZ8B+E
	 I7FfOQK3lEf41HDj5vasj0H0pJRiYqXS6+t2YWiccMIZB2m+QYzrMlu0uFIZk9Wf0Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jannau.net;
	spf=pass smtp.mailfrom=jannau.net;
	dkim=pass header.d=jannau.net header.i=@jannau.net header.a=rsa-sha256 header.s=fm2 header.b=62AteX0J;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=OFp5SYQh;
	arc=none smtp.remote-ip=202.12.124.145
Received: from fout-b2-smtp.messagingengine.com (fout-b2-smtp.messagingengine.com [202.12.124.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE0D4606A337
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 17:32:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE0D4606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jannau.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jannau.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jannau.net header.i=@jannau.net header.a=rsa-sha256 header.s=fm2 header.b=62AteX0J;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=OFp5SYQh
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.stl.internal (Postfix) with ESMTP id 18EED1D00344
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 12:32:59 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-03.internal (MEProxy); Sun, 29 Nov 2026 12:32:59 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jannau.net; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1795973577;
	 x=1796059977; bh=CUn62US8ErW0qc3MVze5YGN+6hM7OtkIFT9rJrSTP8g=; b=
	62AteX0JMNjRCANVMX3DnT2D0DDhwUVpXunaplzZseKtJuA/1tJX+eqY8O7NzTus
	bv7bPoxky+wIlOvb5ZOWvC9273JKqgDuapEcDKeX58nrQmnLcjBaHGdWbziEX4un
	aIQ88RQ08dYw4z6EC/FmBOlBQcO2c/eJq79lqlAMOVAs0mrV/hjYbMATaW+Rqw17
	jYz2Qfq9i7Zyg4IHuUAC4H3Vx+mt4t5Ix+A+SQgWtb0GRpNoclERzCXy+OQkQXbg
	8DCtphTz690amaUrrelAUquKVTA5J81MTdn7LC7sWn715jojtWzAaCPYdiM6kBqA
	5g++wLrNnwIBNSK1Wc0v0A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1795973577; x=
	1796059977; bh=CUn62US8ErW0qc3MVze5YGN+6hM7OtkIFT9rJrSTP8g=; b=O
	Fp5SYQhMgxR1cwNO3qrXGT87oeETqSCALTN181culOl9uprvmpvMTPjC7gG5S6Ei
	qiBD2dRDX+nTkZD1duAjuMl4FbIt09JOYKjlm2V/mlCabLAcTf6OCy2UO74eBiwL
	MBwwGWwlny/HLDp6+l9FZM8IUWdGHQ5GaIVKisCACR/7xALUcyFv65ubYJjfvdXq
	5R2dFdsRGUTwsY3xkyTnUtlMmMAAMKDWmlHUHnhvPcwaIqfod5PhdzxXE3hytCy7
	A4UjxKWOKh/1R8qm3rExb4BygiLVV2o6o0egZinBzI14wPOW3BHvJq7Z56wAB2sh
	w9oMX3UTRn0JD9huRMuPQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=jannau.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1795973577; d=jannau.net;
	mf=PGpAamFubmF1Lm5ldD4=; rt=PG5ldGRldkB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm2:rsa-sha256:lAglcLeaHC0z9lmTp1atnc4cex9B4dzutLvL7HT1OYjsO7T
	i86w0QeL02QlXnotGDlhExAEovdnQC7rwQ+T5pzBKBKEcwIGmTFi9D4vhrk9q6Mi
	g1K65tpT5cS5evbTa/up4sV8cxdEHs6EWfYxhOt6a6T++yLc8DU/aHYBNX/ikpvg
	KNn05RVVatrAcz5tR2vbK3cA4PNqjrGmVVlJdQCPp7jQoQsZCs+sL4mNj6ZJAb8C
	0C0qYzlHrEZjgIX3PMnHKS1b7GsanjDTNYtplIjMRyn8t+V4vGRh0eX8kwlIuC4o
	3+eFle5dyb3AoZKpUnwRSYU5A+q4PoUf09oQb+w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:cj1YXoez5OTqwvd+shLzOGnt6vO3ymsBlY/drRqwMTA=:D/cslPXmHDYvMtGUwjiSM2i1GhrbQnRpDw63GJXWQ7I=;
X-ME-Sender: <xms:yWEMa9wgZRn8kkcHBB6HFXkRElBjpzJKVltO6xLuZm3iNWLYAwenHA>
    <xme:yWEMazQdZ5flFp0iRZgIAr7_UcSQRSd3yEk59DRMmXirsLX-HMFxdReOlSSc2twJd
    1EDA9vIcEz4IYrCs_8tW9nIweSCSkFnf_tsUGSVY-VvsnCsnU1WIt4>
X-ME-Received: <xmr:yWEMayKQ1LI4giDYnFj6BNmmCuI3c7OiCCaSm5Gl7zXVfT_gE70CmSV9wFUfu6kivCAqNMLw5OIZW3gNIqb7ppSf3IJa4Y7QXRz62Q>
X-ME-Proxy-Cause: dmFkZTFhmGFFoyHBT8LjQgLAXq4d5xR5ZDTqreuIvSKkToGKf8+LjbrPqXJ5Qyuj+fsi4R
    rF+RlArSPZ2pr9XUUkQ0+4or9ErWq0HkqWPg1KQ9IbG78C1npUFS0A6r5wCsIzpWwxKmzL
    Iinf3WeS93lmOAgf5T9fWRWM4h33hjhb4cw62GVToI+OEgQR2n1UNsku1y6Nc2lJZ0YolT
    /cLLlIXKvDmEcmzaiu9ZIrhE9i4ZZi3teIZt4CLrB3scPHwjs5MH7855HcYrxRvRTZ0UGh
    tv9Zlql4G4uLiJYg4Nla3Qjm9qTCHh/XwD6PWRAQ+lU9HAVxKxzF07H3HbX71i75jPRQJZ
    2wrxJbiTq3Fotwb5mYF8zA7vCASCk+9Bx+hCIUXJi5yynF/Z+ooktPN7MZdbc7asQ7GPOr
    wSRdvBMzqQDKI0P13jmAo/dZtWJjunzeIFq3udB01hc6g7STXug9anF3FRr0DD0WqLXAZT
    Mx72oZi8+hewQQN0Xo4+qdE5bkNCFnyYc5GeJ5TjB0cqb2YFqgJfR+FXh4ahvaT37j2W+k
    hBdv+SFlt/Mna/Be2XzE9+hAoYok+uY+X2gpN/8jKkcn9XummOjT5nAHlzy8fiXs7DKmPn
    irktVrIzXTXnjnNqNYlp+YVUDAoF/8ioOxZcaAyhb/dKrNVDik3T2uuf/Zcw
X-ME-Proxy: <xmx:yWEMayX7yTuix7l6sdPwweK7bpB_MSAHIjnL7B4rDv6Ya2AVe0MznA>
    <xmx:yWEMa-TuORKg8JfMS9OyaHDvlKZylyQiChTfnamfOsumooVAR5zFtQ>
    <xmx:yWEMayAV9CPSG1L---WIWLCEBBk9jzGGzHKrIL8kP2qeHzIoFLMwgg>
    <xmx:yWEMa1ICtsrtMl1lw8K4z5ytJKnXk7ibBr6_ST9wSCZLrLD-S6hF5g>
    <xmx:yWEMa7swea4UcW1ZProM5AFCPzXeUjTcHn24niDtb-8Zvhnt6ryKllqB>
Feedback-ID: i47b949f6:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 29 Nov 2026 12:32:57 -0500 (EST)
From: Janne Grunau <j@jannau.net>
Date: Sun, 29 Nov 2026 18:32:47 +0100
Subject: [PATCH v4 1/3] net: atlantic: AQC113: Clamp L2 filter count to [1,
 38]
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
Message-Id: <20261129-net-atlantic-aq113-apple-l2-filter-slots-v4-1-a3dcbe04967d@jannau.net>
References: <20261129-net-atlantic-aq113-apple-l2-filter-slots-v4-0-a3dcbe04967d@jannau.net>
In-Reply-To: <20261129-net-atlantic-aq113-apple-l2-filter-slots-v4-0-a3dcbe04967d@jannau.net>
To: Sukhdeep Singh <sukhdeeps@marvell.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Janne Grunau <j@jannau.net>, stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1686; i=j@jannau.net;
 s=yk2025; h=from:subject:message-id;
 bh=D/cslPXmHDYvMtGUwjiSM2i1GhrbQnRpDw63GJXWQ7I=;
 b=owGbwMvMwCW2UNrmdq9+ahrjabUkhmyexMMCSx8uSnmyJ2Tl4/vSqYab8q6bKrnUfXp0+HOg/
 7xjZxfId5SyMIhxMciKKbIkab/sYFhdoxhT+yAMZg4rE8gQBi5OAZjIqWUM/2tdJGsOicTu9lzi
 ELHv8f/r21S+lHAXrtxxZn5yZe+muAMM/2ud69fP3HEuQ0JJQy1tn8Cv/6vUSkUrVScXC1s2Xtr
 7lh8A
X-Developer-Key: i=j@jannau.net; a=openpgp;
 fpr=8B336A6BE4E5695E89B8532B81E806F586338419

Clamp l2_filter_count to 1 to `HW_ATL2_MAC_MAX - l2_filters_base_index`.
One slot is required for the MAC address. The validation of the firmware
supplied l2_filters_base_index ensures that at least 1 slot is
avialable.
The upper bound ensures that only valid L2 filter slots are programmed.

Fixes: 6c1ca112a6e4 ("net: atlantic: fix AQC113 HW init: ART, L2 filter slot, MAC address")
Cc: stable@vger.kernel.org
Signed-off-by: Janne Grunau <j@jannau.net>
---
 drivers/net/ethernet/aquantia/atlantic/hw_atl2/hw_atl2_utils_fw.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/aquantia/atlantic/hw_atl2/hw_atl2_utils_fw.c b/drivers/net/ethernet/aquantia/atlantic/hw_atl2/hw_atl2_utils_fw.c
index dc9b2ef4640b..38e9dd0477ed 100644
--- a/drivers/net/ethernet/aquantia/atlantic/hw_atl2/hw_atl2_utils_fw.c
+++ b/drivers/net/ethernet/aquantia/atlantic/hw_atl2/hw_atl2_utils_fw.c
@@ -4,6 +4,7 @@
  */
 
 #include <linux/iopoll.h>
+#include <linux/minmax.h>
 
 #include "aq_hw.h"
 #include "aq_hw_utils.h"
@@ -628,7 +629,8 @@ int hw_atl2_utils_get_filter_caps(struct aq_hw_s *self)
 	priv->l2_filters_base_index = filter_caps.l2_filters_base_index;
 	if (priv->l2_filters_base_index >= HW_ATL2_MAC_MAX)
 		priv->l2_filters_base_index = HW_ATL2_MAC_UC;
-	priv->l2_filter_count = filter_caps.l2_filter_count;
+	priv->l2_filter_count = clamp(filter_caps.l2_filter_count, 1U,
+				      HW_ATL2_MAC_MAX - priv->l2_filters_base_index);
 	priv->etype_filter_base_index = filter_caps.ethertype_filter_base_index;
 	priv->etype_filter_count = filter_caps.ethertype_filter_count;
 	priv->etype_filter_tag_top =

-- 
2.56.1

