Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797940811;
	b=XFB6YxY5c8hRTjGankB1jicg1TUufSUwqsSKV3k+fTUG1zZxDoYFNBTN3fSn5oHjhEtI
	 uQ7HikxNL6IZMV8dCDKOZw2+AUaM5Fy1alJcnA3RYVov0lt/Nq9v2PiISrtfSvLj/CLPt
	 KIHm6tbXAA0zVrzDHs+r8z+mr/c6SC9a4FzZIo8jM51aIFhqK710JG9A3cMMLG5s2Ou9M
	 Jxgl7FEhrv0t5pTvv5fACE/AUBvgUeFMjYipYxCKeki7bFbxONjcUQBRp9FjRMLcbu620
	 YWNHF0hfWWp1MGUtm5tHaFYEj83F+TYzMCG+e3vmkBdLd9FkrJOdJM4JexFnSMz/8Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797940811;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ma4Y5zokjtUedh6cnI0r77t7ixpj8814/ZH6t2uNUmU=;
	b=rKRG2v/VIArunCy8cfnxJ+52ex6Sc59EhuYBTdA1uoA6kVwCAFASIdFrkH2deYAmmoT+
	 GpCQEoPBKKZYckCXvJXru6aEJPy9khxhSAGB18D8OzOUl9MB302VxyCx09tOOf62tD5Aw
	 SpQqlFwumV0s//ooCkAE9qfTRfLb0aWoldpHDsY3cWRCLRPsZC9VDYcDi0DDoBy/Dt1co
	 qx9UhGAqTXvZx0F2zRftSrwv19Z1M25D/FJD9UpH9lc+hP6RgSHCzQFgBJAr3IwbqbMkK
	 V/+8Au+cYrM45DbeNJ/ojLCA91RJSAb6Y41U5m7J4vfN3nMp8DnxWr5GGSCk3xeRziA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=we1uPUiQ;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80B4B606A333
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 12:00:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80B4B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=we1uPUiQ
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f715e64388so4908115ad.0
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 04:00:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797940811; x=1798545611; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ma4Y5zokjtUedh6cnI0r77t7ixpj8814/ZH6t2uNUmU=;
        b=we1uPUiQV6KZ4zfWqAywbpMr4Ef/9GJQwDGLM9kw1FvNkMBgscLqhG2ZYQMPWKxmcJ
         t6RZ2esWYE858Oe9HUoWsUO9O/5ZBlo80MAzram8BS7hdCC0LikGgj/Sau++tCMqgQi4
         LMn+H25L5DnnpamRIH83hXoHGqnodBs+CbwGPCebLktdNsWJ5TSHC2GlE4Tz7UJp3TnZ
         1Nx88IKqzUJsroWtSJfM0NGCdVJIQRgolP2+x9+hVzh9m7jf9teay+zlp3RB6eG9kBw9
         fElH49AM4DGG1pMSpAvUxXtLg8xFv7rDVdsAS5FUVZGHvY8wzAzcjmGIdJGVsNTyltiA
         4dIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797940811; x=1798545611;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ma4Y5zokjtUedh6cnI0r77t7ixpj8814/ZH6t2uNUmU=;
        b=q8f6KIe/fifcEO2AXMcegDp3IrfAKGflvm6jcV9nLSFgEOn78Xu6KBQuDE2V1cWkPj
         aXF79K29ooMuyLadGTUEOZNwVzN+EphfDmUURqoc7K32gK/IdVuO1yEBYLL06lAKggEy
         qpKtOs5K82wdt9YuO1Hqk/CFPO3Kzq1OQmwC4XFkcG1EprJGVm0PccNQgW+kgstHl4lD
         4hC78qq/8khVE5Vh0q3KFpH4LV/Cp4Z46KKsshmSNvTw10V78E4Th/aBXeiX4Lmojz9y
         gkI1ElUdZQk3deaq/9X/r4wvbUTalv0Vv5Ukk4xRjUTDGDm2iZkYY8V6BwiXMf2Y+Onx
         E/AA==
X-Gm-Message-State: AB4q+uEj5b2pg7obz+dJyWR4P3ccb3OEulVT//SDyzAo45ZLja5iJGeO
	7i20fSfkkXvOL7KlPoij8JZzx1BbPcejAl4XsNNOLcyWsS8z7nEHQpegkiqDQA==
X-Gm-Gg: AZFdTZcPUeSgmJKK+SSiKpwlPYVEiFd76AaqiuR7+j9y1rv56bQdsE8R8/pOIwcvXQn
	ig+GWa04oe8kItAg7mRH8Q+tIEbMzmtUpbc5o6RdHfYu5+xOvcpiey9Bp43SWomPx1dtfjfa4Ye
	Tv7MQLsG+TUO5Fzuj+rd+Ts3KOnXy2vJgo6MWGmiFmPCYo6jP9ZJMeS3a+92NWq/2oQYBFUIFiR
	+qVx9cI5ezg0scO+GPi9gtsSXmiSmsCJjmyiSiC24pHh7nzYHXUjySoyLHT9LiW3LTrukuch4Re
	I6i9HKfNOBxVYBRrPQTeBsL2YClj7cL4kNNkN2tzjBY3IeypE3xff9rhbryNdapchkMS8SWLWt4
	GxLjZd8G3JnhewYy8Bt3qVp2zhHEBgFqF23oVxAyX/XlGcQjZYqkRP0MZprk9QLzhK8ax4pJKtJ
	poeeu5aAcl8Kn15VpcOWRQ5buCiq5eyPL64ND0BXDTVZI3Z076+53PRKMmeVM4HDsVYYaILU1RY
	SM8yaxHvP38YjEiuJe/rqlq2pdVFnxHYaeYZ5E2x34jkrCj+v/bychDMdtcGpSgCk5ZKBz9FBt0
	rZ2M+Zr5zy2cZYQCd/EaMmQ0LatMDOWrjXzfQcsU8+qmUmC14rgaslp8GO50Gu/+qcOjoZAfe55
	6v0+uh9yPoJ3ZmaKvytHQjAxKNgKlmYs7NEMOZKnVokmocsMV+NrG9uWHUr/QsgCd4tmooh28uJ
	SqnUyRDBFn8SVj48k8JKHY
X-Received: by 2002:a17:903:1a0c:b0:2f7:2041:54b2 with SMTP id d9443c01a7336-2f77228d1e0mr16648345ad.9.1797940810784;
        Tue, 22 Dec 2026 04:00:10 -0800 (PST)
Received: from localhost.itotolink.net ([1.53.115.97])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58d8ad16esm67334215ad.60.2026.12.22.04.00.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:00:10 -0800 (PST)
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
Subject: [PATCH net v2 4/4] rxrpc: Fix release of the ID of a client conn displaced from its bundle
Date: Tue, 22 Dec 2026 18:58:07 +0700
Message-ID: <20261222115807.289718-5-ihopenre@gmail.com>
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

rxrpc_unbundle_conn() releases a client connection's ID when the idle
connection is discarded, but only if the connection still occupies its
slot in the bundle.  If the connection could not be reused (for example
because it was aborted) and rxrpc_add_conn_to_bundle() gave its slot to a
new connection, the ID is only released when the last ref on the old
connection is put.

That ref may be held by a completed call that has not been cleaned up
yet, so when the last socket using the local endpoint is closed,
rxrpc_destroy_local() can find the ID still allocated:

  rxrpc: AF_RXRPC: Leaked client conn ffff8880038c4000 {1}
  kernel BUG at net/rxrpc/conn_client.c:64!
  RIP: rxrpc_purge_client_connections
  Call Trace:
   rxrpc_destroy_local
   rxrpc_io_thread

Fix this by releasing the ID in rxrpc_unbundle_conn() for a displaced
connection too.

The ID is released again when the last ref is put. That was already so
for a connection that is still in its slot. Only remove the ID if it still
belongs to the connection, in case it has been allocated again by then.

The bug was found and this fix was written and tested with the help of an
AI coding assistant (Claude).

Fixes: f06cb2918936 ("rxrpc: Make the set of connection IDs per local endpoint")
Cc: stable@vger.kernel.org
Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>
---
 net/rxrpc/conn_client.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/net/rxrpc/conn_client.c b/net/rxrpc/conn_client.c
index 48519f0de185..a9d2379d5a52 100644
--- a/net/rxrpc/conn_client.c
+++ b/net/rxrpc/conn_client.c
@@ -40,12 +40,18 @@ static void rxrpc_activate_bundle(struct rxrpc_bundle *bundle)
 }
 
 /*
- * Release a connection ID for a client connection.
+ * Release a connection ID for a client connection.  This may be called more
+ * than once for a conn, so don't remove an ID that has since been reused.
  */
 static void rxrpc_put_client_connection_id(struct rxrpc_local *local,
 					   struct rxrpc_connection *conn)
 {
-	idr_remove(&local->conn_ids, conn->proto.cid >> RXRPC_CIDSHIFT);
+	unsigned int id = conn->proto.cid >> RXRPC_CIDSHIFT;
+
+	rcu_read_lock();
+	if (idr_find(&local->conn_ids, id) == conn)
+		idr_remove(&local->conn_ids, id);
+	rcu_read_unlock();
 }
 
 /*
@@ -692,6 +698,13 @@ static void rxrpc_unbundle_conn(struct rxrpc_connection *conn)
 		rxrpc_put_client_connection_id(bundle->local, conn);
 		rxrpc_deactivate_bundle(bundle);
 		rxrpc_put_connection(conn, rxrpc_conn_put_unbundle);
+	} else {
+		/* The conn was displaced from the bundle by
+		 * rxrpc_add_conn_to_bundle(), but still has its ID.  Release
+		 * that now rather than when the last ref is put as a dead call
+		 * may hold a ref beyond the destruction of the local endpoint.
+		 */
+		rxrpc_put_client_connection_id(bundle->local, conn);
 	}
 }
 
-- 
2.53.0

