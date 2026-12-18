Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797562163;
	b=0Vkh47tllM92+uMIIJogbuluBSOKSByBcAWC2VHf1YKBwAlPcMgEMUibosCQ7fg3HMLI
	 Xq0xn6fabLZPFUNlskLXkQhR+OArBGA4XYfSUJ8MhefzKJniqtTw2qF11WGob3ZM3O9hW
	 +IFQZXcnNCvMWfl/LRkOLk3BvH1Tz6bUU2iZLs+9Y16VfJN3fMswDhO1hEaIobbifxF+r
	 +iwYxyVxOy3qViy/bH+w9jzi6bu2sqzRcovMoQQxgjYBMBJ1ERCjJ3JY9FFIL5NlTxImK
	 QRIgTTrWBMO/Na4EEN3YRXRIwFYHFaP1yL3Ahiy2wOEtuoPTNe4e+HFNQ/XmfXsEYkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797562163;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=Gfy3t7qJNI96jL/jABv3n21LI9Rb1TlRLo2btSRN7ug=;
	b=1kOVrBgybyeCIjf7U5MrN/TcTkpRCiuWVORJEAKquaauAWeLjdhr+c2ySyoCn+Pw7t9g
	 ngnrIiE9LtsJ4ojP17Do8XNct10ImvrXql8N2ek+Gt/hUNhcGpmRLB0DOn7o0CS6OgNfG
	 RsAI0v+2U9mYRQu3qRWb1H5CgsplcFIj7Tb0W/5nl/7rTJa7YdMxQ9AFr0TQUDMCrUDtj
	 ZlH15p3o54ip88ly9eEv43JI4j2O0r1MnUNlgQRIrHq+8Rt9ztTECvGcE6eCfvKlh2afC
	 puPE9P98s7xgx4OHdIYxQTejVYs62pcta6kXuG/ht/JcAwatlFrAhCeXedmEjsyRa7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ju2RJJMs;
	arc=none smtp.remote-ip=209.85.215.198
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91478606A31D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 02:49:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91478606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ju2RJJMs
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce4049e7ab8so554705a12.3
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 18:49:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797562162; x=1798166962; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gfy3t7qJNI96jL/jABv3n21LI9Rb1TlRLo2btSRN7ug=;
        b=Ju2RJJMsz9JQI/hY4umfeixBrrEoV/4ttSC9tW4e3g68LEDFvtGqRs8Hcek4/p7bFu
         0QLwlm2eNyWRYFz968rvDwNQWEIIWXyXXAlvc7d3rJnAbJ72NC3bVGFp7pQY0pY1oiJ7
         94XbYdnn8kX66gPxWwbFp55vSF4d5j5+Op9P78eoVyvsoG+h1WZRSpG3mDG5SWgeqIkV
         wtmJ8nFkSTlg/8vTxNGHRcggDcg7PDXN1JcjQkD2ePM4slrd9FE+DEsDdSMvxaKc9k03
         Dqp1lwCO8A3tVNbNSJvAEMaFs6SG5Cjjaa6AIMup2YcaAcZ1y0MqsnuwaWTaS9+EROZt
         cpIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797562162; x=1798166962;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gfy3t7qJNI96jL/jABv3n21LI9Rb1TlRLo2btSRN7ug=;
        b=ChMPs7IIpodaiDy+r6w5xosuln070Yr9NOsnop/3Jk0dE7vXA5E6Cb4j1R5OG5AzFL
         pzsbY0ZlHEe3F/EciowhDSw64SPCZMa2huhNfALIIiF66GlqvVcllNUCAJfKxXa1mW19
         r07uJLo2FE082rXlEcQmCuKWHp45jiEJW0WOVuIL7G/OGAddCZSq/cakRGY4ck18Vihs
         S4cY9QLND9vHg3gpVpuKD2Ek/RXbduzMd43EbPoWFlo5EGPayQvze24xFUr5QoIS6leK
         YA9YQV1h011NG2X4rpm4hJWCn9R1QFty157ce40owrMVEjCWLDmlfy+UZET7FLgdH3v/
         aWKw==
X-Forwarded-Encrypted: i=1; AL+hErEie50qQaO9Qfq0hik442viRW/cLcJBVAr+KTURmTrUZIk56lRe45q5c7g6pJWZHeeAHlvsNOM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWNdmIeVPeKQHS6Loo9MWuh85yzyaSfno6+8Pca8GQoWhgRA6a
	0HZVfBkWRINp/mbR8snjA0+TnHJU9s8T341tHT8C0cjLzMwpBUT5zQtTevsj4nExQTvrqAO/m1V
	JZb+diA==
X-Received: from pgbdp11.prod.google.com ([2002:a05:6a02:f0b:b0:cde:9790:4e7a])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6300:2795:20b0:42a:1a1e:7c97
 with SMTP id adf61e73a8af0-42a1a1e7eb5mr2542448637.71.1797562161727; Thu, 17
 Dec 2026 18:49:21 -0800 (PST)
Date: Fri, 18 Dec 2026 11:48:29 +0900
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218024919.1313996-1-kuniyu@google.com>
Subject: [PATCH v2 net-next 0/6] tcp: Sort listeners in lhash2 by score.
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Eric Dumazet <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>, 
	"David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>, Kalash Nainwal <kalash@nexthop.ai>, 
	Kuniyuki Iwashima <kuniyu@google.com>, Kuniyuki Iwashima <kuni1840@gmail.com>, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

It has been reported multiple times [0][1] that inet_lhash2_lookup()
and inet6_lhash2_lookup() do not always select the best listener and
the selection depends on listen() order.

For example, if sk1 and sk2 below both enable SO_REUSEPORT and sk1
calls listen() before sk2, sk2 is placed ahead of sk1 in the same
lhash2 bucket:

        addr            sk->sk_bound_dev_if
  sk1 : 192.168.0.1:80                 eth1
  sk2 : 192.168.0.1:80                    0

Also, it has long been a problem that SO_REUSEPORT and
SO_BINDTODEVICE / SO_BINDTOIFINDEX can be changed at any time
even after bind() / listen() because such a change introduces
inconsistent states.

This series forbids such a change and then sorts listeners by
score in lhash2.

Link: https://lore.kernel.org/netdev/20250227123137.138778-1-dongml2@chinatelecom.cn/ #[0]
Link: https://lore.kernel.org/netdev/20261120-tcp-l3mdev-exempt-ports-v1-0-ccc2a3a6cd09@nexthop.ai/ #[1]


Changes:
  v2:
    * Patch 1: Limit change to after listen() instead of bind()
    * Patch 2: Limit flipping only after listen() instead of bind()
    * Patch 3: Mention sk_dst_reset() is skipped if ifindex is the same one
               for other protocols
    * Patch 4: Describe listener selection change
    * Patch 5: Check !reuse instead of sk->sk_reuseport in
               inet_reuseport_hash_sock()
    * Patch 6: Update copyright s/2025/2026/

  v1: https://lore.kernel.org/netdev/20261216072809.1914227-1-kuniyu@google.com/


Kuniyuki Iwashima (6):
  selftest: bpf: Don't flip SO_REUSEPORT for listener.
  tcp: Forbid SO_REUSEPORT after listen() or with reuseport group.
  tcp: Forbid SO_BINDTODEVICE and SO_BINDTOIFINDEX for SO_REUSEPORT
    listener.
  tcp: Define priority for reuseport attributes.
  tcp: Sort reuseport groups in lhash2.
  selftest: tcp: Add test for reuseport score.

 include/linux/rculist_nulls.h                 |  21 +
 include/net/sock.h                            |   6 +
 include/net/sock_reuseport.h                  |  11 +-
 net/core/sock.c                               |  11 +
 net/core/sock_reuseport.c                     |  18 +
 net/ipv4/inet_hashtables.c                    |  77 +++-
 net/ipv6/inet6_hashtables.c                   |  37 +-
 .../selftests/bpf/progs/setget_sockopt.c      |   3 +
 tools/testing/selftests/net/.gitignore        |   1 +
 tools/testing/selftests/net/Makefile          |   1 +
 .../selftests/net/reuseport_priority.c        | 404 ++++++++++++++++++
 11 files changed, 555 insertions(+), 35 deletions(-)
 create mode 100644 tools/testing/selftests/net/reuseport_priority.c

-- 
2.98.0.rc1.299.g237ac43ce3-goog

