Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798443913;
	b=wI3QCsW+nAklwmiGr/VwoyJGM3iqrYU5y53BdCurKHdWfFWbACRIcBxJes82sRtVPPML
	 pn4liVbNah7HaNJz897rn+Fp/3PX7qOubmBe0b43pvCw6Pme4YgLHrRodkITD820/GY0G
	 t3fb+1RH1XqApv5vNLFdTS9yjB2Q0d5BTlAGsWc6A8mwxnHw0yyuj0fBWN+QftlgyGduu
	 I4EcYrBDW3z8RJn9N0WE5byAutN+lCUbqyHLBtp03l/ZvhLnOsFBF16MUJcu9gkZPNIxU
	 OlL4p3UH9GP5fht+8PpbGuBCNXY4Tm61BEURBluHUZwWIcictaXE1Jn+svR5Aozlg8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798443913;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WnzvF7bNm7Rzpmv3X/6hk0NWaHerRpevJRK07b1MOZQ=;
	b=wfA4D17hjm66visoelkGFLm+7yiCC6U+3OSkm7wOSAaXRrb9wNQTmbYP6w49f+Ggr740
	 IE+ydJj9qqvye+tXUKL6ugvOgt1flRX6RCU4UZTveIWiKUnpjtGv1/UVwhUqprVy3zqpO
	 wuSIbBQMVOpTrqcosW+eeakFEgOpvkGCPzlZDuYRKS1IBJdA3ugq/8jM9HFLEM54Hsy4J
	 9ILh0ymuObzOs12lN8HpxkzRh+nj/Abu41fqcPlPMiTQMK1AAWNYxrDT4KzhtRuYk2Bok
	 pihM/sAyZ7d+22iLxs1xnmY0RQNk3OKSybD3DZM562iQ/juGy1id7ymsqswjHP0mg8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=presceralabs.ai;
	spf=pass smtp.mailfrom=presceralabs.ai;
	dkim=pass header.d=presceralabs.ai header.i=@presceralabs.ai header.a=rsa-sha256 header.s=google header.b=E9Sc7tdr;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5399606A683
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 07:45:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5399606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=presceralabs.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=presceralabs.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=presceralabs.ai header.i=@presceralabs.ai header.a=rsa-sha256 header.s=google header.b=E9Sc7tdr
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f7c08fa3bdso12304915ad.0
        for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 23:45:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=presceralabs.ai; s=google; t=1798443912; x=1799048712; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WnzvF7bNm7Rzpmv3X/6hk0NWaHerRpevJRK07b1MOZQ=;
        b=E9Sc7tdrcgJpRo3gwT4YsIwWVIbDkrSY8JXseKqBuLjUmJLnyk27XBjN6K9HLwZCao
         ChZmkY6JsxP5SJMlKYdJ4k2pj4ERQzk6v5uGnjYsReh2WvjhB8iYZq6AePNLloLrXbsv
         ZUJmKfTjom2HK5f+27Pcq6WgK+gx7YWzuSLPIC05ykmeWGDtcWGnq0BkSOuLn3kwhKSv
         v/fvORdX9D+7JerhSGLJ3NDZ9wBfbZHzuaPwHwjE12SHxJ8vr802qngH1vuSUxUZ+5C6
         gGJgkkvEnXyteWDSJa7AMJ8gycQIq+NfgQ9cP1PHm+vkYAmuqA2D1QzW/eXkJVSvYGA4
         y70A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798443912; x=1799048712;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WnzvF7bNm7Rzpmv3X/6hk0NWaHerRpevJRK07b1MOZQ=;
        b=2rAXTAGbVx7DzGm69ja6soeLr7bIEbi8HsuasUR5Z8UBrb6BHNCQrK/qVjvcGx0I//
         F61DSrZksXdu0qVAhoxkp7ZzvZbE9b4MeFtZ9EOrzptMvE0Ayh8Fenr2ZkioYbRxJhyd
         itxxFCJ/IAWVJLfiyGpt/iL/1EldcXh/m1T6KmBlPCgyU3/NDE49RwTd9OMZBm68uCi6
         IU9fPz2qJtmLFa5TZ3/anokookvpEB1yMYcNIWokHnLN+IGHF+GvDVM7d2wf69gIXtqi
         DlyAlKqsq69JLJB3JvdwrrdkPMZZBguR/LkixBn+WhAnp+iVLp+lGTjpRXUwLFKdQ/6R
         M0MA==
X-Forwarded-Encrypted: i=1; AL+hErEjm+zZ9xgLhDXjHaTgw2qCVs805Qd9wbTIjEUnBW6yzN/A+1iMoWwpxI93niyfC1GyR5KMuSM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXuA0Wq1GdggqPkrXBM3d59E9WC2LiRmm8CSkFoYMXED0t0NTN
	lvojwgAZ94wGJwNOsJ6jlWcXd3U79WsuxJM4VoEfaqU6D2rVOzxWn9X51tX4m/y8tQzK
X-Gm-Gg: AZFdTZfdkKQWBIu3jW0IxoW8jMKk3+/CLfWLZ44C+V4NcSxhHsFk1Xh+DWRlp4W9iMq
	ixLl1exIl033W9Kt6srRxZqUGR1FkVUTj6aEUMM2AVl2D4E+5P4bqfmZrX0fjdwJIMy5lrCW8ez
	dy7pUYlVtcvNpghdM1dvmZMTs0FVg2eaDOgKUPOJqPstQY2DbEaSq5IzWc13NcUAh+XiMEp2WjK
	/8AHVram8Z9k33WBHT09BXBloH+LOl+b69jClFAqSUq9TRw7s+eCcVMvczHWnRC621sHF8CeG9u
	baxmMMbOg09KI4bIzneYmLynSVE3G3uAo6fCq70bGAW6DuwTC6uOoYEN7A5OZDJfKWMQY3MrCbK
	1LiibrEy5JuG2ZSysHboc7QAGod+TartsIMI7l5eBMUjDAbRnOo4tT512We6FIYqnmRSF5vChEM
	dBI3h84qzf9Yx++/CQ+Mu37lXXxArbdOZoESKrClU7FiYbyJCyGt+uP851H5oH4Yy8o3/OktBaO
	d6e1feggbfeWnf6AYstxy+DfoBsILkcBC6DRPDiT0I7A34Gh83vor0OncOX9MWk1DsYvBkVAhgX
	tkuygu+JJefM5ORvOXH/kutprbGlCgNtDVdVbNKwtD63JSDzf0Nu0q4zW+l2VDQ38AIA
X-Received: by 2002:a17:903:986:b0:2f7:649d:2aab with SMTP id d9443c01a7336-2f7722e8938mr162263585ad.12.1798443911990;
        Sun, 27 Dec 2026 23:45:11 -0800 (PST)
Received: from sparc01 ([106.51.126.61])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f776db4c6bsm123106915ad.44.2026.12.27.23.45.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 23:45:11 -0800 (PST)
From: Piyus Kedia <piyus@presceralabs.ai>
To: Allison Henderson <achender@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org
Cc: Simon Horman <horms@kernel.org>,
	rds-devel@oss.oracle.com,
	Santosh Shilimkar <ssantosh@kernel.org>,
	Avinash Repaka <avinash.repaka@oracle.com>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Subject: [PATCH net v8] net/rds: fix FRMR use-after-free of the QP and cm_id at shutdown
Date: Mon, 28 Dec 2026 07:45:04 +0000
Message-ID: <20261228074504.3189928-1-piyus@presceralabs.ai>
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

The FRMR code uses the connection's QP and cm_id with nothing that makes
the connection teardown wait for it, so rds_ib_conn_path_shutdown() can
free them while they are in use.  Mapping memory with RDS_CMSG_RDMA_MAP
while the connection drops posts the registration to a freed QP:

  BUG: KASAN: slab-use-after-free in rxe_post_send.cold+0x2bd/0x385
   rds_ib_post_reg_frmr+0x401/0x600
   rds_ib_get_mr+0x189/0x3d0
   __rds_rdma_map+0x5a0/0xc30
  Freed by task 13:
   rdma_destroy_qp+0x97/0x1f0
   rds_ib_conn_path_shutdown+0x19c/0xaa0

and closing a socket at that time makes the MR pool flush read the freed
cm_id in rds_ib_post_inv() (KASAN in rds_ib_unreg_frmr()).  A local user
with an RDS socket on an RDMA device can trigger both.  In other runs rxe
unlocked a spinlock in the freed QP, which writes to freed memory.

Registration: add the gate the UEK tree uses (Link below).
__rds_rdma_map() counts the request in cp_rdma_map_pending and then
checks that the path is up; the shutdown marks the path down and waits
for the count to reach zero after rdma_disconnect() has put the QP in
the error state, so that a registration stuck behind other work requests
is flushed.  A full barrier between the two steps makes sure that either
the shutdown waits for the request or the request sees the path down.
Then it fails with -ENODEV as with no QP, so sendmsg() returns -EAGAIN.
RDS_GET_MR has no connection and ODP does not use the QP: neither is gated.

Invalidation: the teardown already waits for every MR in use, and only
an MR in use needs invalidating, so rds_ib_post_inv() checks the state
before it reads the cm_id.  The completion can release the MR before
ib_post_send() returns, so it counts the MR in use once more until then.
After the state change another connection can reuse the MR, so read the
MR's connection before it; else the wrong connection's count is lowered.

This was found with syzkaller driven by an AI agent; the fix and this
changelog were drafted with Claude Code and reviewed and tested by us.

Fixes: 1659185fb4d0 ("RDS: IB: Support Fastreg MR (FRMR) memory registration mode")
Cc: stable@vger.kernel.org
Link: https://github.com/oracle/linux-uek/commit/81b038b57dee
Suggested-by: Allison Henderson <achender@kernel.org>
Co-developed-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@presceralabs.ai>
---
v8, for Sashiko's review of v7: kick the send CQ work only if there is a
send CQ, check that the path is up before counting a map request too, and
read the MR's connection before its state change.  Also read the count of
map requests with acquire in the shutdown.
Tested on rxe with KASAN, lockdep and debug delays: v7 crashes on the NULL
CQ, waits 21 s for retrying tasks and can leave both connections down; v8
does not.  12 four-minute stress runs show no KASAN or lockdep report.
v7: https://lore.kernel.org/r/20261223152349.2630576-1-piyus@presceralabs.ai/

 net/rds/connection.c |  1 +
 net/rds/ib_cm.c      | 17 +++++++++++++++++
 net/rds/ib_frmr.c    | 28 ++++++++++++++++++++++++----
 net/rds/rdma.c       | 35 +++++++++++++++++++++++++++++++++++
 net/rds/rds.h        |  1 +
 5 files changed, 78 insertions(+), 4 deletions(-)

diff --git a/net/rds/connection.c b/net/rds/connection.c
index 8c4df7d6b294..f4ad3b09f4a4 100644
--- a/net/rds/connection.c
+++ b/net/rds/connection.c
@@ -167,6 +167,7 @@ static void __rds_conn_path_init(struct rds_connection *conn,
 	atomic_set(&cp->cp_state, RDS_CONN_DOWN);
 	cp->cp_send_gen = 0;
 	cp->cp_reconnect_jiffies = 0;
+	atomic_set(&cp->cp_rdma_map_pending, 0);
 	cp->cp_conn->c_proposed_version = RDS_PROTOCOL_VERSION;
 	INIT_DELAYED_WORK(&cp->cp_send_w, rds_send_worker);
 	INIT_DELAYED_WORK(&cp->cp_recv_w, rds_recv_worker);
diff --git a/net/rds/ib_cm.c b/net/rds/ib_cm.c
index a580a8c667ca..b1fe463c5f76 100644
--- a/net/rds/ib_cm.c
+++ b/net/rds/ib_cm.c
@@ -1132,6 +1132,23 @@ void rds_ib_conn_path_shutdown(struct rds_conn_path *cp)
 				ic->i_cm_id, err);
 		}
 
+		/* The path is not up now, so no new RDMA map request will
+		 * use the QP.  Wait for the ones still using it; see
+		 * __rds_rdma_map().  Wait only after rdma_disconnect(): it
+		 * moves the QP to the error state, so their work requests
+		 * complete even if the send queue was stuck.  They complete
+		 * on the send CQ; kick its handler as the wait below does,
+		 * in case an event was missed.  There is no send CQ if the
+		 * connection attempt failed before creating it.  Acquire:
+		 * read i_fastreg_inuse_count below only after this count.
+		 */
+		while (!wait_event_timeout(cp->cp_waitq,
+					   !atomic_read_acquire(&cp->cp_rdma_map_pending),
+					   msecs_to_jiffies(1000))) {
+			if (ic->i_send_cq)
+				queue_work(system_bh_wq, &ic->i_send_work);
+		}
+
 		/* kick off "flush_worker" for all pools in order to reap
 		 * all FRMR registrations that are still marked "FRMR_IS_INUSE"
 		 */
diff --git a/net/rds/ib_frmr.c b/net/rds/ib_frmr.c
index b6172d8ca43d..4559ca260e57 100644
--- a/net/rds/ib_frmr.c
+++ b/net/rds/ib_frmr.c
@@ -37,6 +37,11 @@ rds_transition_frwr_state(struct rds_ib_mr *ibmr,
 			  enum rds_ib_fr_state old_state,
 			  enum rds_ib_fr_state new_state)
 {
+	/* Once the state has changed, the MR can be reused on another
+	 * connection.  So read the connection to uncount it from first.
+	 */
+	struct rds_ib_connection *ic = ibmr->ic;
+
 	if (cmpxchg(&ibmr->u.frmr.fr_state,
 		    old_state, new_state) == old_state &&
 	    old_state == FRMR_IS_INUSE) {
@@ -44,7 +49,7 @@ rds_transition_frwr_state(struct rds_ib_mr *ibmr,
 		 * before decrementing i_fastreg_inuse_count
 		 */
 		smp_mb__before_atomic();
-		atomic_dec(&ibmr->ic->i_fastreg_inuse_count);
+		atomic_dec(&ic->i_fastreg_inuse_count);
 	}
 }
 
@@ -278,13 +283,19 @@ static int rds_ib_post_inv(struct rds_ib_mr *ibmr)
 {
 	struct ib_send_wr *s_wr;
 	struct rds_ib_frmr *frmr = &ibmr->u.frmr;
-	struct rdma_cm_id *i_cm_id = ibmr->ic->i_cm_id;
+	struct rdma_cm_id *i_cm_id;
 	int ret = -EINVAL;
 
-	if (!i_cm_id || !i_cm_id->qp || !frmr->mr)
+	/* rds_ib_conn_path_shutdown() frees the cm_id and its QP only
+	 * after every MR in use has been released.  So read them only if
+	 * this MR is in use (an MR not in use has nothing to invalidate).
+	 * Acquire: read them only after this check.
+	 */
+	if (smp_load_acquire(&frmr->fr_state) != FRMR_IS_INUSE)
 		goto out;
 
-	if (frmr->fr_state != FRMR_IS_INUSE)
+	i_cm_id = ibmr->ic->i_cm_id;
+	if (!i_cm_id || !i_cm_id->qp || !frmr->mr)
 		goto out;
 
 	while (atomic_dec_return(&ibmr->ic->i_fastreg_wrs) <= 0) {
@@ -301,7 +312,16 @@ static int rds_ib_post_inv(struct rds_ib_mr *ibmr)
 	s_wr->ex.invalidate_rkey = frmr->mr->rkey;
 	s_wr->send_flags = IB_SEND_SIGNALED;
 
+	/* The invalidation can complete and release the MR before
+	 * ib_post_send() returns, and the shutdown could then free the QP
+	 * that ib_post_send() is still using.  Count one more MR in use
+	 * until it returns, so the shutdown keeps waiting.
+	 */
+	atomic_inc(&ibmr->ic->i_fastreg_inuse_count);
 	ret = ib_post_send(i_cm_id->qp, s_wr, NULL);
+	if (atomic_dec_and_test(&ibmr->ic->i_fastreg_inuse_count) &&
+	    wq_has_sleeper(&rds_ib_ring_empty_wait))
+		wake_up(&rds_ib_ring_empty_wait);
 	if (unlikely(ret)) {
 		rds_transition_frwr_state(ibmr, FRMR_IS_INUSE, FRMR_IS_STALE);
 		frmr->fr_inv = false;
diff --git a/net/rds/rdma.c b/net/rds/rdma.c
index 71b57abb96c4..b4bab00f6ae2 100644
--- a/net/rds/rdma.c
+++ b/net/rds/rdma.c
@@ -288,6 +288,35 @@ static int __rds_rdma_map(struct rds_sock *rs, struct rds_get_mr_args *args,
 
 		rdsdebug("RDS: trans_private nents is %u\n", nents);
 	}
+
+	/* get_mr() uses the connection's QP, and the connection shutdown
+	 * frees that QP.  The shutdown first marks the path down and then
+	 * waits until cp_rdma_map_pending is zero; see
+	 * rds_ib_conn_path_shutdown().  We do the reverse: count ourselves
+	 * first, then check that the path is up.  So either the shutdown
+	 * waits for us, or we see the path down and give up without
+	 * touching the QP.  An ODP mapping does not use the QP, so it needs
+	 * neither.
+	 *
+	 * Check the state before counting as well: otherwise callers that
+	 * keep retrying while the path is down could keep the count above
+	 * zero and hold up the shutdown.
+	 */
+	if (cp && !need_odp) {
+		if (!rds_conn_path_up(cp)) {
+			trans_private = ERR_PTR(-ENODEV);
+			goto get_mr_failed;
+		}
+		atomic_inc(&cp->cp_rdma_map_pending);
+		/* The count must be visible before we read the state. */
+		smp_mb__after_atomic();
+		/* Acquire: if the path is up, its QP is fully set up. */
+		if (atomic_read_acquire(&cp->cp_state) != RDS_CONN_UP) {
+			trans_private = ERR_PTR(-ENODEV);
+			goto get_mr_done;
+		}
+	}
+
 	/* Obtain a transport specific MR. If this succeeds, the
 	 * s/g list is now owned by the MR.
 	 * Note that dma_map() implies that pending writes are
@@ -296,7 +325,13 @@ static int __rds_rdma_map(struct rds_sock *rs, struct rds_get_mr_args *args,
 		sg, nents, rs, &mr->r_key, cp ? cp->cp_conn : NULL,
 		args->vec.addr, args->vec.bytes,
 		need_odp ? ODP_ZEROBASED : ODP_NOT_NEEDED);
+get_mr_done:
+	if (cp && !need_odp &&
+	    atomic_dec_and_test(&cp->cp_rdma_map_pending) &&
+	    wq_has_sleeper(&cp->cp_waitq))
+		wake_up_all(&cp->cp_waitq);
 
+get_mr_failed:
 	if (IS_ERR(trans_private)) {
 		/* In ODP case, we don't GUP pages, so don't need
 		 * to release anything.
diff --git a/net/rds/rds.h b/net/rds/rds.h
index f476168c904c..35cce56d88a3 100644
--- a/net/rds/rds.h
+++ b/net/rds/rds.h
@@ -119,6 +119,7 @@ struct rds_conn_path {
 
 	struct workqueue_struct	*cp_wq;
 	atomic_t		cp_state;
+	atomic_t		cp_rdma_map_pending;
 	unsigned long		cp_send_gen;
 	unsigned long		cp_flags;
 	unsigned long		cp_reconnect_jiffies;
-- 
2.53.0

