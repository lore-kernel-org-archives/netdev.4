Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796866353;
	b=XFEdfPPrKoPX5LmeLzyIvVNbCFpIAZIARGo3Ak6CuW+3Pl9LNpEJce2J9ZkoRFBZkKtu
	 LIhfxPkhKqdfcvR+AITJDHJZkEP79EAVGzMvgXo2MgCNqpVzuSrxpnE09FA3/G68qmy2W
	 4jEwmrca6d6NpVcA/DJv1Z/neScaWwUakpUan8hnhJ+2fCqq+U65o6NIoLAgTVMxOVrxo
	 q84Kpona3EmsH6Q/QJcYDk3152URmPJYESj2PD7CMcyRnTK8aJjAuOAQj2LGXYV19GREv
	 lrg1TVQWCsGOsoOgBYO/CIDtiVNnhlIIaJrFz35mjS2rZQdsdiWHNbsuLUa7qUyWe0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796866353;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version;
	bh=A7hCfuK3TsVkuZe0A/JFVbg7RQbRQbS236C9UvLYWDw=;
	b=3PQmj/1p6yKc4NaUsEOeg3K0NuaiV4+eSxbRpumfxu0kfqBLB+vdW2xziENRIkudsWoT
	 mZNuJQPwjxjBqZSoMFqJmh1x/Efb0GreqHU/C+JH2lFpFWe1/nO0wRAjAoBqGM2XexZ1B
	 AsogPVNOiH4tlRFIu3yJXUo/CdXbmU048G8CTEta9yVmjCOT20Q9RbWthPGi2kUlkkonG
	 Kj6Z1VjfsTSIUQUuh8XIEY8qwMJMUVUZ1g4pS9jzvdubfdlTTxoObHO/Lrxe+t9693H32
	 E68yNby/qDfF+yquO+US5dlgJNBFE16IPhRCFowNtvrgtMUpPWCAoSbSdKgg9bo01fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=ZiJCRsUs;
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50C33606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 01:32:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50C33606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=ZiJCRsUs
Received: from pps.filterd (m0109331.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9J1UMk2579497
	for <netdev@vger.kernel.org>; Wed, 9 Dec 2026 17:32:32 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=pps82601-s2048-2026-q3; bh=A7hCfuK3T
	sVkuZe0A/JFVbg7RQbRQbS236C9UvLYWDw=; b=ZiJCRsUsoSmi/wkeL8JXq6MX6
	fJVleAm4RITkzfoBeMsFOhDOTjmQsQd+cHWIqoDmi0G+Uk/WyoQxQe9GANCw2QUK
	ODb7Mj3WVZ4Of3VFkXMc92SgiucI5ben/31I1LU9gpbDmIIJ5Exld5rAudTaypi5
	Q8nW9mj6vQqxPMZUSIDJ9fMozrD29vLC+hJYy9Pdblweb2qDpv79gPKmkJ1B6tq4
	G/yEexEPB3iVkSH+N3ru9LW62LBGub53PQBTi491pMKjjZvSMIGcfjUJJzi0xEfc
	M68HE9NReCzQS6Bq4kLeVpssYptqvsDqx9XbrY3RdnYe7QTzZI5a0vmxRvhog==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jemf65axd-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 17:32:32 -0800 (PST)
Received: from twshared3824.54.prn1.facebook.com (2620:10d:c085:208::7cb7) by
 mail.thefacebook.com (2620:10d:c08b:78::2ac9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Thu, 10 Dec 2026 01:32:31 +0000
X-ThriftRelayHost: devvm45918.cco0.facebook.com
Received: by devvm45918.cco0.facebook.com (Postfix, from userid 235578)
	id 64C6C3122ABA7; Wed,  9 Dec 2026 17:32:25 -0800 (PST)
From: James Burton <jamesburton@meta.com>
To: <willemdebruijn.kernel@gmail.com>, <jasowangio@gmail.com>,
        <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
        <kuba@kernel.org>, <pabeni@redhat.com>
CC: <netdev@vger.kernel.org>
Subject: [PATCH net 0/1] tun: disallow CAIF and InfiniBand link types in TUNSETLINK
Date: Wed, 9 Dec 2026 17:32:22 -0800
Message-ID: <20261210013223.3467998-1-jamesburton@meta.com>
X-Mailer: git-send-email 2.53.1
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
X-Proofpoint-ORIG-GUID: HhbHM7oPNLITxlGfms2EucFed5IaK6E_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAwNSBTYWx0ZWRfXy7RadL8+55S0
 hQoZI/23ct5zU4ZlYzp+IZo/Rl5nApN73+R3OB+KhjBhwVnTADZ0hK+nTgI7A4iHGy3ZJIiszXt
 toRUf9/GwO+UhcPeDXE32W5rFsGgwoqwq41liYmaBheAZ+sHjKjLs+BeUC4yB7Cz+FxbnszFbAt
 3jYvFS6zrHpRGOKlf0NsrckOzQZ6FAaR5bMDvaUdHtwzv4PQGR+o3PLcdB58Rcn2oBaFrQzcYSX
 4HDibh3pp0K9ijMQx2dcyaszoyixphkxBI6cqYbIayJtreWXC92DmbmmFOlEXipkbT5k+9BR0NN
 7K3qn5N/45rbUiy1Ykoc8k7CkDOWLcoz3yMo7hy6kG6/foG1NmSCiGwQOvMIMX9zo7q6TDoc+/6
 hRAL90WNGZBVaT7lg+scK6RfkN90//Kfo8MLc+xUd9mMS5odOz0zWwnUEJEHhihxDm3397+K9fb
 7V5Eh5YtJnW+nWQ5eKA==
X-Proofpoint-GUID: HhbHM7oPNLITxlGfms2EucFed5IaK6E_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAwNSBTYWx0ZWRfX80BYODjfs6Gn
 /5w1s24WHg5Iv6oVZvlW+/qYzOiMFO9WRDmEzpSphf20vwnH0/MIMe2ZUya5h+c9ithDYIANWMz
 kkZ3+nP+3qDTzdSnoWjIO1BQmTtcpWA=
X-Authority-Analysis: v=2.4 cv=ausnmiZV c=1 sm=1 tr=0 ts=6b1a0130 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=wpfVPzegXHpEFt3DAXn9:22 a=rMQAVLhQnGk6UhjW9BUA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01

One small fix in drivers/net/tun.c, found by code review against the curr=
ent tree and confirmed in QEMU guests (reproducer sent to the maintainers=
 separately, not to the list). It follows the two TUNSETLINK deny entries=
 landed in November (968f2b94a596, 0a3778b93be4). The patch follows as a =
reply.

TUNSETLINK ACCEPTS DRIVER-PRIVATE LINK TYPES
Affected version: b83b037f934ea2bca81cc159e11e6814bb435ac7,
present since ff4cc3ac93e1.
Description: A TUN owner can select a type whose consumers trust
driver-private state. An InfiniBand-labelled TUN parent caused an unprivi=
leged
NULL dereference in ipoib_new_child_link on current mainline. A CAIF-labe=
lled
TUN caused CAIF notifier state overwrite followed by an oops in
tun_device_event on Ubuntu 22.04; CAIF is removed in current mainline, wh=
ich
did not oops for that sequence.
Reproducer: available, sent separately to maintainers.
Conditions: Unprivileged user with a user namespace; CONFIG_TUN plus
CONFIG_CAIF or CONFIG_INFINIBAND_IPOIB loaded or built in. CAIF ships in
Ubuntu's linux-modules-extra, and IPoIB ships in the RHEL 9 kernel.
Suspected location: drivers/net/tun.c TUNSETLINK; the historical
net/caif/caif_dev.c notifier and
drivers/infiniband/ulp/ipoib/ipoib_netlink.c:ipoib_new_child_link().
Proposed fix: the public patch extends the existing TUNSETLINK deny list =
for
ARPHRD_CAIF and ARPHRD_INFINIBAND.
Mitigation: Disable unprivileged user namespaces or keep the affected opt=
ional
protocol unavailable until the fix is applied.

Stable distribution note: The existing ARPHRD_6LOWPAN deny in commit
968f2b94a596 is absent from the RHEL 9 5.14.0-741 kernel. There, deleting=
 a
bond relabelled 6LoWPAN leaves a stale /proc/net/bonding entry and warns =
in
remove_proc_entry. This is a distribution backport request, not part of t=
his
patch.

