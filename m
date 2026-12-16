Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797406093;
	b=2LJGFhzPy8jIK8tTcKnD/NQA2tmeMKqhyVscAJCmVEAiLlTY4Fzs4kD2x86EsDmiX944
	 y01/2FfdCwYspADda30lUxkukF3ZS0cwSg49RBSjVSSJG0W4j8xAJ7VAqRs9QX2J0aSk5
	 MKBGVqadVDZqqFkD6Crz6XJsmCqDlKDb7qpktZXJhBiejN6gEsdzegpVk+mFK+IBCUJyx
	 f7YSyBOxlaidg3hz7ofEmtKUJ1tQq+ZGCC5Yn/mHuRnSjY8nUSXS1MBvziWRajpYUzR2D
	 S7eK2aumc4ieruoECd7l/g/WkPndhfmyrpmcaOA1kLnnnDBJK7nYgiEIPe6cVsUq2rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797406093;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=hELqR5qhgl0JKXITcxP7RtlocwLwEASZkqhQj88GcBM=;
	b=KzH6XanMQe4UuPO/3286xuaj39Kjv90fQYnO0Ha8YiPWcI08YZFgSORxhvha6Yf8JCDq
	 rCOqAJNxEAAxIIqgigFFT0D3yVDKgzc1fiwyZo9tuMqc75W0oeV47dzZRmya6gUEhdCfp
	 STXUUXvqh/8tHjHS7LuFHQN2uzwvaUWPJ+5xb1OGOVD9JeY1MAClq7G8XXNeMJMithC0U
	 dors3Bct02TSuBCVgoWEdeFQePeJXEArBkDpHuWDqG+bxfa7Dhj+qNd3g6Pnp+YAaz8F5
	 bI3WshFKT8mwnbtxzuTF3lKsfVecNSnV/4/MlggJjp9PUGWXxOExA81Eh2UvatAsX0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CkmMZfpY;
	arc=none smtp.remote-ip=209.85.215.198
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8123606A32F
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 07:28:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8123606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CkmMZfpY
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cdb8e8bccdeso811206a12.0
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 23:28:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797406092; x=1798010892; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hELqR5qhgl0JKXITcxP7RtlocwLwEASZkqhQj88GcBM=;
        b=CkmMZfpYQyd08LrcryWHlbYS/8lO1MBvfXh7/qrttbpfaGxLiS3aaBeorbT+QYwp3w
         7utHxDJu3u2+kIcqq8f+fN6ShQaYmvCB2ssNCVRTd5i6ZHvmlFHAcDtRVSOfmS/YCEpz
         W/ozJyBrb4pAadS2JN3G0LHNl/oBJpXylKVnkiyN6Grrn7EAzbtY+HXTjTNyqt0HUO5y
         IyQm238iB7RA6z9sxUEuvUIx/QJaZTzzFW9ziDg7eNP3jx++yIxNRe2anpRgL/BirP4r
         f+9A1oimRNf6Fg6NZhQjepyfIfguSi856kDpQufm1iKVE42TDqxYVNqjCSgQ98Nv6MXI
         T0vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797406092; x=1798010892;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hELqR5qhgl0JKXITcxP7RtlocwLwEASZkqhQj88GcBM=;
        b=mCBxY0gkhSp/VCL182//SaxSHTUaVoKsInPkzFJWRZtj2nGmjhWS8V7lxhuP+laziG
         Nx8tg7JQla+Noa9aacZQ5tRyanaiLVnKWpcGvX8y8f6mIXF3fWL9hBGyNDmcPLN1Qomu
         18kqbJ76zdttDBJWsqOT2yjYlpExjmbQRAUS+fhhCCNLGr9/M42LuHxD8YeGeDQEPL23
         dadWFT8HirDSXpzP8juMuF1HN8aSMT9Ln7Uy8bmx7c0lBEaf4CUqefPmpcs/ny6bo6hy
         117ok0oINnDLDoiCrUvvcvHitafUYJEOIZ2C41qOFbmuOgrMB2ewQxUgQa24HpasJLQ0
         oEgg==
X-Forwarded-Encrypted: i=1; AL+hErGDLfcTuspmL81IqUZUTAPjx4YZAyJeSEC0gD1Rkjj++HgMr40Rfn79m+7X7Yyx4vK/0rw3NLE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEHjRda2vk3BBc5zuLhN0JsKy23oQ/jhBRmMURTcGNyh3u2tKuE
	cQlKeCGwLwENVSWL+ebFR1GwjUFF09828gk7PLdLjAwDbx3QCAg4LKpLkzMOH1rk+iYwoBfHcJ/
	WhH3Z4g==
X-Received: from pgfy10.prod.google.com ([2002:a05:6a02:850a:b0:cdd:9fea:8409])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a20:c914:b0:424:21f6:9730
 with SMTP id adf61e73a8af0-4282db25aa8mr1974425637.2.1797406091872; Tue, 15
 Dec 2026 23:28:11 -0800 (PST)
Date: Wed, 16 Dec 2026 16:27:09 +0900
In-Reply-To: <20261216072809.1914227-1-kuniyu@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216072809.1914227-1-kuniyu@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216072809.1914227-2-kuniyu@google.com>
Subject: [PATCH v1 net-next 1/6] selftest: bpf: Don't flip SO_REUSEPORT from SOCKOPS.
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Eric Dumazet <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>, 
	"David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>, Kuniyuki Iwashima <kuniyu@google.com>, 
	Kuniyuki Iwashima <kuni1840@gmail.com>, netdev@vger.kernel.org, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

setget_sockopt.c flips SO_REUSEPORT from SOCK_OPS hooks,
where a socket is already bound.

We will forbid changing it once the socket belongs to a
reuseport group because it is known to confuse bind/listen
conflict logic for a long time.

Let's skip SO_REUSEPORT flipping from SOCK_OPS in
setget_sockopt.c.

Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
---
Cc: Alexei Starovoitov <ast@kernel.org>
Cc: Daniel Borkmann <daniel@iogearbox.net>
Cc: Andrii Nakryiko <andrii@kernel.org>
Cc: Eduard Zingerman <eddyz87@gmail.com>
Cc: Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: Martin KaFai Lau <martin.lau@linux.dev>
Cc: bpf@vger.kernel.org
---
 tools/testing/selftests/bpf/progs/setget_sockopt.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/tools/testing/selftests/bpf/progs/setget_sockopt.c b/tools/testing/selftests/bpf/progs/setget_sockopt.c
index 95e6a337ab71..7c6df2d8bb6d 100644
--- a/tools/testing/selftests/bpf/progs/setget_sockopt.c
+++ b/tools/testing/selftests/bpf/progs/setget_sockopt.c
@@ -104,6 +104,10 @@ static int bpf_test_sockopt_flip(void *ctx, struct sock *sk,
 	if (opt == SO_TXREHASH && !sk_is_tcp(sk))
 		return 0;
 
+	/* test only before bind(), so socket_post_create(). */
+	if (opt == SO_REUSEPORT && ctx != sk)
+		return 0;
+
 	if (bpf_getsockopt(ctx, level, opt, &old, sizeof(old)))
 		return 1;
 	/* kernel initialized txrehash to 255 */
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

