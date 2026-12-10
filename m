Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796866349;
	b=WmJPF3Ihii4ax7c0IA9r3+eGpq0vJlqSBJZadx2NORLE+OCIGMJlETiWlOjTf1Dwl8gC
	 /BU+puPR6zAWUSo8rg1rZ0Lc3Z5TW4vISzqh/3Lrmlu1EkHNOwdJ6b1kkbcSqAG9qBmJM
	 i8ghbgECFrSLC0GGPNKFbHTQJUEF+RsrHaGe/5GqUlwjo6syoMxkb7fiY++yT9AfhPK1k
	 HEyCKhZJnGjWK4A7CSBoxWp/mkoZwdfRF6v2u03yN5RPgJnQ7n5bqx/XyJQk6OHm08JlS
	 xG4WvePz0zzuPOV6k7vCkLD2LY4uEsMlaZ0AaPDBkLPSLLwAumzhYRobMq4lrNqER/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796866349;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version;
	bh=7W/hozCLMkf8niEtNAma4WqjbVsY7w7Iu+0VOENqqr4=;
	b=SatEjT2YH7e6BVXluXmLKUvv7ZcVvGRdaRBKMqwGPOvd53KlR8bWqWE3W0A8bpNsjFxc
	 5shPKYhH0naW08j16jh+lX8sajLdzzlTd8LkFqUs98mPuZaCaFVB6OKqCbiUgViGeXeGt
	 T6XOyRAaV6e0Qe2c/1QNGfqWbvZsgnMu+2O5nvruGzvXB2QhDRi6j3AGF4kzcW3hanMeQ
	 0hKuroKKsZQGFOXpsmg3pCxVpJ82acRZLUJWiIj3gy/j97J3hWjKRwCSRwskonLW3FSfF
	 Bo4R5PEc3ZB3VYxugSjQNkEH6kUITzDu8JXBAEuUdkCCx63p4230UBtgcV5pGN5W+sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=NV1NIdkQ;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F415606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 01:32:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F415606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=NV1NIdkQ
Received: from pps.filterd (m0044010.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9LwP1q1528110
	for <netdev@vger.kernel.org>; Wed, 9 Dec 2026 17:32:28 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=7W/hozCLMkf8niEtNAma4WqjbVsY7w7Iu+0VO
	ENqqr4=; b=NV1NIdkQtcqy4EjcmJdNC9IpVfGqtyiVAbS+6WDO7BdRFEqqHl6H+
	/AXihr9JXo7RVcI2FzjVAAl8EN8l/7ZZCMnR0NcREvrG4azakEogabRRQPlLfmpK
	afma+5bKeA0tDYunigyc+wu5iNkSbFGZqUNN2uIy4Ct9T7cM7zemDBu8xEMdkRSP
	FgSoHoU+Z+aNq2fAFdrdEnBeRz1zZ0bFEdLf7C6eFrPRYBjxsMQSJBRJee/7QKVY
	awYeH/MwrnOD61t0El9Apf+EgJyU8bASuqWNE1d+Fu3woVzjApaH4HdEFgiKRsWH
	wTqzwLojaXQNgQvVcj5OSX7qlmsXjVJhQ==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jex6t800v-2
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 17:32:28 -0800 (PST)
Received: from twshared26121.54.prn1.facebook.com (2620:10d:c0a8:1c::1b) by
 mail.thefacebook.com (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Thu, 10 Dec 2026 01:32:27 +0000
X-ThriftRelayHost: devvm45918.cco0.facebook.com
Received: by devvm45918.cco0.facebook.com (Postfix, from userid 235578)
	id D3D6B3122ABD3; Wed,  9 Dec 2026 17:32:26 -0800 (PST)
From: James Burton <jamesburton@meta.com>
To: <willemdebruijn.kernel@gmail.com>, <jasowangio@gmail.com>,
        <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
        <kuba@kernel.org>, <pabeni@redhat.com>
CC: <netdev@vger.kernel.org>
Subject: [PATCH net 1/1] tun: disallow CAIF and InfiniBand link types in TUNSETLINK
Date: Wed, 9 Dec 2026 17:32:23 -0800
Message-ID: <20261210013223.3467998-2-jamesburton@meta.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261210013223.3467998-1-jamesburton@meta.com>
References: <20261210013223.3467998-1-jamesburton@meta.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain
X-Proofpoint-GUID: m4UtcRv6uJ7ob7jfUKMn3t7i0thSNGS4
X-Proofpoint-ORIG-GUID: m4UtcRv6uJ7ob7jfUKMn3t7i0thSNGS4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAwNSBTYWx0ZWRfX3b4QwpxLAekT
 MwHB3YqPG4rEElOWMMwc/hkFVx3YmAzAHwdS7tnTF0qVfsvaJ7diK9o6lE89UHItnM9Jw7vAI0d
 mGoGGd0V6IWhLMzTg2lC39uv8lIdmSM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAwNSBTYWx0ZWRfXzq9Agm5mdXpV
 oYnxtVZyNl1AduEF7no6802NSfDIrA1R2D8r70gHaPA3/IT6/HpqWy3qQ/VdmKuJ61DEPcES4/t
 xRmFVU8H0uE/+wqPxar8eQtw90CBy/L+aXj/uZlc5YOUCOCcK99ovHhxM7rPZ3nUopJVlp+VTom
 UQ5+xWhC3XTExruavfEk4C+5RJ+YtoGb84gtWgAL9VWtlGjnGOBp4xcmAj94ZYruOZO/lglIHim
 Dv+4REwrULCsbBQ+fnh3GFqgtFWnZyP4tgFDsa/YMYGi2HgrUcTUA3QDpPDpJW+1K/MPGriweY0
 z8OC2WTJg4s4GBBIbH8by0hnDTQZhH9ULqnnJEdvTABMgZWTk+ad0cVUDCTKVOCkLmeHZ0zo39G
 5d6MhFMvHfam7i14t/RxT00I0KNgBUcTEWVqYCD91Ab5h3yqL35nGwd3aBmTAsW/rCx2TV+5Vn4
 ViqrNJ3S1GywZ66+u3A==
X-Authority-Analysis: v=2.4 cv=NcFzRGD4 c=1 sm=1 tr=0 ts=6b1a012c cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=8elwO82fXORLTBIkMd32:22 a=VabnemYjAAAA:8 a=ADPSYVrFmzWgGKzDjkwA:9
 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01

TUNSETLINK accepts link types whose consumers assume the device was
initialized by the corresponding driver. An unprivileged user namespace c=
an
instead give a TUN device one of those types.

Relabeling a TUN device as CAIF made the CAIF notifier overwrite TUN
private state and led to an oops in tun_device_event on Ubuntu 22.04.
Relabeling one as InfiniBand let IPoIB child creation cast the TUN parent
private area and caused a NULL dereference in ipoib_new_child_link on
AlmaLinux 9.

TUN devices cannot implement either type. Extend the existing TUNSETLINK
deny list, matching checks for other types whose consumers trust
driver-specific state.

Fixes: ff4cc3ac93e1 ("[TUNTAP]: Allow setting the linktype of the tap dev=
ice from userspace")
Signed-off-by: James Burton <jamesburton@meta.com>
---
 drivers/net/tun.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/tun.c b/drivers/net/tun.c
index ae05b1e58aba..7df6fceb9a6a 100644
--- a/drivers/net/tun.c
+++ b/drivers/net/tun.c
@@ -3419,7 +3419,9 @@ static long __tun_chr_ioctl(struct file *file, unsi=
gned int cmd,
 		} else if ((unsigned short)arg =3D=3D ARPHRD_IEEE802154 ||
 			   (unsigned short)arg =3D=3D ARPHRD_IEEE802154_MONITOR ||
 			   (unsigned short)arg =3D=3D ARPHRD_6LOWPAN ||
-			   (unsigned short)arg =3D=3D ARPHRD_MCTP) {
+			   (unsigned short)arg =3D=3D ARPHRD_MCTP ||
+			   (unsigned short)arg =3D=3D ARPHRD_CAIF ||
+			   (unsigned short)arg =3D=3D ARPHRD_INFINIBAND) {
 			ret =3D -EINVAL;
 		} else {
 			unsigned char addr_len =3D tun_get_addr_len(arg);
--=20
2.53.1-Meta


