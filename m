Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827982;
	b=FQTrXhGZo1Gypl7d2zC4aD6KopskggAdBXugvd+UNvhkl0YxeKTUIlswUNGjT2Bc+94z
	 L/p2rROFHFQfnayKwpOqfU0KEbsKP80g6JEDAEVRy77LZXdoPp8ddkUzQrCvO26DGEmLM
	 FHIhwxUPQUaNUJeSTH9+bVSWYXEqFOeFmfw6bT9phmtLG6UjPiaGdhk7nDa3dbsK+6t5X
	 tsb/0x6CGwwGAep+JL/wj12QuPB8Izj5aHWr27zhk2m59mLRkBaZAQkoce3nN5ySmmCIB
	 u7MTVgbz0Y0a3qNHoSHyraIDShYqaxZnPGfj3oM8SjM2lRZUsTozhL0YPVIAMY+lppQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827982;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=maKflaiPp/YK1JfzITWg8f5N71eYZK+7tr9+lBawIHo=;
	b=K+wHcwDe6OvkPYT52DwSsGOWbyRB6O/eMXOfMuvQttykNtP/RKpM/m86PLStXwNd8RL+
	 fJ/Yd7F+9FjdPJ9J4WIHduM2OcaKSjle4MzFvu23Jy96kd8XG7YIbIPXPLyiQtP5SF5H5
	 Cjbmgk1bjQLfsUl+g5tKHVfOrFipAaRltjQrug5atJXWsDWW28f9Zxyw1bNrZ66YbVa7v
	 nCb85pcWnQfqJygtC0sgc+qQcSY1iPNRQW80k4r1QYir1g7Q3RMxEXo9SKSZwU/C/xst6
	 imsGXmGqvo0RUs+3Qa6SroxRhtrFSMZCY7DVcJ+GNpVE5dz90660PZycljVqp67/8vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RNXH+qXK;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7806660A260C
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 14:53:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7806660A260C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RNXH+qXK
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b877050391so449604a91.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 06:53:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796827981; x=1797432781; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=maKflaiPp/YK1JfzITWg8f5N71eYZK+7tr9+lBawIHo=;
        b=RNXH+qXKg3OosoaOC9FjbM1GWDLOzzuupMJuyZvgspVFYcT9vNLo1moOTcm8ev8p72
         o5984657I8yCIQn+YVxNzazy1FLGSz/gxgO+MlpeXdD8piBFyzR0gLSjzcEsdcDxziKT
         m5bOI1n4OyOHX3Y3pw5h0aUeA6UzvWpp6u2183mdgmy3ImH6o5RDtvBF6zRMcTLXAoNu
         I4dC8/Q/w1Tg/Ulr874vVXBHR+TQL/9u8N+uOIi/xKZLFeaTuDHO7XSwGnS2vBqrhP7i
         ykSwPI7qkxIDR7Lh/6Kp9v1ytx9a5Tyf7P6dUqwzhevafHeIpNYydJ418AD0cUoRoRZn
         tcTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827981; x=1797432781;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=maKflaiPp/YK1JfzITWg8f5N71eYZK+7tr9+lBawIHo=;
        b=vzir7D/3nDSEGCjh4YkFvW//EtM+tYDp999L6LK2C1xITS2OpYf9gRCXlCG7TKbDj4
         ri30Xcn4R0FaSTNGvQsIXHrO1XlaLzuTkgbWRIFYf5uId3yRIewoHWNy+GsJyWuU246O
         wTRkbH9uWVEIPQZQfkncElse1TL7LwdLMbZPgNycPIEhNVV6L3WckP9TR/PLQE8CYbG7
         LkYyIZAAbK3hyJAyGUdv3iyFfhGhB1Cd5n8/a3p2MOvCbrRCQZG6z6cnVWZ6MixydvKY
         ooNwyegGnIhvriinPWpisO7AHeqvQdMMZBMmMj3WGLJbSbeV7WJjbn8Ek+V5Qf8YtvE6
         msBg==
X-Forwarded-Encrypted: i=1; AL+hErHm2U10np50kJyXu2uX0QFUjEogNUuYD6QUQd84aZbxxDaQfba6sf/uZqVk5q5WcPI/C+/IAFs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPqwPrjT4ijdxucsBQdmz48d3LWgYsvkx0QBoebmKZ+saT1vfo
	8MbAwnfPN/hfydb3+IM9l1akPkJzqTsDEcapNL1RRpPZUvlS4PGd9yr6
X-Gm-Gg: AZFdTZffKuWvdjCRXkhx6uv1ythcEa3QWOcfzSlJsU5Cj+dEcrKkReLHJutuAjhRV2t
	W/kP44vyguCWKXB2DE0a3upNWQTTuksMaWSgtEW+6NcCSC7ignyFEpMbI4OVblfWmzPBZxy1nuf
	WeqI9QKoW4CMSVI7CjPjs/g5sawIeuXmiYtaGPJCeeVXebrlZ1d0UNSsl2QtUOtv9oz63rzSZgc
	vWbvSNGP9UpubspLy9X7Z4gDVBO+Gq8eWNs4gyKeKMPLwjIOP5A4uj83oOPsf1gEVXaamjRk2Ft
	uYrZaPEyRQEOdrfd1CK2y27eNrUI9Z424zr6CIU4v7pNq4nWrZJDdP4jW/2Dhjogu1D1zoxpsjE
	rKR0WNNwOfPbFg+3ytQMPdjJoSEBy6I45pkAaJMILQBUXMWtLxhTRp0//IRPcNyilEd6+qZo/mq
	iHj2JlBE9sbKb1raEK0Hzjaxse/NRj2q/J7PI0/FHBI3tPN5tjTI7QmvyzaeOEDpHvRYbwnRjh/
	zz5rCNLEH6JJAWh39gi9vYAFQVKkpLbOXl6fyzrHK/S4qF4cLNxH/e7lhpHgLLez89MkTvJ401R
	7taFbdlgQGeZzUkILv1djR5TUVrp
X-Received: by 2002:a17:90b:2d85:b0:39e:6c68:fd91 with SMTP id 98e67ed59e1d1-3b86f3a3b5fmr1984044a91.38.1796827980426;
        Wed, 09 Dec 2026 06:53:00 -0800 (PST)
Received: from dbg-srv ([111.194.74.218])
        by smtp.googlemail.com with ESMTPSA id d9443c01a7336-2f42c3f6b08sm18220715ad.64.2026.12.09.06.52.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:53:00 -0800 (PST)
From: Jia Jia <physicalmtea@gmail.com>
To: Stefan Hajnoczi <stefanha@redhat.com>,
	Stefano Garzarella <sgarzare@redhat.com>,
	virtualization@lists.linux.dev
Cc: "Michael S . Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Bobby Eshleman <bobbyeshleman@gmail.com>,
	kvm@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jia Jia <physicalmtea@gmail.com>
Subject: [PATCH net-next v8 1/3] vsock/virtio: split socket lookup from locked RX processing
Date: Wed,  9 Dec 2026 14:52:47 +0000
Message-ID: <20261209145249.143330-2-physicalmtea@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209145249.143330-1-physicalmtea@gmail.com>
References: <20261209145249.143330-1-physicalmtea@gmail.com>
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

Split virtio_transport_recv_pkt() so socket lookup is separate from
processing that occurs while holding the socket lock. This prepares the
receive path to retain a looked-up socket across multiple packets in a
later change.

Keep virtio_transport_recv_pkt() on its existing per-packet locking path.
Pass the caller-provided network namespace to the locked helper so reset
handling retains its existing semantics. Preserve source validation and
failure handling.

Signed-off-by: Jia Jia <physicalmtea@gmail.com>
Reviewed-by: Stefano Garzarella <sgarzare@redhat.com>
---
 net/vmw_vsock/virtio_transport_common.c | 132 ++++++++++++++----------
 1 file changed, 78 insertions(+), 54 deletions(-)

diff --git a/net/vmw_vsock/virtio_transport_common.c b/net/vmw_vsock/virtio_transport_common.c
index f225f53ed4bab..bebf63115b263 100644
--- a/net/vmw_vsock/virtio_transport_common.c
+++ b/net/vmw_vsock/virtio_transport_common.c
@@ -1774,6 +1774,80 @@ static bool virtio_transport_valid_type(u16 type)
 	       (type == VIRTIO_VSOCK_TYPE_SEQPACKET);
 }
 
+static struct sock *
+virtio_transport_find_socket(struct sockaddr_vm *src,
+			     struct sockaddr_vm *dst, struct net *net)
+{
+	struct sock *sk;
+
+	sk = vsock_find_connected_socket_net(src, dst, net);
+	if (!sk)
+		sk = vsock_find_bound_socket_net(dst, net);
+
+	return sk;
+}
+
+/*
+ * The caller holds sk's socket lock.
+ */
+static void
+virtio_transport_recv_pkt_locked(struct virtio_transport *t,
+				 struct sk_buff *skb, struct sock *sk,
+				 struct net *net)
+{
+	struct virtio_vsock_hdr *hdr = virtio_vsock_hdr(skb);
+	struct vsock_sock *vsk = vsock_sk(sk);
+	struct sockaddr_vm src;
+	bool space_available;
+
+	vsock_addr_init(&src, le64_to_cpu(hdr->src_cid),
+			le32_to_cpu(hdr->src_port));
+
+	/*
+	 * The socket may have been closed or reassigned after lookup but before
+	 * its socket lock was acquired. Listener sockets have no assigned
+	 * transport.
+	 */
+	if (sock_flag(sk, SOCK_DONE) ||
+	    (sk->sk_state != TCP_LISTEN &&
+	     !vsock_check_source(vsk, &t->transport, &src))) {
+		(void)virtio_transport_reset_no_sock(t, skb, net);
+		kfree_skb(skb);
+		return;
+	}
+
+	space_available = virtio_transport_space_update(sk, skb);
+
+	/* Update CID in case it has changed after a transport reset event */
+	if (vsk->local_addr.svm_cid != VMADDR_CID_ANY)
+		vsk->local_addr.svm_cid = le64_to_cpu(hdr->dst_cid);
+
+	if (space_available)
+		sk->sk_write_space(sk);
+
+	switch (sk->sk_state) {
+	case TCP_LISTEN:
+		virtio_transport_recv_listen(sk, skb, t);
+		kfree_skb(skb);
+		break;
+	case TCP_SYN_SENT:
+		virtio_transport_recv_connecting(sk, skb);
+		kfree_skb(skb);
+		break;
+	case TCP_ESTABLISHED:
+		virtio_transport_recv_connected(sk, skb);
+		break;
+	case TCP_CLOSING:
+		virtio_transport_recv_disconnecting(sk, skb);
+		kfree_skb(skb);
+		break;
+	default:
+		(void)virtio_transport_reset_no_sock(t, skb, net);
+		kfree_skb(skb);
+		break;
+	}
+}
+
 /* We are under the virtio-vsock's vsock->rx_lock or vhost-vsock's vq->mutex
  * lock.
  */
@@ -1782,9 +1856,7 @@ void virtio_transport_recv_pkt(struct virtio_transport *t,
 {
 	struct virtio_vsock_hdr *hdr = virtio_vsock_hdr(skb);
 	struct sockaddr_vm src, dst;
-	struct vsock_sock *vsk;
 	struct sock *sk;
-	bool space_available;
 
 	vsock_addr_init(&src, le64_to_cpu(hdr->src_cid),
 			le32_to_cpu(hdr->src_port));
@@ -1808,13 +1880,10 @@ void virtio_transport_recv_pkt(struct virtio_transport *t,
 	/* The socket must be in connected or bound table
 	 * otherwise send reset back
 	 */
-	sk = vsock_find_connected_socket_net(&src, &dst, net);
+	sk = virtio_transport_find_socket(&src, &dst, net);
 	if (!sk) {
-		sk = vsock_find_bound_socket_net(&dst, net);
-		if (!sk) {
-			(void)virtio_transport_reset_no_sock(t, skb, net);
-			goto free_pkt;
-		}
+		(void)virtio_transport_reset_no_sock(t, skb, net);
+		goto free_pkt;
 	}
 
 	if (virtio_transport_get_type(sk) != le16_to_cpu(hdr->type)) {
@@ -1828,53 +1897,8 @@ void virtio_transport_recv_pkt(struct virtio_transport *t,
 		goto free_pkt;
 	}
 
-	vsk = vsock_sk(sk);
-
 	lock_sock(sk);
-
-	/* Check if sk has been closed or assigned to another transport before
-	 * lock_sock (note: listener sockets are not assigned to any transport)
-	 */
-	if (sock_flag(sk, SOCK_DONE) ||
-	    (sk->sk_state != TCP_LISTEN &&
-	     !vsock_check_source(vsk, &t->transport, &src))) {
-		(void)virtio_transport_reset_no_sock(t, skb, net);
-		release_sock(sk);
-		sock_put(sk);
-		goto free_pkt;
-	}
-
-	space_available = virtio_transport_space_update(sk, skb);
-
-	/* Update CID in case it has changed after a transport reset event */
-	if (vsk->local_addr.svm_cid != VMADDR_CID_ANY)
-		vsk->local_addr.svm_cid = dst.svm_cid;
-
-	if (space_available)
-		sk->sk_write_space(sk);
-
-	switch (sk->sk_state) {
-	case TCP_LISTEN:
-		virtio_transport_recv_listen(sk, skb, t);
-		kfree_skb(skb);
-		break;
-	case TCP_SYN_SENT:
-		virtio_transport_recv_connecting(sk, skb);
-		kfree_skb(skb);
-		break;
-	case TCP_ESTABLISHED:
-		virtio_transport_recv_connected(sk, skb);
-		break;
-	case TCP_CLOSING:
-		virtio_transport_recv_disconnecting(sk, skb);
-		kfree_skb(skb);
-		break;
-	default:
-		(void)virtio_transport_reset_no_sock(t, skb, net);
-		kfree_skb(skb);
-		break;
-	}
-
+	virtio_transport_recv_pkt_locked(t, skb, sk, net);
 	release_sock(sk);
 
 	/* Release refcnt obtained when we fetched this socket out of the
-- 
2.53.0

