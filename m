Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612505;
	b=YrXzPUGOFmeft7KSs1fL3PH441bfA+PLjw8pMsLGhdKbou9xP6BqucT5PGO40iIFgOG5
	 qOBh9sm+HxbgROTpJevPmHY0BEUSittz2QHpL+3lneZrbO+d6b+NMH1OYEzkv6VgMCRau
	 YmT33pNIFbQCjbTkADejNL3vcO8XW3kB9Yjw/MPG33yhaj6VZfcDBFS2r+lXBPiNUPD8J
	 s55ptxuO0dL/S5+bB/3UwZN6Gps6YWgb0hyJlivqQfVfv8b1hXOeT+iveL55ikqzJWVCz
	 iTehSgERHsLYVmLLiZMDOv516+7HQj5+/3weqvYWEUFy4UZPPeYWMO1f1P1ZvHthjxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612505;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9d+bigYXsqOqd8KCYzQ5E7XiLjT1hi0aoCzlR6b5JXU=;
	b=LF0KYdL4HkEC85nUBY1fvFD+Uw6zUWG05pf+5ehFr2sL9TsjFiPl/qVjWA5RUvcNATS+
	 mZRJcBW8jCyp0WL2JA1fs5avBqpMCMyDLjAnkp2obyHvQj+v545rxssNx5xpfQ7ySBVx2
	 AHlwHbj6F4p9Yz1Uv31hc9oRcjfVJyzXwpIiOwf4Tepkx6n58zv/xJq0MAahI3DjkU2QO
	 EAQj9pM74wnkDmGUkyMWW5RhrgZag2k43hXDh4SiiJzCjHFaqIBvGEVXGOYZCXtho9N2t
	 fNYn7VTKmyE5LC+EbA7hi3jEQCkO/6Ggb+mGBMzX/zO3UZjCzXeOIDPAnxRx5XgD3LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VJzNh3xf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1BA7606A685
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 16:48:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VJzNh3xf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 628C81F000DB;
	Fri, 18 Dec 2026 16:48:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797612505;
	bh=9d+bigYXsqOqd8KCYzQ5E7XiLjT1hi0aoCzlR6b5JXU=;
	h=From:To:Cc:Subject:Date;
	b=VJzNh3xfgpaj/8EaLelwM4kejnEj1LR5n8Z3ztV4uFEJ8HKkW45Echj5O1cu+3zij
	 r27MaC94BNF80PFb5qjDsKatE3LCby5SZN+VB4SnpFhYuclL/4jbskoPJ0aaZv30/X
	 P1b56h1GKDqtxXYNrdeEH/Ds8QwExwAHfsVCa5wXPMzUdaUdczj6mGS7bq7LcU8qC5
	 knmwc6joXH6uGnlDzzLodD9WqwIL0Iv/T332Lr5SnUWaMK2ylhgiCq/5FkobW/9Qcz
	 yHoZfrtSvoYEicM26yewKP2dxofi+eCYSOeYE0kykIz7t/UF1BDgwm77rWjZI+76bS
	 /v7bxgaBItclA==
From: Sasha Levin <sashal@kernel.org>
To: Sunil Goutham <sgoutham@marvell.com>,
	Ratheesh Kannoth <rkannoth@marvell.com>,
	Geetha sowjanya <gakula@marvell.com>,
	Subbaraya Sundeep <sbhatta@marvell.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Hariprasad Kelam <hkelam@marvell.com>,
	netdev@vger.kernel.org
Subject: [PATCH net] octeontx2-af: npc: Fix lock order in the read base steer rule handlers
Date: Fri, 18 Dec 2026 11:48:23 -0500
Message-ID: <20261218164823.3544575-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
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

rvu_mbox_handler_npc_read_base_steer_rule() and its cn20k twin call
nix_get_nixlf() with mcam->lock held, and that takes rvu->rsrc_lock.
rvu_detach_rsrcs() holds rsrc_lock while rvu_npc_clear_ucast_entry() or
npc_cn20k_dft_rules_free() takes mcam->lock. A VF reading its base
steering rule while another function is detached or reset can deadlock
the AF.

Look up the NIX LF before taking mcam->lock, as
rvu_mbox_handler_npc_read_default_rule() does, and fail on a lookup
error only when no steering rule targets the VF.

Found with slockdep, a static lock-order checker. Lockdep confirmed the
inversion in an x86_64 VM, with test-only code in rvu_af that runs the
non-cn20k handler and rvu_npc_clear_ucast_entry() on a stand-in AF
without RVU hardware. The fix was tested only with that code, not on
RVU hardware or with selftests. The cn20k hunk was only built.

Fixes: bb91f7547f79 ("octeontx2-af: NPC: Clear Unicast rule on nixlf detach")
Fixes: 4e527f1e5c15 ("octeontx2-af: npc: cn20k: Add new mailboxes for CN20K silicon")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/marvell/octeontx2/af/cn20k/npc.c | 9 ++++++---
 drivers/net/ethernet/marvell/octeontx2/af/rvu_npc.c   | 8 ++++++--
 2 files changed, 12 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/marvell/octeontx2/af/cn20k/npc.c b/drivers/net/ethernet/marvell/octeontx2/af/cn20k/npc.c
index 7a2a2e7335e0e..f25efe398c64d 100644
--- a/drivers/net/ethernet/marvell/octeontx2/af/cn20k/npc.c
+++ b/drivers/net/ethernet/marvell/octeontx2/af/cn20k/npc.c
@@ -1513,7 +1513,7 @@ int rvu_mbox_handler_npc_cn20k_read_base_steer_rule(struct rvu *rvu,
 	u16 pcifunc = req->hdr.pcifunc;
 	u8 intf, enable, hw_prio;
 	struct rvu_pfvf *pfvf;
-	int rl_type;
+	int rl_type, lf_rc;
 
 	blkaddr = rvu_get_blkaddr(rvu, BLKTYPE_NPC, 0);
 	if (blkaddr < 0)
@@ -1527,6 +1527,9 @@ int rvu_mbox_handler_npc_cn20k_read_base_steer_rule(struct rvu *rvu,
 		goto out;
 	}
 
+	/* nix_get_nixlf() takes rsrc_lock, which nests outside mcam->lock */
+	lf_rc = nix_get_nixlf(rvu, pcifunc, &nixlf, NULL);
+
 	/* Find the pkt steering rule installed by PF to this VF */
 	mutex_lock(&mcam->lock);
 	for (index = 0; index < mcam->bmap_entries; index++) {
@@ -1534,9 +1537,9 @@ int rvu_mbox_handler_npc_cn20k_read_base_steer_rule(struct rvu *rvu,
 			goto read_entry;
 	}
 
-	rc = nix_get_nixlf(rvu, pcifunc, &nixlf, NULL);
-	if (rc < 0) {
+	if (lf_rc < 0) {
 		mutex_unlock(&mcam->lock);
+		rc = lf_rc;
 		goto out;
 	}
 
diff --git a/drivers/net/ethernet/marvell/octeontx2/af/rvu_npc.c b/drivers/net/ethernet/marvell/octeontx2/af/rvu_npc.c
index 7fadd0e1329cb..1285928ec96e4 100644
--- a/drivers/net/ethernet/marvell/octeontx2/af/rvu_npc.c
+++ b/drivers/net/ethernet/marvell/octeontx2/af/rvu_npc.c
@@ -4339,6 +4339,7 @@ int rvu_mbox_handler_npc_read_base_steer_rule(struct rvu *rvu,
 	u16 pcifunc = req->hdr.pcifunc;
 	struct rvu_pfvf *pfvf;
 	u8 intf, enable;
+	int lf_rc;
 
 	blkaddr = rvu_get_blkaddr(rvu, BLKTYPE_NPC, 0);
 	if (blkaddr < 0)
@@ -4352,6 +4353,9 @@ int rvu_mbox_handler_npc_read_base_steer_rule(struct rvu *rvu,
 		goto out;
 	}
 
+	/* nix_get_nixlf() takes rsrc_lock, which nests outside mcam->lock */
+	lf_rc = nix_get_nixlf(rvu, pcifunc, &nixlf, NULL);
+
 	/* Find the pkt steering rule installed by PF to this VF */
 	mutex_lock(&mcam->lock);
 	for (index = 0; index < mcam->bmap_entries; index++) {
@@ -4359,9 +4363,9 @@ int rvu_mbox_handler_npc_read_base_steer_rule(struct rvu *rvu,
 			goto read_entry;
 	}
 
-	rc = nix_get_nixlf(rvu, pcifunc, &nixlf, NULL);
-	if (rc < 0) {
+	if (lf_rc < 0) {
 		mutex_unlock(&mcam->lock);
+		rc = lf_rc;
 		goto out;
 	}
 	/* Read the default ucast entry if there is no pkt steering rule */
-- 
2.53.0

