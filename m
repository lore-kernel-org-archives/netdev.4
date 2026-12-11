Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980510;
	b=lJaLFwh7aIwE+Pu5FQQsB/QnQxaVpbazlP7cCbL6qwpwzEEQKWZkS3yuPNdnj+nOJhRm
	 fBXu686aBm8o/zfZZjBBlN3s3UGU2ZpMBdFdMV+hciXPGjAytZxME2GVXH9hfYov8hlsA
	 jcgH0ujG4UGqJgO4xYUFarAao3pAaxRi2ng1YrFK+aO7Gcz63q04k4SapR4KV+3ogQ4up
	 MUYrgeidBvgy59Xx1NlYMBvABZstSuoyjUwOhUlHhVO6sQWzb3JSpwt0nl4kKZYE6h2GD
	 3qhOqudK5e4Sm+OVmRA5hSkRLlEeGrRFT9f3fNmB5sfO12PfyEmEvhFDu/JveFoDapg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980510;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=2XeMW94thF1xYCZu9N/qmBsPWM8ce0T81x3nF3+N7mw=;
	b=E2iJyFHBYhvOXJ9saG91EvTLfff8xb6A3QCQ3CFAH8QtyULk5/0hgYi3evVxhSrBcJAp
	 aojO9fEN6thfNQUjs0Vuqh9rCwTV6gEYFmJCL/KyvMQYmPIB5Z5Y6Chp9fjusRGewLkJn
	 xID40NIoDZsHoauG6ZDFTfxeUOS4RZX1OAqDtQ+VtWoh8TFMBoNBuadJDDev8AuKJ/Nuc
	 TQq6pNUFqaK3xngFjERfB9pL2oJ6GU8m/9O4QfsUr+Uw3LZq0uLzt6/7sFFcpcLL2pomk
	 nquBFTMEcx8ckdjIsbkBMoHIo8aQmgKHa+r2J+KSrgvew0GazU8I1p5DpzAkQDuUazg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=MpwvXR+k;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73E36606A330
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 09:15:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73E36606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=MpwvXR+k
Received: from LSSP.. (unknown [IPV6:2001:da8:7001:22:5e6:2fb9:28b4:6a96])
	by smtp.qiye.163.com (Hmail) with ESMTP id 709620821;
	Fri, 11 Dec 2026 17:15:04 +0800 (GMT+08:00)
From: Guanxin Li <202635561@mail.sdu.edu.cn>
To: Sunil Goutham <sgoutham@marvell.com>,
	Ratheesh Kannoth <rkannoth@marvell.com>,
	Geetha sowjanya <gakula@marvell.com>,
	Subbaraya Sundeep <sbhatta@marvell.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	George Cherian <george.cherian@marvell.com>,
	Jerin Jacob <jerinj@marvell.com>,
	netdev@vger.kernel.org
Cc: Guanxin Li <202635561@mail.sdu.edu.cn>
Subject: [PATCH] octeontx2-af: Fix leaks on partial NIX health reporter setup
Date: Fri, 11 Dec 2026 17:15:01 +0800
Message-ID: <20261211091501.3476554-1-202635561@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa2646275af03a1kunm5324b324cf4da
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaT0xIVktJTR0eGkhPSEJIHVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJS0tKQR8aQ0FMS0tKQUlJQU4eTUFJHRlCQUlDGU9BTRpCTV
	lXWRYaDxIVHRRZQVlPS0hVSktJSE5DQ1VKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=MpwvXR+kfGJHIbMua+YGDnZ98Ib/inD3s3JSBUkCcpDlYaC83eqv2DrB06t6EbH1krMq2xPzitl68UQARi86Q+Zn71jS4dZFgRJ1zm9p8XbtuVSaFp7RA4nRjl4UFbXDwjXHtoiYrPDfoiY/2zaX8xEZMlWrJ6GE6hWtr4fpf1g=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=2XeMW94thF1xYCZu9N/qmBsPWM8ce0T81x3nF3+N7mw=;
	h=date:mime-version:subject:message-id:from;

The NIX teardown path returns early if the RAS reporter is NULL. If
event context allocation or creation of an earlier reporter fails,
this leaks the container, any allocated event context, and any
reporters already created.

Only return early when the container is missing. Run IRQ teardown
and drain work when the last reporter and the workqueue are valid.
On earlier failures, let the existing per-reporter checks and frees
unwind the resources acquired so far.

IMMI reported the leak, and code inspection confirmed the error path.
Runtime reproduction and hardware testing are still pending.

Fixes: 5ed66306eab6 ("octeontx2-af: Add devlink health reporters for NIX")
Signed-off-by: Guanxin Li <202635561@mail.sdu.edu.cn>
---
 .../marvell/octeontx2/af/rvu_devlink.c        | 20 +++++++++++--------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/marvell/octeontx2/af/rvu_devlink.c b/drivers/net/ethernet/marvell/octeontx2/af/rvu_devlink.c
index 0268cfa443ff..de69e5ce95a8 100644
--- a/drivers/net/ethernet/marvell/octeontx2/af/rvu_devlink.c
+++ b/drivers/net/ethernet/marvell/octeontx2/af/rvu_devlink.c
@@ -581,14 +581,18 @@ static void rvu_nix_health_reporters_destroy(struct rvu_devlink *rvu_dl)
 
 	nix_reporters = rvu_dl->rvu_nix_health_reporter;
 
-	if (!nix_reporters || !nix_reporters->rvu_hw_nix_ras_reporter)
+	if (!nix_reporters)
 		return;
 
-	rvu_nix_unregister_interrupts(rvu);
-	cancel_work_sync(&nix_reporters->intr_work);
-	cancel_work_sync(&nix_reporters->gen_work);
-	cancel_work_sync(&nix_reporters->err_work);
-	cancel_work_sync(&nix_reporters->ras_work);
+	/* NIX IRQ setup follows reporter and workqueue setup. */
+	if (!IS_ERR_OR_NULL(nix_reporters->rvu_hw_nix_ras_reporter) &&
+		rvu_dl->devlink_wq) {
+		rvu_nix_unregister_interrupts(rvu);
+		cancel_work_sync(&nix_reporters->intr_work);
+		cancel_work_sync(&nix_reporters->gen_work);
+		cancel_work_sync(&nix_reporters->err_work);
+		cancel_work_sync(&nix_reporters->ras_work);
+	}
 
 	if (!IS_ERR_OR_NULL(nix_reporters->rvu_hw_nix_intr_reporter))
 		devlink_health_reporter_destroy(nix_reporters->rvu_hw_nix_intr_reporter);
-- 
2.43.0

