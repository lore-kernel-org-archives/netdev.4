Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796613309;
	b=vwS+0kwDCRx9v4XwNLKJzQ3w9SUSTzRQwID/gfrfW/qTJJBpVWLkxAQ5Kf6rPD3d9KSq
	 P16wVZPTNsQIarwE41Rjrt5tzHpx47qERvRSMSBUbzuqyvVmyQ32wXY29Pm7n6GvVAxd9
	 nlx9JObwm1A/litsyg4Bs9dJ90/jYWLkcPix7n0kf73pWqwdr7d/6e568JlQDi5UoV8Wv
	 564cpZ9y7tIFAk1A4oXz1n0eC64kUB1o4IAtbdZTezqz7MHBBI5aY1GjyfUqhd564HES+
	 JUjXWnIseaHo2DfYjSVukDbDH/CCzfEWy1O/6UTpigY6DAjojK3cydrvRz75r4lruOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796613309;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=7V5ZwVkiJmFZu6t+wXicjXTYgWW3GziiNFze0M9Jt3c=;
	b=pCY8s9Yc7BSAOX8ILqnTA5o9iAT2hfVGpGm7zxDASXIuTUqfrM8M0lbw6xXyFkcKla7q
	 UVWC+Xy/leZWu/fb0YS096WQLvu8SgKvt16jaayGyWCVY7Ygz4loBy8kDyOEt7FxJulfG
	 pAHrRlrMBv7dzjKm/wKTeD3Xij8GhAsM2VZIfNYnRWDU4Z3+HobkK10j6sCfUOs2IsSqQ
	 7kVeAyQmJ/FwEUD/EZKlAF3So4ScpQP6+e6pDQdHHI5h7hm0goS6OrzemwNdy3NjUp2T6
	 PQKDdrEi7xJRx22VshEsLRFj4vTbE/15NXnnftSYQbDYqjTOO2DGZ0auwzM0dvaZEuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DHGh6vYs;
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94A49606A335
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 03:15:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94A49606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DHGh6vYs
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b427e5a37dso2670515a91.2
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 19:15:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796613309; x=1797218109; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7V5ZwVkiJmFZu6t+wXicjXTYgWW3GziiNFze0M9Jt3c=;
        b=DHGh6vYs2/TYkZ2jXKuU66I/gIlETSS+gLeHRvv5kufMLnYGxr9XooDSISj8GURwpl
         1zYc3+V+ZuFLKK9urtexkFZm6xAayha8sijzYg/ZrHMsmMqr+318VOTArcKj/sCB3Mxf
         i9Hn08Td0S+nYPZ0XzLjAvcIURLrZoMosukCgeDiYUVL/moB5gzcIrySXEv41GzGOJZL
         /ZH258d/XtpJZc6GXfLs70P9XzFDaUXw9oe3KHWMBPOJ4kDywxapP7GdTJTLsaPs4Q9j
         2ixN45gkwXpJLPQnQLTAj0Hfnm4ZajhomlD3ZkCF1fT6J4DXhTZ/F69wOn/pHkUows21
         utSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796613309; x=1797218109;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7V5ZwVkiJmFZu6t+wXicjXTYgWW3GziiNFze0M9Jt3c=;
        b=p3zjYc95Sr8msvZxLPpfnfQT5HVszNo8jp7VXmrJEv0aQZKQeUMrWx4GoSn9mmKgyX
         IVbWhCKlPGyJe8W2K0qHs6H3ddL3vA3KczMwYdsYdpTzPHH18sur79SjKVSP3RDthp73
         1umn6uO3ELgKGRjd9BKI8pU4vlS/LtkWzG3mH8x2+JdIdplmNUysEAW/uPoBfO7f0W60
         BSJnGRE6jblDhIHWOSATOiYJcwdKyN54c5Wra4ihsouIF8QLyoOJHwlyPqT1C+MToU3e
         VjAwO2VAlqdGsFzCXuWrP5tjSmPcjklIWljaln7WgnCgkjTAZnPZJbcBMBRaJecLWZ+t
         9HUg==
X-Forwarded-Encrypted: i=1; AL+hErF+8p3xb93KwgR2XT2Tc4Md/AgBUdEMYNaCCFTkdPyo6Wg6nvmYgeJzXgq49RViUGFZp/IYjU8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFO0BqHaMeN2ADB2tNtc0MLJaimiWYixkQD04ALS5sbnywxO9/
	xwLRs5UUwJhtyiC8vuY78oLHIv0g8uuMN3f9X0W4+a+saZrq6WLwwaxHaAjZ0VcHrp0HtM1fZfY
	dw5urBw==
X-Received: from pjuy22.prod.google.com ([2002:a17:90a:d716:b0:3b4:1cd2:f6a])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:274d:b0:3ac:7116:434a
 with SMTP id 98e67ed59e1d1-3b5e06579bdmr8476156a91.15.1796613308652; Sun, 06
 Dec 2026 19:15:08 -0800 (PST)
Date: Mon,  7 Dec 2026 12:14:30 +0900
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
Message-ID: <20261207031505.1813000-3-kuniyu@google.com>
Subject: [PATCH v2 net-next 02/10] tcp: Don't call get_random_u32_below(0) in tcp_plb_update_state_upon_rto().
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Eric Dumazet <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>, 
	"David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>, Yuchung Cheng <ycheng@google.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, Kuniyuki Iwashima <kuni1840@gmail.com>, netdev@vger.kernel.org, 
	"Jason A. Donenfeld" <Jason@zx2c4.com>
Content-Type: text/plain; charset="UTF-8"

Even when net.ipv4.tcp_plb_suspend_rto_sec is set to 0,
tcp_plb_update_state_upon_rto() calls get_random_u32_below().

Since the cited commit, when get_random_u32_below() is called with 0,
it falls back to get_random_u32(), which results in [0, UINT_MAX].

Then, plb->pause_until is set to a random value, which is normally
cleared in tcp_plb_check_rehash() while tcp_plb_suspend_rto_sec stays
0, but can pause PLB unintentionally if the sysctl is raised later.

Let's not set pause_until when tcp_plb_suspend_rto_sec is 0.

Fixes: 7f576b2593a9 ("random: add helpers for random numbers with given floor or range")
Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
---
Cc: "Jason A. Donenfeld" <Jason@zx2c4.com>
---
 net/ipv4/tcp_plb.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/net/ipv4/tcp_plb.c b/net/ipv4/tcp_plb.c
index 0cc14cf41f8a..d101a424c444 100644
--- a/net/ipv4/tcp_plb.c
+++ b/net/ipv4/tcp_plb.c
@@ -100,8 +100,10 @@ void tcp_plb_update_state_upon_rto(struct sock *sk, struct tcp_plb_state *plb)
 		return;
 
 	pause = READ_ONCE(net->ipv4.sysctl_tcp_plb_suspend_rto_sec) * HZ;
-	pause += get_random_u32_below(pause);
-	plb->pause_until = tcp_jiffies32 + pause;
+	if (pause) {
+		pause += get_random_u32_below(pause);
+		plb->pause_until = tcp_jiffies32 + pause;
+	}
 
 	/* Reset PLB state upon RTO, since an RTO causes a sk_rethink_txhash() call
 	 * that may switch this connection to a path with completely different
-- 
2.56.1.915.g69d5ec7298-goog

