Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797196300;
	b=Mgge2cYVdKsdMqDMN2xpb2ZMX/1YqMctcjP2v+rb4k2js5NDEycZRYhWpMklcJ9v8UZZ
	 qzKR5hiyNkMnezNWeUyISpw3q+/5xH40vOMjFtK2wqlfNqrJl5BE864wsMNTxMA30/lH4
	 54ct0T56guEPW6IPto6U0HjUfuniUVR1yPo60+O/vyF1t4nOJJtRA8xu1xev16p6V/jKO
	 OGrkY3nxvhWXfJTDi2ZC3FmYvSxgycApGUWRLlinxzFHb6MhHDBG3MuGi8uz6GgmIsS6B
	 u7hiRLRUzx/Qlu/Eos+Hji2cFj8BIXs0fWHNA1muB8CXBZvlZN/j1S+ntQ5L8yj9uPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797196300;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ReYhObs+g0L5xYSxOBgKku4ybJ7G8pcMZBbMnonpuFo=;
	b=Vw4RqbAZUdeiU1ye0CZ9I0A73+Zsol7/t8rwr24gGAea/EM/Q46GL6wtNyB4AzQIPb6k
	 /L9dFFZahIDRtaox/RxYIiyUZEaVhnHWek/xjauic4jk3TRK4pnFeUgQOCSYrJFnhTQ6h
	 kmND1oYVK5rDRLuRU/1Bbo+47dQvv/oUAI6ddX013wX7oCK+3kHPsWZ3RpSB+TfIeQgXP
	 NErJpxkbmTYTZguDbvTAZZbYa/EqowoVbaZIm8F1dHL7j/yDvwhSkYxarS2gmeiAvTFFv
	 IjPXFv/qL7/h9BajqsuOrrWiBgqmvLwcZNcgmfiXUBNe/Nzdjskk3e6wAuf+ivH9dZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=takUwiYQ;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D019606A32F
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 21:11:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D019606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=takUwiYQ
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-15ea896ddc8so3538489c88.0
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 13:11:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797196299; x=1797801099; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ReYhObs+g0L5xYSxOBgKku4ybJ7G8pcMZBbMnonpuFo=;
        b=takUwiYQ1TVmT28p69x8zD5U/b3FVlvWM5S0U7AUx2pfmrT0eSeSN9lLMT8gkrBI5F
         txrGVnIVnmzIoHHBmAEigtHVOLlLMNmZfk6sD8WgnqhVTfJRTL19z1Z/qFfeAIEcXNml
         +SNLCwpJ062bC0JdEVrvaOB4dqPDqWcHzUDwUB7ptb62Y5IdEfP1GGl0wf2+FisPk9iZ
         uJea/iNNMNyQ+kGP3EWhQ3xVjkfRhaVPohGv5/1mR1eStU3+tm6O03rETO4ZBqj8DwTh
         Hs8A3YEMYpIBl/NcHMv3ZAk2ESzp3/EvF0GuxSXG7/49IN86udfBTdLyYorAPDuNSbHz
         nQBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797196299; x=1797801099;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ReYhObs+g0L5xYSxOBgKku4ybJ7G8pcMZBbMnonpuFo=;
        b=qXmUfNwxhPz/HHrAqvLWCjKcyDDjhSGEHWXbcqefqxm8YgVzwquDRifo16cV29TNoX
         SRj7eKAc1PSl34H68sQREygtat+WZjmWmNi7Nj9Zx377VG6SMwEsuRBTTTIQJCakwgTw
         AIRmOjd+WBVCQ8jXI44h/GJWKt99n0Qe5C5zvPBwISvzRoFsc0WwyTVwhtxPDxb6Mcxr
         g8JZzIqDsjgNpcLingX5eBP+VE0KW/EdD73QbH1xkE7WWymbJNZ469cSGxhjG13Ih4Gv
         HUkwUaj27uLe4pW01ia84Rr61Z7ww/PqOZj9gOCFF2pUNjdMfOlNdSkc74p6tiOualhD
         S90Q==
X-Forwarded-Encrypted: i=1; AL+hErGCgxj7iLsuqcY27346fGE1BEkw+ceAA+ggf2Cm8G81QVU8YmPEz5jXNsGRjrUV93inH7NwPqk=@vger.kernel.org
X-Gm-Message-State: AB4q+uE5vmzujbtU1oQfXjRJCRwIWTxWombUDxg5sXzXONOIzlJ4NbkQ
	3l6/9G4YJLpd289FxIv6PYXb1ENHgL70YSp29hCSj2FL1aUVo2qLV8kF
X-Gm-Gg: AZFdTZeKTI6t0wTGaf1AHaVFqQsX9VzrNLU2mOKgUuw0wV3v2hj80+MMRAIXt96DMo+
	xOGcHWPvxMGzCPg3zmQ5FrM9VjfYanyRqUC79H9iimCYsrE+QzwAW+EjdS/OC37IO2W52MjHPpA
	VeKmIsdvlbbqfcslZ7DhdeIUSTGsncLk0MtSoLu+XUEGgvrcP0Ewgk4YJYvFcahGqod0uIQI8JQ
	BfGByicaZLGt9tt1Rt7kdcZb+OTsRinZcRufKxf4u0ryiol2bSTDNrW9DQ39fkuADyBD2I+TFb8
	W39ecNhSFl1NHB0xbmwNpjAZ2tya5Dr0kPm77cz/B4K+WIuMt0gw+t/o/sNBcM0Lihfx6ngRDqg
	6NZnTEKk1+Wu6kPVZCOR5TBodz4KBPHO7RoQmbDktgAg6G3BLAQ0Km44+2AreLxxGEIV6DwR2eU
	HGVdbfYuCp/lh2CD/SP0ZykNJzVDgeZdUwGgYM/oML+mctTWkrgFIQTCGRSK+JhLwrad0npYlfY
	Drr96CRgkKEQLvJu3fCzLJ2IFUdKLgtMQNp0/At3EISwudyc1mSCuZ216PAJOFVE6PRyUnxqP/G
	iuFTCq7pYOQFcH1k1a7GtoRVy/MS/Lup5UiH4TKqcHMX+1Y4tkcLVTIpdX/LlaEievxbkOSL+RY
	b+Ucn8m2BklJuWXNVy/9KdHqrV6dPnWwBzQOV6MJg6LcfokK+Yzj7ka93
X-Received: by 2002:a05:7300:5b83:b0:389:9f1e:2354 with SMTP id 5a478bee46e88-389fc98443amr4849877eec.34.1797196298558;
        Sun, 13 Dec 2026 13:11:38 -0800 (PST)
Received: from server1868-4.tail96fc24.ts.net ([199.188.91.198])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7288d2bsm23146750eec.3.2026.12.13.13.11.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 13:11:38 -0800 (PST)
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
Subject: [PATCH net 2/9] sctp: restart RTT measurement when the timed chunk is abandoned
Date: Sun, 13 Dec 2026 13:11:14 -0800
Message-ID: <20261213211121.1036527-3-austin.linux@gmail.com>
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
index 8523b6663e0a..4da0da2ca5d6 100644
--- a/net/sctp/outqueue.c
+++ b/net/sctp/outqueue.c
@@ -375,6 +375,16 @@ static void sctp_outq_abandon_unsent(struct sctp_outq *q,
 	q->sched->sched_all(stream);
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
@@ -390,6 +400,7 @@ static int sctp_prsctp_prune_sent(struct sctp_association *asoc,
 			continue;
 
 		chk->msg->abandoned = 1;
+		sctp_chunk_stop_rtt(chk);
 		list_del_init(&chk->transmitted_list);
 		sctp_insert_list(&asoc->outqueue.abandoned,
 				 &chk->transmitted_list);
@@ -497,6 +508,7 @@ void sctp_retransmit_mark(struct sctp_outq *q,
 
 		/* If the chunk is abandoned, move it to abandoned list. */
 		if (sctp_chunk_abandoned(chunk)) {
+			sctp_chunk_stop_rtt(chunk);
 			list_del_init(lchunk);
 			sctp_insert_list(&q->abandoned, lchunk);
 
@@ -1497,6 +1509,7 @@ static void sctp_check_transmitted(struct sctp_outq *q,
 				    transmitted_list);
 
 		if (sctp_chunk_abandoned(tchunk)) {
+			sctp_chunk_stop_rtt(tchunk);
 			/* Move the chunk to abandoned list. */
 			sctp_insert_list(&q->abandoned, lchunk);
 			sctp_outq_abandon_unsent(q, tchunk->msg);
-- 
2.47.3

