Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796397122;
	b=fcIqt0BNM2356NVCcE6y6S4H4eMnd28DQ6fBKJaGJMcTXXTeSKytYfwkx9QVhqntn7FR
	 SKs4IKUGmXQONuH6Y6cGaQkQOhNiqUsejwxm9gvlerQETeYMeGFWFWVBuPHEXc6Z+A5gv
	 8SEHsOdzx1fPMRC+vR+q8CGJgRTtYC0SFjc/In1zh5k/8YcJ+eb6zOkLV315DOdn4+q4Z
	 g43VSUlLhwaizzKuGtdCwRZcFp9xgJQmGl7q5ly0e3T00+a1lB+zvNGww22WyUu0HUWTy
	 Lrvww9Fbx1EoUVEh0amtBNlzf0GWdyN0iv+DZzJ7XWwLVPEA5z2plpBdBPrQ2VwCIlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796397122;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=maKflaiPp/YK1JfzITWg8f5N71eYZK+7tr9+lBawIHo=;
	b=GsKOqNxawKeIH1smelNGTLhBJb5I8LQ9qP20DldYKxx7bMi1ZQAmxjkukRrbw45oz/2B
	 cRlSG1boO0pihoqxXsiL1zwOO0NM7nQBL70xYNWsz97u9OFFvvsQ44I5QvC412TgwCak3
	 sVWVhEIHFUP6fUjslPh5CMi6xqjlenyVNH9NvAZBDAk5c4dPlwCRbQTckV9ELSl3Ds48L
	 6WOEjnuOyn/KcsMj2Mhf1T32J9CWCGMGGVrkk96vJD3wNSmRsL7FP94E8ci9SasnpRoqG
	 t0VuUFXJv+5Xo/pJ+xPFsUwwjKWKsi7lbR2PapBILch6sS+Py0dUMHrjKUtajb4wJWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xox28cCp;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69185606A68C
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 15:12:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69185606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xox28cCp
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f046b0adc0so7901415ad.1
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 07:12:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796397122; x=1797001922; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=maKflaiPp/YK1JfzITWg8f5N71eYZK+7tr9+lBawIHo=;
        b=xox28cCpfNDjfjEsxNjqi8DFRqcbgHCY6WpnVj2qqZhlQACB15Xf/wKOJLXuCwGkuq
         Ab6LUV5TgOt0xJh6wlbkisY7FS2m+J21XZX+IDFSKcTnJdrvVAnPw10RgN3f8I2TKVJw
         YDA1oGH9SGguI85turzyY5f2RKPFUybKXEYunULMnPMC0cI5F0fM8369XTUfTrsVfZRW
         PPzH8JamydY7OJqH/noczrgeg+ta9fONBdP6A5Rs/VKIaNPXBR5VCNIBHHSbsGDbJFPW
         K8+xNqvxI7fro0FW0dEvwCxhBozKK9OAK77EUb2idpOfmDihJkBXULvvNF2sgDIBo87N
         ZROg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796397122; x=1797001922;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=maKflaiPp/YK1JfzITWg8f5N71eYZK+7tr9+lBawIHo=;
        b=fmouGuD1rHM4AubFPuasHOCTgD3GM3qerMJjsI7cz8OeOSABcrQGhFW26QWJX8Cx70
         TCW4u+AqrNmrUYthyoleUH073kfkpUp8r2qPns7hrieVT51d2SQ7yggHb04xBsrpxDBk
         N1Fxry+smqa2dFVzcAKPvPJ0yboXtZIfvg+cCzaJI2Ovo43c/tF4+Lc8pZsddAthYMiM
         7n4ork0ulNnd+6k1Q0/Yom8sTgxaBjJdNZadb1tlquTxKHP+zQieBs7vP7VyA9cwIuhs
         xH8uhejX9OcsHrG/Oa0f/h/ZBKC4wN6seuekjizRjLvixzLh4Jlv8DfUPSJYqDxRh/wo
         tGBg==
X-Forwarded-Encrypted: i=1; AL+hErEBw8g5wfbxaN46O/UK9xPyKOf7wk9t/aSEliqMWP8n1/5fklS2IW8pmUylMd3I3vFyiqrYd34=@vger.kernel.org
X-Gm-Message-State: AB4q+uEKMoHgcxP1pmgvqKL77FljFrt/iVgOVKeRidgTxflGSCPYdzM6
	FmotofmIFgOCQ5tShNwlb9SyfQYWubW1W/8Gw0Btgf99Eh3136O/jGTP
X-Gm-Gg: AZFdTZfKFYR2iwd/RMot0/hu45LMY78BHMXUGDHbN613pudQ5bsYpl2/mZlyEsZGQ3/
	0EE7VhR4C4Vb7kXli9DkSPC7xVY9LYLIakRm8qzi1UBiLvqeWJmGcvqOvvHLZ0sSw2rw1A7RUnR
	dWjoQ3bghG5J7+g/foAyMyw+MNX5oZrngms36CfUj6bfMJzMGbhvrIWJp928osMKuUFheoUi3jp
	AnWGr5qx07CMMFVwKfiJiv7wX4eNbUDfqgniNMhnGzenNgvSiAh4pMhYt+1hbMN3nnEn836ClIZ
	8HTGnKjbgcjxyxqn5zvMNxeIqRrWHyENCVMFHeWG0dbLXK2Tj15feqTYv5HYyU5mi+LyYUWV4NE
	aPVv6/1BM0yIpuqBj4GwvuLNgaSaMfDizd1Ql5UHC/zfvSd1oBBiWqPuAfA7RFDraL/ZfS1N61n
	iLt1OeFIeHJ6FNzXuH0rP+FtE7BN+oddPlMT0Oy6OukcBsaODyFFjSL72EwxdBn+qAJhuaTqFB/
	j7Co0sHiKCzCE7BHSBsiEKz4TRIpgbcnP6bNDI6PLumxog/5Zh18ZAMyvo7Cn+IgnjSB84CTRkU
	YsIja25HZ76Vinn/XncDX4llvGknVWFN4pudl0V9ZuJq77OSaQ==
X-Received: by 2002:a17:902:cece:b0:2ed:379:1592 with SMTP id d9443c01a7336-2f1ba1a1933mr23493385ad.26.1796397121196;
        Fri, 04 Dec 2026 07:12:01 -0800 (PST)
Received: from dbg-srv ([111.194.74.218])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7964777sm14078995ad.67.2026.12.04.07.11.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:12:00 -0800 (PST)
From: Jia Jia <physicalmtea@gmail.com>
To: Stefano Garzarella <sgarzare@redhat.com>,
	Bobby Eshleman <bobbyeshleman@gmail.com>
Cc: Stefan Hajnoczi <stefanha@redhat.com>,
	"Michael S . Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jia Jia <physicalmtea@gmail.com>
Subject: [PATCH net-next v7 1/2] vsock/virtio: split socket lookup from locked RX processing
Date: Fri,  4 Dec 2026 15:11:02 +0000
Message-ID: <20261204151103.113676-2-physicalmtea@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204151103.113676-1-physicalmtea@gmail.com>
References: <20261204151103.113676-1-physicalmtea@gmail.com>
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

