Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785625;
	b=Um9Zh+23u4kYUN3KGQMbqcRZt40vTwdGmwCdj6+0WIj3v9rmf3OsINBEmUJT7crIJadz
	 Xg6rCRpSIdiovUvvKQn9UwijoEr5EPXX56E/T/H87QH0FtEBMJ3GrCo/lKcWUiuq91pSL
	 +Edu0AiY3MBXJuKYHej6ikViogR0LYjgksQoAvDqM6MVw22C78SjWI9r8ZEb+4tbGTTto
	 Nb3PuHcYqyQVPCei26wDWTda8Z8KE7J+bV8kQk9wozhsRrkQ7YArfoKOiatord/2eeNhI
	 YVfBhp48L+fJdH/+XjnpooTFJMNJQ2qFSQgrj2hrcwtfhT3SggPaxQPrhYXwy7rGMgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785625;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=iehq5W1IUIzbJM8FTHJ10lwVUoHN4YCT1ae2zCuqGrI=;
	b=RBSSVfag0gGrjVe5N0kzdF2GdFp9g+EhLjB+4VSCSDvP5RuwrsBnOc+bW6heVzx5LFQE
	 VoWhaNiNkKYBTCPd6aibGhtQIOg1cNxTv95XyrgqP5FnyCbQQkLvrmq2VnBHdQthzPMuU
	 QLDr2XVqyr+TCTwtzUxrkI9othSLIqVvVsevsqEsFJds+AP6jYD47lYdIm7aiwoL43WTu
	 zWr6iD0Ttrj5jSEfiW3I1qSy/dXx9x8Fi9b+aSS/Zrfz/Dms2Ind4LCcu4lc3J2WMMPty
	 S1SIcnAlQE+5db0YjgZiKwAbL4WhWEF3VIm9f73iYI5QzSjZPDJj0Fn08mjkh874img==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tavip.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oqEr2dMX;
	arc=none smtp.remote-ip=209.85.214.199
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67B4B606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 03:07:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67B4B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tavip.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oqEr2dMX
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f08491d837so3358615ad.0
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 19:07:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796785625; x=1797390425; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iehq5W1IUIzbJM8FTHJ10lwVUoHN4YCT1ae2zCuqGrI=;
        b=oqEr2dMX21SweKa1QQBM1DpSmVvWZJuK1Cq1zWRS/reWKydiebTQ0piwFDCDhsk+hW
         4uRys07Yh8fQWubpvnqEtM1K1ItevuZYEvaz9rdESNybelB7RM8RaXtjo2iCa7S8M+ro
         0D0zYWNBRiwYKZvgyzn0xIfYlzeT0Thr1hhE2yQiqlXdZyv6r9pYg0E3upSit05qKIKp
         t/s0rzjK/2mZ7yRB26ia30dshIxqqQLVr+VoJtcdtbyHIPBGOgGUaEKRwQX7J935p2tk
         b3Cb+JjkHZj3d5ndjqw1MR+mw7Cb7gg/0In6OgnOy8YvqzSPqlaL8JGOprNVHeKEk0Y0
         ZNow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785625; x=1797390425;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iehq5W1IUIzbJM8FTHJ10lwVUoHN4YCT1ae2zCuqGrI=;
        b=NcQnikab3U88vfHoMoTzJFIf2mh+N44jcgfXwdpylC5kcA/TF9r+83zBYad20T1zE0
         D1oRJ7Ui2VJxpZ1Z8GkGBkpr5vVzXfrdATqnPaUD7NLIOGG5Fu0JINkNfZ2j8MxBxQKJ
         SHQtSYUnkY3Y1OD1HGtNE1jbPXwAnMMN5NAyXSIzP3r249x+TwauE7LaREXaEDQL9dU/
         36REcAJJ1Q9J6XTSvCrKXuhRqdk3E04vKeJ95LLa7CaSPb/7nYsdn9k/KesfQ7/qOjsp
         MCyyKvfPchdV2l7TzdpWDTODHb/04pFNF1qzpk1nYoMb/cQxHtn3kLQLyzyMoBWEieWz
         q7yg==
X-Gm-Message-State: AB4q+uE/wJEb8YpKA8SLMUd6EsFvgDyqCbfLtSuuXSMJF1VOGhYkktGp
	BTn3SMG3S5UontcRTlssE1QQPjlmvI5tnH/7SBWMgUhGboA4cBgRccqsA7NyTi4dI96yGtCU+ze
	UkleC0ymSZ5aMTABxFu4l+WpAtr2U8sWi/ahIPlFLe/jjs9yKRSS84vvmJEDvmBmcnQmfXuTHox
	54TfajmNsOWvS/xFRuHm7BS53Z+seIZ1s=
X-Received: from plfp11.prod.google.com ([2002:a17:902:e74b:b0:2e4:afb6:7889])
 (user=tavip job=prod-delivery.src-stubby-dispatcher) by 2002:a17:903:1a24:b0:2f0:53cd:8789
 with SMTP id d9443c01a7336-2f42c42752bmr11905695ad.21.1796785624403; Tue, 08
 Dec 2026 19:07:04 -0800 (PST)
Date: Wed,  9 Dec 2026 03:06:55 +0000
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
Message-ID: <cover.1796769075.git.tavip@google.com>
Subject: [PATCH net v3 0/8] net: fix unreadable net_iov skb handling across
 networking paths
From: Octavian Purdila <tavip@google.com>
To: netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
Cc: Mina Almasry <almasrymina@google.com>, Narcisa Vasile <narcisav.kernel@gmail.com>, 
	Stanislav Fomichev <sdf@fomichev.me>, Kaiyuan Zhang <kaiyuanz@google.com>, David Ahern <dsahern@kernel.org>, 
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
   Propagating head->unreadable also requires recomputing
   skb->unreadable on frag_list detach/trim/carve (ip_fraglist_init(),
   ip6_fraglist_init(), ___pskb_trim(), pskb_carve_inside_nonlinear())
   and validating all shinfo->frags[] and unreadable frag_list members
   in validate_xmit_unreadable_skb().

3. Generic skb helpers, skmsg, strparser, and kTLS (patches 5-6):
   __skb_to_sgvec() and __skb_send_sock() assume CPU-readable paged
   frags; sk_psock_skb_ingress_enqueue() and strp_recv() livelock on
   permanent unreadable-frag failures (and strp_recv() drops
   head->unreadable across frag_list appends); and tls_strp ignores
   skb_copy_bits() errors in WARN_ON_ONCE(), advancing lengths over
   uninitialized pages.

Patches 7-8 add KUnit regression tests in net_test covering GRO pull
failure, napi_reuse_skb() (both regular and page_pool-backed heads), GRO
readability mismatch, IPv4 defrag, frag_list detach/trim/carve,
validate_xmit_skb_list(), skb_to_sgvec(), skb_send_sock_locked(), and
strparser, verifying page_pool and dmabuf binding reference counts
remain balanced.

Verified with net_core KUnit tests in QEMU (32/32 pass).

Tooling disclosure:
An LLM coding assistant was used during code inspection and drafting the
fixes and KUnit tests. All patches were reviewed, edited, built, and
tested by the author.

Changes since v2:
https://lore.kernel.org/r/cover.1796673102.git.tavip@google.com

- Patches 1, 3, 6: Carried Reviewed-by from Narcisa Vasile (unchanged).
- Patch 2: Simplify the napi_reuse_skb() head guard to
  skb->pfmemalloc || skb->head_frag, since napi_get_frags() always
  allocates slab-backed heads (enforced by napi_get_frags_check()) and
  skb_free_head() only page_pool-recycles when skb->head_frag is set
  (Sashiko).
- Patch 4: Add skb_recompute_unreadable() and call it on frag_list
  detach in ip_fraglist_init() / ip6_fraglist_init(), after trimming in
  ___pskb_trim(), and after carving in pskb_carve_inside_nonlinear() so
  stale skb->unreadable does not remain on readable skbs; compute
  clone->unreadable from clone's frag_list in inet_frag_reasm_prepare();
  and validate all shinfo->frags[] (not just frags[0]) in
  skb_devmem_xmit_dev_ok() (Sashiko). Drop Reviewed-by due to code
  changes.
- Patch 5: Simplify skb_send_sock_readable() fast path to check only
  skb_frags_readable(skb), avoiding skb_shinfo loads on linear skbs and
  frag_list rescans on readable frag_list sends (Sashiko). Drop
  Reviewed-by due to code change.
- Patch 7: Guard skb_gro_receive_list() return values in
  netmem_unreadable_test_gro_mismatch() against creating a frag_list
  cycle / double-free if a regression occurs (Sashiko).
- Patch 8: Wrap line >80 columns flagged by checkpatch; skip IPv4 defrag
  tests if net.ipv4.ipfrag_time < HZ, flush and lock the socket before
  asserting strparser test state, and set head->unreadable on the
  synthetic frag_list test skb (Sashiko); add KUnit coverage for
  ip_fraglist_init(), pskb_trim(), pskb_extract(), and frags[1] devmem
  TX validation.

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

 include/linux/skbuff.h    |   21 +
 net/core/dev.c            |   40 +-
 net/core/gro.c            |   18 +-
 net/core/net_test.c       | 1001 ++++++++++++++++++++++++++++++++++++-
 net/core/skbuff.c         |   49 +-
 net/core/skmsg.c          |   18 +-
 net/ipv4/inet_fragment.c  |    7 +
 net/ipv4/ip_output.c      |    1 +
 net/ipv6/ip6_output.c     |    1 +
 net/strparser/strparser.c |    6 +
 net/tls/tls_strp.c        |   64 ++-
 net/tls/tls_sw.c          |    9 +-
 12 files changed, 1184 insertions(+), 51 deletions(-)


base-commit: 06fe740f7becfac128bb83c66326184e2c5ffa93
-- 
2.56.1.987.g2ec0ab4260-goog

