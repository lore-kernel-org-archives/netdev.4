Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798039438;
	b=ZY375fkrO5M/zHwPo7D0PpTN5S80mNS0CHCdsKYt7JBC2VhRpUWp/Kst6gUQa1cl5YBi
	 IuKkIpYJ6QRKUYZQCZmA1x/UiOkKx2basrwTPez5dQ7dyk3sDo3WFLmb7GHXFNSwJPa/q
	 gfRw6M6cPsrhn+T1gkG4KatqvdBGQq7cq9HQGIPSwzx/1V0SvlAftOLZlg+gMPXDYH4/7
	 Bv6OWQDgnE21OiiDIoxOS7S5sHOTmxmqjSzSsvQjMCei/M+9WrzSWgQFfM23ywyn/Stke
	 Vl1MxDk7QXjEmWKSjKEqtuolv3Boj826B2FeNNW57VAZ4C7sPsN0aBvIrLO838nqNJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798039438;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=I45MnMG7PfRi2JX1bAq7Dcc9OGaq90hYUuABuyO4sHw=;
	b=UWF0OTLgqCDare51uYnXv1h+dt46w+JIvvAx5C9W6SiqYqCzi5fLUGhf6eMJZFEigl7O
	 YIz8knSiz0m+eR7UYpihIGhMTqpTdO29Btr1AH1rJszjUhUPHsjF01PWZE2STjYVbS6HJ
	 Jim7v9RyTFgbcvQd3WChm2dC1ckgILLJ1qFx+XdpfyDWOmw57h3QNSbcS/PExPZQmqE9o
	 7Lk18emBK8O6HIU0b5gVG7XzHAKz1bEUJ0ZOe9fEHQP2bPSKhCrCVcjglWWBiVKdjx3yu
	 aDhwY5APX3pvbM5pgCBExy5qUO2uL+QQINu65ORKsMHz0C63fIyv9aOITaZLAakNl4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=presceralabs.ai;
	spf=pass smtp.mailfrom=presceralabs.ai;
	dkim=pass header.d=presceralabs.ai header.i=@presceralabs.ai header.a=rsa-sha256 header.s=google header.b=RuRAbIqV;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A4C3606A31F
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 15:23:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A4C3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=presceralabs.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=presceralabs.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=presceralabs.ai header.i=@presceralabs.ai header.a=rsa-sha256 header.s=google header.b=RuRAbIqV
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce1525052a1so763038a12.2
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 07:23:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=presceralabs.ai; s=google; t=1798039437; x=1798644237; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=I45MnMG7PfRi2JX1bAq7Dcc9OGaq90hYUuABuyO4sHw=;
        b=RuRAbIqVULK6Jm/rFCxUPa9d2MrobqGjz5XWNU6/RYvREdl8baY8ukW0BGH3QJJRXw
         E5F9NOzR8ExvsnRb4Xkpd9v5IvqhD30XOJQ6RInGbD3gXZwp1kUJ/jGTec7aNEg7ovaa
         BWplDrz+Rvs+Y7iMn1WvVUWzwDAFyhfkIctR3y7VxUhkhoqihc9+UiwX7H+8+jGNm3d5
         0FHeIXDDU1CXvanGAeei+Uqd2Df5MIWBrhRygOvegKhks+PlXKnNTYoQCLKCHM3z5pqO
         B107palebf8YzhFvyB3zBQ1KPTrO5C4BLFl19s9Cf7Fb9zluRJ+AQgkW5y2gnsGH+jr8
         JRFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798039437; x=1798644237;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I45MnMG7PfRi2JX1bAq7Dcc9OGaq90hYUuABuyO4sHw=;
        b=TDRJdEpfUYA1BUtzpc4UUQ0+wvhMKafaBAbiJCd1dQAHs6+qLhxenIjrWQk62JOIP7
         hK68kKTawEXxse3ZF5H/e+nPSUYsWPx/q0bxRb77p+mlLVAHCXAQjZn3WrJmHMpLXaiV
         T4u0QDdEEqe9RNlcCnrLbVw9XRYnUQcG7puNHZrMnC6EeQ10s8eRI+uvnsNlv88PSl/6
         Lo/Gn5tPCh2GECTJD1Nm0toAGZUMw0snobq8CXr8wz+aImsQoRiXTE4XcV2itjm4KTvX
         DXy+/Zo61TBMzVHmn8943nnB7aqub4vKnfnaSAN9wz/4mNacy1CKfF1iYIEp6BNQ+l3p
         eWmg==
X-Forwarded-Encrypted: i=1; AL+hErG5bStoC21Qn1J0eGrrlW1F7Mj4HWtZF9bQMm0UzQu+dA/hbfJkczV/Sz/o5elMd6mb/mtJnDM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEjxH8yOZZcwYuXT6o56JsoznsMway6Vlxgp9I5hsZWdqMUuqrk
	Ch9vP8o2d6S7G+1GwJVaiT1liTSNAXcBWVBemBgCvushkCMhuMFGRCvsw7pfHSHTizs1
X-Gm-Gg: AZFdTZfqOF1l1VOiZtKoPc+TeBHEixDmAtUblaryzHmgVUtZ/wWrYONFJGdwh8ZhqYh
	OLO3WxF84Ymxxe0cu8d4ZsN97lmMOU5CHvaM8Bs2aJR+HmHxmWlSdTZ6I12uqf6FlyreBYFzZoQ
	OeXQaigHwSvpk7N4VZumz2vnx5zrb4LIAprKq7SYRJpcWM9dkVnGd4W0NDj5r8bli1p3fU+CC0m
	kKZIs5ooEDcY1W/bxzRLz5nY5b35yGToNPj8Iw092EuqLobn/iZQ731coItSN475zmgWOscDB68
	N9pRPvpOqp20nYFOFQ+P6MTIle+kE6QoDlul6M/qG/enhZXGCAo/y6Z7BjwofEurfFT4Lw/I/8S
	uPNbx/FeN0TQEPo9ykp78fqfglko0VuYFbzRwd4+vikFnupqP+8CMcSJun/lgxQ6jFIJQXiQDW4
	QdyKi01B2eL3oJLe5qJhItCtDqRdCxn0+0L3r1XNg+3jMQDKXXOJjeC7W6DB1LqXdzMzQYa4aza
	aSTmB1xNvUfbSiAquI3UKN6ThkNMnGUc8DDkJdndeQdMRayYfYcTpGUlmzzpZdS7vU5wKHijfbx
	nuUk3t+B5uJtIyjjwivIUwOMii5Nc/rkyV/SAjSRR/fVREc=
X-Received: by 2002:a05:6a20:7491:b0:428:2012:4c7 with SMTP id adf61e73a8af0-430df1d1540mr5192848637.39.1798039436699;
        Wed, 23 Dec 2026 07:23:56 -0800 (PST)
Received: from sparc01 ([106.51.126.61])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d156767sm12051493a12.21.2026.12.23.07.23.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 07:23:56 -0800 (PST)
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
Subject: [PATCH net v7] net/rds: fix FRMR use-after-free of the QP and cm_id at shutdown
Date: Wed, 23 Dec 2026 15:23:49 +0000
Message-ID: <20261223152349.2630576-1-piyus@presceralabs.ai>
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
with an RDS socket on an RDMA device can trigger both.  Here rxe read the
freed QP; in other runs it unlocked a spinlock inside it, which writes
to freed memory.

Registration: add the gate the UEK tree uses (Link below).
__rds_rdma_map() counts the request in cp_rdma_map_pending and then
checks that the path is up; the shutdown marks the path down and waits
for the count to reach zero after rdma_disconnect() has put the QP in
the error state, so that a registration stuck behind other work requests
is flushed.  A full barrier between the two steps makes sure that either
the shutdown waits for the request or the request sees the path down.
Then it fails with -ENODEV as with no QP, which starts the connection and
makes sendmsg() return -EAGAIN.  setsockopt(RDS_GET_MR) passes no
connection and an ODP mapping does not use the QP, so neither is gated.

Invalidation: the teardown already waits for every MR in use, and only
an MR in use needs invalidating, so rds_ib_post_inv() checks the state
before it reads the cm_id.  The completion can release the MR before
ib_post_send() returns, so it counts the MR in use once more until then.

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
v7, for Sashiko's review of v6: the wait for the map requests now times
out every second and kicks the send CQ work, as the ring wait after it
does, so a missed completion event cannot leave it waiting for ever.
Tested on rxe with KASAN and lockdep: with the send CQ events of the
shutdown dropped, v6 hangs in that wait and v7 does not.  The stuck send
queue, ODP and race-window tests pass, and 18 four-minute stress runs
show no report in the code this patch changes.
v6: https://lore.kernel.org/r/20261220091249.1574794-1-piyus@presceralabs.ai/

 net/rds/connection.c |  1 +
 net/rds/ib_cm.c      | 13 +++++++++++++
 net/rds/ib_frmr.c    | 21 ++++++++++++++++++---
 net/rds/rdma.c       | 26 ++++++++++++++++++++++++++
 net/rds/rds.h        |  1 +
 5 files changed, 59 insertions(+), 3 deletions(-)

diff --git a/net/rds/connection.c b/net/rds/connection.c
index c752a8623cfc..6df97d07e682 100644
--- a/net/rds/connection.c
+++ b/net/rds/connection.c
@@ -152,6 +152,7 @@ static void __rds_conn_path_init(struct rds_connection *conn,
 	atomic_set(&cp->cp_state, RDS_CONN_DOWN);
 	cp->cp_send_gen = 0;
 	cp->cp_reconnect_jiffies = 0;
+	atomic_set(&cp->cp_rdma_map_pending, 0);
 	cp->cp_conn->c_proposed_version = RDS_PROTOCOL_VERSION;
 	INIT_DELAYED_WORK(&cp->cp_send_w, rds_send_worker);
 	INIT_DELAYED_WORK(&cp->cp_recv_w, rds_recv_worker);
diff --git a/net/rds/ib_cm.c b/net/rds/ib_cm.c
index 16bfeaaf3b97..ce183975741c 100644
--- a/net/rds/ib_cm.c
+++ b/net/rds/ib_cm.c
@@ -1094,6 +1094,19 @@ void rds_ib_conn_path_shutdown(struct rds_conn_path *cp)
 				ic->i_cm_id, err);
 		}
 
+		/* The path is not up now, so no new RDMA map request will
+		 * use the QP.  Wait for the ones still using it; see
+		 * __rds_rdma_map().  Wait only after rdma_disconnect(): it
+		 * moves the QP to the error state, so their work requests
+		 * complete even if the send queue was stuck.  They complete
+		 * on the send CQ; kick its handler as the wait below does,
+		 * in case an event was missed.
+		 */
+		while (!wait_event_timeout(cp->cp_waitq,
+					   !atomic_read(&cp->cp_rdma_map_pending),
+					   msecs_to_jiffies(1000)))
+			queue_work(system_bh_wq, &ic->i_send_work);
+
 		/* kick off "flush_worker" for all pools in order to reap
 		 * all FRMR registrations that are still marked "FRMR_IS_INUSE"
 		 */
diff --git a/net/rds/ib_frmr.c b/net/rds/ib_frmr.c
index 8397aa4a17ac..71f608bf1676 100644
--- a/net/rds/ib_frmr.c
+++ b/net/rds/ib_frmr.c
@@ -270,13 +270,19 @@ static int rds_ib_post_inv(struct rds_ib_mr *ibmr)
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
@@ -293,7 +299,16 @@ static int rds_ib_post_inv(struct rds_ib_mr *ibmr)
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
index 71b57abb96c4..14d2cd6d1e6e 100644
--- a/net/rds/rdma.c
+++ b/net/rds/rdma.c
@@ -288,6 +288,27 @@ static int __rds_rdma_map(struct rds_sock *rs, struct rds_get_mr_args *args,
 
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
+	 */
+	if (cp && !need_odp) {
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
@@ -296,6 +317,11 @@ static int __rds_rdma_map(struct rds_sock *rs, struct rds_get_mr_args *args,
 		sg, nents, rs, &mr->r_key, cp ? cp->cp_conn : NULL,
 		args->vec.addr, args->vec.bytes,
 		need_odp ? ODP_ZEROBASED : ODP_NOT_NEEDED);
+get_mr_done:
+	if (cp && !need_odp &&
+	    atomic_dec_and_test(&cp->cp_rdma_map_pending) &&
+	    wq_has_sleeper(&cp->cp_waitq))
+		wake_up_all(&cp->cp_waitq);
 
 	if (IS_ERR(trans_private)) {
 		/* In ODP case, we don't GUP pages, so don't need
diff --git a/net/rds/rds.h b/net/rds/rds.h
index e3937c1ff3a1..182c53427df4 100644
--- a/net/rds/rds.h
+++ b/net/rds/rds.h
@@ -120,6 +120,7 @@ struct rds_conn_path {
 
 	struct workqueue_struct	*cp_wq;
 	atomic_t		cp_state;
+	atomic_t		cp_rdma_map_pending;
 	unsigned long		cp_send_gen;
 	unsigned long		cp_flags;
 	unsigned long		cp_reconnect_jiffies;
-- 
2.53.0

