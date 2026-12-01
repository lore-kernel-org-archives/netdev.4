Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796151793;
	b=CV1hK78awvLARzk9LAKrUR/1gf7K7cOplKEw2SPlBazb6vwTwZkbhRSgTYOEn4W462Xm
	 Mw3DvZ3ZKafygOHD8WJRKGUHhhZIg7L5u4/UWHy5DdpT1OMWfrbmJ/SlsbDPdNWWhUmqW
	 oaQ72tC85v2kgP1ARqIaGF4HZfmVwkyBoeRFwiQTHy3XdhFy8fRQAFkO5DE34eCzJYDPW
	 /35ixFthEGXjfm2VbhhhFqOn0mAq1smnupFk4BfP/tKaD6lQXsUxQVZHiz3JFP67J5Unl
	 NHYiyQcV2xXxAcBJB53jeA2MYKEcL7dgASEWSBs9ghRlPNGHzP0WSTPUw66j0Wvz+SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796151793;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yy+7eXoOyc+jtDlet7146vjaVVDLPux1gfhfRPZGfNk=;
	b=kQkL7/eqWd/KywqHQZ4ZyLA+4gKeC06VdiFLkC3CEOJ+PaEpSzp+o1+Gaol9mad+cI/0
	 OdlH+FUvlQozYr5GxQLwCga/lG2fBF7x+U99GiTaiCYeSay52lbGg7D2RV/Yd1vdjpOW+
	 O+CI+8/dqQxhmYtrCFAveqKikjJCww53YZIZ9tZ7m9aHiTTkWj7zsWw8pLF0/R5F/ybvY
	 MqLN5B8NdSoAORwgHxmjmZF0Us9VWktucohXTMVoz3jMHmgsgO0k/Ee6EAXYg99rAkx03
	 SL+SvDgNZAWF02O7E7/CPfqUmRLCKUhsQIdBnN6RwbQWFrUTOn35yFSe8UmIEtiMyPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="j8/5K3e/";
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D200606A31A
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 19:03:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D200606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=j8/5K3e/
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F5kUw2132191;
	Tue, 1 Dec 2026 19:02:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=yy+7eXoOyc+jtDlet
	7146vjaVVDLPux1gfhfRPZGfNk=; b=j8/5K3e/ES5K5KGdz9qpB0lPIMA2tkqYt
	VscuiyHWA2fqZeTUmjxTQJzxOCkMQaAgNarwLYAkrvzsrofG9HFUndgieUjKluSu
	vWjsHNEnqNVP+L5xO8gqv1+T7JLtjhfFt1RZKkLiZo2aAmhTAfHqJJ41F+JBVTwR
	7fftibgjMbbcj5MC5nGZgw8LzGQfQYXDPSX11qZ0CMZPzrwgLQo35yvL10c2OWBG
	hEMFSp8TrV16UfZOF9FHOhOMAxNyXxAyv9PDeHJN3PghX2Q7Ch0Jids7aaIl/8Fb
	SSGr3cRLLudQnwNcx09Tw0wuq5CCl89Iu3ivpJ6s1nGifHrweU+5Q==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pp5xbm7-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 19:02:48 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1Itm191772781;
	Tue, 1 Dec 2026 19:02:48 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4j9v5w1vvj-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 19:02:48 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B1J2jLX51642870
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 1 Dec 2026 19:02:45 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4F66E58063;
	Tue,  1 Dec 2026 19:02:45 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0AA025804B;
	Tue,  1 Dec 2026 19:02:42 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.67.162.22])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  1 Dec 2026 19:02:41 +0000 (GMT)
From: Mingming Cao <mmc@linux.ibm.com>
To: netdev@vger.kernel.org
Cc: Mingming Cao <mmc@linux.ibm.com>, maddy@linux.ibm.com, mpe@ellerman.id.au,
        npiggin@gmail.com, chleroy@kernel.org, ritesh.list@gmail.com,
        sshegde@linux.ibm.com, nnac123@linux.ibm.com, andrew+netdev@lunn.ch,
        davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
        pabeni@redhat.com, linuxppc-dev@lists.ozlabs.org, horms@kernel.org,
        davemarq@linux.ibm.com, haren@linux.ibm.com, ricklind@linux.ibm.com,
        bjking1@linux.ibm.com, shaik.abdulla1@ibm.com, willemb@google.com
Subject: [PATCH net-next v9 03/13] powerpc/pseries: Add hcall numbers for multi-queue virtual ethernet
Date: Tue,  1 Dec 2026 11:02:06 -0800
Message-Id: <20261201190216.62407-4-mmc@linux.ibm.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261201190216.62407-1-mmc@linux.ibm.com>
References: <20261201190216.62407-1-mmc@linux.ibm.com>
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
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: U735rL5GJDZxInJ50lk15VU7VwLOJu4J
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA3NCBTYWx0ZWRfX8/+SWEw/mTbu
 ValE6IINVY7ES1ZsZkf7nDRGBhUdkE2qW2PS9IXuJpoZTfVInkZ4qTGufbCRPdR/Ge29tSJ3Gfs
 F88mAPpgY3Y7YXQULTB5roqro+LdMk0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA3NCBTYWx0ZWRfX8YYkCsMJHxIf
 HEcOfqZO5MqPf1npUzsodCJLo772H2i0ZwzmHW6PYv64085KgBl3ErJGHVeZ9Qy9UH4HNELClle
 qbTBWCkAO3esaYKSxTrb3Tk6KZzaxGGXL3CXfRRxf7ZBCKfoyGqN9KkM4NLoqId2y5yQJaswIWj
 Iow74aeGL915QrHHV+PjMJhQnYvE0qSk6eMfsEHpEnf7zevaqjg5KrfZrYFpWXkCdNSujMT/eng
 J04UrvU7yBkp1MXFaDuO8lHKGJFyMxf/F0vwQKbeYYwioZIHM0dl/HzkaqSA2JwubLH2PWoKibo
 ZAFJsIFkZ0Y3kHnY4vgCiT4O7JcBfEnyZeppEUI55a/QCE0jfExGBNkSuBNQmKuiDpCll3mgPZh
 QAVQqf28PsBJNZJVUgvAwgp4rTA/eG3UCXF9HsT6hvYHWBxagFWMsIu0TbFcooiT7zUscK50P9N
 nb2JDS2peWfCoyQR8Mg==
X-Authority-Analysis: v=2.4 cv=Ae8kjHXG c=1 sm=1 tr=0 ts=6b0f19d9 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8 a=CjqnaSOi_WrCgJnYA0kA:9
X-Proofpoint-ORIG-GUID: AWkP6vwaD_hULBXssUvBwzcLOCsmkd74
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 spamscore=0 malwarescore=0 phishscore=0
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010074

Power11 firmware can give a virtual ethernet adapter several RX
queues. Add the PAPR 11.20.00 hcall numbers to register a queue, add
buffers to it and free it: H_REG_LOGICAL_LAN_QUEUE (0x49C),
H_ADD_LOGICAL_LAN_BUFFERS_QUEUE (0x4A0) and H_FREE_LOGICAL_LAN_QUEUE
(0x4A8). ibmveth uses the first two later in this series; it frees
every queue with one H_FREE_LOGICAL_LAN, so the third only completes
the set.

Raise MAX_HCALL_OPCODE so hvCall_inst counts them. KVM's
enabled_hcalls bitmap keeps its size, and KVM implements none of
them, so KVM_CAP_PPC_ENABLE_HCALL still rejects them. The
tools/perf powerpc-hcalls names will follow separately.

Signed-off-by: Mingming Cao <mmc@linux.ibm.com>
---
 arch/powerpc/include/asm/hvcall.h | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/arch/powerpc/include/asm/hvcall.h b/arch/powerpc/include/asm/hvcall.h
index dff90a7d7f70..3b3cc9ed20be 100644
--- a/arch/powerpc/include/asm/hvcall.h
+++ b/arch/powerpc/include/asm/hvcall.h
@@ -362,7 +362,10 @@
 #define H_GUEST_DELETE		0x488
 #define H_PKS_WRAP_OBJECT	0x490
 #define H_PKS_UNWRAP_OBJECT	0x494
-#define MAX_HCALL_OPCODE	H_PKS_UNWRAP_OBJECT
+#define H_REG_LOGICAL_LAN_QUEUE	0x49C
+#define H_ADD_LOGICAL_LAN_BUFFERS_QUEUE	0x4A0
+#define H_FREE_LOGICAL_LAN_QUEUE	0x4A8
+#define MAX_HCALL_OPCODE	H_FREE_LOGICAL_LAN_QUEUE
 
 /* Scope args for H_SCM_UNBIND_ALL */
 #define H_UNBIND_SCOPE_ALL (0x1)
-- 
2.50.1 (Apple Git-155)

