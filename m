Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=171.64.64.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797371254;
	b=la6aA2YZ6OYHrKzKJg+DYHUyIeeo6dmaH5ktwV96JsplkEVfAdF3ZfmSMcT6S8sofkIc
	 AvPeiw+ylhyecrBqG9Az6rcol95XUTrjMkpLX9ajYgWOgivzwvhp2+OFwq1OFkpYnxrBo
	 AT1je6qjkla6bJTEYfJEpLFihZCOo3ikcfZxGire8Yi1U2HT5gTx10RTPv8GF8xy+pRL8
	 jXY8TMROk7B1rXnEQ8BWjvuk1Eeo6UjHR5lR/C3UrXyYCTEuMULMRzQWjGHEbWTOKHEkE
	 Tm2SUOB5PO0jjrZ68+PwlhlnigUohlDyIolACVhFkL7rnp5ZDbLh7E4+dPDbCjiOauw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797371254;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Score:X-Spam-Checker-Version:
	 X-Scan-Signature;
	bh=WNvi+IvuXu6M4brLxAH62G0oQrb9WTkc38QZIUZI+uo=;
	b=Z1UFkgrlTrc/G6MMwkIeL5rT7blvlNEqAgjnpUqemALpd09TyIrWlDitslhsC8J9NVT7
	 hSXlIHX+6FH6UQrmsujLt3Pa+JrxnoiLkQq1VH6L/AFlULh+EtjLlic4KntylwcOWqZ3T
	 1dPV/eUAQHb0uy6Ytksi22QI1S4awwM3WpyEFX0MryLSxQYCT2KKVOBZBJZozbVGkKqf6
	 2+mmYqKZJ4Jw6H6qSEAIvTV9BCDfjBaq+UxlRsNCni2845OkHtAQzKWsDz9jUbGx3Fbes
	 41dzGyYqbsfMGyGaIayvciaUFIyxFAhyUCNFO6B+oqqTWGlzn/orPXXJlXnkZBCVbog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cs.stanford.edu;
	spf=pass smtp.mailfrom=cs.stanford.edu;
	dkim=pass header.d=cs.stanford.edu header.i=@cs.stanford.edu header.a=rsa-sha256 header.s=cs2308 header.b=VlzrA1n6;
	arc=none smtp.remote-ip=171.64.64.25
Received: from smtp1.cs.Stanford.EDU (smtp1.cs.stanford.edu [171.64.64.25])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2880606A682
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 21:47:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2880606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cs.stanford.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cs.stanford.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cs.stanford.edu header.i=@cs.stanford.edu header.a=rsa-sha256 header.s=cs2308 header.b=VlzrA1n6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=cs.stanford.edu; s=cs2308; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=WNvi+IvuXu6M4brLxAH62G0oQrb9WTkc38QZIUZI+uo=; t=1797371250; x=1798235250; 
	b=VlzrA1n64Z5AAangPpGNfJzJ4GNGWd5vfhaFWgeazj+U9DaHV/bG8H2dxKHuqI9jkf/KLCknkvt
	KMNGss09iyEjhKyvWbsnXfFmkYUiB65nihRIxD7L1XHycnVaDNRteZSpBi0C68qLzPzdRVRwgj7pa
	yGJHzFK/KdEakPtTj/qqAWfTY/XmQOudbZCJqzrXeMjRu/T3ibwWm6bfTyvEWCu5VXGCkk9BLVAPW
	zNT3t2LMQbdBG9xe2e8ykdbceAS1Ai1j3FS7Ew5Y0Xja9Kg6I1Z+kYHChNxDQbe5iqpAv9VraFvnN
	3bOMaU4LbSyemcCgQdEF8im8JWz2bik8o3aw==;
Received: from gnat-2.stanford.edu ([171.64.77.62]:60462 helo=cs.stanford.edu)
	by smtp1.cs.Stanford.EDU with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.94.2)
	(envelope-from <ouster@cs.stanford.edu>)
	id 1xdaMr-0001NT-Ec; Tue, 15 Dec 2026 13:47:30 -0800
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
Subject: [PATCH net-next v21 11/15] net: homa: create homa_utils.c
Date: Tue, 15 Dec 2026 13:46:31 -0800
Message-ID: <20261215214635.67984-12-ouster@cs.stanford.edu>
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
X-Spam-Score: -101.0
X-Scan-Signature: 056db2312ab85a437fb45f547310e25c

This file contains functions for constructing and destructing
"struct homa" and "struct homa_net" objects.

Signed-off-by: John Ousterhout <ouster@cs.stanford.edu>

---
Changes for v21:
* Clamp sysctl values to prevent invalid configurations.

Changes for v20:
* Refactor outbound message management:
  * Outbound message data is now buffered in kernel pages that are
    independent of skbs; skbs are then created "just in time" that
    share access to those pages.
  * This eliminates the need for Homa to retain references to skb's
    after they have been passed to ip*xmit.
* Cleanup after errors in homa_init.

Changes for v16:
* Use cpu_relax when spinning

Changes for v11:
* Move link_mbps variable from struct homa_pacer back to struct homa

Changes for v10:
* Remove log messages after alloc errors

Changes for v9:
* Add support for homa_net objects
* Use new homa_clock abstraction layer
* Various name improvements (e.g. use "alloc" instead of "new" for functions
  that allocate memory)

Changes for v8:
* Accommodate homa_pacer refactoring

Changes for v7:
* Make Homa a pernet subsystem
* Add support for tx memory accounting
* Remove "lock_slow" functions, which don't add functionality in this
  patch series
* Use u64 and __u64 properly
---
 net/homa/homa_impl.h  |   6 ++
 net/homa/homa_utils.c | 147 ++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 153 insertions(+)
 create mode 100644 net/homa/homa_utils.c

diff --git a/net/homa/homa_impl.h b/net/homa/homa_impl.h
index ec19c26b414..c8d0c78f3fc 100644
--- a/net/homa/homa_impl.h
+++ b/net/homa/homa_impl.h
@@ -315,11 +315,16 @@ static inline struct in6_addr skb_canonical_ipv6_saddr(struct sk_buff *skb)
 
 extern unsigned int homa_net_id;
 
+void     homa_destroy(struct homa *homa);
+int      homa_init(struct homa *homa);
 int      homa_message_out_init(struct homa_rpc *rpc, int length);
+void     homa_net_destroy(struct homa_net *hnet);
+int      homa_net_init(struct homa_net *hnet, struct homa *homa);
 void     homa_resend_data(struct homa_rpc *rpc, int start, int end);
 void     homa_rpc_handoff(struct homa_rpc *rpc);
 int      homa_rpc_tx_end(struct homa_rpc *rpc);
 struct sk_buff *__homa_skb_alloc(int length);
+void     homa_spin(int ns);
 int      homa_tx_copy_from_user(struct homa_rpc *rpc, struct iov_iter *iter,
 				bool xmit);
 struct sk_buff *homa_tx_skb_alloc(struct homa_rpc *rpc, u32 offset, u32 *end);
@@ -330,6 +335,7 @@ int      __homa_xmit_control(void *contents, size_t length,
 			     struct homa_route *route, struct homa_sock *hsk);
 void     homa_xmit_data(struct homa_rpc *rpc);
 void     homa_xmit_unknown(struct sk_buff *skb, struct homa_sock *hsk);
+int      next_int_from_string(char **p, int *value);
 
 int      homa_message_in_init(struct homa_rpc *rpc, int length);
 
diff --git a/net/homa/homa_utils.c b/net/homa/homa_utils.c
new file mode 100644
index 00000000000..e648a4b0590
--- /dev/null
+++ b/net/homa/homa_utils.c
@@ -0,0 +1,147 @@
+// SPDX-License-Identifier: BSD-2-Clause OR GPL-2.0+
+
+/* This file contains miscellaneous utility functions for Homa, such
+ * as initializing and destroying homa structs.
+ */
+
+#include "homa_impl.h"
+#include "homa_peer.h"
+#include "homa_rpc.h"
+#include "homa_tx_pool.h"
+
+/**
+ * homa_init() - Constructor for homa objects.
+ * @homa:   Object to initialize.
+ *
+ * Return:  0 on success, or a negative errno if there was an error.
+ */
+int homa_init(struct homa *homa)
+{
+	int err;
+
+	memset(homa, 0, sizeof(*homa));
+
+	atomic64_set(&homa->next_outgoing_id, 2);
+	homa->link_mbps = 25000;
+	homa->peertab = homa_peer_alloc_peertab();
+	if (IS_ERR(homa->peertab)) {
+		err = PTR_ERR(homa->peertab);
+		homa->peertab = NULL;
+		goto error;
+	}
+	homa->socktab = kmalloc(sizeof(*homa->socktab), GFP_KERNEL);
+	if (!homa->socktab) {
+		err = -ENOMEM;
+		goto error;
+	}
+	homa_socktab_init(homa->socktab);
+	err = homa_tx_pool_init(homa);
+	if (err) {
+		pr_err("Couldn't initialize homa_tx_pool (errno %d)\n",
+		       -err);
+		goto error;
+	}
+
+	/* Wild guesses to initialize configuration values... */
+	homa->resend_ticks = 5;
+	homa->resend_interval = 5;
+	homa->timeout_ticks = 100;
+	homa->request_ack_ticks = 2;
+	homa->dead_frags_limit = 100;
+	homa->max_gso_size = 1000;
+	homa->wmem_max = 100000000;
+	homa->bpage_lease_usecs = 10000;
+	homa->bpage_lease_cycles = homa_usecs_to_cycles(homa->bpage_lease_usecs);
+	return 0;
+
+error:
+	homa_destroy(homa);
+	return err;
+}
+
+/**
+ * homa_destroy() -  Destructor for homa objects.
+ * @homa:      Object to destroy. It is safe if this object has already
+ *             been previously destroyed.
+ */
+void homa_destroy(struct homa *homa)
+{
+	/* The order of the following cleanups matters! */
+	if (homa->socktab) {
+		homa_socktab_destroy(homa->socktab, NULL);
+		kfree(homa->socktab);
+		homa->socktab = NULL;
+	}
+
+	if (homa->peertab) {
+		homa_peer_free_peertab(homa->peertab);
+		homa->peertab = NULL;
+	}
+	homa_tx_pool_cleanup(homa);
+}
+
+/**
+ * homa_net_init() - Initialize a new struct homa_net.
+ * @hnet:    Struct to initialize.
+ * @homa:    The main Homa data structure to use for the net.
+ * Return:  0 on success, otherwise a negative errno.
+ */
+int homa_net_init(struct homa_net *hnet, struct homa *homa)
+{
+	memset(hnet, 0, sizeof(*hnet));
+	hnet->homa = homa;
+	hnet->prev_default_port = HOMA_MIN_DEFAULT_PORT - 1;
+	return 0;
+}
+
+/**
+ * homa_net_destroy() - Release any resources associated with a homa_net.
+ * @hnet:    Object to destroy; must not be used again after this function
+ *           returns.
+ */
+void homa_net_destroy(struct homa_net *hnet)
+{
+	homa_socktab_destroy(hnet->homa->socktab, hnet);
+	homa_peer_free_net(hnet);
+}
+
+/**
+ * homa_spin() - Delay (without sleeping) for a given time interval.
+ * @ns:   How long to delay (in nanoseconds)
+ */
+void homa_spin(int ns)
+{
+	u64 end;
+
+	end = homa_clock() + homa_ns_to_cycles(ns);
+	while (homa_clock() < end)
+		cpu_relax();
+}
+
+/**
+ * next_int_from_string() - Extract the next integer value from a string.
+ * @p:       Pointer to string pointer; on return, advanced to refer to
+ *           the first character after the end of the integer value.
+ *           A final value of NULL means the end of the string was
+ *           reached.
+ * @value:   The integer value is stored here.
+ * Return:   0 on success (or end of string), otherwise a negative errno.
+ *           -ENOMSG means there was nothing in the string besides separators.
+ */
+int next_int_from_string(char **p, int *value)
+{
+	char *token;
+	int err;
+
+	while (1) {
+		token = strsep(p, " \t\n");
+		if (!token)
+			return -ENOMSG;
+		if (*token == '\0')
+			continue;
+		err = kstrtoint(token, 0, value);
+		if (err != 0)
+			return err;
+		return 0;
+	}
+}
-- 
2.53.0

