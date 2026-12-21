Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797823029;
	b=LqiknfDcSeJpee7u09Q4qcJuTrq6FLb0FrA7LGeQitOYsII5TsX0PYWXDYh+YyPdPMdi
	 WHvX+JVV9iR6O415icI5bCR79s8e7G34KODdrvEZp9UQ5YgqKAmbhsbWYLDAcwGP3DVJj
	 wFr75e0Es0aZ9QrgFe6yD1W4d2IQeS+SLRjNmUCEZt9avmjbdxKNMBFsRDWwSFGkrnI3Q
	 70iaLEuM0fLYgpvTcYi8r7/L+iaIBDXjzYI2/fmvAK11drvjXoVg5FM/MDk/odzX9+/sI
	 +nJOgjNqoyCOzkmAJk1HRk2PdeDXx83PRjW9+Poa9sv2bolxJVlI4kPX48foG5IyWRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797823029;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=SvbJLilYqsgHS9L+zBGU6+F1KnKGeVAmi+48KA/j5nA=;
	b=p63b9geL0uz0E3ElQzwhhaAhKKBmQTPX9DamrK17IIRCTBI7XUjwMMB8Keo+vo8v+Dq2
	 VWnR8Pf9YfNahYlT6+ViLVbiHMo3Ko+Wqu3mRTvte0F2Jj6cndW5V/XtVVhhFCm740bsB
	 zjK654YF7rhZhd6Y+i9m0I2+ugeHIkfGFZYmVasNTqiNNje4n7o6v0HTzaA04y/VRecSj
	 E6CwD2BJiflWD6QMvs87PjT8NPSYRwoyUifAZLKuJs0kiiiqLjyzApO7vHJa4Qa/R56nW
	 SC/S0lZsUQQwasf4MSUKQOviQ/pQ/b+ocJcg5PJWJOrgj1k4Q1h/CPjmE3pysdvvV2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zK9TuAp7;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15F0B606A31A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 03:17:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15F0B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zK9TuAp7
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-ce1ded16011so2173107a12.1
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 19:17:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797823027; x=1798427827; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SvbJLilYqsgHS9L+zBGU6+F1KnKGeVAmi+48KA/j5nA=;
        b=zK9TuAp7kru368sBmuEBT3p6yiJp1nwSz2pSWbTT3b2BrsFirdJ0w4TySg3GY8J0Pk
         wkFEMik1OmUDs5A9kxSMf9NN8Tl7j3RxsuT/ExEQ1eDxZwxWXDVW+7pa0pD7SpbPKyFc
         83JFNpLHgubGykyoAdnG4UXZ0eZtmjDrKrOoTJcMX9HdSkPQwwln9bxh1RyjyrgJJrg9
         9AG8B4QI6QTFVgQzxfgjJ6xShwsfXGtckw8MP4O7/6IiknLcGz7jowQc0zG9+npX851h
         Aie5XljNB4pZwfVd1HhjKPOQEk52VqdHYGZrBPxj1YF2Fgqvlyyr6GRcvATOCfVHcOus
         vdGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797823027; x=1798427827;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SvbJLilYqsgHS9L+zBGU6+F1KnKGeVAmi+48KA/j5nA=;
        b=dhPuj0DtajEB9fkqGg86+VjhhZ3ykyc+ppl1UoIczm/8PTjoKW2IsmLYea0IWOPFeZ
         DEbG8fty68ouUZaLuGQxxQuW8e5DLM8d97MHccJ/rUYXCCKMeGnLW0EHxwzz3fO1tyXg
         gQrGSEJKvSJgjmq/lQqtG1OcVXqEsPfkegvqzcj8BN2G2Qb7HGdyfdwyhQLMI+Rtus5+
         V8O29u0ZyuQcdWjKGs59i/fTUNpDaEBXIJLF7G/Oea15P0gTEIuvqyxeMPLQarPs1s5v
         xBxTdRpVgzcDHsVWlTsw4KsCxj7CgTfi3Mf7fqB5XXUWx5fGlwbVSO470iiPv/FIvilZ
         Xy4Q==
X-Gm-Message-State: AB4q+uGP+t0cRfOJXHCw1wUWjWjYyeOLroYTx5dOTkPcC4WTdia8bZD9
	yyAx1jg+aOUI2fx9q8eSTGZJzDdY7APG3HJ/+FeJKqjPaze13GrGbd6i4K6rnA==
X-Gm-Gg: AZFdTZfwEF9S0DsO+Y+p1D3dfK6i259Ux8Pg1iH55YrCyHrdBGkTBVev8urb8g2kcot
	IH5ndqEpoghmYlNXOcTPnHygAotXe8fhPMQw9bt6hQYqmXESzrpOhAvjJgDEJECniLTExMhqw3K
	r9NfKibML3Gjw9QMD99vJJNzIMQDpbFp7lGX+7JgYTqMYvgZgB+aHxyNRnIzxh8/HkFvdj4rx1S
	v7SeBLWiefs+M5cotTm8TXjmcno0z3ytlyuYXTXnDvn3mfYY+Elk6CO78gn5m+alpRSPZGSvowv
	DxY5VXzCYOgU2CIetiTSWAqHzqIQrv08UjUJ51uPytnRxUrZIeAduSeQ4fj3E6+yoku1K5Y+o9n
	5/AOPszy5YHnq3p4Q/FvgJwGLjvYteDXwoSKLcLmgXPvY5lLXh5vTtrEc+Hs6xtE8s4Zv8sRo/P
	MfctiPoH1FPh2U19Dza9Zi5gC7lGwJB08UpWrr9srCheIvz05loptF8OgWB1MCRazUz/ggVd/Iq
	a7R2+DS5WM0SrQz/VwQ5voY0wYOghKr4/OZzFj/6lXxDCtXQR/eDCNOzTqyZktdZVeNqya5UP3I
	4swGvxgoeFlwG04/MWv/5GdRHGBeuY2Z2a0Onq+SmM9OnLfzKJx2c2o+/PJQwFct+hL8os09uQo
	pnnYElMoXXXn6JCss0dId14MXd+KmY6DJpRFRKA==
X-Received: by 2002:a17:90a:168f:b0:3b9:b940:b3b7 with SMTP id 98e67ed59e1d1-3b9b940b3e1mr3093952a91.8.1797823027148;
        Sun, 20 Dec 2026 19:17:07 -0800 (PST)
Received: from WR5220G5-Peking-BMC.labs.lenovo.com ([103.244.59.5])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9ae221f3esm9093179a91.0.2026.12.20.19.17.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 19:17:06 -0800 (PST)
From: Yuqi Xu <xuyuqiabc@gmail.com>
To: netdev@vger.kernel.org
Cc: Samuel Mendoza-Jonas <sam@mendozajonas.com>,
	Paul Fertser <fercerpav@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Gavin Shan <gwshan@linux.vnet.ibm.com>,
	Joel Stanley <joel@jms.id.au>,
	lvsr1@lenovo.com,
	Yuqi Xu <xuyq21@lenovo.com>,
	stable@vger.kernel.org
Subject: [PATCH net v4] net/ncsi: keep the request alive through transmit
Date: Mon, 21 Dec 2026 11:17:00 +0800
Message-ID: <20261221031700.1017931-1-xuyuqiabc@gmail.com>
X-Mailer: git-send-email 2.56.1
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

From: Yuqi Xu <xuyq21@lenovo.com>

A NULL pointer dereference in __dev_queue_xmit() was reported on a
shared NCSI port in the field. ncsi_xmit_cmd() arms the response timer
before passing nr->cmd to dev_queue_xmit(). If the timer expires first,
the timeout handler can clear nr->cmd. Taking a local skb reference
alone would still leave the transmit error path using a request slot
that may already have been recycled.

Keep a reference to the request across dev_queue_xmit(). While the
transmit result is unknown, ncsi_rcv_rsp() may stash one early response
in nr->rsp without processing it. On a negative return, release the
request and any stashed response synchronously and return the error to
the caller. On a nonnegative return, process a stashed response or take
a second reference and arm the response timer. The sender holds an RCU
read lock from before the transmit until a stashed response has been
processed, so deferred processing cannot outlive the network
synchronization performed at device removal. RX can claim the timer
reference only if timer_delete() succeeds. If the timer expires, the
timeout callback drops that reference.

Detach the skbs only on the last put. For event-driven requests with
a command skb, decrement pending_req_num and test for zero under
ndp->lock. Request allocation takes the same lock, so a new sender
cannot reuse the slot before both skbs are detached and concurrent
completions cannot lose an update.

Built net/ncsi/ with W=1 for x86-64 allyesconfig and allmodconfig.
A local QEMU/KVM harness ran with four vCPUs, four sender threads per
port, KASAN, lockdep and debug objects enabled. One port completed 32768
command/response round trips. A packet capture matched each of those
commands to its response. All 384 requests on the other port timed out
and were reclaimed. On each port, pending_req_num fell by the number of
completed requests. A local UML KUnit suite covered transmit failure,
processing an early response after transmit success, discarding it on
transmit failure, duplicate early responses, a response after the timer
was armed, and timeout. It also verified that transmit failure, early
response processing and timeout each took pending_req_num from one to
zero. The reported crash was not reproduced on hardware and no hardware
retest was run.

Fixes: 6389eaa7fa9c ("net/ncsi: NCSI command packet handler")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/r/20261216072303.2220069-1-xuyuqiabc@gmail.com/
Signed-off-by: Yuqi Xu <xuyq21@lenovo.com>
---
Changes in v4:
- Arm the response timer only after dev_queue_xmit() returns a
  nonnegative result, instead of before transmission.
- Stash one early response while the transmit result is unknown.
  Process it after a successful send or discard it on failure.
- Hold the RCU read lock across the transmit and any deferred response
  processing so it remains covered by the network synchronization at
  device removal.
- Always return a negative transmit error to the caller instead of
  returning 0 when another path has claimed the timer reference.
- Release the request synchronously on transmit failure so that
  pending_req_num accounting matches the original ncsi_free_request()
  behaviour.
- Extend local KUnit coverage to include duplicate early responses,
  response and timeout after timer arming, and completions that take
  pending_req_num to zero.

 net/ncsi/internal.h    |   9 ++-
 net/ncsi/ncsi-cmd.c    |  47 +++++++++++----
 net/ncsi/ncsi-manage.c |  57 +++++++-----------
 net/ncsi/ncsi-rsp.c    | 133 ++++++++++++++++++++++++++---------------
 4 files changed, 147 insertions(+), 99 deletions(-)

diff --git a/net/ncsi/internal.h b/net/ncsi/internal.h
index 2c9d1f22c16..f9159580010 100644
--- a/net/ncsi/internal.h
+++ b/net/ncsi/internal.h
@@ -6,6 +6,8 @@
 #ifndef __NCSI_INTERNAL_H__
 #define __NCSI_INTERNAL_H__
 
+#include <linux/refcount.h>
+
 enum {
 	NCSI_CAP_BASE		= 0,
 	NCSI_CAP_GENERIC	= 0,
@@ -257,15 +259,15 @@ struct ncsi_package {
 
 struct ncsi_request {
 	unsigned char        id;      /* Request ID - 0 to 255           */
-	bool                 used;    /* Request that has been assigned  */
+	refcount_t           refs;    /* Sender and pending completion   */
 	unsigned int         flags;   /* NCSI request property           */
 #define NCSI_REQ_FLAG_EVENT_DRIVEN	1
 #define NCSI_REQ_FLAG_NETLINK_DRIVEN	2
+	bool                 xmit;    /* Transmit is in progress         */
 	struct ncsi_dev_priv *ndp;    /* Associated NCSI device          */
 	struct sk_buff       *cmd;    /* Associated NCSI command packet  */
 	struct sk_buff       *rsp;    /* Associated NCSI response packet */
 	struct timer_list    timer;   /* Timer on waiting for response   */
-	bool                 enabled; /* Time has been enabled or not    */
 	u32                  snd_seq;     /* netlink sending sequence number */
 	u32                  snd_portid;  /* netlink portid of sender        */
 	struct nlmsghdr      nlhdr;       /* netlink message header          */
@@ -397,7 +399,7 @@ void ncsi_find_package_and_channel(struct ncsi_dev_priv *ndp,
 				   struct ncsi_channel **nc);
 struct ncsi_request *ncsi_alloc_request(struct ncsi_dev_priv *ndp,
 					unsigned int req_flags);
-void ncsi_free_request(struct ncsi_request *nr);
+void ncsi_put_request(struct ncsi_request *nr);
 struct ncsi_dev *ncsi_find_dev(struct net_device *dev);
 int ncsi_process_next_channel(struct ncsi_dev_priv *ndp);
 bool ncsi_channel_has_link(struct ncsi_channel *channel);
@@ -413,6 +415,7 @@ u32 ncsi_calculate_checksum(unsigned char *data, int len);
 int ncsi_xmit_cmd(struct ncsi_cmd_arg *nca);
 int ncsi_rcv_rsp(struct sk_buff *skb, struct net_device *dev,
 		 struct packet_type *pt, struct net_device *orig_dev);
+int ncsi_process_rsp(struct ncsi_request *nr);
 int ncsi_aen_handler(struct ncsi_dev_priv *ndp, struct sk_buff *skb);
 
 #endif /* __NCSI_INTERNAL_H__ */
diff --git a/net/ncsi/ncsi-cmd.c b/net/ncsi/ncsi-cmd.c
index b3ff37a181d..a2ecbaded1f 100644
--- a/net/ncsi/ncsi-cmd.c
+++ b/net/ncsi/ncsi-cmd.c
@@ -8,6 +8,7 @@
 #include <linux/init.h>
 #include <linux/etherdevice.h>
 #include <linux/netdevice.h>
+#include <linux/rcupdate.h>
 #include <linux/skbuff.h>
 
 #include <net/ncsi.h>
@@ -303,7 +304,7 @@ static struct ncsi_request *ncsi_alloc_command(struct ncsi_cmd_arg *nca)
 	/* Allocate skb */
 	skb = alloc_skb(len, GFP_ATOMIC);
 	if (!skb) {
-		ncsi_free_request(nr);
+		ncsi_put_request(nr);
 		return NULL;
 	}
 
@@ -320,7 +321,10 @@ static struct ncsi_request *ncsi_alloc_command(struct ncsi_cmd_arg *nca)
 int ncsi_xmit_cmd(struct ncsi_cmd_arg *nca)
 {
 	struct ncsi_cmd_handler *nch = NULL;
+	struct ncsi_dev_priv *ndp = nca->ndp;
 	struct ncsi_request *nr;
+	unsigned long flags;
+	struct sk_buff *skb;
 	unsigned char type;
 	struct ethhdr *eh;
 	int i, ret;
@@ -371,7 +375,7 @@ int ncsi_xmit_cmd(struct ncsi_cmd_arg *nca)
 	nca->id = nr->id;
 	ret = nch->handler(nr->cmd, nca);
 	if (ret) {
-		ncsi_free_request(nr);
+		ncsi_put_request(nr);
 		return ret;
 	}
 
@@ -389,20 +393,41 @@ int ncsi_xmit_cmd(struct ncsi_cmd_arg *nca)
 	else
 		eth_broadcast_addr(eh->h_source);
 
-	/* Start the timer for the request that might not have
-	 * corresponding response. Given NCSI is an internal
-	 * connection a 1 second delay should be sufficient.
+	/* Hold the RCU read lock from before the transmit until any
+	 * deferred response processing is done. RX can stash one early
+	 * response in nr->rsp while the transmit result is not known
+	 * yet, and the lock keeps that handoff inside one read-side
+	 * critical section, so the network synchronization performed
+	 * at device removal still covers the processing. Arm the
+	 * response timer only after the packet has been queued.
 	 */
-	nr->enabled = true;
-	mod_timer(&nr->timer, jiffies + 1 * HZ);
+	rcu_read_lock();
+	skb = skb_get(nr->cmd);
+	spin_lock_irqsave(&ndp->lock, flags);
+	nr->xmit = true;
+	spin_unlock_irqrestore(&ndp->lock, flags);
 
-	/* Send NCSI packet */
-	skb_get(nr->cmd);
-	ret = dev_queue_xmit(nr->cmd);
+	ret = dev_queue_xmit(skb);
+
+	spin_lock_irqsave(&ndp->lock, flags);
+	nr->xmit = false;
 	if (ret < 0) {
-		ncsi_free_request(nr);
+		spin_unlock_irqrestore(&ndp->lock, flags);
+		rcu_read_unlock();
+		ncsi_put_request(nr);
 		return ret;
 	}
+	if (nr->rsp) {
+		spin_unlock_irqrestore(&ndp->lock, flags);
+		ncsi_process_rsp(nr);
+		rcu_read_unlock();
+		return 0;
+	}
+	refcount_inc(&nr->refs);
+	mod_timer(&nr->timer, jiffies + HZ);
+	spin_unlock_irqrestore(&ndp->lock, flags);
+	rcu_read_unlock();
 
+	ncsi_put_request(nr);
 	return 0;
 }
diff --git a/net/ncsi/ncsi-manage.c b/net/ncsi/ncsi-manage.c
index c5cf2ca0385..5846cd52b54 100644
--- a/net/ncsi/ncsi-manage.c
+++ b/net/ncsi/ncsi-manage.c
@@ -360,24 +360,26 @@ struct ncsi_request *ncsi_alloc_request(struct ncsi_dev_priv *ndp,
 	/* Check if there is one available request until the ceiling */
 	spin_lock_irqsave(&ndp->lock, flags);
 	for (i = ndp->request_id; i < limit; i++) {
-		if (ndp->requests[i].used)
+		if (refcount_read(&ndp->requests[i].refs))
 			continue;
 
 		nr = &ndp->requests[i];
-		nr->used = true;
+		refcount_set(&nr->refs, 1);
 		nr->flags = req_flags;
+		nr->xmit = false;
 		ndp->request_id = i + 1;
 		goto found;
 	}
 
 	/* Fail back to check from the starting cursor */
 	for (i = NCSI_REQ_START_IDX; i < ndp->request_id; i++) {
-		if (ndp->requests[i].used)
+		if (refcount_read(&ndp->requests[i].refs))
 			continue;
 
 		nr = &ndp->requests[i];
-		nr->used = true;
+		refcount_set(&nr->refs, 1);
 		nr->flags = req_flags;
+		nr->xmit = false;
 		ndp->request_id = i + 1;
 		goto found;
 	}
@@ -387,28 +389,28 @@ struct ncsi_request *ncsi_alloc_request(struct ncsi_dev_priv *ndp,
 	return nr;
 }
 
-void ncsi_free_request(struct ncsi_request *nr)
+void ncsi_put_request(struct ncsi_request *nr)
 {
 	struct ncsi_dev_priv *ndp = nr->ndp;
 	struct sk_buff *cmd, *rsp;
 	unsigned long flags;
-	bool driven;
+	bool driven, wake = false;
 
-	if (nr->enabled) {
-		nr->enabled = false;
-		timer_delete_sync(&nr->timer);
-	}
+	/* Keep the slot unavailable until the last user detaches both skbs. */
+	if (!refcount_dec_and_lock_irqsave(&nr->refs, &ndp->lock, &flags))
+		return;
 
-	spin_lock_irqsave(&ndp->lock, flags);
 	cmd = nr->cmd;
 	rsp = nr->rsp;
 	nr->cmd = NULL;
 	nr->rsp = NULL;
-	nr->used = false;
+	nr->xmit = false;
 	driven = !!(nr->flags & NCSI_REQ_FLAG_EVENT_DRIVEN);
+	if (driven && cmd && !--ndp->pending_req_num)
+		wake = true;
 	spin_unlock_irqrestore(&ndp->lock, flags);
 
-	if (driven && cmd && --ndp->pending_req_num == 0)
+	if (wake)
 		schedule_work(&ndp->work);
 
 	/* Release command and response */
@@ -435,33 +437,16 @@ static void ncsi_request_timeout(struct timer_list *t)
 	struct ncsi_cmd_pkt *cmd;
 	struct ncsi_package *np;
 	struct ncsi_channel *nc;
-	unsigned long flags;
-
-	/* If the request already had associated response,
-	 * let the response handler to release it.
-	 */
-	spin_lock_irqsave(&ndp->lock, flags);
-	nr->enabled = false;
-	if (nr->rsp || !nr->cmd) {
-		spin_unlock_irqrestore(&ndp->lock, flags);
-		return;
-	}
-	spin_unlock_irqrestore(&ndp->lock, flags);
 
+	/* The timer expired, so neither RX nor TX cancelled it. */
 	if (nr->flags == NCSI_REQ_FLAG_NETLINK_DRIVEN) {
-		if (nr->cmd) {
-			/* Find the package */
-			cmd = (struct ncsi_cmd_pkt *)
-			      skb_network_header(nr->cmd);
-			ncsi_find_package_and_channel(ndp,
-						      cmd->cmd.common.channel,
-						      &np, &nc);
-			ncsi_send_netlink_timeout(nr, np, nc);
-		}
+		cmd = (struct ncsi_cmd_pkt *)skb_network_header(nr->cmd);
+		ncsi_find_package_and_channel(ndp, cmd->cmd.common.channel,
+					      &np, &nc);
+		ncsi_send_netlink_timeout(nr, np, nc);
 	}
 
-	/* Release the request */
-	ncsi_free_request(nr);
+	ncsi_put_request(nr);
 }
 
 static void ncsi_suspend_channel(struct ncsi_dev_priv *ndp)
diff --git a/net/ncsi/ncsi-rsp.c b/net/ncsi/ncsi-rsp.c
index 84cc8ac0ca2..77e20e27c4b 100644
--- a/net/ncsi/ncsi-rsp.c
+++ b/net/ncsi/ncsi-rsp.c
@@ -1165,67 +1165,38 @@ static struct ncsi_rsp_handler {
 	{ NCSI_PKT_RSP_GMCMA,  -1, ncsi_rsp_handler_gmcma   },
 };
 
-int ncsi_rcv_rsp(struct sk_buff *skb, struct net_device *dev,
-		 struct packet_type *pt, struct net_device *orig_dev)
+static struct ncsi_rsp_handler *ncsi_find_rsp_handler(unsigned char type)
 {
-	struct ncsi_rsp_handler *nrh = NULL;
-	struct ncsi_dev *nd;
-	struct ncsi_dev_priv *ndp;
-	struct ncsi_request *nr;
-	struct ncsi_pkt_hdr *hdr;
-	unsigned long flags;
-	int payload, i, ret;
+	int i;
 
-	/* Find the NCSI device */
-	nd = ncsi_find_dev(orig_dev);
-	ndp = nd ? TO_NCSI_DEV_PRIV(nd) : NULL;
-	if (!ndp) {
-		ret = -ENODEV;
-		goto err_free_skb;
+	for (i = 0; i < ARRAY_SIZE(ncsi_rsp_handlers); i++) {
+		if (ncsi_rsp_handlers[i].type != type)
+			continue;
+		return ncsi_rsp_handlers[i].handler ?
+		       &ncsi_rsp_handlers[i] : NULL;
 	}
 
-	/* Check if it is AEN packet */
-	hdr = (struct ncsi_pkt_hdr *)skb_network_header(skb);
-	if (hdr->type == NCSI_PKT_AEN)
-		return ncsi_aen_handler(ndp, skb);
-
-	/* Find the handler */
-	for (i = 0; i < ARRAY_SIZE(ncsi_rsp_handlers); i++) {
-		if (ncsi_rsp_handlers[i].type == hdr->type) {
-			if (ncsi_rsp_handlers[i].handler)
-				nrh = &ncsi_rsp_handlers[i];
-			else
-				nrh = NULL;
+	return NULL;
+}
 
-			break;
-		}
-	}
+int ncsi_process_rsp(struct ncsi_request *nr)
+{
+	struct ncsi_dev_priv *ndp = nr->ndp;
+	struct ncsi_rsp_handler *nrh;
+	struct ncsi_pkt_hdr *hdr;
+	int payload, ret;
 
+	hdr = (struct ncsi_pkt_hdr *)skb_network_header(nr->rsp);
+	nrh = ncsi_find_rsp_handler(hdr->type);
 	if (!nrh) {
-		netdev_err(nd->dev, "Received unrecognized packet (0x%x)\n",
+		netdev_err(ndp->ndev.dev,
+			   "Received unrecognized packet (0x%x)\n",
 			   hdr->type);
 		ret = -ENOENT;
-		goto err_free_skb;
-	}
-
-	/* Associate with the request */
-	spin_lock_irqsave(&ndp->lock, flags);
-	nr = &ndp->requests[hdr->id];
-	if (!nr->used) {
-		spin_unlock_irqrestore(&ndp->lock, flags);
-		ret = -ENODEV;
-		goto err_free_skb;
-	}
-
-	nr->rsp = skb;
-	if (!nr->enabled) {
-		spin_unlock_irqrestore(&ndp->lock, flags);
-		ret = -ENOENT;
 		goto out;
 	}
 
 	/* Validate the packet */
-	spin_unlock_irqrestore(&ndp->lock, flags);
 	payload = nrh->payload;
 	if (payload < 0)
 		payload = ntohs(hdr->length);
@@ -1266,8 +1237,72 @@ int ncsi_rcv_rsp(struct sk_buff *skb, struct net_device *dev,
 	}
 
 out:
-	ncsi_free_request(nr);
+	ncsi_put_request(nr);
 	return ret;
+}
+
+int ncsi_rcv_rsp(struct sk_buff *skb, struct net_device *dev,
+		 struct packet_type *pt, struct net_device *orig_dev)
+{
+	struct ncsi_dev *nd;
+	struct ncsi_dev_priv *ndp;
+	struct ncsi_request *nr;
+	struct ncsi_pkt_hdr *hdr;
+	unsigned long flags;
+	int ret;
+
+	/* Find the NCSI device */
+	nd = ncsi_find_dev(orig_dev);
+	ndp = nd ? TO_NCSI_DEV_PRIV(nd) : NULL;
+	if (!ndp) {
+		ret = -ENODEV;
+		goto err_free_skb;
+	}
+
+	/* Check if it is AEN packet */
+	hdr = (struct ncsi_pkt_hdr *)skb_network_header(skb);
+	if (hdr->type == NCSI_PKT_AEN)
+		return ncsi_aen_handler(ndp, skb);
+
+	if (!ncsi_find_rsp_handler(hdr->type)) {
+		netdev_err(nd->dev, "Received unrecognized packet (0x%x)\n",
+			   hdr->type);
+		ret = -ENOENT;
+		goto err_free_skb;
+	}
+
+	/* Associate with the request */
+	spin_lock_irqsave(&ndp->lock, flags);
+	nr = &ndp->requests[hdr->id];
+	if (!refcount_read(&nr->refs)) {
+		spin_unlock_irqrestore(&ndp->lock, flags);
+		ret = -ENODEV;
+		goto err_free_skb;
+	}
+
+	/* While the transmit result is unknown, keep one early
+	 * response for the sender to process after a successful send.
+	 */
+	if (nr->xmit) {
+		if (nr->rsp) {
+			spin_unlock_irqrestore(&ndp->lock, flags);
+			ret = -ENOENT;
+			goto err_free_skb;
+		}
+		nr->rsp = skb;
+		spin_unlock_irqrestore(&ndp->lock, flags);
+		return 0;
+	}
+
+	/* Only the caller that stops the timer owns its reference. */
+	if (!timer_delete(&nr->timer)) {
+		spin_unlock_irqrestore(&ndp->lock, flags);
+		ret = -ENOENT;
+		goto err_free_skb;
+	}
+	nr->rsp = skb;
+	spin_unlock_irqrestore(&ndp->lock, flags);
+	return ncsi_process_rsp(nr);
 
 err_free_skb:
 	kfree_skb(skb);
-- 
2.56.1

