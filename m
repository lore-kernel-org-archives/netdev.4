Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374569;
	b=gDSpu5OZh0hDE/6wu5RsLNWRpgQSafQZWK487HWdapjfeZA8XNTArAowva6AxsWmDNOV
	 la1t9oHnPxNeFoT1kuHP+BJFNPwMArrLFsQP9Z+lu4Vnzd8l/xwXWYnJQH2kN6bDEINxQ
	 b0Of0QXageAsDcmVZNHA8BZ9viJ55SSy95ZMjto6uHAxTt1/fZKGM9ElqVICAAVypHWVt
	 pZ59SakNU0Nwbg0H8eOXRxH07HWBdV+AMDQ6isMcNQtOHuahkAfU6V3p3yIHRwp1Ef/gn
	 ke9LSUG2cYz8TSjQvUUN3VX4DKJ3/jOBSHidAXptFvAO546ONk4lrcF7vpg1xKZYkHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374569;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=UfzXCJlv9kORUCWWLV4ne5feu7/bEug4hZGQ21hNHDY=;
	b=QGktRm7sZa7RD7FMVr7jn7nU5HZ3zLHuOi71m6cj4u9uzVl9gP+RtWS5YLB4xzfOLw8x
	 owmeXIlv1lEVxslU+DvVD6cUVboboVDPA5rxcrX5tXPkTp5Q94Fm5YvxNoOl6tSRweYU8
	 HkbAhRVhDEOZ+wWYxY8PJf+jYDqGqm7MBbSklFE6sUeszP9bac0UIX9vO14Av31sF3FOV
	 wFSOzZxcZlzGrPMW0mKfYlbSyjErTg1M5Y0k1PVdc8rvb8V+lDppREziJjNJt72J4Gr8i
	 fwk+PcsNFk+UqpQLkzjod32VA+Dd+GP1fGGCgyIqCvezW5nTi6gR43q9aTvnsBzrAJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CJMtXgw1;
	arc=none smtp.remote-ip=209.85.215.200
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C895606A32F
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 08:56:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C895606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CJMtXgw1
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cdb869327e7so463188a12.0
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 00:56:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796374568; x=1796979368; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UfzXCJlv9kORUCWWLV4ne5feu7/bEug4hZGQ21hNHDY=;
        b=CJMtXgw1lUdHyi85MybbKgmq1P7pPoTi8XTvthpSqNzrgh7/v9UYHCixxFjckROlYg
         mlBcSKR/cPSNzleFAJBGKELAFL9l3ERrHdukA3Qr9Kfrvtdbf2tbSrky52yhpeA2oOB+
         2CCHV2mozwC2ep5E8QU/Q28eAM0uDZkZkp+4OibA3w3oyPxx30SO0frsJZPbysk6jaqz
         Bofg9QCjkPo9BlcIgUKZOr8MgQjP5CPAlonxYg4YnP4tbIuW2iERVGSd2kf8UMc3z/Zd
         /OdF395xuxQTRYZvd1E8e0hICYAv8JZ5wAiHC/CPu0bcvpbfpkgbQ2SRKz6gf4jRRdYY
         Yypg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374568; x=1796979368;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UfzXCJlv9kORUCWWLV4ne5feu7/bEug4hZGQ21hNHDY=;
        b=MbIQKQBX5nHDp9e6k42ShPk0Isx+/UGTK7WgKn4HIUXFqYPOCVp9ki0+li5ZLtVceU
         Z1nPrUxN805PXhFaamCN4rLv6ZbXe6vheFNIo0K1usE4lLDjj/tA8DGyk1eBmbGxZKsE
         mA/uvXcYSJIc46bW9vc3V9WXAEF7Rcppa62OK8CYSmC62ajd7pKUAnNUYE97XwD9glLv
         w5JjTj2nThRqOIvx/Nu6jaBl8jOiVEdDAKv54Rnua8On6uDt/GCYXq5wbbc0eX3mHMpS
         Hdd/qKuJuOjEfIhhlRLkGucfMpZLPTJ/pryzhsVLFLnKlvPbTfs2yNyBl1Ut4FwpONnZ
         eMpg==
X-Forwarded-Encrypted: i=1; AL+hErFbuEWjiLlFhRTjzu21YkXTREcNapt7vZnkZ7NYosUq7VnLfSSXrambNIfsXE7ni+Yu7TJvPRs=@vger.kernel.org
X-Gm-Message-State: APuU4Z92iCPhK1xN0iQ8q4ufTklTS9do4O7XploTctcMkMFzXUPfigV3
	ozGNRVkv7kHJh0Tp+0jlKvd2UXUsnkL+vYk3BVHcGrSqn9dRUr786EJYNPyvxEr57UNmzue7Lbd
	u1vK3HA==
X-Received: from pgfd20-n2.prod.google.com ([2002:a05:6a02:6554:20b0:cd8:c4be:4fc3])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6372:458e:b0:3f9:3f64:9b95
 with SMTP id adf61e73a8af0-4155ef1541cmr1562684637.8.1796374568303; Fri, 04
 Dec 2026 00:56:08 -0800 (PST)
Date: Fri,  4 Dec 2026 17:54:31 +0900
In-Reply-To: <20261204085551.1518105-1-kuniyu@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261204085551.1518105-1-kuniyu@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261204085551.1518105-2-kuniyu@google.com>
Subject: [PATCH v1 net-next 01/10] tcp: Return early when tcp_plb_check_rehash()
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

