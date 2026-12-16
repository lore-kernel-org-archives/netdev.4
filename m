Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436207;
	b=DrKfcbYScZNMq8EX9xKyfzKTE8buMpP9HYMvtmHsELsUtoMBWhvcBCY2IcVO//YOvWwL
	 nQkWvDY412b7SNxGPERyXiB7pvpbp7FhptQWxE/214JEsfrssSH6cr9jvMPZrgRIYiXTo
	 mwSvyD7XqJZrdVmKM80bSnKez89nZyjyNU88b/xZ1yCIZNuravBl5vQSUk17rEhGFQrcx
	 6Frp7mWlpQ0c17q0a4QHFy5vcVJtDwWBdR2cAaI3eDKGHYGbTJz5hXsOct/QKmoJ6Xm2N
	 qG19/t10EelEfI1dxWPVO9YvRJZxy4H7cyrKfuMy+e3kZo+zw8geuFKsn+t0HfXfNmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436207;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7p9R3tbk0ZiThUJx83VfmJdTeag3Y/7ZbTokO7MiMBs=;
	b=YUw4KRBuwGzMgjdtVzMSGGYM3RxWiIjoAh8ZLtR/SPtbTyHKRIKVF94gLiAmQTw4TlZc
	 mFA7w4oEOvL7nlxmX3xIPdY1zK+K7MvhL623aytLQXtEaZ3tVeHZ8XN61Fp6KV8LzjmAR
	 R9hr7tJZGvSOs2uLi0LLWHbGREWrc/7zr0eUsTJDQh/qproAZ/ARXGd+uBoDX2bRMcuqG
	 z/0Hs7oKs0vLoBmIaDdtLAtuBQNi89r6Bt3v4Z4fA1lBrEkhMwIJYIVIbZw52WiWk2xRk
	 VM7K2ONlc2xcWJYpIeXuPD6Isp7t0dfBkkm/Moq1iXG1vLQ8dBYcegDuDkzqJ7cb/pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GWiAAhc+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D777A606A329
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 15:50:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GWiAAhc+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 81C661F00936;
	Wed, 16 Dec 2026 15:50:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797436207;
	bh=7p9R3tbk0ZiThUJx83VfmJdTeag3Y/7ZbTokO7MiMBs=;
	h=From:To:Cc:Subject:Date;
	b=GWiAAhc+lF/8iTXUcXr4f3xbEmIC06IBIcqigu/rV6uM+j/TP7IWq5T8xMBdCXy05
	 NZntQPi72pp3aSw3KUTSd/7uQ5cRo3yUOdEctwQGG1XaBDqo3J5FexXIv+nU1PVETj
	 nt+DfPTekRVBRwqgk6ksREN3rJJi8Vkjh6B1EpNAvGgxDHFTvlrs5XOkW4rmhoh0nf
	 LHVygX1OAo/YJlgL3+WTpeFjwxGPgOI/gENASkX5e5pvVl97kjwp+EWcOpYrcJtwsS
	 cHwyNjLKuG9hESNoVvzyppbOqMLBtCLwicO5OK5oG2YYbmwmlrzAOo0SMyEJLLmlHc
	 Ya7rn63xYNi5A==
From: Eric Dumazet <edumazet@kernel.org>
To: "David S . Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Neal Cardwell <ncardwell@google.com>
Cc: Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Eric Dumazet <edumazet@kernel.org>,
	Manas <manas@hacktron.ai>
Subject: [PATCH net] tcp: restore IPv6 operations when reconnecting a reused dual-stack socket
Date: Wed, 16 Dec 2026 16:50:02 +0100
Message-ID: <20261216155002.361760-1-edumazet@kernel.org>
X-Mailer: git-send-email 2.53.0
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

When a dual-stack AF_INET6 socket connects to an IPv4-mapped address,
tcp_v6_connect() switches it to the mapped operations:

	WRITE_ONCE(icsk->icsk_af_ops, &ipv6_mapped);
	sk->sk_backlog_rcv = tcp_v4_do_rcv;
	tp->af_specific = &tcp_sock_ipv6_mapped_specific;

These are only reverted on the tcp_v4_connect() error path. Neither
tcp_disconnect() nor a later connect() to a native IPv6 address restores
them. A socket that did a mapped connect, was disconnected with
AF_UNSPEC and then reconnected to a native IPv6 destination therefore
keeps the AF_INET receive path while carrying IPv6 packets.

Incoming IPv6 segments are then processed by tcp_v4_do_rcv() and, for a
segment that triggers a reset, tcp_v4_send_reset(). __ip_options_echo()
reads the IPv6 header bytes as IPv4 options and copies an
attacker-controlled length into the reply option buffer on the stack:

  BUG: KASAN: stack-out-of-bounds in __ip_options_echo+0xc35/0x13d0
  Write of size 47 ...
   __ip_options_echo+0xc35/0x13d0
   ip_send_unicast_reply+0x192/0x1420
   tcp_v4_send_reset+0x131e/0x2a20
   tcp_v4_do_rcv+0x57f/0x1140
   __release_sock+0x27c/0x360
   release_sock+0x18a/0x230
   do_tcp_setsockopt+0xbfd/0x2d80

(the backlog is drained under the socket lock taken by a concurrent
setsockopt(), hence the release_sock() path).

Restore the native IPv6 operations on the non-mapped path of
tcp_v6_connect(), symmetrically with the mapped branch, so a reused
socket is always put back into a consistent state.

The reproducer performs a mapped connect, an AF_UNSPEC disconnect and a
native ::1 reconnect, then injects crafted IPv6 segments carrying a
384-byte destination options header from a raw socket. With the fix the
KASAN report is gone; the reused socket now processes the IPv6 segments
through tcp_v6_do_rcv() as expected.

The analysis, the fix and the KASAN verification (generic+inline+stack,
unpatched vs patched A/B on the same reproducer) were done with the help
of an AI coding assistant (Claude). The report included a reproducer but
did not state how the issue was discovered.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Reported-by: Manas <manas@hacktron.ai>
Signed-off-by: Eric Dumazet <edumazet@kernel.org>
---
 net/ipv6/tcp_ipv6.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/net/ipv6/tcp_ipv6.c b/net/ipv6/tcp_ipv6.c
index 4ffb91952f6cde1110c06d7cd0c28985d66421a0..3d6bf5768d1afbd033893535e96d62f8e09ed379 100644
--- a/net/ipv6/tcp_ipv6.c
+++ b/net/ipv6/tcp_ipv6.c
@@ -258,6 +258,23 @@ static int tcp_v6_connect(struct sock *sk, struct sockaddr_unsized *uaddr,
 		return err;
 	}
 
+	/* A socket that was connected to an IPv4-mapped address and then
+	 * disconnected keeps the mapped (AF_INET) operations: tcp_disconnect()
+	 * does not restore them, and the mapped block above only reverts them
+	 * on the tcp_v4_connect() error path.  Reconnecting to a native IPv6
+	 * address must therefore restore the IPv6 operations, otherwise an
+	 * IPv6 skb is processed by tcp_v4_do_rcv() / tcp_v4_send_reset(),
+	 * confusing IPv6 header bytes for IPv4 options.
+	 * Paired with READ_ONCE() in tcp_(get|set)sockopt().
+	 */
+	WRITE_ONCE(icsk->icsk_af_ops, &ipv6_specific);
+	if (sk_is_mptcp(sk))
+		mptcpv6_handle_mapped(sk, false);
+	sk->sk_backlog_rcv = tcp_v6_do_rcv;
+#if defined(CONFIG_TCP_MD5SIG) || defined(CONFIG_TCP_AO)
+	tp->af_specific = &tcp_sock_ipv6_specific;
+#endif
+
 	if (!ipv6_addr_any(&sk->sk_v6_rcv_saddr))
 		saddr = &sk->sk_v6_rcv_saddr;
 
-- 
2.53.0

