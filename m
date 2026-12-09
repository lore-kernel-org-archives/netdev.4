Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796801676;
	b=NelgH+kQPt3/GljNO+mTybCObyu9/LzecDX8XBiZpmanw/WyJ/nImVyBiGVFXPS3ucUJ
	 rnJtf43mrGzK7g5cV5jSny2TjPXy1eZEPd2PxMzi7WluRWCdAbn3HbTRnZT8GLUMeCCpk
	 vly5a4xA/h3uW9VnHQXICVWbeXC7ZY9UbR9qB9B8KH/lL9mNllaQFdJ2It8UAND09BKc5
	 aly/YhwTCp2jlvmBgWl0Axh7InHJq9yAongNi1yRI9LsHdQXU2Du2ZthcO7KwiFlqGbHj
	 Dy1DCscAobhVjdNGC7dmLzpePspJO8g+jxCpurQcsHl38dYgrcIL+aQX2MRGMhPb2wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801676;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=+A7qx2fCU5SWw5OkWup3gxSaoQ+3P0j+UL3vKjCF5xQ=;
	b=SRMYqKIAS9IixFddk9vMAPPZVesJbQJRlcwEAak2hmL2IXMVBnWHkx6qNlyKWfaJof8k
	 JWXtHVJS9aE1ZaCc+d++3VAXj4Lj+G6yhw3BqNzFOhpoM4w3U72bjAK1+DEuWuaZI4Dx7
	 RN8D/zj8sVLRzzKkybdHe9wV73z4/HKmEiaMeM4q8f+usVU9MZ32ZvaCYyr7+UHRxxlop
	 yf/AEBYej4Wd7NEsecPJXTAIkj1Hf7p97apc8/COsi07u9skHJrd5iq09wys3qVzF+QGq
	 +v4ibm/QWEmHYiqBv/YOsZvnQ9F3RgvQWZl/e0ZhYElWL4nzbOPiXvKcyI+NWsIOGEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=eT4QWbsv;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B86AB60A2638
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 07:34:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B86AB60A2638
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=eT4QWbsv
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-94958650b09so62466585a.1
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 23:34:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1796801674; x=1797406474; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+A7qx2fCU5SWw5OkWup3gxSaoQ+3P0j+UL3vKjCF5xQ=;
        b=eT4QWbsvaax/RRgxCV2XCg0yKzgENmprT2vw2cJUzu4uUQNWixX2vaICfyK6lkdw00
         dsWvf0Mpvj6nBxk31D7HF/gzS1rGNhjCwyqfD2i0a2S0U+OBCv8FmI0uphmik5+KQ32f
         Fu9Sh7+LGyqvdArOkrpNmcf9yg2SP2xmRHPkA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796801674; x=1797406474;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+A7qx2fCU5SWw5OkWup3gxSaoQ+3P0j+UL3vKjCF5xQ=;
        b=nXr0YyrvXHGU7gdSpkQ1WMtkpRSEgE/vsaMPqwpGBQEotqU6wopwqg4MomJIgAFftM
         JGmG3h5+iXtIMkSb8PleCKV/tbcwRySyrJDoWqCzD477FpIT5S0q8wR25QyM1s/LJGtM
         ivrzfpicDsYqfNtohFECLCZVhqVG85mfoa2M8Hw3/7ydTmrx5zMhjLaw8dSEoLoLo+8X
         SlFPmDhW9Pw5eDLceB1LjS1k0ZxUIYcWOpntUKN19yMxXnj8JJM8o0I1zXI0jUB35S12
         FRgLXBvUyDTCKsTO0lc3Ev6mQOWiSMie5Rpt4jQ3FRPIVTK5/JPr3dDgF1DPERL2Q5P8
         FpuA==
X-Gm-Message-State: APuU4Z+lwjJGrz9P+eaHlByXCREPTtVGIFX0DECBSswCerUzc42iBmun
	Hw9FWrkJQANW7KIBhaBU7irHw/eEIHnP7sX/UMyRptyP5NTfkyZQbFRmXue0ngkzKHKPtR9ytqw
	AQIZB4A==
X-Gm-Gg: AZFdTZfYo5Dqmjh9sjpmZkpZ/9YWryn6X5clgDgqwjH2X8qk0KOV/WG2L/JpDLq4hLi
	uFpd3aXeOGZd3vLUWKKn2GP+dfAvimwwbAz9AF2yIG4e6IuJGYpzWg8Sul1HtN/jXnvDEkiprnH
	PwfyKSw0wKgTzHVko7XQleFZRlNNvcexsbRiBOgiT0qFekKp4T0inzFwj8l5O/lIhQskIoD4PVL
	n4C2QiBB8OgxtWEh4ShvbS0VIuADRXFaPrSqAhj8J9hAtpsT8PCw95B+d9bwR4gqF3Ha22NlNVs
	TPHPogsQTvJj4VUbBB5g1JbRQCbkgD1QLtkwr2B/Jr9NrtYtO9xAr2WzXXvr7tCwU5/PEafPPl5
	9BvMa9LqmpTIQyFNGWyECmUXg8pXTJ8NSveo8JdGP5kR+CeV7S7+veF7fidOsXuCNZUyDH5AuM2
	Gpiu3SzwWGIQI7t5ZYFA8fKqsejM5i906WHWHhganC40WFD9qi5Cm3QS2+2fV0mDFHUwmvcAQlA
	zzuUdYYOiYO1s4Z/At23WsgpsP7w43Ofs7JFAdU4Lyoi3y7JqMzvoncG7j6WlwuL1KiHzuaUOj2
	ajwGrlYat4ofVJwwZ1dIUXcxumvNhqWo/+1ClmHyE0qgvPtMbhFytxyo7pGR/16LoM7taM9vZlB
	oPycbfDB9q/vXwbj3B/ymb3RXwDKtTDuzUOD73BRHM6xUC/WDTnTUOw27P9cRuB1qYr7ztBJAEQ
	w=
X-Received: by 2002:a05:620a:280f:b0:949:2ac0:2a32 with SMTP id af79cd13be357-94ac2f2fc78mr327757085a.26.1796801674380;
        Tue, 08 Dec 2026 23:34:34 -0800 (PST)
Received: from tg.tail33bf8.ts.net ([174.94.28.232])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac44289c3sm116535585a.22.2026.12.08.23.34.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:34:33 -0800 (PST)
From: Jamal Hadi Salim <jhs@mojatatu.com>
To: netdev@vger.kernel.org
Cc: Jamal Hadi Salim <jhs@mojatatu.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Eli Cohen <elic@nvidia.com>,
	Jiri Pirko <jiri@resnulli.us>,
	Victor Nogueira <victor@mojatatu.com>,
	Qihang <q.h.hack.winter@gmail.com>,
	sashiko-bot@kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net] net/sched: cls_api: unwind a failed indirect bind
Date: Wed,  9 Dec 2026 02:33:36 -0500
Message-ID: <CORE-YCVG.v3.r0.20261207115554-1@mojatatu.com>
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

This is a followup of commit 1fac52da5942c ("net: flow_offload:
consolidate indirect flow_block infrastructure") as reported by Sashiko.

The issue:
When an indirect bind fails, tcf_block_bind()'s err_unroll frees the
callbacks that the indirect provider created. flow_indr_block_cb_alloc()
had linked each callback on flow_block_indr_list, but err_unroll leaves
that link in place, so the next flow_indr_dev_unregister() walks the list
and reads freed memory; the cleanup it then runs touches the same freed
node.

The failed bind also leaves the flow_indir_dev_info that
flow_indr_dev_setup_offload() recorded on flow_indir_dev_list. A later
indirect-provider registration replays it and splices into the freed
block's cb_list.

We observed the first on a KASAN kernel with an indirect provider:
"BUG: KASAN: slab-use-after-free in flow_indr_dev_unregister", allocated
from flow_indr_block_cb_alloc() and freed by tcf_block_bind()'s
err_unroll.

The Fix:
Initialise both callback lists when the callback is allocated. On the
failed bind, unlink the callback from flow_block_indr_list under
flow_indr_block_lock unless a concurrent flow_indr_dev_unregister() has
already claimed it; a claimed callback is left to that path, which owns
the free, and every claimed callback pins the block with a reference
until that path runs. The cleanup reads the handoff state under the
block's callback lock. A callback that was never played back, either
from a failed bind or from replaying an existing block when a provider
registers, is unlinked from the block before it is freed. Remove the
flow_indir_dev_info recorded for this bind, matched by the binding
device, so no later registration replays it into a freed block. A
callback records the bind's unlocked_driver_cb setting so the deferred
unbind keeps lockeddevcnt balanced.

Conditions to recreate the bug:
- a shared block offloaded by a device with ndo_setup_tc(), plus a
  classifier without ->reoffload on the same block;
- bind a device without ndo_setup_tc() to that block; the bind fails in
  tcf_block_bind() playback;
- CONFIG_KASAN=y, and a device that registers an indirect provider
  (hardware, or a software provider built for testing);
- removing the indirect provider then walks flow_block_indr_list and reads
  the freed callback; re-registering one replays the stale record.
- CAP_NET_ADMIN in the device's network namespace (unshare -Urn).

Fixes: 1fac52da5942c ("net: flow_offload: consolidate indirect flow_block infrastructure")
Fixes: 74fc4f828769c ("net: Fix offloading indirect devices dependency on qdisc order creation")
Reported-by: Qihang <q.h.hack.winter@gmail.com>
Link: https://lore.kernel.org/netdev/20261013162949.25622-1-q.h.hack.winter@gmail.com/
Link: https://lore.kernel.org/netdev/20261018112955.61470-1-q.h.hack.winter@gmail.com/
Reported-by: Sashiko (gemini) <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/patchset/20261018112955.61470-1-q.h.hack.winter%40gmail.com
Reported-by: Sashiko (nipa) <sashiko-bot@kernel.org>
Closes: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261018112955.61470-1-q.h.hack.winter%40gmail.com
Reviewed-by: Victor Nogueira <victor@mojatatu.com>
Cc: stable@vger.kernel.org
Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>
---
Note: this replaces the two earlier postings of this unwinding (Links above)
with the complete change, and folds in the stale-record cleanup from the
companion posting of the same failed-bind path. Both halves are one failed-bind
cleanup, so they ship as one patch; the diff is a full replacement, not a delta
on either earlier posting.

 include/net/flow_offload.h |  6 ++++
 net/core/flow_offload.c    | 63 ++++++++++++++++++++++++++++++++------
 net/sched/cls_api.c        | 49 +++++++++++++++++++++++------
 3 files changed, 98 insertions(+), 20 deletions(-)

diff --git a/include/net/flow_offload.h b/include/net/flow_offload.h
index 70a02ee14308..f08a31cb8c19 100644
--- a/include/net/flow_offload.h
+++ b/include/net/flow_offload.h
@@ -615,6 +615,9 @@ struct flow_block_indr {
 	void				*data;
 	void				*cb_priv;
 	void				(*cleanup)(struct flow_block_cb *block_cb);
+	bool				block_ref;
+	bool				unlocked;
+	bool				claimed;
 };
 
 struct flow_block_cb {
@@ -626,6 +629,7 @@ struct flow_block_cb {
 	void			(*release)(void *cb_priv);
 	struct flow_block_indr	indr;
 	unsigned int		refcnt;
+	bool			bound;
 };
 
 struct flow_block_cb *flow_block_cb_alloc(flow_setup_cb_t *cb,
@@ -640,6 +644,8 @@ struct flow_block_cb *flow_indr_block_cb_alloc(flow_setup_cb_t *cb,
 					       void *indr_cb_priv,
 					       void (*cleanup)(struct flow_block_cb *block_cb));
 void flow_block_cb_free(struct flow_block_cb *block_cb);
+bool flow_indr_block_cb_unlink(struct flow_block_cb *block_cb);
+int flow_indr_dev_remove(void *data, struct net_device *dev, struct Qdisc *sch);
 
 struct flow_block_cb *flow_block_cb_lookup(struct flow_block *block,
 					   flow_setup_cb_t *cb, void *cb_ident);
diff --git a/net/core/flow_offload.c b/net/core/flow_offload.c
index 5071d7fe6ce2..bc838453e22e 100644
--- a/net/core/flow_offload.c
+++ b/net/core/flow_offload.c
@@ -266,6 +266,9 @@ struct flow_block_cb *flow_block_cb_alloc(flow_setup_cb_t *cb,
 	if (!block_cb)
 		return ERR_PTR(-ENOMEM);
 
+	INIT_LIST_HEAD(&block_cb->driver_list);
+	INIT_LIST_HEAD(&block_cb->indr.list);
+
 	block_cb->cb = cb;
 	block_cb->cb_ident = cb_ident;
 	block_cb->cb_priv = cb_priv;
@@ -465,8 +468,10 @@ static void __flow_block_indr_cleanup(void (*release)(void *cb_priv),
 
 	list_for_each_entry_safe(this, next, &flow_block_indr_list, indr.list) {
 		if (this->release == release &&
-		    this->indr.cb_priv == cb_priv)
+		    this->indr.cb_priv == cb_priv) {
 			list_move(&this->indr.list, cleanup_list);
+			this->indr.claimed = true;
+		}
 	}
 }
 
@@ -523,6 +528,7 @@ static void flow_block_indr_init(struct flow_block_cb *flow_block,
 	flow_block->indr.dev = dev;
 	flow_block->indr.sch = sch;
 	flow_block->indr.cleanup = cleanup;
+	flow_block->indr.unlocked = bo->unlocked_driver_cb;
 }
 
 struct flow_block_cb *flow_indr_block_cb_alloc(flow_setup_cb_t *cb,
@@ -586,19 +592,56 @@ static int indir_dev_add(void *data, struct net_device *dev, struct Qdisc *sch,
 	return 0;
 }
 
-static int indir_dev_remove(void *data)
+static int indir_dev_remove(void *data, struct net_device *dev,
+			    struct Qdisc *sch)
 {
-	struct flow_indir_dev_info *info;
+	struct flow_indir_dev_info *cur;
 
-	info = find_indir_dev(data);
-	if (!info)
-		return -ENOENT;
+	/* A record is made once per block, by the first indirect binder; match
+	 * dev and sch too, or a later binder's failure removes it.
+	 */
+	list_for_each_entry(cur, &flow_indir_dev_list, list) {
+		if (cur->data != data || cur->dev != dev || cur->sch != sch)
+			continue;
+		list_del(&cur->list);
+		kfree(cur);
+		return 0;
+	}
 
-	list_del(&info->list);
+	return -ENOENT;
+}
 
-	kfree(info);
-	return 0;
+/* Drop the record of a failed indirect bind so a later provider
+ * registration cannot replay it.
+ */
+int flow_indr_dev_remove(void *data, struct net_device *dev, struct Qdisc *sch)
+{
+	int err;
+
+	mutex_lock(&flow_indr_block_lock);
+	err = indir_dev_remove(data, dev, sch);
+	mutex_unlock(&flow_indr_block_lock);
+
+	return err;
+}
+EXPORT_SYMBOL(flow_indr_dev_remove);
+
+/* True when the caller still owns the callback; false once a concurrent
+ * unregister has claimed it and owns the free.
+ */
+bool flow_indr_block_cb_unlink(struct flow_block_cb *block_cb)
+{
+	bool ours;
+
+	mutex_lock(&flow_indr_block_lock);
+	ours = !block_cb->indr.claimed;
+	if (ours)
+		list_del_init(&block_cb->indr.list);
+	mutex_unlock(&flow_indr_block_lock);
+
+	return ours;
 }
+EXPORT_SYMBOL(flow_indr_block_cb_unlink);
 
 int flow_indr_dev_setup_offload(struct net_device *dev,	struct Qdisc *sch,
 				enum tc_setup_type type, void *data,
@@ -614,7 +657,7 @@ int flow_indr_dev_setup_offload(struct net_device *dev,	struct Qdisc *sch,
 		if (bo->command == FLOW_BLOCK_BIND)
 			indir_dev_add(data, dev, sch, type, cleanup, bo);
 		else if (bo->command == FLOW_BLOCK_UNBIND)
-			indir_dev_remove(data);
+			indir_dev_remove(data, dev, sch);
 	}
 
 	list_for_each_entry(this, &flow_block_indr_dev_list, list) {
diff --git a/net/sched/cls_api.c b/net/sched/cls_api.c
index bd0d635fe3fe..205fcefa4a65 100644
--- a/net/sched/cls_api.c
+++ b/net/sched/cls_api.c
@@ -808,6 +808,7 @@ static void tcf_block_offload_init(struct flow_block_offload *bo,
 
 static void tcf_block_unbind(struct tcf_block *block,
 			     struct flow_block_offload *bo);
+static void tcf_block_refcnt_put(struct tcf_block *block, bool rtnl_held);
 
 static void tc_block_indr_cleanup(struct flow_block_cb *block_cb)
 {
@@ -816,17 +817,33 @@ static void tc_block_indr_cleanup(struct flow_block_cb *block_cb)
 	struct Qdisc *sch = block_cb->indr.sch;
 	struct netlink_ext_ack extack = {};
 	struct flow_block_offload bo = {};
+	bool put;
 
 	tcf_block_offload_init(&bo, dev, sch, FLOW_BLOCK_UNBIND,
 			       block_cb->indr.binder_type,
 			       &block->flow_block, tcf_block_shared(block),
 			       &extack);
+	bo.unlocked_driver_cb = block_cb->indr.unlocked;
+
+	/* bound and block_ref are written under cb_lock; read them there. */
 	rtnl_lock();
 	down_write(&block->cb_lock);
-	list_del(&block_cb->driver_list);
-	list_move(&block_cb->list, &bo.cb_list);
-	tcf_block_unbind(block, &bo);
+	put = block_cb->indr.block_ref;
+	if (!block_cb->bound) {
+		/* Never played back (failed bind, or replayed from an existing
+		 * block): no offload to unwind, but unlink it before freeing.
+		 */
+		list_del_init(&block_cb->driver_list);
+		list_del_init(&block_cb->list);
+		flow_block_cb_free(block_cb);
+	} else {
+		list_del_init(&block_cb->driver_list);
+		list_move(&block_cb->list, &bo.cb_list);
+		tcf_block_unbind(block, &bo);
+	}
 	up_write(&block->cb_lock);
+	if (put)
+		tcf_block_refcnt_put(block, true);
 	rtnl_unlock();
 }
 
@@ -897,8 +914,11 @@ static int tcf_block_offload_bind(struct tcf_block *block, struct Qdisc *q,
 	return 0;
 
 no_offload_dev_inc:
-	if (tcf_block_offload_in_use(block))
+	if (tcf_block_offload_in_use(block)) {
+		if (!dev->netdev_ops->ndo_setup_tc)
+			flow_indr_dev_remove(block, dev, q);
 		goto err_unlock;
+	}
 
 	err = 0;
 	block->nooffloaddevcnt++;
@@ -1642,7 +1662,7 @@ static int tcf_block_bind(struct tcf_block *block,
 			  struct flow_block_offload *bo)
 {
 	struct flow_block_cb *block_cb, *next;
-	int err, i = 0;
+	int err;
 
 	lockdep_assert_held(&block->cb_lock);
 
@@ -1653,10 +1673,10 @@ static int tcf_block_bind(struct tcf_block *block,
 						  bo->extack);
 		if (err)
 			goto err_unroll;
+		block_cb->bound = true;
+		block_cb->indr.unlocked = bo->unlocked_driver_cb;
 		if (!bo->unlocked_driver_cb)
 			block->lockeddevcnt++;
-
-		i++;
 	}
 	list_splice(&bo->cb_list, &block->flow_block.cb_list);
 
@@ -1664,9 +1684,18 @@ static int tcf_block_bind(struct tcf_block *block,
 
 err_unroll:
 	list_for_each_entry_safe(block_cb, next, &bo->cb_list, list) {
-		list_del(&block_cb->driver_list);
-		if (i-- > 0) {
-			list_del(&block_cb->list);
+		/* Unlink first: a freed node must not stay a list neighbour. */
+		list_del_init(&block_cb->list);
+		if (!flow_indr_block_cb_unlink(block_cb)) {
+			/* Claimed by a concurrent unregister, which owns the
+			 * free; pin the block until its cleanup runs.
+			 */
+			refcount_inc(&block->refcnt);
+			block_cb->indr.block_ref = true;
+			continue;
+		}
+		list_del_init(&block_cb->driver_list);
+		if (block_cb->bound) {
 			tcf_block_playback_offloads(block, block_cb->cb,
 						    block_cb->cb_priv, false,
 						    tcf_block_offload_in_use(block),
-- 
2.43.0

