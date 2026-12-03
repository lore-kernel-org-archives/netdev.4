Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796332162;
	b=dOfd73ZwOjkw2RnhFHVMnbwWGugtrSX+HgNJZO0CCPK5cFMjCXPgUytmbDFWYN+9bU8z
	 zfM9Jiaya87TYL1PTQ2uoQeJM5yN6zktxQah3uzllEK8Yss85h7kkZalPu/L4XZk/j9cr
	 Q67Xpc+1FDqbsYhQsobHsppTYLMTrfa62x7jG6NqYLegjUcIyl3B5bxLCclYs4nyrTwVl
	 wJu8pZEBqogiZuKDnXCYBMNoc/8g93fvWiUD/1tJOccT6ZfdUx10gtixQjymfAjSyGfAR
	 DbYMl43cNp+yVcOXEC0a41S3gS+U637Y19BrUBnOOblCEfZDZXZRvAfUTjv1kyk5idg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796332162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=9LKFGCjL8yNWkBHduGTS2sm41p6/HmCa6WJFSdnkPf4=;
	b=kgIXDAUL1kc0ozI9hiv5atHLOROEVmj3HysMxIQCsq496GYwWgLKbsNCGRwGXfc3yM+b
	 90nrKuV/3rMEwURs9ppaAntWJgNO1xzBRtoj3wcPyg5A+vYTOn/m/eJeb/OxG5csb99DL
	 sTcIMFTghXYQ28VkxsnmM8JWE/8fk7cLeQ4okIMZN0Ksb6x6g47hPVFlrvgtKcBNZAh/t
	 azgvCAdVwpSuVc2LtIJ/2OxIjE5bocjlShAb+r5CCGFvDER464ycjfOJFNrEDSEQK90s5
	 M9k+UhBWflb/lyIUTmheb55QQb+qIybNEV3IjzZsu3w9PXwAxUJvUcwmCIlrmPwDQ9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tavip.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XErNMVOo;
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CB62606A33D
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 21:09:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CB62606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tavip.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XErNMVOo
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b4b76a2b95so32987a91.1
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 13:09:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796332162; x=1796936962; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9LKFGCjL8yNWkBHduGTS2sm41p6/HmCa6WJFSdnkPf4=;
        b=XErNMVOo+Y7bmuL03U/NiYmFJizzgiOZI3C7o+ZckhTcs8oq+Xw5m9afVg33exQ0ch
         lXPli7ktfJaoDJQL6KzJalJ5AlDoRNuZnyLrXAi/u5A5RgAN2l66BQYASjRa++IAVNaC
         SHGFia/HGG0G8YgRl0/rexQ9+ChrZIqUYpw5J9mRRonp9cMNZbmD6e7kIRHf9neWNjrI
         KT+wJPD/EmZNsKMe+QYh3vTPY4dFnexHENGIUVfm+E+7420Kh8sLJ5DoLwkhwyIZVjx7
         jXlQvUyuVTaH56GO4qNH12XPXUD2A3RJiC+wcJDflgJwPqvWM5Ti76L278T8aMGde57U
         IxOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796332162; x=1796936962;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9LKFGCjL8yNWkBHduGTS2sm41p6/HmCa6WJFSdnkPf4=;
        b=mbLkIm8yijXZZGoioW/pHWUyhsjp7oSxliAxroqeYLZgxHAS4J069m/FZjYNjzl7Aq
         9kAYRo6oRkRHJkU0iI2LjiEbrjakKDB6GncW9ikWEVGRuVHgGW2l8j88JspkPDa6NXdj
         5YAIlIFyKGeQaFzVA9gUWQZOOuFdu51eLvH6FbM+cscvWn5LO834PIzxAs6O3b7MG4qM
         0vhuttxZeRTnrRkPbB0MwTcO5kMoXiaeeBVAAHzti/+aJeTzMyYPD7w2zGGtpVuBTXbA
         pCIRorFDWOqKBrnmaynKwRO2lHN5rPAtEsmLcgyClheistTGWUO8SiS6bHh/4toQi5Pg
         AcpQ==
X-Gm-Message-State: APuU4Z8YfI9t4ojCTkAwCrcRPf5A9N+qkyDxzh501WThaHRLMsizUEaG
	Oy0d+d2avsj7S8h1ndWV0LZ7DJuQwpbiGM6XClnko/lpsv2Lk4P6AmoT1lxWCcZEUJ+kWFvaiKo
	8Jvuy0ld7/h2Luevsdujn2KBrgBfV3T32shnYhvLZyw29QzKr2raFiVmC0h+/j4hExxliB+tYRz
	/GY0nn/Ek+ZdZRd5CceEtxNT1HN/hFPAQ=
X-Received: from pjl4.prod.google.com ([2002:a17:90b:2f84:b0:3b3:aa49:9102])
 (user=tavip job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:390b:b0:3b3:fe22:2745
 with SMTP id 98e67ed59e1d1-3b41c933edamr46224012a91.45.1796332161340; Thu, 03
 Dec 2026 13:09:21 -0800 (PST)
Date: Thu,  3 Dec 2026 21:09:10 +0000
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <cover.1796329894.git.tavip@google.com>
Subject: [PATCH net 00/10] net: fix unreadable net_iov skb handling across
 networking paths
From: Octavian Purdila <tavip@google.com>
To: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, Neal Cardwell <ncardwell@google.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
	John Fastabend <john.fastabend@gmail.com>, Jakub Sitnicki <jakub@cloudflare.com>, 
	Jiayuan Chen <jiayuan.chen@linux.dev>, Sabrina Dubroca <sd@queasysnail.net>, 
	Shuah Khan <shuah@kernel.org>, Mina Almasry <almasrymina@google.com>, 
	Stanislav Fomichev <sdf@fomichev.me>, Kaiyuan Zhang <kaiyuanz@google.com>, 
	Ilias Apalodimas <ilias.apalodimas@linaro.org>, Jesper Dangaard Brouer <hawk@kernel.org>, 
	Matteo Croce <mcroce@microsoft.com>, Herbert Xu <herbert@gondor.apana.org.au>, 
	Edward Cree <ecree.xilinx@gmail.com>, bpf@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Device-memory TCP and io_uring zcrx bind RX queues to page_pool memory
providers whose net_iov fragments cannot be mapped or read by the CPU.
While standard TCP devmem traffic uses flow steering onto isolated RX
queues, several networking paths either propagate stale skb metadata,
mix readable and unreadable fragments across frag_list, or attempt to
map or copy payload fragments on the CPU when unexpected protocol
traffic or socket options interact with unreadable skbs:

1. GRO fragment reuse and pull failure (patches 1-2): napi_frags_skb()
   calls napi_reuse_skb() while fragments remain attached on Ethernet
   header pull failure and napi_gro_frags() dereferences the resulting
   NULL skb; napi_reuse_skb() leaves stale skb->unreadable and
   skb->pp_recycle state on cached napi->skb heads.

2. IP fragment reassembly and generic skb helpers (patches 3-4): IP
   fragment reassembly permits mixing readable and unreadable fragments
   in the same queue and does not propagate head->unreadable to the
   frag_list wrapper skb, and skb_to_sgvec(), skb_send_sock_locked(),
   sockmap verdict processing, and strparser assume CPU-readable
   fragments.

3. kTLS RX and TCP-MD5 / TCP-AO (patches 5-6): kTLS tls_strp decryption
   and software TCP-MD5 / TCP-AO payload hashing attempt to access
   unreadable net_iov fragments on the CPU.

Patches 1-6 fix these paths by freeing failed napi_frags_skb() skbs,
resetting cached GRO skb state, rejecting mixed-readability IP
fragments, and rejecting unreadable fragments cleanly before CPU page
mapping occurs.

Patches 7-8 add KUnit regression tests in net_test covering the
napi_gro_frags, IP defrag, scatterlist, skmsg, and strparser paths and
verifying page_pool and dmabuf binding reference counts remain balanced.
Patches 9-10 extend devmem.py with end-to-end protocol regression tests
for kTLS RX and TCP-MD5 / TCP-AO RX and TX rejection.

Verified with net_core KUnit tests in QEMU and end-to-end devmem.py runs
over ConnectX-7 (mlx5_core) 400GbE hardware.

Octavian Purdila (10):
  net: gro: free skb on napi_frags_skb() header pull failure
  net: gro: reset unreadable and pp_recycle in napi_reuse_skb
  inet: frag: reject fragments with mixed readability in reassembly
  net: skbuff, skmsg, strparser: reject unreadable frags
  tls: reject unreadable skbs in tls_strp
  tcp: reject unreadable skbs on TCP-MD5 and TCP-AO
  net: kunit: test unreadable net_iov napi_gro_frags
  net: kunit: test unreadable net_iov defrag and skb helpers
  selftests: drv-net: devmem: test unreadable kTLS RX
  selftests: drv-net: devmem: test unreadable skbs on TCP-MD5 and TCP-AO

 include/net/inet_frag.h                       |   1 +
 include/net/tcp.h                             |  33 +-
 net/core/gro.c                                |   7 +-
 net/core/net_test.c                           | 628 +++++++++++++++++-
 net/core/skbuff.c                             |   8 +
 net/core/skmsg.c                              |  10 +
 net/ipv4/inet_fragment.c                      |  13 +-
 net/ipv4/tcp.c                                |  32 +-
 net/ipv4/tcp_ao.c                             |  29 +-
 net/ipv4/tcp_ipv4.c                           |  13 +-
 net/ipv4/tcp_output.c                         |   9 +-
 net/ipv6/tcp_ipv6.c                           |  10 +-
 net/strparser/strparser.c                     |   5 +
 net/tls/tls_strp.c                            |  24 +-
 tools/testing/selftests/drivers/net/hw/config |   2 +
 .../selftests/drivers/net/hw/devmem.py        |  17 +-
 .../selftests/drivers/net/hw/devmem_lib.py    | 445 ++++++++++++-
 .../drivers/net/hw/lib/py/__init__.py         |  11 +-
 18 files changed, 1247 insertions(+), 50 deletions(-)


base-commit: 90ae4042bd9f35a9098d14b1a12a43df9b326e2b
-- 
2.56.1.915.g69d5ec7298-goog

