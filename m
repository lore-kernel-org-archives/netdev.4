Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785671;
	b=Zxk3zGHwBqJ1VmyPaUGopKN/UZTprtS8xHQ8GoARGbxECytUJRR+0Ji/vL7Fy0sH3eTx
	 U6UwwA11CwVYbQh+rCrPHy91cvdbjWtObdmfNq9rl0QV3bgec+OvbzfGeLe39hjWI2Hir
	 jBYBQx5eFa6tL8fZV2Q4d1SxnaN7CHN7JaRWn8s/t6WDgH7fpJEiyLPVGg/KrtffSgODE
	 hEkIkdeHxt9yJp8rTaR4WehZ6Ay3p4aszt261VyyuTgnGN83E3CGm7jukeIx2D1Tj3Ycx
	 GEoNhBInINFUpQv/wX/Ev4mriT2y0df2xX3nAEGu0BwjqMwKA+eVG08RGZZlD+qqrfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785671;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=sUiuX7WCXql6KPfE6pfiW/Fqg39yz89Cf5oHzIz+jFQ=;
	b=XBw63qfyM8HB5ymCq1dGNdTowMu1f/G4Uzo8wPWlyK/ACPGS+0JG6ZQp+0RUOBoL/pkd
	 hAmfor4/Dbsz3r93l0kEkK/RtkEj81exk3X2yea8sr4XYLE3eYudvaBeumbAKg3mfzGKs
	 1lWXhxfmmsda52IoMBDutfStEcNHxgbtFdchmglYkXAA7FQmSvqzVr/7xwjVbzSWFOl0N
	 lEX5XLM2+vfiGsNe7W1GZq0oPIwD0xz4EEPyCvIwuKKiVWxyHWs670716dNHOU1r/yKAO
	 O/QHUgZj51CebcptaJ1/vhlrWbmO06eaYKvKVQpXmOeRyRJ/yBar8AafOl0u8sSc+6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jUXgP3kS;
	arc=none smtp.remote-ip=209.85.216.72
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54121606A33C
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 03:07:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54121606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jUXgP3kS
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b40e7f4fa2so370664a91.2
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 19:07:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796785671; x=1797390471; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sUiuX7WCXql6KPfE6pfiW/Fqg39yz89Cf5oHzIz+jFQ=;
        b=jUXgP3kS6h5BYcHAMuXMO1LlrGIW4KVvSi8ukF/8RW8X9x3XfMMg8r4VI/xe3MHxkY
         BP6vKiyxNktYhGPnFXmnF5dkw+i+eOGvzROv7tG4Q1muBc1MUn96/8YV//OTCFbcRGOn
         D/Hyfitc8EnDZ04iyJPKk5KwqXrb+k0GpDofepMq2pUT5AnTLo8bED5XpCQmgiCPvR0z
         Q2KjcIg2dmDCj9vHhCHNoPf10OfuCngTbaAhSqWe1XWdhVmX7vUfZDpgeOJvk6tjKS+K
         OTGtTUArwI3W7l8IY2ittvEIcawf6ja6YJAQmVI/emr1r1aP9d4RUh5vZB5cXdmFB81j
         SwEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785671; x=1797390471;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sUiuX7WCXql6KPfE6pfiW/Fqg39yz89Cf5oHzIz+jFQ=;
        b=EGS4MPtl67iytaMORMSc+Ql0xR8Y9Fm1lTMB0nMCaweDyeA35nFEOmgtfXaEU7/Sqy
         Wk04AT/noWVTmZsfKysqUJeC/L8XFfl+8rvDAk4WoXaO5VZJXP6CMowgMwq4wx5I5KHt
         pm3CoaBw/PhElxNW2+dgg8PnjmwAusPunH4IdjJglS3camZp9EeFet5I1+z1eaQ91quz
         q5kKuobi1ZzVu9QJU2LuuvfLgCwdDzpoMaOveVTQzzuDDz3Fco7P+5BwPyzHXepulcaT
         GZrtkvMYi+ak2dMKecczlkZ8hxq3cgoJgzn3/d4BKcCqys3hNTpXUx0HdBs6wkvYJvrw
         OzPQ==
X-Forwarded-Encrypted: i=1; AL+hErFiwlY/sZRi4JIVGq2W2wNr/Cnrx3B9Bs++HxekVFuCvsh11oNkgUNO8hqW7YP8OOQwsDQWAXw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEChbPY6pBkiRvsBSToB+Xzqv91ahIU+ojvLFWJpPr5JNV+AGdT
	g+3Uip7qhFqpJ1yG0cckKMJ5aZtO+ATqEC2uSJE9zFDMZcR3oar2nx673ISEBHtZc6L+rbyZpR3
	Stpl4Mw==
X-Received: from plbjk20.prod.google.com ([2002:a17:903:3314:b0:2ef:f76f:c4])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90a:da90:b0:3b7:e55b:c4e3
 with SMTP id 98e67ed59e1d1-3b86f35a70bmr1808543a91.16.1796785670534; Tue, 08
 Dec 2026 19:07:50 -0800 (PST)
Date: Wed,  9 Dec 2026 12:07:19 +0900
In-Reply-To: <20261209030745.2198852-1-kuniyu@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209030745.2198852-1-kuniyu@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209030745.2198852-5-kuniyu@google.com>
Subject: [PATCH v3 net-next 04/10] tcp: Call tcp_plb_update_state_upon_rto()
 after rehash in tcp_write_timeout().
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Eric Dumazet <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>, 
	"David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>, Yuchung Cheng <ycheng@google.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, Kuniyuki Iwashima <kuni1840@gmail.com>, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

dctcp_cwnd_event() calls tcp_plb_update_state_upon_rto() upon
CA_EVENT_LOSS in tcp_enter_loss() to reset plb_consec_cong_rounds
and pause PLB after an RTO triggers a path rehash.

To prepare for Generic PLB across all CCs, we need to move
tcp_plb_update_state_upon_rto() out of DCTCP into core TCP.

Moving it into tcp_enter_loss() would still leave a mismatch with
actual RTO rehashes:

  1. tcp_enter_loss() is called from 3 paths but the first two
     do not rehash the flow:

     - tcp_fastopen_synack_timer()
     - tcp_retransmit_timer() when !tp->snd_wnd
     - tcp_retransmit_timer() when tcp_write_timeout() returns 0

  2. Even on the last path, tcp_enter_loss() skips CA_EVENT_LOSS
     if after(tp->high_seq, tp->snd_una) is true and the socket
     is in TCP_CA_CWR (e.g. after receiving ECN CE in DCTCP),
     TCP_CA_Recovery, or TCP_CA_Loss with icsk_retransmits > 0.

In the second case, even when tcp_write_timeout() rehashes the
flow, tcp_plb_update_state_upon_rto() is missed.

Then, a subsequent tcp_plb_check_rehash() in dctcp_update_alpha()
or dctcp_cwnd_event_tx_start() can immediately rehash the flow
again, potentially back to the previous bad path.

Let's move tcp_plb_update_state_upon_rto() just after
__sk_rethink_txhash_reset_dst() in tcp_write_timeout().

Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
---
v3: Reword commit message as this is not fix, just prep patch
v2: Update doc, s/after an RTO/after an RTO triggers a rehash/
---
 Documentation/networking/ip-sysctl.rst | 10 +++++-----
 net/ipv4/tcp_dctcp.c                   |  1 -
 net/ipv4/tcp_plb.c                     |  1 -
 net/ipv4/tcp_timer.c                   |  1 +
 4 files changed, 6 insertions(+), 7 deletions(-)

diff --git a/Documentation/networking/ip-sysctl.rst b/Documentation/networking/ip-sysctl.rst
index 671011c74e14..55e7c723d1e6 100644
--- a/Documentation/networking/ip-sysctl.rst
+++ b/Documentation/networking/ip-sysctl.rst
@@ -1410,11 +1410,11 @@ tcp_plb_rehash_rounds - INTEGER
 
 tcp_plb_suspend_rto_sec - INTEGER
 	Time, in seconds, to suspend PLB in event of an RTO. In order to avoid
-	having PLB repath onto a connectivity "black hole", after an RTO a TCP
-	connection suspends PLB repathing for a random duration between 1x and
-	2x of this parameter. Randomness is added to avoid concurrent rehashing
-	of multiple TCP connections. This should be set corresponding to the
-	amount of time it takes to repair a failed link.
+	having PLB repath onto a connectivity "black hole", after an RTO triggers
+	a rehash, a TCP connection suspends PLB repathing for a random duration
+	between 1x and 2x of this parameter. Randomness is added to avoid
+	concurrent rehashing of multiple TCP connections. This should be set
+	corresponding to the amount of time it takes to repair a failed link.
 
 	Possible Values: 0 - 255
 
diff --git a/net/ipv4/tcp_dctcp.c b/net/ipv4/tcp_dctcp.c
index bc3724d1da90..bbfff24ed5f0 100644
--- a/net/ipv4/tcp_dctcp.c
+++ b/net/ipv4/tcp_dctcp.c
@@ -198,7 +198,6 @@ __bpf_kfunc static void dctcp_cwnd_event(struct sock *sk, enum tcp_ca_event ev)
 		dctcp_ece_ack_update(sk, ev, &ca->prior_rcv_nxt, &ca->ce_state);
 		break;
 	case CA_EVENT_LOSS:
-		tcp_plb_update_state_upon_rto(sk);
 		dctcp_react_to_loss(sk);
 		break;
 	default:
diff --git a/net/ipv4/tcp_plb.c b/net/ipv4/tcp_plb.c
index bc1854bbf833..3fdcdcf3cfe8 100644
--- a/net/ipv4/tcp_plb.c
+++ b/net/ipv4/tcp_plb.c
@@ -113,4 +113,3 @@ void tcp_plb_update_state_upon_rto(struct sock *sk)
 	 */
 	tp->plb_consec_cong_rounds = 0;
 }
-EXPORT_SYMBOL_GPL(tcp_plb_update_state_upon_rto);
diff --git a/net/ipv4/tcp_timer.c b/net/ipv4/tcp_timer.c
index 814fadb30749..a3210cda2515 100644
--- a/net/ipv4/tcp_timer.c
+++ b/net/ipv4/tcp_timer.c
@@ -297,6 +297,7 @@ static int tcp_write_timeout(struct sock *sk)
 	}
 
 	if (__sk_rethink_txhash_reset_dst(sk)) {
+		tcp_plb_update_state_upon_rto(sk);
 		WRITE_ONCE(tp->timeout_rehash, tp->timeout_rehash + 1);
 		__NET_INC_STATS(sock_net(sk), LINUX_MIB_TCPTIMEOUTREHASH);
 	}
-- 
2.56.1.987.g2ec0ab4260-goog

