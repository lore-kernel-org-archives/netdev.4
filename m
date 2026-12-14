Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797228797;
	b=RCMV+Vm2WNnEjFp+/xwmrLLmU4SyQdwXVWefEvRGaojc5o9nIuq3+vBS1JrAou3PyzAz
	 oVcxfElVUAUXziwck067pI7aElMBg6sdavcfD55QsTV0ty5PJ1l43Kesm3wOLq1+CSNYX
	 ZWljJPFmA0qsKfRrkyuJlaf5efQP426kjdH5NUJFaP9Wi5aDWbjKjxvdWkKff7Kzs7xW2
	 D784fitqh82Umct/LT/LSFQqMgrbt1TD3SA/CNxvowQrueUbkiZtCmEyhNtWHq/a1B7f1
	 AayN1nr4aFaF+qNP/uSaXkOYFPBtQdTVuvLrpTb/dpdXBJY72bOdCzf//tNSEjYoDnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797228797;
	h=DMARC-Filter:X-UUID:X-CTIC-Tags:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lrb6oyfHNrqADt5qUfNY/s06AU2rVPJTbWBos5Nc2/M=;
	b=K73mm+3q+lnn83d57KDqq+AMxct1oy4aiKMlRuS/FByEupL9E3kMMQ907cdxahf45xBd
	 rXp/oekKXM5bWMVce5oypE7/N/5PjM5oQEwNLaPG66vzsfO18hIc/cb+gSsAD2NGPI2rs
	 dPpqg5MXFbpgEZgV/ebxQY5W0Y3a9fZHa5k6TxfL+dvjYNkiejXLhCvtz/RQamFdG7TdG
	 2Zes6+XSYV/2GoNW1e8OSZgKbeWxGSHdJRXtrsS4IC6Yz2gVhzMoovBbsabABZ0UZ5Ls3
	 ARJBqv4uB7FSZUu7ZHCCclntSrCV7eVkSmFlYJ/nY9I+FHh5b0HMw8haGXixCNNhpMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C4F4606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 06:13:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C4F4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 6ea54680f78511f19a56ed5b684f684d-20261214
X-CTIC-Tags:
	HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NAME, HR_CC_NO_NAME, HR_CTE_8B
	HR_CTT_MISS, HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_SJ_DIGIT_LEN
	HR_SJ_LANG, HR_SJ_LEN, HR_SJ_LETTER, HR_SJ_NOR_SYM, HR_SJ_PHRASE
	HR_SJ_PHRASE_LEN, HR_SJ_WS, HR_TO_COUNT, HR_TO_DOMAIN_COUNT, HR_TO_NO_NAME
	IP_TRUSTED, SRC_TRUSTED, SA_TRUSTED, SA_EXISTED, SPF_NOPASS
	DKIM_NOPASS, DMARC_NOPASS, CIE_BAD, CIE_GOOD, CIE_GOOD_SPF
	GTI_FG_BS, GTI_RG_INFO, GTI_C_BU, AMN_GOOD, ABX_MISS_RDNS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:ca8a94c0-2911-4b7a-afc9-0acd5c354c8c,IP:15,
	URL:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:10
X-CID-INFO: VERSION:1.3.19,REQID:ca8a94c0-2911-4b7a-afc9-0acd5c354c8c,IP:15,UR
	L:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:10
X-CID-META: VersionHash:7db8b62,CLOUDID:ab7020c04b95ddd76b7d6f8a4792a5a3,BulkI
	D:26121414131295BFHFFO,BulkQuantity:0,SF:10|38|66|78|102|123|127|865|898,T
	C:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:0,File:nil,RT:nil,Bulk:nil,QS:ni
	l,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:
	0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 6ea54680f78511f19a56ed5b684f684d-20261214
X-User: zhaoguohan@kylinos.cn
Received: from ubuntu.. [(116.128.244.171)] by mailgw.kylinos.cn
	(envelope-from <zhaoguohan@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1391828189; Mon, 14 Dec 2026 14:13:08 +0800
From: zhaoguohan@kylinos.cn
To: sgarzare@redhat.com,
	bobbyeshleman@meta.com
Cc: Khan Zhao <zhaoguohan@kylinos.cn>,
	Arseniy Krasnov <avkrasnov@salutedevices.com>,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org
Subject: [PATCH net 0/3] vsock/test: fix three bugs in vsock_io_uring_server()
Date: Mon, 14 Dec 2026 14:12:27 +0800
Message-ID: <20261214061241.84361-1-zhaoguohan@kylinos.cn>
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

From: Khan Zhao <zhaoguohan@kylinos.cn>

vsock_io_uring_server() in tools/testing/vsock/vsock_uring_test.c has
three bugs, all present since the io_uring tests were added:

1. After a short read, the iovec length is not reduced by what was
   already received, so the next readv can write past the end of the
   buffer.
2. A negative or zero readv result is added to recv_len unchecked. A
   negative result corrupts recv_len, and a zero result (peer closed
   early) makes the loop spin forever.
3. The accepted socket is never closed, so each call leaks one fd.

The patches are independent fixes, but 1 and 2 change the same loop, so
please apply them in order.

Khan Zhao (3):
  vsock/test: fix buffer overflow
  vsock/test: handle readv errors and EOF
  vsock/test: close accepted socket in vsock_io_uring_server()

 tools/testing/vsock/vsock_uring_test.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

-- 
2.43.0

