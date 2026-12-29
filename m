Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.165.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798564237;
	b=2VcwD+tNrI4k7e3jykrulFIiIiFn9wQjMGBF2mVNhjYuYRsELW8fZTIkB1zwnicmYfsm
	 amDbgVcFY3OB/83EsbwPQzH9/QJtaj8xhJtX8O1s3N1XLxmEIRZBlBGiQHQ3arT6EWVtX
	 eZMtiZFyHF4Ej6GgdPUnzVT8a5RY7udAEDdzKvAnYANvONppboT86e/t+CyfVnopNXohC
	 vOQs9jrwScwNcgMWZ8aPCmbUGzCu8wJCjdW3j7pjMJqIBbwtPnrCnfCFiqUuWUk+YK67F
	 Y16Vbq2Atw0yMbT/LylEB3phjFsIM7j2UcXa2K7BXUD3cO28z7c7g9rWcgVlt0w3p8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798564237;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Reinject:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info;
	bh=eMur/rAiWAx+UmGk5iXPlG8Rk0s0OVDBFp4Qwx2QIR8=;
	b=KqMo+VRBX7Zf+vl+PTplSS+8U/tRzx1rgnojX9ghgsqNTervAD4bqRSwIoh/93BxeAYW
	 1/RvvJBAdsiA+oax4m9tXSomLZR7eVQbhJLV+iAPukUh3ZIOFaaNOPITVNJUsRsjjW5hU
	 a9TTdn4EjjuIIcQmXcW3fxHf8gzQbbj5OarUZi9i9fkxV9O8/9q57ZDHMEyCiQ5dJmF0Z
	 rj0LSd236R/tcg9Tqi6kl7TWKA0ab9rkanXmbFBF9ItFzQ6C89bGMRrrrNVdtSCwxk0+E
	 i18fFZUUmDYDLJy5TmS8oV+71mrtq8vuOYzT7cfSctGmgiNHrAIRmE/Yi0m9spg0shQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=KE9PTupE;
	arc=none smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0952606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 17:10:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0952606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=KE9PTupE
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTBti692440457;
	Tue, 29 Dec 2026 17:10:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=corp-2026-11-19; bh=eMur/rAiWAx+UmGk5iXPlG8Rk0s0O
	VDBFp4Qwx2QIR8=; b=KE9PTupEyBL9eG+kxWTE/+xiWTBKB2bK22VYFRJooudz8
	EFV3onVd008WBmvyR0Op0ltMg7/Pw78t871qUC2sYtvJ7QAAmeZznZUBDGC/GHlk
	yQTePvDHkuvaX5EDNzN70KahZZOvxc268UgNQ9neLe2MdbdiWuRzgEmt5p502mLf
	eoFGOMA6ogLUw8z4b8k7uDCP3L41pq5mrcqg8bZmpGf50gSAimTEsxAkdarpg2SA
	wAivqIqJMCwF5ukpoyDe+hg4zYReP7Cimm0uqcesLpaYHVTdHyAUvjsmCCa34WHT
	7X1yEGYASoloD43YxPjO4oCgJRiCt49KfFLjpzA8g==
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jt5f7aw0x-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Tue, 29 Dec 2026 17:10:22 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTGE4Tc3504576;
	Tue, 29 Dec 2026 17:10:22 GMT
Received: from ca-dev112.us.oracle.com (ca-dev112.us.oracle.com [10.129.136.47])
	by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTP id 4jvdbg4pky-1;
	Tue, 29 Dec 2026 17:10:22 +0000 (GMT)
From: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
To: sridhar.samudrala@intel.com, andrew+netdev@lunn.ch, davem@davemloft.net,
        edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
        netdev@vger.kernel.org
Cc: harshit.m.mogalapalli@oracle.com
Subject: [PATCH net] net: net_failover: accept only the primary while it is present
Date: Tue, 29 Dec 2026 09:10:21 -0800
Message-ID: <20261229171021.2457527-1-harshit.m.mogalapalli@oracle.com>
X-Mailer: git-send-email 2.55.0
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
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_04,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 bulkscore=2 suspectscore=0 mlxscore=0 mlxlogscore=999 spamscore=0
 phishscore=0 malwarescore=0 lowpriorityscore=2 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290068
X-Proofpoint-ORIG-GUID: _HUd2UY8w6r2qsRxBIVutaR5u_j57BBj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA2OCBTYWx0ZWRfXwMcv0LCw4Dui
 FIiz41g/Ba094+LbvyflP9ktkJ/ohfpevdEcfgdohBnyJy4bRfiI3pH10zl44UUGY49BvGi2wiG
 Yf+xHYy5Yh+mLtBaiR7xuUwmNwwpw8uytUEGNFvOAGwIGg1bDeZZvpZOEyKykg7jrLYV6bks7cz
 4oYsXzmMpxBtoaXmepNizmuaSKXMxlQ2IuJiZwQjLH4MRpNlno+dC+y0ihtfu1+i7AzdXvTnEmR
 blXftqBtnAdysDBZKoMAjmIiOo/HleJJfbAEfc+OjPbsSwb83g3HXo9SzVJMIoV5dpLWWxQdCc4
 GiZCcQNKr15CdlvXTXfbaQZlf2LMUKyEjNysa2xUA7SMJwFOmdnxKdYFOJQNdcpQDlqmylqP5lE
 B1VuCTh8c7SwfhMpERzjtruX5FKam312GeEJbbuz2KAXaNp0a9qbnBvJytKlwT2PfT4vE6aUyqw
 GsAU/rbsRkEMS2/RCYA==
X-Proofpoint-GUID: _HUd2UY8w6r2qsRxBIVutaR5u_j57BBj
X-Authority-Analysis: v=2.4 cv=MKH1C8Zl c=1 sm=1 tr=0 ts=6b33e97e b=1 cx=c_pps
 a=WeWmnZmh0fydH62SvGsd2A==:117 a=WeWmnZmh0fydH62SvGsd2A==:17
 a=H-xxkNIak4JP9GZ8:21 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=jiCTI4zE5U7BLdzWsZGv:22 a=EIcjfB9IiI4px24ztqRk:22 a=yPCof4ZbAAAA:8
 a=Q3Vq1ynbKdicUbj3cOIA:9 a=WmVTiCyuxqgg3mnwYu6p:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA2OCBTYWx0ZWRfX4J1RBQC3ij2T
 G4X/yhOxWopcX8wnKHo4WWKW7rxzMIpvol8rcuwNEBIJlwKGIYB3LFXDFwjU4ojS+nA/bIJTIrI
 zL0OS/eqEIut6zuwpC6Igwd3dJxTeSWpmRRoqOX1TkeMrgmR0nbY

The failover receive handler is installed before slave_register() opens
a running master's standby. A packet received during that open can
arrive before standby_dev is published. With a primary already attached,
the old comparison misses the standby and passes its packet to the
master.

When a primary is present, pass packets to the master only when they
came from that primary. This also covers a standby whose registration
has not finished, without publishing partially initialized state.

Tool use: Codex identified this problem and helped craft the fix.

Fixes: cfc80d9a1163 ("net: Introduce net_failover driver")
Signed-off-by: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
---
 drivers/net/net_failover.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/net/net_failover.c b/drivers/net/net_failover.c
index c4d39f8b8802..7ade04a9f916 100644
--- a/drivers/net/net_failover.c
+++ b/drivers/net/net_failover.c
@@ -360,12 +360,12 @@ static rx_handler_result_t net_failover_handle_frame(struct sk_buff **pskb)
 	struct sk_buff *skb = *pskb;
 	struct net_device *dev = rcu_dereference(skb->dev->rx_handler_data);
 	struct net_failover_info *nfo_info = netdev_priv(dev);
-	struct net_device *primary_dev, *standby_dev;
+	struct net_device *primary_dev;
 
 	primary_dev = rcu_dereference(nfo_info->primary_dev);
-	standby_dev = rcu_dereference(nfo_info->standby_dev);
 
-	if (primary_dev && skb->dev == standby_dev)
+	/* A standby can receive before slave_register() publishes it. */
+	if (primary_dev && skb->dev != primary_dev)
 		return RX_HANDLER_EXACT;
 
 	skb->dev = dev;
-- 
2.55.0

