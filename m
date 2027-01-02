Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.7.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798916711;
	b=o5DNluesp+um0z3JBJ/WlzCiaIYwYauLQz/dIypHpwkNyl8Q8rxUEC9XN0mLE6AULnwU
	 iXGOlsGpB9dnoU/tXw5zDaFx3aKRIZR39IoE1Mo4/IdKqorJyeVJmA9We6c6WTkSRF6hA
	 5Uy/163qqQPUXbN5cv5D8KmVruT0vnpjTpVMk9TpP2w9C01VBKzLAOG1Nl3Q8WFDSusSz
	 Xx5PJdisB7a9uEvo9AdZbkAd/z89Qp6b3Du7zaJiifu6A/jLwAIsosay5GrEn4u3SIkm7
	 AIUgCnVpKQLeGaRqecint+TpBWqlh86vvSzlmuAlRECCykJOTm2b4Xv9ptBzEOebbXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798916711;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Feedback-ID:X-SES-Outgoing;
	bh=YJnh+8iJpra7kBpoyHFVPjnvk6dGYfkbDQYmYMLB8os=;
	b=TVytsfUTBvfamg06SzvU10+MjLScCh8koEwDgA3uhxAY7fHJWYKwWanKrXUt05JQ/e3k
	 3oacwJSS1DZVTvywl5HJzD1dHo/G6SvaKk7+LRGJRiwK9zD/Hr3BlHCTz3ud4PjRumYst
	 wj4VRsjd+zzZV/H9auVsKTluiNJvzYjGQogpE6pSrjRygRcZFRhFrVg09zgzWRqitq8RK
	 ky7VdQSBw2TAIe1K7nevOftB3ItS6bahBOlsZFB5uHjjbQzDWrNuhdIQaLO0941eF0kA6
	 CRF1AfDrBIeW8FEpKA/DTyfaRQG5sxmLHfqudzsRMacXpMZ4nP60cbyQaJdNDrGMtCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cwasec.com;
	spf=pass smtp.mailfrom=eu-west-1.amazonses.com;
	dkim=pass header.d=cwasec.com header.i=@cwasec.com header.a=rsa-sha256 header.s=6ujiwxhea6cjowkbek3s5mukiud3gqu2 header.b=AzbbqDOr;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=shh3fegwg5fppqsuzphvschd53n6ihuv header.b=CWTSHF5q;
	arc=none smtp.remote-ip=54.240.7.36
Received: from a7-36.smtp-out.eu-west-1.amazonses.com (a7-36.smtp-out.eu-west-1.amazonses.com [54.240.7.36])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5001A606A31F
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 19:05:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5001A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cwasec.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=eu-west-1.amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cwasec.com header.i=@cwasec.com header.a=rsa-sha256 header.s=6ujiwxhea6cjowkbek3s5mukiud3gqu2 header.b=AzbbqDOr;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=shh3fegwg5fppqsuzphvschd53n6ihuv header.b=CWTSHF5q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=6ujiwxhea6cjowkbek3s5mukiud3gqu2; d=cwasec.com; t=1798916710;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=mSNCNjlGZj+uxxIWaDry0Wr1drZNnHCbtmuqbQ9VWqc=;
	b=AzbbqDOr9K8aqTnCnMeIZD4xG4u0Z8TbwYbD1yJAseJr2raeASknKXnPkPHTmrTI
	tso8iyQUOznkPLFxsQLmRTS/+5jmwraWYK74vtULTE1/tZGLDqHz0igmh1SW/rjs3Lx
	T7wwk/Rz3hwq4AxANhEslPf9cRzue3/4ynHwmMd32pcfjskWskvTsLF3ur/n/6jXZKT
	ZUHKmjfdZjcHOWsvnakFJMo9Y6bv7BXBXJPRlS8a4xUrs7TIfEq5CVDeM4GQUYq386f
	piNbIDCa0Hk0QkXO+SmE8BOWU/Hi/78qyFo4uKH7avJvLZ8s/QAXY3HxAuhqqJovehs
	BWICsVd+wQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=shh3fegwg5fppqsuzphvschd53n6ihuv; d=amazonses.com; t=1798916710;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:Feedback-ID;
	bh=mSNCNjlGZj+uxxIWaDry0Wr1drZNnHCbtmuqbQ9VWqc=;
	b=CWTSHF5qJgqApg3mk6N7NH9J3mj1scnE3EGD1DHpRprPRQGzihW5udX0jX2TmPt+
	lPC/g66pGCBrDPEN8jbgIcPcovVA71itRIY0rAJERfHDMsdOW1jvC9JAZLht+o76K2C
	5WaGcFPmoY0l8ORpeJj2e5NbcIJLkbSkM5I3ItuE=
From: ap@cwasec.com
To: jchapman@katalix.com
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
	netdev@vger.kernel.org
Subject: [PATCH net] l2tp: ppp: check access to an existing tunnel in pppol2tp_connect()
Date: Sat, 2 Jan 2027 19:05:09 +0000
Message-ID: <010201a2d7ca9dd0-1d5f9f5a-0c81-43d2-a6bc-6a4a723e740f-000000@eu-west-1.amazonses.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Feedback-ID: ::1.eu-west-1.6IvpXWzgfHPOpz9go15bFgk7sUmzfMSvw/JqiuyFTGo=:AmazonSES
X-SES-Outgoing: 2027.01.02-54.240.7.36

pppol2tp_connect() looks up the tunnel by the tunnel ID in the socket
address. If a tunnel with that ID exists in the netns it is used as is;
the tunnel fd passed by the caller is only looked at when a new tunnel
has to be created. Creating and connecting a PPPoL2TP socket needs no
capability.

A caller can therefore use a tunnel it has no access to: add a session
to it, or attach to a session that was created with netlink and is not
connected yet. Likewise, a tunnel management connect (session IDs zero)
that passes its own tunnel socket returns 0 when the tunnel ID is
already in use, although the caller's socket was ignored, and the
sessions it then creates run over someone else's socket.

When the tunnel already exists, require the fd in the socket address to
refer to the tunnel's socket, and fail with -EEXIST if it refers to
another socket, as l2tp_tunnel_register() does for a tunnel ID that is
in use. Callers with CAP_NET_ADMIN in the netns' user namespace, who can
manage tunnels through netlink anyway, may still name a tunnel by its ID
alone; this is needed for tunnels created with netlink on a kernel
socket, where there is no fd to pass. Other callers without a usable fd
get -EPERM.

xl2tpd passes the tunnel socket in every connect and works unchanged
(tested with xl2tpd 1.3.18 and pppd 2.5.2). The l2tp.sh and pppol2tp.sh
selftests pass.

Fixes: 3557baabf280 ("[L2TP]: PPP over L2TP driver core")
Fixes: 309795f4bec2 ("l2tp: Add netlink control API for L2TP")
Cc: stable@vger.kernel.org
Signed-off-by: Adam Palmer <ap@cwasec.com>
---
 net/l2tp/l2tp_ppp.c | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/net/l2tp/l2tp_ppp.c b/net/l2tp/l2tp_ppp.c
index e10f8228e4..65d5064987 100644
--- a/net/l2tp/l2tp_ppp.c
+++ b/net/l2tp/l2tp_ppp.c
@@ -612,6 +612,27 @@ static int pppol2tp_tunnel_mtu(const struct l2tp_tunnel *tunnel)
 	return mtu - PPPOL2TP_HEADER_OVERHEAD;
 }
 
+/* A tunnel that already exists may have been set up by someone else. Only
+ * let the caller use it if it passes the tunnel's own socket. Privileged
+ * users may also refer to a tunnel by its ID alone.
+ */
+static int pppol2tp_tunnel_access(const struct net *net,
+				  const struct l2tp_tunnel *tunnel, int fd)
+{
+	struct socket *sock = NULL;
+	int err;
+
+	if (fd >= 0)
+		sock = sockfd_lookup(fd, &err);
+	if (!sock)
+		return ns_capable(net->user_ns, CAP_NET_ADMIN) ? 0 : -EPERM;
+
+	err = sock->sk == tunnel->sock ? 0 : -EEXIST;
+	sockfd_put(sock);
+
+	return err;
+}
+
 static struct l2tp_tunnel *pppol2tp_tunnel_get(struct net *net,
 					       const struct l2tp_connect_info *info,
 					       bool *new_tunnel)
@@ -622,6 +643,13 @@ static struct l2tp_tunnel *pppol2tp_tunnel_get(struct net *net,
 	*new_tunnel = false;
 
 	tunnel = l2tp_tunnel_get(net, info->tunnel_id);
+	if (tunnel) {
+		error = pppol2tp_tunnel_access(net, tunnel, info->fd);
+		if (error < 0) {
+			l2tp_tunnel_put(tunnel);
+			return ERR_PTR(error);
+		}
+	}
 
 	/* Special case: create tunnel context if session_id and
 	 * peer_session_id is 0. Otherwise look up tunnel using supplied
-- 
2.39.5

