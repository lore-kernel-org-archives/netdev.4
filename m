Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957868;
	b=Nblkt+MWptDHPjNNIq3r/kmpRP4cfWoZklSTSawsXS3dyF2vxab1DC07bSCZ3C9yj7OM
	 Qs0x0JblYyppwhUmq6VLi/q/4y3DYQ8oIf2/DEvX541R7Wh/D1aJ/GdadSS6baU2HnbW8
	 BdzEirYN0awMqCS2LdeFiT//8XWbknezq0CDezj8KrxiIuBQjH29ZAQ10/T6tRxDZWiMk
	 ThES8GiHT/0iUWAqUYUsbgVReERiWXDGar4kCREczjGvKT+9dl5VTd/J8AlmulP/nHLyW
	 2FPRYWV/zvBWZanImXkLi8GuWQGhucvXJIejzblfzYWliyq1MvAp/u9YcPGjf3S/jXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957868;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yWCq3h4bCmPlQUnBhcl0VGcF2DSb1/PB+gNIKjAGzEc=;
	b=TB67sVdNpyKf1IEqY7xOVJb8+QlzNEvTEr4WypTcPpJ9c4hNABrdI5XXmXQiPSjmhE2O
	 wYtrec/xzxMYj6vfPezOKvcvu/UDC5X0dAT42NkBK9Ykd3ooJtxTBB4uQsa/RA2ghjQQ3
	 jIlekds/ZE739TMUBtjZeIjVJiHr7mNjzh9OH/G+5sJoBWTRE8JeTMAhqarV/pwzbMlj4
	 oRJHmRJhBMQMCge5mOMl7/5ugD5nJrbhCK2DdCmyO1wzdbB+InkFKon+GZeU2O0xYh6W+
	 P/0laIa8ZTl7Xvrz87j8/2HZ6iUsNuSCjpEM9z3tRgqELU+HcmbUD+IAzzISuN6wOvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S2yB3Sb4;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 046C7606A330
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 02:57:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 046C7606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S2yB3Sb4
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-3282db206d3so847550eec.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 18:57:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796957867; x=1797562667; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yWCq3h4bCmPlQUnBhcl0VGcF2DSb1/PB+gNIKjAGzEc=;
        b=S2yB3Sb46N7OGGusKCnARSmCHWtHf23mCjhjmnHrVhoWJ60bHZnbnaSe3mcSdZ1nwk
         nd7nJg2kpBjSZvsLj8K30oT82Po7Kg/zxLuxrrVSmwRj5fxX2CCrlqcB2h15CalfbLmk
         HNJQdFV25A9Zk+M2nAuhY1FHPujsENTxLCgujJ1NiEg7+ik2z7N2VbY2d+bQOyMQtC+6
         TfugqoDieXyQBJ6rTJh0ZN95zDL1wt3jEkLwWFI3RdjWBcyqOyYFXZPIth6FQ2GIPamc
         Apm11V4ytCumcN5dwawR+xxUfnalGelsUdQJlJZ+eCinkIBmWzrBIUaGm3vcIqX9oPbx
         GHCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957867; x=1797562667;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yWCq3h4bCmPlQUnBhcl0VGcF2DSb1/PB+gNIKjAGzEc=;
        b=U26s8aBESW4a2ilJkA4v9rhinNIn1a781rqjhiRqJnim+/9VRz72hqJhu1RPWfSSKy
         7Jgp5rvPuniSvfPanRGM/HfM9XUhiF/iEXSfZVzTPkSQ77tc7h5+DkfuGBa7NQ3OcUHW
         vc2clIy2BAUKZLecMW9OQclBXEASWNUtC4Hnb2uEsSNGvP4kd7NDtWFj25I55rOuQ+o0
         SBPg4WOysmu7sKeDcX2GP8nu+W53Tbm3bbXHCLRre6cPQ/Yba9RwkNU94la7kSM6AYhD
         f1CEyNxbObtyB4jx8spCUoFM2AA5LYcog7PW0Gc2geExc4EqaZLu+LChzPmjrCQGqwDn
         sLxA==
X-Forwarded-Encrypted: i=1; AL+hErHWI6nbdyR1DlEWD414vtRe1kLeI1dSSCxpILcJ967wjhcnOqstqzmqKFJiesXWCckKJ/hLw+g=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUdId97m7vn7K1xhYc0r5rayX/Huc/PL1ee6NxcOZrnPiiGgpX
	Zz8po/IwZePdmwElQlu62JUnm/pHmnq7sSqFZXu8on+DN/MF0UppCsLJ
X-Gm-Gg: AZFdTZeO80dj+OzpinhTU84hj1unG3Bsr+mbYEXfjDSVS8HPCaXN3wDMOHf5j/Ooxau
	4LIcrxnoL8sKw/UlyYAG9TvCX2rKuQHfwWC7eUPwiOTBskXarbpm+MNQtcCavKlCrSF6YLdte23
	2gzG3O/Gj+Bw415HjATUZWGi1s9jWPf1j2aiMbq9RY3URcHTFJMbGydUJ1v/GWaXOdf6Za9Vl2m
	jOIhTZ7Cv8XYNbwvoqgCNAEe5XIxRAw0a6qKHLIb91gUgSz63ReQ1KKYSW3l+i7Q1vmY9dCcXgt
	fJ4wgMqckntzb3QL6NMhix53Z9ihYUu+RE5mkO7iI8VUywa7RwPFipckobLjD+4paMAe/e4ARaV
	heeUd4Zcv/t6Wkj4b7ai24ldU8vaC7EXRw9vKt9Mg0DG4ae5c0qfrTqhYcCQOtvNLVlJOnGBdC6
	w3iJwFREhTno7qyG5Hzfg5yphNdLt58Ala/+Ly31zypviI0vu25kzFFhtEsMwXiZ/ADkDnUSg85
	qCZpg0t6gtHd6j9k/kzTIKPF10QBK3TEBhfh0glzlzt5vQ2qwrbmyiLoJxoYpLupkmrFwAPtDIy
	ZUBK8Z9o9H/ltTcZ5DC4T8+FWPHk
X-Received: by 2002:a05:7300:6d08:b0:376:5b99:a816 with SMTP id 5a478bee46e88-389e34467b2mr1213811eec.3.1796957866416;
        Thu, 10 Dec 2026 18:57:46 -0800 (PST)
Received: from dbg-srv ([111.194.74.218])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e776d434sm975543eec.13.2026.12.10.18.57.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:57:46 -0800 (PST)
From: Jia Jia <physicalmtea@gmail.com>
To: Stefano Garzarella <sgarzare@redhat.com>,
	Bobby Eshleman <bobbyeshleman@gmail.com>
Cc: "Michael S . Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v9 1/3] vsock/virtio: split socket lookup from locked RX processing
Date: Fri, 11 Dec 2026 02:56:53 +0000
Message-ID: <20261211025655.17892-2-physicalmtea@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211025655.17892-1-physicalmtea@gmail.com>
References: <20261211025655.17892-1-physicalmtea@gmail.com>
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
Reviewed-by: Bobby Eshleman <bobbyeshleman@meta.com>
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

base-commit: 8df0638138d3e0344fd1fb36cf2d1ca1cf5028f0
-- 
2.53.0

