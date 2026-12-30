Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798605583;
	b=orv+ragK+aEwdTNqdx6CC7ZY4WOuAdD9e2l6FJblYgQ0/Q6KKClKauEkbHeylz+XCfhx
	 fFJ7KtZKrIglQIWiDugExh9gaV4VqNl76JPoNxgmjTytoDgqz4zEatFXGcKqA3nCAN0SI
	 duMpOiEtx8/FrZ7PhUgsaKpuSU0r9vTb2fe5X0rBwX0NZwycg4tD5dsZ4tWkKEMmAgMkc
	 SDWTNDlrk8LsyueMH7gQ3PDtBG3htpYTm3Ca8vnkKyiWoNiOCqHe9jVHxJUm13pdCT995
	 t1IhO434+8G5lMDds8wsw8dvlDA3RB8eKldPzFsvhMmt8vmhpIS7b4uI3YC1H5p7aCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798605583;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dIyCZD95fP67Z/HT4S+wXUngXRBd/mcbRkzP+fw1bJM=;
	b=tcmq41JoXw68UllZhm06TJjVHcm9sfVeI9vobLJvXMCL7R4jbeRZaf5PJ2TWzo2/jbfN
	 NdArt0hxRxgCQaOwkUM4kLHgIsVlSEB8HTVLL1OGYuEcuhfdPiZhr0iTGxSqSgcR/W6vq
	 l6KIuCnq4oXaUFLPMT21sMuXNPKyLyBGz8Tqoo3ell62PB268BxA++FNmzXNxBZZ9Jyrt
	 /eXDesRUuvq+nmRrJdD9A7CXzKJcyKXSu6u9w6/ndbJPEmE0yLuTBYbgCXi2HFeK1C9aI
	 zkc5v74Dmtc4iIx3XUdyX4NxaJiNWmkqoJy5CUiU/7OWK1CB3DwtwE4PxFp5YhSS/9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X7dX0l45;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 615C0606A682
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 04:39:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 615C0606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X7dX0l45
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b9515fb1b8so4240127a91.3
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 20:39:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798605582; x=1799210382; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dIyCZD95fP67Z/HT4S+wXUngXRBd/mcbRkzP+fw1bJM=;
        b=X7dX0l45q1BqPt4+U9trYH0aRtzQIjWA524BY7zey9vZAVZOi7liZXZPGyzbhshcav
         jydjCsmZsoTP3w8AaW6rajZKF52iolKNS5Uvte00bdkVN8J+fRhGPYP8uk+ug1YFfgRM
         CaAv/QmTd79IiR79l/Ao9sw++tW8efbD+XjFZXWL7v6rFawSgD26SHt5t0oFvyyq8Co8
         gkJZoeZHj+g6Ojchtaljt6X54f3EZZ2i88GubPLLeAe3CtblWJtQ33IZTX89NQoxB6MO
         oBi1abTeMCNixSrGg1jDBFgJMDoJYQAGjaF+R6xxEgtrJwn4sxrYuMINR9fIurIbRjuP
         iGXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798605582; x=1799210382;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dIyCZD95fP67Z/HT4S+wXUngXRBd/mcbRkzP+fw1bJM=;
        b=BoskkLVJCyXTcINo0mJRaepoFb2VQ8vRT5TjDqquZLG1yjPBlqmf4Q8jWBjGgd4fsM
         Wnyz0/5RRdNke+1/3mQK7umOkAEEnHvkbNUmfdWI3eTQxhuIoovGvSXattbVmxhD/OzN
         +dr1MeNvFTaHVcGc8O6i+i7oEUH5RvLuxaH/LQ0TFLxaFvlWfRD2QZfMKni5SHhz8TeL
         U4sXmsQWsBf+A18akviliaODbTCzo9nfShKfiySBolANAYaupN0D6Cgii9fxGbm1wYhu
         imM/Ehptn6Vc8A2qbrHieQ+6WMaVjkEZnWI1Fa7HWPxrkgb8qlsR3+eVf+B6ZcwpLr9U
         tY7Q==
X-Forwarded-Encrypted: i=1; AL+hErEUdapwDEJgy4VXLK9qSlDope7xibTAm9jcSD2KP5TqBDa97zESZZiV+D05JTdBjjQFbmPOb4Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uGbkKZGerMSgXoOxCEaaXFeBPrfAVbBddSJ5Tpm7yNzOTIAJz3U
	gUajvlOhB6XfiZG9QDNkNo5qjnG4/0ZxC3dEYXk7DYsZDK3Aavyu/2Am
X-Gm-Gg: AZFdTZfn8IO39r79+fUf/KOlTJDVBzi4z/VEbwZbqyWIkOqPwpHuRCBU4ZbcSptgRM5
	fQEZX4K1NK6Gf3zCva9DdRtXkJ0i2/mRa9C0rAQnRfBqwUUlbSRFdv+YLi8ZbcHaGf2XsAtYR7r
	UejMH7QeHEEL1oZODdPAEjgwcblMR43IDjagPpVd72+6YHTmek4ipM3O58hhlSNdEa9HClRWhJj
	nkPX6wT2uMLcC2/TuYeDXyGfUO/DjV/bU0bsb1ktfzxPUMLWB8i/tBES+oudv1slA6pt80kTmdO
	aSlEBmigQVkL6L+axlqEvvIrGbWOiCqVBmYMXXMRlmOD8GWSujle5LzwGKZ3xUJUdqk8u2igjjd
	IzKnkO2JQEpPtPtfU+oRhQPWwac65PjRh3OGBuc0uun4wnWxqtBDKUrBgl9/VGfVlbNIMEieYSG
	BSb6f5zPZuLEDAC982QfQ3HkfsONxr2S7ufxd1WNlypMm1Ol/wBk66ErIFPdSYk515AN+ow2y+k
	JRGRtfWdSrPJ+reXuR21BsFLBc0UgOMaMt3Dyb7NkTjuphFZbQ3UZ3Q3FJi2bhzMJwk0Sa4Uytu
	YcD6/ToVeSfUVu7g5Ukr73wggL81z8Q9gmz6mBl36mDfdEDDbcjKtWvhfAnZGp7VVCwDe+MuJFA
	wL5s5TiN51O2Mv+LOGOkH9lDdoM8VN0v2KUrhQ+kc9DFxXsv2xjylvz8IOk0b6mFTa3kC6Ci/Vl
	3hf+LFZ8PlzraMoN5xiT3P3YoM5aLE5dxCVnzN5AK9vwLAyJ9swf977qnVYcBSzTZIWhN1Xmxrh
	qgfBhjdyibpgha3se0gQmaLji4043E=
X-Received: by 2002:a17:90b:55c8:b0:3b4:a63:d57a with SMTP id 98e67ed59e1d1-3bbbaebaed5mr18649738a91.1.1798605581536;
        Tue, 29 Dec 2026 20:39:41 -0800 (PST)
Received: from desktop-ukjw9at.dns (ec2-52-220-177-19.ap-southeast-1.compute.amazonaws.com. [52.220.177.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b244sm23654944b3a.12.2026.12.29.20.39.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 20:39:41 -0800 (PST)
From: Bin Luo <luob87709@gmail.com>
To: Antonio Quartulli <antonio@openvpn.net>,
	Ralf Lici <ralf@mandelbit.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Sabrina Dubroca <sd@queasysnail.net>,
	John Fastabend <john.fastabend@gmail.com>
Cc: Neal Cardwell <ncardwell@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Simon Horman <horms@kernel.org>,
	Rishikesh Jethwani <rjethwani@purestorage.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 2/2] ovpn: disallow TCP ULP stacking on ovpn sockets
Date: Wed, 30 Dec 2026 12:39:21 +0800
Message-ID: <20261230043921.479-3-luob87709@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230043921.479-1-luob87709@gmail.com>
References: <20261230043921.479-1-luob87709@gmail.com>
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

ovpn replaces sk->sk_prot on attached TCP sockets and unconditionally
restores the saved sk_prot on detach, which is incompatible with TCP
ULPs such as kTLS or espintcp that also install their own sk_prot and
cleanup callbacks.

Currently ovpn_socket_new() and ovpn_tcp_socket_attach() only check
sk->sk_user_data, which ULPs leave NULL, allowing a socket with a
pre-existing ULP (such as kTLS or espintcp) to be attached to ovpn, and
allowing kTLS to be installed on an already-attached ovpn TCP socket (so
kTLS and ovpn can be stacked in either order).  Installing kTLS after
ovpn not only clobbers sk->sk_prot back to tcp_prot on peer deletion
(bypassing tls_sk_proto_close(), leaking the TLS context, and triggering
WARN_ON_ONCE(sk->sk_forward_alloc) in inet_sock_destruct() when an open
TX record is present), it also causes tls_build_proto() to rebuild the
global tls_prots table from ovpn_tcp_prot/ovpn_tcp6_prot, exposing other
kTLS sockets of the same address family to ovpn callbacks and dangling
pointers if ovpn is unloaded.

Reject non-TCP/UDP sockets and TCP sockets that already have a ULP early
in ovpn_socket_new() under lock_sock(), and set/clear tcp_sk(sk)->no_ulp
in ovpn_tcp_socket_attach() and ovpn_tcp_socket_detach() so __tcp_set_ulp()
rejects subsequent ULP installation with -EBUSY before reaching
ulp_ops->init().

Fixes: 11851cbd60ea ("ovpn: implement TCP transport")
Suggested-by: Ralf Lici <ralf@mandelbit.com>
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
 drivers/net/ovpn/socket.c | 12 ++++++++----
 drivers/net/ovpn/tcp.c    |  2 ++
 2 files changed, 10 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ovpn/socket.c b/drivers/net/ovpn/socket.c
index 4765f40..74c0c4c 100644
--- a/drivers/net/ovpn/socket.c
+++ b/drivers/net/ovpn/socket.c
@@ -10,6 +10,7 @@
 #include <linux/net.h>
 #include <linux/netdevice.h>
 #include <linux/udp.h>
+#include <net/inet_connection_sock.h>
 
 #include "ovpnpriv.h"
 #include "main.h"
@@ -116,9 +117,9 @@ static int ovpn_socket_attach(struct ovpn_socket *ovpn_sock,
 			      struct socket *sock,
 			      struct ovpn_peer *peer)
 {
-	if (sock->sk->sk_protocol == IPPROTO_UDP)
+	if (sk_is_udp(sock->sk))
 		return ovpn_udp_socket_attach(ovpn_sock, sock, peer->ovpn);
-	else if (sock->sk->sk_protocol == IPPROTO_TCP)
+	else if (sk_is_tcp(sock->sk))
 		return ovpn_tcp_socket_attach(ovpn_sock, peer);
 
 	return -EOPNOTSUPP;
@@ -139,12 +140,15 @@ struct ovpn_socket *ovpn_socket_new(struct socket *sock, struct ovpn_peer *peer)
 	struct sock *sk = sock->sk;
 	int ret;
 
+	if (!tcp && !udp)
+		return ERR_PTR(-EOPNOTSUPP);
+
 	lock_sock(sk);
 
 	/* a TCP socket can only be owned by a single peer, therefore there
-	 * can't be any other user
+	 * can't be any other user or TCP ULP
 	 */
-	if (tcp && sk->sk_user_data) {
+	if (tcp && (sk->sk_user_data || inet_csk_has_ulp(sk))) {
 		ovpn_sock = ERR_PTR(-EBUSY);
 		goto sock_release;
 	}
diff --git a/drivers/net/ovpn/tcp.c b/drivers/net/ovpn/tcp.c
index f6a64e0..8cfd72e 100644
--- a/drivers/net/ovpn/tcp.c
+++ b/drivers/net/ovpn/tcp.c
@@ -225,6 +225,7 @@ void ovpn_tcp_socket_detach(struct ovpn_socket *ovpn_sock)
 	write_unlock_bh(&sk->sk_callback_lock);
 
 	rcu_assign_sk_user_data(sk, NULL);
+	tcp_sk(sk)->no_ulp = false;
 }
 
 void ovpn_tcp_socket_wait_finish(struct ovpn_socket *sock)
@@ -601,6 +602,7 @@ int ovpn_tcp_socket_attach(struct ovpn_socket *ovpn_sock,
 	/* avoid using task_frag */
 	ovpn_sock->sk->sk_allocation = GFP_ATOMIC;
 	ovpn_sock->sk->sk_use_task_frag = false;
+	tcp_sk(ovpn_sock->sk)->no_ulp = true;
 
 	/* enqueue the RX worker */
 	strp_check_rcv(&peer->tcp.strp);
-- 
2.43.0

