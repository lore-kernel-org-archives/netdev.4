Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797940806;
	b=MpUAXRLWjvIGhi0gXxD6/gg16HKwunwMflukNIKjeLTqCFNtiU28QiIch07+1OXBtmQs
	 0ZmpFVKADjTGdkykh472eIHTkSL3tlL0wqUtPzZhV7y/JWhSMkalF4YkADxWmLyzJGEOk
	 LI72leXzthcHDzEXrkElHDuexJ2Uf6iMPMbQ/hRgQIU2hDKqcXxkMip9TtqGNh38lplJe
	 j2rKp2wGt3fNnWMrEOarqjFo8joPy1bKEekorcJ+J3jp6FdOCstU3/Cucq0UB8B1gCCHD
	 k+5ftnfyj2odhmEu6OUGDA/je1/x6YARTmua737uCeLmAp3T1i/OnkPi7s+2fSuCfvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797940806;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=C9Q6qHpQpDdL46Asd6OXI/OexDDOidPSHUk0MZEAR6Q=;
	b=nIUlI8XiPvEM+6qEuSCm1/NhhFZv9GA/z/JiWg1kycRqRy3ylZRmGZhsITShSUIet2Jk
	 AkarcWdmOIVLNA4C1AnX3Ot9FCouFmE/PMWtvZVYLCYx+VIgjZ1gRM5dIbuY4vWgqjTYK
	 W1aX5L/eiCQbc4u8aFgfokba7rw4PDy5F1NHQriOrUUOHogP4lRzj2ryG46BQPgKFJbgG
	 Z40TpgVLRiJfyvCPKywrZTb8MJNunZR2M3oKjvyciKKbwvb5zbZEyzj66gnNrVGCFks4+
	 J+P2h3vZ3aopL6Y4s6rQXvJ4MYbzB4KJJX6PtLf5wnmiseK54B+begY00OYZzxTPMHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=esTbuRG2;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24876606A33F
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 12:00:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24876606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=esTbuRG2
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f554371927so6722915ad.1
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 04:00:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797940805; x=1798545605; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C9Q6qHpQpDdL46Asd6OXI/OexDDOidPSHUk0MZEAR6Q=;
        b=esTbuRG2mWYbNKUjcVXh3/q+0Hk8A/o/HJ4p2vQQsPLsgK1UyS7TdFMgG/N0z4KnEt
         iATIvgbYDKzp64wo+VA6ges7sI2uqJP/7RrAB/WMtf6P5oOBVnM20Cxjcpf+EgUgDK0L
         VSkxS7MhslAia9xAciJos2/z+RiKIV+eqkTXFQlT21cSo6tNVHazLoGZyJDUZAwyeHaq
         ej9NqHn9B4GCvh4sXbQbN8RKFtNKZah6bSm66PFV1Aj4JdkdNtrOG8aJxk/6Nwey51oW
         Wb0kKrx587ap+XEXfvLlcMn/g3WcX0hSRv8gp4uvE1kxd9fA6XD8cElUoSP3YK9oA4D+
         31Ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797940805; x=1798545605;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=C9Q6qHpQpDdL46Asd6OXI/OexDDOidPSHUk0MZEAR6Q=;
        b=CiqrwFKqL20Nv7OZUWHCHB3JyRl84fAxYE6VUZ2nluno5DnoIjdzuhUmKDM17viNCV
         o52t8W8ZrU88VQQytT/zZGwRXD5OVWRuejTiM6jb8X1k84Be9AYoSwEJvhUSPNEdcJFJ
         fuUSGh+SPABAcQLTOthUux0XA7DzcTdA0LgWtMHmUXz3Bn9LxoqXAin7P2SToz09TOSU
         EWyKFRyBZre+k/fFBhjilwgMBi3TnoydUFJqOk69F9G2JlgAbUesNftiRadM1pvnAa7J
         hxGD8h1NOIwaI5YZ+zjZNAnHRrVCUOvTVfKpQT4k/T+QrsBx132UfW9wrNT2RSA99pbs
         ROoQ==
X-Gm-Message-State: AB4q+uFnSUwiHVIckdguGQmZxZ7FZc0HV8eJ0dWoubfOZcnSA6H4Yy9Y
	xFN67eRClhBXqcRrAdXMyi7qdXsCV32kuBYgXx8xNQGxg8yETykGsFqDAvl/xw==
X-Gm-Gg: AZFdTZeeWt4wzUWahVjMaQX+OXC5ss07RGFprVu95DFkwWYqY/k+pZpATHCudZAnRDR
	l9VfGKuPBscc07/mKybOr0EPj3/JXAUxn1S3C7uC8p5fb2/2B+rEwqzHG4wbg0A+c4zYElwWdBc
	gw8/fUFa/JdqtmgRGskiBMct4wLQSxPU8ZqjiidHZOBy5odAtxLGGwl895BsFdAeIL7in+XrOWU
	DTGSKaVXpoh7OSA7k16Hh6TDxIkC8cFGvEWJsk3kH4TOgC7UVg2dK66UzRj0LGsNpk78JJyIxpc
	nn3BxHvijKtZpZg66ptBxkZVmCBegdGvBaYZ1WtZXnf9LmJu71mTbhI8Ifcpyb+VmLYJoM+EnG7
	Yf93IrevhzvDiXlqhjQGgy5t1Wnuwe67NwyhMWtIdSZ1fxcgZcy7z6+Uc/Y69YpFF8dIQh0AWNz
	8psckoMywdOo1impH3fzLjL7Wis6oZ6Xpbuq7+rEwWFs6npIFF5+FCCi8snSB2m59IG2iQPFnc7
	epBTpObuFNhTdPT5w5U9dX1HsqBxK/XLgi0aiABTR/jn7lEYyYbLNUOfES8INje/8TifHM5L2yW
	cFbdatZ6h8yrigUkw2PyzGnwA7A8RWSvtmu289FM1eYN7SfGTna1xLMsHXHRqXmRBDhO60rHj7J
	U3wT6ivS3vv6Ez9Wrmmm9rZ9e75XoQX9b9vk1Dhn7KKMEilHsV/M2lil2QhvAFytVPagb1JlyAv
	zeDBWZSTpkwCJAcuCEJtKKBw==
X-Received: by 2002:a17:903:41c1:b0:2e6:f3ed:a551 with SMTP id d9443c01a7336-2f77213cc78mr11317055ad.8.1797940805300;
        Tue, 22 Dec 2026 04:00:05 -0800 (PST)
Received: from localhost.itotolink.net ([1.53.115.97])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58d8ad16esm67334215ad.60.2026.12.22.04.00.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:00:04 -0800 (PST)
From: Lee Seong Hyeon <ihopenre@gmail.com>
To: netdev@vger.kernel.org,
	linux-afs@lists.infradead.org
Cc: dhowells@redhat.com,
	marc.dionne@auristor.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	linux-kernel@vger.kernel.org,
	Lee Seong Hyeon <ihopenre@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net v2 3/4] rxrpc: Fix leak of conn ref if a CHALLENGE is queued for an aborted conn
Date: Tue, 22 Dec 2026 18:58:06 +0700
Message-ID: <20261222115807.289718-4-ihopenre@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222115807.289718-1-ihopenre@gmail.com>
References: <20261222115807.289718-1-ihopenre@gmail.com>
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

rxrpc_post_challenge() takes a ref on the connection for the CHALLENGE
packet that it queues and rxrpc_process_event() drops that ref after
responding.  However, if the connection has been aborted by the time the
work item runs, rxrpc_process_event() returns early without dropping the
ref and the connection is never freed.

For a connection without security this always happens:
none_validate_challenge() aborts the connection and the packet is then
queued anyway, so a peer can leak a client connection by sending a single
CHALLENGE packet.  The leaked connection keeps its ID, so if the bundle
subsequently replaces it with a new connection, destroying the local
endpoint hits:

  rxrpc: AF_RXRPC: Leaked client conn ffff888002ce3800 {1}
  kernel BUG at net/rxrpc/conn_client.c:64!
  RIP: rxrpc_purge_client_connections
  Call Trace:
   rxrpc_destroy_local
   rxrpc_io_thread

The ref is leaked in the same way if the last socket using the local
endpoint is closed before the work item runs. __rxrpc_use_local() then
fails, rxrpc_process_connection() does nothing and the packet stays on
conn->rx_queue, which is otherwise only purged once the connection has no
refs left.

Fix this by dropping the ref in the aborted case too and by discarding
the queued packets if the local endpoint is no longer in use.

The bug was found and this fix was written and tested with the help of an
AI coding assistant (Claude).

Fixes: 5800b1cf3fd8 ("rxrpc: Allow CHALLENGEs to the passed to the app for a RESPONSE")
Cc: stable@vger.kernel.org
Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>
---
 net/rxrpc/conn_event.c | 34 +++++++++++++++++++++++++++++-----
 1 file changed, 29 insertions(+), 5 deletions(-)

diff --git a/net/rxrpc/conn_event.c b/net/rxrpc/conn_event.c
index 474db9952b11..8f20bd487c35 100644
--- a/net/rxrpc/conn_event.c
+++ b/net/rxrpc/conn_event.c
@@ -262,6 +262,16 @@ static int rxrpc_verify_response(struct rxrpc_connection *conn,
 	return ret;
 }
 
+/*
+ * Drop the connection ref that rxrpc_post_challenge() gave to a CHALLENGE.
+ */
+static void rxrpc_put_challenge_conn(struct rxrpc_connection *conn,
+				     struct sk_buff *skb)
+{
+	rxrpc_skb(skb)->chall.conn = NULL;
+	rxrpc_put_connection(conn, rxrpc_conn_put_challenge_input);
+}
+
 /*
  * connection-level Rx packet processor
  */
@@ -272,16 +282,18 @@ static int rxrpc_process_event(struct rxrpc_connection *conn,
 	bool secured = false;
 	int ret;
 
-	if (conn->state == RXRPC_CONN_ABORTED)
+	if (conn->state == RXRPC_CONN_ABORTED) {
+		if (sp->hdr.type == RXRPC_PACKET_TYPE_CHALLENGE)
+			rxrpc_put_challenge_conn(conn, skb);
 		return -ECONNABORTED;
+	}
 
 	_enter("{%d},{%u,%%%u},", conn->debug_id, sp->hdr.type, sp->hdr.serial);
 
 	switch (sp->hdr.type) {
 	case RXRPC_PACKET_TYPE_CHALLENGE:
 		ret = conn->security->respond_to_challenge(conn, skb);
-		sp->chall.conn = NULL;
-		rxrpc_put_connection(conn, rxrpc_conn_put_challenge_input);
+		rxrpc_put_challenge_conn(conn, skb);
 		return ret;
 
 	case RXRPC_PACKET_TYPE_RESPONSE:
@@ -388,8 +400,9 @@ static void rxrpc_do_process_connection(struct rxrpc_connection *conn)
 	if (test_and_clear_bit(RXRPC_CONN_EV_CHALLENGE, &conn->events))
 		rxrpc_secure_connection(conn);
 
-	/* go through the conn-level event packets, releasing the ref on this
-	 * connection that each one has when we've finished with it */
+	/* Go through the conn-level event packets.  A CHALLENGE also holds a
+	 * ref on this connection, which rxrpc_process_event() drops.
+	 */
 	while ((skb = skb_dequeue(&conn->rx_queue))) {
 		rxrpc_see_skb(skb, rxrpc_skb_see_conn_work);
 		rxrpc_process_event(conn, skb);
@@ -407,6 +420,17 @@ void rxrpc_process_connection(struct work_struct *work)
 	if (__rxrpc_use_local(conn->local, rxrpc_local_use_conn_work)) {
 		rxrpc_do_process_connection(conn);
 		rxrpc_unuse_local(conn->local, rxrpc_local_unuse_conn_work);
+	} else {
+		struct sk_buff *skb;
+
+		/* The local endpoint is going away, so nothing will process
+		 * these packets.  Drop them or a CHALLENGE would pin the conn.
+		 */
+		while ((skb = skb_dequeue(&conn->rx_queue))) {
+			if (rxrpc_skb(skb)->hdr.type == RXRPC_PACKET_TYPE_CHALLENGE)
+				rxrpc_put_challenge_conn(conn, skb);
+			rxrpc_free_skb(skb, rxrpc_skb_put_conn_work);
+		}
 	}
 }
 
-- 
2.53.0

