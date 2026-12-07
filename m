Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648277;
	b=NU5iIKP/kciKVjpyW5uUdvMeCBvJedtUKsckeaiYRx992749VTPBH/oAOfPPmRGRxtrk
	 XU9XN6c1lcFXxEq7RAH8Gs3ic8GMdpFNvU3O+kGMgkn/ULb3HYvY8GfavkkxcR/MkLYG6
	 4zmS/tpRU4I6IeaZCRqJBSRK4cd1w+d0wCJG5T43vfKWIxBgM3G5H/d2exK7F+hGlnCFm
	 AI5ZISpiBqfr1NB1lb1THVhzglZZ5FAieNr226hc5VJ5AWaoUwMtI89srRSVniT8lb3r8
	 4AeCiPv0OApTeTpL+na8zN6PjpRXNdfWI3biOxTyZkfdnp32SpEXr7k6chfCaaEFmpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648277;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=fBIlKZaz3jzaGJHhh98PGSxvxYZy2EYmwpQS1MF1L+c=;
	b=n5OK8D2UZyYlJuPMKmold+ditYkQGz1ziqWYUM7AdhiqB7GeGXTwCOb6s+MbUhBPwolU
	 0475Wk1p9h3bIoo7S0w5ckffp2lUdM5kYJCa82ZlxS3g+hgx4eEzWFslgBsafGlSVOI9g
	 648lSXZDLYc8nOVp6YxvIH8xZsInHqlRUaSbhTEnuljH3W9autGOT2Qs8rkkGkaBvOWh9
	 AqJzHBrP8KQyrLRQZxRS7YS8cbQlWKmEpug1oLHOj1KMb6VFeiVTher70OLj+DG6AAgnA
	 cOBACpxPM1UTrOd74ZKY5AyFrpxWXyKagns/NjFAXTe1rmmDE1rj4jF4IHa9jH0BN/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b="O/VDDji/";
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AF83606A698
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 12:57:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AF83606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=O/VDDji/
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c55410acdb0so238858366b.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 04:57:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1796648276; x=1797253076; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fBIlKZaz3jzaGJHhh98PGSxvxYZy2EYmwpQS1MF1L+c=;
        b=O/VDDji/hehiCOAE88QoYXFS+/07t61zOgWMhkiDtlJIa52EFN2NMwQ8tiDCXZd97s
         2t1QeCMI1+M2U+vrdDktAMoAjLfijcTvsS3GDK4zH4gp0/8+rli66KVbCDd73xP5cH64
         4cgwKYvqEMK4MktqEjctReMArIpeIFGJ4z1c0uS3cMr4QhMlUXOUR0Ojoa07htA8D+Mp
         eKvzWCuSPlDjS1823rJtRUOyd+sFgtZpE0/ssmPEaZoAmt8nxJiSAHwsPcQN2sB4ZLnP
         3zIcA4AMXt7hbUvwmPwTR91yyOITfERwA0BOx53velMW0dtMcXqCuAyVPMKyioUHFhpp
         W9dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796648276; x=1797253076;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fBIlKZaz3jzaGJHhh98PGSxvxYZy2EYmwpQS1MF1L+c=;
        b=V/W9PIu9KsdmtakXiat40osD1V4lhfXvRSdFNTGJP16Ylihf24/JBhFQIuF0MubEY7
         bnnWBUqWS3kBw+LeYA32pemQ/UyDuMV6z1auGulOl4F9HmOozV11GgwDib7hKz/2BCbg
         rV4A0Pgn5G7mn2DKWwY+t9lvBvWSqUJKpEokpJlqs/4xXQorLq0pC0rmPkEpWdG7M4Ek
         mAOzl4jyy/dDM5p73f7kexKEWqQiZVxD5HuyZlnpvlo3Z9D/Zsgy1GJqkKkwZ1gPctQq
         p3kz0ORg70xJ639HYDjOAEzeWHA4nQHYMlvKNQ/+SLC/woGGgLAOntAKeqMeeb4vmzkb
         u3DQ==
X-Gm-Message-State: APuU4Z+cIaHPbDNnhoqQI9qHvE3XVA1dKFT6RN9et2jEzSkvTMO7BJLF
	jySeWRkAeFC1KDorHsUQIlKyWfp5pmqdj/+i+GcS2m3qEvR5kupVUnYtT0FH1Zh+07Y=
X-Gm-Gg: AZFdTZfpA7d3e7DigsmR6oamGiLuMt2cqSmSaUeHSu+0cBgoqop7vuXDUmF1yyDBi4g
	xEW35smxcq9UzmSq5IpRLXxlrPdC5BXvCKSpYQr9CV+S6icDGW4G+Y5YNWLWDAplRMNT2Cwf374
	EPlJOmn4lSj5wti+YP4XA3NuiwXexHi8eB6Mf2dfnLbRqIMJ1Ae58ZXh95KsXXq0j2gbfJIRa5C
	nUxnTvC0F6Rd/IR+KlKYlE5o5armai9263KlC3bTHHAeeLLAZH6Aj9o6xEbuLYY1jtux5jVpsdi
	HBUwuZm7C1r8n67d2jzZPJODDSsRuTiYJ0ycDU4bK/13GWdN8lFjOshnrOxDW5EeZK8px7TdOTX
	gErM4QFRCSrQQUmieiJu4QFP0Na89Lxm18cnn8hMf0IE8z3Itv8zhDrD/ImajiEEx1AxzQTwSs/
	M5cdIZXMuaXcGRY/KjLAUzzd3BgJytKHmDZef2VtaDHugmY7QGh95B+qGywDal6i+fG/C7F+dE8
	qt8qP9TqZo4ANldx2fOCk3q7MllbCEKJ7ejTIjHYb5mi66nan9LwveTrVjQCoW5FMbZQYHZ44dS
	sH6NAI47UfbMxPcvtPZg4VaouAX386CUSqSwigjkjR3C5C0+yjjkpBbXx1EfHNjpwqdezCiTaus
	a50vHtvFEwtHQpeLqayP0HHkzsVnsDPSaUIeFLEXhvvk=
X-Received: by 2002:a17:907:3c82:b0:c52:4c56:bb56 with SMTP id a640c23a62f3a-c5262242d39mr714733666b.29.1796648275906;
        Mon, 07 Dec 2026 04:57:55 -0800 (PST)
Received: from cloudflare.com (2a01-110f-4920-e500-bd49-b4c8-fe58-8735.aa.ipv6.supernova.orange.pl. [2a01:110f:4920:e500:bd49:b4c8:fe58:8735])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b438430sm424097066b.70.2026.12.07.04.57.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:57:55 -0800 (PST)
From: Jakub Sitnicki <jakub@cloudflare.com>
Date: Mon, 07 Dec 2026 13:57:40 +0100
Subject: [PATCH net-next v2 03/10] selftests/bpf: Test passing metadata
 across veth and GRE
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
Message-Id: <20261207-bpf-meta-gated-tracepoints-v2-3-2a3082d3420e@cloudflare.com>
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

Stash metadata at TC egress and read it back at TC ingress after the packet
crosses device boundaries, relying on the gated skb tracepoints to reclaim
the stash once the packet is freed:

- survives_veth: veth forwarding between two netns
- survives_gre: GRE encap/decap between two gretap endpoints over loopback

Signed-off-by: Jakub Sitnicki <jakub@cloudflare.com>
---
 .../bpf/prog_tests/xdp_context_test_run.c          | 194 +++++++++++++++++++++
 1 file changed, 194 insertions(+)

diff --git a/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c b/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
index 6adbe31cdf70..c32b6e89d636 100644
--- a/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
+++ b/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
@@ -10,6 +10,10 @@
 #define TX_NAME "veth1"
 #define TX_NETNS "xdp_context_tx"
 #define RX_NETNS "xdp_context_rx"
+#define SKB_TRACE_RX_NAME "skb_trace_veth0"
+#define SKB_TRACE_TX_NAME "skb_trace_veth1"
+#define SKB_TRACE_TX_NETNS "skb_trace_tx"
+#define SKB_TRACE_RX_NETNS "skb_trace_rx"
 #define RX_MAC "02:00:00:00:00:01"
 #define TX_MAC "02:00:00:00:00:02"
 #define TAP_NAME "tap0"
@@ -749,6 +753,192 @@ static void test_skb_trace__tuntap(struct test_xdp_meta *skel)
 	bpf_link__destroy(link);
 }
 
+/* Test if skb_ext survives veth cross-netns forward */
+static void test_skb_trace__veth(struct test_xdp_meta *skel)
+{
+	LIBBPF_OPTS(bpf_tc_hook, tx_hook, .attach_point = BPF_TC_EGRESS);
+	LIBBPF_OPTS(bpf_tc_opts, tx_opts, .handle = 1, .priority = 1);
+	LIBBPF_OPTS(bpf_tc_hook, rx_hook, .attach_point = BPF_TC_INGRESS);
+	LIBBPF_OPTS(bpf_tc_opts, rx_opts, .handle = 1, .priority = 1);
+	struct netns_obj *rx_ns = NULL, *tx_ns = NULL;
+	struct bpf_link *put_link = NULL;
+	struct nstoken *nstoken = NULL;
+	int rx_ifindex, tx_ifindex;
+	int ret;
+	int i;
+
+	reset_skb_trace_test_state(skel);
+
+	put_link = bpf_program__attach(skel->progs.skb_free);
+	if (!ASSERT_OK_PTR(put_link, "put_attach"))
+		return;
+
+	tx_ns = netns_new(SKB_TRACE_TX_NETNS, false);
+	if (!ASSERT_OK_PTR(tx_ns, "create tx_ns"))
+		goto close;
+
+	rx_ns = netns_new(SKB_TRACE_RX_NETNS, false);
+	if (!ASSERT_OK_PTR(rx_ns, "create rx_ns"))
+		goto close;
+
+	SYS(close, "ip link add " SKB_TRACE_RX_NAME " netns " SKB_TRACE_RX_NETNS
+	    " type veth peer name " SKB_TRACE_TX_NAME " netns " SKB_TRACE_TX_NETNS);
+
+	/* Setup RX side: TC ingress reader */
+	nstoken = open_netns(SKB_TRACE_RX_NETNS);
+	if (!ASSERT_OK_PTR(nstoken, "setns rx_ns"))
+		goto close;
+
+	SYS(close, "ip link set dev " SKB_TRACE_RX_NAME " up");
+
+	rx_ifindex = if_nametoindex(SKB_TRACE_RX_NAME);
+	if (!ASSERT_GT(rx_ifindex, 0, "if_nametoindex rx"))
+		goto close;
+
+	rx_hook.ifindex = rx_ifindex;
+	ret = bpf_tc_hook_create(&rx_hook);
+	if (!ASSERT_OK(ret, "bpf_tc_hook_create rx"))
+		goto close;
+
+	rx_opts.prog_fd = bpf_program__fd(skel->progs.tc_meta_read);
+	ret = bpf_tc_attach(&rx_hook, &rx_opts);
+	if (!ASSERT_OK(ret, "bpf_tc_attach rx"))
+		goto close;
+
+	close_netns(nstoken);
+
+	/* Setup TX side: TC egress writer */
+	nstoken = open_netns(SKB_TRACE_TX_NETNS);
+	if (!ASSERT_OK_PTR(nstoken, "setns tx_ns"))
+		goto close;
+
+	SYS(close, "ip link set dev " SKB_TRACE_TX_NAME " up");
+
+	tx_ifindex = if_nametoindex(SKB_TRACE_TX_NAME);
+	if (!ASSERT_GT(tx_ifindex, 0, "if_nametoindex tx"))
+		goto close;
+
+	tx_hook.ifindex = tx_ifindex;
+	ret = bpf_tc_hook_create(&tx_hook);
+	if (!ASSERT_OK(ret, "bpf_tc_hook_create tx"))
+		goto close;
+
+	tx_opts.prog_fd = bpf_program__fd(skel->progs.tc_meta_write);
+	ret = bpf_tc_attach(&tx_hook, &tx_opts);
+	if (!ASSERT_OK(ret, "bpf_tc_attach tx"))
+		goto close;
+
+	skel->bss->test_pass = false;
+
+	ret = send_test_packet(tx_ifindex);
+	if (!ASSERT_OK(ret, "send_test_packet"))
+		goto close;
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
+close:
+	bpf_link__destroy(put_link);
+	close_netns(nstoken);
+	netns_free(rx_ns);
+	netns_free(tx_ns);
+}
+
+/* Test if skb_ext survives GRE tunnel encap+decap */
+static void test_skb_trace__gre(struct test_xdp_meta *skel)
+{
+	LIBBPF_OPTS(bpf_tc_hook, tx_hook, .attach_point = BPF_TC_EGRESS);
+	LIBBPF_OPTS(bpf_tc_opts, tx_opts, .handle = 1, .priority = 1);
+	LIBBPF_OPTS(bpf_tc_hook, rx_hook, .attach_point = BPF_TC_INGRESS);
+	LIBBPF_OPTS(bpf_tc_opts, rx_opts, .handle = 1, .priority = 1);
+	struct bpf_link *put_link = NULL;
+	struct netns_obj *ns = NULL;
+	int tx_ifindex;
+	int rx_ifindex;
+	int ret;
+	int i;
+
+	reset_skb_trace_test_state(skel);
+
+	put_link = bpf_program__attach(skel->progs.skb_free);
+	if (!ASSERT_OK_PTR(put_link, "put_attach"))
+		return;
+
+	ns = netns_new("gre_test", true);
+	if (!ASSERT_OK_PTR(ns, "netns_new"))
+		goto close;
+
+	/* Setup: gre_tx -> lo -> gre_rx */
+	SYS(close, "ip link set lo up");
+	SYS(close, "ip link add gre_tx type gretap"
+	    " local 127.0.0.1 remote 127.0.0.2");
+	SYS(close, "ip link set gre_tx up");
+	SYS(close, "ip addr add 127.0.0.2/8 dev lo");
+	SYS(close, "ip link add gre_rx type gretap"
+	    " local 127.0.0.2 remote 127.0.0.1");
+	SYS(close, "ip link set gre_rx up");
+
+	/* Write skb_ext on TC egress on GRE tx */
+	tx_ifindex = if_nametoindex("gre_tx");
+	if (!ASSERT_GT(tx_ifindex, 0, "tx_ifindex"))
+		goto close;
+
+	tx_hook.ifindex = tx_ifindex;
+	ret = bpf_tc_hook_create(&tx_hook);
+	if (!ASSERT_OK(ret, "tx_hook_create"))
+		goto close;
+
+	tx_opts.prog_fd = bpf_program__fd(skel->progs.tc_meta_write);
+	ret = bpf_tc_attach(&tx_hook, &tx_opts);
+	if (!ASSERT_OK(ret, "tx_attach"))
+		goto close;
+
+	/* Read skb_ext on TC ingress on GRE rx */
+	rx_ifindex = if_nametoindex("gre_rx");
+	if (!ASSERT_GT(rx_ifindex, 0, "rx_ifindex"))
+		goto close;
+
+	rx_hook.ifindex = rx_ifindex;
+	ret = bpf_tc_hook_create(&rx_hook);
+	if (!ASSERT_OK(ret, "rx_hook_create"))
+		goto close;
+
+	rx_opts.prog_fd = bpf_program__fd(skel->progs.tc_meta_read);
+	ret = bpf_tc_attach(&rx_hook, &rx_opts);
+	if (!ASSERT_OK(ret, "rx_attach"))
+		goto close;
+
+	/* Then use send_test_packet on GRE tx */
+	skel->bss->test_pass = false;
+
+	ret = send_test_packet(tx_ifindex);
+	if (!ASSERT_OK(ret, "send_test_packet"))
+		goto close;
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
+close:
+	bpf_link__destroy(put_link);
+	netns_free(ns);
+}
+
 void test_skb_trace_basic(void)
 {
 	struct test_xdp_meta *skel = NULL;
@@ -759,6 +949,10 @@ void test_skb_trace_basic(void)
 
 	if (test__start_subtest("write_read"))
 		test_skb_trace__tuntap(skel);
+	if (test__start_subtest("survives_veth"))
+		test_skb_trace__veth(skel);
+	if (test__start_subtest("survives_gre"))
+		test_skb_trace__gre(skel);
 
 	test_xdp_meta__destroy(skel);
 }

-- 
2.43.0

