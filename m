Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796613313;
	b=wa9/Xv1E7KpQUveLso52UQiygYWM9WZie5N7U4EvcW/NCnKAGbWe7cMcpq4ao5L8vu5w
	 rQvFU6lVxQqqUUg2qfkUQgSlxLRLGLPCZ1PzJc58XTO4sR3DjWkW39vahfiEYW9n1GqHa
	 TWtm1o15o7R77srX5JxU4LM2+tX3hwBPJEGWs32ICJN385wNBIItsITfrc9105UzWrPFK
	 EsU+dC7MoJaqxQyuBDtkDso/77qjV4u3+bFkqLWZQ94tMXu0+zVvgaL1CeO7OEDY6dX4n
	 5I3FpTKMdiW0jwT+WG28dip6tqC7VpfJAy8GIvQuholKFJ1YtOaeCWwueTdHwcsRoEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796613313;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=bKBtyzDYL2cv3kO8MrmGKab/YlxQPfobWVJXJjAedpA=;
	b=K6R3R/ZgKvIkPJYkzwvANH8ddepWtrw4rJfG3QCiRXlWJ+xbl780xb8HaijuMIEYdhHr
	 zxEjepsY0cu8iAXRpMDb+fONojqFIEbQ96P3R/hxh3h1p2nyKbY1gUOE+zup2L0TCDAqE
	 MZWGKdbzqblUjxDYPbBy39ceyrW4rnE6B6A6BkehK07N7/SU3lfnMpZBv0gmZvZUL6mxK
	 IP+MtubS2sjiYntRy3xoy+3eUQ6gSBLRMrnobsz1kjmBDKX2KuFHZYu//aTtbiZgZb3tj
	 MEEUbyv6T+JNZMquBhfEt+LxCWDNoeg9K0fUKbgy8bI6wnwwaeVUAstQk1te79ZUigg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mHN2cJi9;
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8538606A32F
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 03:15:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8538606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mHN2cJi9
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b57ee0749fso2478288a91.1
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 19:15:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796613312; x=1797218112; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bKBtyzDYL2cv3kO8MrmGKab/YlxQPfobWVJXJjAedpA=;
        b=mHN2cJi9f17DhK95amzw/yEJM4FGzavxiDOMp8hNOzm+VBCrJQwjtzmGUKoISG1B0n
         3H2+6GU6YMqBHbBHmRu1Hc8H8QXQzDjXu9zCLczSohndIDE6aZM7edzdGqkxeo9/bAmZ
         SUtWFFNpnAtomK+zuVcGD/3CdCZUAY7IiH7pFLqberjlRwo5Pv/rk3anNpebJz1cJ+HQ
         Pb3d54Hr5JOu5nQxlwKppdmAMxarJaQXdfUz+Yjh/KvIlwR9+4HSan9L7EaBgPqYOfzV
         z/umFI4/zyuEG0TXDCYyrdC9/sVVfAETjsp3F6kN5Bb38uI/l1qiyzJB5ozmTqCyoHah
         PBnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796613312; x=1797218112;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bKBtyzDYL2cv3kO8MrmGKab/YlxQPfobWVJXJjAedpA=;
        b=zMJgPJlAHxNa8p5OlR56p7zakePYE0igQP5UOl05j3+Hot64lTh4hqkJhkYrYalu8g
         SRg/6/cUmcHyZytVvmFaoik3gD7BqtGsOoXDOYtjlUq7UW36k1NYK4ujoxuyCUejG/z2
         X/4+kv9S28c/KR7t4CjqXk5PJz/GM/5GZoSRmPO6cp7OL5svsgPyTZyq2VKwO47cTP20
         YHmRF5nak5tyU1zDi0nMyDo4iIQmzu1txBfZAIe4rHfpJkZ2INNE/RsGBY1rjvzS6M5c
         Qbiu6WB2fOWIKEjdhqIXhzshJ1no4dcbaYa7EMSDswE8SLtYfH1WNHTW2VEeTGL1x0kt
         Z8/w==
X-Forwarded-Encrypted: i=1; AL+hErF5rzs3j0+PksX+PyoGOwKXA7/hPwam1FGNRarU3eTSn3+BeE39KeVBk00dY1XzaHx6ZW0g9TE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHd17SD8PjurXW7uwP4VTFu1ovzKKotWXs0UyTwWbAFiE8Ycw6Y
	t8FJDnjC/yG/CHWAm+a2qBNWEEwxCW9roU7jXhXTE7IwW9+/+O1trWbTAeqH2KL2Y4uFvcKcLx0
	XOG+3Xw==
X-Received: from pfbhk6.prod.google.com ([2002:a05:6a00:8786:b0:8e1:5252:24b0])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:3c04:b0:3b0:9fbf:894c
 with SMTP id 98e67ed59e1d1-3b5e05d62d1mr8384895a91.17.1796613312024; Sun, 06
 Dec 2026 19:15:12 -0800 (PST)
Date: Mon,  7 Dec 2026 12:14:35 +0900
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
Message-ID: <20261207031505.1813000-8-kuniyu@google.com>
Subject: [PATCH v2 net-next 07/10] tcp: Lower tcp_plb_suspend_rto_sec default.
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Eric Dumazet <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>, 
	"David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>, Yuchung Cheng <ycheng@google.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, Kuniyuki Iwashima <kuni1840@gmail.com>, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

tcp_plb_suspend_rto_sec specifies the base duration to suspend
PLB repathing after an RTO triggers a rehash, pausing PLB for a
random duration in [1x, 2x) of this value.  Currently, it defaults
to 60, suspending PLB for 60 - 120 seconds.

ECN-PLB normally detects congestion via ECN before an RTO occurs,
so stopping PLB upon RTO rarely becomes an issue.  However, even
under ECN-PLB, 60 - 120 seconds is unnecessarily long and lowers
fairness when occasional RTOs happen.

Moreover, Generic PLB introduced by the next patch runs alongside
occasional tail-drop and probe-induced RTOs, where suspending PLB
for 60 - 120 seconds effectively disables it.

On the other hand, setting tcp_plb_suspend_rto_sec to 0 allows
flows rescued off a blackholed link by an RTO to be immediately
rehashed back onto the dead path upon subsequent congestion or
probe losses.

A 5-second base duration (5 - 10 second pause) keeps both ECN-PLB
and Generic PLB responsive without causing immediate re-entry
thrashing onto blackholed links.

Let's lower the default value to 5.

Note that the link-repair-time guidance in ip-sysctl.rst is also
removed, as this setting balances blackhole cooldown against PLB
responsiveness rather than link repair time.

Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
---
 Documentation/networking/ip-sysctl.rst | 5 ++---
 net/ipv4/tcp_ipv4.c                    | 2 +-
 2 files changed, 3 insertions(+), 4 deletions(-)

diff --git a/Documentation/networking/ip-sysctl.rst b/Documentation/networking/ip-sysctl.rst
index 55e7c723d1e6..17e0d1ea08d8 100644
--- a/Documentation/networking/ip-sysctl.rst
+++ b/Documentation/networking/ip-sysctl.rst
@@ -1413,12 +1413,11 @@ tcp_plb_suspend_rto_sec - INTEGER
 	having PLB repath onto a connectivity "black hole", after an RTO triggers
 	a rehash, a TCP connection suspends PLB repathing for a random duration
 	between 1x and 2x of this parameter. Randomness is added to avoid
-	concurrent rehashing of multiple TCP connections. This should be set
-	corresponding to the amount of time it takes to repair a failed link.
+	concurrent rehashing of multiple TCP connections.
 
 	Possible Values: 0 - 255
 
-	Default: 60
+	Default: 5
 
 tcp_plb_cong_thresh - INTEGER
 	Fraction of packets marked with congestion over a round (RTT) to
diff --git a/net/ipv4/tcp_ipv4.c b/net/ipv4/tcp_ipv4.c
index 991fb249323e..c1d2acb8b7b4 100644
--- a/net/ipv4/tcp_ipv4.c
+++ b/net/ipv4/tcp_ipv4.c
@@ -3531,7 +3531,7 @@ static int __net_init tcp_sk_init(struct net *net)
 	net->ipv4.sysctl_tcp_plb_enabled = 0; /* Disabled by default */
 	net->ipv4.sysctl_tcp_plb_idle_rehash_rounds = 3;
 	net->ipv4.sysctl_tcp_plb_rehash_rounds = 12;
-	net->ipv4.sysctl_tcp_plb_suspend_rto_sec = 60;
+	net->ipv4.sysctl_tcp_plb_suspend_rto_sec = 5;
 	/* Default congestion threshold for PLB to mark a round is 50% */
 	net->ipv4.sysctl_tcp_plb_cong_thresh = (1 << TCP_PLB_SCALE) / 2;
 
-- 
2.56.1.915.g69d5ec7298-goog

