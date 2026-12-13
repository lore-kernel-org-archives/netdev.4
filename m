Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797157947;
	b=ssTBjAorxFcSiGMQMC9meLcx9IuSMbq1N2j0udmrXMXq+goSwvc70a57yTx8rMjpRZdp
	 xAOHPsoFW5oFDLItiIpvWUCszJhxhnTMk6uNaa0NHHdfbgk7TcIPsco/W7uomtU3VTHZQ
	 TKKkypmjDHCm6/Ni/64HR+m3ZKyyRcPpZgRbW9bQLu9w9yWgebOX33hZmv72W7AmCB5XJ
	 iLq6AcwCfw6WfTWW8NWRoT4ElHH0coB0jwY+zmb0eKwhDa3rVhZry3JQBtNRzIPHLkamS
	 3bQQbb4Cf8fI8uRtA0NY0emQqR/UA8GQji7ZsJgD0k/e5KCsbEH5T/YZEpbUDTPPBbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797157947;
	h=DMARC-Filter:Received:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=sYfSjQpULe5Ya3uIWOCGAaUfmMOjon8RmopNeqf9Tgs=;
	b=hiKOn3THjq7psjCXXIpOtAfKagLlzgditCZzQjiOJX2XhHPpN8rJA4OFd81ec/At7dEN
	 jgcs9YH4LVP6mr1ADY2x8k4qUwrJYlMFeS1umGIxmOgLzFHSOAjU50z1ZcBpyhvYhQEa7
	 M/2Ms6KEkm45j01Smqsmv8jI3gzXb6ELgHRU77rybr+rEoCzz4bud5uCtpCnuhWSh35uU
	 Z18pPTHdMKB4Cn8bMUPMx58CKLPm0rgjxYtlxu5Leufz6twD1jaqnU0pSL1Mt1PQZntbu
	 RN1h0E48/jx+1dDT87NT9N90WRlDb0o1PyqPigEqc5Cvj9WzEaNsSXMOaZbkRrAA1jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=gTgNKGz4;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DBF3606A31D
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 10:32:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DBF3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=gTgNKGz4
Received: from LSSP.. (unknown [IPV6:2001:da8:7001:22:fccc:93e3:ece6:15e4])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70b960da0;
	Sun, 13 Dec 2026 18:32:20 +0800 (GMT+08:00)
From: Guanxin Li <202635561@mail.sdu.edu.cn>
To: Brett Creeley <brett.creeley@amd.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Guanxin Li <202635561@mail.sdu.edu.cn>,
	Shannon Nelson <sln@onemain.com>,
	Allen Hubbe <allenbh@pensando.io>,
	netdev@vger.kernel.org
Subject: [PATCH] ionic: clean up NAPI for hardware timestamp queues
Date: Sun, 13 Dec 2026 18:32:17 +0800
Message-ID: <20261213103217.2087141-1-202635561@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa26ef5ebd603a1kunm84e8bac915198f
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCTk0ZVh5NHhlOGUsdSUNLQ1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJS0tKQR8aQ0FMS0tKQUlJQR0YGBhBQkgeSEEeGB5NQUpOHk
	9ZV1kWGg8SFR0UWUFZT0tIVUpLSUhOQ0NVSktLVUtZBg++
DKIM-Signature: a=rsa-sha256;
	b=gTgNKGz4a9ES89kNGQUUCsTt95/vLN/tscPtSXEBeZipHyiUhfaBK395qDvOBn78jgVxgN2JsiFeTMvFJ9W55EmIzc99vMX7Ula0FhWvkiRhUnP7AV20FqslEH0/trbPqgI7dFI3Odd8Ncw/20P6bEfOwwsIX1X8j9el00IQ+uc=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=sYfSjQpULe5Ya3uIWOCGAaUfmMOjon8RmopNeqf9Tgs=;
	h=date:mime-version:subject:message-id:from;

Hardware timestamp queues share the admin queue interrupt. The timestamp
RX queue registers a NAPI instance, as does the timestamp TX queue in
split-interrupt mode. If ionic_qcq_enable() fails, ionic_lif_qcq_deinit()
skips NAPI deletion because the queue lacks IONIC_QCQ_F_INTR. The error
path then frees the queue while its embedded NAPI is still on the device
list. With threaded NAPI, its thread can also outlive the queue.

Check NAPI_STATE_LISTED before deleting the NAPI instance. This covers
both timestamp queues and skips the TX instance in combined mode, where
it was never added. Keep interrupt masking conditional on IRQ ownership.

Fixes: f0790bcd3606 ("ionic: set up hw timestamp queues")
Signed-off-by: Guanxin Li <202635561@mail.sdu.edu.cn>
---
 drivers/net/ethernet/pensando/ionic/ionic_lif.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/pensando/ionic/ionic_lif.c b/drivers/net/ethernet/pensando/ionic/ionic_lif.c
index 339a3c4c5b43..8e75de33f2d1 100644
--- a/drivers/net/ethernet/pensando/ionic/ionic_lif.c
+++ b/drivers/net/ethernet/pensando/ionic/ionic_lif.c
@@ -393,11 +393,12 @@ static void ionic_lif_qcq_deinit(struct ionic_lif *lif, struct ionic_qcq *qcq)
 		return;
 
 	ionic_unregister_rxq_info(&qcq->q);
-	if (qcq->flags & IONIC_QCQ_F_INTR) {
+	if (qcq->flags & IONIC_QCQ_F_INTR)
 		ionic_intr_mask(idev->intr_ctrl, qcq->intr.index,
 				IONIC_INTR_MASK_SET);
+
+	if (test_bit(NAPI_STATE_LISTED, &qcq->napi.state))
 		netif_napi_del(&qcq->napi);
-	}
 
 	qcq->flags &= ~IONIC_QCQ_F_INITED;
 }
-- 
2.43.0

