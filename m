Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511090;
	b=1Bch915raCRybLcoTICJYE0Kmmxj8/qhncwTeYd81ioBCweW90Foq/4r6ErX88zVzVtZ
	 GZ3Mp7vKowdrBXzUAlX63r+5YN2/Y0xMA4iB6mqx+CdfSWG6o3RGQtV/BCoxT0t4wWvDU
	 5TE+DB/T1omJGVZV+0PiglPAcACXl38aJU9ZDKS8OBAGd1VNW50iCgiEeNw3WQYF00n4m
	 i5QCmrUhdKXyl7KV9HstQfMyb17z4H9i7xZo9b9mZ514mStyJirEDDMF2ZJOpFhYYvkyQ
	 M50aeDD+n7gdcH79kT5shJ2fNCScrDioto6uIHOctjyIksQmiQPkpk/ChZIH7rUFHdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511090;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=9jkFxf1WBMTiPsifrZsWRh7//M0GqbnpBkuAqouq/nY=;
	b=30v/MbZgG6zBMzvdvkeuTAMs60rEMnct2nRvPKKMByaydobJ7vRLSe4kOS1fIsCpj3tB
	 XmFikwCu0yXAPdIGX4V/BO+ix/IjwJuMzq7erfUEQZCNf7rupukolq9R4LitH2Swund84
	 q4+sihe8esYMILoZyIXPHTRjuZzTXt1W7nGcryRDxj7g7LS93CduYQSfNKkfRzfccTNhg
	 b/5qUKxZ0s3l3DnXJ7JfRcP9wOvffs4bf0pyOnp/zbdwehPNc28rQbDs2C+WcX4Js3VMO
	 gI5Veb72sBE6DqxQ7qsT926f87mS/ThNLSILPdJTpWprNVWdwEMpHSSlZ9+RDRWJfCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=EEFstmKZ;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AF02606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 12:38:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AF02606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=EEFstmKZ
Received: from LSSP.. (unknown [IPV6:2001:da8:7001:22:d3fa:17d8:a803:dcf2])
	by smtp.qiye.163.com (Hmail) with ESMTP id 714f26a6f;
	Thu, 17 Dec 2026 20:37:57 +0800 (GMT+08:00)
From: Guanxin Li <202635561@mail.sdu.edu.cn>
To: netdev@vger.kernel.org
Cc: horms@kernel.org,
	Guanxin Li <202635561@mail.sdu.edu.cn>,
	Sunil Goutham <sgoutham@marvell.com>,
	Ratheesh Kannoth <rkannoth@marvell.com>,
	Geetha sowjanya <gakula@marvell.com>,
	Subbaraya Sundeep <sbhatta@marvell.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	George Cherian <george.cherian@marvell.com>,
	Jerin Jacob <jerinj@marvell.com>
Subject: [PATCH net-next v2] octeontx2-af: Fix leaks on partial NIX health reporter setup
Date: Thu, 17 Dec 2026 20:37:53 +0800
Message-ID: <20261217123753.3582626-1-202635561@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa284025c5303a1kunm3bb7bc1746fa7
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCGBlCVh5JTRpMHU0ZSB0eS1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJS0tKQR8aQ0FMS0tKQUlJQR9IHRpBSkwfQ0EaQ0tIQR8YHU
	lZV1kWGg8SFR0UWUFZT0tIVUpLSUhOQ0NVSktLVUtZBg++
DKIM-Signature: a=rsa-sha256;
	b=EEFstmKZDKsMWRVa46eYMM555tYw1phnNO1n7EKELG/t/rPs/nw57Cuv4c4xm9lJKlBC652gblUnM3+UqZEWWnG5Yp2huwI26gBAwBmlGrLb3xT2YVZq4quKz4BlfVBzU9rbH7TLxad+NpT1LwClb4bZ31kZgsSiIVng1czFevw=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=9jkFxf1WBMTiPsifrZsWRh7//M0GqbnpBkuAqouq/nY=;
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
Reviewed-by: Simon Horman <horms@kernel.org>
---
Changes in v2:
 - Target net-next as suggested by Simon Horman.
 - Align the continuation line in the IRQ teardown condition.

 .../ethernet/marvell/octeontx2/af/rvu_devlink.c  | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/marvell/octeontx2/af/rvu_devlink.c b/drivers/net/ethernet/marvell/octeontx2/af/rvu_devlink.c
index 0268cfa443ff..8b6df7ab3985 100644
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
+	    rvu_dl->devlink_wq) {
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

