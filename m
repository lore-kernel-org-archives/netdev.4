Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798003098;
	b=szOZG7+/WtYaQImmQOCajX/WOq6UMANuV9i2wXLo4ni6VRrr9fKvFZw68cw6xwuzj+2+
	 wSebaHpsbq5hmRZ1aZBNf4v2PaqeCjcDi1vg8zgArDaw67SHgNpRLDsz3IuJX0NGAVlwP
	 i+VUGssllSUwArjhYwrhkhLixiJvVZWKK7SePx4CN+huSf3uFGqu8uaIJLXS1J1a/7Bbu
	 aWHgDafjErJnxOrgdvZE0p/ayq8fzJliABrXlaat3XXJRdOenJCuQqaoES6ebuBpqpkkY
	 bvEjGm9kiFVNe5sPNDFmPg2u6UYvKS+OKUebZUaMZUNOjQCgZr+vU1qMLJx6sF4CXtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798003098;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=fR+iszovohhaxfjfiKsRjW0bA41vIomPupLNATnz8Bg=;
	b=KIL7U7rNxp+1pYdMyCphMANxc/NYYCyDoUztDeZi0Auv1iqgfl9Q6omoH7blPmtJRiGe
	 j8VDtvf5KlXOVEsL7cXoce8V232c6IyPcTIyzYIjXtZ14Hn3LirjiWYFat+WMSaZqkh7e
	 V1+0VOOmCoZA0npn1kiXlkETbhsNYslMaCmtwHbXTHKHNjR3toNXqFCDxN3pz595dL4yA
	 TYLaIOmtR2CZhAW3P4TScGSl8O2QqL4yg9aGLstnh6jgQVK3MJ9vcNX6oPVokKDU/NEDY
	 msnxqQng3EmyVT2raZjQFS6JJzUWBgtp6SYkFJdav4Nb7lC38aYQaqXuCmhXUl/HwTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=lwCzwUae;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC34B606A31A
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 05:18:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC34B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=lwCzwUae
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=fR
	+iszovohhaxfjfiKsRjW0bA41vIomPupLNATnz8Bg=; b=lwCzwUaennechQJuT2
	EcNsjZDYfYwv/Scf2cZjE4T7uwWrKoUDczcLYcG322BStnHtZJXVC/POzQ5FbHxk
	ejyMlbJ1vWn+PWW98bYjO/B+FJ291OZfjNN1Ouc/82ldJNKG7leLp8WvHRhOk3uF
	X47nAfxy3L03oSn3ozxoWG1QU=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD373t0WStr+vsrRA--.21100S2;
	Wed, 23 Dec 2026 13:17:40 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: jk@codeconstruct.com.au,
	matt@codeconstruct.com.au
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	netdev@vger.kernel.org
Subject: [PATCH net] mctp: bound incomplete reassembly memory per socket
Date: Wed, 23 Dec 2026 05:17:40 +0000
Message-Id: <20261223051740.632451-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:_____wD373t0WStr+vsrRA--.21100S2
X-Coremail-Antispam: 1Uf129KBjvAXoW3Zw18tFyDAFWUAw1rJw1fWFg_yoW8JrW5Xo
	W7Xwn3Xa18GryxAay0ka1xCF929ryDKanIqr4ru3yvvF1jvw43W347Ca1xAF4UZr4FgF1S
	vFyUAa97Xr42y3Wfn29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
	AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUc2QDUUUUU
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC0BUZJ2srWXVPhwAA3f

Incoming fragments are orphaned from skb socket accounting and retained in
reassembly keys until completion or expiry. This state is not charged to the
receiving socket, so incomplete messages can consume more memory than its
configured receive buffer.

Charge each reassembly key and its skb truesize against a per-socket counter
capped by sk_rcvbuf. Drop a fragment if it would exceed the limit, and release
the charge when the reassembly key is cleared.

A source review found the missing accounting. A deterministic KUnit test
confirmed that the baseline retained 1,690,624 bytes of skb data on one socket
while sk_rcvbuf was 212,992 bytes and sk_rmem_alloc remained zero. The fixed
kernel retained 185,536 bytes of skb data across 223 incomplete messages and
rejected 1,809 further messages with -ENOBUFS. The full MCTP route KUnit suite
passed.

Fixes: 4a992bbd3650 ("mctp: Implement message fragmentation & reassembly")
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Tested: Full x86-64 bzImage build, deterministic baseline/fixed KUnit case,
        full mctp-route suite (24/24), and scripts/checkpatch.pl --strict.
Patch: https://gist.github.com/shaos26/afa3ed64320f705ad1917c2b5286b2b7

 include/net/mctp.h         |   6 ++
 net/mctp/af_mctp.c         |   2 +
 net/mctp/route.c           |  58 ++++++++++++++++++++++--
 net/mctp/test/route-test.c | 106 ++++++++++++++++++++++++++++++++++++++++++--
 4 files changed, 164 insertions(+), 8 deletions(-)

diff --git a/include/net/mctp.h b/include/net/mctp.h
index d8bf9074110d9..4e4079213e5f9 100644
--- a/include/net/mctp.h
+++ b/include/net/mctp.h
@@ -81,6 +81,9 @@ struct mctp_sock {
 	/* sendmsg()/recvmsg() uses struct sockaddr_mctp_ext */
 	bool		addr_ext;
 
+	/* incomplete-message memory, capped by sk_rcvbuf */
+	atomic_long_t	reasm_mem;
+
 	/* list of mctp_sk_key, for incoming tag lookup. updates protected
 	 * by sk->net->keys_lock
 	 */
@@ -164,6 +167,8 @@ struct mctp_sk_key {
 	/* incoming fragment reassembly context */
 	struct sk_buff	*reasm_head;
 	struct sk_buff	**reasm_tailp;
+	/* socket-accounted bytes retained by this reassembly */
+	unsigned long	reasm_mem;
 	bool		reasm_dead;
 	u8		last_seq;
 
@@ -296,6 +301,7 @@ int mctp_local_output(struct sock *sk, struct mctp_dst *dst,
 		      struct sk_buff *skb, mctp_eid_t daddr, u8 req_tag);
 
 void mctp_key_unref(struct mctp_sk_key *key);
+void mctp_key_reasm_uncharge(struct mctp_sk_key *key);
 struct mctp_sk_key *mctp_alloc_local_tag(struct mctp_sock *msk,
 					 unsigned int netid,
 					 mctp_eid_t local, mctp_eid_t peer,
diff --git a/net/mctp/af_mctp.c b/net/mctp/af_mctp.c
index aa22c08607126..eaf3975c54292 100644
--- a/net/mctp/af_mctp.c
+++ b/net/mctp/af_mctp.c
@@ -369,6 +369,7 @@ __must_hold(&net->mctp.keys_lock)
 	trace_mctp_key_release(key, reason);
 	skb = key->reasm_head;
 	key->reasm_head = NULL;
+	mctp_key_reasm_uncharge(key);
 	key->reasm_dead = true;
 	key->valid = false;
 	mctp_dev_release_key(key->dev, key);
@@ -697,6 +698,7 @@ static int mctp_sk_init(struct sock *sk)
 	INIT_HLIST_HEAD(&msk->keys);
 	timer_setup(&msk->key_expiry, mctp_sk_expire_keys, 0);
 	msk->bind_peer_set = false;
+	atomic_long_set(&msk->reasm_mem, 0);
 	return 0;
 }
 
diff --git a/net/mctp/route.c b/net/mctp/route.c
index 96fd75ea791bf..032ac86730d5a 100644
--- a/net/mctp/route.c
+++ b/net/mctp/route.c
@@ -318,6 +318,7 @@ __releases(&key->lock)
 	trace_mctp_key_release(key, reason);
 	skb = key->reasm_head;
 	key->reasm_head = NULL;
+	mctp_key_reasm_uncharge(key);
 
 	if (!key->manual_alloc) {
 		key->reasm_dead = true;
@@ -381,10 +382,44 @@ static void mctp_skb_set_flow(struct sk_buff *skb, struct mctp_sk_key *key) {}
 static void mctp_flow_prepare_output(struct sk_buff *skb, struct mctp_dev *dev) {}
 #endif
 
+static bool mctp_reasm_mem_charge(struct mctp_sk_key *key, unsigned long size)
+{
+	struct mctp_sock *msk = container_of(key->sk, struct mctp_sock, sk);
+	long limit = READ_ONCE(key->sk->sk_rcvbuf);
+	long old = atomic_long_read(&msk->reasm_mem);
+	long prev;
+
+	if (limit <= 0 || size > limit)
+		return false;
+
+	for (;;) {
+		if (old > limit - size)
+			return false;
+		prev = atomic_long_cmpxchg(&msk->reasm_mem, old, old + size);
+		if (prev == old)
+			break;
+		old = prev;
+	}
+
+	key->reasm_mem += size;
+	return true;
+}
+
+void mctp_key_reasm_uncharge(struct mctp_sk_key *key)
+{
+	struct mctp_sock *msk = container_of(key->sk, struct mctp_sock, sk);
+
+	if (key->reasm_mem) {
+		atomic_long_sub(key->reasm_mem, &msk->reasm_mem);
+		key->reasm_mem = 0;
+	}
+}
+
 /* takes ownership of skb, both in success and failure cases */
 static int mctp_frag_queue(struct mctp_sk_key *key, struct sk_buff *skb)
 {
 	struct mctp_hdr *hdr = mctp_hdr(skb);
+	int rc = -EINVAL;
 	u8 exp_seq, this_seq;
 
 	this_seq = (hdr->flags_seq_tag >> MCTP_HDR_SEQ_SHIFT)
@@ -396,10 +431,15 @@ static int mctp_frag_queue(struct mctp_sk_key *key, struct sk_buff *skb)
 		 * this will free the skb; callers can no longer access it
 		 * safely.
 		 */
-		key->reasm_head = skb_unclone_full(skb, GFP_ATOMIC);
-		if (!key->reasm_head)
+		skb = skb_unclone_full(skb, GFP_ATOMIC);
+		if (!skb)
 			return -ENOMEM;
+		if (!mctp_reasm_mem_charge(key, sizeof(*key) + skb->truesize)) {
+			kfree_skb(skb);
+			return -ENOBUFS;
+		}
 
+		key->reasm_head = skb;
 		key->reasm_tailp = &(skb_shinfo(key->reasm_head)->frag_list);
 		key->last_seq = this_seq;
 		return 0;
@@ -412,6 +452,10 @@ static int mctp_frag_queue(struct mctp_sk_key *key, struct sk_buff *skb)
 
 	if (key->reasm_head->len + skb->len > mctp_message_maxlen)
 		goto err_free;
+	if (!mctp_reasm_mem_charge(key, skb->truesize)) {
+		rc = -ENOBUFS;
+		goto err_free;
+	}
 
 	skb->next = NULL;
 	skb->sk = NULL;
@@ -428,7 +472,7 @@ static int mctp_frag_queue(struct mctp_sk_key *key, struct sk_buff *skb)
 
 err_free:
 	kfree_skb(skb);
-	return -EINVAL;
+	return rc;
 }
 
 static int mctp_dst_input(struct mctp_dst *dst, struct sk_buff *skb)
@@ -543,8 +587,13 @@ static int mctp_dst_input(struct mctp_dst *dst, struct sk_buff *skb)
 			/* we can queue without the key lock here, as the
 			 * key isn't observable yet
 			 */
-			mctp_frag_queue(key, skb);
+			rc = mctp_frag_queue(key, skb);
 			skb = NULL;
+			if (rc) {
+				mctp_key_unref(key);
+				key = NULL;
+				goto out_unlock;
+			}
 
 			/* if the key_add fails, we've raced with another
 			 * SOM packet with the same src, dest and tag. There's
@@ -561,6 +610,7 @@ static int mctp_dst_input(struct mctp_dst *dst, struct sk_buff *skb)
 				 */
 				kfree_skb(key->reasm_head);
 				key->reasm_head = NULL;
+				mctp_key_reasm_uncharge(key);
 			}
 
 			/* we don't need to release key->lock on exit, so
diff --git a/net/mctp/test/route-test.c b/net/mctp/test/route-test.c
index f05f75bf93e00..7a2a849523487 100644
--- a/net/mctp/test/route-test.c
+++ b/net/mctp/test/route-test.c
@@ -303,6 +303,7 @@ static void mctp_test_route_input_sk_reasm(struct kunit *test)
 	const struct mctp_route_input_sk_reasm_test *params;
 	struct sk_buff *skb, *skb2;
 	struct mctp_test_dev *dev;
+	struct mctp_sock *msk;
 	struct mctp_dst dst;
 	struct socket *sock;
 	int i, rc;
@@ -311,6 +312,7 @@ static void mctp_test_route_input_sk_reasm(struct kunit *test)
 	params = test->param_value;
 
 	__mctp_route_test_init(test, &dev, &dst, &sock, MCTP_NET_ANY);
+	msk = container_of(sock->sk, struct mctp_sock, sk);
 
 	for (i = 0; i < params->n_hdrs; i++) {
 		c = i;
@@ -328,6 +330,7 @@ static void mctp_test_route_input_sk_reasm(struct kunit *test)
 		KUNIT_EXPECT_NOT_ERR_OR_NULL(test, skb2);
 		KUNIT_EXPECT_EQ(test, skb2->len, params->rx_len);
 		skb_free_datagram(sock->sk, skb2);
+		KUNIT_EXPECT_EQ(test, atomic_long_read(&msk->reasm_mem), 0L);
 
 	} else {
 		KUNIT_EXPECT_NULL(test, skb2);
@@ -776,10 +779,6 @@ static void mctp_test_route_input_sk_fail_frag(struct kunit *test)
 
 	__mctp_route_test_init(test, &dev, &dst, &sock, MCTP_NET_ANY);
 
-	lock_sock(sock->sk);
-	WRITE_ONCE(sock->sk->sk_rcvbuf, 0);
-	release_sock(sock->sk);
-
 	for (i = 0; i < ARRAY_SIZE(skbs); i++) {
 		skbs[i] = mctp_test_create_skb(&hdrs[i], 10);
 		KUNIT_ASSERT_NOT_ERR_OR_NULL(test, skbs[i]);
@@ -794,9 +793,13 @@ static void mctp_test_route_input_sk_fail_frag(struct kunit *test)
 	rc = mctp_dst_input(&dst, skbs[0]);
 	KUNIT_EXPECT_EQ(test, rc, 0);
 
+	/* Force socket delivery to fail while keeping reassembly within budget. */
+	atomic_set(&sock->sk->sk_rmem_alloc, sock->sk->sk_rcvbuf);
+
 	/* final route input should fail to deliver to the socket */
 	rc = mctp_dst_input(&dst, skbs[1]);
 	KUNIT_EXPECT_NE(test, rc, 0);
+	atomic_set(&sock->sk->sk_rmem_alloc, 0);
 
 	/* we should hold the only reference to both skbs */
 	KUNIT_EXPECT_EQ(test, refcount_read(&skbs[0]->users), 1);
@@ -808,6 +811,100 @@ static void mctp_test_route_input_sk_fail_frag(struct kunit *test)
 	__mctp_route_test_fini(test, dev, &dst, sock);
 }
 
+/* Incomplete reassembly must stay within the socket receive-buffer budget. */
+static void mctp_test_route_input_sk_reasm_rcvbuf(struct kunit *test)
+{
+	struct mctp_test_dev *dev;
+	struct netns_mctp *mns;
+	struct mctp_sk_key *key;
+	struct mctp_sock *msk;
+	struct sock *sk;
+	struct mctp_dst dst;
+	struct socket *sock;
+	unsigned int nr_keys = 0;
+	unsigned int nr_dropped = 0;
+	unsigned int src, tag;
+	unsigned long flags;
+	unsigned long bytes = 0;
+	unsigned long charged = 0;
+	int rc;
+
+	__mctp_route_test_init(test, &dev, &dst, &sock, MCTP_NET_ANY);
+	msk = container_of(sock->sk, struct mctp_sock, sk);
+	mns = &sock_net(sock->sk)->mctp;
+
+	/* One incomplete SOM for each valid source EID and tag. */
+	for (src = 1; src < MCTP_ADDR_ANY; src++) {
+		for (tag = 0; tag <= MCTP_HDR_TAG_MASK; tag++) {
+			struct mctp_hdr hdr = RX_HDR(1, src, 8,
+						     FL_S | FL_TO | tag);
+			struct sk_buff *skb;
+
+			skb = mctp_test_create_skb(&hdr, 1);
+			KUNIT_ASSERT_NOT_ERR_OR_NULL(test, skb);
+			mctp_test_skb_set_dev(skb, dev);
+
+			rc = mctp_dst_input(&dst, skb);
+			if (rc == -ENOBUFS) {
+				nr_dropped++;
+				continue;
+			}
+			KUNIT_ASSERT_EQ(test, rc, 0);
+		}
+	}
+
+	spin_lock_irqsave(&mns->keys_lock, flags);
+	hlist_for_each_entry(key, &mns->keys, hlist) {
+		if (key->sk != sock->sk || !key->reasm_head)
+			continue;
+		nr_keys++;
+		bytes += key->reasm_head->truesize;
+		charged += key->reasm_mem;
+	}
+	spin_unlock_irqrestore(&mns->keys_lock, flags);
+
+	kunit_info(test, "%u incomplete messages retain %lu bytes; %u rejected",
+		   nr_keys, bytes, nr_dropped);
+	KUNIT_EXPECT_GT(test, nr_keys, 0U);
+	KUNIT_EXPECT_LT(test, nr_keys, (unsigned int)(254 * 8));
+	KUNIT_EXPECT_GT(test, nr_dropped, 0U);
+	KUNIT_EXPECT_LE(test, charged, (unsigned long)sock->sk->sk_rcvbuf);
+	KUNIT_EXPECT_EQ(test, charged,
+			(unsigned long)atomic_long_read(&msk->reasm_mem));
+	KUNIT_EXPECT_EQ(test, atomic_read(&sock->sk->sk_rmem_alloc), 0);
+
+	/* A complete message releases its reassembly charge. */
+	{
+		struct mctp_hdr hdr = RX_HDR(1, 1, 8,
+					     FL_E | FL_TO |
+					     (1 << MCTP_HDR_SEQ_SHIFT));
+		struct sk_buff *skb;
+
+		lock_sock(sock->sk);
+		WRITE_ONCE(sock->sk->sk_rcvbuf,
+			   2 * READ_ONCE(sock->sk->sk_rcvbuf));
+		release_sock(sock->sk);
+
+		skb = mctp_test_create_skb(&hdr, 1);
+		KUNIT_ASSERT_NOT_ERR_OR_NULL(test, skb);
+		mctp_test_skb_set_dev(skb, dev);
+
+		rc = mctp_dst_input(&dst, skb);
+		KUNIT_ASSERT_EQ(test, rc, 0);
+		KUNIT_EXPECT_LT(test, atomic_long_read(&msk->reasm_mem),
+				(long)charged);
+	}
+
+	/* Closing a socket releases every remaining incomplete message. */
+	sk = sock->sk;
+	sock_hold(sk);
+	sock_release(sock);
+	KUNIT_EXPECT_EQ(test, atomic_long_read(&msk->reasm_mem), 0L);
+	sock_put(sk);
+	mctp_dst_release(&dst);
+	mctp_test_destroy_dev(dev);
+}
+
 /* Input route to socket, using a fragmented message created from clones.
  */
 static void mctp_test_route_input_cloned_frag(struct kunit *test)
@@ -1727,6 +1824,7 @@ static struct kunit_case mctp_test_cases[] = {
 			 mctp_route_input_sk_keys_gen_params),
 	KUNIT_CASE(mctp_test_route_input_sk_fail_single),
 	KUNIT_CASE(mctp_test_route_input_sk_fail_frag),
+	KUNIT_CASE(mctp_test_route_input_sk_reasm_rcvbuf),
 	KUNIT_CASE(mctp_test_route_input_multiple_nets_bind),
 	KUNIT_CASE(mctp_test_route_input_multiple_nets_key),
 	KUNIT_CASE(mctp_test_route_input_null_eid),

