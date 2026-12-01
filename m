Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796134391;
	b=t7cCJvw1+eld2grs/uBdk4WQxeabMYbtF7xjc6qF/ZekW1GcXZWoEJFTfsaOPgbF8JNJ
	 qZCZl7GM+E058jsnS/jXEPyIPrpPKstjLZbBuwNL25nTxlj1Vi10gvdswADJr+cUAWUae
	 ZKdq2iqktHj3NbStoXUdrPbg2mZSCNKaL35cyP9tsjykVln56/kwg4cn9nxpC7omcbDw8
	 jtLJnIIXKvPT/xumyZ6tl7P+gQsU1tt7jaZ0SoPSf6uaeAdqxNi/o+Mvhhzdmvr3YblNH
	 SuRFNq6dWZnIe597qf5Dcqi/v42X7OcDLE56P1YCrHCx/9782oJQp0mw5wpoB3o1VPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796134391;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=N+N5yHSEocCaY2hupqIPBoXALXqwxlgueXIOBY3bLE4=;
	b=mRHd2HUB71bmIJ7t0ny7euNcpjoX0Oi2JMmLbxRzTkDrELZQMb6qHt04dxs1/N8v7P4T
	 q79HyrACWxI2RyfyOEfDdujY43I21qRoOiePiLityqWE8B01W3MrUTVF4LcwmFCzyq+1g
	 fz5eUS4oUhCURZuzOM69RuFTUAxc0dZ1ddttBKfNJ7/1otf4ygu6218DlkYuto4RdaqMX
	 714JktyoZQEK2u1g76/rwFtK/iDIrWly/AImzciLKVAWdXN2R7wfpKhYt0fD3yZ975bgg
	 b1fGhRL3HADHdJ4ngm7hJSvtP2bVzyM5VHTV6fvrXHdXz66q7o4e0nWHdywnhMPW+KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=AIUgFx2t;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6570B606A320
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 14:13:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6570B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=AIUgFx2t
Received: from LSSP.. (unknown [IPV6:2001:da8:7001:22:ed67:392c:ba26:6aa6])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56b0c9eab;
	Tue, 1 Dec 2026 22:13:05 +0800 (GMT+08:00)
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
Subject: [PATCH] octeontx2-af: Fix partial NPA health reporter cleanup
Date: Tue,  1 Dec 2026 22:12:59 +0800
Message-ID: <20261201141259.2945040-1-202635561@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa231f3b31703a1kunm99989a46536a9c
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaHUgaVkwZSUJDHktPShgaSVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJS0tKQR8aQ0FMS0tKQUlJQR4fTUxBSEJJGEEZGklNQU0aGk
	1ZV1kWGg8SFR0UWUFZT0tIVUpLSUhOQ0NVSktLVUtZBg++
DKIM-Signature: a=rsa-sha256;
	b=AIUgFx2tO54ufIdgO3zDksTck0hwmELGmLaBCljDc6zwCXiFGjgMLkvXrL3uHptxmew95RkBcg3elbKmU817pUbhn0LriY0y+fPfOffD954MPnnd42gcL0Kfb5em/LJqRLuoFTFY9xgtCQa+OrIJdbV02VhtyjddZkz5CozxkY4=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=N+N5yHSEocCaY2hupqIPBoXALXqwxlgueXIOBY3bLE4=;
	h=date:mime-version:subject:message-id:from;

NPA health reporter setup allocates a container and an event context
before creating the individual reporters. If setup fails before the
RAS reporter is created, teardown skips the container and leaks the
allocations and any reporters already created.

Unwind failed setup before registering NPA interrupts. Destroy the
reporters that were created, free the event context and container,
and clear the container pointer so the outer teardown can skip it.
Return the original setup error.

Check the NIX container before dereferencing it in the shared teardown,
since NIX setup may not have started when NPA setup fails.

Fixes: f1168d1e207c ("octeontx2-af: Add devlink health reporters for NPA")
Signed-off-by: Guanxin Li <202635561@mail.sdu.edu.cn>
---
 .../marvell/octeontx2/af/rvu_devlink.c        | 90 ++++++++++++-------
 1 file changed, 56 insertions(+), 34 deletions(-)

diff --git a/drivers/net/ethernet/marvell/octeontx2/af/rvu_devlink.c b/drivers/net/ethernet/marvell/octeontx2/af/rvu_devlink.c
index c7c7230dc588..0268cfa443ff 100644
--- a/drivers/net/ethernet/marvell/octeontx2/af/rvu_devlink.c
+++ b/drivers/net/ethernet/marvell/octeontx2/af/rvu_devlink.c
@@ -581,7 +581,7 @@ static void rvu_nix_health_reporters_destroy(struct rvu_devlink *rvu_dl)
 
 	nix_reporters = rvu_dl->rvu_nix_health_reporter;
 
-	if (!nix_reporters->rvu_hw_nix_ras_reporter)
+	if (!nix_reporters || !nix_reporters->rvu_hw_nix_ras_reporter)
 		return;
 
 	rvu_nix_unregister_interrupts(rvu);
@@ -1048,13 +1048,35 @@ RVU_REPORTERS(hw_npa_gen);
 RVU_REPORTERS(hw_npa_err);
 RVU_REPORTERS(hw_npa_ras);
 
-static void rvu_npa_health_reporters_destroy(struct rvu_devlink *rvu_dl);
+static void rvu_npa_health_reporters_free(struct rvu_devlink *rvu_dl)
+{
+	struct rvu_npa_health_reporters *npa_reporters;
+
+	npa_reporters = rvu_dl->rvu_npa_health_reporter;
+
+	if (!IS_ERR_OR_NULL(npa_reporters->rvu_hw_npa_intr_reporter))
+		devlink_health_reporter_destroy(npa_reporters->rvu_hw_npa_intr_reporter);
+
+	if (!IS_ERR_OR_NULL(npa_reporters->rvu_hw_npa_gen_reporter))
+		devlink_health_reporter_destroy(npa_reporters->rvu_hw_npa_gen_reporter);
+
+	if (!IS_ERR_OR_NULL(npa_reporters->rvu_hw_npa_err_reporter))
+		devlink_health_reporter_destroy(npa_reporters->rvu_hw_npa_err_reporter);
+
+	if (!IS_ERR_OR_NULL(npa_reporters->rvu_hw_npa_ras_reporter))
+		devlink_health_reporter_destroy(npa_reporters->rvu_hw_npa_ras_reporter);
+
+	kfree(npa_reporters->npa_event_ctx);
+	kfree(npa_reporters);
+	rvu_dl->rvu_npa_health_reporter = NULL;
+}
 
 static int rvu_npa_register_reporters(struct rvu_devlink *rvu_dl)
 {
 	struct rvu_npa_health_reporters *rvu_reporters;
 	struct rvu_npa_event_ctx *npa_event_context;
 	struct rvu *rvu = rvu_dl->rvu;
+	int err;
 
 	rvu_reporters = kzalloc_obj(*rvu_reporters);
 	if (!rvu_reporters)
@@ -1062,8 +1084,10 @@ static int rvu_npa_register_reporters(struct rvu_devlink *rvu_dl)
 
 	rvu_dl->rvu_npa_health_reporter = rvu_reporters;
 	npa_event_context = kzalloc_obj(*npa_event_context);
-	if (!npa_event_context)
-		return -ENOMEM;
+	if (!npa_event_context) {
+		err = -ENOMEM;
+		goto err_free_reporters;
+	}
 
 	rvu_reporters->npa_event_ctx = npa_event_context;
 	INIT_WORK(&rvu_reporters->intr_work, rvu_npa_intr_work);
@@ -1076,19 +1100,21 @@ static int rvu_npa_register_reporters(struct rvu_devlink *rvu_dl)
 					       &rvu_hw_npa_intr_reporter_ops,
 					       rvu);
 	if (IS_ERR(rvu_reporters->rvu_hw_npa_intr_reporter)) {
-		dev_warn(rvu->dev, "Failed to create hw_npa_intr reporter, err=%ld\n",
-			 PTR_ERR(rvu_reporters->rvu_hw_npa_intr_reporter));
-		return PTR_ERR(rvu_reporters->rvu_hw_npa_intr_reporter);
+		err = PTR_ERR(rvu_reporters->rvu_hw_npa_intr_reporter);
+		dev_warn(rvu->dev, "Failed to create hw_npa_intr reporter, err=%d\n",
+			err);
+		goto err_free_reporters;
 	}
 
 	rvu_reporters->rvu_hw_npa_gen_reporter =
 		devlink_health_reporter_create(rvu_dl->dl,
 					       &rvu_hw_npa_gen_reporter_ops,
-					       rvu);
+							rvu);
 	if (IS_ERR(rvu_reporters->rvu_hw_npa_gen_reporter)) {
-		dev_warn(rvu->dev, "Failed to create hw_npa_gen reporter, err=%ld\n",
-			 PTR_ERR(rvu_reporters->rvu_hw_npa_gen_reporter));
-		return PTR_ERR(rvu_reporters->rvu_hw_npa_gen_reporter);
+		err = PTR_ERR(rvu_reporters->rvu_hw_npa_gen_reporter);
+		dev_warn(rvu->dev, "Failed to create hw_npa_gen reporter, err=%d\n",
+			err);
+		goto err_free_reporters;
 	}
 
 	rvu_reporters->rvu_hw_npa_err_reporter =
@@ -1096,9 +1122,10 @@ static int rvu_npa_register_reporters(struct rvu_devlink *rvu_dl)
 					       &rvu_hw_npa_err_reporter_ops,
 					       rvu);
 	if (IS_ERR(rvu_reporters->rvu_hw_npa_err_reporter)) {
-		dev_warn(rvu->dev, "Failed to create hw_npa_err reporter, err=%ld\n",
-			 PTR_ERR(rvu_reporters->rvu_hw_npa_err_reporter));
-		return PTR_ERR(rvu_reporters->rvu_hw_npa_err_reporter);
+		err = PTR_ERR(rvu_reporters->rvu_hw_npa_err_reporter);
+		dev_warn(rvu->dev, "Failed to create hw_npa_err reporter, err=%d\n",
+			 err);
+		goto err_free_reporters;
 	}
 
 	rvu_reporters->rvu_hw_npa_ras_reporter =
@@ -1106,17 +1133,25 @@ static int rvu_npa_register_reporters(struct rvu_devlink *rvu_dl)
 					       &rvu_hw_npa_ras_reporter_ops,
 					       rvu);
 	if (IS_ERR(rvu_reporters->rvu_hw_npa_ras_reporter)) {
-		dev_warn(rvu->dev, "Failed to create hw_npa_ras reporter, err=%ld\n",
-			 PTR_ERR(rvu_reporters->rvu_hw_npa_ras_reporter));
-		return PTR_ERR(rvu_reporters->rvu_hw_npa_ras_reporter);
+		err = PTR_ERR(rvu_reporters->rvu_hw_npa_ras_reporter);
+		dev_warn(rvu->dev, "Failed to create hw_npa_ras reporter, err=%d\n",
+			 err);
+		goto err_free_reporters;
 	}
 
 	if (!rvu_dl->devlink_wq)
 		rvu_dl->devlink_wq = create_workqueue("rvu_devlink_wq");
-	if (!rvu_dl->devlink_wq)
-		return -ENOMEM;
+	if (!rvu_dl->devlink_wq) {
+		err = -ENOMEM;
+		goto err_free_reporters;
+	}
 
 	return 0;
+
+err_free_reporters:
+	/* NPA interrupts are registered only after this function succeeds. */
+	rvu_npa_health_reporters_free(rvu_dl);
+	return err;
 }
 
 static int rvu_npa_health_reporters_create(struct rvu_devlink *rvu_dl)
@@ -1142,7 +1177,7 @@ static void rvu_npa_health_reporters_destroy(struct rvu_devlink *rvu_dl)
 
 	npa_reporters = rvu_dl->rvu_npa_health_reporter;
 
-	if (!npa_reporters->rvu_hw_npa_ras_reporter)
+	if (!npa_reporters)
 		return;
 
 	rvu_npa_unregister_interrupts(rvu);
@@ -1151,20 +1186,7 @@ static void rvu_npa_health_reporters_destroy(struct rvu_devlink *rvu_dl)
 	cancel_work_sync(&npa_reporters->err_work);
 	cancel_work_sync(&npa_reporters->ras_work);
 
-	if (!IS_ERR_OR_NULL(npa_reporters->rvu_hw_npa_intr_reporter))
-		devlink_health_reporter_destroy(npa_reporters->rvu_hw_npa_intr_reporter);
-
-	if (!IS_ERR_OR_NULL(npa_reporters->rvu_hw_npa_gen_reporter))
-		devlink_health_reporter_destroy(npa_reporters->rvu_hw_npa_gen_reporter);
-
-	if (!IS_ERR_OR_NULL(npa_reporters->rvu_hw_npa_err_reporter))
-		devlink_health_reporter_destroy(npa_reporters->rvu_hw_npa_err_reporter);
-
-	if (!IS_ERR_OR_NULL(npa_reporters->rvu_hw_npa_ras_reporter))
-		devlink_health_reporter_destroy(npa_reporters->rvu_hw_npa_ras_reporter);
-
-	kfree(rvu_dl->rvu_npa_health_reporter->npa_event_ctx);
-	kfree(rvu_dl->rvu_npa_health_reporter);
+	rvu_npa_health_reporters_free(rvu_dl);
 }
 
 static int rvu_health_reporters_create(struct rvu *rvu)
-- 
2.43.0

