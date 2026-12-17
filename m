Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797470310;
	b=VhpD9aOlFL6/FoMg16WdcwVlcst3jthYKCGzjl7+uEn9Y69neA9VR9PNroPeWh3XgQSU
	 XxjS0olL2QCxFDGofZEXJkozLV1R0EQErT+0OfSl212G8nVFNdY0GXIZMT70mfIhAoWzw
	 AAmDuD4pmF3lAw/PC0HYt/KsVtfLMSg3oMizc60NNveBuLKHzL/G8SBpU1yyCtLZt2xma
	 bWv7rLswRNW3/IPp+u34GkxgZhEB1p/W2cLrsaUFoMrVg3YQKQh9ZKqfsJB8LzJ20XG5x
	 xmH5S4VrJCpdh6o4DmGLUhLHd2cbcTgdJgEmnKQjmmRWmfOwnaPefILC9/rZpqyQrCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797470310;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=NgQYRD1d1uRF4aPFKqKIMRuFG69ykW/AK0FXaIvxxQ0=;
	b=qXrpqcB+C0BZ16Tx+7UtN6YNRULH8cQmMhMJTpPaxqfQ5NXPZTu/jTY8PAZiHGLKsvOx
	 kgrnymStu56kkCwKmIdKDWjSU56BlsNlBkuLMRDcqv3F1ebLxWgcvOjSlv0quLr8LAN+h
	 fBgWzEdQLaDzB32egTrSzA6I3jiLX/fepNiNRsuMgMw/B9AJ5rIiMZ+X4okIPKxKssl9C
	 10IrF38TCqCi5J3jjvOo/fEcDcrlxR0RNMTnfQ6rafYMDdoo7z8S/mmkpVpkeIV33cOnt
	 sJr8VetBU/OS2s01yzX1qL/VIOquXtlMVZf5UX2l9qZpcWC4r1Xg9CX6kWCsqKmgnXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=dl5t9aUW;
	arc=none smtp.remote-ip=209.85.219.99
Received: from mail-qv1-f99.google.com (mail-qv1-f99.google.com [209.85.219.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AF4F606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 01:18:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AF4F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=dl5t9aUW
Received: by mail-qv1-f99.google.com with SMTP id 6a1803df08f44-9245325b810so1034716d6.2
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 17:18:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797470308; x=1798075108;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NgQYRD1d1uRF4aPFKqKIMRuFG69ykW/AK0FXaIvxxQ0=;
        b=OMZ4enmcnuA3cdgOdxYu+yRjVJBaR9wtcT+vbFFQiEe9SBVv9f6iJtBPT7bnq1Ntti
         dFyV1PpCLhEN+fCvvehCbKpLifjBTLEEbmY6KdW45DWUfI///NDzqftu7UmvIISFSgdR
         +D6QQ+JIF0u7zwZeJEy9Q1Fzec6Bedh6ZGUL/GmtTXRkKselkYKOmzDsWNy+dhlYjSIp
         bE7Qg+c8vxXGRgCjPyQXkdIaEaKuyjSgMGxtu4BXl1XDogWrtGe6TX2PfU9RyyGhuTyN
         F8+O6ykjqT9No0dqXU0yhuxo9CReTK/pqYufy/2MzJRDPJpurNTJGxZTuPMW5pcudiRC
         EIjw==
X-Forwarded-Encrypted: i=1; AL+hErH98ZYfGwt9O+5iKJdyhkj+QKx0/2BZMG3WnH8A8fPrHU9ZAZ6tND78hntULlSOTvvbBTy1MUY=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4czDxvG5EMsaxrmb2lNENsDcUWHzqPSffequj5wDGd5MGitj5
	EIswo0KUo240LS1zAh+SLDshGSxbwAds8EnH1LjDNZeyoSpCXBlEK34xVFweBqOiygzbL3bYEFc
	vO8x7Mkn6SUsKDoUyGEpS7nVX+E2bcCkd0dIQafc6Al9SqfxAYrdFGvX4lgCK6H72hCNL6Xyf+j
	yeV4w9MyHW0Nzdbhd9y84GiQ/29clCftFIbJMUNpCgdvJNec36Pjuqp8lmzqvN8fsXLIO8ix7gu
	ym0b1x+Fkyprn+E
X-Gm-Gg: AZFdTZdj1Cq+L3LmWL2vsSLd8Y2zsYEKdGOPDAcKxCM0Se55yv6uv+1uEzAHrzf97VZ
	U/nyKA6iNWyLbQwYRC15quFAbZ5iO0LXqy+0vsFrxzSprZhbH496A8miqngA0ZpsEv/EB8UvoHD
	e9638HHi6PWT7dQdsbqT0Wg3fycTm7mp3zB0kjQq0j+AgOp77OnaezwTYOlWvLr1NXnI2/PKIr5
	F7Qk/2fldjBC3RI/FRjGC5FYUjJ2dg5LShI87BAd1BF1D3DDp7YJ8xoCT4fYffbprGESAcPiOzM
	isA8SFykogdVQkta27fqhgxHHvxtzAyAodjCqCLa6GlYs6w+5Y70vXfzAOus+IpNEHfq+oJWxyO
	0ZD8TTVvm6g5OI5D7n6XaTilX4TF+P2O5Kh/1dDS+HOgew5rHGfDYKfe0s+787fE1OeCjJF7Y4t
	I4KE82y3IaBIf6urrErhmjXqMJ1x2xmQ+z4Ie6noPv6VtT7qQT
X-Received: by 2002:a05:6214:451d:b0:921:7e67:bab8 with SMTP id 6a1803df08f44-924535ec2demr5069136d6.37.1797470308068;
        Wed, 16 Dec 2026 17:18:28 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id 6a1803df08f44-9243584bb32sm538156d6.53.2026.12.16.17.18.26
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 16 Dec 2026 17:18:28 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-5363b06bcb2so4516731cf.2
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 17:18:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797470306; x=1798075106; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NgQYRD1d1uRF4aPFKqKIMRuFG69ykW/AK0FXaIvxxQ0=;
        b=dl5t9aUWFBEhPXcxQyT5g6/oDowbltCx9iwU0qCgHgFU95ur7xaYS+dPJpVRmots8M
         aXWwlWsWnZXtO+PF2GIGoq7e8CWDqI8UcrV794ft7bSigag8iSfylAaQ8Ha8/YLaveAj
         CD2Hrry5sEtDTcaRfeO4bu1vBO0sXEBEhfN2U=
X-Forwarded-Encrypted: i=1; AL+hErGdvIReg3wBqpamKYvh3PT/05s3zMnB+iybVA1MfWQMdSWZjPcqYZ6tafQZBbT+olfQPFnLkVY=@vger.kernel.org
X-Received: by 2002:ac8:5a0d:0:b0:560:3093:d7b with SMTP id d75a77b69052e-560508f902emr1432831cf.42.1797470306217;
        Wed, 16 Dec 2026 17:18:26 -0800 (PST)
X-Received: by 2002:ac8:5a0d:0:b0:560:3093:d7b with SMTP id d75a77b69052e-560508f902emr1432371cf.42.1797470305566;
        Wed, 16 Dec 2026 17:18:25 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603dfd8a8dsm33078501cf.2.2026.12.16.17.18.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 17:18:24 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: stable@vger.kernel.org
Cc: Eric Dumazet <edumazet@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	"David S. Miller" <davem@davemloft.net>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	David Ahern <dsahern@kernel.org>,
	linux-kernel@vger.kernel.org (open list),
	netdev@vger.kernel.org (open list:NETWORKING [GENERAL])
Subject: [PATCH stable 6.12 2/3] tcp: move reqsk_fastopen_remove to net/ipv4/tcp_fastopen.c
Date: Wed, 16 Dec 2026 17:18:16 -0800
Message-ID: <20261217011817.3157695-3-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217011817.3157695-1-florian.fainelli@broadcom.com>
References: <20261217011817.3157695-1-florian.fainelli@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

From: Eric Dumazet <edumazet@google.com>

commit a90765c6f60317fe28a4cd2cdc7b13f97ed6e12f upstream.

This function belongs to TCP stack, not to net/core/request_sock.c

We get rid of the now empty request_sock.c n the following patch.

Signed-off-by: Eric Dumazet <edumazet@google.com>
Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>
Link: https://patch.msgid.link/20260204055147.1682705-3-edumazet@google.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
 net/core/request_sock.c | 85 ----------------------------------------
 net/ipv4/tcp_fastopen.c | 86 +++++++++++++++++++++++++++++++++++++++++
 2 files changed, 86 insertions(+), 85 deletions(-)

diff --git a/net/core/request_sock.c b/net/core/request_sock.c
index 31389f875b19..e6c451e549ce 100644
--- a/net/core/request_sock.c
+++ b/net/core/request_sock.c
@@ -16,88 +16,3 @@
 
 #include <net/request_sock.h>
 
-/*
- * This function is called to set a Fast Open socket's "fastopen_rsk" field
- * to NULL when a TFO socket no longer needs to access the request_sock.
- * This happens only after 3WHS has been either completed or aborted (e.g.,
- * RST is received).
- *
- * Before TFO, a child socket is created only after 3WHS is completed,
- * hence it never needs to access the request_sock. things get a lot more
- * complex with TFO. A child socket, accepted or not, has to access its
- * request_sock for 3WHS processing, e.g., to retransmit SYN-ACK pkts,
- * until 3WHS is either completed or aborted. Afterwards the req will stay
- * until either the child socket is accepted, or in the rare case when the
- * listener is closed before the child is accepted.
- *
- * In short, a request socket is only freed after BOTH 3WHS has completed
- * (or aborted) and the child socket has been accepted (or listener closed).
- * When a child socket is accepted, its corresponding req->sk is set to
- * NULL since it's no longer needed. More importantly, "req->sk == NULL"
- * will be used by the code below to determine if a child socket has been
- * accepted or not, and the check is protected by the fastopenq->lock
- * described below.
- *
- * Note that fastopen_rsk is only accessed from the child socket's context
- * with its socket lock held. But a request_sock (req) can be accessed by
- * both its child socket through fastopen_rsk, and a listener socket through
- * icsk_accept_queue.rskq_accept_head. To protect the access a simple spin
- * lock per listener "icsk->icsk_accept_queue.fastopenq->lock" is created.
- * only in the rare case when both the listener and the child locks are held,
- * e.g., in inet_csk_listen_stop() do we not need to acquire the lock.
- * The lock also protects other fields such as fastopenq->qlen, which is
- * decremented by this function when fastopen_rsk is no longer needed.
- *
- * Note that another solution was to simply use the existing socket lock
- * from the listener. But first socket lock is difficult to use. It is not
- * a simple spin lock - one must consider sock_owned_by_user() and arrange
- * to use sk_add_backlog() stuff. But what really makes it infeasible is the
- * locking hierarchy violation. E.g., inet_csk_listen_stop() may try to
- * acquire a child's lock while holding listener's socket lock.
- *
- * This function also sets "treq->tfo_listener" to false.
- * treq->tfo_listener is used by the listener so it is protected by the
- * fastopenq->lock in this function.
- */
-void reqsk_fastopen_remove(struct sock *sk, struct request_sock *req,
-			   bool reset)
-{
-	struct sock *lsk = req->rsk_listener;
-	struct fastopen_queue *fastopenq;
-
-	fastopenq = &inet_csk(lsk)->icsk_accept_queue.fastopenq;
-
-	RCU_INIT_POINTER(tcp_sk(sk)->fastopen_rsk, NULL);
-	spin_lock_bh(&fastopenq->lock);
-	fastopenq->qlen--;
-	tcp_rsk(req)->tfo_listener = false;
-	if (req->sk)	/* the child socket hasn't been accepted yet */
-		goto out;
-
-	if (!reset || lsk->sk_state != TCP_LISTEN) {
-		/* If the listener has been closed don't bother with the
-		 * special RST handling below.
-		 */
-		spin_unlock_bh(&fastopenq->lock);
-		reqsk_put(req);
-		return;
-	}
-	/* Wait for 60secs before removing a req that has triggered RST.
-	 * This is a simple defense against TFO spoofing attack - by
-	 * counting the req against fastopen.max_qlen, and disabling
-	 * TFO when the qlen exceeds max_qlen.
-	 *
-	 * For more details see CoNext'11 "TCP Fast Open" paper.
-	 */
-	req->rsk_timer.expires = jiffies + 60*HZ;
-	if (fastopenq->rskq_rst_head == NULL)
-		fastopenq->rskq_rst_head = req;
-	else
-		fastopenq->rskq_rst_tail->dl_next = req;
-
-	req->dl_next = NULL;
-	fastopenq->rskq_rst_tail = req;
-	fastopenq->qlen++;
-out:
-	spin_unlock_bh(&fastopenq->lock);
-}
diff --git a/net/ipv4/tcp_fastopen.c b/net/ipv4/tcp_fastopen.c
index e16b1828c8a5..78be122c72cf 100644
--- a/net/ipv4/tcp_fastopen.c
+++ b/net/ipv4/tcp_fastopen.c
@@ -5,6 +5,92 @@
 #include <net/tcp.h>
 #include <net/busy_poll.h>
 
+/*
+ * This function is called to set a Fast Open socket's "fastopen_rsk" field
+ * to NULL when a TFO socket no longer needs to access the request_sock.
+ * This happens only after 3WHS has been either completed or aborted (e.g.,
+ * RST is received).
+ *
+ * Before TFO, a child socket is created only after 3WHS is completed,
+ * hence it never needs to access the request_sock. things get a lot more
+ * complex with TFO. A child socket, accepted or not, has to access its
+ * request_sock for 3WHS processing, e.g., to retransmit SYN-ACK pkts,
+ * until 3WHS is either completed or aborted. Afterwards the req will stay
+ * until either the child socket is accepted, or in the rare case when the
+ * listener is closed before the child is accepted.
+ *
+ * In short, a request socket is only freed after BOTH 3WHS has completed
+ * (or aborted) and the child socket has been accepted (or listener closed).
+ * When a child socket is accepted, its corresponding req->sk is set to
+ * NULL since it's no longer needed. More importantly, "req->sk == NULL"
+ * will be used by the code below to determine if a child socket has been
+ * accepted or not, and the check is protected by the fastopenq->lock
+ * described below.
+ *
+ * Note that fastopen_rsk is only accessed from the child socket's context
+ * with its socket lock held. But a request_sock (req) can be accessed by
+ * both its child socket through fastopen_rsk, and a listener socket through
+ * icsk_accept_queue.rskq_accept_head. To protect the access a simple spin
+ * lock per listener "icsk->icsk_accept_queue.fastopenq->lock" is created.
+ * only in the rare case when both the listener and the child locks are held,
+ * e.g., in inet_csk_listen_stop() do we not need to acquire the lock.
+ * The lock also protects other fields such as fastopenq->qlen, which is
+ * decremented by this function when fastopen_rsk is no longer needed.
+ *
+ * Note that another solution was to simply use the existing socket lock
+ * from the listener. But first socket lock is difficult to use. It is not
+ * a simple spin lock - one must consider sock_owned_by_user() and arrange
+ * to use sk_add_backlog() stuff. But what really makes it infeasible is the
+ * locking hierarchy violation. E.g., inet_csk_listen_stop() may try to
+ * acquire a child's lock while holding listener's socket lock.
+ *
+ * This function also sets "treq->tfo_listener" to false.
+ * treq->tfo_listener is used by the listener so it is protected by the
+ * fastopenq->lock in this function.
+ */
+void reqsk_fastopen_remove(struct sock *sk, struct request_sock *req,
+			   bool reset)
+{
+	struct sock *lsk = req->rsk_listener;
+	struct fastopen_queue *fastopenq;
+
+	fastopenq = &inet_csk(lsk)->icsk_accept_queue.fastopenq;
+
+	RCU_INIT_POINTER(tcp_sk(sk)->fastopen_rsk, NULL);
+	spin_lock_bh(&fastopenq->lock);
+	fastopenq->qlen--;
+	tcp_rsk(req)->tfo_listener = false;
+	if (req->sk)	/* the child socket hasn't been accepted yet */
+		goto out;
+
+	if (!reset || lsk->sk_state != TCP_LISTEN) {
+		/* If the listener has been closed don't bother with the
+		 * special RST handling below.
+		 */
+		spin_unlock_bh(&fastopenq->lock);
+		reqsk_put(req);
+		return;
+	}
+	/* Wait for 60secs before removing a req that has triggered RST.
+	 * This is a simple defense against TFO spoofing attack - by
+	 * counting the req against fastopen.max_qlen, and disabling
+	 * TFO when the qlen exceeds max_qlen.
+	 *
+	 * For more details see CoNext'11 "TCP Fast Open" paper.
+	 */
+	req->rsk_timer.expires = jiffies + 60*HZ;
+	if (fastopenq->rskq_rst_head == NULL)
+		fastopenq->rskq_rst_head = req;
+	else
+		fastopenq->rskq_rst_tail->dl_next = req;
+
+	req->dl_next = NULL;
+	fastopenq->rskq_rst_tail = req;
+	fastopenq->qlen++;
+out:
+	spin_unlock_bh(&fastopenq->lock);
+}
+
 void tcp_fastopen_init_key_once(struct net *net)
 {
 	u8 key[TCP_FASTOPEN_KEY_LENGTH];
-- 
2.56.1

