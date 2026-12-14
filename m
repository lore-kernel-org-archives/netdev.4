Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797228808;
	b=zF+qBOwuNN1sl6CIa5EBkaRvO6YqtvjvQKEDC+cScTwlNPF5FtRffiFmn18i6qUkT1r9
	 m/qMcyv0j0Ch7RurY/HJWsJK2g+gOBs318O8JC7FSSR4cVg8Wo/wxbOvy88/U6JCk9JCP
	 e+h9wfTdlHNLvp//P2N5m9Kl9g5FYWUzSjvDSK7fPFjt4h4MPHAf3VH9Iz6GBvDZG4dXQ
	 VHA3B5uh1G5zfw35xDySSUnA8BjRVXQW3dWGBIZBL/k7Vcj6I3+gNW9fyHP6d7Qaq6Kq1
	 tF3483mirSBGhAkuynJd3aT+I5+HUrvwv2xBa1mv0r3WeUwV+SWRJxerPEqj+7k3RMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797228808;
	h=DMARC-Filter:X-UUID:X-CTIC-Tags:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=b3cKsLMr4hGFLs+C9gyOe8GA/qXswjXJFma7SmFywwE=;
	b=0D3eEGWhqD0lHbHOLl6UXMF/RRl4pe9cXYfPNhqVAEBuaLbNautn8ZPfPUNkeHvLHH5o
	 eerYDLcPtXaWJL0rLZuAHwaEcLFLBJ1Rrqk+Nf7CMAgyixq4/6ZDMvPEsJ2t2VghgxKx6
	 V2AaK9ADZ5wzry/keHHNaFxXmmZ5x79X7q3AqBkU26ywrpfwRTMxZbSMP9I/fOFTt5dp3
	 3LxsuCMJ50THjEd5jNvpyuewzfeiAfUm3LzQdgXy2fb6cvMyycfMxZE1Oua6iW6S+G2NW
	 i6AvrYcVi1kmQWcs1PGtzSGa/UqEey8re/FZOZhgOYq5coDYI7l4m/5jvcbBL9TFGPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7016B606A33B
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 06:13:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7016B606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 76524c66f78511f19a56ed5b684f684d-20261214
X-CTIC-Tags:
	HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NAME, HR_CC_NO_NAME, HR_CTE_8B
	HR_CTT_MISS, HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_SJ_DIGIT_LEN
	HR_SJ_LANG, HR_SJ_LEN, HR_SJ_LETTER, HR_SJ_NOR_SYM, HR_SJ_PHRASE
	HR_SJ_PHRASE_LEN, HR_SJ_WS, HR_TO_COUNT, HR_TO_DOMAIN_COUNT, HR_TO_NO_NAME
	IP_TRUSTED, SRC_TRUSTED, SA_TRUSTED, SA_EXISTED, SPF_NOPASS
	DKIM_NOPASS, DMARC_NOPASS, CIE_BAD, CIE_GOOD, CIE_GOOD_SPF
	GTI_FG_BS, GTI_RG_INFO, GTI_C_BU, AMN_GOOD, ABX_MISS_RDNS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:05253a35-4158-4d3a-b508-a768ce5a20ca,IP:15,
	URL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:15
X-CID-INFO: VERSION:1.3.19,REQID:05253a35-4158-4d3a-b508-a768ce5a20ca,IP:15,UR
	L:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:r
	elease,TS:15
X-CID-META: VersionHash:7db8b62,CLOUDID:9403589c551fe53431f4df1b12fb32c3,BulkI
	D:261214141324YJX7QTU1,BulkQuantity:0,SF:10|38|66|78|81|82|102|123|127|865
	|898,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:0,File:nil,RT:nil,Bulk:nil
	,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:
	0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 76524c66f78511f19a56ed5b684f684d-20261214
X-User: zhaoguohan@kylinos.cn
Received: from ubuntu.. [(116.128.244.171)] by mailgw.kylinos.cn
	(envelope-from <zhaoguohan@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 297200765; Mon, 14 Dec 2026 14:13:21 +0800
From: zhaoguohan@kylinos.cn
To: sgarzare@redhat.com,
	bobbyeshleman@meta.com
Cc: Khan Zhao <zhaoguohan@kylinos.cn>,
	Arseniy Krasnov <avkrasnov@salutedevices.com>,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org
Subject: [PATCH net 3/3] vsock/test: close accepted socket in vsock_io_uring_server()
Date: Mon, 14 Dec 2026 14:12:30 +0800
Message-ID: <20261214061241.84361-4-zhaoguohan@kylinos.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214061241.84361-1-zhaoguohan@kylinos.cn>
References: <20261214061241.84361-1-zhaoguohan@kylinos.cn>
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

vsock_io_uring_server() never closes the socket it accepts, so each
call leaks one fd. The function runs once per entry in test_data_array.

Fixes: 8d211285c6d4 ("test/vsock: io_uring rx/tx tests")
Signed-off-by: Khan Zhao <zhaoguohan@kylinos.cn>
---
 tools/testing/vsock/vsock_uring_test.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/tools/testing/vsock/vsock_uring_test.c b/tools/testing/vsock/vsock_uring_test.c
index f2005bcc9a40a..7386857e09108 100644
--- a/tools/testing/vsock/vsock_uring_test.c
+++ b/tools/testing/vsock/vsock_uring_test.c
@@ -192,6 +192,7 @@ static void vsock_io_uring_server(const struct test_opts *opts,
 	control_expectln("DONE");
 	io_uring_queue_exit(&ring);
 	free(data);
+	close(fd);
 }
 
 void test_stream_uring_server(const struct test_opts *opts)
-- 
2.43.0

