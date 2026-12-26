Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798326884;
	b=SHM8SDV+TZRSHgsIIW5hnr8PEJRb3f1cwqeY0BYWQ0N8oBpYxDAcSQvOogHttySphkoF
	 pOkn1vkoMks4NNGe3R6ptFPqMqLSPJH+fCpysxfB2fIvZ/u1xVOUqOo4uy/uRg89OaY9N
	 dBtqX8GjlOfOU8XO50DQTL9OU2zV/GK+f3SJuO20M3K/B1QqNEcme5NE/qr6IGqUe5x3j
	 3gT/797j2mN5pUhHeh5RdHi2rV4BsBCxoZdHruSQ32S5zJbZD92qbWc6uA6jzMmrUx9Dl
	 r8XrXNBeSOIqJN1DVK0Ol1rhZim9/Kz4/Ey5pNPj6C21reptxDxE65buW6ftJATXtRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798326884;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XL/sYUZbcKmREJsKECbpWb0pc7m7reZYONdKs+qdKL0=;
	b=BFBHTYmtawYC3dhrDnJwEgLzMeW8RxCIdbifEgWU0VxExTNsQYqHBUlC7Oq6BEIY1icW
	 6hAp0fipldzDQIlKPzSQsiwQt6quG8lQ0+sQNOog+bxWadnu+NZf4ZS7gfyy8movqq41I
	 QbGXh2NWEXn3NjxeUCl2lUl7LBQjKW9+LF+u4k8c7hQbCu5Pf71RVhpElr+Vu2bcxfyZE
	 wd0b3mVsNICAopDsVyVcNKKMtRrtbY94BLCUZ15rw+WGa+pW5F5BwZ5xs44AWe4Rt5G7T
	 7n+u7GG2BQM2YpwBc1gtzS31ZA18lNAAdh8To0DJ/qVexzR5ZhByb0eSJPa2MKnLEmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ApN6xA1I;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBAC8606A680
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 23:14:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBAC8606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ApN6xA1I
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38ab58f2d41so10074789eec.0
        for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 15:14:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798326883; x=1798931683; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XL/sYUZbcKmREJsKECbpWb0pc7m7reZYONdKs+qdKL0=;
        b=ApN6xA1I+CA0mJc3n6M6ck72gf6nDoioDOoILyXoSZJG+/CoSwZMIEvEhIoHgLwMJu
         wn+8SW59LAIizby/1Sg/IsObKuVOheu1A8UMuDNVizQJgZgr7iCFIdMeFkyID+M7J464
         a8kJCF+VQPJrxVMl0IlqHEWk/92+8N3EvuVNzlJIvz4o1SrOgmp7eNyQ8TABs5nPQy1l
         xhrwCyySGKbvAVEdgYDQBXTlRW9O5Z1TTNaKsj4IYYyee9ilHYiK33XpC2LK9jk05bq1
         6e+DtWOabuO9+5s/hB9CweQHz1h8Y1hirY+UxyUvb65GTxmGjjYw/wLip38shHLDdSiE
         t9jA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798326883; x=1798931683;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XL/sYUZbcKmREJsKECbpWb0pc7m7reZYONdKs+qdKL0=;
        b=qZQEVWvDGwBMaImNndvLs3n/AQfJS/FxmSPJ4vyASs9LEdBSyQ18xn40NiaG6PiSBV
         T4e2/HWbT5As0UNXx8+5rAAQgIhpNfkmprnk2DN6WqmArvplAysLTG3ASBbCEQL6nvWr
         ym4/Kdcz0TAhFyqn2DIUS8Y716lDvwnJJuSQnYsTiwoIUztmWAZNuKpV4MKxzaDsDp1V
         xvDjWkA+FL9N7bJWwyA7KYT/xIieFEjaFNfK87/LOOSnFfsqqDOe6Jv8hyiVyBcNvAaQ
         xVbj/4gBZhMZMNLbM1IqN/ZqdfZJKk/Q5KPnf5O/KkK0M9M0fxXqzj9YgvnxzmSrBgR2
         COrg==
X-Forwarded-Encrypted: i=1; AL+hErFcc5LvLwjFUGQsjKY9/J7cpJNhErk4LQHDO3923IdVzuXM4Yp9Ul15uXAGgFAhX7mYndxON0I=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBVkNEY9HgHFbYMIQZvHUGmJjmvD2BUn1SR1rFiSOvnteYzN6E
	7NU8gyu/BtVokYzdpvcWpMR24hhGbae3pOgWeLcWW6lNtkCXx+J8dRKW
X-Gm-Gg: AZFdTZcES/1qknq8014OThKLUEcDIcxENVK6N0ZOAttOVL1sQ0BbJN95QO8MBXDel11
	SicPMIuk+xVkw83B7k8D7gyHYBOiVGwlHmta33mPMEH0usOYXm3pNFW/ka39vpk+TEL2hW6DpzF
	GD+DUwPNQAERT+qY4uSnwfBX9rCY14FdP7aLz1Z9Yv/E3jKoCZH0YUW8TAn0AhfJqC0/Yn3LEBT
	Ukcv/W7gAWmOTxab3S3Haa4gSBGO8nEtFysjsUW24qSJCFeYYZvLvHgJfIEx9EyVJLSK6tB2gB9
	FoAP3KK/uN14dE6camvsnViZAa+x9K1wJ4qIvU+YvSIeCwKvyHyV5vmhNlmB2F5F3OSL+9qOm/J
	lCETH+69UVV+LDfLDPUFchHCq5hRgbj+m/3NaGbtAbFiYsHNMn5iwH9zixrZWyMESKzsCZrOFoW
	lBmBPCKPcA6TATOwItK8iWxcaDPctnY/642UcnaEaNzbPC15XHZXdZv81mPIWpxkWwZt/t2sTvK
	aJOhSAzHTr4FI7Ii6dR1568D1rb0gLQJ0JlGT5pfs4OGOLtwui8yi4IkJo4+w4mDPxTZUiUxMew
	mL6sPOo2gJc6zmjPX5xYgW0dbEk6zLJlXpM5o1ciz66l9vBeiTW6g833O6zCSBEPmBpSV0ddfBQ
	wJU7+y+XXhb6sn57K5yyeEw81KM/yblZVxdtLLGZrTwtbGA/LrRe8SlNh9ocBDMQzMpSOb3y56I
	YsbA==
X-Received: by 2002:a05:7300:fd13:b0:386:9b9c:ef1b with SMTP id 5a478bee46e88-38b181e8086mr25109403eec.3.1798326882964;
        Sat, 26 Dec 2026 15:14:42 -0800 (PST)
Received: from server1868-4.tail96fc24.ts.net ([199.188.91.198])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3ca39f9asm10252859eec.19.2026.12.26.15.14.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 15:14:42 -0800 (PST)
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
Subject: [PATCH net v3 02/10] sctp: restart RTT measurement when the timed chunk is abandoned
Date: Sat, 26 Dec 2026 15:14:29 -0800
Message-ID: <20261226231437.304988-3-austin.linux@gmail.com>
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
Tested-by: Minghui Zhang <zhangminghui01@kylinos.cn>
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

