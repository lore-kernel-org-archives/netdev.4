Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797562164;
	b=Qp4osuWPqTuD2U+ajfjrvespdAVFodLAIRYyPnI/P67uRZ6vutv3m8qsLftn9hnXTXXo
	 IPrdG9OQgp0/ypk46eQd2ov45Cm+0wfUUdOzD2Og+mdsvIl8yxB2EFXg4lmJLRViWR9Bt
	 KRUSjcAopK8DFT8Mvx5TO7TPttoRCycmiNTg6xB7h074CF3jyMHPsS6c9edBSDLy35nfh
	 Tdw5EO275JaZAd4Ln1jitn/1GCjLbmdQ15TLyenMO9DIwDNlj6Pkr2ure0Ibr++8sbVhQ
	 Mm6XZrntac8/zij8f7BHBFuiodGJTRukT7krrn90NlkvxpW3iW4yxqs9Gr7kq5hn4pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797562164;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=YK0AYNbQ6MYFAzj3a6/EWQEAt6ZA5zMbds7/E4toFOA=;
	b=iQgGNYEzTyPJx8qbcgZX7vlV75WvU8XQopAZG7T3QNxrt95GloVk6kWamrEhyxaohvbq
	 ffEp0P1Bwvjv7FWQ18gnJAzjtqfNIhF5MOooNfUnih9QbTSI8tAFfsYrVWn55iwFhggsF
	 rrPHB6jgsEgzMN7hWX3ewTR77Ks3NOWe/QAW7/0fAWpN9hDQkF16pGnNte3qZ5hA3rc6q
	 VBR1Pj+d6VhHDoQOCS3pSfMWna8BivaUjB4CV1co3ClukZyY02Y/oZvsDXMeiVdQ3te/d
	 eG5tyxz8//3Et8nfb0vJ2U1wJxjRc7lQ6OyWeHny8MuUxqCEFcKvpEOiYlIDJ4kcXsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PCD0Gj9M;
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C68FE606A337
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 02:49:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C68FE606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PCD0Gj9M
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b959e3574aso1157194a91.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 18:49:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797562163; x=1798166963; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YK0AYNbQ6MYFAzj3a6/EWQEAt6ZA5zMbds7/E4toFOA=;
        b=PCD0Gj9MAtnMPtdkSO9zV3aVXd4LeazH7d8igwc1Gy0n7IZ4El/2o1Wo/u5RPSf0hd
         JP/zhyCg0b7PywP9uzm7ws6EBK2xuO7eyLguIZI5y6c0Qpqz3A66N3hDNGeQVRPA9pSl
         UccEvaGT6ZXNxC9zSlq8VVfiMkxUxhI7B5cQI1quLEy9h8aBrFTJ7vlhq+N8CoFInaTi
         4HlYbTKbAhzdMd+Tx8+Ugn3e1J026LlgKAxJdX+EsDLzp/A2CtnFBrvYo1KdFzSl4629
         /ExSqqW1knfCoxrHO+DDSiPFCN+4V+HLqjiRzPdL2FN/qtZ2H8sbP0GCIkNCoGpF7yu5
         bJCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797562163; x=1798166963;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YK0AYNbQ6MYFAzj3a6/EWQEAt6ZA5zMbds7/E4toFOA=;
        b=iGZDgdyI7EdTMBL7CxdOjvRwMAKuUEMjT3+HQEecWW32Q0t0uqaxJR+Cw+efzfhqHp
         8XV/OiSu0Lso+Xn4UX3u3BgjhiULedCux910tHAaJhr/NBhpnJ50Uk4TbPV/xMi9otNF
         o8AR2y7rtMzaEP6fzICOCEoX92uZS9xzoGLQFc7+3R/dnqvqyqqzIcP6Rg6Fhp10ly6C
         5ebWhYEYe3QDni5li6KhzdzJXKM6nkEluAXaORcOdSqVk/2pDbsNn1oX/L67Pj2yyrMC
         q5xuMkAYI04jrKCd6d3xhP7QjQyuYcDrp0ccoufFa9ubX/h8jqVHT79Jgag4KvAjGmFF
         ixyA==
X-Forwarded-Encrypted: i=1; AL+hErF2wxGLf4vduyrIb6VWQut1LtN6qLwsrVowkkbVMk8iUMz/HYkvc0zXrmE9Zuqr/CtUgDXcYMw=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9FenRtb0bbuLLooQwWu3CZ2+q2SszGVuyt4Z1aDy16yVoQuZ0
	YHDCZWHQaQhjv9hxSKoc6a4YMgToQIwOfPcVg+pf93zte09SCwHYye6VOuEpNQ6jIeWoulwA9s1
	46nJqAw==
X-Received: from pjyq13.prod.google.com ([2002:a17:90a:e08d:b0:3b9:13bf:2e87])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:55cb:b0:3b8:b72f:440
 with SMTP id 98e67ed59e1d1-3b97013df55mr3026900a91.13.1797562163010; Thu, 17
 Dec 2026 18:49:23 -0800 (PST)
Date: Fri, 18 Dec 2026 11:48:31 +0900
In-Reply-To: <20261218024919.1313996-1-kuniyu@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261218024919.1313996-1-kuniyu@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218024919.1313996-3-kuniyu@google.com>
Subject: [PATCH v2 net-next 2/6] tcp: Forbid SO_REUSEPORT after listen() or
 with reuseport group.
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Eric Dumazet <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>, 
	"David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>, Kalash Nainwal <kalash@nexthop.ai>, 
	Kuniyuki Iwashima <kuniyu@google.com>, Kuniyuki Iwashima <kuni1840@gmail.com>, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

SO_REUSEPORT can be toggled at any time even after listen() or
attaching a reuseport group, and then sk->sk_reuseport and
sk->sk_reuseport_cb can diverge.

While inet_hash() and inet6?_lookup_reuseport() check
sk->sk_reuseport, inet_unhash() checks sk->sk_reuseport_cb.

In addition, the following patches will sort reuseport listeners
in lhash2 using sk->sk_reuseport_cb whenever sk->sk_reuseport is
set, which relies on the two staying in sync.

Let's forbid flipping SO_REUSEPORT for TCP when sk->sk_state is
TCP_LISTEN or sk->sk_reuseport_cb is non-zero.

In the following case, a socket can have sk->sk_reuseport_cb
even when sk->sk_state is not TCP_LISTEN:

 * setsockopt(SO_REUSEPORT) -> bind() with port == 0 -> listen()
   -> shutdown() with net.ipv4.tcp_migrate_req=1

 * setsockopt(SO_ATTACH_REUSEPORT_EBPF or _CBPF) before bind()

Note that UDP/SCTP/SMC have the same problem and will need
similar fixes.

Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
---
v2: Limit flipping only after listen() instead of bind()

not intended for stable fix since this is uAPI change.
---
 net/core/sock.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/core/sock.c b/net/core/sock.c
index 3dbb240db536..61d725bf094e 100644
--- a/net/core/sock.c
+++ b/net/core/sock.c
@@ -1299,6 +1299,10 @@ int sk_setsockopt(struct sock *sk, int level, int optname,
 	case SO_REUSEPORT:
 		if (valbool && !sk_is_inet(sk))
 			ret = -EOPNOTSUPP;
+		else if (sk_is_tcp(sk) && valbool ^ sk->sk_reuseport &&
+			 (sk->sk_state == TCP_LISTEN ||
+			  rcu_access_pointer(sk->sk_reuseport_cb)))
+			ret = -EBUSY;
 		else
 			sk->sk_reuseport = valbool;
 		break;
-- 
2.98.0.rc1.299.g237ac43ce3-goog

