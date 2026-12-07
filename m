Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648274;
	b=37xu8mLkOBIF14MHpro/RC3QvJBXwVsKe9/7wa+NbAK9kAB9nxZU0tFKqlywhqjMK+A+
	 +aZUWymy6OIlOTJsIGRjYEuPCG4fNCFfHF4qzxU76awvjGm8Z3SkQQb2iz/a2TETXgaGI
	 G++HX/RyF42hPGwsn5yxa2InaWgwZbgo0MvJOTk7kAQIyNpS2ozmam9pxQtVVbLPRgrNh
	 XUVWLMxRYd9YA/WEvq3mkmA86WTvqMXaO11/ZTc+GUWROnEQcG8Syw9jHjBXzny5gjzMh
	 zJYeO/u1GGNQCfb5e8g1oWZEjZx7wF8OnjE96J0ffHe4BMbg/qjazxiggw+w3jIPfXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648274;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=w80br9S9UATtWBm8Tbp34w4NrtGr7Iu+lvr7AbP1ebM=;
	b=ftBqSTpB5/siBm8B2ZN55BHL7MakEdB/2nzoCqt/L3h8AapsD3xv3ZK6xxMEsZ3jYDvy
	 FoDBkkJZqoZAVbLDtW+UC7ZqrEErml8H9SCbV/oZCHggTjanmVUf7/KMsj6ZXvFG3+h5I
	 bevtJRtgawjh1eNgBebrm6SbvbTkLZzZFnJ7Z5v2VPOpMra6EP7GJypYII1Jj3X/oywKo
	 Y/a/FUjgMeX18TOVavaqOlRo7LsyKpI1XgBXgDDqYeGXi4VGyDe6opeZ8lt0pL86WEtJ4
	 moWfadd0QhiDQ5vFBHL78ZDTrsfGySJO/hHXy+Jpu/pLIN6O9YN/g/JUB9QwAMaZcWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b="Vs2/O7sm";
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B8E5606A31D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 12:57:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B8E5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=Vs2/O7sm
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c5552751333so153773366b.3
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 04:57:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1796648272; x=1797253072; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=w80br9S9UATtWBm8Tbp34w4NrtGr7Iu+lvr7AbP1ebM=;
        b=Vs2/O7smJoLRqXoWoch9PGQNQ6COE2az5TCkzms3WaXhxBpa3cf0/57jGMHqkysr/f
         8nfYbp+P2svhJrpF+YL4PwDCCWxndyRSeFkNV7z+dNoZmzYHnJeiZNLGmnx1sjH56AP6
         K6Jskzcxsy7vr2QidDmCYTNUVup15AqkWm+C8SEv/mAPkLiX4NHH7kzV9g3APw+kyc9J
         7gDr77sEg9SPUL7Vbdpbepc72AOEPSbdsCRiL7qkOsxuND3UnDUOGaYTmLZczFjlfHCV
         AYDANLaUg8mz/woy9Y5akVk5xp5WwKms+dw1RZvGFSktdWtKNmP/VY6lFaWB1lB76YpX
         Sg0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796648272; x=1797253072;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=w80br9S9UATtWBm8Tbp34w4NrtGr7Iu+lvr7AbP1ebM=;
        b=oCp1RhKpcUh0DEvRImzyzx+vSNjrcOOUhEJhXjwCsJeM9KT3RafcFENZgP0InXoG1x
         htozLl1DZe7GNxpTV7EbeWKeTd0JUti5kOupWywppeFopam0Ya7Mu3BWY6tm9ZRuSn0w
         GDqJwEANROJhIMmABAvJFaBzBftk0KOVRppYvcQvVw7vpWYSdn3HsrEj2KBrSF1DAOWQ
         E5MU5olqXXDM5zAmGRPkEjTHkbilrkmOGr14K60aZxwxsJy86W8Er61vovpH9bM+X1Ky
         iY2YesCVM1npSrzRTzCfQ/NSETjcUCrIH2Ns8McMTA0KIKeQBM4NTasRD7CPPBBBhys5
         xePQ==
X-Gm-Message-State: APuU4Z9qgUo2YqeYbnP1rYKOyoyBweUjYasQaH0S2vtapyqf1IrYZHa0
	MQOEAyIs8cUSBvQQ1nhbki7bN2ZYWfOCmKedNOryj4vWgJlKJPt5xZN7E1gxOpyA0Qw=
X-Gm-Gg: AZFdTZcr3bEzAsUkTAh991gsz3bjl975IgrWD4Jpm5vUUMnB72/WnQBCEbLs8CbqTzl
	P8LppWpXOjQqVCLwsIkGsiJuzRg+AFY2nWVg6ieBsRE1CSb/hgTZx7aV1cmnRrpyHMmmdUhxfW8
	zLaYPfm2So7BpAqSxYkP3sncUMtdWZR8U0+k4FwakA847GfqhfA+VWOcn+nCGjY7xLJkagW/GyU
	+y5CLtf6C6hKjvrdgAmAJ0dFt9DNQbqmR/Xi4SojYUDOGiA2ae09pMeM2tc0X6vpoqijB+ib82Z
	SlxCd03DHHebjgc3cGozJZKfRzAZ6QED1iYtGG0roQu4acAA4A7DcMZRuVzNPBHwanjtWWZTctX
	7YKUc/xds/TaX97+cauVUgDQbEKnp8WsawBn2ngVnOzq1uTl2dG3+/PLn6WlkJRSdRcBBI10EDx
	yDyXIuoQMgHSePPt61GXpuy6Ec7NfL2giB1DBlf5wmQyTwKFEeBbgfLhJ1SGy4hu/rBPKDP01eb
	6fKo0Xc3rBaoY/+e/5wPnscPVpZzUVyc0XMFgfbNdPXUC64ht7SimqMoOVU4IDenplbG69+j1p2
	YaBE87VPkFCKQ2J7n+Hc4I7QyzkO5W1yZa+Jvly4YSzGCj94AEQCkWGWDFmVIpfvWqyIqNvKJQD
	5+QJ3vsS6JgJVSIEQ49Aff9PU2kE/NYto6bUNB+/YWds=
X-Received: by 2002:a17:907:2d0f:b0:c55:46d2:ad17 with SMTP id a640c23a62f3a-c5546d2af07mr298645066b.48.1796648271876;
        Mon, 07 Dec 2026 04:57:51 -0800 (PST)
Received: from cloudflare.com (2a01-110f-4920-e500-bd49-b4c8-fe58-8735.aa.ipv6.supernova.orange.pl. [2a01:110f:4920:e500:bd49:b4c8:fe58:8735])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5536c7e210sm217331566b.73.2026.12.07.04.57.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:57:51 -0800 (PST)
From: Jakub Sitnicki <jakub@cloudflare.com>
Subject: [PATCH net-next v2 00/10] Conditional tracepoint skb release (was
 gated skb tracepoints)
Date: Mon, 07 Dec 2026 13:57:37 +0100
Message-Id: <20261207-bpf-meta-gated-tracepoints-v2-0-2a3082d3420e@cloudflare.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAEGtFmsC/32OQQ6CMBREr0L+2m9KaRBdeQ/DorS/UIMtaQvBE
 O4uoGuXk5l5MwtECpYi3LIFAk02Wu82wU8ZqE66ltDqTQNnvGRXLrAZDL4oSWxlIo0pSEWDty5
 FFPJS5EYzMqWADTAEMnY+4A9wlNDRnKD+OnFsnqTSzt6znY3Jh/fxY8qPxm+y+jc55ciwEkI3p
 qCctLmr3o/a9DLQWfkX1Ou6fgBNgIiS5QAAAA==
X-Change-ID: 20260924-bpf-meta-gated-tracepoints-4a731fd0ef64
To: netdev@vger.kernel.org, Alexei Starovoitov <ast@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Kuniyuki Iwashima <kuniyu@google.com>, 
 Paolo Abeni <pabeni@redhat.com>, Stanislav Fomichev <sdf@fomichev.me>
Cc: bpf@vger.kernel.org, kernel-team@cloudflare.com, 
 Daniel Borkmann <daniel@iogearbox.net>, 
 John Fastabend <john.fastabend@gmail.com>, 
 Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
 Emil Tsalapatis <emil@etsalapatis.com>, 
 "David S. Miller" <davem@davemloft.net>, Simon Horman <horms@kernel.org>, 
 Jesper Dangaard Brouer <hawk@kernel.org>, 
 Willem de Bruijn <willemdebruijn.kernel@gmail.com>, 
 Eric Dumazet <edumazet@kernel.org>
X-Mailer: b4 0.16.0

I had high hopes for the gated skb tracepoints [1] but iterating over
implementation to cover all the corner cases made me question that
direction.

In short - skb's lifecycle is a complex beast and that leads to tracepoints
peppered over the network stack if you want all the paths covered.

This series covers just the bare minimum to be useful by itself -
tracepoint for skb release, meaning consumed or dropped, so BPF progs can
clean up their metadata stash.

Covering skb_clone/copy is another can of worms, which I don't want to
open in the same series. It quickly gets quite messy once you realize you
have to handle GSO segmentation, IP fragmentation, TCP coalesce/collapse,
and more exotic corner cases.

Nevertheless, I gave it a fair shot and ended up with patch that is too
intrusive for my taste despite having left out a few things out of
scope (kTLS, IPTFS, TCP MTU probes). I posted the patch at [2] so everyone
can form their own opinion.

* What's next?

I strongly suspect we don't want a bunch of new tracepoint call sites
sprayed over the network stack, while it looks like this is what it will
take to cover skb copy/clone events. This patch set can be the starting
point for this work but I personally wouldn't go down this route.

So unless there's a strong preference from the maintainers toward skb
tracepoints then I'm ready to give up on that idea and go back to the skb
extension for BPF patch set [3].

Regarding the implementation in patch 1, I want to address a couple
questions that I might come up up front:

* Can we just piggyback on existing trace_kfree/consume_skb?

If we do only that then we lack coverage for skbs that tcp consumes and
frees directly like ACKs (see calls to __kfree_skb() in tcp_input.c).

Having a new event emitted from skb_release_head_state() is the best
compromise I found and even that doesn't cover all the paths.

(There is also another smaller gap - when we call kfree_skb_napi_cache from
skb_attempt_defer_free nodefer branch. But that seems like an oversight
that could be patched up.)

* Can we colocate the conditional tracepoint with skb_ext release?

Yes, that's the idea that I've tried to follow. The trace_skb_release event
is colocated with skb_ext_reset/put with one exception - udp skb
handling. skb extensions get released early when enqueuing the
skb (udp_try_make_stateless), while the skb_release event gets emitted late
when the stateless udp skb ends its life (__consume_stateless_skb).

* Performance (update)

I've re-run the benchmarks for completeness.

| variant           | Δ busy         | ns/pkt @146k |
|-------------------|----------------|--------------|
| gated tracepoints | +15.1 ± 1.7 pp | ≈ +1033      |
| bpf skb ext       | +6.6 ± 1.1 pp  | ≈ +450       |

Setup:
- 146k pps spread over 3 flows,
- 36B UDP msgs over loopback,
- 6 measured vCPUs on pinned cores clamped @ 2.7 GHz,
- per-packet metadata on every packet,
- KVM halt polling disabled on host.

Full benchmark results + setup + code on GH as before [4].

Thanks,
-jkbs

[1]: https://lpc.events/event/20/contributions/2549/
[2]: cdc434a10e65 ("bpf: Add a gated skb_copy tracepoint for metadata propagation")
     https://github.com/jsitnicki/linux/commit/cdc434a10e653dac7cecb13230373c3bbfc6ec94
[3]: https://lore.kernel.org/all/20260814-bpf-meta-inside-skb-ext-v1-0-767edd862656@cloudflare.com/
[4]: https://github.com/jsitnicki/skb-metadata-bench

Signed-off-by: Jakub Sitnicki <jakub@cloudflare.com>
---
Changes in v2:
- Drop bpf_skb_fclone_orig kfunc from series. Will address TCP egress use
  case once we have the basics covered.
- Switch added bpf helpers to take pointers to __sk_buff and drop the
  unnecessary verifier change that made kfuncs accept projection where
  respective kernel context pointer was expected.
- Use TRACE_EVENT_CONDITION/TP_CONDITION(skb->traced) for the gated
  tracepoints instead of open-coded skb_maybe_trace_*() wrappers
- Drop CONFIG_SKB_GATED_TRACEPOINTS option now that the skb->traced check
  happens after the static-key check thanks to TP_CONDITION
- Drop gated tracepoints for skb clone/copy from scope.
- Rename trace_skb_free to trace_skb_release to reflect that it covers both
  skb consume and drop event.
- Report -EBUSY from bpf_trace_skb() when skb is shared (Sashiko)
- Rely on bpf_map_get_next_key->ENOENT in tests to detect empty RHASH
  (Sashiko)
- Ensure test cleanup doesn't touch init nets TC hook (Sashiko)
- Use unique names for test namespaces to avoid races in parallel
  test runs (Sashiko)
- Terminate tests when metadata stash is empty rather than when first
  tagged packet has been freed to avoid flakiness (Sashiko)
- Link to v1: https://patch.msgid.link/20260928-bpf-meta-gated-tracepoints-v1-0-844dbf3e1edf@cloudflare.com

---
Jakub Sitnicki (10):
      bpf: Add a conditional skb_release tracepoint for per-packet metadata
      selftests/bpf: Basic tests for metadata passing with gated skb tracepoints
      selftests/bpf: Test passing metadata across veth and GRE
      selftests/bpf: Test metadata passing to cgroup_skb and sk_filter hooks
      selftests/bpf: Test passing metadata to sock_ops and LSM hooks
      selftests/bpf: Test passing metadata to kfree_skb tracepoint
      selftests/bpf: Test passing metadata to netfilter hook
      selftests/bpf: Test passing metadata to/from LWT hooks
      selftests/bpf: Test passing metadata to seg6local End.BPF hook
      selftests/bpf: Test passing metadata to sk_skb stream verdict hook

 include/linux/skbuff.h                             |    2 +
 include/trace/events/skb.h                         |   28 +
 net/core/filter.c                                  |   72 ++
 net/core/net-traces.c                              |    1 +
 net/core/skbuff.c                                  |    6 +
 .../selftests/bpf/prog_tests/socket_helpers.h      |    1 +
 .../bpf/prog_tests/xdp_context_test_run.c          | 1092 +++++++++++++++++++-
 tools/testing/selftests/bpf/progs/test_xdp_meta.c  |  290 ++++++
 8 files changed, 1487 insertions(+), 5 deletions(-)

