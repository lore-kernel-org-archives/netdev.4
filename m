Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399827;
	b=GxUm+g78+wH7YnP0X2OTXyL/c9gGbXaFwJxkvGqpM6rpvQJNiE1FxQkHMhaVRjS6+eV/
	 /AdhHqFeA5FBj/v0UO3b3L0VilaSXChIAyzwL9CGpAHuntIp4AO478n5xz3rSR3F5LHvt
	 dcCkDiCMoFZLHckf5XIXsoJk0ifi5FKUP+4lH7QCaBCoVa6bsJnFTE2u9hv6akcI6F/oK
	 lEUzdnYdsnZj2H7PntBDSW+Fa/J1Zy5fpb7vozzPpIkKSWhgv4HRzEO3/13Zz6isYirCl
	 86r7gDeUi7MBieNESY4P9slm//taH9Pqi/2+PHkIMAbTJrXBdPCzzuTrdu2/8coMLMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399827;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=5+0qD5+SIpinBRlz53c2jvcBif0uGwGQxq8mGkR1/8A=;
	b=IZcU7im4e852WXNCQFTWHD1bU92wP89mIWMfhd+v7huE1GakRaoWfswMgqJ5VB46/jku
	 YDWYqj7mzyqHZ1H+3j3BjrQXD5yl7lgSUWKyxGUPd4qgDVi5obLR7cmuo9vIYfkxXIYaP
	 hi8Z7STJ21mXtxtW2M7aJHAe2BVWPP3a2UREVgIhdah6rwcceTzi05zHHZ2aTpN/Occ5d
	 03T+UGFIWv9x3byLrTbPRCjU7hzA83SdVZ7monu8yXYdeJRVccM7NAnJ7WTHLa1c/DXFO
	 ez2OX6qV+CJTRMGPftQqmdL2rGFvsIgj/KejKlvQ+6kw5SDljAgDXGuxh7dGi3IIx+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="XM/Gx4XC";
	arc=none smtp.remote-ip=209.85.215.200
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E15FB606A336
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 05:43:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E15FB606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XM/Gx4XC
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce131c6d29dso1564754a12.1
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 21:43:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797399826; x=1798004626; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5+0qD5+SIpinBRlz53c2jvcBif0uGwGQxq8mGkR1/8A=;
        b=XM/Gx4XCGnj977w8RBYULankf4hBp+JQKnLsHljy7r2ItSmQTb4s//LRUSRZDHaHMA
         8w8Mz31wTlzbzyxwYUgsdVeCknWoHhGXt36ixA2+Mjm5TPoDze/jd+5dM8JXXe76P79L
         ySickNLFBp3cEFKutgw/eZVqrDKu+59Gvt6ob4szpks7N3nrkWr9A99rG8QVIGLCG3/+
         ti1KcdCWSVsQGMf63H18ToiaeSNtv2lzwT03XhaxKsbJe/VYsiBmh3Zy5wxRWHpcoR8g
         VFZQM4lCuIrfOFkruKba6M970Knmyfk5ghJPUZ3LfYH1qa2q448XwEI/JL2A07eqE1Kn
         rj9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797399826; x=1798004626;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5+0qD5+SIpinBRlz53c2jvcBif0uGwGQxq8mGkR1/8A=;
        b=G5lT8abO+51vq3IP/u6XxlLLPOPecJ0GAifDzsnqnp9tFlveNHYOlgilbRiyq9gfeQ
         eO4OJu1KtSJXP/TIv88OwMMe2HYdlxvysw0qV0ylT6VuLr8Fdj/iLNKP8gK2HOO1redC
         nsuRzbSAQ677BuDoFalbTVTp1lUHHk+Ep87PtMkPvfHUIrXUDEXCK0QwauCrHmdMkLIE
         uVNhIWLvgDXRBYfNdwMZcEJKgB/O87QTSNm8uPI6eyPlVuuzwEKAFjJi2VPYf/1PHh1I
         muVl9mYP6EnLaK+2NgIbTHlRAaItCygZCly/CaM0QJuBjyudK3PanipmnPtIt1GL/cZS
         ZXVw==
X-Forwarded-Encrypted: i=1; AL+hErHjlfdclY9oL7+0A+N6U0N/qdnzcgJXRKIz15Ichop8/rmMF3hk4eLY/QEqtjRXkrKdYXUBeMs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGD7npYNH1XZEO3g0RpfSZH2sEjBkTOEqAhdblZkysP5V2+4GTe
	n9gAzz7iqg6PR1qdwNhV7dqYIp7NhUiB/DBiSTsBFnCosSqChsJQXzpFDYp2XI7mrALnJs2/Hc8
	eZqHkCQ==
X-Received: from pgam10.prod.google.com ([2002:a05:6a02:2b4a:b0:cda:d173:c131])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a20:4308:b0:425:fb91:cbf7
 with SMTP id adf61e73a8af0-428304f02a5mr1897549637.20.1797399826132; Tue, 15
 Dec 2026 21:43:46 -0800 (PST)
Date: Wed, 16 Dec 2026 14:43:28 +0900
In-Reply-To: <20261216054342.1697307-1-kuniyu@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216054342.1697307-1-kuniyu@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216054342.1697307-3-kuniyu@google.com>
Subject: [PATCH v1 bpf 2/3] bpf: tcp: Don't skip bpf_tcp_ops_parse_hdr() for
 3WHS ACK of Passive TFO.
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: Eric Dumazet <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>, 
	"David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Martin KaFai Lau <martin.lau@linux.dev>, 
	Amery Hung <ameryhung@gmail.com>, Simon Horman <horms@kernel.org>, 
	Kuniyuki Iwashima <kuniyu@google.com>, Kuniyuki Iwashima <kuni1840@gmail.com>, bpf@vger.kernel.org, 
	netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

bpf_tcp_ops_parse_hdr() followed bpf_skops_parse_hdr() and skips
some sk->sk_state.

Thus similarly, bpf_tcp_ops_parse_hdr() is not invoked for 3WHS
ACK of Passive TFO.

Let's not skip it if tp->fastopen_rsk is not NULL.

Fixes: 3bb54768fe3e ("bpf: tcp: Support parse/len/write header option hooks in bpf_tcp_ops")
Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
---
 net/ipv4/tcp_input.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/net/ipv4/tcp_input.c b/net/ipv4/tcp_input.c
index 1c6dfd73d9ec..1041f6bbee2d 100644
--- a/net/ipv4/tcp_input.c
+++ b/net/ipv4/tcp_input.c
@@ -224,15 +224,18 @@ static void bpf_tcp_ops_parse_hdr(struct sock *sk, struct sk_buff *skb)
 	if (!cgroup_bpf_enabled(CGROUP_TCP_SOCK_OPS))
 		return;
 
+	tp = tcp_sk(sk);
+
 	switch (sk->sk_state) {
 	case TCP_SYN_RECV:
+		if (rcu_access_pointer(tp->fastopen_rsk))
+			break;
+		fallthrough;
 	case TCP_SYN_SENT:
 	case TCP_LISTEN:
 		return;
 	}
 
-	tp = tcp_sk(sk);
-
 	if ((tp->rx_opt.saw_unknown &&
 	     BPF_TCP_OPS_TEST_FLAG(tp, PARSE_HDR_OPT_UNKNOWN)) ||
 	    BPF_TCP_OPS_TEST_FLAG(tp, PARSE_HDR_OPT_ALL))
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

