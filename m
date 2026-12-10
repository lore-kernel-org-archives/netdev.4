Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.156.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796872812;
	b=rPLHVwO4lMYKehvhyUqeyeXOKK7uMkKb/yE6k4tVZPxtKNksa5pi/mSycn4kuVCFFkZI
	 0aryn8z8QHxcLWPseaCZqEc5HrAeq1w6j+FT+NLsW/UIAod5TGTebBaSbVbPGoEvTLsBY
	 lY7+4y2w/z2vBi+40cB3F63jOudICV3AeZ/tSuUrIZadkZTGQ1rOUJYEBbr1XCsUmMCJU
	 h7gy9S2126sc/zhELHe9JtmQ9n2/a7XgdEQkN/kfZOUb2uwYswJkbTs91T2P1qL3Xc7hT
	 FGED7P0IYKeM5CnUvbpVRmCt0i8Tije9q2zXF8yzbdign3MadLpNeEQxft+/92qjwww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872812;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version;
	bh=MlidM0j2SzgeDpCrbQCJCM7ihiqNu0+jhFqryuDsB8I=;
	b=0hjeH82/RNpK3nP2WSf39FMD66vwMS5vVC2VcXzYWHa55xDE7mXu19fP2gRWNXSiP6Qr
	 UnYttl9/q58MUPGKHoSvuGJain3LphG6EviMqVXtOvJk1XWTvmYFI3/xVkuWamWZmbWx9
	 3ozYhSMfjjz6A0M39D8QVRKvo2Z7h4JAOqb0lq0sqINKCFIN160q8IqbQDB6u3GnuK4Cr
	 l645/IadrDidGZ0nHQYdgg90iYaQFCF898QAEZDL9wYZCjAEKT8aQyJpDzca2y3gNi8Hu
	 rntar5zeggvFGEhh2f4qVIVpvHQivT7gr70FwVMvGlJsIIO9GgBMMTUcSkSi6A9P1OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=marvell.com;
	spf=pass smtp.mailfrom=marvell.com;
	dkim=pass header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=HqRU5foa;
	arc=none smtp.remote-ip=67.231.156.173
Received: from mx0b-0016f401.pphosted.com (mx0b-0016f401.pphosted.com [67.231.156.173])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26CF5606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 03:20:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26CF5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=marvell.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=marvell.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=HqRU5foa
Received: from pps.filterd (m0431383.ppops.net [127.0.0.1])
	by mx0b-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9MDCLx1543742;
	Wed, 9 Dec 2026 19:19:59 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=pfpt0220; bh=MlidM0j2SzgeDpCrbQCJCM7
	ihiqNu0+jhFqryuDsB8I=; b=HqRU5foaD5Os+j1AAtGOd/U6tJGEUyrjq/gXsre
	12mXIn4JgYi+1OyOl6adtYgcUUKdrq/IaBQob3uDH/CzQx00NApo1KlDt1wTUbG6
	cp/6VzzWWSePFZO+M+ccWoAP3Uat8782kV1z/7FZsAXk6sW1DmGHJR0SrRT+IaWo
	hmJ8oTkV0aTTs/GFmNjyVq+5lNd1TrFux4g/ARo4K/XUsBA0ZDVeMMiiH8n+0nHQ
	/tW46GGgYj+Ct0uDLfFTZlDIjdhebGLZ0jHM9+0c2WfO1P+n2SpfAN3DAgXJXGK1
	E1LNZTkdxGFnmRGk8yTdVSxwyWaYOOmEqrVWHjjQ+3AjjJQ==
Received: from dc6wp-exch02.marvell.com ([4.21.29.225])
	by mx0b-0016f401.pphosted.com (PPS) with ESMTPS id 4jffk290xc-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 19:19:59 -0800 (PST)
Received: from DC6WP-EXCH02.marvell.com (10.76.176.209) by
 DC6WP-EXCH02.marvell.com (10.76.176.209) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.17; Wed, 9 Dec 2026 19:19:55 -0800
Received: from maili.marvell.com (10.69.176.80) by DC6WP-EXCH02.marvell.com
 (10.76.176.209) with Microsoft SMTP Server id 15.2.2562.17 via Frontend
 Transport; Wed, 9 Dec 2026 19:19:55 -0800
Received: from localhost.localdomain (unknown [10.28.36.165])
	by maili.marvell.com (Postfix) with ESMTP id C078F3F7074;
	Wed,  9 Dec 2026 19:19:52 -0800 (PST)
From: Ratheesh Kannoth <rkannoth@marvell.com>
To: <kuba@kernel.org>, <netdev@vger.kernel.org>, <rkannoth@marvell.com>
CC: <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
        <pabeni@redhat.com>, <sgoutham@marvell.com>
Subject: [PATCH net] octeontx2-af: cn20k: fix X2 rule in X4 slot matching all traffic
Date: Thu, 10 Dec 2026 08:49:41 +0530
Message-ID: <20261210031941.1808953-1-rkannoth@marvell.com>
X-Mailer: git-send-email 2.43.0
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
Content-Type: text/plain
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAxMiBTYWx0ZWRfX00Kt0imq2Tni
 VHMS+joJI1BG4k6KMZ8MBn507zjZOvJG0FdNbA7u4RWAP/TuaMIzqsi0pzkfzrd8a2Pd5OJ5Qcd
 PsZmMltBhh+bqb3cFwFliEmcWPv7YxM=
X-Proofpoint-ORIG-GUID: AlLHi1VoIM0lp2xjpdxdGvl0nfpNJuGB
X-Proofpoint-GUID: AlLHi1VoIM0lp2xjpdxdGvl0nfpNJuGB
X-Authority-Analysis: v=2.4 cv=feY4WEQF c=1 sm=1 tr=0 ts=6b1a1a5f cx=c_pps
 a=gIfcoYsirJbf48DBMSPrZA==:117 a=gIfcoYsirJbf48DBMSPrZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=l0iWHRpgs5sLHlkKQ1IR:22
 a=qit2iCtTFQkLgVSMPQTB:22 a=M5GUcnROAAAA:8 a=j260u6OCnpG53D1AbF8A:9
 a=OBjm3rFKGHvpk9ecZwUJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAxMiBTYWx0ZWRfX/+RYJNIsqa1j
 53E+JrQCbusnY/mpF03nRqmVqzWYL3HTqRq4du7eua0A9CF7FHhzyYtfCBvniS6cMlgyjyrMMnv
 Ts1eDdRiizcU5teheUY73P6lzxiz5eoGj8d52Rb7rBm8HFycfemCsDqzvsTONlFvem4FfET1SiM
 l4XAECx55SkCfqUkJXjaTDnOu7kgXam7CNsVZd98cBsjmLMiRcWgMZL7HB+xdsGBLqVVr4zwyn0
 /1aTZxnCeqmABBTSxdibXmAUatm1HWo+GuTON97NAz1Rf5AobR4m5e8RkDzvN2wurpAmPGa58B5
 xo1epwydwpIN+0lRAM0e3oY+ivMwXNsqWDK/dnLC4pXkpxiYjA6uKUNlF8gXb47Pwyyq/RdokbJ
 MbgM+HSVvcKBjkz6MEQxU2Uq9m/NQNk+QyqR9r61J6RRAdzgs171KGPgQXDjWru7k42xh9NN1Hg
 7S3Y37Xq/GO3+l4PHRA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01

In dynamic profile, ntuple slots are X4 but an X2-sized rule is written
into them with the key type ignored. This was applied to both banks, so
bank 1 (KW4-KW7, all wildcard) could match on its own and steer every
RX packet to the rule's action, ignoring channel and VLAN.

Ignore the key type only in bank 0 and keep the X4 key type in
bank 1.

Fixes: 9000cada7aa9 ("octeontx2-af: npc: cn20k: Allocate MCAM entry for flow installation")
Signed-off-by: Ratheesh Kannoth <rkannoth@marvell.com>
---
 drivers/net/ethernet/marvell/octeontx2/af/cn20k/npc.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/marvell/octeontx2/af/cn20k/npc.c b/drivers/net/ethernet/marvell/octeontx2/af/cn20k/npc.c
index 7a2a2e7335e0..6cd17ab68ee6 100644
--- a/drivers/net/ethernet/marvell/octeontx2/af/cn20k/npc.c
+++ b/drivers/net/ethernet/marvell/octeontx2/af/cn20k/npc.c
@@ -1002,7 +1002,8 @@ static void npc_cn20k_config_kw_x2(struct rvu *rvu, struct npc_mcam *mcam,
 	 * req_kw_type will be x2, and kw_type will be x4.
 	 * So in the case ignore kw bits in mcam.
 	 */
-	if (kw_type == NPC_MCAM_KEY_X4 && req_kw_type == NPC_MCAM_KEY_X2) {
+	if (kw_type == NPC_MCAM_KEY_X4 && req_kw_type == NPC_MCAM_KEY_X2 &&
+	    bank == 0) {
 		kw_type = 0;
 		kw_type_mask = 0;
 	}
-- 
2.43.0

