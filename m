Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.156.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797931765;
	b=mGdfS9CDW6ejn1U6XldeeW0J60BH0+7LXt9OVThkg7kBDxnyq5NCb5V0tT73eF5TtA1T
	 Y6lXvJlv9ZzpjbDYGC2UDz+uAK4NoMKZvXfHAzj/658Lvqd5SfElktudIRxQZhAIsgHVQ
	 SLEy3cY8zBdCAwhyXEYgKJxCFgbMs9HEzRidVtFL4nsJRPF60r9CluifJCnFSWaF7PaY+
	 MDAGZqm7RPOgSO+Jiypo8Twwrj8doMHW/giivu57hFgXmB9COqI8476Fd5aGjoRNCtO9h
	 A07zTJ1wzSpZ98qZYMTtVL07b0oY1WXygc6RvOOmynrkJyNu4V3Hzo2oRqfDCyvbyBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797931765;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version;
	bh=/hahSK7Ju5S0K4KUZkzhIZK/EWmNppX9TCKa+jeCPDM=;
	b=GExsOSrmBbpaG92eDlOXvOdWloVUUy3t7Zich6klJFxTvJZAns6a2f6tyb03S70gSXJT
	 2yFDp0ke4IU2Yl3pAxlGcJ3V2NyrkgtJ3nC9pkVpWpqu+TCe1F0grNntbcI2i5FHARq03
	 p1YjHbYDmJNbJMooLuI+XfX/mgL0lJU2bOBlTrvPz8QR0btA/ig0BgcDHKUzOi34n9769
	 JjMo/TgrlYcVoGz4bw+HKtDY44WWP5Pein7GOVyNCGGIiDrz4quCzCLBuwzIaJl53pMh9
	 ywY5DUDF9hE7dhBuaX4PNzwnlyMMhRdZ7E4qwTEYP1YVmeRdRO4PlVckppkvkPOebmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=marvell.com;
	spf=pass smtp.mailfrom=marvell.com;
	dkim=pass header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=OjrAEwun;
	arc=none smtp.remote-ip=67.231.156.173
Received: from mx0b-0016f401.pphosted.com (mx0b-0016f401.pphosted.com [67.231.156.173])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 416AB606A31A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 09:29:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 416AB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=marvell.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=marvell.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=OjrAEwun
Received: from pps.filterd (m0045851.ppops.net [127.0.0.1])
	by mx0b-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9CPIR4005169;
	Tue, 22 Dec 2026 01:28:58 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=pfpt0220; bh=/hahSK7Ju5S0K4KUZkzhIZK
	/EWmNppX9TCKa+jeCPDM=; b=OjrAEwundCVjowEnu+H90Z73pCs4oxhQ3gLNLqg
	aYkLnX5tNlYD0hPp/IxC+lKbSDcj2qSUnRbduWTYZbgKX0PzlUBxQ2Dq+LcExHfp
	CpbccnstEm62m1T6q5k3txem/dEoeZKpX+QF3W+QL1sNJxzDjdRAFTO+Evtb+POp
	YrlRo2NQKdDK3IJ18fjZZsM1zkuW4zFgCxA4InlbDCwb4FywgGiJs3vI/1txUXSu
	RO+BN5ZRgnulmd5u894TxBVOLgIOEiq1XafX4S3dCK69hFNwM1uCmjbCwkT7rxQI
	QYgXVTA9rQowL13BtSiBTBl0kzqVbPzu76ugPo6m765HRKw==
Received: from dc5-exch05.marvell.com ([199.233.59.128])
	by mx0b-0016f401.pphosted.com (PPS) with ESMTPS id 4jqpcdr105-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 01:28:58 -0800 (PST)
Received: from DC5-EXCH05.marvell.com (10.69.176.209) by
 DC5-EXCH05.marvell.com (10.69.176.209) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.17; Tue, 22 Dec 2026 01:28:57 -0800
Received: from maili.marvell.com (10.69.176.80) by DC5-EXCH05.marvell.com
 (10.69.176.209) with Microsoft SMTP Server id 15.2.2562.17 via Frontend
 Transport; Tue, 22 Dec 2026 01:28:57 -0800
Received: from sjc4ccscust-vm03.sclab.marvell.com (unknown [10.110.24.73])
	by maili.marvell.com (Postfix) with ESMTP id 4E9C33F707C;
	Tue, 22 Dec 2026 01:28:57 -0800 (PST)
From: Harshal Chaudhari <hchaudhari@marvell.com>
To: <netdev@vger.kernel.org>, <davem@davemloft.net>, <kuba@kernel.org>,
        <marcin.s.wojtas@gmail.com>, <linux@armlinux.org.uk>
CC: <edumazet@kernel.org>, <pabeni@redhat.com>, <andrew+netdev@lunn.ch>,
        <hbh25y@gmail.com>, <rmk+kernel@armlinux.org.uk>,
        <dingwei@marvell.com>, <salee@marvell.com>,
        Harshal Chaudhari <hchaudhari@marvell.com>
Subject: [PATCH net] net: mvpp2: fix false -EMSGSIZE in ethtool rule dump
Date: Tue, 22 Dec 2026 09:28:54 +0000
Message-ID: <20261222092854.406480-1-hchaudhari@marvell.com>
X-Mailer: git-send-email 2.25.1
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyMSBTYWx0ZWRfX1qQhzBYeC1M5
 EO928Q6rypRnQu9W9SHiczsxhRVmE+JdDGe6d0+LzLHhlkU5NKpnaCME5fRmAfF/OXWdxQW7vx/
 Ttez8kvn4bLEF+MDnlZaRqrmV2lw9URqYl5RQ8lXBFY0dOKkYNJNQqE8kCqJEZq+wZWz4Au+jj0
 5yGi8PplWGN2poFV1akroHtWPZpmlIv5KOmPspcBZfF9chfSl3fwZ34YsNsHDEQ1yl2Rlbf/pod
 mcMEjeADhgB2puCrmP4HvT3Y1CdSYwxlBnN3v+FiAKnBw1f+BHt5QUJiwhcjcX6+4gIcRYaowpf
 FvZgYRAUEiR6VtVVA8l8m6Mzzs+6utKbU8gJ3E70ZB9i0VsaSBlwnNpY3hdOSiOqourJESZIphf
 lWDbRkJMpXUO9qRc2uPLrZcbR4unWx5mPf/l+NT04u6D5UVxdgjRbmWqMmdtdOMv8H28f8fFcWp
 Wt2Ro1GTp3M2jMQwrmw==
X-Authority-Analysis: v=2.4 cv=IuSL47/g c=1 sm=1 tr=0 ts=6b2a42da cx=c_pps
 a=rEv8fa4AjpPjGxpoe8rlIQ==:117 a=rEv8fa4AjpPjGxpoe8rlIQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=l0iWHRpgs5sLHlkKQ1IR:22
 a=QXcCYyLzdtTjyudCfB6f:22 a=M5GUcnROAAAA:8 a=2sjYKZEqoPNpGt_UQxcA:9
 a=OBjm3rFKGHvpk9ecZwUJ:22
X-Proofpoint-ORIG-GUID: O7SQ3f0x5-vNoatGXI_iPpmG66hTLeWg
X-Proofpoint-GUID: O7SQ3f0x5-vNoatGXI_iPpmG66hTLeWg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyMSBTYWx0ZWRfX/6u7b3neL3dh
 fHksWX3ammtx96Gk47/ha9P35k2zrD+7HD5dwJ0d7emkKas6OQ1IPs4GKAsLzMG9p+q5ko2KTt3
 nTox0EBiCAb3hVws9CcnOb77aClckNo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01

mvpp2_ethtool_get_rxnfc() checks, for each of the
MVPP2_N_RFS_ENTRIES_PER_FLOW slots, whether the buffer provided by
userspace is full before looking at whether the slot holds a rule.
Once the buffer is full, a later empty slot makes ETHTOOL_GRXCLSRLALL
fail with -EMSGSIZE although every rule has already been copied.

For example, with a single rule in slot 0, rule_cnt is 1, so the check
fires on slot 1 and "ethtool -n" fails.

Check for a full buffer only when a rule is about to be added. This
keeps the protection against writing past the buffer.

Fixes: 51fe0a470543 ("net: ethernet: mvpp2_main: fix possible OOB write in mvpp2_ethtool_get_rxnfc()")
Signed-off-by: Harshal Chaudhari <hchaudhari@marvell.com>
---
 drivers/net/ethernet/marvell/mvpp2/mvpp2_main.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/marvell/mvpp2/mvpp2_main.c b/drivers/net/ethernet/marvell/mvpp2/mvpp2_main.c
index 35adcee9aa24..920f20f0ed93 100644
--- a/drivers/net/ethernet/marvell/mvpp2/mvpp2_main.c
+++ b/drivers/net/ethernet/marvell/mvpp2/mvpp2_main.c
@@ -5618,13 +5618,13 @@ static int mvpp2_ethtool_get_rxnfc(struct net_device *dev,
 		break;
 	case ETHTOOL_GRXCLSRLALL:
 		for (i = 0; i < MVPP2_N_RFS_ENTRIES_PER_FLOW; i++) {
-			if (loc == info->rule_cnt) {
-				ret = -EMSGSIZE;
-				break;
-			}
-
-			if (port->rfs_rules[i])
+			if (port->rfs_rules[i]) {
+				if (loc == info->rule_cnt) {
+					ret = -EMSGSIZE;
+					break;
+				}
 				rules[loc++] = i;
+			}
 		}
 		break;
 	default:
-- 
2.25.1

