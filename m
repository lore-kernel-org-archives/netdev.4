Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648276;
	b=AORlMHXvRDXMVNyvEoFDlqfKNmOl1U+RWg/kjrE56LRejUIJh/XRgR41rGdvryiFXbI7
	 2Zp7tY30Zo6q0HKwGUpMQysnNbgTgbg95/fdj2TcUsRoK2Hc1E5JUXkMyboWEqaKcqcma
	 A60dEVTQjSNevwpEa0Pr/POEelqvkcEOmrUAxYmyVJX0tfl6LenjB6lmNAajMmLbtTUF0
	 K0zaIRGrNSqu+MAM7Phyb7hcUMoAc8yZkugXYYNzYeQS/QoQ2o2cWF8kRvmZhtFLsHnOr
	 pW5abXKbGy0aojxVwqR8ne/f6XVZX5ckHtpVh+oo/AX9cFHaStyEwAXx33hQMLTD0BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648276;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=ftDawf3tKBv22M8mtzkgC8+ZDvkx6JNTAM56u7me46c=;
	b=QvEjkDzq0JAKt4IX3ryaMzW/T//JEafX7+q25tRBJn37tcXUIMvFgGbRLAFd2qsxn988
	 4PdJNdhMG1R3bQTXAIOx8lqBryxCf2uGxRuo5AsSX6gPCZn4mMmgpLc1bK4tUSktqy7oh
	 EeJNPhTSci4sVQzO0BEs+IrW3JTt0qjJJA809qBysJ3TUOExnBWBMxVD1UFdHBzTY/+5p
	 zF92iyBlkpGE5dtrrrLwBALL5zy0ujfXRXOQ2LK1hEQZUuoE51cErAYrXv99/7ieTUGN/
	 sLiYeHjEBidLqmf6Omibgt7Kbtiei06CJqTorjODpDEqFMzbhXbCnTe7V7S3FEBhK5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=NCs0B2VP;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8982606A682
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 12:57:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8982606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=NCs0B2VP
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c526cd606f0so346940166b.3
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 04:57:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1796648274; x=1797253074; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ftDawf3tKBv22M8mtzkgC8+ZDvkx6JNTAM56u7me46c=;
        b=NCs0B2VPP+wBefWE2xR+jeIEiGxfdDQd9NaoBrBTcdVtgyJrPtAePDMMhsjp8z8hjs
         cQVOSIPAQVlC4mC+xveU3C7LHEP6MpytTVryeK1uyrqeS0RJqVrb8nEodQIMI2YqoYXw
         S9rTlSaprz0rNSJPpae9fDmh7GczMzfk6vX2N8+/W0qs8ebwY0PQy2ZYKOOr/ZNrF9hB
         +JQCiHwEylZovhWj5G947HZU47PqgOJ8x2EunL/cH1AYQhXwxrf9Ray5Pg4eQfM/VXCW
         EvUqbyQxaiLiDHEIClS6PuGreDIMGqhdzg3+i+4I/wB9orDGRIqACwwSD5sVtmCxyPSA
         Yrwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796648274; x=1797253074;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ftDawf3tKBv22M8mtzkgC8+ZDvkx6JNTAM56u7me46c=;
        b=Z8nMk/1vEkunjHtna24Ji41m4XNNp46G1tikVCoE4WyyKgExMSXovVpmS+D/kc35E1
         s7+v1SD0d9f1zZttX7lh7Mg7+bkRxLFsDd/dsm/f9lfvVfOkyy2D+giNk6X/4nX7zNay
         xbNL0MJF+BoliDTBPU8EjE3Y+GLKzc2M1p0jLNc+ycwUDxVxKaCB+q9cUX61Fs/xTHIi
         iPxoqQUp6qX88/62/OA+bpA1G1bb74HhFK/NwFL3Q4EQzqDP+T/bnULJGIu/wpHL3YQm
         7TD2zgmuZ6jG9JwXxNtRvhut9HWnEScvnbZhU4zZtWprOob06m1PnDggrSB0qngXtzOM
         bkKg==
X-Gm-Message-State: AB4q+uEm8LJKGkFglkZVbStBLoPQQ1FyAU3jg2q7BeLLxFJd7CARoODq
	1u6zcUKGT/Rd4aeMLoFOkF2ZQ2Q9gZCs4oxayIK2jtT8E5Uh7oidt/CxKhnaUAjbH+Y=
X-Gm-Gg: AZFdTZfGNTrgjTuEmdVQm/D7XnLQXXh68MyZFpTcPluRT28+5sjiMGfHc1+eBLiXqVc
	B876g2ifv12VyCC4FeSneN5fStNBgHpma2hqjk8ov1WlJfv3Q4qMAmGCF+yYyZ0OBw9q+0IeQqo
	MTiqotRqKZn0H03Htd3JiOLxmsuCabCMHJofQocunru8O6tmHdNg+7n5z3mGrMJZzLRwXB+y4Py
	HOk9kuUQDY/a6mr2peGWoY97GH2sgxzuYcmHtRVUGeSzkBSQtISSzUxnfJpxViDRnYXJd6YufUp
	AkGSIZB39Hg1eGiaCvepyhg7P5D3nk1lIM1ntYlYZhUp9coaM+Ox5M0JCD34SfoG7w1Xo6TbDtk
	961eWmTqMW3TL3vp/W3M4RuVBdwz/thTlcaJETmLyooNJgtwrOmXpTkXgzhX5nJ1tev7Gl1U0gx
	WuqLYRbOKQ9TMcFZPKqhLDEV1rekEkUZ9TvjXHx5OaGJNqWP6v8bLALUNahKk1Ac/cWkP7szcK2
	L4nz+1rDWQFDvwrDl+zgIlc0pnKg/W3hVnBm2Vl9tnszxNpl4XTOu51c1WcMM930YHIyhzNE4pf
	FGbkLHFhbV1dhDLJMVYVYArKFzQBcM2LFcmGpTvzHKr4gf9Wwrxf5i0fxZ3Fy6liVlZLob7GyyD
	uAPTsXH6P6BA+lZ70byRm1tp0PvV+H5qsAPPIb6a/znQbkm95tc6cs69FGi9PAe1u
X-Received: by 2002:a17:907:96aa:b0:c55:5185:3a40 with SMTP id a640c23a62f3a-c55518543aamr225875766b.11.1796648274347;
        Mon, 07 Dec 2026 04:57:54 -0800 (PST)
Received: from cloudflare.com (2a01-110f-4920-e500-bd49-b4c8-fe58-8735.aa.ipv6.supernova.orange.pl. [2a01:110f:4920:e500:bd49:b4c8:fe58:8735])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3b724esm421462266b.42.2026.12.07.04.57.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:57:53 -0800 (PST)
From: Jakub Sitnicki <jakub@cloudflare.com>
Date: Mon, 07 Dec 2026 13:57:39 +0100
Subject: [PATCH net-next v2 02/10] selftests/bpf: Basic tests for metadata
 passing with gated skb tracepoints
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-bpf-meta-gated-tracepoints-v2-2-2a3082d3420e@cloudflare.com>
References: <20261207-bpf-meta-gated-tracepoints-v2-0-2a3082d3420e@cloudflare.com>
In-Reply-To: <20261207-bpf-meta-gated-tracepoints-v2-0-2a3082d3420e@cloudflare.com>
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

Cover metadata passing where test programs stash per-packet metadata in a
hash map (meta_map) keyed by the skb address, tag packets as traced with
bpf_trace_skb(), and reclaim entries from the tp_btf/skb_release
tracepoint.

The write_read subtest stashes metadata at tap ingress, reads it back on
the same hook after a device round trip, and verifies the release
tracepoint drained the meta_map.

Make the accounting idempotent because skb_release can fire more than once
for the same shell: decrement tracked_count only when deleting an entry
actually succeeds.

Signed-off-by: Jakub Sitnicki <jakub@cloudflare.com>
---
 .../bpf/prog_tests/xdp_context_test_run.c          | 79 ++++++++++++++++++++--
 tools/testing/selftests/bpf/progs/test_xdp_meta.c  | 58 ++++++++++++++++
 2 files changed, 132 insertions(+), 5 deletions(-)

diff --git a/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c b/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
index 448807676176..6adbe31cdf70 100644
--- a/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
+++ b/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
@@ -16,6 +16,7 @@
 #define DUMMY_NAME "dum0"
 #define TAP_NETNS "xdp_context_tuntap"
 #define LWT_NETNS "xdp_context_lwt"
+#define SKB_TRACE_NETNS "skb_trace_tuntap"
 
 #define TEST_PAYLOAD_LEN 32
 static const __u8 test_payload[TEST_PAYLOAD_LEN] = {
@@ -331,10 +332,11 @@ void test_xdp_context_veth(void)
 	netns_free(tx_ns);
 }
 
-static void test_tuntap(struct bpf_program *xdp_prog,
-			struct bpf_program *tc_prio_1_prog,
-			struct bpf_program *tc_prio_2_prog,
-			bool *test_pass)
+static void __test_tuntap(const char *nsname,
+			  struct bpf_program *xdp_prog,
+			  struct bpf_program *tc_prio_1_prog,
+			  struct bpf_program *tc_prio_2_prog,
+			  bool *test_pass)
 {
 	LIBBPF_OPTS(bpf_tc_hook, tc_hook, .attach_point = BPF_TC_INGRESS);
 	LIBBPF_OPTS(bpf_tc_opts, tc_opts, .handle = 1, .priority = 1);
@@ -345,7 +347,7 @@ static void test_tuntap(struct bpf_program *xdp_prog,
 
 	*test_pass = false;
 
-	ns = netns_new(TAP_NETNS, true);
+	ns = netns_new(nsname, true);
 	if (!ASSERT_OK_PTR(ns, "create and open ns"))
 		return;
 
@@ -396,6 +398,15 @@ static void test_tuntap(struct bpf_program *xdp_prog,
 	netns_free(ns);
 }
 
+static void test_tuntap(struct bpf_program *xdp_prog,
+			struct bpf_program *tc_prio_1_prog,
+			struct bpf_program *tc_prio_2_prog,
+			bool *test_pass)
+{
+	__test_tuntap(TAP_NETNS, xdp_prog, tc_prio_1_prog, tc_prio_2_prog,
+		      test_pass);
+}
+
 /* Write a packet to a tap dev and copy it to ingress of a dummy dev */
 static void test_tuntap_mirred(struct bpf_program *xdp_prog,
 			       struct bpf_program *tc_prog,
@@ -693,3 +704,61 @@ void test_xdp_context_lwt_encap(void)
 
 	test_xdp_meta__destroy(skel);
 }
+
+static bool is_map_empty(struct bpf_map *map)
+{
+	void *key;
+
+	return bpf_map_get_next_key(bpf_map__fd(map), NULL, &key) &&
+	       errno == ENOENT;
+}
+
+static void reset_skb_trace_test_state(struct test_xdp_meta *skel)
+{
+	int fd = bpf_map__fd(skel->maps.meta_map);
+	void *key;
+
+	while (!bpf_map_get_next_key(fd, NULL, &key))
+		bpf_map_delete_elem(fd, &key);
+
+	skel->bss->test_pass = false;
+	skel->bss->tracked_count = 0;
+	skel->bss->write_done = false;
+}
+
+static void test_skb_trace__tuntap(struct test_xdp_meta *skel)
+{
+	struct bpf_link *link;
+	int i;
+
+	reset_skb_trace_test_state(skel);
+
+	link = bpf_program__attach(skel->progs.skb_free);
+	if (!ASSERT_OK_PTR(link, "prog_attach"))
+		return;
+
+	__test_tuntap(SKB_TRACE_NETNS, NULL /* xdp */, skel->progs.tc_meta_write,
+		      skel->progs.tc_meta_read, &skel->bss->test_pass);
+
+	/* Wait for all tracked skbs to be freed */
+	for (i = 0; i < 100 && skel->bss->tracked_count > 0; i++)
+		usleep(10000);
+	ASSERT_EQ(skel->bss->tracked_count, 0, "tracked_count");
+	ASSERT_TRUE(is_map_empty(skel->maps.meta_map), "stash drained");
+
+	bpf_link__destroy(link);
+}
+
+void test_skb_trace_basic(void)
+{
+	struct test_xdp_meta *skel = NULL;
+
+	skel = test_xdp_meta__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "open and load skeleton"))
+		return;
+
+	if (test__start_subtest("write_read"))
+		test_skb_trace__tuntap(skel);
+
+	test_xdp_meta__destroy(skel);
+}
diff --git a/tools/testing/selftests/bpf/progs/test_xdp_meta.c b/tools/testing/selftests/bpf/progs/test_xdp_meta.c
index 08b03be0b891..2c841c7bd979 100644
--- a/tools/testing/selftests/bpf/progs/test_xdp_meta.c
+++ b/tools/testing/selftests/bpf/progs/test_xdp_meta.c
@@ -3,9 +3,11 @@
 
 #include <bpf/bpf_endian.h>
 #include <bpf/bpf_helpers.h>
+#include <bpf/bpf_tracing.h>
 #include <errno.h>
 
 #include "bpf_kfuncs.h"
+#include "bpf_misc.h"
 #include "bpf_tracing_net.h"
 
 #define META_SIZE 32
@@ -689,4 +691,60 @@ int helper_skb_change_proto(struct __sk_buff *ctx)
 	return TC_ACT_SHOT;
 }
 
+struct {
+	__uint(type, BPF_MAP_TYPE_RHASH);
+	__uint(map_flags, BPF_F_NO_PREALLOC);
+	__uint(max_entries, 128);
+	__type(key, struct __sk_buff *);
+	__type(value, __u8[META_SIZE]);
+} meta_map SEC(".maps");
+
+bool write_done;
+int tracked_count;
+
+static void write_meta(struct __sk_buff *ctx, void *map)
+{
+	if (bpf_map_update_elem(map, &ctx, &meta_want, BPF_NOEXIST))
+		return;
+	if (bpf_trace_skb(ctx, 0))
+		return;
+	__sync_fetch_and_add(&tracked_count, 1);
+	write_done = true;
+}
+
+/* Stash test metadata in the meta_map, keyed by the skb address */
+SEC("tc")
+int tc_meta_write(struct __sk_buff *ctx)
+{
+	if (!is_test_packet_tc(ctx))
+		return TC_ACT_SHOT;
+
+	write_meta(ctx, &meta_map);
+	return TC_ACT_UNSPEC;
+}
+
+/* Read test metadata stashed in the meta_map on the same hook */
+SEC("tc")
+int tc_meta_read(struct __sk_buff *ctx)
+{
+	__u8 *meta_have;
+
+	meta_have = bpf_map_lookup_elem(&meta_map, &ctx);
+	if (!meta_have)
+		return TC_ACT_SHOT;
+	if (!check_metadata(meta_have))
+		return TC_ACT_SHOT;
+
+	test_pass = true;
+	return TC_ACT_UNSPEC;
+}
+
+SEC("tp_btf/skb_release")
+int BPF_PROG(skb_free, struct sk_buff *skb, void *location)
+{
+	if (!bpf_map_delete_elem(&meta_map, &skb))
+		__sync_fetch_and_sub(&tracked_count, 1);
+	return 0;
+}
+
 char _license[] SEC("license") = "GPL";

-- 
2.43.0

