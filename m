Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796613311;
	b=jwl4jEGgdplm70eAkg5TVVwzv4oeCbGZkBtX6ja0BI0kLLtIhxI6kdB5IUe9KeyTLsb1
	 f7xmsF1semSemAqOs8cNfQY/g8N4QXaBiKXKcDlOwGVthiDwM530HQRoXQXnOXO8hTbwM
	 vbGCNEZkoHQnchzoxvANggXxBGF+dDMrcPMUHQpDXJV1zOj2q0UC+admrdI7nLM/2nD04
	 S+eM0tOVcheDqGooRliz2hg6+NVIg+aXoYhWYi6/nlUWH/a6Efwdo/WWAaoDkyqubM+Xu
	 npwrGzVtmb1vjiIfpz+pAC/7Zg99RNFuvllGa617MXxHwVTSTdW7Fud8NJbWhFazTmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796613311;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=zsHHwN9ksWUNLSYdTiEWmih7AJpMklLi5XVU5l9AVec=;
	b=2glUona8a80J1WcuP7a+wT7TSFitHQTgYCm7kjtF4ezuRsPowMbd9KpVdqhw4uDpQ3I4
	 ufcFEz4mDt4XH/pslFx66laKZvNlb3V6gmAxyIZ8W9a9hRC7j/8T67aZ7WvRK/FbWY/tC
	 +SX/+IkVx2EZuzzJY78Uop+cptHnawNieaygEXvkf+akg773/vpqZLTG4Clpovh9RX1z8
	 FT2MxWsw9DgIzb4kNPzo6L3fbV552m+QC3xRb0v5sXzkDP75YiDflJYDUgF6QdjZo+0rR
	 hQZsp8Z9sUKB0kc+LjaOFl0RLoSfy1GXoRkRMhLyXQpMe94EbnVPthaIwTraIcaiGTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OrwlDpGV;
	arc=none smtp.remote-ip=209.85.214.200
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1BA1606A683
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 03:15:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1BA1606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OrwlDpGV
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0e3ffabe0so37862235ad.0
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 19:15:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796613310; x=1797218110; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zsHHwN9ksWUNLSYdTiEWmih7AJpMklLi5XVU5l9AVec=;
        b=OrwlDpGVNWgWbseBwg+wzCP6ijOJbGFctteQ5Rarj43eQDeEYoEN+2ZLufHY9UykC6
         r7LZui/nEzrGz+DSIVLOmvufcHdyO6Tf5kJwh74qZGMiBwcCoMp1lqIfIFgx9j0f1uJG
         12V9cVC4wExa/1XRAMVssEqjczB6aXlim4YuwyVeB1Y1tE+MuRx6Vd/9uLSzllDZhsmh
         uzaFe1iKCXylzye4qXqUq7R2cR/BzJ9kU8/oN42aQgvgOZwPxrJ1Vtf14uS6uJYEuFdk
         dxLoIirWzR3VONqtcVz2B7YvmozEmGHnPJPTO/QXALGOoBgX4YTwFEf+Cc5koWYag9bn
         tT2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796613310; x=1797218110;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zsHHwN9ksWUNLSYdTiEWmih7AJpMklLi5XVU5l9AVec=;
        b=Ug0w2NaqD8mDYP51ONjg2O9xRZfm6tL/8A0fbm5QNDm8Ca8y80ZLvaYFXzJx0bUieA
         WC6ysfsJ+pMix+Fax1K6B+Mveg7tajQdwWtp+s7I6pdO841QcTUrugr/wscaQcieT/fg
         aX+vl6WLxgVn2OMH6gxb/xQ9p2BP0yLIHAB8Z89e87Ja80kkUoogRkniu9rRcLfCCnJu
         h/SGGIHwmj3bWyIYxFpiaNP0HVudL0jtRIFIiOPwYVutFGonyuuEWM4AQXCpB0dfh+oS
         36keFMPlkHfRPIq8Z7/AMVs0NCKN82vyQJmNJI9K7AsvRvDVn3aWKp3+FFX0G8JNUSOz
         aYYQ==
X-Forwarded-Encrypted: i=1; AL+hErG0jevZz1wQokx5ePt+h4Rbn3g24vXI8CRqqJguc4pKPWBb/AyUGqBEuKWWjaLCeKFmTMmx7I8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYagZpgKDp3wWlZBsBwFvqS7G5z7wAGnir8bgB44f5xA2VNGXx
	IrANctYyzoG//wkHj5jQhR/lgo/tNo8Vk2lTBiGJMaJh+eC/poX+jMGH8x8OlQtw5Stw3Re6AdN
	ebcjEcA==
X-Received: from pldw19.prod.google.com ([2002:a17:902:ca13:b0:2f0:df67:1b68])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:4a83:b0:3b0:97b8:d6b7
 with SMTP id 98e67ed59e1d1-3b5e068468fmr8145423a91.42.1796613309990; Sun, 06
 Dec 2026 19:15:09 -0800 (PST)
Date: Mon,  7 Dec 2026 12:14:32 +0900
In-Reply-To: <20261207031505.1813000-1-kuniyu@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207031505.1813000-1-kuniyu@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207031505.1813000-5-kuniyu@google.com>
Subject: [PATCH v2 net-next 04/10] tcp: Call tcp_plb_update_state_upon_rto()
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

However, tcp_enter_loss() does not always correspond to an RTO
rehash:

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
2.56.1.915.g69d5ec7298-goog

