Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796674126;
	b=McP2tFZVyYZC4BAP4Syf66eRhG605r0X57kiTWauUllt8wUzClJwxBDjZnh+ehRIzKWS
	 PNXk38eDuf1iyME99zlr1MPcIqBUrEpMeKCltmSz4mzE9OsNs/Z65aOf2WsfqFuF54CA/
	 K/syZZWsXbqojjZq1S+r3f3Kuk3xb7r4l+auzyJM+8+G0a6rWdHkYwxfcdg1p6JWrBADk
	 Qsn2wFRh9xNUtmkbAE8F2Ik3t0dDyqt5sGwWwCLrq/VcD8AsqB2AxIrmOLrhbWg3MfT/3
	 IGGAdAYlGWY2oRbwf99Xlwc8YB/bOkBq8ZqaZXu7XGgIduI1tmWDU7SePct1GzTidOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674126;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=LIqDLc2OufNZRrbSxhGARvq87Bnu3/RmS/T2MUDsGiQ=;
	b=J7J0CAYgNvVLFq8yyQEQtsyXP0zzbFf+cXhsUsWkzkwjnNA85M1fsnj1znbG27dmQcoc
	 PGqSRvnBie5MYUWfzM/WVVWuTv7QvwND6+Uo7GdTvEvzKUVqAC5b/8wSUA941dNZhyWh0
	 HFlTSUD3Ap9iZ57OAxxkBunNhxRFj0DMKCNJ+XRY37Ir7OFzJkj66wYbWL1docjAthfE2
	 /9d/Hnh2QEB+O3RZ71cgI2E3IZNlGTWswQe5d427cKRr86Y9vbBF7RA71ZNwrVcXoiWQT
	 OGIhRpWj8QfyT+pTRejLPKobfofyT3iDg7W4GLUNNsTx3hwstBXRB3lSnZV3hxfQSOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tavip.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mzLicrr7;
	arc=none smtp.remote-ip=209.85.215.198
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 651E3606A31C
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 20:08:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 651E3606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tavip.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mzLicrr7
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cd5ca3840c5so3966924a12.2
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 12:08:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796674126; x=1797278926; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LIqDLc2OufNZRrbSxhGARvq87Bnu3/RmS/T2MUDsGiQ=;
        b=mzLicrr7VX0go82i2hH0YJ+53At5WsFBZFDl+nHcQ1l0WNbdQoCsAQUO6ZNNPrRN1C
         JxG4kg1hxmm/UU5Wg2I8rbkLLoYDxN1G9UuOJFyy2EbwDl175rNs2NoqjpYmrRlzJWh0
         iexqPQNELICkqQZP4ClJkBkogqfKSNk4NJ0VN2pKuGDWHas4btp+V04csUf4DHjZPDgS
         8DdgN0SXbwU8uZ6n+e1ImFa0mDffSz7m5V+p+c7D9e5ZdaXGGgp+RJELZsXPML8ycoUp
         4Ji6rO9NZ9Pd/2BsjE67RuWQ9hv8bWpEGdTEtzLoNy8TJIMauwxf22cj+juI2M9YPiOc
         YBRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796674126; x=1797278926;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LIqDLc2OufNZRrbSxhGARvq87Bnu3/RmS/T2MUDsGiQ=;
        b=NQd3B2gY9cwjodZ0PA/R8JuZ5L19GXH6kITZCI3HZOEziuS73jwqWlPKCYMUqrez0X
         gp30Wx2lCfYgyYgqNE7S11zCxoy/rBHhCHX80QaKzklZ6O3Aw2+b6kXCCmUqvRTrOQnC
         01XroH4R78ecvV7i6pZgcM+4gnUmXuB6HrdCKQ30fQ06Ql7M3ndTRWuCEjv+lUn/Fi5+
         Rxtj2eqp3T8M+cLLsXkVRnFJW8w86wtvzkqWJleimah/GG9JlBNXgjY73PCXF2vOQoUv
         pumZUxr5eFhIloIIus9+W8NHzivqVR13wi8aGZHW4Si9xvoyJLydcBYSvXinnb9VT6U9
         RS4g==
X-Gm-Message-State: APuU4Z9bXQrEuLuPJvH1mkkylH9RZVzUeJRZvMX3o/2DLx5wCy5UB2C/
	GuTvpIqqc+8rULq2XJjn+kAhPrmnwWJyhMbz5m66XhUwq2mGPHybszK9YTuTh1H5yWseCp/sNcD
	nCu+HQOEitd4NWHWayavGWzazJX2misIppWg6rIlcgl6/BUKjzY8Jl5Qog4Z3N/07Ub1t6eprcn
	hCztjuzJ6fd3GeBNyo3ZsLYxLW8H4vFQA=
X-Received: from pgbcs8.prod.google.com ([2002:a05:6a02:4188:b0:cd6:24a5:115])
 (user=tavip job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a21:3a46:b0:40a:56b8:2551
 with SMTP id adf61e73a8af0-415616498demr11678707637.17.1796674125538; Mon, 07
 Dec 2026 12:08:45 -0800 (PST)
Date: Mon,  7 Dec 2026 20:08:36 +0000
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <cover.1796673102.git.tavip@google.com>
Subject: [PATCH net v2 0/8] net: fix unreadable net_iov skb handling across
 networking paths
From: Octavian Purdila <tavip@google.com>
To: netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
Cc: Mina Almasry <almasrymina@google.com>, Stanislav Fomichev <sdf@fomichev.me>, 
	Kaiyuan Zhang <kaiyuanz@google.com>, David Ahern <dsahern@kernel.org>, 
	Ido Schimmel <idosch@nvidia.com>, John Fastabend <john.fastabend@gmail.com>, 
	Jakub Sitnicki <jakub@cloudflare.com>, Jiayuan Chen <jiayuan.chen@linux.dev>, 
	Sabrina Dubroca <sd@queasysnail.net>, Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
	Jesper Dangaard Brouer <hawk@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>, 
	Edward Cree <ecree.xilinx@gmail.com>, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Device-memory TCP and io_uring zcrx bind RX queues to page_pool memory
providers whose net_iov fragments cannot be mapped or read by the CPU.
While standard TCP devmem traffic uses flow steering onto isolated RX
queues, several networking paths either propagate stale skb metadata,
mix readable and unreadable fragments across frag_list without
propagating skb->unreadable, or attempt to map or copy payload fragments
on the CPU when unexpected protocol traffic or socket options interact
with unreadable skbs:

1. GRO pull failure, reuse, and readability parity (patches 1-3):
   napi_frags_skb() calls napi_reuse_skb() while fragments remain
   attached on Ethernet header pull failure and napi_gro_frags()
   dereferences the resulting NULL skb; napi_reuse_skb() leaves stale
   skb->unreadable and skb->pp_recycle state on cached napi->skb heads;
   and skb_gro_receive() / skb_gro_receive_list() do not reject merging
   skbs with mismatched readability.

2. IP fragment reassembly and devmem TX validation (patch 4):
   inet_frag_reasm_finish() chains unreadable fragments onto a readable
   head's frag_list without propagating head->unreadable, and
   inet_frag_reasm_prepare() omits clone->unreadable on the wrapper skb.
   Propagating head->unreadable also requires validate_xmit_unreadable_skb()
   to handle unreadable frag_list members safely when head's own frags[0]
   is a readable page.

3. Generic skb helpers, skmsg, strparser, and kTLS (patches 5-6):
   __skb_to_sgvec() and __skb_send_sock() assume CPU-readable paged
   frags; sk_psock_skb_ingress_enqueue() and strp_recv() livelock on
   permanent unreadable-frag failures (and strp_recv() drops
   head->unreadable across frag_list appends); and tls_strp ignores
   skb_copy_bits() errors in WARN_ON_ONCE(), advancing lengths over
   uninitialized pages.

Patches 7-8 add KUnit regression tests in net_test covering GRO pull
failure, napi_reuse_skb() (both regular and page_pool-backed heads), GRO
readability mismatch, IPv4 defrag and validate_xmit_skb_list(),
skb_to_sgvec(), skb_send_sock_locked(), and strparser, verifying
page_pool and dmabuf binding reference counts remain balanced.

Verified with net_core KUnit tests in QEMU (32/32 pass).

Tooling disclosure:
An LLM coding assistant was used during code inspection and drafting the
fixes and KUnit tests. All patches were reviewed, edited, built, and
tested by the author.

Changes since v1:
https://lore.kernel.org/r/cover.1796329894.git.tavip@google.com

- Patch 1: Carried Reviewed-by from Mina Almasry (unchanged).
- Patch 2: Avoid reusing skbs whose linear head itself is a page_pool
  page (e.g. tun IFF_NAPI_FRAGS + generic XDP skb_pp_cow_data()) so
  clearing pp_recycle cannot free a page_pool head through the buddy
  allocator; drop Reviewed-by due to code change.
- Patch 3 (new): Reject GRO merges across mismatched readability in
  skb_gro_receive() and skb_gro_receive_list() (suggested by Mina
  Almasry).
- Patch 4: Instead of rejecting mixed-readability IP fragments (which
  could drop datagrams for io_uring zcrx consumers), propagate
  fp->unreadable onto head->unreadable when chaining onto frag_list in
  inet_frag_reasm_finish(), copy head->unreadable onto clone in
  inet_frag_reasm_prepare(), and update validate_xmit_unreadable_skb()
  to handle readable frags[0] plus unreadable frag_list members.
- Patch 5: Pre-validate the requested [offset, offset + len) range in
  __skb_send_sock() before sending linear head bytes so partial prefixes
  are not transmitted and -EFAULT is not masked; drop the upfront
  !skb_frags_readable() checks in sk_psock_verdict_apply() and at
  strp_recv() entry, guarding instead the cold skb_linearize() and
  !pskb_pull() failure paths and propagating head->unreadable when
  strp_recv() appends to frag_list.
- Patch 6: Handle skb_copy_bits() errors generically across tls_strp
  via ERR_PTR propagation and strp abort (with no explicit
  !skb_frags_readable() checks in TLS), and clear skb->unreadable on the
  freshly allocated readable copy in tls_strp_skb_copy().
- Dropped v1 patch 6 (TCP-MD5 / TCP-AO) and v1 patches 9-10 (devmem.py
  selftests for kTLS and TCP-MD5/AO) to revisit separately per review.
- Dropped the obsolete Assisted-by: LLM commit trailers in favor of the
  tooling disclosure in this cover letter.
- Patches 7-8: Verify pointer equality on napi_reuse_skb() reuse, add
  tests for page_pool-backed head_frag non-reuse, GRO readability
  mismatch, mixed-readability IPv4 defrag + validate_xmit_skb_list(),
  spanning skb_send_sock_locked() with zero bytes sent, and strparser
  frag_list propagation / mid-message pull failure; synchronously kill
  and drain fragment queues on error paths; use kunit_skip() when
  CONFIG_STREAM_PARSER is not reachable.

Octavian Purdila (8):
  net: gro: free skb on napi_frags_skb() header pull failure
  net: gro: reset unreadable and pp_recycle in napi_reuse_skb
  net: gro: do not merge skbs with mismatched readability
  inet: frag: propagate unreadable flag during fragment reassembly
  net: skbuff, skmsg, strparser: reject unreadable frags
  tls: handle skb_copy_bits() errors in tls_strp
  net: kunit: test unreadable net_iov GRO handling
  net: kunit: test unreadable net_iov defrag and skb helpers

 net/core/dev.c            |  39 +-
 net/core/gro.c            |  21 +-
 net/core/net_test.c       | 875 +++++++++++++++++++++++++++++++++++++-
 net/core/skbuff.c         |  45 +-
 net/core/skmsg.c          |  18 +-
 net/ipv4/inet_fragment.c  |   2 +
 net/strparser/strparser.c |   6 +
 net/tls/tls_strp.c        |  64 +--
 net/tls/tls_sw.c          |   9 +-
 9 files changed, 1030 insertions(+), 49 deletions(-)


base-commit: 654084d994427e8c77dad06a906f851b4c1759c3
-- 
2.56.1.987.g2ec0ab4260-goog

