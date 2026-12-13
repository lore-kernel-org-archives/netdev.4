Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797196303;
	b=RH0cuZPsM9ZjdGdXVk1QTEIl5fRw2cMuljNr4dYXx+9h1C1TbZ9H0pgLwhOSTEfVJAKx
	 Jfh28LwNVyJAs9liVI0/YS3XdcZmZs9fYuH4ew3XVAtFIqUDu8ZaCGw39RuzhPJu6Oj8O
	 AWDf13DNqtNAC2O0HFU6bIB88uq5NvOexx4jMptsnZTf0X898CddCwv10nqNceDALoaeZ
	 VDsrDpve07QGSoISMTkBXP15jTSqT9FHWe9s4Y6caAunmNltrBrpsKFtA8hVxCc64ZMP/
	 zMspoV6TUvJR2TMXia8Sm92LTuN/Cif6BjQ6idJqsRn5jbdz2mVPUxcal6WBlRRv0Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797196303;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rjcKg9+R15mKCEMNni7hHGEtMNyMABjeHkZVjDh3QAI=;
	b=FaGZZzHpD9DT0xRfavvhidYWZVZErdJUCPoXvsfQwGEuS03kUIFRZ+74kbOB+WkTQFEM
	 YZwzoE/b3ky5sAOtQ2frJIL8VEMdGUwutB9R33hcGioqrvnpbYboULhf4fQrsHXlf6ZU7
	 ZHunYuEE4WnpEW0jf8JFd+s04S1YAErLHKyySYe7M9zT8tsYIyURogccbFoRK47s6K/yn
	 cMdSYhDnw7rI1Z/DYOvXLTWy0zVIuvMMIOjKfaGQxjx4BLdgnhqbZMZ9WXRpbeXDwqAtI
	 MfgmNgATeWUy0cpWGYkiE0rRQRsXZN3RdwZoC3qMfo2HtlKfT8xngV+Tfs5Hh2w9LjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PyaGRmPw;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4A70606A685
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 21:11:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4A70606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PyaGRmPw
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-3874cf7625cso2905696eec.0
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 13:11:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797196302; x=1797801102; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rjcKg9+R15mKCEMNni7hHGEtMNyMABjeHkZVjDh3QAI=;
        b=PyaGRmPwfFp/5GAsDNtwoxyfvsd7E/zGQT1/a7QEXQT++rTOiPxIU4XtBMFicSewoj
         fddP6+wBwfuoOf5WwQ/7nFH7NM8J5TzFOf82eRxs8fdLDqeWvYrh0FwldW6nYbj+4bJC
         afO4oAmO5fssIfeuTRjJ/OXtJ/30xI0S3wlRMP1rufch+xdzw3mab7DQNXPlsW99Ep0j
         oj7cYgeEeH9NV49tcFVB8ygDtrzZOBk0dl+bMjIMZ5LND1/TZcQh9tgnahelzU2imh+0
         iROameOp+vBgh/1BtSIyubTJbLFS7jGigsNvknJGxAzJi/keDap8ooDO03aSzG/BCFUd
         M4Dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797196302; x=1797801102;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rjcKg9+R15mKCEMNni7hHGEtMNyMABjeHkZVjDh3QAI=;
        b=D3fEKyWXctiN+D9LSWTSti/b/t5+zsLhG+DvvjYFfaYeAClyP950jBlL+s7dehhI2c
         oqHPtcPZ742PvrUuxcrjKgiVzZ13QmqeqWV+5CJhkQfUo9bQC/+1qecjVD8oDRTTU6ra
         wXVElnzalNRMbgLGUThk7ltDCphq/UufdZesH04mG669l0pvKoRb0BAqYhtBbou92b8+
         C8VLXfalEYRf5RKxWAIW8Mv6Ss0bRklu1nkKz8TzPaq3whqpD8IfbL+2Ld4ARN4iXNXi
         uFTEFRJz0QGV7aZyqG6nmJwJDX8FKy7Ot5DlUNYVHvR7+mZXWNtXn0hf6xvGERfEfR+8
         dS7A==
X-Forwarded-Encrypted: i=1; AL+hErEPAcaKaYv3rFSduon6eEkuvKSR+BUwvoglNnn/M2khqsny2cM0blGuU6oBKJ2StYaA+/k49zg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGo5Mbbl8THqblnJ/Udm4BH9c2GhfnRrtRvz/Pf2vCDEac2NSDj
	bMuXWK+DggK9NoG3CO2cE80qiyx9ps6fCFLrEtQMX9MKiJillMt1VN4q
X-Gm-Gg: AZFdTZfDWOBw53nY2V5KQpHJ9dNIOc20bb9nqpDXe2QCOnyIIWHavZif0bfqmQQuLE2
	hXft3kD+ZzSK/H5M1I8oi9gRdLwfD9BM41A3btFtPY9X+KTJSmWwp1PE6HX4asEOAGE3NwAivGV
	EUjU6g//ZWL02BSTsP9M9yb9FEy4iW+QnQrKd4klOfchDV9a6nRSpqZ+0a9HoLTsaiJgsR3VmpA
	qlvy+QCd4wjAB2adp8GIQrEcQP3b8rNmBYUquVLmETIXl3uwogkepIdzgMUycGnxguET22rrwa+
	b7k6/UXeHmWEIksvzi8vHjD1AJSrISmKKi8OI25RRyJNsClhrz7xJBohlrP7FuQflZ2mfplbWCM
	qN9ssGiW/Z9sDgwyKUgsn5PLCbtX02GDlXNf2QYu/644gXkCtejISyCPyXAc3cvkVwpmQJWchdY
	aQWtsRE7oB2k116LWv4n5H/S2o9I29/V3736eRADRPY1DmVTZYe+OXaKq5gpIVKD/AoA8HkOS2X
	daVc0dweIpjVIgXZ4m6J9NSfBXRq66GwWK7QDGd5+cX3TtMwA0VuILm8LQkLjxVPAqQot74WNeQ
	weIUV4N/Vufn9rqznkHtQBWHoB7NdLHmzd3Wa0XrNiZAi66v/tB6f7628pR970w65mYd3yK7rk4
	GRGo8qPnTCemo/6IPKZ9D4voJZCI0Sa1k4goxjKOtRUtCYxu/eWJ794Gh
X-Received: by 2002:a05:7300:7fa0:b0:387:4c40:b7a0 with SMTP id 5a478bee46e88-389fc942deamr5549071eec.14.1797196301861;
        Sun, 13 Dec 2026 13:11:41 -0800 (PST)
Received: from server1868-4.tail96fc24.ts.net ([199.188.91.198])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7288d2bsm23146750eec.3.2026.12.13.13.11.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 13:11:41 -0800 (PST)
From: Austin Schuh <austin.linux@gmail.com>
To: Xin Long <lucien.xin@gmail.com>,
	Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	linux-sctp@vger.kernel.org,
	netdev@vger.kernel.org
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Austin Schuh <austin.linux@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net 6/9] sctp: only start partial delivery when the message can finish
Date: Sun, 13 Dec 2026 13:11:18 -0800
Message-ID: <20261213211121.1036527-7-austin.linux@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261213211121.1036527-1-austin.linux@gmail.com>
References: <20261213211121.1036527-1-austin.linux@gmail.com>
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

With SCTP_PARTIAL_DELIVERY_POINT set, the reassembly code starts partial
delivery of the message at the head of the reassembly queue as soon as
enough of it is contiguous, whatever is missing before it.  Two things go
wrong when there is a gap below it.

Partial chunks skip sctp_ulpq_order(), so an ordered message is handed
over ahead of a lower SSN on its stream, which RFC 9260, Section 6.6
forbids.  The message with the lower SSN then waits behind it in the
lobby or the lineup.

Partial delivery also might not finish.  It only continues when a
fragment arrives at or below the cumulative TSN.  A message without
fragments that fills the gap doesn't look at the reassembly queue, so the
fragments already there wait for an unrelated fragment to arrive.  If the
gap was a fragmented message it can't complete during partial delivery,
and partial delivery can't get past it at the head of the queue, so that
stream stops.

Start partial delivery only if the first TSN is at or below the
cumulative TSN, as sctp_ulpq_partial_delivery() already requires, and an
ordered message is the next on its stream.  The next fragment starts it
once that's true.  If no more can be accepted, because the window is
full, the existing call to sctp_ulpq_partial_delivery() on the receive
path starts it instead.

I-DATA isn't affected: it only starts partial delivery for the next MID.

Found with a stress test program we wrote while working on our userspace
SCTP message bridge application.  It sends large ordered messages over a
link with loss and reordering added by netem to a receiver with
SCTP_PARTIAL_DELIVERY_POINT set.  On an ARM64 board running 6.18.39-rt,
with SCTP unmodified, it reported messages delivered out of order on
ordered streams.  Every misorder it captured was a short single-chunk
message delivered after a later message on the same stream, one to nine
SSNs ahead, which is what this partial delivery start does.

The pd_* cases of sctp_inject.sh, added later in this series, reproduce
this on net/main.  Without this patch, messages are delivered ahead of
their SSN, or a stream stalls.  With it, all seven cases pass.

Fixes: d49d91d79a8d ("[SCTP]: Implement SCTP_PARTIAL_DELIVERY_POINT option.")
Cc: stable@vger.kernel.org
Signed-off-by: Austin Schuh <austin.linux@gmail.com>
---
 net/sctp/ulpqueue.c | 30 +++++++++++++++++++++---------
 1 file changed, 21 insertions(+), 9 deletions(-)

diff --git a/net/sctp/ulpqueue.c b/net/sctp/ulpqueue.c
index 5301944a8767..5cd6e40fdcee 100644
--- a/net/sctp/ulpqueue.c
+++ b/net/sctp/ulpqueue.c
@@ -417,6 +417,22 @@ struct sctp_ulpevent *sctp_make_reassembled_event(struct net *net,
 }
 
 
+/* Partial delivery bypasses sctp_ulpq_order(), so an ordered message has to
+ * be next on its stream.  Nothing may be missing below it either, or partial
+ * delivery might never continue.
+ */
+static bool sctp_ulpq_pd_can_start(struct sctp_ulpq *ulpq, struct sk_buff *first)
+{
+	struct sctp_association *asoc = ulpq->asoc;
+	struct sctp_ulpevent *event = sctp_skb2event(first);
+
+	if (!TSN_lte(event->tsn, sctp_tsnmap_get_ctsn(&asoc->peer.tsn_map)))
+		return false;
+
+	return (event->msg_flags & SCTP_DATA_UNORDERED) ||
+	       event->ssn == sctp_ssn_peek(&asoc->stream, in, event->stream);
+}
+
 /* Helper function to check if an incoming chunk has filled up the last
  * missing fragment in a SCTP datagram and return the corresponding event.
  */
@@ -507,6 +523,9 @@ static struct sctp_ulpevent *sctp_ulpq_retrieve_reassembled(struct sctp_ulpq *ul
 		    atomic_read(&sctp_sk(asoc->base.sk)->pd_mode))
 			goto done;
 
+		if (!sctp_ulpq_pd_can_start(ulpq, pd_first))
+			goto done;
+
 		cevent = sctp_skb2event(pd_first);
 		pd_point = sctp_sk(asoc->base.sk)->pd_point;
 		if (pd_point && pd_point <= pd_len) {
@@ -1069,7 +1088,6 @@ void sctp_ulpq_partial_delivery(struct sctp_ulpq *ulpq,
 	struct sctp_ulpevent *event;
 	struct sctp_association *asoc;
 	struct sctp_sock *sp;
-	__u32 ctsn;
 	struct sk_buff *skb;
 
 	asoc = ulpq->asoc;
@@ -1081,15 +1099,9 @@ void sctp_ulpq_partial_delivery(struct sctp_ulpq *ulpq,
 	if (ulpq->pd_mode)
 		return;
 
-	/* Data must be at or below the Cumulative TSN ACK Point to
-	 * start partial delivery.
-	 */
 	skb = skb_peek(&asoc->ulpq.reasm);
-	if (skb != NULL) {
-		ctsn = sctp_skb2event(skb)->tsn;
-		if (!TSN_lte(ctsn, sctp_tsnmap_get_ctsn(&asoc->peer.tsn_map)))
-			return;
-	}
+	if (skb && !sctp_ulpq_pd_can_start(ulpq, skb))
+		return;
 
 	/* If the user enabled fragment interleave socket option,
 	 * multiple associations can enter partial delivery.
-- 
2.47.3

