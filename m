Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797812158;
	b=gtDVO9AjNqr0q12u7SAhrBcqo+XuSkT2D+mlyzhHUur7K+2n+nCRBAo1GH6XyIl8cUP0
	 yW3PeOYTsAp6X9QFCI3LC4jUwNBwc4P4Zqa+aNvZRfjYAUbw7BT4rkt9v391QibIqj3qD
	 c54HIyJKdyYp/ewiUCm3h9aoSbJTlZ547k/r33+MwXBjOUaHZPWa/mkXnTODO4KE9uwZv
	 brn+NImLx4PTaADsNnxW9p5Bj+IT0WtoZv3RIcevlS69UPBQRzrxFzVujdoAQ8CyCij2M
	 ai64I4KpVHR8tXWLukwtvN+K7wUp1xJrRAJ44X5fzk8BWssETlFpvl3m27uPd/SKm1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797812158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UiysAJpW1LB9oqJ2hbV7+1qGPpyIUgF3RpG6AlSn3QM=;
	b=mz/s2iQ2woXL98c1QpxOry5Tu/kUQ9pykJmQ2+8nRpwiBZiZGfn5XiDskdrRKxelrVLJ
	 aj1K1ObD5pxbjAyeqsFQDJYqW6cS8IbLMOMHtKcTgnuQsYGLE2rmvFrtF/ZfnPsv86qrL
	 xFp5dbmPM8Ejc8REr7dYRE2vLMJYSGY/vwVavOGOoyecQkdQEpzwQLikEJiR/NB4pd7zI
	 YEiUBjEIkxEh+VlA/3bWI35CQOKKVzJumhgBkNdIoE2egkJ6hUgjsDnTSaBOpp0LBuyO6
	 msdr/+6Sw2BXSaKJBFvR2LNpk+K82iZ+rFKQDOJIpfNleE1mbd7yCpSXHNDrE2rJhPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yMVHAiCs;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8E44606A33D
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 00:15:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8E44606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yMVHAiCs
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5d5f9938cso3023434c88.1
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 16:15:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797812157; x=1798416957; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UiysAJpW1LB9oqJ2hbV7+1qGPpyIUgF3RpG6AlSn3QM=;
        b=yMVHAiCsP9pqx7cBNQbZqHJeFd3EGMU5mcvZ5u7U8N5D4vcB05QlxNrkkZlmqWVZBk
         P2t9wAe5nXdKiTePDXyXFg5X0s+2s+yjO8Csbdk9mzVKCJ5e//tVUZbYgND+ROvXiWCJ
         Sr2aD5mJG+h4hM+r3eMvclV+51VIMCHUQOShjHj13ew6+B/2jGMPQatIRUp63cw/AtLd
         82JifetZ2MR3ZC0ZRgSXr8hJwEQAwBkHcYnStnBNW7e5yJ2yGOLB+BBGeicjqBh1YvJ9
         NWayplthvxqOdfPXnUfUBrK67hZroMWdHR8sHmnhHF2ATcAYhM3tOE0Gvy3qX8gM3AkI
         gLWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797812157; x=1798416957;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UiysAJpW1LB9oqJ2hbV7+1qGPpyIUgF3RpG6AlSn3QM=;
        b=JyzF38mb+YVGAuthnS5NuwLetV0ygI4lxX1fhZTb155bkKvftC3RmPbvdGYz4bw8If
         /rrCFBnLImXfXGJ6aAegmOv2lXYMEXw5xe9npJ300KiB0xGPDI7ipm4w1caVBLeqV0EU
         Y0NE7p3iCxaAFyulMTb2oDfR6C/rMBJPy0UKVgC/3atDjt6IkZgqzS16VWg2aHeyY1Cj
         rGw9ZdyCWk926Fn1ANvyfPjVFYPJbQ9Me7Gd2H8nuIuPSREEn2Lfg37vU6zykMBC/g/x
         ihxrRhTgaVhNAtDIgxenUp+49p+w2+wflbOptIKRaattXHSrah9mWCQO1gyDVK/loRZQ
         n+Gw==
X-Forwarded-Encrypted: i=1; AL+hErEPC+ESxAUi97+z9TLJp6sBiGjuk+Dltgq4jK6681GGnDO5VG6J1NL9KIXjpomS2aPT1hfATSE=@vger.kernel.org
X-Gm-Message-State: AB4q+uESTnD1q7PPpzdG3Yv65HVb+d711rY8wOfIVyqA94PWySrAL4S5
	n0ytgy/gCCdkItnKjjxLFg1yyOQJzeOnMMF0LzxqPhIeTNHDfda64f6p
X-Gm-Gg: AZFdTZeKXvgb74p7VopQPBbaPczgHnW9zmsqkuWKCWAq5GnKBEMNtTv8YfPfzBgrSBV
	tpwmkleD4BxfnMFDvRXVSU1bRw/HrHPBHOx4IX2KtjCpwEpW0Bp+Kz++wuzxzBQTTjOaYuoy8eX
	ORYDwDQ05rKjkZ6kDaMHqcAUC1B6SYBnsSj+ZbFZaKflxSo0ff53KrTM9VjSKQ8+6ANLCQ/FwGx
	gcwxS0Ya4CAyMtOI/PK1+ifMBbe7uecRbd7AqcXxUOYbZ9pui7iOzUU0XRFaJyYHaIcsCNW4t19
	cb9wGR06mTZI6AweYkHIOv9Ys34fNja+QTh331I+EjgqDIYwCXO8cYUwxqayf5u7jpxPmoOgInB
	wVm1hQBZcLzAlRU5+3K/0x+n7uz2H8ckgYKtnJvGhilH5qm5Lks4sYNS8SlmDZtb8ugsDBz0WFT
	bpEGabcboJ3cwy2X/CkzR1WJUxResO4KnE4geJ/usQOKqOeRmVbeR0s1j+eBILa8QC6BBPVWKTM
	RKvdzo0uhCZYo/ESppkOXkmO/fn0scv3FEzMZK6+yej9Fkk+M8waHpHPWGblx9WhoNr47hWsdkb
	T7n4nk3+4YFwsLZBD1a8YWIoT/gYcCDqj/uZV+gsZULbY6cLNgAV8x857a9oOQ8qvCzLYuZ47y/
	SGa5VJpoJyl04M7vXwgBDfx0muMJP122SvKWAjvMjKE4JFHec58h1eJCJHpWdQTBSt1kkvJ1zYr
	6eXw==
X-Received: by 2002:a05:7022:b182:10b0:1c5:6023:770d with SMTP id a92af1059eb24-1c560420172mr1314271c88.3.1797812156779;
        Sun, 20 Dec 2026 16:15:56 -0800 (PST)
Received: from server1868-4.tail96fc24.ts.net ([199.188.91.198])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm19239306c88.7.2026.12.20.16.15.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 16:15:56 -0800 (PST)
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
	Austin Schuh <austin.linux@gmail.com>
Subject: [PATCH net v2 2/9] sctp: restart RTT measurement when the timed chunk is abandoned
Date: Sun, 20 Dec 2026 16:15:44 -0800
Message-ID: <20261221001551.3139473-3-austin.linux@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261221001551.3139473-1-austin.linux@gmail.com>
References: <20261221001551.3139473-1-austin.linux@gmail.com>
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

A transport times one DATA chunk at a time for RTT: rto_pending says a
measurement is running and the chunk carries rtt_in_progress.  The
measurement ends when that chunk is acked, or is cleared when the chunk is
retransmitted.  If PR-SCTP abandons the chunk instead, neither happens:
it's never acked, so rto_pending stays set and no later chunk is timed.

RTT sampling from data then stops on that transport, so RTO stays where it
was, including after a T3-rtx doubled it.  Heartbeats are deferred while
data is flowing, so on a busy association nothing clears it.  RFC 9260
6.3.1 C4 requires a new measurement each round trip while data is in
flight.

Clear the measurement wherever a timed chunk can be abandoned, the same
way the retransmit path does.  Only a chunk's first transmission is
timed, while it is on its transport's transmitted list.  It can leave
that list abandoned in three places: when a SACK finds it expired
(sctp_check_transmitted()), when T3-rtx or fast retransmit does
(sctp_retransmit_mark()), and when it is pruned to make room in the
send buffer (sctp_prsctp_prune_sent()).  __sctp_outq_flush_rtx() also
abandons chunks, but only from the retransmit queue, and
sctp_retransmit_mark() has already cleared the measurement for those.

Found on an ARM64 board while testing an RTO.Min of 20 ms for our
userspace SCTP message bridge application, with 1% loss added by netem
and PR-SCTP messages sharing the association with a reliable stream.
One run's worst message latency was 674 ms, with the RTO backed off
from 20 ms to 640 ms by T3-rtx.  Traces showed RTT sampling stopping
early on the association in 11 of 18 runs, and in none of 28 with this
patch.

The rtt_abandon cases added to sctp_ifwdtsn.sh later in this series
reproduce this on an unmodified net/main.  After the timed chunk is
abandoned, the link's round trip goes from 100 ms to 300 ms.  Without
this patch, the smoothed RTT stays at 100 ms.  With it, it reaches about
225 ms, in 10 of 10 runs each.  There is a case for each of the three
places, and each fails with only its own call taken out.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Austin Schuh <austin.linux@gmail.com>
---
 net/sctp/outqueue.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/net/sctp/outqueue.c b/net/sctp/outqueue.c
index 2bb803a83c8f..187aa77c7d35 100644
--- a/net/sctp/outqueue.c
+++ b/net/sctp/outqueue.c
@@ -394,6 +394,16 @@ static int sctp_outq_abandon_unsent(struct sctp_outq *q,
 	return n;
 }
 
+/* An abandoned chunk never gets acked, so it can't finish an RTT measurement. */
+static void sctp_chunk_stop_rtt(struct sctp_chunk *chunk)
+{
+	if (chunk->rtt_in_progress) {
+		chunk->rtt_in_progress = 0;
+		if (chunk->transport)
+			chunk->transport->rto_pending = 0;
+	}
+}
+
 static int sctp_prsctp_prune_sent(struct sctp_association *asoc,
 				  struct sctp_sndrcvinfo *sinfo,
 				  struct list_head *queue, int msg_len)
@@ -410,6 +420,7 @@ static int sctp_prsctp_prune_sent(struct sctp_association *asoc,
 			continue;
 
 		chk->msg->abandoned = 1;
+		sctp_chunk_stop_rtt(chk);
 		list_del_init(&chk->transmitted_list);
 		sctp_insert_list(&asoc->outqueue.abandoned,
 				 &chk->transmitted_list);
@@ -521,6 +532,7 @@ void sctp_retransmit_mark(struct sctp_outq *q,
 
 		/* If the chunk is abandoned, move it to abandoned list. */
 		if (sctp_chunk_abandoned(chunk)) {
+			sctp_chunk_stop_rtt(chunk);
 			list_del_init(lchunk);
 			sctp_insert_list(&q->abandoned, lchunk);
 			sctp_outq_abandon_unsent(q, chunk->msg, NULL);
@@ -1523,6 +1535,7 @@ static void sctp_check_transmitted(struct sctp_outq *q,
 				    transmitted_list);
 
 		if (sctp_chunk_abandoned(tchunk)) {
+			sctp_chunk_stop_rtt(tchunk);
 			/* Move the chunk to abandoned list. */
 			sctp_insert_list(&q->abandoned, lchunk);
 			sctp_outq_abandon_unsent(q, tchunk->msg, NULL);
-- 
2.47.3

