Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648281;
	b=hi5zlPM8jE4/sPxtnfIB3tOyv25RQpc12LPPqROBJ1RHubS/Ma2Z5WsHo1uu18jUeR3d
	 evN2bKDM2EJqhFrLBghGOQbIgrm1KFzlo9aQUkN5H0V4bwEGf5C6HDFO9sIYJI/ZVyVZW
	 w++oJNKjaDbTjCrWLnXHb/XwOlfXm8LJPnRYPTgve/Cjvq5bnJJkxpUUQLUh9kjA3vu+z
	 M4vothhmi49Jzx833IJWkDP7IVDAlOIwFJD6TDq40z2/ie7mVMBE3HVM02HaeYUK8ZFDV
	 ScTvhtAZksOTzbcFkeNdmRavVHSyvMHobxHH7d5KjTZItTsQEp24bQSLzVQ34J2b+NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648281;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=1th5I4DultPsbWiwPtkqEbVDx4p9F8/XokvJttNomlY=;
	b=rXLR7sibgoSHrITbhxPYWc6+DUeBFKhzUOi7prfDeCEIKMjMcpNHbFLF+JjDQ1GOQmo8
	 l5jshwvUr64afyMahFcAy0xy8+qkEOjZLJ0IAcpKW6FKfx3NUKhkeQe0OW6M+PwNkbVwx
	 p9egPuU3nHb/8nn16z1Mn+luJCm84R4LjnhioTy0UtB4kVXuvaAAmn8XsSJyq0m/DBpqU
	 c81WBa2A17nd/D+qKkM9vcNkCYQ8PA8P6oPXii0X9tKVJdVd/K9KxVQQhGt4KMAQCER6v
	 f+k7vIVjUVy5VfxoPfWmixQL61fABUD6mavAEpOTcLoVL8BNS8BhSPRVQOTqNCXND0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=KN4NpfcI;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C4D4606A336
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 12:58:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C4D4606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=KN4NpfcI
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c5552751333so153786466b.3
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 04:58:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1796648280; x=1797253080; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1th5I4DultPsbWiwPtkqEbVDx4p9F8/XokvJttNomlY=;
        b=KN4NpfcIGGp5lAaGr60rl8DGg9G9yETLLdNjVcLMmT4rwNTU7DEcrk23njYnz4zq4P
         Ui77QD0NybroRiFHxBXn0dnJ7mis3LKnwf1ZwUybmSyitjXs/RLQ12khldVm37T9uTL3
         GLb4dGscX/y+G9ZtzBZ/4Zv1xSQcfn9hwg7TFbOfpA9VJ9Q5V3lKG/bmY59YHwmg09fI
         1oyuJqJGva030PvBHKKPFxWU9yTD7TtfdvgCUnQIz7ZW/zEJGzJvP4ZbXSV8fgFt4g+H
         PxX5rBgN0ToR6269oSMewqm8QI5JkDkKtkUH+6JvM12xB1/p8F3Vtnn4nQtmhg7xs5kD
         biVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796648280; x=1797253080;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1th5I4DultPsbWiwPtkqEbVDx4p9F8/XokvJttNomlY=;
        b=x1NKTNEAH7pb9lMRC0L0PPLB8wXax9AVZ11TEmGtEu5HTgZ4OZwUvnAQngHsmCCZm1
         R1P3duLZ68aJh4jSdemZda+We7x/urRkgX3SmRjxlT9UbnNwVHaXSDGJnT5dkPUsgdGQ
         OuWZQmvJivWPYVUg3JkbzbWtZTixUONssLUcY+ArgBsTWZ5lojw3HErTJ46hdW6Ok1+0
         1mr+bnhXpZ2eRCHyLs5FkUcaKgy0p9qptRPJ+5gWCEiqs8x0tKYdRilIRbde22tCUeI5
         8jgJlAIv/Vd+pYqCec2aMY+wLXKh3O4nS1qX7bWSyJHIlwH2jUF0fJjgBC0sr2yNvfYj
         dFOg==
X-Gm-Message-State: APuU4Z+FRLWVrpSYYQy4+8VYWncw+eW5/rzQv9HnODb+QLlPYbCfWBtK
	JTIzCvE8EK7MOur3PAmd6uWoI71FIsQcOBGT1mMarAVSqwd3wVOwM4WphG9kElPH5LA=
X-Gm-Gg: AZFdTZeeHi2XXeI9qrZUV4EheJOGYUg9ZYwlfonlYMdvq2JKSyVkGqyIBduSjGoVrrO
	Rjv1TOq1mTN8V0Mv8rwR0GQDhgWy6dM9AZK+S+RBbdXEree4I3Mvsmn7eZesSddQAaxlFM8yt2j
	PytimWuvHOy27ALF5LsJdgQ9A8lxZh1Cz5IquRddEWLHpB3UUi1GRcCw7q0x0SJU9vMVF5WOwYC
	FV/sghsBYW6PcsVsSCPraKSxeOtbuo/9FtoOCa+fky8OZdIdvJsub1WsJ2KNNfVOKMxCdXAIHkL
	uycMEF1Bns+4b1bEq1lZ0VDpA7ME1Xj+dw3xubSwVZZ/h4hfBlppQhK3NxU3R/8CwXzgamHAP5d
	QT1KdMwk4ruVoNyXuAGVLzWHVIv3PGsAutM/HW1O89BNSwQ9DHycfABz+R4jIn+o21UMEVRdnM1
	iZrEfmM6bnl6r2zqWFVh3BH/ELJHymA9QsrSOkwYjSlnItF1GioRxCgaBYoDRBJ493W6zSd4nFM
	OJzeQZ4z5SQkhMCk79LIGxFGEQMj/JHj1M/VDkmSuktBGyDForMukEufkyrnn76q0qAsIjVlVOJ
	vWKic0bkBvMVOsVdeamq69BwH7GKNJKpBNvw9kivKWsqTCJ495oSXrKzI362uCUoabzFu516y2F
	BxOgu4UikTaUdRqvdc05Vfg9zxeCaEbGIFUpFJ1selhoYUlfONxAMvi2IoS9TzDSx
X-Received: by 2002:a17:907:d402:b0:c4d:4be1:4197 with SMTP id a640c23a62f3a-c52626727e1mr676118266b.41.1796648279643;
        Mon, 07 Dec 2026 04:57:59 -0800 (PST)
Received: from cloudflare.com (2a01-110f-4920-e500-bd49-b4c8-fe58-8735.aa.ipv6.supernova.orange.pl. [2a01:110f:4920:e500:bd49:b4c8:fe58:8735])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b64e0fcsm417440366b.82.2026.12.07.04.57.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:57:59 -0800 (PST)
From: Jakub Sitnicki <jakub@cloudflare.com>
Date: Mon, 07 Dec 2026 13:57:43 +0100
Subject: [PATCH net-next v2 06/10] selftests/bpf: Test passing metadata to
 kfree_skb tracepoint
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
Message-Id: <20261207-bpf-meta-gated-tracepoints-v2-6-2a3082d3420e@cloudflare.com>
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

Tag the skb at cgroup/skb egress, send UDP to a closed loopback port so the
packet is dropped, and read the stashed metadata back from a
tp_btf/kfree_skb program.

Signed-off-by: Jakub Sitnicki <jakub@cloudflare.com>
---
 .../bpf/prog_tests/xdp_context_test_run.c          | 86 ++++++++++++++++++++++
 tools/testing/selftests/bpf/progs/test_xdp_meta.c  | 43 +++++++++++
 2 files changed, 129 insertions(+)

diff --git a/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c b/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
index 4d2ae0cb813c..8669753cf545 100644
--- a/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
+++ b/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
@@ -1190,6 +1190,90 @@ static void test_skb_trace__tcp_ingress(struct test_xdp_meta *skel, const char *
 	netns_free(ns);
 }
 
+/*
+ * Test skb_ext survival until skb free: cgroup/skb egress -> kfree_skb.
+ * Send UDP to a closed port. The packet is dropped, triggering kfree_skb.
+ */
+static void test_cgrp_egress_to_kfree_skb(struct test_xdp_meta *skel)
+{
+	struct sockaddr_in addr = {
+		.sin_family = AF_INET,
+		.sin_port = htons(4321),
+		.sin_addr.s_addr = htonl(INADDR_LOOPBACK),
+	};
+	struct bpf_link *cg_link = NULL;
+	struct bpf_link *tp_link = NULL;
+	struct bpf_link *put_link = NULL;
+	struct netns_obj *ns = NULL;
+	int cgroup_fd = -1;
+	char buf[1];
+	int fd = -1;
+	int ret;
+	int i;
+
+	reset_skb_trace_test_state(skel);
+
+	put_link = bpf_program__attach(skel->progs.skb_free);
+	if (!ASSERT_OK_PTR(put_link, "put_attach"))
+		return;
+
+	cgroup_fd = test__join_cgroup("/cgrp_to_kfree");
+	if (!ASSERT_GE(cgroup_fd, 0, "join_cgroup"))
+		goto cleanup;
+
+	ns = netns_new("cgrp_to_kfree", true);
+	if (!ASSERT_OK_PTR(ns, "netns_new"))
+		goto cleanup;
+
+	cg_link = bpf_program__attach_cgroup(skel->progs.cgrp_meta_write,
+					     cgroup_fd);
+	if (!ASSERT_OK_PTR(cg_link, "attach_cgroup"))
+		goto cleanup;
+
+	tp_link = bpf_program__attach_trace(skel->progs.tp_kfree_meta_read);
+	if (!ASSERT_OK_PTR(tp_link, "attach_tp"))
+		goto cleanup;
+
+	fd = socket(AF_INET, SOCK_DGRAM, 0);
+	if (!ASSERT_GE(fd, 0, "socket"))
+		goto cleanup;
+
+	ret = connect(fd, (void *)&addr, sizeof(addr));
+	if (!ASSERT_OK(ret, "connect"))
+		goto cleanup;
+
+	ret = send(fd, test_payload, TEST_PAYLOAD_LEN, 0);
+	if (!ASSERT_EQ(ret, TEST_PAYLOAD_LEN, "send"))
+		goto cleanup;
+
+	/* Wait for ICMP error -- confirms the packet was freed */
+	ret = recv(fd, buf, sizeof(buf), 0);
+	if (!ASSERT_EQ(ret, -1, "recv"))
+		goto cleanup;
+	ASSERT_EQ(errno, ECONNREFUSED, "recv_econnrefused");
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
+cleanup:
+	if (fd >= 0)
+		close(fd);
+	bpf_link__destroy(tp_link);
+	bpf_link__destroy(cg_link);
+	bpf_link__destroy(put_link);
+	netns_free(ns);
+	if (cgroup_fd >= 0)
+		close(cgroup_fd);
+}
+
 void test_skb_trace_cross_hook(void)
 {
 	struct test_xdp_meta *skel = NULL;
@@ -1206,6 +1290,8 @@ void test_skb_trace_cross_hook(void)
 		test_skb_trace__tcp_ingress(skel, "tc_to_lsm", READER_LSM);
 	if (test__start_subtest("tc_to_skops"))
 		test_skb_trace__tcp_ingress(skel, "tc_to_skops", READER_SKOPS);
+	if (test__start_subtest("cgrp_egress_to_kfree_skb"))
+		test_cgrp_egress_to_kfree_skb(skel);
 
 	test_xdp_meta__destroy(skel);
 }
diff --git a/tools/testing/selftests/bpf/progs/test_xdp_meta.c b/tools/testing/selftests/bpf/progs/test_xdp_meta.c
index dfaa181e1cb6..8fd45bbe5424 100644
--- a/tools/testing/selftests/bpf/progs/test_xdp_meta.c
+++ b/tools/testing/selftests/bpf/progs/test_xdp_meta.c
@@ -848,4 +848,47 @@ int sk_filter_meta_read(struct __sk_buff *ctx)
 	return ctx->len;
 }
 
+/* Write skb_ext from cgroup/skb egress */
+SEC("cgroup_skb/egress")
+int cgrp_meta_write(struct __sk_buff *ctx)
+{
+	if (!is_test_packet_tc(ctx))
+		return 1;
+
+	write_meta(ctx, &meta_map);
+
+	return 1;
+}
+
+bool write_once_done;
+
+/* Write skb_ext from cgroup/skb egress -- only the first matching packet */
+SEC("cgroup_skb/egress")
+int cgrp_meta_write_once(struct __sk_buff *ctx)
+{
+	if (write_once_done || !is_test_packet_tc(ctx))
+		return 1;
+
+	write_meta(ctx, &meta_map);
+	write_once_done = true;
+
+	return 1;
+}
+
+/* Read skb_ext from tp_btf/kfree_skb -- tests survival until skb free */
+SEC("tp_btf/kfree_skb")
+int BPF_PROG(tp_kfree_meta_read, struct sk_buff *skb)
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
 char _license[] SEC("license") = "GPL";

-- 
2.43.0

