Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796613309;
	b=B03GI/iGdL89WaWS+kUxP9+zAOhNRPjJugZAAYmNd/XQ2WVDVJTWKoMFZWudrfS9i7aD
	 qJCcrGaS90bLkmTMzjs1slu0QtAR5WlxBcsWptFVjuEOfvJSqcR4GFykq8ZMZmZKYfAzh
	 skr00c/mSTDmuoAH1c0wStMl6Q/wknsMHU1ePHxJ3dIe5+9VTjxUWd0/QHzrJ01IbD0dV
	 sZosps7Ke86nXpF1azYyNsjWM7d+mfvBhCLd57dMNLSfpQEnsI83XGZUonG4/UbgbvNzI
	 AWFbz6S1IwRKC2AQOwslDoTXpPILJFR+g9naqG8DJskQVc4vBIJeE74wLyXbQyWS7Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796613309;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=UfzXCJlv9kORUCWWLV4ne5feu7/bEug4hZGQ21hNHDY=;
	b=4/vKxVZltdW6SRE7nUuVpPmtnji6lInflVaVsjCRRcHG3TYWaI46eRL1HOmLjYdqwq4T
	 jGOsmmxqGjDQEjkfCA31Rb2tQEuYk+SvZscHwUjFsJQLoloj180MlwOHR1rZE7VBjvpJU
	 uZf82nFQ4srPym/L14rvSSqpoj71EpJPx+omSPZ9q+HEQiPbxlAXum5eY2Q5Yy45s/AoB
	 I/pC5P33PiEJ/g4XjNn2TXChUH6LpSM4QMLhCkrcEA5WhhKl2CeUNlSnPrx67v9t49WL+
	 YGdgkltLctD8W3C/gFRvIYjdDDqvwy0eE5kD+jWMS1fHVEbf19BUFvOYQtoAXIFmeqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DjvMSoKS;
	arc=none smtp.remote-ip=209.85.214.199
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7972606A321
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 03:15:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7972606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DjvMSoKS
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f1a5506329so25440095ad.0
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 19:15:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796613308; x=1797218108; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UfzXCJlv9kORUCWWLV4ne5feu7/bEug4hZGQ21hNHDY=;
        b=DjvMSoKS68k8LVhHA3zyQbLxO2zs8L2ULbOX6qcGJdK8+6PZYNMXs04h8kDiBaG6Kk
         Q3TCedZ7M7PJaqMF6OAetcADN2y7XbHnss0u3oRRIE3mH0ROtoDT9ii6e7lgTDnyPWig
         RsevXeM+3doX7MOGDMlzodwcdziKPPsIHnKPdHm+BBc7AwqjWAJWjHH/NMli3hqB06gw
         033Ad8Smxi28rpaUxBtLO2hPzNfg+WakKBGTGjJk289jO0FE/ro6ID5MUhE5BYAsHp03
         UpPx0qfmTpzAwYDeVIdDi+TD5uqbQjLDmuZsY7pYTpgr4j7KhVoD8Jvfn7SyMMMCpXFi
         vq+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796613308; x=1797218108;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UfzXCJlv9kORUCWWLV4ne5feu7/bEug4hZGQ21hNHDY=;
        b=yi5CgVtP9wuuHUVLLElLYzdW3F33qN2iWhT8E5bvkiDZikv9qHroGLRNrVAQ+pBSRc
         mhYYk7mBMbvId7164asUC/Ggxno+/KFSSPc7u+MxnWcsSTd7fpsTTKzjvYzU4GvmEruf
         bdu+JJnrCps2A1QUteXJRUctLkswB4d9mnj+aCVYdR4UO5QNsBTkeS8d9x6id23Z/JBA
         MSXdh6pgLKgYbgnqcAWH/dOLSRDtb+zl4R4PGd0+hgG0D3EKDhaagyrocIpsr5qTT527
         DyAFzZsK4sy+dggNaJsKpyg7SyfPi3TjUuDTwL4PVNnBD+lkBF03skJ5yyAqtx+1w8UC
         eE4g==
X-Forwarded-Encrypted: i=1; AL+hErGY97duB+K9GDQQx8IYhWZu6RK2QpXm61joDgoLictvUs3Y5PG9jxY6/MgHX+InKAT9eplVWbQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGgen/f3Kf6DJxPD9R8wkk6nfQN0aiCJvuMUQ/Wte+RgEItyTAS
	RnGE8Sidpf/2om7/939WMyfAF6af/EmUs2cZuSDDKBQyArjagZpEJCWMiJBeJ/9iHml/gz8TMpk
	pCSzKAQ==
X-Received: from plbkn14.prod.google.com ([2002:a17:903:78e:b0:2f1:2b20:eac4])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a17:902:ea04:b0:2e5:457d:6c20
 with SMTP id d9443c01a7336-2f19717f470mr99129835ad.23.1796613308024; Sun, 06
 Dec 2026 19:15:08 -0800 (PST)
Date: Mon,  7 Dec 2026 12:14:29 +0900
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
Message-ID: <20261207031505.1813000-2-kuniyu@google.com>
Subject: [PATCH v2 net-next 01/10] tcp: Return early when tcp_plb_check_rehash()
 does not rehash a flow.
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Eric Dumazet <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>, 
	"David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>, Yuchung Cheng <ycheng@google.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, Kuniyuki Iwashima <kuni1840@gmail.com>, netdev@vger.kernel.org, 
	Mubashir Adnan Qureshi <mubashirq@google.com>
Content-Type: text/plain; charset="UTF-8"

LINUX_MIB_TCPDUPLICATEDATAREHASH and LINUX_MIB_TCPTIMEOUTREHASH
are incremented only when a flow is actually rehashed and
__sk_rethink_txhash_reset_dst() returns true.

OTOH, even when it returns false, tcp_plb_check_rehash() resets
plb->consec_cong_rounds and increments LINUX_MIB_TCPPLBREHASH
and tp->plb_rehash.

Let's do nothing when __sk_rethink_txhash_reset_dst() returns
false in tcp_plb_check_rehash().

Fixes: 1a91bb7c3ebf ("tcp: add PLB functionality for TCP")
Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
---
Cc: Mubashir Adnan Qureshi <mubashirq@google.com>
---
 net/ipv4/tcp_plb.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/ipv4/tcp_plb.c b/net/ipv4/tcp_plb.c
index bcc2f0add6af..0cc14cf41f8a 100644
--- a/net/ipv4/tcp_plb.c
+++ b/net/ipv4/tcp_plb.c
@@ -78,7 +78,9 @@ void tcp_plb_check_rehash(struct sock *sk, struct tcp_plb_state *plb)
 	if (plb->pause_until)
 		return;
 
-	__sk_rethink_txhash_reset_dst(sk);
+	if (!__sk_rethink_txhash_reset_dst(sk))
+		return;
+
 	plb->consec_cong_rounds = 0;
 	WRITE_ONCE(tcp_sk(sk)->plb_rehash, tcp_sk(sk)->plb_rehash + 1);
 	NET_INC_STATS(sock_net(sk), LINUX_MIB_TCPPLBREHASH);
-- 
2.56.1.915.g69d5ec7298-goog

