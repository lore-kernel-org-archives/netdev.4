Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016162;
	b=EKFOadJ26pqpVy6wkFYAxKmCUkCRgAYyGlExXD5X3TQknF0sIo5l/rgyWULLyIfaHzTc
	 /9GzqRyc0xLS/AjmcXQQhrfTFi4mHb53ZO+cHQAgWxnv2BsIXhU6+bSW9ZdRPAavxrYmf
	 +6LLt0yl6ceV6D1yALeQbfquBdJqpeHAin1KjMt3V+pnBiKYCHV5fp60fl4A2/R0aN2fa
	 RwQgVoS3FBZH1DR3Gkn06YB1nBe9nfxk4qoa6G8l0Byjnf/Swbt+qD1s9P8ChacejAaSN
	 FqxXylvGhtCx21YQEm1IQ3FmVbFbzlIoRjmzlTt189DoVyYQrELRRm7KNimoi1pXLSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=pe4f2Wny3sRofnX/r3OwyYov+fs/k/UTgy/t1CF3SxM=;
	b=URwBjkAbC6pk2tPHgFWOkGD+L7jtZbmcilVQxpVDXPSjeKqzpgF64I1WsYH5+mhISQAI
	 1rdMkeZCS51jwwoqDByi6MjvI9+bIRoIGHf5upUFCxXkeFI6Go2VEbrbT0sZ5LrlR8cBR
	 Hq85Yx9apFfFQ24wD9gSywOcPRx+lnHFfujrC7uswsLHogvoH4o1F81Kj34XEZ6o7ZwPX
	 jY4RX+lASVaQbDvH4CkVoyHtqNLhkIk4+gqKgNoCUOj5B5R2WActWQjp9TU3LoDROmoTT
	 OEEnqA+Yh4PTBhMx5ss9ViaJ60MVg0xUSCHt23UVCt2oYp4tgfSu16OdgD//9ZwUm1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B1rGNEsB;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A948C606A33D
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 08:56:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A948C606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B1rGNEsB
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38acbc73b74so1878079eec.0
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 00:56:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798016161; x=1798620961; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pe4f2Wny3sRofnX/r3OwyYov+fs/k/UTgy/t1CF3SxM=;
        b=B1rGNEsBY+EOsfog24Ic1IoTJOIMgDrWkSbiPgH9L7j/PyD67U3ycSMylpLk9eMSXX
         RGq+Xsrl7BSub3QbvY2rFYNQukqtPErk+tGD2CA7YnqUoQk4icrnXRLIRRWDbqghihau
         FP8vRuksI1WwtRy9g+LSANP4i9pet9iXaH6MdcQrKmKSQmX/gOzg/mIRqys1kmO6p8X7
         OHU5WIDXA4uppR1UgCy+3kbqR1iIdiyz66LgitTGLgST23bdIOXgWVTQXPSg+7PBpXdS
         oSy082pjl+hu36aV7iSRrH8MoZbmoKjk623vMbfoNnBrO6WtVh5Z3nIdqmckj7h1D0zF
         y2zA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798016161; x=1798620961;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pe4f2Wny3sRofnX/r3OwyYov+fs/k/UTgy/t1CF3SxM=;
        b=MaAE9kxaRrxfjCiKKOFVDqDaPaMTHXg+5E34ZNk/EIas8Gs5LRmx/QY/1FfRwOh7sz
         7w+t5X9gAQxIylKfuHdN3uu+njz2SJOJEW0Y4A0zKIamB6mMhQj00uHuJXDX76ALik4K
         f8fuuNzj4T83o4gv/cslZiGrtFT0ASa5AoGIZfESzQ5fskztha6ygzY3lR6JkUw3Vg6C
         n3x9X5drknQOSWZtBSosd2IjLsT8k1B1G542JFn1f+PMjW+yooOvrdgxpGn2ZAoqAV07
         uChNhZCJ9Zxt0gBuoczf1w5UxauoBLwYf3JY5rAGJU0XRNW5pn7/2glHUZnDManQmydB
         X8UA==
X-Gm-Message-State: AB4q+uHf7+GvUfW2kVbscSnO9hA18U3wi/tA5qHzhQ/q6kTXKV74NJtJ
	u+UIDaFdGWt5tiJMG3rq9YTex9VGoH5Iv3Fbps1tJ2B4IlAg0eApYsA22w170BmD
X-Gm-Gg: AZFdTZftFuKSSj3MFPaPa7IN8iRaCIu3GJw8wArCfTxs29i2WwD+MqCkqH3QoHFT7E2
	YFokCeMNCMpMPVDD948v59Vq6W0lDx2Y1gPdL/GILJYxt0WNMJANsVD/xfizttN0lL72nbIhVta
	i+Qc4h/ciBTCJToU8eHdmk/USL0jqNnXfU43LHNVxGqi+TV8S1ML4hu5t31jfH8eUuTdN5e09Ty
	6Ji0qrINMlgg/JcnjvsjMllE0cprKnU5hbh5h0EhLtWXm2EwzVlWyN+378nYygN9JLhJjYJ701P
	OZzyvpyHNRsmDH38IJBvk/cAK+JvAIfpxqbEM31YMUq8mZCwUqjXru+mvvCQ/5ZhxZPTpZKyI2I
	NVatbmCwgG2ue4StcsaYOk9qEDDRfTls5LsYBR/EBhKtb9/gSDest9S/XdoN+Z6uKovdADZdU0V
	8lYk41so01237ZBiBVUoPjH7mckKZZ4atEVONgnhrpwETb8LNOkuhR1oO6WJjUtNPIKcbHC/kRY
	KCfhc2iXFoaRaHr6acV2MMtlz0pWs3i7SJpzPd8lIonTzuq6G2tVN8QSxitneAxTyNbGqpxmrKT
	tydYkJZ7nERjquVdc42ndWvc5kefnZN4MkPVlgr1y40hf+gN9lmf1AEEvLpgTwGId7793B7ImG9
	J5I9FanWr4sMl1lg0ub6/wB+ujSpx7QJB0qGE1g947/Tf
X-Received: by 2002:a05:7300:7b8a:b0:386:9e9c:867 with SMTP id 5a478bee46e88-38b2795e64dmr7678094eec.10.1798016160461;
        Wed, 23 Dec 2026 00:56:00 -0800 (PST)
Received: from DESKTOP-TQQQPP3 ([211.226.111.4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38bfd67a38asm14080531eec.3.2026.12.23.00.55.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:56:00 -0800 (PST)
From: soovwv <soovwv@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org
Subject: [PATCH net] pptp: make the call id table per network namespace
Date: Wed, 23 Dec 2026 17:55:11 +0900
Message-ID: <20261223085511.72263-1-soovwv@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.2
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

The PPTP driver keeps a single call id table, callid_sock[] with
callid_bitmap, for the whole system. Sockets of every network namespace
are added to it, and none of its users looks at the namespace:

 - pptp_rcv() calls lookup_chan() with the call id and the source
   address of the GRE packet only. A packet received in one namespace
   is delivered to a PPTP socket of another one when both match.
 - add_chan() refuses a call id that is bound in any namespace, so
   bind() answers -EBUSY across namespaces.
 - lookup_chan_dst() makes connect() answer -EALREADY when another
   namespace has a session with the same peer address and call id.

A process with CAP_NET_RAW in its own network namespace can use this to
find the call id of a session in another namespace and to pass frames
to it, which can disrupt the session.

Give each network namespace its own table. The bitmap and the socket
slots move into one object, struct pptp_call_table, that is published
through a single RCU pointer in the per namespace data, so a reader
that sees the table sees both. lookup_chan() uses the namespace of the
receiving device; add_chan(), del_chan() and lookup_chan_dst() use the
socket's namespace. The object is about 520 KiB, so a namespace gets it
on its first bind() and namespaces that never use PPTP only carry a
pointer and the call id cursor. add_chan() allocates it before taking
chan_lock and installs it under the lock; when another bind() in the
same namespace was faster, the unused copy is freed. No global lock is
held across the allocation, so a slow one does not hold up other
namespaces.
The allocation is charged to the caller's memory cgroup and freed with
kvfree_rcu() when the namespace goes away. bind() now reports -ENOMEM
when the table cannot be allocated.

del_chan() used to clear slot 0 for a socket that was never bound. It
now only clears the slot that holds the socket.

I led this work and used an AI coding assistant as a tool, including for
research, coding and translation.

Tested in a QEMU guest on the base commit of this patch, with KASAN and
lockdep. Between the initial network namespace and one made by
unshare(), cross-namespace delivery, -EBUSY and -EALREADY happen
without this patch and do not happen with it (3 runs each). Conflicts
inside one namespace still answer -EBUSY and -EALREADY. Eight threads
doing the first bind() of a new namespace at once got eight different
call ids in 300 of 300 namespaces (3 runs).

Fixes: 00959ade36ac ("PPTP: PPP over IPv4 (Point-to-Point Tunneling Protocol)")
Signed-off-by: soovwv <soovwv@gmail.com>
---
A reproducer is available and can be sent privately to the maintainers.

 drivers/net/ppp/pptp.c | 139 +++++++++++++++++++++++++++++++----------
 1 file changed, 106 insertions(+), 33 deletions(-)

diff --git a/drivers/net/ppp/pptp.c b/drivers/net/ppp/pptp.c
index a797a06..9371978 100644
--- a/drivers/net/ppp/pptp.c
+++ b/drivers/net/ppp/pptp.c
@@ -34,6 +34,8 @@
 #include <net/route.h>
 #include <net/gre.h>
 #include <net/pptp.h>
+#include <net/net_namespace.h>
+#include <net/netns/generic.h>
 
 #include <linux/uaccess.h>
 
@@ -41,8 +43,18 @@
 
 #define MAX_CALLID 65535
 
-static DECLARE_BITMAP(callid_bitmap, MAX_CALLID + 1);
-static struct pppox_sock __rcu **callid_sock;
+struct pptp_call_table {
+	struct rcu_head rcu;
+	DECLARE_BITMAP(bitmap, MAX_CALLID + 1);
+	struct pppox_sock __rcu *sock[MAX_CALLID + 1];
+};
+
+struct pptp_net {
+	struct pptp_call_table __rcu *table;
+	int last_call_id;
+};
+
+static unsigned int pptp_net_id __read_mostly;
 
 static DEFINE_SPINLOCK(chan_lock);
 
@@ -50,13 +62,17 @@ static struct proto pptp_sk_proto __read_mostly;
 static const struct ppp_channel_ops pptp_chan_ops;
 static const struct proto_ops pptp_ops;
 
-static struct pppox_sock *lookup_chan(u16 call_id, __be32 s_addr)
+static struct pppox_sock *lookup_chan(struct net *net, u16 call_id,
+				      __be32 s_addr)
 {
+	struct pptp_net *pn = net_generic(net, pptp_net_id);
+	struct pptp_call_table *t;
 	struct pppox_sock *sock;
 	struct pptp_opt *opt;
 
 	rcu_read_lock();
-	sock = rcu_dereference(callid_sock[call_id]);
+	t = rcu_dereference(pn->table);
+	sock = t ? rcu_dereference(t->sock[call_id]) : NULL;
 	if (sock) {
 		opt = &sock->proto.pptp;
 		if (opt->dst_addr.sin_addr.s_addr != s_addr)
@@ -69,16 +85,23 @@ static struct pppox_sock *lookup_chan(u16 call_id, __be32 s_addr)
 	return sock;
 }
 
-static int lookup_chan_dst(u16 call_id, __be32 d_addr)
+static int lookup_chan_dst(struct net *net, u16 call_id, __be32 d_addr)
 {
+	struct pptp_net *pn = net_generic(net, pptp_net_id);
+	struct pptp_call_table *t;
 	struct pppox_sock *sock;
 	struct pptp_opt *opt;
 	int i;
 
 	rcu_read_lock();
+	t = rcu_dereference(pn->table);
+	if (!t) {
+		rcu_read_unlock();
+		return 0;
+	}
 	i = 1;
-	for_each_set_bit_from(i, callid_bitmap, MAX_CALLID) {
-		sock = rcu_dereference(callid_sock[i]);
+	for_each_set_bit_from(i, t->bitmap, MAX_CALLID) {
+		sock = rcu_dereference(t->sock[i]);
 		if (!sock)
 			continue;
 		opt = &sock->proto.pptp;
@@ -94,38 +117,67 @@ static int lookup_chan_dst(u16 call_id, __be32 d_addr)
 static int add_chan(struct pppox_sock *sock,
 		    struct pptp_addr *sa)
 {
-	static int call_id;
+	struct net *net = sock_net(&sock->sk);
+	struct pptp_net *pn = net_generic(net, pptp_net_id);
+	struct pptp_call_table *t, *new = NULL;
+	int err = -EBUSY;
+	int call_id;
+
+	/*
+	 * The table is large, so a namespace only gets it on its first bind.
+	 * It is allocated before chan_lock is taken, and dropped again if
+	 * another bind in the same namespace installed one in the meantime.
+	 */
+	if (!rcu_access_pointer(pn->table)) {
+		new = kvzalloc_obj(*new, GFP_KERNEL_ACCOUNT);
+		if (!new)
+			return -ENOMEM;
+	}
 
 	spin_lock(&chan_lock);
+	t = rcu_dereference_protected(pn->table, lockdep_is_held(&chan_lock));
+	if (!t) {
+		t = new;
+		new = NULL;
+		rcu_assign_pointer(pn->table, t);
+	}
 	if (!sa->call_id)	{
-		call_id = find_next_zero_bit(callid_bitmap, MAX_CALLID, call_id + 1);
+		call_id = find_next_zero_bit(t->bitmap, MAX_CALLID,
+					     pn->last_call_id + 1);
 		if (call_id == MAX_CALLID) {
-			call_id = find_next_zero_bit(callid_bitmap, MAX_CALLID, 1);
+			call_id = find_next_zero_bit(t->bitmap, MAX_CALLID, 1);
 			if (call_id == MAX_CALLID)
-				goto out_err;
+				goto out;
 		}
+		pn->last_call_id = call_id;
 		sa->call_id = call_id;
-	} else if (test_bit(sa->call_id, callid_bitmap)) {
-		goto out_err;
+	} else if (test_bit(sa->call_id, t->bitmap)) {
+		goto out;
 	}
 
 	sock->proto.pptp.src_addr = *sa;
-	set_bit(sa->call_id, callid_bitmap);
-	rcu_assign_pointer(callid_sock[sa->call_id], sock);
-	spin_unlock(&chan_lock);
-
-	return 0;
-
-out_err:
+	set_bit(sa->call_id, t->bitmap);
+	rcu_assign_pointer(t->sock[sa->call_id], sock);
+	err = 0;
+out:
 	spin_unlock(&chan_lock);
-	return -1;
+	kvfree(new);
+	return err;
 }
 
 static void del_chan(struct pppox_sock *sock)
 {
+	struct pptp_net *pn = net_generic(sock_net(&sock->sk), pptp_net_id);
+	u16 call_id = sock->proto.pptp.src_addr.call_id;
+	struct pptp_call_table *t;
+
 	spin_lock(&chan_lock);
-	clear_bit(sock->proto.pptp.src_addr.call_id, callid_bitmap);
-	RCU_INIT_POINTER(callid_sock[sock->proto.pptp.src_addr.call_id], NULL);
+	t = rcu_dereference_protected(pn->table, lockdep_is_held(&chan_lock));
+	/* A socket that was never bound has no slot, and maybe no table. */
+	if (t && rcu_access_pointer(t->sock[call_id]) == sock) {
+		clear_bit(call_id, t->bitmap);
+		RCU_INIT_POINTER(t->sock[call_id], NULL);
+	}
 	spin_unlock(&chan_lock);
 }
 
@@ -368,7 +420,8 @@ static int pptp_rcv(struct sk_buff *skb)
 		/* if invalid, discard this packet */
 		goto drop;
 
-	po = lookup_chan(ntohs(header->call_id), iph->saddr);
+	po = lookup_chan(dev_net(skb->dev), ntohs(header->call_id),
+			 iph->saddr);
 	if (po) {
 		skb_dst_drop(skb);
 		nf_reset_ct(skb);
@@ -402,9 +455,8 @@ static int pptp_bind(struct socket *sock, struct sockaddr_unsized *uservaddr,
 		goto out;
 	}
 
-	if (add_chan(po, &sp->sa_addr.pptp))
-		error = -EBUSY;
-	else
+	error = add_chan(po, &sp->sa_addr.pptp);
+	if (!error)
 		sk->sk_state |= PPPOX_BOUND;
 
 out:
@@ -429,7 +481,8 @@ static int pptp_connect(struct socket *sock, struct sockaddr_unsized *uservaddr,
 	if (sp->sa_protocol != PX_PROTO_PPTP)
 		return -EINVAL;
 
-	if (lookup_chan_dst(sp->sa_addr.pptp.call_id, sp->sa_addr.pptp.sin_addr.s_addr))
+	if (lookup_chan_dst(sock_net(sk), sp->sa_addr.pptp.call_id,
+			    sp->sa_addr.pptp.sin_addr.s_addr))
 		return -EALREADY;
 
 	lock_sock(sk);
@@ -644,14 +697,34 @@ static const struct gre_protocol gre_pptp_protocol = {
 	.handler = pptp_rcv,
 };
 
+static void __net_exit pptp_exit_net(struct net *net)
+{
+	struct pptp_net *pn = net_generic(net, pptp_net_id);
+	struct pptp_call_table *t;
+
+	/* Sockets hold a reference on their namespace: all slots are empty. */
+	t = rcu_dereference_protected(pn->table, 1);
+	if (!t)
+		return;
+
+	RCU_INIT_POINTER(pn->table, NULL);
+	kvfree_rcu(t, rcu);
+}
+
+static struct pernet_operations pptp_net_ops = {
+	.exit = pptp_exit_net,
+	.id   = &pptp_net_id,
+	.size = sizeof(struct pptp_net),
+};
+
 static int __init pptp_init_module(void)
 {
 	int err = 0;
 	pr_info("PPTP driver version " PPTP_DRIVER_VERSION "\n");
 
-	callid_sock = vzalloc(array_size(sizeof(void *), (MAX_CALLID + 1)));
-	if (!callid_sock)
-		return -ENOMEM;
+	err = register_pernet_subsys(&pptp_net_ops);
+	if (err)
+		return err;
 
 	err = gre_add_protocol(&gre_pptp_protocol, GREPROTO_PPTP);
 	if (err) {
@@ -678,7 +751,7 @@ out_unregister_sk_proto:
 out_gre_del_protocol:
 	gre_del_protocol(&gre_pptp_protocol, GREPROTO_PPTP);
 out_mem_free:
-	vfree(callid_sock);
+	unregister_pernet_subsys(&pptp_net_ops);
 
 	return err;
 }
@@ -688,7 +761,7 @@ static void __exit pptp_exit_module(void)
 	unregister_pppox_proto(PX_PROTO_PPTP);
 	proto_unregister(&pptp_sk_proto);
 	gre_del_protocol(&gre_pptp_protocol, GREPROTO_PPTP);
-	vfree(callid_sock);
+	unregister_pernet_subsys(&pptp_net_ops);
 }
 
 module_init(pptp_init_module);

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
