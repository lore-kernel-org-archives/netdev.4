Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798326886;
	b=vm47dR8bb6RN5B5AkpgDGWLG1/Gdb1zeYHff/MI2MzGn715Fh5oW4PpQUI7Alv0klpCc
	 J7C86zB8k+vtHiXdIOCTKUrUeaqKCmD8CC6B00kewPMzgZ4Y9JRs1P1ST5dOvgzgXvDPa
	 yyo3K4H+A1spRZtNGmhuKKvW58WnjhbqmYC8NpCOLQnFclf29IH5e0KF4O5F1glEv011L
	 nbu3B7Txk4PXAqoh8QJkQykRw6DDrwRyvs6xuciJ5QAWyE5BKQwriXG0jGSf0B6tgSmuv
	 Ne04FsNVTOh3yCWCkwTdcDAtHIhfnFpe7UWRSO0qQjhfxoL8pxWHrKP2zxA/pBjOaxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798326886;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=X90V02EtulvtEyHDuLwybvIM0+R0pjc0e32wHTrnsUg=;
	b=EYi3qBfHucOfIdY/jgDuaDOYqMTM9Zw8StZLrifkDrhwWDEvbDDPn6wZ28YnZxlIgh3D
	 ibAdlbOhiwhtwEjja8uXKnGN/MwSB9Ez3PzSqmqYSAKa7g/O06Q6iEnYW99tis7fYw3k6
	 lUSslMyj9N/0hJIf9qdazuJYYp5tdDq34oqz4HSlcPjBdR/UPZ1y6u2AFe1ekfF5PLiLn
	 fsc+8a9Sba6KqZG447EvTBxgkbTVXbEm1XMfo5XGBNVNM5ejbXEeVOHrkjKSgJauoDSr6
	 860MjKy5R5tUINya15eW4FmmHq2pjhaddUNYqlYM9FEBV5oPaC7qdSX4SY5chQwEUSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ng6UWe0J;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B337C606A6A9
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 23:14:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B337C606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ng6UWe0J
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38a2a394335so5677626eec.1
        for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 15:14:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798326885; x=1798931685; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X90V02EtulvtEyHDuLwybvIM0+R0pjc0e32wHTrnsUg=;
        b=ng6UWe0J42Gf2u944ObuCCfy8ufEEtjWgCxwghmyD/GQvXGULOnhh2US8GyCkl1b8F
         F+CW3NdzZ8zMXqFwc4ULbRvCQgzX2i2MAmDeGVXOsVtI6nv+SqU4q1Z9FrfGiiWT7QLy
         JoPgK95+I8Jy6ftjoYVyoaWTEveehqUEEM8KR0b448RD++1Sb8hg/ZYxVk7Y1qhysMHn
         W2RAOi9S9z4NWiOBSjo2ClyRFD6x6pnEiQ+I24O7MbaSGPn/TlBr38a3Z0FgihwIs5jR
         vgaD6d7aESkFcw2d4Zay8tKsNEUF39OLEgRAY2jf0BQhfPcHL31f1JUCddOYdJueQnAm
         rb3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798326885; x=1798931685;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X90V02EtulvtEyHDuLwybvIM0+R0pjc0e32wHTrnsUg=;
        b=sq+aoJI0HSdPV5e/LD3cnDvHD/kg+7lNOaucfBb+krVK7GB29Gx4oPjkEqK+tK0onk
         qJ1WpDBXeqf+8S/JqavksfiSRiaIwX4vc6MRkCZvhKZRuBMn0vMSKZOoNw5DdZ84nFod
         JUlCvx73nDTr4FfqPT2cMQV8BIk7+RF5SiFVKrA/y62xKC45kSKz7MgZ5zxy3V7aVd5r
         5UuS9QEICGVlKiGtkVn3sKzRiCDwCl8AstSq5ugm2xt7T42K2ucmqmyChM3q1l3rVNDJ
         +1VDtCDWIGZ4oxUCiVPG70wceqXwjauQ8R7eeyrrm4OBd/5m+MqlTiGOBD+iCe+RIJc3
         RbDQ==
X-Forwarded-Encrypted: i=1; AL+hErH8lewRrwZRA6vLOqYkd+AJW2YcnHVo8XBGiDjxTC9mRT+yAEx1N+NbMgfZ1NgdaGAVOybBlHg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjmtbFiS0VscbCENZvx5HhjROvdEVopWZf4ExFDlbzlyMnbNDc
	Sp+D/fJ7wb0voS+SAbcLmvacQkZ5MUqYywAAg+pf2EuAj56lyC4Siss7njqR7dXH
X-Gm-Gg: AZFdTZeoRVZ3vjCYttMa5T5qVz1lk+PEPASZ0OaeeoX51WRq6eHKvNWy5ISpaprAjg9
	DYCrn1xQtSBqmfMDI3TnGlYu8flWImsR+w90oC66Qmxa5QW6RUrx3Zz7OMqXcQVHNHy1O+axtxx
	76v9mFMa5NcYmgHMqEJEcFhMB/VuocfE/o+Bxjjqf5wn/j6SIvNLbXqI0l4rsDKhP/J/1zQlpnw
	c4L8pB8CumyNNs34OwTTeoAWy/4hDdltq6VxDZZgzixTtmQYjvMtOzyVShiiL0MMSlfD925tHyN
	qg6CxHbCweQSjmVoGyXE020Ch1vxTwqUg4tZY7jiblJz1iGzjb6SRBvRiXiUENtLdgTbBg+ZTf+
	y1JF62d3/sS8mHLUlZOdkTP+7d7PxHShgebVNC76p9UzY6MlZVnlTnGKLRiGTHCMQbUX8x0EO7v
	P2o4drwwzeEl/kFV9/+7UJVL7NlVR/v5otNLn/mn41025QrxsxQMi/MH7CX1lsBNZZoL/2jGRwd
	cBY3D/n0V/RRdUvYcAacrx6Fu58vYbv/W7Wy3aKNBHlz9OrzehiL+wnpwFtnlsqPpM47j0rvAjS
	4avgAaFkjDvfh6m0DtKENrt5oiN+3jIfycW81ZQdUn+CNZ1pltNnoxaUdsbbgUV0eksi6rpeTZb
	NY5lbgao1Yxd/exOmA465F4s7b2VmiC31NpLNXPpNDRGF0CWihmGURtjsUWno/I+6mAmtvLU4+Q
	aQQQ==
X-Received: by 2002:a05:7300:80c8:b0:38d:ae9:2fcb with SMTP id 5a478bee46e88-38d0ae936ddmr17367426eec.26.1798326884762;
        Sat, 26 Dec 2026 15:14:44 -0800 (PST)
Received: from server1868-4.tail96fc24.ts.net ([199.188.91.198])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3ca39f9asm10252859eec.19.2026.12.26.15.14.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 15:14:44 -0800 (PST)
From: Austin Schuh <austin.linux@gmail.com>
To: Xin Long <lucien.xin@gmail.com>,
	Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>
Cc: linux-sctp@vger.kernel.org,
	netdev@vger.kernel.org,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Minghui Zhang <zhangminghui01@kylinos.cn>,
	Austin Schuh <austin.linux@gmail.com>
Subject: [PATCH net v3 04/10] sctp: deliver the lobby first when partial delivery ends
Date: Sat, 26 Dec 2026 15:14:31 -0800
Message-ID: <20261226231437.304988-5-austin.linux@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261226231437.304988-1-austin.linux@gmail.com>
References: <20261226231437.304988-1-austin.linux@gmail.com>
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

Messages on a stream with no partial delivery wait in the lobby during
partial delivery, after they've gone through ordering.  Complete messages
wait in the reassembly queue until it ends.

When it ends, sctp_ulpq_clear_pd() drains the reassembly queue before it
empties the lobby.  At that point ulpq->pd_mode is clear and sp->pd_mode
is not, so with fragment interleave on, sctp_ulpq_tail_event() puts the
drained messages directly on the receive queue.  They overtake the lobby:
later SSNs get delivered before earlier ones on the same stream, which
RFC 9260, Section 6.6 forbids.

Move the association's messages out of the lobby first: they all arrived
before what the drain delivers.  sp->pd_mode stays set for the drain as
before, so that it only starts partial delivery again if fragment
interleave allows that, and with it off, the drained messages still go
through the lobby.  And when other associations are still in partial
delivery, have sctp_clear_pd() report the messages it moves out of the
lobby, so that sctp_ulpq_abort_pd() wakes the reader for them.

Found with a stress test program we wrote while working on our userspace
SCTP message bridge application.  It sends large ordered messages over a
link with loss and reordering added by netem to a receiver with
SCTP_PARTIAL_DELIVERY_POINT set.  On an ARM64 board running 6.18.39-rt,
with SCTP unmodified, it reported messages delivered out of order on
ordered streams.  Some of that was the partial delivery start fixed
later in this series, but one stress case only stopped misordering with
this patch; a stock 6.12.121 kernel misorders 4 messages in each pass of
it.

The pd_lobby_first case of sctp_inject.sh, added later in this series,
reproduces this on net/main.  It fails without this patch and passes
with it.

Fixes: ef5d4cf2f9aa ("[SCTP]: Flush fragment queue when exiting partial delivery.")
Cc: stable@vger.kernel.org
Tested-by: Minghui Zhang <zhangminghui01@kylinos.cn>
Signed-off-by: Austin Schuh <austin.linux@gmail.com>
---
 net/sctp/ulpqueue.c | 48 ++++++++++++++++++++++++++++++++-------------
 1 file changed, 34 insertions(+), 14 deletions(-)

diff --git a/net/sctp/ulpqueue.c b/net/sctp/ulpqueue.c
index 04c2c56fcd98..968d73725cce 100644
--- a/net/sctp/ulpqueue.c
+++ b/net/sctp/ulpqueue.c
@@ -118,6 +118,28 @@ int sctp_ulpq_tail_data(struct sctp_ulpq *ulpq, struct sctp_chunk *chunk,
 	return event_eor;
 }
 
+/* Move @asoc's messages from the partial delivery lobby to the receive
+ * queue.  Returns whether there were any.
+ */
+static int sctp_pd_lobby_flush(struct sock *sk,
+			       struct sctp_association *asoc)
+{
+	struct sctp_sock *sp = sctp_sk(sk);
+	struct sctp_ulpevent *event;
+	struct sk_buff *skb, *tmp;
+	int ret = 0;
+
+	sctp_skb_for_each(skb, &sp->pd_lobby, tmp) {
+		event = sctp_skb2event(skb);
+		if (event->asoc == asoc) {
+			__skb_unlink(skb, &sp->pd_lobby);
+			__skb_queue_tail(&sk->sk_receive_queue, skb);
+			ret = 1;
+		}
+	}
+	return ret;
+}
+
 /* Add a new event for propagation to the ULP.  */
 /* Clear the partial delivery mode for this socket.   Note: This
  * assumes that no association is currently in partial delivery mode.
@@ -141,19 +163,8 @@ int sctp_clear_pd(struct sock *sk, struct sctp_association *asoc)
 		 * associations that is exiting PD (all of its notifications
 		 * are posted here).
 		 */
-		if (!skb_queue_empty(&sp->pd_lobby) && asoc) {
-			struct sk_buff *skb, *tmp;
-			struct sctp_ulpevent *event;
-
-			sctp_skb_for_each(skb, &sp->pd_lobby, tmp) {
-				event = sctp_skb2event(skb);
-				if (event->asoc == asoc) {
-					__skb_unlink(skb, &sp->pd_lobby);
-					__skb_queue_tail(&sk->sk_receive_queue,
-							 skb);
-				}
-			}
-		}
+		if (asoc)
+			return sctp_pd_lobby_flush(sk, asoc);
 	}
 
 	return 0;
@@ -171,9 +182,18 @@ static void sctp_ulpq_set_pd(struct sctp_ulpq *ulpq)
 /* Clear the pd_mode and restart any pending messages waiting for delivery. */
 static int sctp_ulpq_clear_pd(struct sctp_ulpq *ulpq)
 {
+	struct sctp_association *asoc = ulpq->asoc;
+	struct sock *sk = asoc->base.sk;
+	int ret;
+
 	ulpq->pd_mode = 0;
+
+	/* The lobby is already ordered and goes ahead of what the drain
+	 * delivers, which with fragment interleave on bypasses it.
+	 */
+	ret = sctp_pd_lobby_flush(sk, asoc);
 	sctp_ulpq_reasm_drain(ulpq);
-	return sctp_clear_pd(ulpq->asoc->base.sk, ulpq->asoc);
+	return sctp_clear_pd(sk, asoc) | ret;
 }
 
 int sctp_ulpq_tail_event(struct sctp_ulpq *ulpq, struct sk_buff_head *skb_list)
-- 
2.47.3

