Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798106803;
	b=XJtl9R7KNafQS1vWEntAfxcapYtIgTYcJXL6ROOd/13QQZVMrChFv+63V24X4QDF/c14
	 z3DgsT5X3O+7EbenCq5eSl4NXjkbpBg/T8zYJZfjL8S3e+ZLIb/1F6y6ohoFQB36QNVcI
	 2QS0LKlMm8dM0sNPIgRfT2PLr5I9psUSWwbjUMJc6/pFzfdXvdx3mPp6cLmNe+d35EgbT
	 JvYUh710plVWhzKH36kxCe28A+JIAal9CTxHbLSQkMmZZiNHIWoiBLvBnFCd6+9GROITF
	 NmngqOJ8uRB+iaNwI+829ORTZz+WsjWSHgH8hxNm/esQ7L7cxDt/+wqVIwVMmgXjC6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798106803;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NCrErfmS1apwotoi5lNj3cmPdSI8Qd2Tk6R3YuZg3tw=;
	b=B8Mt66afYemf37YCBE6KdXex7haab21ogQey8N5k2ev3cGHJHKkzq5W6xjSfbCYslVz1
	 Y/YM/nHIVInv2zSOWMFmWA7tHVOdXBFuZf6IHjyMpJwQHqjq5jm9m45DOqcb3z6Ui7C0T
	 LbQUmRe82h+KtKSn/W8Q9Ic+WAa0axRSbUNJW3O/lvp6VHqXlCuvf+Cud1RpdWA6ZQ+d2
	 cAi5/y00s+U2zZr8bkA595zzCZzfn1K5z8KlyCTm3l2fBIGxL5qIsXNoyo8xRwUFik9PN
	 rN5EsLaIxG6wTf3Ffe48iE0bOeGkUFX2G0hnQ9xjLUSjntHLVMd5dya0J+QvqS1k4jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mJ3OMZUY;
	arc=none smtp.remote-ip=209.85.208.176
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com [209.85.208.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A5E0606A31A
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 10:06:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A5E0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mJ3OMZUY
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3bed8664bbcso22544151fa.1
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 02:06:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798106801; x=1798711601; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NCrErfmS1apwotoi5lNj3cmPdSI8Qd2Tk6R3YuZg3tw=;
        b=mJ3OMZUYmAe4KnZJJ0u1IYmjN+iIXRM2wTuBiYREqv0hPKs7dp/nYJ90ExeFE6zkhw
         fL77HxbUENJkrdJ6srynniVUZVMRhHF4EfDlcChth/qOpPeGInJqecrF4wmdoxPx+e3i
         KhSrkLJ4Bd19p5zZlzt+TkW001MJj9Ez8fLnZoB6TONWW4ose0eLt3ifIiuUq4mlm3tp
         TljJZPMGuJgXy8pdT5DUKCjH5IksQbtbcuyad/r6mayUjO8eskdSnYWikKxYTppfg6MF
         iBAW6IG7rAHmjKPeqbwd8ihNv7vqdPXbi7jhmh8Hr+H0m/46+5Vx122IyJg7YIwpomNK
         MF1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798106801; x=1798711601;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NCrErfmS1apwotoi5lNj3cmPdSI8Qd2Tk6R3YuZg3tw=;
        b=sj/cziK2ad/6Z+CTXq2Kic/RAeA44qkeOTPs74ACxDmgGgula+IK0wE4IRxt5nC8fo
         ly4CbX8frmXqELyIkQi6AyUercs8jFXX3II550yoYJ0/UE+entflgM1Eo3MzxEl6NIZT
         JFB3n5DgIpwhi4gTUocMJ7dXkrcAX3Jo+X5/GFrw0eshdImIhvnuHhd9WtrwmDHykMuv
         0mdbZz4mF0S/vYFc7kNcCF4U5jY08Qla1NbIfanLLGdHA0cPTki0nYRj42d3kM+h7YNL
         d5UAA8NyLd0y4j82jU9tFSuLdURS7ofz8P2Dgidc2rjMbK9FOoIQyL28mvVEAQdzYptx
         QCdA==
X-Forwarded-Encrypted: i=1; AL+hErFf4mu0AJRmFj7gqJDniihgGbiWE0vREDyG1DVDmgU4fDf2f0V+Dd1eIFJaQ9D0M8wjHFMTKew=@vger.kernel.org
X-Gm-Message-State: AB4q+uEjEY38KCPfkajhKl3aogp27LHJwY9MQH92aiQC63C4SOB/AZYZ
	TjVci3NMSWkA8CUL0YL0hHZ6iEK3u5s8ICJY7LSBTqDDyaRHZrVQIHo8B7PwM7Hq
X-Gm-Gg: AZFdTZcPYVfvK0nvIN7g6EPifPrZZUjukPHzCeCk4n4R94lTByd/2ImKiGuRGQC2mIR
	nJ7+j1P2ofsvLWUvLnmBVp4mncx9g0+DOhpeV9UY9wAomMU0GN1Mt0htVChDFaU+xNqSkT5VA1b
	xv7LRX67tFEBSkIp1tisq1GPYkgCh5T3w7pYfYYpOyEOmDD+FK72h5xvGhwhYhxspR3wHq/CZa7
	7OY1Hom99hd/W03S1vJdBxrpO+2UR6j94VHaUSVvo0lTMdP7CkBPSZilYXF4A6E22BskmXcOxCN
	bUixttHfsmySYzHs4EMxATkbVJKFyNH8+0TdmGE9b6TXoS6Fa+rB3S/FPWKwz9aN49+jmdMdoIM
	WtPVAu6V0oKShJPHetHDMDq4JfZ8A9ZpG0XcGugnYOvc7yraN1lNUN1WCMgp56ska5dS08QJecj
	I/3OLx9Da9TT5CuIL7iETAsugFJAGZ2IdQCQunhCY8LF6owLoD71bqDCmHJhT6xezLVcmNlVZ3y
	hTD37ED939UQUvBqujUhXRbiMzCUWQcrvnOS5FJTdHBnW6h9F7HTgdwYES6IV4oW5UyJ9vah37R
	pJnu9o60JzLEd0ERKby6ujNPfhsa1tNQhMqkZ3LMFZZqYz4qD73+4KF0zkDNKlG2Yv4=
X-Received: by 2002:a05:6512:12c5:b0:5c5:c6f5:b603 with SMTP id 2adb3069b0e04-5c5c704fd24mr1162373e87.21.1798106800885;
        Thu, 24 Dec 2026 02:06:40 -0800 (PST)
Received: from localhost.localdomain ([94.240.143.190])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5d8915a26sm21560e87.78.2026.12.24.02.06.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:06:40 -0800 (PST)
From: Svyatoslav Nikolenko <nsvatoslav515@gmail.com>
To: Xin Long <lucien.xin@gmail.com>,
	quic@lists.linux.dev,
	netdev@vger.kernel.org
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	linux-kernel@vger.kernel.org,
	Svyatoslav Nikolenko <nsvatoslav515@gmail.com>
Subject: [PATCH RFC net-next] net: quic: add initial inet_diag support
Date: Thu, 24 Dec 2026 12:06:20 +0200
Message-ID: <20261224100620.33781-1-nsvatoslav515@gmail.com>
X-Mailer: git-send-email 2.47.3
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

Add initial inet_diag support for IPPROTO_QUIC (261) in net/quic/diag.c,
implementing dump, dump_one, and get_info callbacks alongside the
autoload alias (2-261) and a hidden INET_QUIC_DIAG Kconfig option that
tracks INET_DIAG && IP_QUIC. Export the six hash helpers in
net/quic/common.c via EXPORT_SYMBOL_GPL() so quic_diag.ko can link as
a separate module.

Build- and MODPOST-tested with CONFIG_INET_QUIC_DIAG=m,
CONFIG_IP_QUIC=m, and CONFIG_INET_DIAG=y. Module metadata verified via
modinfo (alias net-pf-16-proto-4-type-2-261, license GPL, depends quic).
Not runtime-tested yet because quic_hash() and quic_unhash() are still
stubs in this tree and bind()/accept() are not wired up, leaving lhash
and chash empty.

Signed-off-by: Svyatoslav Nikolenko <nsvatoslav515@gmail.com>
---
Since the tables stay empty on this tree, I couldn't test this with
live sockets yet. I know Xin's repo is further ahead. If you want me to
rebase and test it there, just let me know which branch.

A few things I wasn't sure about:
- Should the six EXPORT_SYMBOL_GPL() lines in net/quic/common.c stay
  here, or go into the patch that adds the hash helpers?
- Is leaving .idiag_info_size at 0 okay for now since there is no
  struct quic_info yet?
- In quic_diag_lookup_one(), unbound sockets (sk_bound_dev_if == 0)
  still match when idiag_if is set. Should dump_one be stricter?
- Would you rather wait until quic_hash()/quic_unhash() land?


 net/quic/Kconfig  |   4 +
 net/quic/Makefile |   3 +
 net/quic/common.c |   6 +
 net/quic/diag.c   | 341 ++++++++++++++++++++++++++++++++++++++++++++++
 4 files changed, 354 insertions(+)
 create mode 100644 net/quic/diag.c

diff --git a/net/quic/Kconfig b/net/quic/Kconfig
index 4df97f08ad67..caf7aeba7c95 100644
--- a/net/quic/Kconfig
+++ b/net/quic/Kconfig
@@ -35,3 +35,7 @@ menuconfig IP_QUIC
 	  kernel's dynamic debugging framework.
 
 	  If in doubt, say N.
+
+config INET_QUIC_DIAG
+	depends on INET_DIAG && IP_QUIC
+	def_tristate INET_DIAG
diff --git a/net/quic/Makefile b/net/quic/Makefile
index 0f903f4a7ff1..2e94be6ba914 100644
--- a/net/quic/Makefile
+++ b/net/quic/Makefile
@@ -4,6 +4,9 @@
 #
 
 obj-$(CONFIG_IP_QUIC) += quic.o
+obj-$(CONFIG_INET_QUIC_DIAG) += quic_diag.o
 
 quic-y := common.o family.o protocol.o socket.o stream.o connid.o path.o \
 	  cong.o pnspace.o crypto.o timer.o packet.o
+
+quic_diag-y := diag.o
diff --git a/net/quic/common.c b/net/quic/common.c
index e13848f5a72d..95089ba3d802 100644
--- a/net/quic/common.c
+++ b/net/quic/common.c
@@ -36,6 +36,7 @@ u32 quic_sock_hash_size(void)
 {
 	return quic_hashinfo.chash.size;
 }
+EXPORT_SYMBOL_GPL(quic_sock_hash_size);
 
 u32 quic_sock_hash(struct net *net, union quic_addr *s, union quic_addr *d)
 {
@@ -51,16 +52,19 @@ u32 quic_sock_hash(struct net *net, union quic_addr *s, union quic_addr *d)
 
 	return hash & (quic_sock_hash_size() - 1);
 }
+EXPORT_SYMBOL_GPL(quic_sock_hash);
 
 struct quic_shash_head *quic_sock_head(u32 hash)
 {
 	return &quic_hashinfo.chash.hash[hash];
 }
+EXPORT_SYMBOL_GPL(quic_sock_head);
 
 u32 quic_listen_sock_hash_size(void)
 {
 	return quic_hashinfo.lhash.size;
 }
+EXPORT_SYMBOL_GPL(quic_listen_sock_hash_size);
 
 u32 quic_listen_sock_hash(struct net *net, u16 port)
 {
@@ -68,11 +72,13 @@ u32 quic_listen_sock_hash(struct net *net, u16 port)
 
 	return hash & (quic_listen_sock_hash_size() - 1);
 }
+EXPORT_SYMBOL_GPL(quic_listen_sock_hash);
 
 struct quic_shash_head *quic_listen_sock_head(u32 hash)
 {
 	return &quic_hashinfo.lhash.hash[hash];
 }
+EXPORT_SYMBOL_GPL(quic_listen_sock_head);
 
 struct quic_shash_head *quic_source_conn_id_head(struct net *net, u8 *scid,
 						 u32 len)
diff --git a/net/quic/diag.c b/net/quic/diag.c
new file mode 100644
index 000000000000..0f768edb82c4
--- /dev/null
+++ b/net/quic/diag.c
@@ -0,0 +1,341 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/* QUIC kernel implementation
+ *
+ * This file is part of the QUIC kernel implementation
+ *
+ * These functions implement quic diag support.
+ *
+ * Written or modified by:
+ *    Svyatoslav Nikolenko <nsvatoslav515@gmail.com>
+ */
+
+#include <linux/module.h>
+#include <linux/inet_diag.h>
+#include <linux/sock_diag.h>
+
+#include "socket.h"
+
+struct quic_diag_dump_ctx {
+	u32 slot;
+	u32 num;
+	u8 table;
+};
+
+static bool quic_diag_addr_equal(const union quic_addr *a, const union quic_addr *b)
+{
+	if (a->sa.sa_family != b->sa.sa_family)
+		return false;
+
+	if (a->sa.sa_family == AF_INET)
+		return a->v4.sin_port == b->v4.sin_port &&
+		       a->v4.sin_addr.s_addr == b->v4.sin_addr.s_addr;
+
+	if (a->sa.sa_family == AF_INET6)
+		return a->v6.sin6_port == b->v6.sin6_port &&
+		       ipv6_addr_equal(&a->v6.sin6_addr, &b->v6.sin6_addr);
+
+	return false;
+}
+
+static struct sock *quic_diag_lookup_one(struct net *net,
+					 const struct inet_diag_req_v2 *req)
+{
+	union quic_addr saddr = {}, daddr = {};
+	bool listen = !req->id.idiag_dport;
+	struct quic_shash_head *head;
+	struct hlist_nulls_node *node;
+	struct sock *sk = NULL, *tmp;
+	struct quic_path_group *paths;
+	unsigned int hash, seq;
+	bool match;
+
+	if (req->sdiag_family == AF_INET) {
+		saddr.v4.sin_family = AF_INET;
+		saddr.v4.sin_port = req->id.idiag_sport;
+		saddr.v4.sin_addr.s_addr = req->id.idiag_src[0];
+		daddr.v4.sin_family = AF_INET;
+		daddr.v4.sin_port = req->id.idiag_dport;
+		daddr.v4.sin_addr.s_addr = req->id.idiag_dst[0];
+	} else if (req->sdiag_family == AF_INET6) {
+		saddr.v6.sin6_family = AF_INET6;
+		saddr.v6.sin6_port = req->id.idiag_sport;
+		saddr.v6.sin6_addr = *(const struct in6_addr *)req->id.idiag_src;
+		daddr.v6.sin6_family = AF_INET6;
+		daddr.v6.sin6_port = req->id.idiag_dport;
+		daddr.v6.sin6_addr = *(const struct in6_addr *)req->id.idiag_dst;
+	} else {
+		return NULL;
+	}
+
+	if (listen) {
+		hash = quic_listen_sock_hash(net, ntohs(req->id.idiag_sport));
+		head = quic_listen_sock_head(hash);
+	} else {
+		hash = quic_sock_hash(net, &saddr, &daddr);
+		head = quic_sock_head(hash);
+	}
+	rcu_read_lock();
+begin:
+	sk_nulls_for_each_rcu(tmp, node, &head->head) {
+		if (net != sock_net(tmp))
+			continue;
+		if (req->id.idiag_if && tmp->sk_bound_dev_if &&
+		    tmp->sk_bound_dev_if != req->id.idiag_if)
+			continue;
+		paths = quic_paths(tmp);
+		do {
+			seq = read_seqcount_begin(&paths->path_seq);
+			match = quic_diag_addr_equal(quic_path_saddr(paths, 0), &saddr);
+			if (match && !listen)
+				match = quic_diag_addr_equal(quic_path_daddr(paths, 0),
+							     &daddr);
+		} while (read_seqcount_retry(&paths->path_seq, seq));
+
+		if (match) {
+			sk = tmp;
+			break;
+		}
+	}
+
+	if (!sk && get_nulls_value(node) != hash)
+		goto begin;
+
+	if (sk && unlikely(!refcount_inc_not_zero(&sk->sk_refcnt)))
+		sk = NULL;
+
+	rcu_read_unlock();
+	return sk;
+}
+
+static int quic_diag_dump_table(struct sk_buff *skb,
+				struct netlink_callback *cb,
+				const struct inet_diag_req_v2 *r,
+				struct net *net, bool net_admin,
+				struct quic_diag_dump_ctx *ctx,
+				bool listen)
+{
+	u32 size, slot, s_slot, num, s_num;
+	struct quic_shash_head *head;
+	struct hlist_nulls_node *node;
+	struct quic_path_group *paths;
+	union quic_addr sa, da;
+	unsigned int seq;
+	__be16 sport, dport;
+	struct sock *sk;
+	int err;
+
+	if (listen)
+		size = quic_listen_sock_hash_size();
+	else
+		size = quic_sock_hash_size();
+
+	s_slot = ctx->slot;
+	s_num = ctx->num;
+
+	for (slot = s_slot; slot < size; s_num = 0, slot++) {
+		num = 0;
+		if (listen)
+			head = quic_listen_sock_head(slot);
+		else
+			head = quic_sock_head(slot);
+
+		if (hlist_nulls_empty(&head->head))
+			continue;
+
+		spin_lock_bh(&head->lock);
+		sk_nulls_for_each(sk, node, &head->head) {
+			if (net != sock_net(sk))
+				continue;
+			if (num < s_num)
+				goto next;
+			if (!(r->idiag_states & (1 << sk->sk_state)))
+				goto next;
+			if (r->sdiag_family != AF_UNSPEC &&
+			    sk->sk_family != r->sdiag_family)
+				goto next;
+			if (r->id.idiag_sport || r->id.idiag_dport) {
+				paths = quic_paths(sk);
+				do {
+					seq = read_seqcount_begin(&paths->path_seq);
+					sa = *quic_path_saddr(paths, 0);
+					if (!listen)
+						da = *quic_path_daddr(paths, 0);
+				} while (read_seqcount_retry(&paths->path_seq, seq));
+
+				if (sa.sa.sa_family == AF_INET)
+					sport = sa.v4.sin_port;
+				else if (sa.sa.sa_family == AF_INET6)
+					sport = sa.v6.sin6_port;
+				else
+					sport = 0;
+
+				if (listen)
+					dport = 0;
+				else if (da.sa.sa_family == AF_INET)
+					dport = da.v4.sin_port;
+				else if (da.sa.sa_family == AF_INET6)
+					dport = da.v6.sin6_port;
+				else
+					dport = 0;
+
+				if ((r->id.idiag_sport && r->id.idiag_sport != sport) ||
+				    (r->id.idiag_dport && r->id.idiag_dport != dport))
+					goto next;
+			}
+			if (!inet_diag_bc_sk(cb->data, sk))
+				goto next;
+			err = inet_sk_diag_fill(sk, NULL, skb, cb, r, NLM_F_MULTI, net_admin);
+			if (err < 0) {
+				spin_unlock_bh(&head->lock);
+				ctx->slot = slot;
+				ctx->num = num;
+				return err;
+			}
+next:
+			num++;
+		}
+		spin_unlock_bh(&head->lock);
+	}
+	return 0;
+}
+
+static void quic_diag_dump(struct sk_buff *skb, struct netlink_callback *cb,
+			   const struct inet_diag_req_v2 *r)
+{
+	bool net_admin = netlink_net_capable(cb->skb, CAP_NET_ADMIN);
+	struct net *net = sock_net(skb->sk);
+	struct quic_diag_dump_ctx *ctx = (void *)cb->ctx;
+
+	BUILD_BUG_ON(sizeof(*ctx) > sizeof(cb->ctx));
+
+	if (ctx->table == 0) {
+		if (quic_diag_dump_table(skb, cb, r, net, net_admin,
+					 ctx, true) < 0)
+			return;
+		ctx->slot = 0;
+		ctx->num = 0;
+		ctx->table = 1;
+	}
+	if (ctx->table == 1) {
+		if (quic_diag_dump_table(skb, cb, r, net, net_admin,
+					 ctx, false) < 0)
+			return;
+		ctx->table = 2;
+	}
+}
+
+static int quic_diag_dump_one(struct netlink_callback *cb,
+			      const struct inet_diag_req_v2 *req)
+{
+	struct sk_buff *in_skb = cb->skb;
+	struct sock *sk = NULL;
+	struct sk_buff *rep;
+	struct net *net;
+	int err;
+
+	net = sock_net(in_skb->sk);
+	if (req->sdiag_family != AF_INET && req->sdiag_family != AF_INET6)
+		return -EINVAL;
+
+	sk = quic_diag_lookup_one(net, req);
+
+	err = -ENOENT;
+	if (!sk)
+		goto out_nosk;
+
+	err = sock_diag_check_cookie(sk, req->id.idiag_cookie);
+	if (err)
+		goto out;
+
+	err = -ENOMEM;
+	rep = nlmsg_new(nla_total_size(sizeof(struct inet_diag_msg)) +
+			inet_diag_msg_attrs_size() +
+			nla_total_size(sizeof(struct inet_diag_meminfo)) + 64,
+			GFP_KERNEL);
+	if (!rep)
+		goto out;
+
+	err = inet_sk_diag_fill(sk, NULL, rep, cb, req, 0,
+				netlink_net_capable(in_skb, CAP_NET_ADMIN));
+	if (err < 0) {
+		WARN_ON(err == -EMSGSIZE);
+		kfree_skb(rep);
+		goto out;
+	}
+	err = nlmsg_unicast(net->diag_nlsk, rep, NETLINK_CB(in_skb).portid);
+
+out:
+	if (sk)
+		sock_put(sk);
+out_nosk:
+	return err;
+}
+
+static void quic_diag_get_info(struct sock *sk, struct inet_diag_msg *r,
+			       void *info)
+{
+	struct quic_path_group *paths = quic_paths(sk);
+	bool listening = quic_is_listen(sk);
+	union quic_addr sa, da;
+	unsigned int seq;
+
+	if (listening) {
+		r->idiag_rqueue = READ_ONCE(sk->sk_ack_backlog);
+		r->idiag_wqueue = READ_ONCE(sk->sk_max_ack_backlog);
+	} else {
+		r->idiag_rqueue = sk_rmem_alloc_get(sk);
+		r->idiag_wqueue = sk_wmem_alloc_get(sk);
+	}
+
+	do {
+		seq = read_seqcount_begin(&paths->path_seq);
+		sa = *quic_path_saddr(paths, 0);
+		if (!listening)
+			da = *quic_path_daddr(paths, 0);
+	} while (read_seqcount_retry(&paths->path_seq, seq));
+
+	if (sa.sa.sa_family == AF_INET) {
+		r->id.idiag_sport = sa.v4.sin_port;
+		memset(&r->id.idiag_src, 0, sizeof(r->id.idiag_src));
+		r->id.idiag_src[0] = sa.v4.sin_addr.s_addr;
+	} else if (sa.sa.sa_family == AF_INET6) {
+		r->id.idiag_sport = sa.v6.sin6_port;
+		*(struct in6_addr *)r->id.idiag_src = sa.v6.sin6_addr;
+	}
+
+	if (!listening) {
+		if (da.sa.sa_family == AF_INET) {
+			r->id.idiag_dport = da.v4.sin_port;
+			memset(&r->id.idiag_dst, 0, sizeof(r->id.idiag_dst));
+			r->id.idiag_dst[0] = da.v4.sin_addr.s_addr;
+		} else if (da.sa.sa_family == AF_INET6) {
+			r->id.idiag_dport = da.v6.sin6_port;
+			*(struct in6_addr *)r->id.idiag_dst = da.v6.sin6_addr;
+		}
+	}
+}
+
+static const struct inet_diag_handler quic_diag_handler = {
+	.owner = THIS_MODULE,
+	.dump = quic_diag_dump,
+	.dump_one = quic_diag_dump_one,
+	.idiag_get_info = quic_diag_get_info,
+	.idiag_type = IPPROTO_QUIC,
+	.idiag_info_size = 0,
+};
+
+static int __init quic_diag_init(void)
+{
+	return inet_diag_register(&quic_diag_handler);
+}
+
+static void __exit quic_diag_exit(void)
+{
+	inet_diag_unregister(&quic_diag_handler);
+}
+
+module_init(quic_diag_init);
+module_exit(quic_diag_exit);
+MODULE_LICENSE("GPL");
+MODULE_DESCRIPTION("QUIC socket monitoring via SOCK_DIAG");
+MODULE_ALIAS_NET_PF_PROTO_TYPE(PF_NETLINK, NETLINK_SOCK_DIAG, 2-261);
-- 
2.47.3

