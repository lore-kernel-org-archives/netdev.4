Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785674;
	b=oZ1bxq1pRYLfKkLNF0YET/3cXOq71ywNmzQajJGfLE/WMx/vqE5C9pcBVRSyVk4VQIqp
	 1F1brpkUqPsCu+zcmdyg2NpqPsythqLrR5JzIyNoBC/aca7bnNRcqUmjC9i2Cv9bu6DV7
	 SPKJDxmf4t9AclR25AS832khCFBqtE/rSsYqp9yZ8n1OIjeCeCz+AyOv4KqkOzJrz+vnr
	 lxClHFyKNHzAelpvFrQskRHqrscHelRzUdADedh1xONyRMJNfDS5SuWHMWi0OwztiIcSD
	 AdSFGtX1eWlIiWAAoO2oMjMNyB2oeBLgSruRa4WGVJX1N5RwaRXKJ1dY0H4Mlmja8iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785674;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=zNQgKgPyjhfRSNxlS9fJSSpS5D7f5vRHxe3ycED/3Fs=;
	b=0ZvYnwH9j44CmHAZK3ykYL8oCOO0MrRenC8kIzNJ/FHPtLNpqgWMk1KouDAcjBISPXGS
	 mizCYnWuyf9QUMuAhsRROX1eJIdYCJX4QDUHEHvb27hyBI18P+CVqDT4Jmeu0TMXAUjYp
	 67FHUZ6hHnZ6ESgP7aKPYLP0Pols+XBzZOypNAG7yQZt6ekAvLtIDnSL7CgA003JvMm1E
	 f+nPJxC1NtZHxK/GT03P4ECsmEU/xEQUAxgPPdZ5ewi3LW2gYmkhi3O5ww/SidId3hFP8
	 3fa5myK82HjiKB+glWQcawixAY6NeTHYBfu0MEx5x335bpd8AQzYy1z3y7wp+in4jjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fsToW+jB;
	arc=none smtp.remote-ip=209.85.210.198
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCEC6606A696
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 03:07:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCEC6606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fsToW+jB
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8d3a6306dadso499146b3a.3
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 19:07:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796785673; x=1797390473; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zNQgKgPyjhfRSNxlS9fJSSpS5D7f5vRHxe3ycED/3Fs=;
        b=fsToW+jBzKnDPu/Q5U+FUiYNWFPO2VPd2ydxdp9M2v0FM5YB2SoOtUzqKgcOkahoJ1
         jf+xrvahE89RxzdFoQj34F/NeEmXu6ogvRSJSyL3tTYHqzX945Lsf447x6MmTSe/76qW
         EGX97NVI6jzQV4fQEsMgd1SNAT/ckELgVHumGZzSDgHEnfoI+7iZ+uqARUdOoUiL5MRc
         Ww8LXh+NSVGZZ4Lfd4AJCkgRdoemAdfu8oOKhaphTVcEbegbykgJuygVDsTVprnC0fgj
         z4JiYlz0I5YGtOBgqP8E4omMVD+TH8wFMlWPzuv90y/HpOTDg/DYFrDPm6XI69tIf/04
         BxPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785673; x=1797390473;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zNQgKgPyjhfRSNxlS9fJSSpS5D7f5vRHxe3ycED/3Fs=;
        b=qmuFqVNBvXKv+4UFy/NwSQ1ECbk7Bktyy3AgyGlHg6zgsB/2FTcllyUbZSVOrZF3uq
         YRo0T7Gi0mPKj0yjdp/17NaGfzpKxzfBdN/D6u3oSd5e0fHTZI/UVxJsc04M6x5h/Br7
         V9NK6iTTsw+Szf24OuZoI/fh+tv7wmD6t2CwXSAjn5W8M/Ehvhd8+hbWTjIAimuyQXWN
         e8gKtRo8OERRehDk5K+0YKtVWxpWCWxkFZcWyWWZL3m63YoW2+YE33k+gw0JbW5tHHac
         T/4jZtAIey8zq5xVNUSlvobYl+ZVWL5y1XiTCh89SXx0Y79sQWPlKM62nPMQMyG8RHjy
         KOKQ==
X-Forwarded-Encrypted: i=1; AL+hErFSXyE+wNcT0KGNWIezIil/X5jKqqwiJkst7KMdRgNwhSW8zcQtq9EqYpdpEqL3Yd+FLg73cco=@vger.kernel.org
X-Gm-Message-State: AB4q+uHSQrxxQu58UAqIL9nrNqGjWgaujJOAvgugBEpTHEoxEErZffqz
	yDNmtBnCxbTKIOpWd5pA1Q2JUvq1nTEWtQdQYCo4psXnx9/JVTPcnWM4YPdY9K7pGY8t/+LIm75
	J8C08HA==
X-Received: from plrf5.prod.google.com ([2002:a17:902:ab85:b0:2f0:424a:82c6])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a17:902:cf04:b0:2f3:fec6:6f04
 with SMTP id d9443c01a7336-2f42c57293fmr13266165ad.27.1796785672600; Tue, 08
 Dec 2026 19:07:52 -0800 (PST)
Date: Wed,  9 Dec 2026 12:07:22 +0900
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
Message-ID: <20261209030745.2198852-8-kuniyu@google.com>
Subject: [PATCH v3 net-next 07/10] tcp: Lower tcp_plb_suspend_rto_sec default.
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
2.56.1.987.g2ec0ab4260-goog

