Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798138889;
	b=HXNTbeNcggFGXy/HIsz6qlYfDNsyOpPZ2XTgknJF9jb12TVn1A9UuX8yURBNs5ajm+ue
	 1MUXetshHcrHezM5QctKj2W4SmN5NEXfVIcfNJTyYHoYdRtkYWu0lg5KH78AS0GQh0Lj7
	 ttq6vjmbAS/snc66oHHKN39gXA1Gxy3GKzsS2vlOTUE9H4/poLzf9+OGoM7CSlRkio2EH
	 kUHYA587GB7NsTp1NmTE/jysEK1MGoQj9RZl0gLcYyCAmSmIU+gWGv7pbA9yRLWwHfl+f
	 azsoQXvh3zY8NojznNzOpd3xZOBCJ3qN2Nmo2VTEydVn6ZkgL5kbrJqfsqa5J9OSexA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798138889;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=RTtOin+RG3Jp+ahvJe2NNusRGLjkCBMoU8/etHzShvY=;
	b=v0mJZxuRx3V83RNZWfy9SLThbQOL4Yg+mzKVkPjlMPVKvTO6V5XL2/aMxaceKYKsTVSw
	 C6b153/4CutSqLlWKYSf6hr9ZXaqig1xSgXrndUC0axh3M6ErzwDftfgXFPukKuT9oIXi
	 c8vTyOIyfMW3PamanpMWSvIOwQFpJ49GdILiKiJINTCwYIj9mmA1NAls0eMaF2FrNTIq8
	 gxu7IxDla8iRmxZfMUUdsq2xjUVOruowy9rmEz7+Qsqpy0DbMmzvA3hYiZ6ewCk99Mwq8
	 h/r/VcEdPHSpwFimnt+Sb1gEgCwiVhDFPCkDVDq0gP/718BNcmchInmYqB0X3XKFszw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B57ue4Xx;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E23B6606A31A
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 19:01:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E23B6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B57ue4Xx
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso29844465e9.1
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 11:01:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798138887; x=1798743687; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RTtOin+RG3Jp+ahvJe2NNusRGLjkCBMoU8/etHzShvY=;
        b=B57ue4XxLhse4X74IJ7sIJYtBCpj5HEtSms2qqQ9nBXPL176UsVIe2bsyrIDujQ5VI
         wsbkInPFoMADdqDrGiaWB/v7AoXwiLsaf8BxAQQ0nSPCpI+F7ugAdsr5H1wzqaBJw0u2
         iRSzTe3cnfvdm307K0Z8pk3IpQdpNSOLvCzL0BIJOhxJxpGe39XU/eQigtM5EHHzpBkX
         xTlGHPlKEjlIlkXg4BDQlA1vljyrt/qGoRvwAwEAZgc1BoUeYzdZlOYaI/jh7q1+PJPs
         DEQRN2l4rH9p6nnL9DqmGnd8Ty3VmsXuE0fYIOI51fWUXc9QFsr7JaQ/CiTdVIBAhrTw
         mclw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798138887; x=1798743687;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RTtOin+RG3Jp+ahvJe2NNusRGLjkCBMoU8/etHzShvY=;
        b=0GdwzBKN6hrXf0iEI5an9QcAnHcHPuyS5owIdqavqRlCYKPT9/gOA4Mr/7FY8dBAvB
         m/WdZho2g54dpiJjCXTydE7x9e4er71osB2BhPqyDhnRRJGhYVAJZ3tL5bRpR9SeRj9d
         trkv1UQsuGip7IGUyDee/u1ree22MkT3IqSBFLIRQF+N2zaIbdEIwL2BTGyIhbXxR3iD
         iAZ+ojuCEt6wl5r9qO8fPv/RsIYJz7zRYDH0XnIvgfcAKiDkWxPTi+mjJDZQ/0BQRK8h
         Z8pBrfxol0wtqb14bdTcRoylLK80oQ6n05sLvpMdm16Zs8aw6PVe76I+7ZBlqCFIuMd7
         lnWg==
X-Forwarded-Encrypted: i=1; AL+hErFBc/NLn2QmZINGTPHTicW+SjiNK27Vnxc6WwNES8A+Tb2UFEobDInQ5eNK4u+V96i66wsryXg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFcTZ0tIeTUUZeh14bz/agu2hWAje/Natqaor22BsIKfgdC7M54
	qQ0L+3FB+bbjv1clfZpj06fC6OB64yokQ3fOS4ZXU7oA13kaAc74Vjij
X-Gm-Gg: AZFdTZdc/nL6ZnAEsdYE0EOsSrzAe1sLE+ZSPUwkD+rir3Y/fQFmMFPt5GA2qT8M3Un
	lb4ZM7E8hIRQC+nbLcnR7WcTvreC8XGBhKNQsgaejWHZoBOYdbDmYlyO+bqpYWyH0+Xv5nJ3l5m
	YqgGvuNxl0FGqDYYgyc/EuBPBEaVoPnIv5zBkHV9BXcEaC0PwCNxMuLTf8UY0x5sXu0/RoAtuVl
	m12EKwRXc/IdayLQA9TMMmUF+5tl+eUbhszHMAzQA3W7xJJxxRcK98z7ehUU7rGemb0jvDripjb
	ozBQ3X03MXupTGNgO6NsmoqyWwQhG3S/fxcJJLDTejf2uuFreEKL9I4RkheRVzMgY9T8rS20+u6
	1B3Zfu7hlVWYK6WAJS7fTRPNPh7/Vln2cspwcxjS6YXnhi8sbTURMToPbdMh9qKulwqaoHnnfE2
	XPvdB4g7ZIxAQNzaZolZ4em++dE0npBXMYFHuNN1NBWqcOLsqd0f027EtFtx8oAjGgNwKfDBeOW
	8S72mn1ZNn6vMc2iLYeOBot8dOZEvvmDBIPVXpNHrikl8WNjqwFWfHAMa2x9WclwBOjA8HVibZk
	ji+JOLxeOJ1KG+Bqmxr0+pLIlyTXK5yJyc4bTDf8Bt/RnyKKDMBfB1lEXMw9Ov7OvGx4Azk=
X-Received: by 2002:a05:600d:82c5:b0:4bd:b7be:f2d7 with SMTP id 5b1f17b1804b1-4bdcf8dc9a2mr160357995e9.32.1798138887129;
        Thu, 24 Dec 2026 11:01:27 -0800 (PST)
Received: from metepc ([46.197.185.164])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13ddb8cb2sm13997369f8f.28.2026.12.24.11.01.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 11:01:26 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: David Howells <dhowells@redhat.com>,
	Marc Dionne <marc.dionne@auristor.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Cc: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>,
	syzbot+6ec884d5767e64c7dfea@syzkaller.appspotmail.com,
	linux-afs@lists.infradead.org,
	netdev@vger.kernel.org
Subject: [PATCH net] rxrpc: Release client connection IDs once and under a lock
Date: Thu, 24 Dec 2026 22:00:59 +0300
Message-ID: <20261224190110.1835982-1-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The last ref on a client connection can be put by a worker, which then
calls idr_remove() on local->conn_ids while the I/O thread is changing or
destroying the tree. The ID has usually been released already by
rxrpc_unbundle_conn(), so this can also remove an ID that has since been
given to another connection.

Bring back the lock and the "has an ID" flag, and release the ID of every
discarded connection from the I/O thread.

Fixes: 9d35d880e0e4 ("rxrpc: Move client call connection to the I/O thread")
Reported-by: syzbot+6ec884d5767e64c7dfea@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=6ec884d5767e64c7dfea
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
 net/rxrpc/ar-internal.h  |  2 ++
 net/rxrpc/conn_client.c  | 13 ++++++++++++-
 net/rxrpc/local_object.c |  1 +
 3 files changed, 15 insertions(+), 1 deletion(-)

diff --git a/net/rxrpc/ar-internal.h b/net/rxrpc/ar-internal.h
index f0c8cbcc5dd5..6dad452a4e4e 100644
--- a/net/rxrpc/ar-internal.h
+++ b/net/rxrpc/ar-internal.h
@@ -377,6 +377,7 @@ struct rxrpc_local {
 	bool			dead;
 	bool			service_closed;	/* Service socket closed */
 	struct idr		conn_ids;	/* List of connection IDs */
+	spinlock_t		conn_ids_lock;	/* Lock for changes to ->conn_ids */
 	struct list_head	new_client_calls; /* Newly created client calls need connection */
 	spinlock_t		client_call_lock; /* Lock for ->new_client_calls */
 	struct sockaddr_rxrpc	srx;		/* local address */
@@ -479,6 +480,7 @@ enum rxrpc_conn_flag {
 	RXRPC_CONN_FINAL_ACK_1,		/* Need final ACK for channel 1 */
 	RXRPC_CONN_FINAL_ACK_2,		/* Need final ACK for channel 2 */
 	RXRPC_CONN_FINAL_ACK_3,		/* Need final ACK for channel 3 */
+	RXRPC_CONN_HAS_CLIENT_ID,	/* Conn is in local->conn_ids */
 };
 
 #define RXRPC_CONN_FINAL_ACK_MASK ((1UL << RXRPC_CONN_FINAL_ACK_0) |	\
diff --git a/net/rxrpc/conn_client.c b/net/rxrpc/conn_client.c
index 48519f0de185..3bb4f0c1490d 100644
--- a/net/rxrpc/conn_client.c
+++ b/net/rxrpc/conn_client.c
@@ -45,7 +45,12 @@ static void rxrpc_activate_bundle(struct rxrpc_bundle *bundle)
 static void rxrpc_put_client_connection_id(struct rxrpc_local *local,
 					   struct rxrpc_connection *conn)
 {
+	if (!test_and_clear_bit(RXRPC_CONN_HAS_CLIENT_ID, &conn->flags))
+		return;
+
+	spin_lock(&local->conn_ids_lock);
 	idr_remove(&local->conn_ids, conn->proto.cid >> RXRPC_CIDSHIFT);
+	spin_unlock(&local->conn_ids_lock);
 }
 
 /*
@@ -56,6 +61,7 @@ static void rxrpc_destroy_client_conn_ids(struct rxrpc_local *local)
 	struct rxrpc_connection *conn;
 	int id;
 
+	spin_lock(&local->conn_ids_lock);
 	if (!idr_is_empty(&local->conn_ids)) {
 		idr_for_each_entry(&local->conn_ids, conn, id) {
 			pr_err("AF_RXRPC: Leaked client conn %p {%d}\n",
@@ -65,6 +71,7 @@ static void rxrpc_destroy_client_conn_ids(struct rxrpc_local *local)
 	}
 
 	idr_destroy(&local->conn_ids);
+	spin_unlock(&local->conn_ids_lock);
 }
 
 /*
@@ -162,13 +169,16 @@ rxrpc_alloc_client_connection(struct rxrpc_bundle *bundle)
 	if (!conn)
 		return ERR_PTR(-ENOMEM);
 
+	spin_lock(&local->conn_ids_lock);
 	id = idr_alloc_cyclic(&local->conn_ids, conn, 1, 0x40000000,
 			      GFP_ATOMIC | __GFP_NOWARN);
+	spin_unlock(&local->conn_ids_lock);
 	if (id < 0) {
 		kfree(conn);
 		return ERR_PTR(id);
 	}
 
+	__set_bit(RXRPC_CONN_HAS_CLIENT_ID, &conn->flags);
 	refcount_set(&conn->ref, 1);
 	conn->proto.cid		= id << RXRPC_CIDSHIFT;
 	conn->proto.epoch	= local->rxnet->epoch;
@@ -682,6 +692,8 @@ static void rxrpc_unbundle_conn(struct rxrpc_connection *conn)
 	if (conn->flags & RXRPC_CONN_FINAL_ACK_MASK)
 		rxrpc_process_delayed_final_acks(conn, true);
 
+	rxrpc_put_client_connection_id(bundle->local, conn);
+
 	bindex = conn->bundle_shift / RXRPC_MAXCALLS;
 	if (bundle->conns[bindex] == conn) {
 		_debug("clear slot %u", bindex);
@@ -689,7 +701,6 @@ static void rxrpc_unbundle_conn(struct rxrpc_connection *conn)
 		bundle->conn_ids[bindex] = 0;
 		for (i = 0; i < RXRPC_MAXCALLS; i++)
 			clear_bit(conn->bundle_shift + i, &bundle->avail_chans);
-		rxrpc_put_client_connection_id(bundle->local, conn);
 		rxrpc_deactivate_bundle(bundle);
 		rxrpc_put_connection(conn, rxrpc_conn_put_unbundle);
 	}
diff --git a/net/rxrpc/local_object.c b/net/rxrpc/local_object.c
index 169f9dfdaa77..5a7acd595e11 100644
--- a/net/rxrpc/local_object.c
+++ b/net/rxrpc/local_object.c
@@ -140,6 +140,7 @@ static struct rxrpc_local *rxrpc_alloc_local(struct net *net,
 		memcpy(&local->srx, srx, sizeof(*srx));
 		local->srx.srx_service = 0;
 		idr_init(&local->conn_ids);
+		spin_lock_init(&local->conn_ids_lock);
 		get_random_bytes(&tmp, sizeof(tmp));
 		tmp &= 0x3fffffff;
 		if (tmp == 0)
-- 
2.56.1

