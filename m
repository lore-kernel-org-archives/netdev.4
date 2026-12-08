Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796727323;
	b=ngzR4hNzczmCEKIKENsEzqSsVvAyy9U5UxyetIoa0S1swF9ZaFuldPFK7dTtwmmhaeGl
	 +4DxOGTs/rUGl4Py7q20xniyZkRmE/sqImwDwUXJ5Vjhx+Dj7Tgbua3+S2/ZWN7QXw9Xi
	 1p+IoTxcthcejQOozSC4eSGaNiGaEdvHrQCO/0K/1wkwymuM2pMTOFneLcNbOpBBvltWh
	 xUel7I+qo8WQngQTkfa3+0ufiUczNGGoKwbQinJ1zqn+LKenE7hH735giuERr8ZssTgF/
	 kYUshrOAz4TT79x9lr3zNRMt+Q34fCY9BcGqGKMSHd15knO8ATasLB4ItXOaDlwSx2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727323;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=WDeRoAyzzRinjJ2oY6O7xDiw/SJHfpTaLYB2UHxV3mo=;
	b=Fau+mmsaVyL3JfCwKgSguGuzAS8iwTxYJ5b+oywngWZxR6feQ1rdfVST9b+IQAb318qX
	 mNfTPrw+EQWkklXqpYcxD3R6gzRmrgFwo1ZfHts7bSfZdHP7l6HYo+eXGYPWsbkKoNt8P
	 qC2wvIyjb+9ea1M3HwUQkevX1hhjIJhbpS3un+Vs6t3g80yhdIrjjHB2IaUCIkkpTmPDw
	 nG9ZzPlW8BaW6PExLyUWGjZeWTRdwPRgugpsKe+yIDjbS3DEnZD8EAMPbkvhdqnBS6Bns
	 5/El+x8LNNMgYnUkVuRm435AgDViwJhnXz8S4leitTCLAXD+TkMazoXQdrEsYr5/V9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=J3GWU5kw;
	arc=none smtp.remote-ip=95.215.58.106
Received: from mta1.migadu.com (out-106.mta1.migadu.com [95.215.58.106])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 334EB606A32D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 10:55:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 334EB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=J3GWU5kw
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=LphzTyAOmWLJxczfTYTcz4xoGaTDdqd7XWvOukFZ31U=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796727319; v=1; x=1797332119;
 b=J3GWU5kwgQXpiS+SWV/F32rK+geNWXlSjTXGJxohvjG6CN+mnb5bdlmwSYU9WuVMcxRnyimK
 3asBemOxhNRNjKPHXHmpgM5L/2iI61iu/FeTujQJY66aOC/6XbEMAO9dddrqS567xC/sh/UqpMm
 73RxK3GNAyIdKKTYMbSlw0Y0=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 470c270445cbfc21;
	Tue, 08 Dec 2026 10:55:19 +0000
X-Mizu-Trace-ID: 470c270445cbfc21
X-Migadu-Flow: FLOW_OUT
From: Jiayuan Chen <jiayuan.chen@linux.dev>
To: netdev@vger.kernel.org
Cc: Jiayuan Chen <jiayuan.chen@linux.dev>,
	Eric Dumazet <edumazet@kernel.org>,
	Neal Cardwell <ncardwell@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Subject: [PATCH net-next] tcp: make tcp_timewait_state_process() drop monitor friendly
Date: Tue,  8 Dec 2026 18:55:07 +0800
Message-ID: <20261208105508.315881-1-jiayuan.chen@linux.dev>
X-Mailer: git-send-email 2.43.0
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

We see unexpected drops on a normal 4-way close:

  # bpftrace -e 'tracepoint:skb:kfree_skb {
        printf("%s reason=%d\n", ksym(args->location), args->reason); }'
  tcp_v4_rcv reason=2

2 is SKB_DROP_REASON_NOT_SPECIFIED.

  client                    server
  close()
    FIN  ------------------->
         <------------------- ACK   client becomes a timewait socket,
                                    substate FIN_WAIT2
                              close()
         <------------------- FIN   reported as a drop
    ACK  ------------------->

The FIN is not dropped. The client is a timewait socket in FIN_WAIT2
substate when it arrives, so tcp_timewait_state_process() moves it to
TIME_WAIT and returns TCP_TW_ACK:

	/* FIN arrived, enter true time-wait state. */
	WRITE_ONCE(tw->tw_substate, TCP_TIME_WAIT);
	...
	return TCP_TW_ACK;

tcp_v4_rcv() sends the ACK and then frees the skb at discard_it, with
drop_reason still being NOT_SPECIFIED:

	case TCP_TW_ACK:
	case TCP_TW_ACK_OOW:
		tcp_v4_timewait_ack(sk, skb, tw_status);
		break;
	...
	goto discard_it;

RST has the same problem, e.g. the server calls close() with unread
data in its receive queue:

  client                    server
  close()
    FIN  ------------------->
         <------------------- ACK
                              close()
         <------------------- RST   reported as a drop

	if (th->rst)
		goto kill;
	...
kill:
	inet_twsk_deschedule_put(tw);
	return TCP_TW_SUCCESS;

Both are very common ways to close a connection.

Commit 37fd4e842391 ("tcp: make tcp_rcv_state_process() drop monitor
friendly") fixed the same kind of issue in tcp_rcv_state_process().
This patch covers the timewait case.

Set SKB_CONSUMED for them, so that sk_skb_reason_drop() calls
trace_consume_skb() instead.

There may be other similar cases in tcp_timewait_state_process(), but
only these two are handled here.

Signed-off-by: Jiayuan Chen <jiayuan.chen@linux.dev>
---
 net/ipv4/tcp_minisocks.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/net/ipv4/tcp_minisocks.c b/net/ipv4/tcp_minisocks.c
index 934012cdac27..9def69562231 100644
--- a/net/ipv4/tcp_minisocks.c
+++ b/net/ipv4/tcp_minisocks.c
@@ -143,8 +143,10 @@ tcp_timewait_state_process(struct inet_timewait_sock *tw, struct sk_buff *skb,
 			return tcp_timewait_check_oow_rate_limit(
 				tw, skb, LINUX_MIB_TCPACKSKIPPEDFINWAIT2);
 
-		if (th->rst)
+		if (th->rst) {
+			*drop_reason = SKB_CONSUMED;
 			goto kill;
+		}
 
 		if (th->syn && !before(TCP_SKB_CB(skb)->seq, rcv_nxt))
 			return TCP_TW_RST;
@@ -180,6 +182,7 @@ tcp_timewait_state_process(struct inet_timewait_sock *tw, struct sk_buff *skb,
 		}
 
 		inet_twsk_reschedule(tw, TCP_TIMEWAIT_LEN);
+		*drop_reason = SKB_CONSUMED;
 		return TCP_TW_ACK;
 	}
 
-- 
2.43.0

