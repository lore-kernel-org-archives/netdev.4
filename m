Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798486699;
	b=kQEd476HSFVj6o5eMF3lhknD+JwJy4siPsZstDQERBvte60Gk4tyArW5cqSA2/CNNua4
	 QpoT///G7tis5QJZzkJB0KLk5HwqkBN0DeI7I44DnpKG5wpQnS+leH/A+w8unKh+mhV1S
	 Lie4O0UsbN/73xHOjnfd4EX4MKyYszIqDeYEeTrJfOUmdZPHETOxy24luqEl0rnBjMqrY
	 yq6tEN+4KB/h1VkriXBSeKr3ynjpNTqwmlns32GZUbxjiVQhLvRFkr6PZd5EznUV4X4mi
	 kEdJ/EF55+eguPJ80ikI/gwrP0C0tN9NR5vOHZJWNBwAmd94AafCkLTR0wN1GnzhT/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798486699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=le+DGRfUOnjAy4wZbfUQvisyYpf+jEMeZbzDNbyEO3g=;
	b=ZpVJVl+xz3Qlrfr3rHaLBOMMhVYN789UnhASzLd7qEqzjK+5Wft+d+0TKei5fZuU2ZDJ
	 z9uuuDLrZoNT+Z69F6TGM9SKpOzfVyDIMB8hnWN0yCzAVDKNSssuIo4lPjHgYm/oYUZzU
	 8KzZ8wsGqb88094zVIcBMiKGUcdbT4eZAcg8Do+1c9VVcOtzXSuEVwcVgQiAdEj28UIsn
	 5u0S3SX0M4AjIRdlS5LnGHPPt8X02LJnFtxHfpWJezngiK3OU2dse7IWiNE/QGb3zkvr2
	 7vpdEEq1nWcguuH851QG9rP//wKhDJvpU+WEyk+QxR3v1KT0fj2ealSIJcOCL56oUDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tFwa2lBF;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FEC660A2602
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 19:38:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FEC660A2602
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tFwa2lBF
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4f16c8604f0so562325f8f.2
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 11:38:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798486697; x=1799091497; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=le+DGRfUOnjAy4wZbfUQvisyYpf+jEMeZbzDNbyEO3g=;
        b=tFwa2lBF4HGtv9C+pLJiIhTNFYB93GAAYPLFSGIEn/zQQ+Lcb4PmOHEBCLbdQBVh+2
         rYR4TiVNzBAx/TUR349YyO5wDFULOLTyGgw/qezxHy2JwUpktHHUCFbb1P6uPMGjZodK
         qYM4Q11nAtDJHmOisaBA12F+U5bdLMVJ5D4E4Road70y73ZuIXDwKdsyFXOKczIv+d4w
         zKxfQXRspZIW0NtZLoKsS1sSAWcArkG9DzrDdGzNoQTcHwNCAUkj64hoKoWVa2Xq73zX
         zV4mJTg3VZjBuPKz1RWyYrC3yQHOTwvsrTF/h7XtVII8NLi22kZAUBO8IxG6Y3du0YtN
         vCjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798486697; x=1799091497;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=le+DGRfUOnjAy4wZbfUQvisyYpf+jEMeZbzDNbyEO3g=;
        b=sEXnP+uQCv5mEb09Qmhnfgz7AihM9zkiorNl6/BuSjfuMXi2Ob6OIYCdTHY7a2GOSf
         FrIptTY4TvyPYSwaNLU0td1jYCTnS99MpVgMCSZ6OzyWodAlA77qmCXU2wOboYTAQnlI
         72gYH5tICmXm3b+Am3gdyzcSLzgP54Y7sPkReJe1u62gcjmVsbvhRJBqV3JurQ4kXKn0
         9hCIMRH7lwyPvAqHTCLv2HGoQCPTNLxLoB4UhQ970mBo1X/YT1JV1l/VYpjRWWa6kYKN
         A2N3R8tFfaXHNB/dWz0Tx+O+CJMPLikxcpYT7SAoQYVnxNhw518VJbPPipMKlC4jbYbx
         ASyA==
X-Forwarded-Encrypted: i=1; AL+hErH1ZRWSWLM4tSKr2x8jDCecfx1iUZIQ6iZm+TqfP7na8lMrpK5Qc8E7aW42Om450PuR7l11dZk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHhNmBBcjHJx86CONmcIA5aY43p5LVPgT1reJ/LD+UTDcfFrvma
	PQd6cK86iAuDonx9eUh0w4P6Xc7NR9PwD+8u7j1+MnRSxtHe8VxW6IdW
X-Gm-Gg: AZFdTZdhxP5JtBORWKon1SXt7BPq8zdEwAGhX756S2qTmIHQgGeOF1HfP6ZakEY8F+k
	YK3h21b1GwakhHB1n30kjaBetQpW1JuuWQ7yooDDMolXDB9rX9P/TcCT7s3ZeWmjRXlc+KtAR3U
	e7qmeUXRCJhQflvo+j4DUuX3LtlZAwjT4HGXJ/zC/PIKS9r6Zh9xxJmsKPSyaV5CiFuS2jZBCFU
	upO6cU56SQGuLclocD316aprjtXJAXB3tG6CwTUXMLE4RdhJDz0vs/b7diNer9VsILOVIQMjeFo
	0ZjP5QVUO6j22rarH3u2u9KbddVVBTjR9IRIRskOvJ8RXI7To0cE4EaSQZJBmQbHWR4Fgr7Eisl
	rCtqJdNL9/3J7DxiONF1qzsXAj/r66jTnPKDr5jdt5dOroMeOJk+M9Ny1lH+8aIMzDIlCNnXDsl
	LwR2KjvCRParZPrWifT1manHx5S2MVAaaSKTdLJwsghExK3KRG6emzBP89yTxrvApfBCCphNFo+
	ftwzX+EAAZn4pVkqt7WmYTEtCtimCZIpu6FavERTXImvv86e+wqOMm7QarMkbc0q5reNhj5ZmJZ
	7u6HS1wzKGY4tJ6WTs4tvA3I7r4iKwGVEix9yp8gX4wjBF5E
X-Received: by 2002:a05:6000:1889:b0:4ef:b21f:b240 with SMTP id ffacd0b85a97d-4effe7bd1fbmr32033131f8f.40.1798486696736;
        Mon, 28 Dec 2026 11:38:16 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effa7a9f11sm40851175f8f.15.2026.12.28.11.38.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 11:38:15 -0800 (PST)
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
Subject: [PATCH net v2] rxrpc: Release client connection IDs once and under a lock
Date: Mon, 28 Dec 2026 22:37:42 +0300
Message-ID: <20261228193754.381911-1-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.98.0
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

Also only BUG() if a connection has really leaked. idr_is_empty() is false
if an earlier ID allocation failed half way.

Fixes: 9d35d880e0e4 ("rxrpc: Move client call connection to the I/O thread")
Reported-by: syzbot+6ec884d5767e64c7dfea@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=6ec884d5767e64c7dfea
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
v2: BUG() after dropping the lock and only if a connection has leaked

 net/rxrpc/ar-internal.h  |  2 ++
 net/rxrpc/conn_client.c  | 28 ++++++++++++++++++++--------
 net/rxrpc/local_object.c |  1 +
 3 files changed, 23 insertions(+), 8 deletions(-)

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
index 48519f0de185..139360b54355 100644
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
@@ -54,17 +59,20 @@ static void rxrpc_put_client_connection_id(struct rxrpc_local *local,
 static void rxrpc_destroy_client_conn_ids(struct rxrpc_local *local)
 {
 	struct rxrpc_connection *conn;
+	bool leak = false;
 	int id;
 
-	if (!idr_is_empty(&local->conn_ids)) {
-		idr_for_each_entry(&local->conn_ids, conn, id) {
-			pr_err("AF_RXRPC: Leaked client conn %p {%d}\n",
-			       conn, refcount_read(&conn->ref));
-		}
-		BUG();
+	spin_lock(&local->conn_ids_lock);
+	idr_for_each_entry(&local->conn_ids, conn, id) {
+		pr_err("AF_RXRPC: Leaked client conn %p {%d}\n",
+		       conn, refcount_read(&conn->ref));
+		leak = true;
 	}
 
-	idr_destroy(&local->conn_ids);
+	if (!leak)
+		idr_destroy(&local->conn_ids);
+	spin_unlock(&local->conn_ids_lock);
+	BUG_ON(leak);
 }
 
 /*
@@ -162,13 +170,16 @@ rxrpc_alloc_client_connection(struct rxrpc_bundle *bundle)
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
@@ -682,6 +693,8 @@ static void rxrpc_unbundle_conn(struct rxrpc_connection *conn)
 	if (conn->flags & RXRPC_CONN_FINAL_ACK_MASK)
 		rxrpc_process_delayed_final_acks(conn, true);
 
+	rxrpc_put_client_connection_id(bundle->local, conn);
+
 	bindex = conn->bundle_shift / RXRPC_MAXCALLS;
 	if (bundle->conns[bindex] == conn) {
 		_debug("clear slot %u", bindex);
@@ -689,7 +702,6 @@ static void rxrpc_unbundle_conn(struct rxrpc_connection *conn)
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
2.98.0

