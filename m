Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648283;
	b=OR16CrxYm8bMdAkK4VbuBpMl0Ka7rb9cxclYkbDt4eV2dMbpWe7Kgz8V+i4JVhBwVJnm
	 M4E/Epk6SGoH9OcW7dkCvmqFSJS1mV5ntkIeQP7l2BfljbATMPSrmOWEabhnhEvNoST07
	 ydMMP9oAK6vVMSFZKLdc2Fd+t10+QAeYw6rk0003JpmSkTW6lmAx1Jisu6dheiqVd5O//
	 wUTbW9QQC1fxo9KNM/8XxQJaUOll1nd+QXOwezuLexCdys/2HGUBrFziMrGE9Tmy0TIhn
	 tLT3ybWNwEtUoT38NjzGqVv9kg6ePcWhCzXYsfZyUz3pVK3Cd2MFjwbMrNTq410VTvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648283;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=JFeEUZU9zBZOe7LhTNJNb4jZNkY/CYpAPZONqUIELaA=;
	b=ANAVn0ATQu5W2JOi9kK8gfAFSNvoRItGrU1Jcqt6f0wwabO04tcvId0P4DtaYCrZufHA
	 fPW6U4/oSXSEdtlxxTKQsa8wtYfvpdit3UwC7sgMAaL1ZQJRKUvljnCGUfOxOWZ2ES5QG
	 qFlEEVUQ0lb1dVx4LaEfIcGvwF0dTszRnBnV00k7foG/IZzimfsOgt30SH2XuKPwRSsxI
	 BpU6uxCVW/mwp1t4k5sP9D6k4cpr9nhgzAVBMTsLrPltpPTLm7/eX8i00B7SMd+kvF9zZ
	 MN6p4GOQehJbG7wzA9AnzAWS5oigJaU8YaOOh7ISLS8tdHyFcTctNfAKcRqfj8Csu0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=Yrs9mnrK;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92789606A6B3
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 12:58:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92789606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=Yrs9mnrK
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b87408c797so4229797a12.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 04:58:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1796648281; x=1797253081; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JFeEUZU9zBZOe7LhTNJNb4jZNkY/CYpAPZONqUIELaA=;
        b=Yrs9mnrK3ajXJZwCIRv1xTpBu67JS5QEXR8BLs1odjt9yb47pQofzw8sP87eLn1Ojx
         7A6M74Zck6SpQqBSrgjZHETfG+yC1TKcFHmLzyE3GjEoFHtIhHMPVniEfF4hZU0yG+b2
         Q2iHr+IpljDNjbXa4Pgg/qLd794EZXLo7W9c12lgm+TdaJJsl6tJqSYjNqq5SryQn+X4
         5K5/4ij0NnPcADA+2zm2Jn/t6CnOtH9koHkHeZtt/7WFNbnL6o/9ouDGhFF7ChOVc91R
         xKej4Bn4I6r1WLawEDKuHQ5prTY7diGIGLcWzO2a3NYNRkyYniT+7Z0jI256KgAr5gxC
         U4Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796648281; x=1797253081;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JFeEUZU9zBZOe7LhTNJNb4jZNkY/CYpAPZONqUIELaA=;
        b=NxpVqrwjc4ytEmHck0CIBTxUfWsBgrx5Gu3qQtSl8cB3NdW7G4KCz32A8qxldiAnp+
         fbOol/Y3P7I34ORRJJb3kyeLLPWqlIffd9vrLzMcOyOmYbccPmHkwBt8kiognqrCERCD
         Nlt6nbfhBV98boodm319MuxxBpmXk+My+OJ8xDZJwXMYI6iCxNzHMMkOkRpMLctmpB3x
         iNUg2dv+/Doxo0gtpXKAmNb5KkgYNGbrsHJxoyWxucfaAHm2qbXVkrjbr0a9l7VkMNCZ
         pgSuDjCGxNXwky3K0WFoHhnqOrKCBRo+D8zIYb11j1H+UBDDmCkKU+9Fr3X8ztqUm9qy
         1cXA==
X-Gm-Message-State: AB4q+uHNjoVr4P9r3UaXVueB6HW/4GcvHcUCpTHVegWXBpNjMODfFhQp
	7SaMcFCSn4qn7IXNgXKDu117UszueE5ngijLFO5W43b/vlrVDVDKxmW0TD+Dh32ru5c=
X-Gm-Gg: AZFdTZcnEyp16L1MJ0jEc5zmiEAGnxPgse3DCmFVTyLtvmPlwD0Ivf6MCAOzwxqyYPd
	q9qyBM2RlOtMGOHanoGInO1N82Yf70ecZt44N26rii7kYkpx5/U09pOn47kKry69GASnImcN3zQ
	pMMdpULFLRgxdg7q3aZkyAEH/vM8YtOUy6SiRK0Ir+Y7j34OcvWb1FV/3iE9d+9D7CSaUouKbf8
	pxw7RgBDbZJvsTMF58wAlbKP1cLohfiFdiB1ycLR5e4o8szPRKHpPI+DA06V9FOHKKc8kSUG0MV
	PhZ6nevkQI0aeY3wO2llsk0UbLenYGuWzqbb6DH+Lp0foRLOJ9SfgPSH94ASGjjnb+3ryFRlcV4
	HGHqX7L+H+5iVT+8qBovssp5oLDqyYppt4tC/1NKwaOWUaMXXEIXUP9mMu9LWGJcHU8dFipNxlZ
	WQMlCjom6GwNjJ6mitNnH2Cs6+xooy9Z7nk0ZtOGMP8QEaSmoXi7yPXFkjv3HVuqI20Yp+J6tuT
	kLKSGsbrC1QTIEXbBO/fgyuCJmS8gfsf74QUM2/jgAYqOgnLfDdfsrj7MYKslbXm/F7/nzHG9nW
	0hP1aM9XCpDho5TGQSnFrFSY7eZjHZsN8u4YWcjeaXnmo4sHnk2YrFZGDiSpP71rAzqLtvtiupn
	S9OQ6LnHM5asBR/8+mCuoa9CNUA+QgHsMUTdUnR5ub+5WE707UpnMMWeov4EhdbnS
X-Received: by 2002:a05:6402:c745:b0:6b5:4baf:ad96 with SMTP id 4fb4d7f45d1cf-6bcc1f2a94amr5300046a12.17.1796648280890;
        Mon, 07 Dec 2026 04:58:00 -0800 (PST)
Received: from cloudflare.com (2a01-110f-4920-e500-bd49-b4c8-fe58-8735.aa.ipv6.supernova.orange.pl. [2a01:110f:4920:e500:bd49:b4c8:fe58:8735])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbc00924asm3315069a12.31.2026.12.07.04.58.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:58:00 -0800 (PST)
From: Jakub Sitnicki <jakub@cloudflare.com>
Date: Mon, 07 Dec 2026 13:57:44 +0100
Subject: [PATCH net-next v2 07/10] selftests/bpf: Test passing metadata to
 netfilter hook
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
Message-Id: <20261207-bpf-meta-gated-tracepoints-v2-7-2a3082d3420e@cloudflare.com>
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

Add a TC -> netfilter cross-hook test for the metadata stash. A TC ingress
program tags the skb on loopback, and a netfilter program at
NF_INET_LOCAL_IN reads the stashed metadata.

Signed-off-by: Jakub Sitnicki <jakub@cloudflare.com>
---
 .../bpf/prog_tests/xdp_context_test_run.c          | 75 ++++++++++++++++++++++
 tools/testing/selftests/bpf/progs/test_xdp_meta.c  | 21 ++++++
 2 files changed, 96 insertions(+)

diff --git a/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c b/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
index 8669753cf545..8ec4544586af 100644
--- a/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
+++ b/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
@@ -2,6 +2,7 @@
 #include <test_progs.h>
 #include <network_helpers.h>
 #include <linux/ipv6.h>
+#include <linux/netfilter.h>
 #include <arpa/inet.h>
 #include "socket_helpers.h"
 #include "test_xdp_context_test_run.skel.h"
@@ -1274,6 +1275,78 @@ static void test_cgrp_egress_to_kfree_skb(struct test_xdp_meta *skel)
 		close(cgroup_fd);
 }
 
+/* Test metadata passing across TC ingress -> netfilter hook */
+static void test_skb_trace__nf(struct test_xdp_meta *skel, const char *name)
+{
+	LIBBPF_OPTS(bpf_tc_hook, tc_hook,
+		    .ifindex = 1 /* IFINDEX_LO */,
+		    .attach_point = BPF_TC_INGRESS);
+	LIBBPF_OPTS(bpf_tc_opts, tc_opts, .handle = 1, .priority = 1);
+	LIBBPF_OPTS(bpf_netfilter_opts, nf_opts,
+		    .pf = NFPROTO_IPV4,
+		    .hooknum = NF_INET_LOCAL_IN,
+		    .priority = 1);
+	struct bpf_link *reader_link = NULL;
+	struct bpf_link *tp_link = NULL;
+	struct netns_obj *ns = NULL;
+	int server_fd;
+	int ret;
+	int i;
+
+	reset_skb_trace_test_state(skel);
+
+	ns = netns_new(name, true);
+	if (!ASSERT_OK_PTR(ns, "netns_new"))
+		return;
+
+	tp_link = bpf_program__attach(skel->progs.skb_free);
+	if (!ASSERT_OK_PTR(tp_link, "tp_attach"))
+		goto cleanup_netns;
+
+	server_fd = start_server(AF_INET, SOCK_DGRAM, "127.0.0.1", 0, 0);
+	if (!ASSERT_GE(server_fd, 0, "start_server"))
+		goto cleanup_tp;
+
+	ret = bpf_tc_hook_create(&tc_hook);
+	if (!ASSERT_OK(ret, "bpf_tc_hook_create"))
+		goto cleanup_server;
+
+	tc_opts.prog_fd = bpf_program__fd(skel->progs.tc_meta_write);
+	ret = bpf_tc_attach(&tc_hook, &tc_opts);
+	if (!ASSERT_OK(ret, "bpf_tc_attach"))
+		goto cleanup_tc;
+
+	reader_link = bpf_program__attach_netfilter(skel->progs.nf_meta_read,
+						    &nf_opts);
+	if (!ASSERT_OK_PTR(reader_link, "attach_nf"))
+		goto cleanup_tc;
+
+	if (send_loopback_udp(server_fd))
+		goto cleanup_reader;
+
+	/* Poll every 10 msec up to 1 sec */
+	for (i = 0; i < 100 && !skel->bss->test_pass; i++)
+		usleep(10000);
+	ASSERT_TRUE(skel->bss->test_pass, "test_pass");
+
+	/* Wait for all tracked skbs to be freed */
+	for (i = 0; i < 100 && skel->bss->tracked_count > 0; i++)
+		usleep(10000);
+	ASSERT_EQ(skel->bss->tracked_count, 0, "tracked_count");
+	ASSERT_TRUE(is_map_empty(skel->maps.meta_map), "stash drained");
+
+cleanup_reader:
+	bpf_link__destroy(reader_link);
+cleanup_tc:
+	bpf_tc_hook_destroy(&tc_hook);
+cleanup_server:
+	close(server_fd);
+cleanup_tp:
+	bpf_link__destroy(tp_link);
+cleanup_netns:
+	netns_free(ns);
+}
+
 void test_skb_trace_cross_hook(void)
 {
 	struct test_xdp_meta *skel = NULL;
@@ -1292,6 +1365,8 @@ void test_skb_trace_cross_hook(void)
 		test_skb_trace__tcp_ingress(skel, "tc_to_skops", READER_SKOPS);
 	if (test__start_subtest("cgrp_egress_to_kfree_skb"))
 		test_cgrp_egress_to_kfree_skb(skel);
+	if (test__start_subtest("tc_to_nf"))
+		test_skb_trace__nf(skel, "tc_to_nf");
 
 	test_xdp_meta__destroy(skel);
 }
diff --git a/tools/testing/selftests/bpf/progs/test_xdp_meta.c b/tools/testing/selftests/bpf/progs/test_xdp_meta.c
index 8fd45bbe5424..27f3039de36f 100644
--- a/tools/testing/selftests/bpf/progs/test_xdp_meta.c
+++ b/tools/testing/selftests/bpf/progs/test_xdp_meta.c
@@ -891,4 +891,25 @@ int BPF_PROG(tp_kfree_meta_read, struct sk_buff *skb)
 	return 0;
 }
 
+#define NF_ACCEPT 1
+
+SEC("netfilter")
+int nf_meta_read(struct bpf_nf_ctx *ctx)
+{
+	struct __sk_buff *skb = (struct __sk_buff *)ctx->skb;
+	__u8 *meta_have;
+
+	if (!skb)
+		return NF_ACCEPT;
+
+	meta_have = bpf_map_lookup_elem(&meta_map, &skb);
+	if (!meta_have)
+		return NF_ACCEPT;
+	if (!check_metadata(meta_have))
+		return NF_ACCEPT;
+
+	test_pass = true;
+	return NF_ACCEPT;
+}
+
 char _license[] SEC("license") = "GPL";

-- 
2.43.0

