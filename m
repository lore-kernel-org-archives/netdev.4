Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797562164;
	b=y6HGCl+p/s/JLLffStiwzNSlPs36E0P0AdWMxIHPEqeZn5csXgttt6dMQgzurb0Xenuc
	 jsq/Vdiv7dBkSj4woG2CEGIrj/sx2NsfqyAjVI8WhimitDjjALyX3oESmkoaI2OFgkvua
	 Ib/eKjXHBD/hrIkPJoWJt/zQ7Pd6oPFKfGlZsa++/qnM5q3rCIgJezjD5tr7GB1ftyEFw
	 WQlPmKwxKYGzVzh9NwQejyJDxm/F+rGXUrZfCUIfbosxl3k8sLbVDPxmqU5YgzHVBXD21
	 GfFPVI4BWNx66oAT3mCqXQilTzq1GILnEA9DTOkXIX9VVgx+itZVl2ZHuUbMQ//hxug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797562164;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=sLzmioOKH4L10SaSbGkAo4LIhxa9K6F92UlBnuLmeh0=;
	b=JRkL3OTEEv8d643VsXbFmde2mVKk6eHSJen4LO0oLxmko8fagd/oQElpGi7cKAtHmJWt
	 jrGFV6pFqx+SK2sn9JRH30XDGe2PWnPXxMAWUdsbPlfX0AdAmKwRDv5y+BYlp7GXbEGNP
	 dfDmKhiH5luA9tJQQvlerhXkRvilg5L/Q53uyQfi2NQbtSLGVSTjCbeMly+S8PUTDP+UD
	 KxxG0WbFPVSGXZoW60MO2x0VJkB5iTzhe+ul6x2tEjosuiO6T77vsZB8KzgxPJxNzNJSI
	 q7JIIABXrxx4oo2vUdbeaAOOPO476z56/u6SjLOruK8/AS3DMZy1xBDRsrCvUTx+QYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=D5gjrG0r;
	arc=none smtp.remote-ip=209.85.214.198
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3832A606A32E
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 02:49:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3832A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=D5gjrG0r
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f03a137f6aso14202765ad.3
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 18:49:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797562162; x=1798166962; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sLzmioOKH4L10SaSbGkAo4LIhxa9K6F92UlBnuLmeh0=;
        b=D5gjrG0rid6kIJOuV8s/X0IHjl8taRetyRkKIXvy7PUMIC5VVG5X2h1zUatNuyJ8Fj
         q/XPwcyKtDfQ67QNVJwmmWb9fGIzfvJwJnKV2WO2bHBKBHrUrpJAh8dvJ7Q+K5HVooc0
         kmNrSBsSP4ZHR5pQY7YC+fudlUUddDt4rDEXH2vUC4IvxdLPpDOp7lV2kmM2PgMMZGg9
         slNkIs0VNty8GPdkrzTa+/0zUd19gwKufHDhQB5FfwbQx2MQj6VrSfFewBD6cmipk0+5
         oCouPmOc7MuzqrL5Y4E6qvoEycLLxof6ltfK9/dqwyzugrG29OZIRarb1JInCDC/cEPa
         TZ0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797562162; x=1798166962;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sLzmioOKH4L10SaSbGkAo4LIhxa9K6F92UlBnuLmeh0=;
        b=uN6tM0yI4xYZB4cljCx7L5qAdGT1oExzMGqaVMFEidzTxGaYZaGjYhDXINZ+8o6S2j
         goY/UYM3Gqf+2FIKVKva0n+SE0BQNwyJCghZr7O56SabafSWaUm5S079mtLhTUY4drhc
         JwP/KzVT4WAaKsHC4R0pZKF9zvsm4/qPkc99UWg7wH820tI3RAueBFuJN1UiiCVfRqWc
         2Y1oAs7r8hr5f0v4iXckDwZNdF/TjoDwff4CI8IlQWULzTChQ/3MeUOpwLINT6VATjG1
         y0k8Hev5rKqo5iVs49lkuF46F61bALtSz7JsT/3mHI8H76h0YRutghgCzgzxeozbcjt8
         606w==
X-Forwarded-Encrypted: i=1; AL+hErE6m1wtU3q/FftKdsk6scqc+6RO4LqxKKkSxBbbqJ9aWtIeLlzKZJKQoiFqkcjYvTBrmFuvpX0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFsO4r2xb0y0HljpKXtkDeZo84qGG7wv6r0mfUjagkvPkUXo0y6
	RVqbUVksNkZ2vzp/fAzGaje/WM9Ji19Oel9enmrr7sBocvLa+wHSXULiG546clvvOJEjx9Hklao
	xZb8cCw==
X-Received: from pldc5.prod.google.com ([2002:a17:902:d985:b0:2f5:25b0:2512])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a17:903:1a87:b0:2ef:e680:4a02
 with SMTP id d9443c01a7336-2f5492c5861mr35330305ad.61.1797562162342; Thu, 17
 Dec 2026 18:49:22 -0800 (PST)
Date: Fri, 18 Dec 2026 11:48:30 +0900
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
Message-ID: <20261218024919.1313996-2-kuniyu@google.com>
Subject: [PATCH v2 net-next 1/6] selftest: bpf: Don't flip SO_REUSEPORT for listener.
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Eric Dumazet <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>, 
	"David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>, Kalash Nainwal <kalash@nexthop.ai>, 
	Kuniyuki Iwashima <kuniyu@google.com>, Kuniyuki Iwashima <kuni1840@gmail.com>, netdev@vger.kernel.org, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

setget_sockopt.c flips SO_REUSEPORT from SOCK_OPS hooks, where a
socket is already bound.

We will forbid changing it once the socket starts listen()ing or
belongs to a reuseport group because it is known to confuse listen()
conflict logic for a long time.

Let's skip SO_REUSEPORT flipping for listener in setget_sockopt.c.

Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
---
v2: Limit change to after listen() instead of bind()

Cc: Alexei Starovoitov <ast@kernel.org>
Cc: Daniel Borkmann <daniel@iogearbox.net>
Cc: Andrii Nakryiko <andrii@kernel.org>
Cc: Eduard Zingerman <eddyz87@gmail.com>
Cc: Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: Martin KaFai Lau <martin.lau@linux.dev>
Cc: bpf@vger.kernel.org
---
 tools/testing/selftests/bpf/progs/setget_sockopt.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/tools/testing/selftests/bpf/progs/setget_sockopt.c b/tools/testing/selftests/bpf/progs/setget_sockopt.c
index 95e6a337ab71..c72cf61e0497 100644
--- a/tools/testing/selftests/bpf/progs/setget_sockopt.c
+++ b/tools/testing/selftests/bpf/progs/setget_sockopt.c
@@ -104,6 +104,9 @@ static int bpf_test_sockopt_flip(void *ctx, struct sock *sk,
 	if (opt == SO_TXREHASH && !sk_is_tcp(sk))
 		return 0;
 
+	if (opt == SO_REUSEPORT && sk->sk_state == TCP_LISTEN)
+		return 0;
+
 	if (bpf_getsockopt(ctx, level, opt, &old, sizeof(old)))
 		return 1;
 	/* kernel initialized txrehash to 255 */
-- 
2.98.0.rc1.299.g237ac43ce3-goog

