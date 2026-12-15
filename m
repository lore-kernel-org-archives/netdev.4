Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=171.64.64.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797371243;
	b=0QqSFQxdN3zcEFOlwgIZyKnjMKGw7XKu0WyC2hrTcfWy79pAU3FPSznPTo7PidZmsq+B
	 dHUSVakDhR7NtQ9921oZn67QIsQfuV1d2ATOQFWFpWXECMEpNsciLFBZEOaxCThZaKw0l
	 /HEPOzmHksJqifqO6gU5tCoSmMtT50zvSXr+t6AfjPtZT5CxTfbgg0fx53GTBwNVhHCcs
	 uCvtp0Su7YgCBA6sylK0LHe+/DEQVHd9vwvrTMzDuDx4LeS9MAKDzF/La5h4NE0k4ZlNh
	 bXP0B6WIcD7TvUATe06lIc2w/6THtrZO+5Oc+lV8/+mcvFmem2ACxzEa+/W0zix8rSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797371243;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Score:X-Spam-Checker-Version:
	 X-Scan-Signature;
	bh=VAHxCKER7DCTWmF7XfXqA5TmXXvx9/83LtWQQtN/Vi4=;
	b=LTjwp83LjqZNf9+t/w2W12cXRIv5M0ABejaxZLenCWSGeA++rsdkDao7jHM3BWi+5/BD
	 YHhq0p8K3+4HdDtfWlk9Hrh3iv/gjHHJxb8mgle4hQrEVWCsZ48TGhsbwtG/eTL7ktt+5
	 ew2M1HQPqWsxZtiPCSk7PnQqCTkqSRpe1HxtKIrq07X/GjSOXgiWbMcKfaSb/o7hU+09b
	 2VG57dBtS1BfOCEhR4AvUlZvqRNkavc0kyewAGBB33ZNCNd6MXBEDoyjIsb00gM4aAIv0
	 xsHlkUEMiYG7aZPTOXvSvzCZgxo0FR64VJFb87eAV8CJuLrBoVPPBqnJHGaEGMpfgUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cs.stanford.edu;
	spf=pass smtp.mailfrom=cs.stanford.edu;
	dkim=pass header.d=cs.stanford.edu header.i=@cs.stanford.edu header.a=rsa-sha256 header.s=cs2308 header.b=HRF9d4Lr;
	arc=none smtp.remote-ip=171.64.64.25
Received: from smtp1.cs.Stanford.EDU (smtp1.cs.stanford.edu [171.64.64.25])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DA7C606A33D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 21:47:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DA7C606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cs.stanford.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cs.stanford.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cs.stanford.edu header.i=@cs.stanford.edu header.a=rsa-sha256 header.s=cs2308 header.b=HRF9d4Lr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=cs.stanford.edu; s=cs2308; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=VAHxCKER7DCTWmF7XfXqA5TmXXvx9/83LtWQQtN/Vi4=; t=1797371241; x=1798235241; 
	b=HRF9d4Lrlj/IvQdG2+yJGs3hZ0BPytiK/uKSiZ+lb7oghih1Tedw67JBN3nVkxrNZ7x3G/KKOqJ
	wJxvQLdBVESmyynQHwizO6n05tdmWREiv1rUa5+jhJu+MwyiSaTwlXoKp2gZfKh79gei6faIp2HCt
	8HAhJdqhMKkgkoHLBnHJ9VVJqb6PUw3U7I5eQ+6IuAzusTbycsWy32LZZNxpT0xND0Mbl6ioiRdu6
	FWOqjJSpyfsQLz1byBb2aj76UMzJlDlWBrL55/cLNj3XOAoKP9mTh7jkL0nAo3gqJ+KXX2fsWRypH
	cd6seoabG2RKj1P3d0K8LgegXfoCF3DKHJ/g==;
Received: from gnat-2.stanford.edu ([171.64.77.62]:60462 helo=cs.stanford.edu)
	by smtp1.cs.Stanford.EDU with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.94.2)
	(envelope-from <ouster@cs.stanford.edu>)
	id 1xdaMg-0001NT-B9; Tue, 15 Dec 2026 13:47:21 -0800
From: John Ousterhout <ouster@cs.stanford.edu>
To: netdev@vger.kernel.org
Cc: pabeni@redhat.com,
	edumazet@google.com,
	horms@kernel.org,
	kuba@kernel.org,
	skhan@linuxfoundation.org,
	bagasdotme@gmail.com,
	linux-doc@vger.kernel.org,
	corbet@lwn.net,
	John Ousterhout <ouster@cs.stanford.edu>
Subject: [PATCH net-next v21 07/15] net: homa: create homa_sock.h and homa_sock.c
Date: Tue, 15 Dec 2026 13:46:27 -0800
Message-ID: <20261215214635.67984-8-ouster@cs.stanford.edu>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215214635.67984-1-ouster@cs.stanford.edu>
References: <20261215214635.67984-1-ouster@cs.stanford.edu>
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
X-Spam-Score: -96.8
X-Scan-Signature: 567d0ed34f7800105fba1318603f19ba

These files provide functions for managing the state that Homa keeps
for each open Homa socket.

Signed-off-by: John Ousterhout <ouster@cs.stanford.edu>

---
Changes for v21:
* Divide hsk->lock into two locks: one for general state and one for queuing
  ready RPCs (reduces lock contention significantly).
* Add sock.sk_destruct handler, use it to free receive buffer pool.
* Use sock.sk_write_space field in the expected way; this fixes a bug that
  could result in lost wakeups.
* Add homa_sock_kzalloc helper for memory accounting.
* Introduce homa_sock_set_msg for (safely) setting the Homa-specific
  error mesages storedd in sockets.
* Fix infinite loop potential possibilty when choosing default port.
* Shut down sockets in homa_destroy if this hasn't already been done.

Changes for v20:
* Separate routing information (flows and dst_entry's) from the homa_peer
  struct: there can be multiple routes to a single peer.
* Refactor outbound message management:
  * Outbound message data is now buffered in kernel pages that are
    independent of skbs; skbs are then created "just in time" that
    share access to those pages.
  * This eliminates the need for Homa to retain references to skb's
    after they have been passed to ip*xmit.
* Fix issues related to RCU:
  * Redesign socktab scanning mechanism.
  * Safe traversal of active_rpcs in homa_sock_shutdown.
* Fix race that could lose wmem wakeups. Also add code to homa_sock_shutdown
  to wakt up threads waiting for tx memory.
* Introduce homa_sock_link objects: fixes problems that could occur
  because of port number changes in homa_sock_bind.
* Fix races related to socket lifetimes (e.g., wasn't using reference counts
  properly).

Changes for v19:
* Use a flag bit in homa_sock instead of SOCK_NOSPACE in struct socket
  (this is needed because hsk->sock.sk_socket can become NULL at
  inconvenient times).
* Fix bug with initialization order in homa_sock_init.

Changes for v16:
* Add error_msg field to struct homa_sock (for HOMAIOCINFO)
* Acquire RCU read lock in homa_sock_wakeup_wmem for safety
* Refactor homa_sock_init to reduce time in atomic context

Changes for v11:
* Clean up sparse annotations

Changes for v10:
* Revise sparse annotations to eliminate __context__ definition
* Replace __u16 with u16, __u8 with u8, etc.
* Use the destroy function from struct proto properly (fixes races in
  socket cleanup)

Changes for v9:
* Add support for homa_net objects; there is now a single socket table shared
  across all network namespaces
* Set SOCK_RCU_FREE in homa_sock_init, not homa_sock_shutdown
* Various name improvements (e.g. use "alloc" instead of "new" for functions
  that allocate memory)

Changes for v8:
* Update for new homa_pool APIs

Changes for v7:
* Refactor homa_sock_start_scan etc. (take a reference on the socket, so
  homa_socktab::active_scans and struct homa_socktab_links are no longer
  needed; encapsulate RCU usage entirely in homa_sock.c).
* Add functions for tx memory accounting
* Refactor waiting mechanism for incoming messages
* Add hsk->is_server, setsockopt SO_HOMA_SERVER
* Remove "lock_slow" functions, which don't add functionality in this
  patch series
* Remove locker argument from locking functions
* Use u64 and __u64 properly
* Take a reference to the socket in homa_sock_find
---
 net/homa/homa_sock.c | 628 +++++++++++++++++++++++++++++++++++++++++++
 net/homa/homa_sock.h | 564 ++++++++++++++++++++++++++++++++++++++
 2 files changed, 1192 insertions(+)
 create mode 100644 net/homa/homa_sock.c
 create mode 100644 net/homa/homa_sock.h

diff --git a/net/homa/homa_sock.c b/net/homa/homa_sock.c
new file mode 100644
index 00000000000..5eb2410f511
--- /dev/null
+++ b/net/homa/homa_sock.c
@@ -0,0 +1,628 @@
+// SPDX-License-Identifier: BSD-2-Clause OR GPL-2.0+
+
+/* This file manages homa_sock and homa_socktab objects. */
+
+#include "homa_impl.h"
+#include "homa_interest.h"
+#include "homa_peer.h"
+#include "homa_pool.h"
+
+/**
+ * homa_socktab_init() - Constructor for homa_socktabs.
+ * @socktab:  The object to initialize; previous contents are discarded.
+ */
+void homa_socktab_init(struct homa_socktab *socktab)
+{
+	int i;
+
+	spin_lock_init(&socktab->write_lock);
+	socktab->next_sequence = 1;
+	for (i = 0; i < HOMA_SOCKTAB_BUCKETS; i++)
+		INIT_HLIST_HEAD(&socktab->buckets[i]);
+}
+
+/**
+ * homa_socktab_destroy() - Destructor for homa_socktabs: deletes all
+ * existing sockets.
+ * @socktab:  The object to destroy.
+ * @hnet:     If non-NULL, only sockets for this namespace are deleted.
+ */
+void homa_socktab_destroy(struct homa_socktab *socktab, struct homa_net *hnet)
+{
+	struct homa_socktab_scan scan;
+	struct homa_sock *hsk;
+
+	for (hsk = homa_socktab_start_scan(socktab, &scan); hsk;
+			hsk = homa_socktab_next(&scan)) {
+		if (hnet && hnet != hsk->hnet)
+			continue;
+
+		/* In actual use there should be no sockets left when this
+		 * function is invoked, so the code below will never be
+		 * invoked. However, it is useful during unit tests.
+		 */
+		homa_sock_shutdown(hsk);
+		homa_sock_destroy(&hsk->sock);
+	}
+	homa_socktab_end_scan(&scan);
+}
+
+/**
+ * homa_socktab_start_scan() - Begin an iteration over all of the sockets
+ * in a socktab.
+ * @socktab:   Socktab to scan.
+ * @scan:      Will hold the current state of the scan; any existing
+ *             contents are discarded. The caller must eventually pass this
+ *             to homa_socktab_end_scan.
+ *
+ * Return:     The first socket in the table, or NULL if the table is
+ *             empty. If non-NULL, a reference is held on the socket to
+ *             prevent its deletion.
+ *
+ * Each call to homa_socktab_next will return the next socket in the table.
+ * All sockets that are present in the table at the time this function is
+ * invoked will eventually be returned, as long as they are not removed
+ * from the table. It is safe to remove sockets from the table while the
+ * scan is in progress. If a socket is removed from the table during the scan,
+ * it may or may not be returned by homa_socktab_next. New entries added
+ * during the scan may or may not be returned.
+ */
+struct homa_sock *homa_socktab_start_scan(struct homa_socktab *socktab,
+					  struct homa_socktab_scan *scan)
+{
+	scan->socktab = socktab;
+	scan->hsk = NULL;
+	scan->current_bucket = 0;
+	scan->avail = 0;
+	scan->sequence = U64_MAX;
+
+	return homa_socktab_next(scan);
+}
+
+/**
+ * homa_socktab_fill_scan() - Refill the @socks array for a homa_socktab_scan.
+ * On return, if its @avail member is zero it means all of the sockets in
+ * the socktab have been scanned.
+ * @scan:      State of the scan. Normally the @avail member will be zero,
+ *             but this is not necessary.
+ */
+void homa_socktab_fill_scan(struct homa_socktab_scan *scan)
+{
+	struct homa_sock_link *slink;
+	struct hlist_head *bucket;
+	struct hlist_node *next;
+
+	rcu_read_lock();
+	bucket = &scan->socktab->buckets[scan->current_bucket];
+	next = rcu_dereference(hlist_first_rcu(bucket));
+	while (scan->avail < HOMA_MAX_SCANNED_SOCKS) {
+		if (!next) {
+			if (scan->current_bucket >= HOMA_SOCKTAB_BUCKETS - 1)
+				break;
+			scan->current_bucket++;
+			scan->sequence = U64_MAX;
+			bucket = &scan->socktab->buckets[scan->current_bucket];
+			next = rcu_dereference(hlist_first_rcu(bucket));
+			continue;
+		}
+		slink = hlist_entry(next, struct homa_sock_link, links);
+		next = rcu_dereference(hlist_next_rcu(next));
+		if (slink->sequence < scan->sequence) {
+			scan->sequence = slink->sequence;
+			scan->socks[scan->avail] = slink->hsk;
+			if (refcount_inc_not_zero(&slink->hsk->sock.sk_refcnt))
+				scan->avail++;
+		}
+	}
+	rcu_read_unlock();
+}
+
+/**
+ * homa_socktab_next() - Return the next socket in an iteration over a socktab.
+ * @scan:      State of the scan.
+ *
+ * Return:     The next socket in the table, or NULL if the iteration has
+ *             returned all of the sockets in the table.  If non-NULL, a
+ *             reference is held on the socket to prevent its deletion (this
+ *             module will release the reference in the next call to
+ *             homa_socktab_next or homa_socktab_end). Sockets are not returned
+ *             in any particular order. It's possible that the returned socket
+ *             has been shutdown.
+ */
+struct homa_sock *homa_socktab_next(struct homa_socktab_scan *scan)
+{
+	if (scan->hsk) {
+		sock_put(&scan->hsk->sock);
+		scan->hsk = NULL;
+	}
+
+	if (scan->avail == 0) {
+		homa_socktab_fill_scan(scan);
+		if (scan->avail == 0)
+			return NULL;
+	}
+
+	scan->hsk = scan->socks[scan->avail - 1];
+	scan->avail--;
+	return scan->hsk;
+}
+
+/**
+ * homa_socktab_end_scan() - Must be invoked on completion of each scan
+ * to clean up state associated with the scan.
+ * @scan:      State of the scan.
+ */
+void homa_socktab_end_scan(struct homa_socktab_scan *scan)
+{
+	if (scan->hsk) {
+		sock_put(&scan->hsk->sock);
+		scan->hsk = NULL;
+	}
+	while (scan->avail > 0) {
+		sock_put(&scan->socks[scan->avail - 1]->sock);
+		scan->avail--;
+	}
+}
+
+/**
+ * homa_sock_init() - Constructor for homa_sock objects. This function
+ * handles Homa-specific initialization.
+ * @hsk:    Object to initialize. The Homa-specific parts must have been
+ *          initialized to zeroes by the caller.
+ *
+ * Return:  0 for success, otherwise a negative errno.
+ */
+int homa_sock_init(struct homa_sock *hsk)
+{
+	struct homa_pool *buffer_pool;
+	struct homa_socktab *socktab;
+	struct homa_sock *other;
+	struct homa_net *hnet;
+	struct homa *homa;
+	int abort_count;
+	int result = 0;
+	u16 port;
+	int i;
+
+	hnet = (struct homa_net *)net_generic(sock_net(&hsk->sock),
+					      homa_net_id);
+	homa = hnet->homa;
+	socktab = homa->socktab;
+
+	/* Do things requiring memory allocation before locking the socket,
+	 * so that GFP_ATOMIC is not needed.
+	 */
+	buffer_pool = homa_pool_alloc(hsk);
+	if (IS_ERR(buffer_pool))
+		return PTR_ERR(buffer_pool);
+
+	/* Initialize the fields private to Homa. We can initialize
+	 * everything except the port and hash table links without acquiring
+	 * the socket table lock.
+	 */
+	hsk->homa = homa;
+	hsk->hnet = hnet;
+	hsk->buffer_pool = buffer_pool;
+
+	hsk->is_server = false;
+	hsk->shutdown = false;
+	hsk->ip_header_length = (hsk->inet.sk.sk_family == AF_INET) ?
+				sizeof(struct iphdr) : sizeof(struct ipv6hdr);
+	homa_sock_set_msg(hsk, "no error");
+	spin_lock_init(&hsk->main_lock);
+	atomic_set(&hsk->protect_count, 0);
+	INIT_LIST_HEAD(&hsk->active_rpcs);
+	INIT_LIST_HEAD(&hsk->dead_rpcs);
+	spin_lock_init(&hsk->recv_lock);
+	INIT_LIST_HEAD(&hsk->ready_rpcs);
+	INIT_LIST_HEAD(&hsk->interests);
+	for (i = 0; i < HOMA_CLIENT_RPC_BUCKETS; i++) {
+		struct homa_rpc_bucket *bucket = &hsk->client_rpc_buckets[i];
+
+		spin_lock_init(&bucket->lock);
+		bucket->id = i;
+		INIT_HLIST_HEAD(&bucket->rpcs);
+	}
+	for (i = 0; i < HOMA_SERVER_RPC_BUCKETS; i++) {
+		struct homa_rpc_bucket *bucket = &hsk->server_rpc_buckets[i];
+
+		spin_lock_init(&bucket->lock);
+		bucket->id = i + 1000000;
+		INIT_HLIST_HEAD(&bucket->rpcs);
+	}
+
+	/* Initialize fields outside the Homa part. */
+	hsk->sock.sk_sndbuf = homa->wmem_max;
+	sock_set_flag(&hsk->inet.sk, SOCK_RCU_FREE);
+	hsk->sock.sk_write_space = homa_sock_write_space;
+
+	/* This is needed to prevent blocking when allocating memory in
+	 * functions like ip_route_output_flow, which could be invoked
+	 * while atomic.
+	 */
+	hsk->sock.sk_allocation = GFP_ATOMIC;
+
+	/* Pick a default port. Must keep the socktab locked from now
+	 * until the new socket is added to the socktab, to ensure that
+	 * no other socket chooses the same port.
+	 */
+	spin_lock_bh(&socktab->write_lock);
+	port = hnet->prev_default_port;
+	while (1) {
+		port++;
+		if (port < HOMA_MIN_DEFAULT_PORT)
+			port = HOMA_MIN_DEFAULT_PORT;
+		other = homa_sock_find(hnet, port);
+		if (!other)
+			break;
+		sock_put(&other->sock);
+		abort_count--;
+		if (abort_count <= 0) {
+			spin_unlock_bh(&socktab->write_lock);
+			result = -EADDRNOTAVAIL;
+			goto error;
+		}
+		spin_unlock_bh(&socktab->write_lock);
+		cond_resched();
+		spin_lock_bh(&socktab->write_lock);
+	}
+	result = homa_sock_link(hsk, port);
+	hnet->prev_default_port = port;
+	spin_unlock_bh(&socktab->write_lock);
+	if (result == 0) {
+		hsk->saved_destruct = hsk->sock.sk_destruct;
+		hsk->sock.sk_destruct = homa_sock_destruct;
+		return result;
+	}
+
+error:
+	hsk->shutdown = true;
+	hsk->homa = NULL;
+	homa_pool_free(buffer_pool);
+	return result;
+}
+
+/**
+ * homa_sock_link() - Add a socket to the hash table for its socktab,
+ * so that it will be discoverable through homa_sock_find. If the socket
+ * is already linked, the current link will be removed.
+ * @hsk:    Socket to link in; hsk->port will be used to determine
+ *          where the socket is linked in it socktab. Caller must hold
+ *          the lock for the socket's socktab.
+ * @port:   Port to use for the socket; if this function succeeds, this
+ *          number will be stored in hsk.
+ *
+ * Return:  0 for success, otherwise a negative errno.
+ */
+int homa_sock_link(struct homa_sock *hsk, int port)
+	__must_hold(hsk->homa->socktab->write_lock)
+{
+	struct homa_socktab *socktab = hsk->homa->socktab;
+	struct homa_sock_link *slink;
+
+	slink = kmalloc_obj(*slink, GFP_ATOMIC | __GFP_ACCOUNT);
+	if (!slink)
+		return -ENOMEM;
+	homa_sock_unlink(hsk);
+	slink->hsk = hsk;
+	slink->sequence = socktab->next_sequence;
+	socktab->next_sequence++;
+	hlist_add_head_rcu(&slink->links,
+			   &socktab->buckets[homa_socktab_bucket(hsk->hnet,
+								 port)]);
+	hsk->port = port;
+	hsk->inet.inet_num = port;
+	hsk->inet.inet_sport = htons(port);
+	hsk->slink = slink;
+	return 0;
+}
+
+/*
+ * homa_sock_unlink() - Unlinks a socket from its socktab. Once this method
+ * returns, the socket will not be discoverable through the socktab.
+ * @hsk:  Socket to unlink. Caller must hold the lock for the socket's
+ *        socktab.
+ */
+void homa_sock_unlink(struct homa_sock *hsk)
+	__must_hold(hsk->homa->socktab->write_lock)
+{
+	struct homa_sock_link *slink;
+
+	slink = hsk->slink;
+	if (!slink)
+		return;
+	hsk->slink = NULL;
+	hlist_del_rcu(&slink->links);
+	kfree_rcu(slink, rcu_head);
+}
+
+/**
+ * homa_sock_shutdown() - Disable a socket so that it can no longer
+ * be used for either sending or receiving messages. Any system calls
+ * currently waiting to send or receive messages will be aborted. This
+ * function will terminate any existing use of the socket, but it does
+ * not free up socket resources: that happens in homa_sock_destroy.
+ * @hsk:       Socket to shut down.
+ */
+void homa_sock_shutdown(struct homa_sock *hsk)
+{
+	struct homa_socktab *socktab;
+	struct homa_rpc *rpc;
+
+	homa_sock_lock(hsk);
+	if (hsk->shutdown || !hsk->homa) {
+		homa_sock_unlock(hsk);
+		return;
+	}
+
+	/* The order of cleanup is very important, because there could be
+	 * active operations that hold RPC locks but not the socket lock.
+	 * 1. Set @shutdown; this ensures that no new RPCs will be created for
+	 *    this socket (though some creations might already be in progress)
+	 *    and incoming packets will be dropped.
+	 * 2. Remove the socket from its socktab, so no-one will ever find
+	 *    it again.
+	 * 3. Go through all of the RPCs and delete them; this will
+	 *    synchronize with any operations in progress.
+	 * 4. Perform other socket cleanup: at this point we know that
+	 *    there will be no concurrent activities on individual RPCs.
+	 * 5. Don't delete the buffer pool until after all of the RPCs
+	 *    have been reaped.
+	 * See "Homa Locking Strategy" in homa_impl.h for additional information
+	 * about locking.
+	 */
+	hsk->shutdown = true;
+
+	/* Not used by Homa, but needed by other parts of the kernel. */
+	hsk->sock.sk_shutdown = SHUTDOWN_MASK;
+
+	/* This protects against RPC deletions during the RCU scan of
+	 * active_rpcs below.
+	 */
+	atomic_inc(&hsk->protect_count);
+	homa_sock_unlock(hsk);
+
+	socktab = hsk->homa->socktab;
+	spin_lock_bh(&socktab->write_lock);
+	homa_sock_unlink(hsk);
+	spin_unlock_bh(&socktab->write_lock);
+
+	rcu_read_lock();
+	list_for_each_entry_rcu(rpc, &hsk->active_rpcs, active_links) {
+		homa_rpc_lock(rpc);
+		homa_rpc_end(rpc);
+		homa_rpc_unlock(rpc);
+	}
+	rcu_read_unlock();
+	homa_unprotect_rpcs(hsk);
+
+	homa_sock_recv_lock(hsk);
+	while (!list_empty(&hsk->interests))
+		homa_interest_notify_shared(hsk, NULL);
+	homa_sock_recv_unlock(hsk);
+
+	/* Wake up all threads waiting on the socket's wait queue (e.g. in
+	 * poll or homa_sock_wait_wmem) so they will notice the shutdown.
+	 */
+	hsk->sock.sk_state_change(&hsk->sock);
+}
+
+/**
+ * homa_sock_destroy() - Invoked (as sk_prot->destroy) when a socket is
+ * closed: shuts down the socket and releases all of its RPCs.
+ * @sk:       Socket to destroy.
+ */
+void homa_sock_destroy(struct sock *sk)
+{
+	struct homa_sock *hsk = homa_sk(sk);
+	u64 warn_time;
+
+	/* Note: other threads may still hold references to the socket at
+	 * this point, so any cleanup that expects the socket to be
+	 * quiescent must go in homa_sock_destruct.
+	 */
+
+	if (!hsk->homa)
+		return;
+
+	/* Normally homa_close has already done this, but not if socket
+	 * creation failed after homa_socket (inet_create calls only
+	 * sk_common_release).
+	 */
+	homa_sock_shutdown(hsk);
+	homa_pool_shutdown(hsk->buffer_pool);
+
+	/* All RPCs must be reaped here, rather than in homa_sock_destruct:
+	 * their tx memory is included in sk_wmem_alloc, and the kernel will
+	 * not free the socket (so homa_sock_destruct will not be invoked)
+	 * until sk_wmem_alloc drops to zero.
+	 */
+	warn_time = homa_clock() + 5000 * homa_clock_khz();
+	while (!list_empty(&hsk->dead_rpcs)) {
+		if (!homa_rpc_reap(hsk)) {
+			if (homa_clock() > warn_time)
+				WARN_ONCE(true, "%s: reap seems hung",
+					  __func__);
+		}
+		cond_resched();
+	}
+}
+
+/**
+ * homa_sock_destruct() - Invoked (as sk_destruct) when the last reference
+ * to a socket has been released, just before the socket is freed. Provides
+ * a final opportunity to release resources.
+ * @sk:       Socket whose memory is about to be freed.
+ */
+void homa_sock_destruct(struct sock *sk)
+{
+	struct homa_sock *hsk = homa_sk(sk);
+
+	/* Note: this function may be invoked in atomic context, so it must
+	 * not sleep.
+	 */
+	WARN_ON_ONCE(!list_empty(&hsk->active_rpcs) ||
+		     !list_empty(&hsk->dead_rpcs));
+	homa_pool_free(hsk->buffer_pool);
+	hsk->buffer_pool = NULL;
+	hsk->saved_destruct(sk);
+}
+
+/**
+ * homa_sock_bind() - Associates a server port with a socket; if there
+ * was a previous server port assignment for @hsk, it is abandoned.
+ * @hnet:      Network namespace with which port is associated.
+ * @hsk:       Homa socket.
+ * @port:      Desired server port for @hsk. If 0, then this call
+ *             becomes a no-op: the socket will continue to use
+ *             its randomly assigned client port.
+ *
+ * Return:  0 for success, otherwise a negative errno. If an error is
+ *          returned, hsk->error_msg is set.
+ */
+int homa_sock_bind(struct homa_net *hnet, struct homa_sock *hsk,
+		   u16 port)
+{
+	struct homa_socktab *socktab = hnet->homa->socktab;
+	struct homa_sock *owner;
+	int result = 0;
+
+	if (port == 0)
+		return result;
+	if (port >= HOMA_MIN_DEFAULT_PORT) {
+		homa_sock_set_msg(hsk, "port number invalid: in the automatically assigned range");
+		return -EINVAL;
+	}
+	homa_sock_lock(hsk);
+	spin_lock_bh(&socktab->write_lock);
+	if (hsk->shutdown) {
+		homa_sock_set_msg(hsk, "socket has been shut down");
+		result = -ESHUTDOWN;
+		goto done;
+	}
+
+	owner = homa_sock_find(hnet, port);
+	if (owner) {
+		sock_put(&owner->sock);
+		if (owner != hsk) {
+			homa_sock_set_msg(hsk, "requested port number is already in use");
+			result = -EADDRINUSE;
+		}
+		goto done;
+	}
+	result = homa_sock_link(hsk, port);
+	if (result == 0)
+		hsk->is_server = true;
+done:
+	spin_unlock_bh(&socktab->write_lock);
+	homa_sock_unlock(hsk);
+	return result;
+}
+
+/**
+ * homa_sock_find() - Returns the socket associated with a given port.
+ * @hnet:       Network namespace where the socket will be used.
+ * @port:       The port of interest.
+ * Return:      The socket that owns @port, or NULL if none. If non-NULL
+ *              then this method has taken a reference on the socket and
+ *              the caller must call sock_put to release it.
+ */
+struct homa_sock *homa_sock_find(struct homa_net *hnet, u16 port)
+{
+	int bucket = homa_socktab_bucket(hnet, port);
+	struct homa_sock *result = NULL;
+	struct homa_sock_link *slink;
+	struct homa_sock *hsk;
+
+	rcu_read_lock();
+	hlist_for_each_entry_rcu(slink, &hnet->homa->socktab->buckets[bucket],
+				 links) {
+		hsk = slink->hsk;
+		if (hsk && hsk->port == port && hsk->hnet == hnet &&
+		    !hsk->shutdown &&
+		    refcount_inc_not_zero(&hsk->sock.sk_refcnt)) {
+			result = hsk;
+			break;
+		}
+	}
+	rcu_read_unlock();
+	return result;
+}
+
+/**
+ * homa_sock_wait_wmem() - Block the thread until @hsk's usage of tx
+ * packet memory drops below the socket's limit.
+ * @hsk:          Socket of interest.
+ * @nonblocking:  If there's not enough memory, return -EWOLDBLOCK instead
+ *                of blocking.
+ * Return: 0 for success, otherwise a negative errno.
+ */
+int homa_sock_wait_wmem(struct homa_sock *hsk, int nonblocking)
+{
+	long timeo = hsk->sock.sk_sndtimeo;
+	int result;
+
+	/* Note: we can't use sock_wait_for_wmem because that function
+	 * is not available to modules (as of August 2025 it's static).
+	 */
+	if (nonblocking)
+		timeo = 0;
+	set_bit(HOMA_SOCK_NOSPACE, &hsk->flags);
+	sk_set_bit(SOCKWQ_ASYNC_NOSPACE, &hsk->sock);
+
+	/* Must wakeup if either memory becomes available or HOMA_SOCK_NOSPACE
+	 * gets cleared. The wmem_avl check is needed to handle a race where
+	 * memory gets freed just before HOMA_SOCK_NOSPACE is set above. The
+	 * HOMA_SOCK_NOSPACE check is needed to handle a race where multiple
+	 * threads wakeup and one thread consumes enough memory that the
+	 * wmem_avl check fails for the other. This approach means that we may
+	 * exceed the memory limit if multiple threads wake up at once, but
+	 * it prevents thread starvation that could occur if the second
+	 * thread were to go back to sleep.
+	 */
+	result = wait_event_interruptible_timeout(*sk_sleep(&hsk->sock),
+						  homa_sock_wmem_avl(hsk) ||
+						  hsk->shutdown ||
+						  !test_bit(HOMA_SOCK_NOSPACE,
+							    &hsk->flags),
+						  timeo);
+	if (hsk->shutdown)
+		return -ESHUTDOWN;
+	if (signal_pending(current))
+		return -EINTR;
+	if (result == 0)
+		return -EWOULDBLOCK;
+	return 0;
+}
+
+/**
+ * homa_sock_write_space() - If there are threads waiting for tx memory and
+ * the socket is now below its limit, wake them up. Used by Homa in place of
+ * sock_def_write_space (Homa needs to use a different test to decide whether
+ * enough memory is available).
+ * @sk:    Socket for which tx memory may have become available. The
+ *         caller must hold a reference on it.
+ */
+void homa_sock_write_space(struct sock *sk)
+{
+	struct homa_sock *hsk = homa_sk(sk);
+	struct socket_wq *wq;
+
+	if (!homa_sock_wmem_avl(hsk))
+		return;
+	if (test_bit(HOMA_SOCK_NOSPACE, &hsk->flags))
+		clear_bit(HOMA_SOCK_NOSPACE, &hsk->flags);
+
+	/* The code below follows the pattern of sock_def_write_space to
+	 * deal with situations where the socket has been closed and sk_wq
+	 * is NULL. skwq_has_sleeper provides a race-free way to determine
+	 * whether a wakeup is needed (HOMA_SOCK_NOSPACE does not).
+	 */
+	rcu_read_lock();
+	wq = rcu_dereference(sk->sk_wq);
+	if (skwq_has_sleeper(wq))
+		wake_up_interruptible_poll(&wq->wait, EPOLLOUT | EPOLLWRNORM |
+					   EPOLLWRBAND);
+	sk_wake_async_rcu(sk, SOCK_WAKE_SPACE, POLL_OUT);
+	rcu_read_unlock();
+}
diff --git a/net/homa/homa_sock.h b/net/homa/homa_sock.h
new file mode 100644
index 00000000000..ae2c125136d
--- /dev/null
+++ b/net/homa/homa_sock.h
@@ -0,0 +1,564 @@
+/* SPDX-License-Identifier: BSD-2-Clause OR GPL-2.0+ */
+
+/* This file defines structs and other things related to Homa sockets.  */
+
+#ifndef _HOMA_SOCK_H
+#define _HOMA_SOCK_H
+
+/* Forward declarations. */
+struct homa;
+struct homa_pool;
+struct homa_sock;
+
+/* Number of hash buckets in a homa_socktab. Must be a power of 2. */
+#define HOMA_SOCKTAB_BUCKET_BITS 10
+#define HOMA_SOCKTAB_BUCKETS BIT(HOMA_SOCKTAB_BUCKET_BITS)
+
+/**
+ * struct homa_socktab - A hash table that maps from port numbers (either
+ * client or server) to homa_sock objects.
+ *
+ * This table is managed exclusively by homa_socktab.c, using RCU to
+ * minimize synchronization during lookups.
+ */
+struct homa_socktab {
+	/**
+	 * @write_lock: Controls all modifications to this object; not needed
+	 * for socket lookups (RCU is used instead). Also used to
+	 * synchronize port allocation.
+	 */
+	spinlock_t write_lock;
+
+	/**
+	 * @next_sequence: Next sequence number to assign for a
+	 * homa_sock_link.
+	 */
+	u64 next_sequence;
+
+	/**
+	 * @buckets: Heads of chains for hash table buckets. Chains
+	 * consist of homa_sock_link objects, in decreasing order of
+	 * sequence number.
+	 */
+	struct hlist_head buckets[HOMA_SOCKTAB_BUCKETS];
+};
+
+/**
+ * struct homa_sock_link - Used to link a socket into a list associated
+ * with a bucket in a homa_socktab. This is a separate dynamically
+ * allocated object because a socket may need to change its position in
+ * the homa_socktab (because its port number changes); during the
+ * transition, multiple of these objects may exist for a socket so that
+ * socktab scans are not disrupted by the change in position. The lifetime
+ * of these objects is managed with RCU.
+ */
+struct homa_sock_link {
+	/** @hsk: The socket associated with this link. */
+	struct homa_sock *hsk;
+
+	/**
+	 * @sequence: Unique sequence number for this struct among all structs
+	 * in a socktab (smaller means older).
+	 */
+	u64 sequence;
+
+	/**
+	 * @links: Links this object into the chain for a bucket in a
+	 * homa_socktab.
+	 */
+	struct hlist_node links;
+
+	/** @rcu_head: Used for RCU-based freeing of this object. */
+	struct rcu_head rcu_head;
+};
+
+/**
+ * struct homa_socktab_scan - Records the state of an iteration over all
+ * the entries in a homa_socktab, in a way that is safe against concurrent
+ * reclamation of sockets.
+ */
+struct homa_socktab_scan {
+	/** @socktab: The table that is being scanned. */
+	struct homa_socktab *socktab;
+
+	/**
+	 * @hsk: Points to the current socket in the iteration, or NULL if
+	 * we're at the beginning of the iteration or have reached the end of
+	 * the current bucket. If non-NULL then we are holding a reference
+	 * to this socket.
+	 */
+	struct homa_sock *hsk;
+
+	/**
+	 * @current_bucket: The index of the bucket in socktab->buckets
+	 * currently being scanned.
+	 */
+	int current_bucket;
+
+	/**
+	 * @avail: The first @avail entries in @links are valid and
+	 * available for homa_sock_next to return.
+	 */
+	int avail;
+
+	/**
+	 * @socks: Used to collect a bunch of sockets by scanning hash table
+	 * bucket chains. Sockets are then returned from here by
+	 * homa_socktab_next. We own a reference for each of these sockets.
+	 */
+#define HOMA_MAX_SCANNED_SOCKS 5
+	struct homa_sock *socks[HOMA_MAX_SCANNED_SOCKS];
+
+	/**
+	 * @sequence: All homa_sock_links with @sequence numbers >= this
+	 * have already been scanned from @current_bucket.
+	 */
+	u64 sequence;
+};
+
+/**
+ * struct homa_rpc_bucket - One bucket in a hash table of RPCs.
+ */
+
+struct homa_rpc_bucket {
+	/**
+	 * @lock: serves as a lock both for this bucket (e.g., when
+	 * adding and removing RPCs) and also for all of the RPCs in
+	 * the bucket. Must be held whenever looking up an RPC in
+	 * this bucket or manipulating an RPC in the bucket. This approach
+	 * has the following properties:
+	 * 1. An RPC can be looked up and locked (a common operation) with
+	 *    a single lock acquisition.
+	 * 2. Looking up and locking are atomic: there is no window of
+	 *    vulnerability where someone else could delete an RPC after
+	 *    it has been looked up and before it has been locked.
+	 * 3. The lookup mechanism does not use RCU.  This is important because
+	 *    RPCs are created rapidly and typically live only a few tens of
+	 *    microseconds.  As of May 2025 RCU introduces a lag of about
+	 *    25 ms before objects can be deleted; for RPCs this would result
+	 *    in hundreds or thousands of RPCs accumulating before RCU allows
+	 *    them to be deleted.
+	 * This approach has the disadvantage that RPCs within a bucket share
+	 * locks and thus may not be able to work concurrently, but there are
+	 * enough buckets in the table to make such colllisions rare.
+	 *
+	 * See "Homa Locking Strategy" in homa_impl.h for more info about
+	 * locking.
+	 */
+	spinlock_t lock;
+
+	/**
+	 * @id: identifier for this bucket, used in error messages etc.
+	 * It's the index of the bucket within its hash table bucket
+	 * array, with an additional offset to separate server and
+	 * client RPCs.
+	 */
+	int id;
+
+	/** @rpcs: list of RPCs that hash to this bucket. */
+	struct hlist_head rpcs;
+};
+
+/**
+ * define HOMA_CLIENT_RPC_BUCKETS - Number of buckets in hash tables for
+ * client RPCs. Must be a power of 2.
+ */
+#define HOMA_CLIENT_RPC_BUCKETS 1024
+
+/**
+ * define HOMA_SERVER_RPC_BUCKETS - Number of buckets in hash tables for
+ * server RPCs. Must be a power of 2.
+ */
+#define HOMA_SERVER_RPC_BUCKETS 1024
+
+/**
+ * struct homa_sock - Information about an open socket.
+ */
+struct homa_sock {
+	/* Info for other network layers. Note: IPv6 info (struct ipv6_pinfo
+	 * comes at the very end of the struct, *after* Homa's data, if this
+	 * socket uses IPv6).
+	 */
+	union {
+		/** @sock: generic socket data; must be the first field. */
+		struct sock sock;
+
+		/**
+		 * @inet: generic Internet socket data; must also be the
+		 first field (contains sock as its first member).
+		 */
+		struct inet_sock inet;
+	};
+
+	/**
+	 * @homa: Overall state about the Homa implementation. NULL
+	 * means this socket was never initialized or has been deleted.
+	 */
+	struct homa *homa;
+
+	/**
+	 * @hnet: Overall state specific to the network namespace for
+	 * this socket.
+	 */
+	struct homa_net *hnet;
+
+	/**
+	 * @buffer_pool: used to allocate buffer space for incoming messages.
+	 * Storage is dynamically allocated.
+	 */
+	struct homa_pool *buffer_pool;
+
+	/**
+	 * @saved_destruct: The value of sock.sk_destruct (e.g.
+	 * inet_sock_destruct) before Homa replaced it with
+	 * homa_sock_destruct; homa_sock_destruct must invoke it.
+	 */
+	void (*saved_destruct)(struct sock *sk);
+
+	/**
+	 * @port: Port number: identifies this socket uniquely among all
+	 * those on this node.
+	 */
+	u16 port;
+
+	/**
+	 * @is_server: True means that this socket can act as both client
+	 * and server; false means the socket is client-only.
+	 */
+	bool is_server;
+
+	/**
+	 * @shutdown: True means the socket is no longer usable (either
+	 * shutdown has already been invoked, or the socket was never
+	 * properly initialized). Note: can't use the SOCK_DEAD flag for
+	 * this because that flag doesn't get set until much later in the
+	 * process of closing a socket.
+	 */
+	bool shutdown;
+
+	/**
+	 * @ip_header_length: Length of IP headers for this socket (depends
+	 * on IPv4 vs. IPv6).
+	 */
+	int ip_header_length;
+
+	/** @slink: Links this socket into a homa_socktab bucket. */
+	struct homa_sock_link *slink;
+
+	/**
+	 * @error_msg: Static string giving human-readable information about
+	 * the reason for the last error returned by a Homa kernel call.
+	 * Applications can fetch this with the HOMAIOCINFO ioctl to figure
+	 * out why a call failed. This field is intentionally unsynchronized:
+	 * if errors occur concurrently in different threads, the last
+	 * writer wins. However, all accesses must use READ_ONCE/WRITE_ONCE
+	 * (set it with homa_sock_set_msg) so that the compiler cannot tear
+	 * the pointer into multiple smaller loads or stores.
+	 */
+	char *error_msg;
+
+	/* Information above is (almost) never modified; start a new
+	 * cache line below for info that is modified frequently.
+	 */
+
+	/**
+	 * @main_lock: Synchronizes access to most of the fields of the socket,
+	 * such as @active_rpcs, @dead_rpcs, @dead_frags, or @shutdown. A
+	 * few fields have been split off under @recv_lock in order to reduce
+	 * contention for this lock. This lock is used in place of sk->sk_lock
+	 * because it's used differently (it's always used as a simple
+	 * spin lock).  See "Homa Locking Strategy" in homa_impl.h
+	 * for more on Homa's synchronization strategy.
+	 */
+	spinlock_t main_lock ____cacheline_aligned_in_smp;
+
+	/**
+	 * @protect_count: counts the number of calls to homa_protect_rpcs
+	 * for which there have not yet been calls to homa_unprotect_rpcs.
+	 */
+	atomic_t protect_count;
+
+	/**
+	 * @flags: Additional state information: an OR'ed combination of
+	 * various single-bit flags. See below for definitions. Must be
+	 * manipulated with test_bit etc. because some of the manipulations
+	 * occur without holding @main_lock.
+	 */
+	unsigned long flags;
+
+	/* Valid bit numbers for @flags:
+	 * HOMA_SOCK_NOSPACE -     Nonzero means that a thread has found tx
+	 *                         memory unavailable and memory has not become
+	 *                         available since then. It is not safe to
+	 *                         use this flag to decide whether to wake up
+	 *                         waiting threads (there is a race between a
+	 *                         thread wanting memory and one freeing it).
+	 *                         Used instead of SOCK_NOSPACE in
+	 *                         @sock.sk_socket->flags because sk_socket can
+	 *                         become NULL while Homa is still using the
+	 *                         socket.
+	 */
+#define HOMA_SOCK_NOSPACE        0
+
+	/**
+	 * @active_rpcs: List of all existing RPCs related to this socket,
+	 * including both client and server RPCs. This list isn't strictly
+	 * needed, since RPCs are already in one of the hash tables below,
+	 * but it's more efficient for homa_timer to have this list
+	 * (so it doesn't have to scan large numbers of hash buckets).
+	 * The list is sorted, with the oldest RPC first. Manipulate with
+	 * RCU so timer can access without locking.
+	 */
+	struct list_head active_rpcs;
+
+	/**
+	 * @dead_rpcs: Contains RPCs for which homa_rpc_end has been
+	 * called, but which have not yet been reaped by homa_rpc_reap.
+	 */
+	struct list_head dead_rpcs;
+
+	/**
+	 * @dead_frags: An estimate of the amount of memory tied up in
+	 * RPCs that are dead but have not yet been reaped. The sum of
+	 * rpc->msgout.num_frags + 1 for all of the dead RPCs (the 1 accounts
+	 * for the RPC itself). Used to detect when the reaper is lagging
+	 * behind. See "RPC Reaping Strategy" in homa_rpc_reap code for
+	 * deetails.
+	 */
+	u64 dead_frags;
+
+	/**
+	 * @recv_lock: Must be held when accessing @ready_rpcs or @interests.
+	 * Separate from @main_lock to reduce contention. If both locks are
+	 * needed, @main_lock must be acquired first.
+	 */
+	spinlock_t recv_lock ____cacheline_aligned_in_smp;
+
+	/**
+	 * @ready_rpcs: List of all RPCs that are ready for attention from
+	 * an application thread.
+	 */
+	struct list_head ready_rpcs;
+
+	/**
+	 * @interests: List of threads that are currently waiting for
+	 * incoming messages via homa_wait_shared.
+	 */
+	struct list_head interests;
+
+	/**
+	 * @client_rpc_buckets: Hash table for fast lookup of client RPCs.
+	 * Modifications are synchronized with bucket locks, not
+	 * the socket lock.
+	 */
+	struct homa_rpc_bucket client_rpc_buckets[HOMA_CLIENT_RPC_BUCKETS];
+
+	/**
+	 * @server_rpc_buckets: Hash table for fast lookup of server RPCs.
+	 * Modifications are synchronized with bucket locks, not
+	 * the socket lock.
+	 */
+	struct homa_rpc_bucket server_rpc_buckets[HOMA_SERVER_RPC_BUCKETS];
+};
+
+/**
+ * struct homa_v6_sock - For IPv6, additional IPv6-specific information
+ * is present in the socket struct after Homa-specific information.
+ */
+struct homa_v6_sock {
+	/** @homa: All socket info except for IPv6-specific stuff. */
+	struct homa_sock homa;
+
+	/** @inet6: Socket info specific to IPv6. */
+	struct ipv6_pinfo inet6;
+};
+
+int                homa_sock_bind(struct homa_net *hnet, struct homa_sock *hsk,
+				  u16 port);
+void               homa_sock_destroy(struct sock *sk);
+void               homa_sock_destruct(struct sock *sk);
+void               homa_socktab_fill_scan(struct homa_socktab_scan *scan);
+struct homa_sock  *homa_sock_find(struct homa_net *hnet, u16 port);
+int                homa_sock_init(struct homa_sock *hsk);
+int                homa_sock_link(struct homa_sock *hsk, int port);
+void               homa_sock_shutdown(struct homa_sock *hsk);
+void               homa_sock_unlink(struct homa_sock *hsk);
+int                homa_sock_wait_wmem(struct homa_sock *hsk, int nonblocking);
+void               homa_sock_write_space(struct sock *sk);
+void               homa_socktab_destroy(struct homa_socktab *socktab,
+					struct homa_net *hnet);
+void               homa_socktab_end_scan(struct homa_socktab_scan *scan);
+void               homa_socktab_init(struct homa_socktab *socktab);
+struct homa_sock  *homa_socktab_next(struct homa_socktab_scan *scan);
+struct homa_sock  *homa_socktab_start_scan(struct homa_socktab *socktab,
+					   struct homa_socktab_scan *scan);
+
+/**
+ * homa_sock_lock() - Acquire the main_lock for a socket.
+ * @hsk:     Socket to lock.
+ */
+static inline void homa_sock_lock(struct homa_sock *hsk)
+	__acquires(hsk->main_lock)
+{
+	spin_lock_bh(&hsk->main_lock);
+}
+
+/**
+ * homa_sock_recv_lock() - Acquire the recv_lock for a socket.
+ * @hsk:     Socket whose recv_lock should be acquired.
+ */
+static inline void homa_sock_recv_lock(struct homa_sock *hsk)
+	__acquires(hsk->recv_lock)
+{
+	spin_lock_bh(&hsk->recv_lock);
+}
+
+/**
+ * homa_sock_unlock() - Release the main_lock for a socket.
+ * @hsk:   Socket to lock.
+ */
+static inline void homa_sock_unlock(struct homa_sock *hsk)
+	__releases(hsk->main_lock)
+{
+	spin_unlock_bh(&hsk->main_lock);
+}
+
+/**
+ * homa_sock_recv_unlock() - Release the recv_lock for a socket.
+ * @hsk:   Socket whose recv_lock should be released.
+ */
+static inline void homa_sock_recv_unlock(struct homa_sock *hsk)
+	__releases(hsk->recv_lock)
+{
+	spin_unlock_bh(&hsk->recv_lock);
+}
+
+/**
+ * homa_socktab_bucket() - Compute the bucket number in a homa_socktab
+ * that will contain a particular socket.
+ * @hnet:   Network namespace of the desired socket.
+ * @port:   Port number of the socket.
+ *
+ * Return:  The index of the bucket in which a socket matching @hnet and
+ *          @port will be found (if it exists).
+ */
+static inline int homa_socktab_bucket(struct homa_net *hnet, u16 port)
+{
+	return hash_32((uintptr_t)hnet ^ port, HOMA_SOCKTAB_BUCKET_BITS);
+}
+
+/**
+ * homa_client_rpc_bucket() - Find the bucket containing a given
+ * client RPC.
+ * @hsk:      Socket associated with the RPC.
+ * @id:       Id of the desired RPC.
+ *
+ * Return:    The bucket in which this RPC will appear, if the RPC exists.
+ */
+static inline struct homa_rpc_bucket
+		*homa_client_rpc_bucket(struct homa_sock *hsk, u64 id)
+{
+	/* We can use a really simple hash function here because RPC ids
+	 * are allocated sequentially.
+	 */
+	return &hsk->client_rpc_buckets[(id >> 1) &
+	       (HOMA_CLIENT_RPC_BUCKETS - 1)];
+}
+
+/**
+ * homa_server_rpc_bucket() - Find the bucket containing a given
+ * server RPC.
+ * @hsk:         Socket associated with the RPC.
+ * @id:          Id of the desired RPC.
+ *
+ * Return:    The bucket in which this RPC will appear, if the RPC exists.
+ */
+static inline struct homa_rpc_bucket
+		*homa_server_rpc_bucket(struct homa_sock *hsk, u64 id)
+{
+	/* Each client allocates RPC ids sequentially, so they will
+	 * naturally distribute themselves across the hash space.
+	 * Thus we can use the id directly as hash.
+	 */
+	return &hsk->server_rpc_buckets[(id >> 1)
+			& (HOMA_SERVER_RPC_BUCKETS - 1)];
+}
+
+/**
+ * homa_bucket_lock() - Acquire the lock for an RPC hash table bucket.
+ * @bucket:    Bucket to lock.
+ * @id:        Id of the RPC on whose behalf the bucket is being locked.
+ *             Used only for metrics.
+ */
+static inline void homa_bucket_lock(struct homa_rpc_bucket *bucket, u64 id)
+	__acquires(bucket->lock)
+{
+	spin_lock_bh(&bucket->lock);
+}
+
+/**
+ * homa_bucket_unlock() - Release the lock for an RPC hash table bucket.
+ * @bucket:   Bucket to unlock.
+ * @id:       ID of the RPC that was using the lock.
+ */
+static inline void homa_bucket_unlock(struct homa_rpc_bucket *bucket, u64 id)
+	__releases(bucket->lock)
+{
+	spin_unlock_bh(&bucket->lock);
+}
+
+static inline struct homa_sock *homa_sk(const struct sock *sk)
+{
+	return (struct homa_sock *)sk;
+}
+
+/**
+ * homa_sock_wmem_avl() - Returns true if the socket is within its limit
+ * for output memory usage. False means that no new messages should be sent
+ * until memory is freed.
+ * @hsk:   Socket of interest.
+ * Return: See above.
+ */
+static inline bool homa_sock_wmem_avl(struct homa_sock *hsk)
+{
+	return refcount_read(&hsk->sock.sk_wmem_alloc) < hsk->sock.sk_sndbuf;
+}
+
+/**
+ * homa_sock_kzalloc() - Allocate zeroed memory with GFP_ATOMIC, charging it
+ * to the memory cgroup of a socket (if the socket has one).
+ * @hsk:   Socket whose memory cgroup should be charged.
+ * @size:  Number of bytes to allocate.
+ * Return: The new memory, or NULL if it couldn't be allocated.
+ */
+static inline void *homa_sock_kzalloc(struct homa_sock *hsk, size_t size)
+{
+	struct mem_cgroup *memcg, *old;
+	void *result;
+
+	memcg = mem_cgroup_from_sk(&hsk->sock);
+	if (!memcg)
+		return kzalloc(size, GFP_ATOMIC);
+
+	/* Callers may run in softirq context, where current is unrelated
+	 * to @hsk, so the memcg must be specified explicitly.
+	 */
+	old = set_active_memcg(memcg);
+	result = kzalloc(size, GFP_ATOMIC | __GFP_ACCOUNT);
+	set_active_memcg(old);
+	return result;
+}
+
+/**
+ * homa_sock_set_msg() - Record information about the most recent error
+ * on a socket, for retrieval by applications via HOMAIOCINFO.
+ * @hsk:     Socket on which the error occurred.
+ * @msg:     Human-readable description of the error. Must be a static
+ *           string.
+ */
+static inline void homa_sock_set_msg(struct homa_sock *hsk, char *msg)
+{
+	WRITE_ONCE(hsk->error_msg, msg);
+}
+
+#endif /* _HOMA_SOCK_H */
-- 
2.53.0

