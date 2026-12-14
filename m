Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797256715;
	b=SYl5ecQgtut0b3d7A8uxfzirwgmBePOhvM0OlE3Z3dA0PdCYrs/Zsgtb5zq3pVwgkWW9
	 6PSakWiZrvQ89WO0sy5M9p2b0Ugcds+pquyeCAEzbi30Yquq51LUAVE3mYRo/XBi4PWOg
	 IoKdhYdhkUIoZk32lJ4QcRZqVxF2Vt2glQH0vZRCwubXSEymWgCGShrz9QLBaIC6qNbnl
	 nCAS0D/VTKHKrHjLTsxYkaJdxXefyzESbenI8YgamidTVLgBmnqm97bAuu/+CWdM1r5IZ
	 Ytn9wgT+UzhsZAkXJJmhtxoYUx7DOjRyjEbULLPsM1Nv1a60d4UnQ1Udq+VRSCGzy5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797256715;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/EC1FWGn+G2h0uKbxUTV8E3TH28x/5y3CksQOcRVWJs=;
	b=4Pui2BF/wREOQeGZUAzDnuMobnqqpBfUPyAN0TI7jZuJTxF41GwgwkqqNhSbSCEt4XWO
	 X5bttdBZtfgn+i/CwVGwND2YrbsLrDmxPv+8vs44Q0awe0SDwQM5Zw9lQM7tdZ2Sy+ZGu
	 PN6CIpoE3lg5nmHDD3pL39xGrWMX9cnjocmXytQ7NJoQlqgm+HdwaZm0RtcDaJwxZuElA
	 8E3tsUOhH289ptvjpM9dwaVVq2UnFZuL3UAMnE5Pglk8YRQdY9WbIN1hlKL3k/q8wo4Bt
	 YPGwFpU0HhbQbwxSO3pm3/K0Jupl4G2/vpN3x3vG46IQ+JKB+D8657196bz0eDYRxYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=openvpn.net;
	spf=pass smtp.mailfrom=openvpn.com;
	dkim=pass header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=WWNt4yl7;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8547606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 13:58:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8547606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=openvpn.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=openvpn.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=WWNt4yl7
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so9023265e9.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 05:58:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=openvpn.net; s=google; t=1797256713; x=1797861513; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/EC1FWGn+G2h0uKbxUTV8E3TH28x/5y3CksQOcRVWJs=;
        b=WWNt4yl7O/4ysAK9AFFOyQCi1VQuGwRnIdl2EDdHvMbnGbZdMaHYGQfYK34jGXfYIx
         JC2nAUBFKoCk2kTlb2ocIskIBsJ9ShVLv/K+WuK70XG2YYGpsVkRuV56d3xEGkI0/UrN
         l2GWD3xkufQeoELMTNFRS/9+BZiA46Unz36WhRInFXooLgnmx8h4x52fEVu8HLx2vsiG
         3cANKIWWBBh1EUlDWsS1f07Plm7b0iknLCpZ6CUdOJTxwHXBPIdNI9s2ZlqJwmXkZZw6
         ecp+v6NtvOQ/RMvvQG+NGfm6ftykbdXtEv7CR/nXTsmqbWQEHW6WHkCQL4rMGpMpo2x4
         Pakg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797256713; x=1797861513;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/EC1FWGn+G2h0uKbxUTV8E3TH28x/5y3CksQOcRVWJs=;
        b=tHfl6jteWqkZfGhV1GbDPgdK1lpiChOpJicvLzuC8ogF5F65+xGKIyh4l4zRtOkpBk
         SJqQeydY8IzBrXgqk7L1UFI+CEnadGCruyTM4e/L8ezJFsWIbcsQ3XVfOk6PcJGHNicB
         2Fdk9cPttor79N31UCZqDKWutpX0Mw0ufMJumXziWFo5ce7ZhKwcrQOCWPmxTF7P1fOs
         zLgWjR3c47h+Aqy9ApZhNPoQhiYBVjw5Yx2qza7RbS1nWzeLuxGN1yoId6YQG0/V6aVy
         i921SBI6hhEvsGvW2nTNKLrp8V5wHPWl0CXINaZmsWdD/aFLpjkfbpSVfMjQAM2oZuaX
         kJOQ==
X-Gm-Message-State: APuU4Z/GK3u748GqBHDwbv0cphJM5i2hx+lydMOAkfiU/tH3VICsty4i
	EUwTm6m860g08Q9cD4hTc5Sxncs95oLt0biDL0DaTupMmWcDi3+ZRKcPSKSWgnG8jb7Lz68od5V
	A9DnUcdacb7ZBQbfuE+osSwXVIr7eERDaM0YDIhn81gx8Xq3WNqwOuiNm6gYAmnfA
X-Gm-Gg: AZFdTZeL31cY0VShnJVNVCC2KGkMnG9A6rGSLDc/VD4hcCnekIhRKSqACYzm9uGUEp5
	QTwr+18jpLGGl9OqoucQYfYiCBlNS6G50PTXbsAtnnGgGS8PiFOHJZ4dCTabWfHqRwsTYi9c2B7
	4VBh9iySRLruHSQia1pc2Sj0MVhXN42eUBzWh8pNeYEi4m04lhEs8Odsaj0MEQ2CjZT+klG2dgC
	Nt22gVG5j2pVUxZVaIeGyYuc41pOF7GD5icJSujs33sIk/+is3mNhuNC5BnFtiMwNalGuj/RcGj
	9IyRlkf2p5UoyM0OsiqOmg4IeoRlxKXOaSNM2fLmvfZWoj99JY7ikHUaE8bbcZQengCNmkb1CG9
	OtEcPinMbTOKOzFhicg6fgKtf72zkFrIsb3Ovep6eIKttDXGtzxxO6JE0f4Ob+MMfl19tx67VUi
	AscyBdMX/rUVGi24hhtYww4zV9CeX001urR6m1TZfeJ3M3nGBn+44YfXbdL/ZldbI/o1/Z6U+7J
	bv8L2oV8GxEGov+Z2Fzm7FnJdMZtsDKmIFd26GUnOOYLR6mMwmlZe38bUmkgogXjJd/3nimkgYu
	YEIL6mdHiHe0e4xgkTQLMnCs3LtDnAGsdhhlU5RPO0lSTf6/7UZA0OW3o90mxUsG6TXPhYwpig=
	=
X-Received: by 2002:a05:600c:b90:b0:4bc:23ab:9b84 with SMTP id 5b1f17b1804b1-4bc368a5b6emr107581325e9.16.1797256712863;
        Mon, 14 Dec 2026 05:58:32 -0800 (PST)
Received: from inifinity.homelan.mandelbit.com ([2001:67c:2fbc:1:4624:8675:7d6b:bd66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2091f7sm10022283f8f.18.2026.12.14.05.58.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:58:32 -0800 (PST)
From: Antonio Quartulli <antonio@openvpn.net>
To: netdev@vger.kernel.org
Cc: Sabrina Dubroca <sd@queasysnail.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Ralf Lici <ralf@mandelbit.com>,
	stable@vger.kernel.org,
	Antonio Quartulli <antonio@openvpn.net>
Subject: [PATCH net 2/4] ovpn: validate sockets before attaching peer transports
Date: Mon, 14 Dec 2026 14:58:25 +0100
Message-ID: <20261214135827.1480856-3-antonio@openvpn.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214135827.1480856-1-antonio@openvpn.net>
References: <20261214135827.1480856-1-antonio@openvpn.net>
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

From: Ralf Lici <ralf@mandelbit.com>

ovpn accepts a userspace-provided socket and attaches transport-specific
state to it. The current checks use sk_protocol to select the UDP or TCP
attach path, but sk_protocol alone does not identify the socket layout.
For example, a raw socket can have sk_protocol set to IPPROTO_UDP while
its storage is not a struct udp_sock. Passing such a socket to the UDP
attach path would make ovpn read and write udp_sock fields on the wrong
object, potentially accessing memory beyond the actual socket storage.

Reject sockets unless they are real UDP datagram or TCP stream sockets
before attaching them to ovpn in the peer creation path. This lets
netlink report a clear error before calling the socket attach helper.

Also switch ovpn_socket_new to sk_is_tcp and sk_is_udp, matching the
netlink validation performed before the helper is called. This does not
change the accepted socket types, but makes the helper's assumptions
explicit.

Fixes: f6226ae7a0cd ("ovpn: introduce the ovpn_socket object")
Fixes: 1d36a36f6d53 ("ovpn: implement peer add/get/dump/delete via netlink")
Cc: stable@vger.kernel.org
Signed-off-by: Ralf Lici <ralf@mandelbit.com>
Signed-off-by: Antonio Quartulli <antonio@openvpn.net>
---
 drivers/net/ovpn/netlink.c | 15 +++++++++++++--
 drivers/net/ovpn/socket.c  | 16 +++++++++-------
 2 files changed, 22 insertions(+), 9 deletions(-)

diff --git a/drivers/net/ovpn/netlink.c b/drivers/net/ovpn/netlink.c
index 5432bc2eb8e8..1af7e0e624ba 100644
--- a/drivers/net/ovpn/netlink.c
+++ b/drivers/net/ovpn/netlink.c
@@ -448,10 +448,21 @@ int ovpn_nl_peer_new_doit(struct sk_buff *skb, struct genl_info *info)
 		goto peer_release;
 	}
 
+	/* sk_protocol is not enough to determine if this is a real UDP or TCP
+	 * socket
+	 */
+	if (!sk_is_udp(sock->sk) && !sk_is_tcp(sock->sk)) {
+		NL_SET_ERR_MSG_FMT_MOD(info->extack,
+				       "socket is not TCP or UDP");
+		sockfd_put(sock);
+		ret = -EOPNOTSUPP;
+		goto peer_release;
+	}
+
 	/* Only when using UDP as transport protocol the remote endpoint
 	 * can be configured so that ovpn knows where to send packets to.
 	 */
-	if (sock->sk->sk_protocol == IPPROTO_UDP &&
+	if (sk_is_udp(sock->sk) &&
 	    !attrs[OVPN_A_PEER_REMOTE_IPV4] &&
 	    !attrs[OVPN_A_PEER_REMOTE_IPV6]) {
 		NL_SET_ERR_MSG_FMT_MOD(info->extack,
@@ -465,7 +476,7 @@ int ovpn_nl_peer_new_doit(struct sk_buff *skb, struct genl_info *info)
 	 * will just send bytes over it, without the need to specify a
 	 * destination.
 	 */
-	if (sock->sk->sk_protocol == IPPROTO_TCP &&
+	if (sk_is_tcp(sock->sk) &&
 	    (attrs[OVPN_A_PEER_REMOTE_IPV4] ||
 	     attrs[OVPN_A_PEER_REMOTE_IPV6])) {
 		NL_SET_ERR_MSG_FMT_MOD(info->extack,
diff --git a/drivers/net/ovpn/socket.c b/drivers/net/ovpn/socket.c
index 6cbeb2caaeec..4765f4063b71 100644
--- a/drivers/net/ovpn/socket.c
+++ b/drivers/net/ovpn/socket.c
@@ -126,13 +126,15 @@ static int ovpn_socket_attach(struct ovpn_socket *ovpn_sock,
 
 /**
  * ovpn_socket_new - create a new socket and initialize it
- * @sock: the kernel socket to embed
+ * @sock: the kernel socket to embed; must be a real UDP or TCP socket
  * @peer: the peer reachable via this socket
  *
  * Return: an openvpn socket on success or a negative error code otherwise
  */
 struct ovpn_socket *ovpn_socket_new(struct socket *sock, struct ovpn_peer *peer)
 {
+	const bool tcp = sk_is_tcp(sock->sk);
+	const bool udp = sk_is_udp(sock->sk);
 	struct ovpn_socket *ovpn_sock;
 	struct sock *sk = sock->sk;
 	int ret;
@@ -142,7 +144,7 @@ struct ovpn_socket *ovpn_socket_new(struct socket *sock, struct ovpn_peer *peer)
 	/* a TCP socket can only be owned by a single peer, therefore there
 	 * can't be any other user
 	 */
-	if (sk->sk_protocol == IPPROTO_TCP && sk->sk_user_data) {
+	if (tcp && sk->sk_user_data) {
 		ovpn_sock = ERR_PTR(-EBUSY);
 		goto sock_release;
 	}
@@ -150,7 +152,7 @@ struct ovpn_socket *ovpn_socket_new(struct socket *sock, struct ovpn_peer *peer)
 	/* a UDP socket can be shared across multiple peers, but we must make
 	 * sure it is not owned by something else
 	 */
-	if (sk->sk_protocol == IPPROTO_UDP) {
+	if (udp) {
 		u8 type = READ_ONCE(udp_sk(sk)->encap_type);
 
 		/* socket owned by other encapsulation module */
@@ -212,11 +214,11 @@ struct ovpn_socket *ovpn_socket_new(struct socket *sock, struct ovpn_peer *peer)
 	/* TCP sockets are per-peer, therefore they are linked to their unique
 	 * peer
 	 */
-	if (sk->sk_protocol == IPPROTO_TCP) {
+	if (tcp) {
 		INIT_WORK(&ovpn_sock->tcp_tx_work, ovpn_tcp_tx_work);
 		ovpn_sock->peer = peer;
 		ovpn_peer_hold(peer);
-	} else if (sk->sk_protocol == IPPROTO_UDP) {
+	} else if (udp) {
 		/* in UDP we only link the ovpn instance since the socket is
 		 * shared among multiple peers
 		 */
@@ -237,9 +239,9 @@ struct ovpn_socket *ovpn_socket_new(struct socket *sock, struct ovpn_peer *peer)
 
 	ret = ovpn_socket_attach(ovpn_sock, sock, peer);
 	if (ret < 0) {
-		if (sk->sk_protocol == IPPROTO_TCP)
+		if (tcp)
 			ovpn_peer_put(peer);
-		else if (sk->sk_protocol == IPPROTO_UDP)
+		else if (udp)
 			netdev_put(peer->ovpn->dev, &ovpn_sock->dev_tracker);
 
 		sock_put(sk);
-- 
2.56.1

