Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797969711;
	b=mOasWadOZ0AaABnLJ/vqh41+p8DPoJyU6du/crhTJTXBUj0zIuZbwWy/0v4Zk6CZN1o5
	 YRTlG8/3r6w+F+YYPOozmIEUqw2OembG5gvbx+LD0IU40StBw6fW3Nd6aMK+UCA0/JuZ/
	 N8yyq8SlOv7MvaNN5kztxA9HFhLsk5VNOIyCeJ/cZNaMpaTg83MzEiMOKOJ+cTCgTuVFj
	 Gu3WDdh9JXHF9omcbbjNwxLJLn89mcCSLnVEAPxv2WzrnjVNAoJffqbi2eqEZl1CUnpOc
	 1NLxG98c2+RqGDTFEvHH5UL0yuv+UQyJ3rOlLqG2xL+oHlyEiexWZ4s8aGjksLSLqCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797969711;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VOjdG/rXnZxmKU2KcnqjOsgIMa99URT7tsyM1mV2Pic=;
	b=w97vzUd+FGqZ25ysJpAna7y5Xy+/VGT/1sHqrMhxA4G9BdwzCK837Sne5nXbkB3f0hAa
	 JnbWmu+1vv4XAYmdiAfYyyRD/0fGa0RzM+dNUqeQvaP0VY5tX8WcujMCTHDiU6BW66S5S
	 VCsIGVc0LH0PCAjMJGwJcxYYg6eLqTTvcs7O9eQ3chdoZLFEiPM6usZpsbxtFOIfzmJvu
	 hFBrSecf/35Ng4qltI0wU9dqK8n1wGqM6XFS2xg0cYDwApJocyzUrTDDxYCljps27ZhQ0
	 lHwzcNiiPYFYAxri3uvd09lzv5tLls5QZ0lWzCGAl7QBQn0jubWgXS5/nQIucN/RA/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qtQYGHer;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26E23606A336
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 20:01:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26E23606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qtQYGHer
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so939862c88.0
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 12:01:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797969710; x=1798574510; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VOjdG/rXnZxmKU2KcnqjOsgIMa99URT7tsyM1mV2Pic=;
        b=qtQYGHerZ5Ei065p7j1dG9YNEn8L8a6GM7MCZYBqsojdacQ4Dmpnn0rFjjA81I9bm8
         /9j8W7Qb41yNUB7df9MATAR/2EGSxs0VWEvc7e2oK1F9fhhF/t6mYNwt8r9SYxWVtRmS
         12TKgvXnAqD+YtcvH9FlWNP/l31ZmtzHRkMO20kCcSjE4DJ5eRPAyuwbxml273O4gIHZ
         F9nEUsFoFfIv7+ihq+ssfGE7EDCHlwYQgYgkBQ9uurMkkM8xrA+H9vk+3v4vc6+0/lad
         1vT1w3/I681JNlF32+NIoXVBxkbQdEdBOhnOlxpMpXSbOLbSQvkkwN3pFTDMvb313lgR
         mSIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797969710; x=1798574510;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VOjdG/rXnZxmKU2KcnqjOsgIMa99URT7tsyM1mV2Pic=;
        b=zLHFqQdzMU6va5O4amS087I21n80YAzbAj+ptAgzlTjhLMuRIESXJN7KujFOF30iEq
         raT2IpY2ct55xxp8wKCYIAikmO7rLjY9DncNjMV2E2ez5Pd6L20ouwWuItbDHs0bwTrE
         BRvD74an4AM7+YPYuMQR7txM8ecr/y8sjWIaGMq4vu84yTelQbvN65R1Xp+syS2suYbg
         6KdAx1seT1ibHJLKWpDi+5eA26kkWPRX6nM8Upek1KbguawywEI8R5HficFQxlvKr6dm
         NRLzZTig5dMqxZjHZLIMatMagkDRUh5uLyRT3h7xOpolkqUHN4I7spwmcKeErbOZOhNX
         SkUA==
X-Gm-Message-State: AB4q+uEMHY/ZXBh/oTT/uRvqBwNlje/Iniiz5p+Bi2rFa7rsZd2DUWgd
	NHAWRhYuiOIh2SCiwMuwNIX58MMixXQVyJOJP3Pr1fizbAzrgdd9P9hdlrL2Iyz7
X-Gm-Gg: AZFdTZdhfQBFHjKMyKHR9Xe2shW26z984D1x98S0g03CQcW8aITemtNyk2X7jWvm6ml
	5DYNxtfhZ4dVytFs9Fk+QauggJH+YcSMZh8KvdkMpRlc22ikzJHgqmyIVar9Hg3lBDDExwKroIc
	F1+lfLn1qmGUWsPIOtxRpnIusC/9KMWmV+3IOwML0Ze/yxRYH3bwzzEI2Ny14QKFY87aOI+uS8g
	FttwKGCLqSEQXpEbPfa7D3iahJ/N+EJtdSAmMgvWlmQt/yQIPorp56qcgekWSVRmlCJ7gkYGol3
	1qISG/IEwb/m3f1h/VAWOX0yI94T4csm0zpu6iG8mnYYsF0oLubN8FlsfCTXfKYkt3uE7JccW9L
	3oJ0jxnAauUTbOoTbWblBZiNb5/Nycji+V22bYQlcQlypGRuXmmH8PRSXV5XEQFO1xWI7XKETcj
	Fj7PlfUXFoblnJ2BmGqeDxDta9k58ueyzTCgw+6Dwq/PzvlyZ7TE2WuOFHRltLCD9ThKafFkTxy
	hOfgW1Lj4dqtQVhmDShDZy4TNUFihcasX3QXCH9C6B6A9HjVMrNBWHIMmMqV9wvTF8ykT3uCmdF
	BTBUB3dzmcoRhhxdeX+rlgnZRpptOWhxHln5L4quDQN82u4oFTcUyz+xN2trf4+a86julFtXv7/
	MvK7AR8fGokXTRSD8qLaa5Vx8PsamDj43UHsYzDD5RMsiH5bGEZnofQEfZ49Q6CNChQTjrfQ9w3
	qXfRuJdpOZHyUy
X-Received: by 2002:a05:701a:cc4b:20b0:1b3:bae1:f5f3 with SMTP id a92af1059eb24-1c9b75feff6mr2724495c88.6.1797969710131;
        Tue, 22 Dec 2026 12:01:50 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:97b3:7a8a:5d8f:b72a])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm25428100c88.2.2026.12.22.12.01.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:01:49 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Neal Cardwell <ncardwell@google.com>,
	Matt Mathis <matt.mathis@gmail.com>,
	Christian Brauner <brauner@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Ondrej Mosnacek <omosnacek@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	selinux@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dave.seddon.ca@gmail.com
Subject: [RFC PATCH net-next 1/6] net: add get_net_ns_after() to walk namespaces in cookie order
Date: Tue, 22 Dec 2026 12:01:42 -0800
Message-ID: <20261222200147.131735-2-dave.seddon.ca@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261222200147.131735-1-dave.seddon.ca@gmail.com>
References: <20261222200147.131735-1-dave.seddon.ca@gmail.com>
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

A multipart dump can release its namespace reference before waiting for
userspace and use the namespace ID to resume. Expose the existing nstree
successor lookup and add a helper to read the last published ID. Bound
the successor search by this ID and skip namespaces at refcount zero.

The bound limits forward progress to a finite range of IDs. Allocation
precedes publication, so a lower ID may still become visible during
the walk. Without CONFIG_NET_NS the type-specific tree is empty.

Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
---
 include/linux/nstree.h      |  2 ++
 include/net/net_namespace.h |  1 +
 kernel/nstree.c             | 25 +++++++++++++++++--------
 net/core/net_namespace.c    | 29 +++++++++++++++++++++++++++++
 4 files changed, 49 insertions(+), 8 deletions(-)

diff --git a/include/linux/nstree.h b/include/linux/nstree.h
index eeed713804be..ef380970adbc 100644
--- a/include/linux/nstree.h
+++ b/include/linux/nstree.h
@@ -45,6 +45,8 @@ u64 __ns_tree_gen_id(struct ns_common *ns, u64 id);
 void __ns_tree_add(struct ns_common *ns, struct ns_tree_root *ns_tree);
 void __ns_tree_remove(struct ns_common *ns, struct ns_tree_root *ns_tree);
 struct ns_common *ns_tree_lookup_rcu(u64 ns_id, int ns_type);
+u64 ns_tree_last_id(struct ns_tree_root *root);
+struct ns_common *ns_tree_lookup_after_rcu(u64 ns_id, int ns_type);
 struct ns_common *__ns_tree_adjoined_rcu(struct ns_common *ns,
 					 struct ns_tree_root *ns_tree,
 					 bool previous);
diff --git a/include/net/net_namespace.h b/include/net/net_namespace.h
index 4a4d72080acd..1b0466672537 100644
--- a/include/net/net_namespace.h
+++ b/include/net/net_namespace.h
@@ -464,6 +464,7 @@ int peernet2id_alloc(struct net *net, struct net *peer, gfp_t gfp);
 int peernet2id(const struct net *net, struct net *peer);
 bool peernet_has_id(const struct net *net, struct net *peer);
 struct net *get_net_ns_by_id(const struct net *net, int id);
+struct net *get_net_ns_after(u64 cookie, u64 limit);
 
 struct pernet_operations {
 	struct list_head list;
diff --git a/kernel/nstree.c b/kernel/nstree.c
index 44e07d0fa8e5..1935ddec3011 100644
--- a/kernel/nstree.c
+++ b/kernel/nstree.c
@@ -610,14 +610,23 @@ static ssize_t do_listns_userns(struct klistns *kls)
 	return ret;
 }
 
-/*
- * Lookup a namespace with id > ns_id in either the unified tree or a type-specific tree.
- * Returns the namespace with the smallest id that is > ns_id.
- *
- * No reference is taken. The caller must hold rcu_read_lock() and may only
- * use the result as the starting point of an RCU list walk.
+/* Last currently published ID in this type-specific tree. */
+u64 ns_tree_last_id(struct ns_tree_root *root)
+{
+	struct list_head *head = &root->ns_list_head;
+
+	guard(ns_tree_locked_reader)();
+	if (list_empty(head))
+		return 0;
+	return list_last_entry(head, struct ns_common,
+			       ns_tree_node.ns_list_entry)->ns_id;
+}
+EXPORT_SYMBOL_GPL(ns_tree_last_id);
+
+/* Return the first namespace after ns_id. The caller holds rcu_read_lock()
+ * and must acquire a reference before using the result outside RCU.
  */
-static struct ns_common *lookup_ns_id_after(u64 ns_id, int ns_type)
+struct ns_common *ns_tree_lookup_after_rcu(u64 ns_id, int ns_type)
 {
 	struct ns_common *ret = NULL;
 	struct ns_tree_root *ns_tree = NULL;
@@ -710,7 +719,7 @@ static ssize_t do_listns(struct klistns *kls)
 	rcu_read_lock();
 
 	if (kls->last_ns_id) {
-		first_ns = lookup_ns_id_after(kls->last_ns_id, ns_type);
+		first_ns = ns_tree_lookup_after_rcu(kls->last_ns_id, ns_type);
 		if (!first_ns) {
 			rcu_read_unlock();
 			return -ENOENT;
diff --git a/net/core/net_namespace.c b/net/core/net_namespace.c
index 217021eeab13..e4439c9dca26 100644
--- a/net/core/net_namespace.c
+++ b/net/core/net_namespace.c
@@ -392,6 +392,35 @@ struct net *get_net_ns_by_id(const struct net *net, int id)
 }
 EXPORT_SYMBOL_GPL(get_net_ns_by_id);
 
+/**
+ * get_net_ns_after - get the next live netns in cookie order
+ * @cookie: return the netns with the smallest cookie greater than this
+ * @limit: highest cookie eligible for this walk
+ *
+ * Namespaces whose refcount already dropped to zero are skipped. The caller
+ * must put_net() the result. Returns NULL when there is none, which is always
+ * the case without CONFIG_NET_NS.
+ */
+struct net *get_net_ns_after(u64 cookie, u64 limit)
+{
+	struct ns_common *ns;
+	struct net *net = NULL;
+
+	rcu_read_lock();
+	while ((ns = ns_tree_lookup_after_rcu(cookie, CLONE_NEWNET))) {
+		if (ns->ns_id > limit)
+			break;
+		net = maybe_get_net(to_net_ns(ns));
+		if (net)
+			break;
+		cookie = ns->ns_id;
+	}
+	rcu_read_unlock();
+
+	return net;
+}
+EXPORT_SYMBOL_GPL(get_net_ns_after);
+
 static __net_init void preinit_net_sysctl(struct net *net)
 {
 	net->core.sysctl_somaxconn = SOMAXCONN;
