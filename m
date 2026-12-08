Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.224
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796719992;
	b=f+bx6gPCBvi1XxTcR1s2xLJOpq4+IVO72zqQEeFnaiTE4zZV0wbEmKSz+wS8mFzeU5pe
	 xQS30uMfZdM+BP31YzmSNAs25/GRN/aUVL2ZOP8AJewR8VICRjJnaqoy4PUpGoj7mOySS
	 eHipOKbbXX+zxwB74vuC3S1xIhUZ48lZ2WfLT+4wURtjBw2H7twyWFvpvvAo1C7LiA/JZ
	 D9KdNPxoEqAkrL1WSswCcEPO3tLa7GjMCN82whSoopDIFj5GJsgzYMnUKDKU2AX9+XDLd
	 elKufJSWj81K9RFt1w/aa8KzeL9p196sspqpB3jWa8tS2AOCzepfYD/wbvhNxYSBbkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719992;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=qJ1FMmeVBefHOKN2Q3aHy7B7DttFkwE5plk93J2ZEqk=;
	b=qSJxrDxwK5FfFSy4R1UkhJleGU2Qj5Zsdi5+y6md2YfGcE3NWBH6ETEplBwY5XsmAqOi
	 eJaxeJoXWtw5pkQusZ6+tUxX3rKBnz6biuT+UwPuYd7myXDaT32892mniW8xRIfSE9e5y
	 VoYNUdfgrpAmbZ2TZg+Le63k2zSLbQG60x6dNnymwfwRRBXmMzlbE/qHkqp4yGUO2uRwB
	 kpfkuw118Y1yDr2lwhw9QH2XNpQAhGuXlV6e4pEQ6mJcWg04tYKHiuYyKmnGqzFD3hc5+
	 sUEhR5fKCPh3akD/n3A0plnau7pMz8l8S3NZAUoQu1rO/AdDmcbPrpbCdkk2K/EANiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=kwKUjyhH;
	arc=none smtp.remote-ip=91.218.175.224
Received: from mta0.migadu.com (out-224.mta0.migadu.com [91.218.175.224])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C0B9606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 08:53:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C0B9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=kwKUjyhH
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=0i8IjqUYyq3tOsOZHFzhfZ10yMuYA2LwH53i94iqLvI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796719989; v=1; x=1797324789;
 b=kwKUjyhHWsRGuapfSk1PbhzoEMA1TyAu190C8/wcLL+JmJYDgMr/ExqxH1OekJ1qymGZqSS7
 EYrA/E9an5HYsXa/3KTM3SCalqVMuHbYze6ySlXcIiTpfgHskrXV8ailThhoKXeUVhF9fKk/9dN
 BDC3oCI16wABugq27a/RC/uo=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 6baa15f8a66d18ce;
	Tue, 08 Dec 2026 08:53:09 +0000
X-Mizu-Trace-ID: 6baa15f8a66d18ce
X-Migadu-Flow: FLOW_OUT
From: Xuanqiang Luo <xuanqiang.luo@linux.dev>
To: netdev@vger.kernel.org
Cc: Eric Dumazet <edumazet@kernel.org>,
	Neal Cardwell <ncardwell@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	"David S . Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Xuanqiang Luo <luoxuanqiang@kylinos.cn>,
	Sashiko <sashiko-bot@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH net v1 1/2] tcp: do not queue post-FIN segments in tcp_rcv_state_process()
Date: Tue,  8 Dec 2026 17:52:41 +0900
Message-ID: <20261208085242.826100-1-xuanqiang.luo@linux.dev>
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

From: Xuanqiang Luo <luoxuanqiang@kylinos.cn>

In TCP_CLOSE_WAIT, TCP_CLOSING, and TCP_LAST_ACK, a FIN has already been
received in order, so RCV_SHUTDOWN is set and tp->rcv_nxt has advanced
past it.

tcp_rcv_state_process() currently only ignores segments with
!before(seq, tp->rcv_nxt) in these states and falls through to the
TCP_FIN_WAIT1/TCP_FIN_WAIT2 check:

  after(end_seq - th->fin, tp->rcv_nxt)

An overlapping segment with seq < tp->rcv_nxt whose payload ends at
tp->rcv_nxt and carries FIN (e.g. seq == tp->rcv_nxt - 1, 1 byte of
payload and FIN, so end_seq == tp->rcv_nxt + 1) bypasses both checks.
tcp_data_queue() then treats it as a partial overlap, queues it after
the FIN on sk->sk_receive_queue, and advances tp->rcv_nxt.

Repeated segments keep queueing post-FIN skbs, leaving SIOCINQ/tcp_inq()
non-zero after EOF and causing __tcp_close() to see unread data and send
an RST (LINUX_MIB_TCPABORTONCLOSE).

Per RFC 9293 section 3.10.7.4, also ignore segments with
after(end_seq, tp->rcv_nxt) in these states. Call tcp_data_queue()
directly when seq < tp->rcv_nxt && end_seq <= tp->rcv_nxt so pure
retransmissions (such as retransmitted FINs) still trigger D-SACK and an
immediate ACK, without falling through to TCP_FIN_WAIT1/TCP_FIN_WAIT2
(where subtracting th->fin is still needed for the peer's initial FIN).

Note that overlapping segments carrying new payload past tp->rcv_nxt in
these three states previously fell through to the TCP_FIN_WAIT1/2 reset
path (LINUX_MIB_TCPABORTONDATA + RST), and are now ignored just like
seq >= tp->rcv_nxt segments.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-233462@kernel.org/
Closes: https://sashiko.dev/#/bug/linux-ddef83cf-eb5a-48d6-b4ef-687a557a5260
Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Xuanqiang Luo <luoxuanqiang@kylinos.cn>
---
This issue was flagged by Sashiko as a pre-existing bug when reviewing
an earlier posting ("tcp: avoid a stack canary in tcp_rcv_established()"):
https://lore.kernel.org/netdev/20261124130631.1886963-6-xuanqiang.luo@linux.dev/

Reproduced on an unmodified kernel and verified fixed with the packetdrill
selftest in patch 2.

 net/ipv4/tcp_input.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/net/ipv4/tcp_input.c b/net/ipv4/tcp_input.c
index 50c0da17923e..5215d99a5e54 100644
--- a/net/ipv4/tcp_input.c
+++ b/net/ipv4/tcp_input.c
@@ -7485,7 +7485,11 @@ tcp_rcv_state_process(struct sock *sk, struct sk_buff *skb)
 	case TCP_CLOSE_WAIT:
 	case TCP_CLOSING:
 	case TCP_LAST_ACK:
-		if (!before(TCP_SKB_CB(skb)->seq, tp->rcv_nxt)) {
+		/* A FIN has already been received; ignore segments at or
+		 * extending past tp->rcv_nxt.
+		 */
+		if (!before(TCP_SKB_CB(skb)->seq, tp->rcv_nxt) ||
+		    after(TCP_SKB_CB(skb)->end_seq, tp->rcv_nxt)) {
 			/* If a subflow has been reset, the packet should not
 			 * continue to be processed, drop the packet.
 			 */
@@ -7493,7 +7497,9 @@ tcp_rcv_state_process(struct sock *sk, struct sk_buff *skb)
 				goto discard;
 			break;
 		}
-		fallthrough;
+		tcp_data_queue(sk, skb);
+		queued = 1;
+		break;
 	case TCP_FIN_WAIT1:
 	case TCP_FIN_WAIT2:
 		/* RFC 793 says to queue data in these states,

base-commit: 39920e20d7e3adea0ae70955bd7984d7f54c9c16
-- 
2.43.0

