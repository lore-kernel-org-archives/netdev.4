Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797470327;
	b=dYedlA1UdmOIIblUtkezTauvFKOEsjYRHK+AvJPv/q1mxLU5xxLOHWJFhbTagCIYbLym
	 RBuGAFoD+xEtEtD/oj8RcS1H1aFsukMkR4gwr/v+zDXkOAkvEjpYJ7syMxTSbT/Ue+nR8
	 SjFKYqrMLUFTyrDo0VVjDWkn9N1QCF6IgCT4k8qG6LBtrRnGv0FGm10HbiYxyqtqzuqiR
	 9wJn9TBr5fe6o9oJz+/Ggw46H6WmrmkX6zyVxVyILxOrndpY1r01uQGzoFTr6TbRPGCPS
	 bDDoPEaeeNaFSOmQRXADHY9JF3EHDF4ZaR5qr09iKrRDtXJZG30AWbyMXs5ML3Yp2fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797470327;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=ekOwV3A/pwLL6tQWqfc9dj6L0T0GQEbkX134mPNqQdo=;
	b=peKtbZiV+yKADB2cWI5zfyfjXx95WDnwjGreB8iD+YCPA9HDexaBN1W3ijFHUXekTNhk
	 VY4EB2ipL9/Kj02dFsXZ4Mgrh9UEG1g1oKhG4N2HCL2KBC4Y7uzzMIvWwZWNCKnHXVaUc
	 4jUOT//2kmS8YXqo9Qc4YCsM9upXKnsJJkY2AbuLUrCEobgmev3vurPrgOjPfwYtoWnNu
	 iYnACBrFIyAwvqQOiHyjyKjaWJ5GQW+ccSVhPkuqpOVDjFIwDcFHqMaoeNOQyaSuvyJ+5
	 vzbqEVR7FRGCcYBidg3lKd4Ajb2yr5qvepqG91rcNvnv4Dqo+5Vsh9r7FIgNHjmbfWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=FgUIlK4E;
	arc=none smtp.remote-ip=209.85.210.225
Received: from mail-pf1-f225.google.com (mail-pf1-f225.google.com [209.85.210.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC1B5606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 01:18:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC1B5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=FgUIlK4E
Received: by mail-pf1-f225.google.com with SMTP id d2e1a72fcca58-8b2382bf051so93800b3a.3
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 17:18:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797470326; x=1798075126;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ekOwV3A/pwLL6tQWqfc9dj6L0T0GQEbkX134mPNqQdo=;
        b=ANHbz9lH6qHJGtLErwWJl+rPQGapPB9VM35q/vXVK9c2fBBFU8RLJU87OD5+QvjUyy
         amoxBs5FTcLiAx3Tg/WDsuW4eKl/cuDfOOdkX3LdQBEBuzp4CJKk8Qb6576twYDSmUJI
         SnMFPDY4IeBYJKXeLV1FVdWhcgn1KeQUVYincMTMO3kKNtGbsfWUv1SAv6vIsA4S2i40
         fNlihWifjzKRcaAkKwwKT2NtWO3kUzVy4pk97FkTrtCI76OkMHJL8+rhEKp72YVGySsX
         6/O+IhMPd2ZNUgwL/XuYo2Rke6vT0GthjcIuvg6sA8L/NF95IbPSj5HutrIOy10qfIHH
         0Oqg==
X-Forwarded-Encrypted: i=1; AL+hErHgngpSXrtxRez+OhM58OzkfzscT8ANlAcqzPK8+acydh/0QQk01DyG8bcOWuh0LPz2o8swLuM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGv7x6b3ij9nnSDaFOvuu1cTRNS+Vf4yo9mW7i2ZxdGv1/A8V64
	46NSEEXLNyaYbA5+Nw0QiqWrrxzYQjbOx0atW1PfTJsq8gP+XhA90iNul9Rmc8YfTLsmJpS7Aju
	ad6jcw87hPbhtH2HYKbkivL0bR1PIxpCSmG6nKkZ1hN2lxnmGBBnFm6pLjARUKzRQwPIfMpZ2H8
	x761sPMSnGnpYZX8InfwDVvz4SgbTxDZQsevr4oBe/3GuxmF9LQvbbRyQBHJgW3YWcAQRN1GMoK
	8IopcDigsn5m/43
X-Gm-Gg: AZFdTZe+ane+OLM1QpUx9WRpDGTna3moTfcbaNPsI5r48cHcEAmMV9kkBjMBVI4VS+8
	qV0sw0NVIWxL+rkm8F/XNFRWa5QfKkvQ+Fs7hoStoim/Z4mESxG3GgQMs/5eeOa2HC7g29/h7Vi
	AA+jk2lDU27I7N7AI50oxuPuYJM6VEKUfXM6lao8wOFBbiuQATKG2exvR8MT/BsTvKsznhB+iOd
	FZ2N58j/+o3lRCDtStHUdPo3Rq8kbwIv7WnWMafofvlGILbFPmvaswt0UMFTeO3fwvfQ8eSVMMU
	6bt8CIYjRexFZ+kMurPpECXfaMG0lVUeH2+GVylArvU/b8ULzj+7y/bkxvnwhAg4RSTrNUgvA7e
	mDFbi8fyZUt+LHIhHCCIluGsJyZYe6bMYIRHLQQKfTVqO6SkLbPzn6SOdgRBaaNLQEqvBgiByym
	7I9PYlzsfzEUahXMsIZhPBg5kBJwHbqBoEPqIqR7oS5tpQ0xdP
X-Received: by 2002:a17:90b:55cb:b0:3b8:b65e:264b with SMTP id 98e67ed59e1d1-3b9702defd4mr58597a91.55.1797470325927;
        Wed, 16 Dec 2026 17:18:45 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b934ba364bsm2813502a91.6.2026.12.16.17.18.45
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 16 Dec 2026 17:18:45 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f33438950so59768285a.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 17:18:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797470324; x=1798075124; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ekOwV3A/pwLL6tQWqfc9dj6L0T0GQEbkX134mPNqQdo=;
        b=FgUIlK4E7xcz4w36ntcdbHs/ZTG2HYm1Bd8uNNa1PIvq5gwXz0MovT3ikYmMSWOG9S
         Y5mAWXEeM7Gr7H47jdTPN34RskQpihupLTt2TTMUFCQU/CYe98N00AkOb5ClJJ7yopKC
         pYIDhnjDpMjl4eF48Fr66NlY+1ICNrhNAoo2Y=
X-Forwarded-Encrypted: i=1; AL+hErFAa8HUdxgp9/MFxDx+eDOtG+ycE4MfN4K1KUH9jBivk8ZHSjnCBqCUgxYu1g96NoHlOfbWEdA=@vger.kernel.org
X-Received: by 2002:a05:620a:aa16:b0:94c:9233:ed4e with SMTP id af79cd13be357-94f12c9c970mr20076485a.77.1797470324141;
        Wed, 16 Dec 2026 17:18:44 -0800 (PST)
X-Received: by 2002:a05:620a:aa16:b0:94c:9233:ed4e with SMTP id af79cd13be357-94f12c9c970mr20071285a.77.1797470323527;
        Wed, 16 Dec 2026 17:18:43 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94dfe81f958sm193215885a.15.2026.12.16.17.18.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 17:18:42 -0800 (PST)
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
Subject: [PATCH stable 6.18 1/2] tcp: move reqsk_fastopen_remove to net/ipv4/tcp_fastopen.c
Date: Wed, 16 Dec 2026 17:18:34 -0800
Message-ID: <20261217011835.3171692-2-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217011835.3171692-1-florian.fainelli@broadcom.com>
References: <20261217011835.3171692-1-florian.fainelli@broadcom.com>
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
index 07a0b35ea3a5..1cd32a33b1da 100644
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

