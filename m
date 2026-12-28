Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798479201;
	b=y3Clbsx/TgEcOQAXZA3/Ym+UQ1nRkLyuagGeNx6IfAPr2NZo0IFujHWXpGyAPAQVZAF4
	 jMxZCi91rqWRg7ZfjsZlfCf6ZtKAxIJJg5JL0KLdtsaStg3pKv/hm4M49zAcuMQ6Sn03Y
	 WMTslgYipYRPuUudt6PGvBpFelBWe35TqW3OSMegH2wsjU0ClQ4uDNkFJHmu3Vb0vKj06
	 zgs5EqPNtL1/XyG8KKRDfJlT3et5RYPDCYbpFZa/yT9zn/00E6v/T9coWAHeisvtXt/6l
	 mbZ1q4YFJNn1E4sRSJaeimCa0XU5ShUucQTRDGBZFtTpz9+N9bRSQwc/HOowe6wnKgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479201;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=2k2RjH6vc+5Gg1wRBDERVgEhvXEgyZW1bqGWIVHsBB0=;
	b=AkYuvZzIb4lLsAKb1MGO49n076c16PE8dIZiWpbd20LOjkgkBjNOA8pqT3CCtltQKUAN
	 0StgcQ8/tSZVLE9WFodTkWy7bceNz+L37xeQrLTC4CKmA9n/IN0F46CfkuFaPdM0EDJO6
	 IXNb2cvGGKEAnb51hNbPyUSH3APdepdcFeaOMC4bQBR0H6HN29SzfbdMBExeu1kz6hpwG
	 QWdn6K1thEfw3S6dMEH6BbB/bJZmTtgCRWykY/AxyVx56s54mgZA1b+SC2aQuJtl/tndS
	 ijc/oQOX8Wb0MQrXZg40NgYu7QVvq/35J5IelIevApyRsMWjmMN7bL3sT2L/k6L+CbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UfnFpuvK;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C586606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 17:33:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C586606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UfnFpuvK
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38af265f23cso12152048eec.1
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 09:33:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798479199; x=1799083999; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2k2RjH6vc+5Gg1wRBDERVgEhvXEgyZW1bqGWIVHsBB0=;
        b=UfnFpuvKI3hqwPznkXSlxcHBpS9USemTSvhchXZgT6nW3fpXLGtCUaVP67jVXD6edW
         4yqmERSauhqr0wOy0McgTPo0iQTwCOq1hyHTpBy1N2XPg7n/ElCZvXHu/sfLBzroPaKU
         Q/p6luHKsbQVu5i892+vcYu77//4fxsEtUuqmOltQSJle3ZL8YJKYkc84CxEKar+C/CK
         KFGzqo5HIrQ9RqWuOkThKeZkh2W3VA84VjMlXgEEv2G02H5d9zjvGUM47jQcwDISbQCF
         5tOFuYV32aOArZjDlzMy+dchHaU1g7urHYFhATJrhzvk6MRsl8hIRSbEFwhMQ5lDNNc1
         3EUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798479199; x=1799083999;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2k2RjH6vc+5Gg1wRBDERVgEhvXEgyZW1bqGWIVHsBB0=;
        b=doIfEkBsG+nSNGYAufqM7G749pbuc9fmTHItltx61VgvhcjaROsyUQXmPXuGVmkEGq
         uurg6ykLDC+/M5CCZ8Tv08UD2LB+E25/d63+OJD8Xp6YsxrHTvqdxyH+1GT8EWz6YQIU
         6doNt0EWHlx5mt95u35RDQn6yXzTtGwoRkttfLWHwMDiqKuiX6tOW7KaYS0zVJXu87CV
         Dkpj5sYKV6M1jlg+sJv8KZi6cRgoviKnsFaAGab3ZTRMT6zqjEMlo7yHWt71fchxSaWf
         poVvVXxrWr/65fvCyJci+h5ErloA+qB3x4mSE/WSlSrLHlPN7LsxZzfe6oNldu9StTp8
         CzrA==
X-Gm-Message-State: AB4q+uF4/obu7LAKkxtjKdwsDpBUllKMxN1YaDwG9Jvj52A8lu1ifiIo
	MqRGUxANMIhX3oMHyTdGKpFGCW189Mm3/r9YhbrFeZxYXTnSqN0ffoKW
X-Gm-Gg: AZFdTZehg7plj5rUfTUdqn78gl4BhhB9nuieAVtXhWzB3/hdZsyOrCwFkbBvM8BVn+t
	3NlT57F/4SYKLIWOgAroDrh2tk/U6bbsiGv4e9+VzquCFWjHp0DHRq7ygbvGDLgO5v1RasLs/69
	yF6XtU7amFbI8VjNuu7VBtc6kO+fMHkSHXZ9p1OWQoFFdxSHsr6TJaw2Vzf0tYD1ce3MJ+b3V9z
	BFxuidaPrSNjbCMu60n4j3wyIhjEcIAnu5r6kLwLmY7/ACFd0T2vlLdlf7zPxLFoHONWH0l+766
	/Z+1/IE7306TsHYlleyhNOb3CpFIWQmZrJx+j1pWyRbxSJ+7klyw+w0UElQDknsleKF1hLvY9h7
	ygBmQ2mXZ30WTeL6lyPgBOJAqAqg+ARDt70eQWfzkSnQIDx5UUe/t/3QuYfDt1fG4lQsmYMTnVY
	8VEU/fv2A0YsimngAf7oCxNdb2jJym5nyo4mke2zgyluX70e9Kev+71x8XFShBjMYKa4QQYOC2t
	GO138QYsJbCmCYm+11ZziR3yV77P+Lv57dVZ90vp04h8Ld3CDvQfjPW+zheKiP4yIQo1iC8krBf
	m1y19EsYcjHZc6EKY9rXa6DuneXlayf9l2m6sjfb7qg9358bkjydaezt/H4Dh0ZLGrLAg/1PQpo
	2a/jBrzNl2TVVbsjDI4f3QZuddsuZLyTy1cScJ2fLJUd7
X-Received: by 2002:a05:7300:a90c:b0:386:9f89:aa80 with SMTP id 5a478bee46e88-38b142e5dacmr31742411eec.0.1798479199166;
        Mon, 28 Dec 2026 09:33:19 -0800 (PST)
Received: from DESKTOP-TQQQPP3 ([211.226.111.4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c078a3dsm33345390eec.26.2026.12.28.09.33.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:33:18 -0800 (PST)
From: GeunSoo Son <soovwv@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	linux-ppp@vger.kernel.org,
	Qingfang Deng <qingfang.deng@linux.dev>
Subject: [PATCH net v3] pptp: make the call id table per network namespace
Date: Tue, 29 Dec 2026 02:33:04 +0900
Message-ID: <20261228173304.999441-1-soovwv@gmail.com>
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

The PPTP driver keeps one call id table, callid_sock[] with
callid_bitmap, for all network namespaces, and none of its users checks
the namespace:

 - pptp_rcv() looks a socket up by call id and source address only, so a
   GRE packet received in one namespace can reach a PPTP socket of
   another one.
 - bind() fails with -EBUSY when another namespace uses the call id.
 - connect() fails with -EALREADY when another namespace has a session
   with the same peer address and call id.

The transmit path has used the namespace of the socket since commit
08252b32311c ("pptp: lookup route with the proper net namespace"), and
PPPoE, GRE and L2TP already do their lookups per namespace.

A process that has CAP_NET_RAW in its own network namespace and knows
the call id and peer address of a session in another namespace can pass
frames to that session and disrupt it, even when there is no network
path between the two namespaces. Calling bind() and connect() needs no
capability.

Keep the bound sockets in an XArray per namespace. The receive path uses
the namespace of the receiving device; bind(), connect() and release()
use that of the socket. A socket no longer gets GRE packets that arrive
in another namespace. The XArray also finds a free call id when bind()
is given 0, so the array, the bitmap and chan_lock go away.

bind() now allocates XArray nodes and can fail with -ENOMEM.
add_chan() tests for err < 0 because xa_alloc_cyclic() returned 1 after
a wrap before commit 4c97a17a252b ("xarray: make xa_alloc_cyclic()
return 0 on all success cases"). connect() now also sees a socket bound
to call id 65535; the old loop stopped one before it.

I led this work and used an AI coding assistant as a tool for research,
code, tests and text. The bug was found with it, by searching the socket
families for missing namespace checks. Test programs confirmed it on
mainline, with no kernel change and no error injection.

With this patch the same programs no longer show the problem on a kernel
with KASAN and lockdep. The kernel selftests have no PPTP test, and I
did not run the other selftests.

Fixes: 00959ade36ac ("PPTP: PPP over IPv4 (Point-to-Point Tunneling Protocol)")
Signed-off-by: GeunSoo Son <soovwv@gmail.com>
---
v3:
 - don't erase index 0 of the XArray when a socket that was never bound
   is closed; XA_FLAGS_ALLOC1 reserves it (sashiko review of v2). In my
   tests this did not lead to a wrong call id.
v2: https://lore.kernel.org/netdev/20261224154936.323616-1-soovwv@gmail.com/
 - XArray per namespace instead of a 64K array, as discussed with
   Qingfang Deng; this also removes the 520 KiB allocation that the
   sashiko.dev review of v1 commented on
 - use my real name, as requested by Qingfang Deng
v1: https://lore.kernel.org/netdev/20261223085511.72263-1-soovwv@gmail.com/

Tested on the base commit with KASAN and lockdep: packets no longer
cross between two namespaces, and bind() and connect() no longer fail
because of the other namespace. Filling the automatic call id range, 40
seconds of bind() and close() under GRE traffic, and bind() failures
from failslab gave no warning. A build that prints index 0 shows that
closing an unbound socket clears it with v2 and leaves it with v3.

I did not repeat the other tests and timings listed in v2, because only
del_chan() has changed since then.

The review of v2 also lists older issues in pptp_connect(), such as two
connect() calls at the same time both passing the -EALREADY check. The
unpatched driver has them too, so I left them out of this fix.

A sender that has a route to the session and can spoof the peer address
can still pass frames to it; PPTP has no authentication for that.

A reproducer is available and can be sent privately to the maintainers.

 drivers/net/ppp/pptp.c | 139 ++++++++++++++++++++++++++---------------
 1 file changed, 87 insertions(+), 52 deletions(-)

diff --git a/drivers/net/ppp/pptp.c b/drivers/net/ppp/pptp.c
index a797a06..9540419 100644
--- a/drivers/net/ppp/pptp.c
+++ b/drivers/net/ppp/pptp.c
@@ -13,7 +13,6 @@
 #include <linux/netdevice.h>
 #include <linux/net.h>
 #include <linux/skbuff.h>
-#include <linux/vmalloc.h>
 #include <linux/init.h>
 #include <linux/ppp_channel.h>
 #include <linux/ppp_defs.h>
@@ -25,7 +24,7 @@
 #include <linux/ip.h>
 #include <linux/rcupdate.h>
 #include <linux/security.h>
-#include <linux/spinlock.h>
+#include <linux/xarray.h>
 
 #include <net/sock.h>
 #include <net/protocol.h>
@@ -34,6 +33,8 @@
 #include <net/route.h>
 #include <net/gre.h>
 #include <net/pptp.h>
+#include <net/net_namespace.h>
+#include <net/netns/generic.h>
 
 #include <linux/uaccess.h>
 
@@ -41,22 +42,33 @@
 
 #define MAX_CALLID 65535
 
-static DECLARE_BITMAP(callid_bitmap, MAX_CALLID + 1);
-static struct pppox_sock __rcu **callid_sock;
+static unsigned int pptp_net_id __read_mostly;
 
-static DEFINE_SPINLOCK(chan_lock);
+struct pptp_net {
+	/* bound sockets, indexed by local call id */
+	struct xarray chans;
+	/* where the search for a free call id starts */
+	u32 next_call_id;
+};
 
 static struct proto pptp_sk_proto __read_mostly;
 static const struct ppp_channel_ops pptp_chan_ops;
 static const struct proto_ops pptp_ops;
 
-static struct pppox_sock *lookup_chan(u16 call_id, __be32 s_addr)
+static struct pptp_net *pptp_pernet(struct net *net)
+{
+	return net_generic(net, pptp_net_id);
+}
+
+static struct pppox_sock *lookup_chan(struct net *net, u16 call_id,
+				      __be32 s_addr)
 {
+	struct pptp_net *pn = pptp_pernet(net);
 	struct pppox_sock *sock;
 	struct pptp_opt *opt;
 
 	rcu_read_lock();
-	sock = rcu_dereference(callid_sock[call_id]);
+	sock = xa_load(&pn->chans, call_id);
 	if (sock) {
 		opt = &sock->proto.pptp;
 		if (opt->dst_addr.sin_addr.s_addr != s_addr)
@@ -69,64 +81,62 @@ static struct pppox_sock *lookup_chan(u16 call_id, __be32 s_addr)
 	return sock;
 }
 
-static int lookup_chan_dst(u16 call_id, __be32 d_addr)
+static bool lookup_chan_dst(struct net *net, u16 call_id, __be32 d_addr)
 {
+	struct pptp_net *pn = pptp_pernet(net);
+	XA_STATE(xas, &pn->chans, 0);
 	struct pppox_sock *sock;
 	struct pptp_opt *opt;
-	int i;
+	bool found = false;
 
 	rcu_read_lock();
-	i = 1;
-	for_each_set_bit_from(i, callid_bitmap, MAX_CALLID) {
-		sock = rcu_dereference(callid_sock[i]);
-		if (!sock)
+	xas_for_each(&xas, sock, MAX_CALLID) {
+		if (xas_retry(&xas, sock))
 			continue;
 		opt = &sock->proto.pptp;
 		if (opt->dst_addr.call_id == call_id &&
-			  opt->dst_addr.sin_addr.s_addr == d_addr)
+		    opt->dst_addr.sin_addr.s_addr == d_addr) {
+			found = true;
 			break;
+		}
 	}
 	rcu_read_unlock();
 
-	return i < MAX_CALLID;
+	return found;
 }
 
+/* Returns 0, -EBUSY when the call id is taken or none is free, or -ENOMEM. */
 static int add_chan(struct pppox_sock *sock,
 		    struct pptp_addr *sa)
 {
-	static int call_id;
-
-	spin_lock(&chan_lock);
-	if (!sa->call_id)	{
-		call_id = find_next_zero_bit(callid_bitmap, MAX_CALLID, call_id + 1);
-		if (call_id == MAX_CALLID) {
-			call_id = find_next_zero_bit(callid_bitmap, MAX_CALLID, 1);
-			if (call_id == MAX_CALLID)
-				goto out_err;
-		}
-		sa->call_id = call_id;
-	} else if (test_bit(sa->call_id, callid_bitmap)) {
-		goto out_err;
-	}
+	struct pptp_net *pn = pptp_pernet(sock_net(&sock->sk));
+	u32 call_id = sa->call_id;
+	int err;
 
+	if (call_id)
+		err = xa_insert(&pn->chans, call_id, sock, GFP_KERNEL);
+	else
+		/* MAX_CALLID itself is only bound on request */
+		err = xa_alloc_cyclic(&pn->chans, &call_id, sock,
+				      XA_LIMIT(1, MAX_CALLID - 1),
+				      &pn->next_call_id, GFP_KERNEL);
+	if (err < 0)
+		return err;
+
+	sa->call_id = call_id;
 	sock->proto.pptp.src_addr = *sa;
-	set_bit(sa->call_id, callid_bitmap);
-	rcu_assign_pointer(callid_sock[sa->call_id], sock);
-	spin_unlock(&chan_lock);
 
 	return 0;
-
-out_err:
-	spin_unlock(&chan_lock);
-	return -1;
 }
 
 static void del_chan(struct pppox_sock *sock)
 {
-	spin_lock(&chan_lock);
-	clear_bit(sock->proto.pptp.src_addr.call_id, callid_bitmap);
-	RCU_INIT_POINTER(callid_sock[sock->proto.pptp.src_addr.call_id], NULL);
-	spin_unlock(&chan_lock);
+	struct pptp_net *pn = pptp_pernet(sock_net(&sock->sk));
+	u16 call_id = sock->proto.pptp.src_addr.call_id;
+
+	/* 0 if the socket was never bound; XA_FLAGS_ALLOC1 reserves index 0 */
+	if (call_id)
+		xa_erase(&pn->chans, call_id);
 }
 
 static struct rtable *pptp_route_output(const struct pppox_sock *po,
@@ -368,7 +378,8 @@ static int pptp_rcv(struct sk_buff *skb)
 		/* if invalid, discard this packet */
 		goto drop;
 
-	po = lookup_chan(ntohs(header->call_id), iph->saddr);
+	po = lookup_chan(dev_net(skb->dev), ntohs(header->call_id),
+			 iph->saddr);
 	if (po) {
 		skb_dst_drop(skb);
 		nf_reset_ct(skb);
@@ -402,9 +413,8 @@ static int pptp_bind(struct socket *sock, struct sockaddr_unsized *uservaddr,
 		goto out;
 	}
 
-	if (add_chan(po, &sp->sa_addr.pptp))
-		error = -EBUSY;
-	else
+	error = add_chan(po, &sp->sa_addr.pptp);
+	if (!error)
 		sk->sk_state |= PPPOX_BOUND;
 
 out:
@@ -429,7 +439,8 @@ static int pptp_connect(struct socket *sock, struct sockaddr_unsized *uservaddr,
 	if (sp->sa_protocol != PX_PROTO_PPTP)
 		return -EINVAL;
 
-	if (lookup_chan_dst(sp->sa_addr.pptp.call_id, sp->sa_addr.pptp.sin_addr.s_addr))
+	if (lookup_chan_dst(sock_net(sk), sp->sa_addr.pptp.call_id,
+			    sp->sa_addr.pptp.sin_addr.s_addr))
 		return -EALREADY;
 
 	lock_sock(sk);
@@ -644,19 +655,43 @@ static const struct gre_protocol gre_pptp_protocol = {
 	.handler = pptp_rcv,
 };
 
+static __net_init int pptp_init_net(struct net *net)
+{
+	struct pptp_net *pn = pptp_pernet(net);
+
+	xa_init_flags(&pn->chans, XA_FLAGS_ALLOC1 | XA_FLAGS_ACCOUNT);
+
+	return 0;
+}
+
+static __net_exit void pptp_exit_net(struct net *net)
+{
+	struct pptp_net *pn = pptp_pernet(net);
+
+	/* a failed bind() can leave empty nodes behind */
+	xa_destroy(&pn->chans);
+}
+
+static struct pernet_operations pptp_net_ops = {
+	.init = pptp_init_net,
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
 		pr_err("PPTP: can't add gre protocol\n");
-		goto out_mem_free;
+		goto out_unregister_pernet;
 	}
 
 	err = proto_register(&pptp_sk_proto, 0);
@@ -677,8 +712,8 @@ out_unregister_sk_proto:
 	proto_unregister(&pptp_sk_proto);
 out_gre_del_protocol:
 	gre_del_protocol(&gre_pptp_protocol, GREPROTO_PPTP);
-out_mem_free:
-	vfree(callid_sock);
+out_unregister_pernet:
+	unregister_pernet_subsys(&pptp_net_ops);
 
 	return err;
 }
@@ -688,7 +723,7 @@ static void __exit pptp_exit_module(void)
 	unregister_pppox_proto(PX_PROTO_PPTP);
 	proto_unregister(&pptp_sk_proto);
 	gre_del_protocol(&gre_pptp_protocol, GREPROTO_PPTP);
-	vfree(callid_sock);
+	unregister_pernet_subsys(&pptp_net_ops);
 }
 
 module_init(pptp_init_module);

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
