Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648280;
	b=PSke9BHzxGw4DnvUyl4D3bx5VwGRRG1oULcm98BSRHmcMwsuBqAFy7qogIOkfsMDSxTt
	 a8fZP/9S9ay2zu/gwl7Hft3QIDNgcQ5W2wjDLVY2avCj/U0tLTz3VwTVLaZPgvTVluYy/
	 fE1TgHIpbjiLtcR5T+XIj/KqA7DBpkRAg3L+9fpx0RPdvi4r1sjWU+Idd4cxwAHhEO8gx
	 9hk0gjyte4IjxqS2RJ2W3jWkxRnO5tbWGtHQgmSg83y04jUXsNhCBRBsgTrR6mMDeDrEw
	 4M/W04Kfifzt0T+yhXktAPVcg3Mmjgar4tG+5ctxshTRIzYP9L3zCl0FjK5qTGcBchA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648280;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=KZy/QUK4Sx8I6hw+A0VQS22iilXjx6ypsBQupMBltvA=;
	b=pY7BXjU3JgHh3Vp9I4g3DbwqoPt04fSoC3xsK7sw1nsowTwtRAIx7fBYL5N1XL226qj6
	 WFC42KfYY2ohiZO54eu59zO3Y84uCsmiqxrbSVv+nqHEnpFtgptp3GbnyZ/Qu/ppAN5NU
	 EYsm9SjT+Wndaq5wBXZhT962UhKL7yiAU+nq06mAPeYAxV3LbqA5iZuQ+52IP9wpiOOyr
	 p6PWsI3S5rAKx0xHiqpbLSAiejHEfYcqCkkKs2XV8MQw2Y7pimwdkP2AkvPCrm5yxOO4e
	 DkpSLdr1sdTVjKO/8XGNmlEdU0WvYhM6rLVqbQbe/Uj/yqhf5z+mC6Xe6LNHoQyUDng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=DM00w8VH;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE9FC606A681
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 12:57:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE9FC606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=DM00w8VH
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c5198302d38so538964566b.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 04:57:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1796648278; x=1797253078; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KZy/QUK4Sx8I6hw+A0VQS22iilXjx6ypsBQupMBltvA=;
        b=DM00w8VHX8jrsG9bFkzv9z0IYQTsCIC43uf+PPpbAL06m/XKY6BykUt0ddhrwuCqtj
         +03jnG/FSoomgkqd+jENeLI1IsNlaeUUDWIH6xjMZNUcMPK00th056yEtkdDIKCXRSAM
         dKaRVhj3mVKuIkKxJgF13KfeJP++ZPkU8OwbZ8aqN6mlvauZo0v8/VuqHS4tEGshomnU
         cTsmv0/1StKIQt8JGAPvPDmozvgB97ihPm+Q54ufXyY69Aer+dpm48FYYaq2WFcIXSqQ
         f7dGTNsD7QbV3dQMoWSi78vetr4k0fuX/z6sSPrqSfJqnNm2hDgNYVyXNmgGbzpItRj9
         lIJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796648278; x=1797253078;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KZy/QUK4Sx8I6hw+A0VQS22iilXjx6ypsBQupMBltvA=;
        b=JyCZmvdM7Egptn4tyto0hyHqwqugvvjI+oP0MMsfiVdHgTf+Ck/TtLhZOQmyKOMRlb
         UpT9RtHz51IyJiEunMicrr9CxpOgPjrVzaN8K+FaiXMH4iI3sbhkpYZZsdWkiOl5HxGA
         Q7c0heIXqjcBA5WXy5Q+4Y2X2REr6c6G1DAnALU5TxAqpWWhD4OVL8tIASsmblK0OZ84
         5ILXN3wjKViRUmwETNTB7WC47l8g9Dqt2S5keehZH6V8iw6P2xLCFTjpWlbm0hapND7W
         rYHnM4OUewWn8gHMQKEn363BNA+Pjs5j1L3ngC+YEDDPl5kDZTadFISUGrkzEEezpHkT
         j8uw==
X-Gm-Message-State: APuU4Z9aRgUwdfKuLw+wsHjc2a9D67JuIpNuNWexmJdtpxGyugK4lt6F
	VQNxK56HqLIfdhEFdCNl55yJBKf2bYqjKXKIt+83SAhkGhoWvpRWu3a8MKu3zVMPkoA=
X-Gm-Gg: AZFdTZc+kWyFqLTDJDHNT8lwdHP5s/IFstj+y6ayTUyprcdERVuRTgPA9AEsGDEQ7t5
	71lmTwp1qnYqJh66zfZQNftQuLfDuQYMZzm3Cq27P1y7mK4JIPmdhIsI486J4qPsDDAKhgjLNur
	80BJuMRahG2ZaBfj6e+HKfTgjh5wKGQkWDV3FrDu5MpFVQUTWFdXyt8RgkX+xzLP8qFqhR7hBq4
	kAdJS844r8KyN+zk4mVnDjmnLdW80V56Ckzkfg/bPmC1lXx5BtCstOFlrCYjRdzZ3lZZynu7Nb6
	q9J6rU+Urc5wgDpF1CSptWQJcnmAlO7P+VoPq6+9NQjZoWqL5I76sZdM1YySbQrzWalnGYYbEYY
	PIOUgcBTGPt96h2xBAA7i5rdDYWQrTfNwDRCGarOngt0tnM392ZCQnw1J+9R418gZ8yx/X/59mg
	72jaj2LedRlpQhF97rW9qehv8k750J+cqsX4zcB3wQatE8lPn+Bs7ZcUpH+aczYdCAKSsvdYrgw
	vCuhO5O7YF6dBHXeI/dWWiMpGbk9GOFtLosrWRdl9tJNt9Gp15Ef4sKUP3DbHcyC4Qi9ZRsLgBW
	YPbx75RUjbvY6Y2tCpACkmL0dcf4aU6n5zMtry/k1eJ311wISoqa9yT894EeQsVyIL7RIwuuOD9
	1HeMEN4eKV8iWajiBI+AGIDDSDtpWTf8wIgfHa7Nhpsbz
X-Received: by 2002:a17:907:2d13:b0:c55:53cc:a873 with SMTP id a640c23a62f3a-c5553ccab6cmr240828166b.38.1796648278477;
        Mon, 07 Dec 2026 04:57:58 -0800 (PST)
Received: from cloudflare.com (2a01-110f-4920-e500-bd49-b4c8-fe58-8735.aa.ipv6.supernova.orange.pl. [2a01:110f:4920:e500:bd49:b4c8:fe58:8735])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3804eesm424586966b.13.2026.12.07.04.57.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:57:58 -0800 (PST)
From: Jakub Sitnicki <jakub@cloudflare.com>
Date: Mon, 07 Dec 2026 13:57:42 +0100
Subject: [PATCH net-next v2 05/10] selftests/bpf: Test passing metadata to
 sock_ops and LSM hooks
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
Message-Id: <20261207-bpf-meta-gated-tracepoints-v2-5-2a3082d3420e@cloudflare.com>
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

Extend metadata cross-hook coverage to the TCP ingress path: attach a TC
ingress program on loopback that tags the skb with bpf_trace_skb(), and
read the stashed metadata back from a sock_ops program
(BPF_SOCK_OPS_PASSIVE_ESTABLISHED_CB, reaching the skb via
bpf_sock_ops_kern->skb) and from the LSM inet_conn_established hook.

Signed-off-by: Jakub Sitnicki <jakub@cloudflare.com>
---
 .../selftests/bpf/prog_tests/socket_helpers.h      |   1 +
 .../bpf/prog_tests/xdp_context_test_run.c          | 113 +++++++++++++++++++++
 tools/testing/selftests/bpf/progs/test_xdp_meta.c  |  68 +++++++++++++
 3 files changed, 182 insertions(+)

diff --git a/tools/testing/selftests/bpf/prog_tests/socket_helpers.h b/tools/testing/selftests/bpf/prog_tests/socket_helpers.h
index 4a570998612d..1ed38628e431 100644
--- a/tools/testing/selftests/bpf/prog_tests/socket_helpers.h
+++ b/tools/testing/selftests/bpf/prog_tests/socket_helpers.h
@@ -3,6 +3,7 @@
 #ifndef __SOCKET_HELPERS__
 #define __SOCKET_HELPERS__
 
+#include <error.h>
 #include <sys/un.h>
 #include <linux/vm_sockets.h>
 
diff --git a/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c b/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
index aa1935af1045..4d2ae0cb813c 100644
--- a/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
+++ b/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
@@ -3,6 +3,7 @@
 #include <network_helpers.h>
 #include <linux/ipv6.h>
 #include <arpa/inet.h>
+#include "socket_helpers.h"
 #include "test_xdp_context_test_run.skel.h"
 #include "test_xdp_meta.skel.h"
 
@@ -1081,6 +1082,114 @@ static void test_skb_trace__udp(struct test_xdp_meta *skel, const char *name,
 	netns_free(ns);
 }
 
+enum tcp_reader_type {
+	READER_SKOPS,
+	READER_LSM,
+};
+
+/* Test metadata passing across TC ingress -> TCP reader hook */
+static void test_skb_trace__tcp_ingress(struct test_xdp_meta *skel, const char *name,
+					enum tcp_reader_type reader)
+{
+	LIBBPF_OPTS(bpf_tc_hook, tc_hook,
+		    .ifindex = 1 /* IFINDEX_LO */,
+		    .attach_point = BPF_TC_INGRESS);
+	LIBBPF_OPTS(bpf_tc_opts, tc_opts, .handle = 1, .priority = 1);
+	struct bpf_link *reader_link = NULL, *copy_link = NULL;
+	struct bpf_link *tp_link = NULL;
+	struct netns_obj *ns = NULL;
+	int server_fd;
+	int cgroup_fd;
+	int client_fd;
+	int conn_fd;
+	int port;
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
+	cgroup_fd = test__join_cgroup("/skb_ext_tcp");
+	if (!ASSERT_GE(cgroup_fd, 0, "join_cgroup"))
+		goto cleanup_tp;
+
+	server_fd = start_server(AF_INET, SOCK_STREAM, "127.0.0.1", 0, 0);
+	if (!ASSERT_GE(server_fd, 0, "start_server"))
+		goto cleanup_cgroup;
+
+	port = get_socket_local_port(server_fd);
+	if (!ASSERT_GE(port, 0, "get_port"))
+		goto cleanup_server;
+
+	skel->bss->target_port = port;
+
+	ret = bpf_tc_hook_create(&tc_hook);
+	if (!ASSERT_OK(ret, "bpf_tc_hook_create"))
+		goto cleanup_server;
+
+	tc_opts.prog_fd = bpf_program__fd(skel->progs.tc_meta_write_port);
+	ret = bpf_tc_attach(&tc_hook, &tc_opts);
+	if (!ASSERT_OK(ret, "bpf_tc_attach"))
+		goto cleanup_tc;
+
+	switch (reader) {
+	case READER_SKOPS:
+		reader_link = bpf_program__attach_cgroup(skel->progs.skops_meta_read,
+							 cgroup_fd);
+		if (!ASSERT_OK_PTR(reader_link, "attach_skops"))
+			goto cleanup_reader;
+		break;
+	case READER_LSM:
+		reader_link = bpf_program__attach_lsm(skel->progs.lsm_meta_read);
+		if (!ASSERT_OK_PTR(reader_link, "attach_lsm"))
+			goto cleanup_reader;
+		break;
+	}
+
+	client_fd = connect_to_fd(server_fd, 0);
+	if (!ASSERT_GE(client_fd, 0, "connect"))
+		goto cleanup_reader;
+
+	conn_fd = accept(server_fd, NULL, NULL);
+	if (!ASSERT_GE(conn_fd, 0, "accept"))
+		goto cleanup_client;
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
+	close(conn_fd);
+cleanup_client:
+	close(client_fd);
+cleanup_reader:
+	bpf_link__destroy(copy_link);
+	bpf_link__destroy(reader_link);
+cleanup_tc:
+	bpf_tc_hook_destroy(&tc_hook);
+cleanup_server:
+	close(server_fd);
+cleanup_cgroup:
+	close(cgroup_fd);
+cleanup_tp:
+	bpf_link__destroy(tp_link);
+cleanup_netns:
+	netns_free(ns);
+}
+
 void test_skb_trace_cross_hook(void)
 {
 	struct test_xdp_meta *skel = NULL;
@@ -1093,6 +1202,10 @@ void test_skb_trace_cross_hook(void)
 		test_skb_trace__udp(skel, "tc_to_cgrp_ingress", READER_CGRP_SKB);
 	if (test__start_subtest("tc_to_sk_filter"))
 		test_skb_trace__udp(skel, "tc_to_sk_filter", READER_SK_FILTER);
+	if (test__start_subtest("tc_to_lsm"))
+		test_skb_trace__tcp_ingress(skel, "tc_to_lsm", READER_LSM);
+	if (test__start_subtest("tc_to_skops"))
+		test_skb_trace__tcp_ingress(skel, "tc_to_skops", READER_SKOPS);
 
 	test_xdp_meta__destroy(skel);
 }
diff --git a/tools/testing/selftests/bpf/progs/test_xdp_meta.c b/tools/testing/selftests/bpf/progs/test_xdp_meta.c
index cb0fb53d9a30..dfaa181e1cb6 100644
--- a/tools/testing/selftests/bpf/progs/test_xdp_meta.c
+++ b/tools/testing/selftests/bpf/progs/test_xdp_meta.c
@@ -763,6 +763,74 @@ int cgrp_meta_read(struct __sk_buff *ctx)
 	return 1;
 }
 
+__be16 target_port;
+
+#define TCPV4_HDR_OFF	(sizeof(struct ethhdr) + sizeof(struct iphdr))
+#define TCPV4_SPORT_OFF	(TCPV4_HDR_OFF + offsetof(struct tcphdr, source))
+#define TCPV4_DPORT_OFF	(TCPV4_HDR_OFF + offsetof(struct tcphdr, dest))
+
+/* Write metadata on TCP packets to/from target_port */
+SEC("tc")
+int tc_meta_write_port(struct __sk_buff *ctx)
+{
+	__be16 sport, dport;
+
+	if (ctx->protocol != __bpf_constant_htons(ETH_P_IP))
+		return TC_ACT_UNSPEC;
+	if (bpf_skb_load_bytes(ctx, TCPV4_SPORT_OFF, &sport, sizeof(sport)))
+		return TC_ACT_UNSPEC;
+	if (bpf_skb_load_bytes(ctx, TCPV4_DPORT_OFF, &dport, sizeof(dport)))
+		return TC_ACT_UNSPEC;
+	if (sport != target_port && dport != target_port)
+		return TC_ACT_UNSPEC;
+
+	write_meta(ctx, &meta_map);
+
+	return TC_ACT_UNSPEC;
+}
+
+/* Read stashed metadata from sock_ops passive established hook */
+SEC("sockops")
+int skops_meta_read(struct bpf_sock_ops *ctx)
+{
+	struct bpf_sock_ops_kern *kctx;
+	struct sk_buff *skb;
+	__u8 *meta_have;
+
+	if (ctx->op != BPF_SOCK_OPS_PASSIVE_ESTABLISHED_CB)
+		return 1;
+
+	kctx = bpf_cast_to_kern_ctx(ctx);
+	skb = kctx->skb;
+	if (!skb)
+		return 1;
+
+	meta_have = bpf_map_lookup_elem(&meta_map, &skb);
+	if (!meta_have)
+		return 1;
+	if (!check_metadata(meta_have))
+		return 1;
+
+	test_pass = true;
+	return 1;
+}
+
+/* Read stashed metadata from LSM inet_conn_established hook */
+SEC("lsm/inet_conn_established")
+int BPF_PROG(lsm_meta_read, struct sock *sk, struct sk_buff *skb)
+{
+	__u8 *meta_have;
+
+	meta_have = bpf_map_lookup_elem(&meta_map, &skb);
+	if (!meta_have)
+		return 0;
+	if (!check_metadata(meta_have))
+		return 0;
+
+	test_pass = true;
+	return 0;
+}
+
 /* Read skb_ext from socket filter -- tests TC -> sk_filter path */
 SEC("socket")
 int sk_filter_meta_read(struct __sk_buff *ctx)

-- 
2.43.0

