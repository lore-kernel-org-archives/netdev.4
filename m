Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.220.189.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796931544;
	b=Wcq8kZyh1xBJoyMmRhjJWCAVzu0jm7OF5vBXLIooy0TzlXrA7MEIpRN/6Jr/qVbW/Nsg
	 unjyJlQpLHEdfmIIoZhoOkYlTJMF4i7UPN4eQ5BAYI2/McW/P9jmg7JU5nKu+li7gLvHR
	 T06xMczpF8B4wYoQ9lofv0OCR9kKUEPInlXVdmetjLKoVTGrr+/rUX9UZTk5hwydfTQlL
	 xp11dhd5JIfTcdEDsA3/YfBOXSoEl993tC54UTvKWr/ZYgvFXvzFj/CKrDbJIQJUsPCPQ
	 PLNWkZeayidGXvx2jDIi7BrGW8fKAZWmSDSR7QxgJXRAa6pb5oIEcbsoQ9ZI0K3CDZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796931544;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-UID:X-Rspamd-UID;
	bh=/96qwNiTws1YGE49rQ6HQfCTBuOKd+NAyctvo7+mJ6U=;
	b=GiYgcpBB4IpSSaJg7rFwwmPVOkZ9UNVQAzHYRKf2jJ6PxwMFgHXGsq4o+KilRR65Mkft
	 2pSJw8uTkRPQbNVY+kdtXlf2yzZjcJyBOqTPotcORHaSLtzxv8+SF7cfs545bijfzwlkw
	 DAJFu2iCMZrVkjG3rpOgRbEu21YUUOeOyAiqcjnRFfPWMMUDaQIdD/zE6ezaoPnzfMaUS
	 Chzly1/puEHDuqMrNpKtW9d7d1Aad7o+LdJI5yKqXkDDLsCRQM51+IVlSPLWYGhd1+rVK
	 APX44qclBDUE4C+hSZHBn4oR2roMCYeVELSTHE4E6dhNCP+OcGW81pSutFIJheYoyYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tk154.de;
	spf=pass smtp.mailfrom=tk154.de;
	dkim=pass header.d=tk154.de header.i=@tk154.de header.a=rsa-sha256 header.s=DKIM001 header.b=hsrP0ZFy;
	arc=none smtp.remote-ip=85.220.189.106
Received: from smtp10.goneo.de (smtp10.goneo.de [85.220.189.106])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE2AB60A2611;
	Thu, 10 Dec 2026 19:39:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE2AB60A2611
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=tk154.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tk154.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tk154.de header.i=@tk154.de header.a=rsa-sha256 header.s=DKIM001 header.b=hsrP0ZFy
Received: from hub2.goneo.de (hub2.goneo.de [IPv6:2001:1640:5::8:53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by smtp10.goneo.de (Postfix) with ESMTPS id 676E824062F;
	Thu, 10 Dec 2026 20:38:57 +0100 (CET)
Received: from hub2.goneo.de (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by hub2.goneo.de (Postfix) with ESMTPS id 107E0240090;
	Thu, 10 Dec 2026 20:38:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tk154.de; s=DKIM001;
	t=1796931535;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/96qwNiTws1YGE49rQ6HQfCTBuOKd+NAyctvo7+mJ6U=;
	b=hsrP0ZFyc1pVhVeGjC2TlCFvxOyZ1/eYYj9JN3Yfw8UQGLqx+4Xv1kFUvLDRPGhfa2O0Eu
	TydRrFE6zSFEgHtz+awcIMtxUqmBh9+gxgAJumib0KX5fc9WCwmL68xeuaapsEuNO9IM1/
	tWGxBlYpPHONPvFefYz1QXntr+U1yWpeofxzSmoA7iBGwrqjGKx+nUiRGP4MhVVYT8GPDN
	lySbCOU8eEEPQJ7PFkuD3VBWmV+4sEXW/lkmvFpfuZD84cGbhpHwu3Jev50xqvWAi/v+Am
	Yj+CzUHpmIPDpbqeWRvMaLHUV3m6beKYpi3mcINhdb//ZU++A/4KEaCZjiPWOA==
Received: from CASE (unknown [195.37.88.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by hub2.goneo.de (Postfix) with ESMTPSA id 891C424023F;
	Thu, 10 Dec 2026 20:38:54 +0100 (CET)
From: Til Kaiser <mail@tk154.de>
To: netdev@vger.kernel.org
Cc: Luo Jie <jie.luo@oss.qualcomm.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Lei Wei <quic_leiwei@quicinc.com>,
	Suruchi Agarwal <quic_suruchia@quicinc.com>,
	Pavithra R <quic_pavir@quicinc.com>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-doc@vger.kernel.org,
	Til Kaiser <mail@tk154.de>
Subject: [PATCH net-next v3 8/8] net: ethernet: qualcomm: ppe: Add IPQ5332 counter debugfs support
Date: Thu, 10 Dec 2026 20:38:23 +0100
Message-ID: <20261210193823.1419650-9-mail@tk154.de>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210193823.1419650-1-mail@tk154.de>
References: <20261210193823.1419650-1-mail@tk154.de>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-UID: 259d94
X-Rspamd-UID: a4621d

IPQ5332 has three BM silent-drop counters, one per PPE port, and ten
used-buffer and reacted-buffer counters, one per BM port. Its drop-stat
table contains two banks of ten entries, for buffer allocation failures
and flow-control drops. Limit debugfs reads and clears accordingly.

Signed-off-by: Til Kaiser <mail@tk154.de>
---
 drivers/net/ethernet/qualcomm/ppe/ppe_regs.h | 24 +++++++++++++++-----
 1 file changed, 18 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/qualcomm/ppe/ppe_regs.h b/drivers/net/ethernet/qualcomm/ppe/ppe_regs.h
index 967fd7b5e6f9..3bf80d77c648 100644
--- a/drivers/net/ethernet/qualcomm/ppe/ppe_regs.h
+++ b/drivers/net/ethernet/qualcomm/ppe/ppe_regs.h
@@ -20,8 +20,10 @@
 #define PPE_DROP_CNT_TBL_ADDR			0xb024
 #define PPE_DROP_CNT_TBL_IPQ9574_ENTRIES	8
 #define PPE_DROP_CNT_TBL_IPQ5424_ENTRIES	4
+#define PPE_DROP_CNT_TBL_IPQ5332_ENTRIES	3
 #define PPE_DROP_CNT_TBL_ENTRIES(ppe_dev)					\
-	((ppe_dev)->type == IPQ5424_PPE ? PPE_DROP_CNT_TBL_IPQ5424_ENTRIES :	\
+	((ppe_dev)->type == IPQ5332_PPE ? PPE_DROP_CNT_TBL_IPQ5332_ENTRIES :	\
+	 (ppe_dev)->type == IPQ5424_PPE ? PPE_DROP_CNT_TBL_IPQ5424_ENTRIES :	\
 					  PPE_DROP_CNT_TBL_IPQ9574_ENTRIES)
 #define PPE_DROP_CNT_TBL_INC			4
 
@@ -29,8 +31,10 @@
 #define PPE_DROP_STAT_TBL_ADDR			0xe000
 #define PPE_DROP_STAT_TBL_IPQ9574_ENTRIES	30
 #define PPE_DROP_STAT_TBL_IPQ5424_ENTRIES	38
+#define PPE_DROP_STAT_TBL_IPQ5332_ENTRIES	20
 #define PPE_DROP_STAT_TBL_ENTRIES(ppe_dev)					\
-	((ppe_dev)->type == IPQ5424_PPE ? PPE_DROP_STAT_TBL_IPQ5424_ENTRIES :	\
+	((ppe_dev)->type == IPQ5332_PPE ? PPE_DROP_STAT_TBL_IPQ5332_ENTRIES :	\
+	 (ppe_dev)->type == IPQ5424_PPE ? PPE_DROP_STAT_TBL_IPQ5424_ENTRIES :	\
 					  PPE_DROP_STAT_TBL_IPQ9574_ENTRIES)
 #define PPE_DROP_STAT_TBL_INC			0x10
 
@@ -442,13 +446,17 @@
 /* Counters for PPE buffers used for packets cached. */
 #define PPE_BM_USED_CNT_TBL_IPQ9574_ADDR	0x6001c0
 #define PPE_BM_USED_CNT_TBL_IPQ5424_ADDR	0x600220
+#define PPE_BM_USED_CNT_TBL_IPQ5332_ADDR	0x6001c0
 #define PPE_BM_USED_CNT_TBL_ADDR(ppe_dev)					\
-	((ppe_dev)->type == IPQ5424_PPE ? PPE_BM_USED_CNT_TBL_IPQ5424_ADDR :	\
+	((ppe_dev)->type == IPQ5332_PPE ? PPE_BM_USED_CNT_TBL_IPQ5332_ADDR :	\
+	 (ppe_dev)->type == IPQ5424_PPE ? PPE_BM_USED_CNT_TBL_IPQ5424_ADDR :	\
 					  PPE_BM_USED_CNT_TBL_IPQ9574_ADDR)
 #define PPE_BM_USED_CNT_TBL_IPQ9574_ENTRIES	15
 #define PPE_BM_USED_CNT_TBL_IPQ5424_ENTRIES	19
+#define PPE_BM_USED_CNT_TBL_IPQ5332_ENTRIES	10
 #define PPE_BM_USED_CNT_TBL_ENTRIES(ppe_dev)					\
-	((ppe_dev)->type == IPQ5424_PPE ? PPE_BM_USED_CNT_TBL_IPQ5424_ENTRIES : \
+	((ppe_dev)->type == IPQ5332_PPE ? PPE_BM_USED_CNT_TBL_IPQ5332_ENTRIES : \
+	 (ppe_dev)->type == IPQ5424_PPE ? PPE_BM_USED_CNT_TBL_IPQ5424_ENTRIES : \
 					  PPE_BM_USED_CNT_TBL_IPQ9574_ENTRIES)
 #define PPE_BM_USED_CNT_TBL_INC			0x4
 #define PPE_BM_USED_CNT_VAL			GENMASK(10, 0)
@@ -456,13 +464,17 @@
 /* Counters for PPE buffers used for packets received after pause frame sent. */
 #define PPE_BM_REACT_CNT_TBL_IPQ9574_ADDR	0x600240
 #define PPE_BM_REACT_CNT_TBL_IPQ5424_ADDR	0x600280
+#define PPE_BM_REACT_CNT_TBL_IPQ5332_ADDR	0x600240
 #define PPE_BM_REACT_CNT_TBL_ADDR(ppe_dev)					\
-	((ppe_dev)->type == IPQ5424_PPE ? PPE_BM_REACT_CNT_TBL_IPQ5424_ADDR :	\
+	((ppe_dev)->type == IPQ5332_PPE ? PPE_BM_REACT_CNT_TBL_IPQ5332_ADDR :	\
+	 (ppe_dev)->type == IPQ5424_PPE ? PPE_BM_REACT_CNT_TBL_IPQ5424_ADDR :	\
 					  PPE_BM_REACT_CNT_TBL_IPQ9574_ADDR)
 #define PPE_BM_REACT_CNT_TBL_IPQ9574_ENTRIES	15
 #define PPE_BM_REACT_CNT_TBL_IPQ5424_ENTRIES	19
+#define PPE_BM_REACT_CNT_TBL_IPQ5332_ENTRIES	10
 #define PPE_BM_REACT_CNT_TBL_ENTRIES(ppe_dev)					\
-	((ppe_dev)->type == IPQ5424_PPE ? PPE_BM_REACT_CNT_TBL_IPQ5424_ENTRIES :	\
+	((ppe_dev)->type == IPQ5332_PPE ? PPE_BM_REACT_CNT_TBL_IPQ5332_ENTRIES :	\
+	 (ppe_dev)->type == IPQ5424_PPE ? PPE_BM_REACT_CNT_TBL_IPQ5424_ENTRIES :	\
 					  PPE_BM_REACT_CNT_TBL_IPQ9574_ENTRIES)
 #define PPE_BM_REACT_CNT_TBL_INC		0x4
 #define PPE_BM_REACT_CNT_VAL			GENMASK(8, 0)
-- 
2.56.1

