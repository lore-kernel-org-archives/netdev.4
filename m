Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648285;
	b=K0808J9SG7t7i0uiM7chuF0mGOGcOThnQ180TfSlkR5D+wawV0+L5Lh/VIF5+FdeXZIb
	 90hq4pE5RRyCMsTcDtYTAz7mnAgIrVsIZvCntcwoM0T29N/Bt0ne2DbDufGGnC1s+BCJN
	 Xce9Amfkb7FmdWdFRRP9sBXZifnEikWcrxcaXtnYDFBLnFoZLb5O3It2BZNcp6ZMLEzz2
	 uz3hpab7apfJi8Zrd4XAj7n+02hWjL0GDCMpQv8VroX8qSPPhd7EHoodfXgFDe9RnEEPC
	 5dXqEysC1h6lvDmXAcjwrBGdi+ZPDaK5hCjU2Q729L0l/PjKdsEDmyDLTDfetuUzVFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648285;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=KlOPuREV/MtIABLjOINTs6m3rQfSnE327hRRAeQodwc=;
	b=bE4pIVXRpBwXMLMnwdfHDKy5R9SHDnowMRIdwQIEDm2nqjEWI8zc4jfEYnxgyTqwFD7B
	 mVOG0m1R09eMJYGIdqFcL8kFPqONM9VXwA9BpqKjUjTtXZrzYA+1XCMOgIES3Q+0rjOZd
	 NHSpJAPbw92l5UjSFH8I/iUWSXgQJgUiO5KNO0VnE++nZkPYVIEeoZn+UnRkPLL9Md4Rb
	 2JiPaSVdPUrkKG9hqi5g5PTqD1b+ecAbnZKyPHTNEatCwWDZHjBcOyxPMV3zOTctA04vs
	 OlUYPq73DTv+tu1VpqkIj3ONysg9fipYHBsHyh8Ht2kRak//S1Xw4xfaolboXt+dMcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=duWFYyiP;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02B9760A260B
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 12:58:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02B9760A260B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=duWFYyiP
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b8a2518f7cso3429512a12.2
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 04:58:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1796648283; x=1797253083; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KlOPuREV/MtIABLjOINTs6m3rQfSnE327hRRAeQodwc=;
        b=duWFYyiPaRgYjFjF6SY4PnUUNDNzdx53QKN5yDn6/vodg0mj2wjvNENrK9zwt5WQU4
         FmaTtPvePkSE/xJngsaTD/a5WfoF6U5LqIOoVKsYnRjzM/LLLBRaI30VUzb8o9rFDtYA
         VEvO3kv1MUY+eVZsJBXCi3NbVmfXGNlUKb2UePpod8EbRhNc8+zhGy1XQdefp0m1hql5
         /F7Dv4V290GFTXKZF0xChYrDymwlokK+kgvVCKavjrHX1hNXoOlDOY7vwhWb+yX0I6cv
         cfkoYtK85kCnK4ZqSowZp3pCnzIBQykwDuKb/BzJgLF737xWaAgwVYbz0M3KVFqXHlN3
         x5lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796648283; x=1797253083;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KlOPuREV/MtIABLjOINTs6m3rQfSnE327hRRAeQodwc=;
        b=q14fwI4Qo7dHlNpMPxbMG7eW6lGcwjtnIl5SE30ApqDbhE3/h64jJzXmF9ii24ZMwO
         H8jhtfT+iTLY4fbMMKGn2sQ1yuywcG5/JSrWXwNjeHMmK5dHSHXpSmTRJs8ckDUu97Kw
         jjU3P5yWrztc12trMCuPZGC1dU4sxkiI8vGnHz0+CgpuE9ERLzOnde70u5q5/kdTuN+R
         2FFHnznIdpWL0503W3CkXg0H/V23yyzrnnX5Rv7PSBJTD6VawORY48+tPlldPGIfIXvU
         AduvhWGNC1IfyfBLwFdflFM008M2zIYHabWgTVDc/3iD1KvT3W+XmNPm5ZVYgfvohleD
         xozw==
X-Gm-Message-State: AB4q+uFBrY6/9ZBTCKd7QUxfHqY2poyRiPr8vUosaUuISsARA2oSV/HD
	Rns04jPTy91KVsQh/nOvvtPGG2dlFL2+bwYhhXRLJOX8l4icRAqBxzeDWUqYGWL9bmY=
X-Gm-Gg: AZFdTZfMMzG84m0YMXUYr4cKptyGhPgerVlZqjhobQ9e5ce/knzbjHUtNo/ONS9cumX
	x2im16oU1ki6phHv5xpbhFfciAb4UzuLv98S1wQlR/BHXOj87aJvkK5OMgKpo0xPG0QinhSUOWR
	IFbDLVJt7kVBlz8lovg0batr0CsdKbrcCFoAOYkSX0jD+jY6eEZ5NwvwvJh9hZgz3qq7BNBwvy/
	s9PTZ4N0jRJ2TsMNOMAhCvJVJ063o1CZZZNQt4riMZTtW2adtOPYuGp/Nxp9axRbN9sVlw4LOFX
	EcR9TVEdtFH4gZHg+hBnL9ndnI0Vf8V1Ok2Quinj76gzxynbaflsP9xh6NkkwhfPoeMLLDcozuR
	E2UB/b/YQyP+HGzAzE9TQkROPgQEAB8d6Ra8dH062P45+niMNGW7sK/+G8zARHzICNiREcW8efz
	XVHpMXVCcKbckPdUtW3Wcb9CH3zV5GLWxBIbbsHJgbLilh+NFqNUeHWHSqyxtFNihxBkHEiykzl
	gxmoHqFU16tOakR1oNJbljayPvPJxQoAQPafbmZDvfvSP9TAETMUir3tzK+JzxY5ajw11+q0YcK
	6EzZr8c2rVrenx536/lan6AvIBLSxmwe9/Un163LbrRkKf8qmJ2lTte5Gn4qpPh1NsLBgRSq1K2
	RHUBgki5qfJe10g88NVH5xZZDZixoGXRsEXOqWr2PV2w=
X-Received: by 2002:a05:6402:c9e3:b0:6ba:1347:5cd with SMTP id 4fb4d7f45d1cf-6bcc04e445dmr5157795a12.2.1796648283410;
        Mon, 07 Dec 2026 04:58:03 -0800 (PST)
Received: from cloudflare.com (2a01-110f-4920-e500-bd49-b4c8-fe58-8735.aa.ipv6.supernova.orange.pl. [2a01:110f:4920:e500:bd49:b4c8:fe58:8735])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbfb9857sm3149098a12.14.2026.12.07.04.58.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:58:02 -0800 (PST)
From: Jakub Sitnicki <jakub@cloudflare.com>
Date: Mon, 07 Dec 2026 13:57:46 +0100
Subject: [PATCH net-next v2 09/10] selftests/bpf: Test passing metadata to
 seg6local End.BPF hook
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
Message-Id: <20261207-bpf-meta-gated-tracepoints-v2-9-2a3082d3420e@cloudflare.com>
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

Test accessing the metadata stash from lwt_seg6local context:
- TC tags the encapped packet leaving NS1,
- NS2 runs End.BPF for fd01::1 which reads the stashed metadata back,
- NS3 receives the packet and decapsulates it.

Note that End.BPF cannot deliver locally since seg6_lookup_nexthop rejects
loopback routes, hence a three netns setup is necessary.

Signed-off-by: Jakub Sitnicki <jakub@cloudflare.com>
---
 .../bpf/prog_tests/xdp_context_test_run.c          | 189 +++++++++++++++++++++
 tools/testing/selftests/bpf/progs/test_xdp_meta.c  |  16 ++
 2 files changed, 205 insertions(+)

diff --git a/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c b/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
index f722f91aaf20..90811cbe763f 100644
--- a/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
+++ b/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
@@ -1456,6 +1456,193 @@ static void test_skb_trace__lwt(struct test_xdp_meta *skel, const char *name,
 	netns_free(ns);
 }
 
+#define SEG6_PIN_PATH "/sys/fs/bpf/skb_trace_seg6local"
+
+/*
+ * Test metadata passing across TC egress -> seg6local End.BPF hook.
+ *
+ * Topology:
+ *
+ *     NS1           NS2            NS3
+ *   lo veth1 <-> veth2 veth3 <-> veth4 lo
+ *
+ * NS1 encaps fb01::2 with SRH (segments fd01::1,fd01::2) on output and
+ * tags the skb at TC egress on veth1. NS2 runs End.BPF for fd01::1,
+ * which reads the stashed metadata, then forwards to NS3
+ * (seg6_lookup_nexthop rejects loopback routes with
+ * local_delivery=false, so End.BPF cannot deliver locally). NS3 has
+ * fd01::2 local, decapsulates, and delivers the inner UDP (dst=fb01::2)
+ * to a local socket for test synchronization.
+ *
+ * The TC program drops non-test packets, so NDP is bypassed with a
+ * static neighbor entry on the NS1->NS2 hop.
+ */
+static void test_skb_trace__seg6local(struct test_xdp_meta *skel)
+{
+	LIBBPF_OPTS(bpf_tc_hook, tc_hook, .attach_point = BPF_TC_EGRESS);
+	LIBBPF_OPTS(bpf_tc_opts, tc_opts, .handle = 1, .priority = 1);
+	struct bpf_link *put_link = NULL;
+	struct nstoken *nstoken = NULL;
+	struct sockaddr_in6 dst = {};
+	char buf[TEST_PAYLOAD_LEN];
+	int client_fd = -1;
+	int server_fd = -1;
+	ssize_t bytes;
+	int ret;
+	int i;
+
+	reset_skb_trace_test_state(skel);
+
+	unlink(SEG6_PIN_PATH);
+	ret = bpf_program__pin(skel->progs.seg6local_meta_read,
+			       SEG6_PIN_PATH);
+	if (!ASSERT_OK(ret, "pin seg6local"))
+		return;
+
+	put_link = bpf_program__attach(skel->progs.skb_free);
+	if (!ASSERT_OK_PTR(put_link, "put_attach"))
+		goto cleanup_pin;
+
+	SYS(cleanup_put, "ip netns add seg6_1");
+	SYS(cleanup_put, "ip netns add seg6_2");
+	SYS(cleanup_put, "ip netns add seg6_3");
+
+	/* NS1 <-> NS2 veth pair; static NDP since TC drops NS/NA */
+	SYS(cleanup_put, "ip -n seg6_1 link add veth1 type veth peer name veth2 netns seg6_2");
+	SYS(cleanup_put, "ip -n seg6_1 link set dev veth1 up");
+	SYS(cleanup_put, "ip -n seg6_2 link set dev veth2 address 02:00:00:00:00:02");
+	SYS(cleanup_put, "ip -n seg6_2 link set dev veth2 up");
+	SYS(cleanup_put, "ip -n seg6_1 -6 addr add fb00::12/16 dev veth1 scope link nodad");
+	SYS(cleanup_put, "ip -n seg6_2 -6 addr add fb00::21/16 dev veth2 scope link nodad");
+	SYS(cleanup_put, "ip -n seg6_1 -6 neigh add fb00::21 lladdr 02:00:00:00:00:02 "
+		     "nud permanent dev veth1");
+
+	/* NS2 <-> NS3 veth pair */
+	SYS(cleanup_put, "ip -n seg6_2 link add veth3 type veth peer name veth4 netns seg6_3");
+	SYS(cleanup_put, "ip -n seg6_2 link set dev veth3 up");
+	SYS(cleanup_put, "ip -n seg6_3 link set dev veth4 up");
+	SYS(cleanup_put, "ip -n seg6_2 -6 addr add fb00::34/16 dev veth3 scope link nodad");
+	SYS(cleanup_put, "ip -n seg6_3 -6 addr add fb00::43/16 dev veth4 scope link nodad");
+
+	/* NS1: source address + SRH encap on output + route for fd01::/16 */
+	SYS(cleanup_put, "ip -n seg6_1 link set dev lo up");
+	SYS(cleanup_put, "ip -n seg6_1 -6 addr add fb01::1/128 dev lo nodad");
+	SYS(cleanup_put, "ip -n seg6_1 -6 route add fb01::2 encap seg6 mode encap "
+		     "segs fd01::1,fd01::2 dev veth1 via fb00::21");
+	SYS(cleanup_put, "ip -n seg6_1 -6 route add fd01::/16 dev veth1 via fb00::21");
+
+	/* NS2: seg6local End.BPF for fd01::1, then forward to NS3.
+	 * Use open_netns so the pinned prog on bpffs is accessible.
+	 */
+	nstoken = open_netns("seg6_2");
+	if (!ASSERT_OK_PTR(nstoken, "open seg6_2"))
+		goto cleanup_put;
+
+	SYS(cleanup_nstoken, "ip link set dev lo up");
+	SYS(cleanup_nstoken, "sysctl -wq net.ipv6.conf.all.forwarding=1");
+	SYS(cleanup_nstoken, "ip -6 route add fd01::2/128 dev veth3 via fb00::43");
+	SYS(cleanup_nstoken, "ip -6 route add fd01::1 encap seg6local "
+		     "action End.BPF endpoint pinned " SEG6_PIN_PATH " dev veth2");
+
+	close_netns(nstoken);
+	nstoken = NULL;
+
+	/* NS3: decap point + UDP server.
+	 * fd01::2 local triggers SRH decap (segments_left=0).
+	 * fb01::2 local delivers the inner UDP to the socket.
+	 */
+	nstoken = open_netns("seg6_3");
+	if (!ASSERT_OK_PTR(nstoken, "open seg6_3"))
+		goto cleanup_put;
+
+	SYS(cleanup_nstoken, "ip link set dev lo up");
+	SYS(cleanup_nstoken, "sysctl -wq net.ipv6.conf.all.seg6_enabled=1");
+	SYS(cleanup_nstoken, "sysctl -wq net.ipv6.conf.lo.seg6_enabled=1");
+	SYS(cleanup_nstoken, "sysctl -wq net.ipv6.conf.veth4.seg6_enabled=1");
+	SYS(cleanup_nstoken, "ip -6 addr add fd01::2/128 dev lo nodad");
+	SYS(cleanup_nstoken, "ip -6 addr add fb01::2/128 dev lo nodad");
+
+	server_fd = start_server(AF_INET6, SOCK_DGRAM, "fb01::2", 1234, 0);
+	if (!ASSERT_GE(server_fd, 0, "start_server"))
+		goto cleanup_nstoken;
+
+	close_netns(nstoken);
+	nstoken = NULL;
+
+	/* NS1: write skb_ext at TC egress on veth1, then send.
+	 * TC egress fires after seg6 encap, on the encapped packet.
+	 */
+	nstoken = open_netns("seg6_1");
+	if (!ASSERT_OK_PTR(nstoken, "open seg6_1"))
+		goto cleanup_server;
+
+	tc_hook.ifindex = if_nametoindex("veth1");
+	if (!ASSERT_GT(tc_hook.ifindex, 0, "ifindex veth1"))
+		goto cleanup_nstoken;
+
+	ret = bpf_tc_hook_create(&tc_hook);
+	if (!ASSERT_OK(ret, "bpf_tc_hook_create"))
+		goto cleanup_nstoken;
+
+	tc_opts.prog_fd = bpf_program__fd(skel->progs.tc_meta_write);
+	ret = bpf_tc_attach(&tc_hook, &tc_opts);
+	if (!ASSERT_OK(ret, "bpf_tc_attach"))
+		goto cleanup_tc;
+
+	client_fd = socket(AF_INET6, SOCK_DGRAM, 0);
+	if (!ASSERT_GE(client_fd, 0, "socket"))
+		goto cleanup_tc;
+
+	dst.sin6_family = AF_INET6;
+	dst.sin6_port = htons(1234);
+	inet_pton(AF_INET6, "fb01::2", &dst.sin6_addr);
+
+	bytes = sendto(client_fd, test_payload, TEST_PAYLOAD_LEN, 0,
+		       (void *)&dst, sizeof(dst));
+
+	close_netns(nstoken);
+	nstoken = NULL;
+
+	if (!ASSERT_EQ(bytes, TEST_PAYLOAD_LEN, "sendto"))
+		goto cleanup_client;
+
+	/* Receive decapsulated packet -- synchronizes with seg6local */
+	nstoken = open_netns("seg6_3");
+	if (!ASSERT_OK_PTR(nstoken, "open seg6_3"))
+		goto cleanup_client;
+
+	bytes = recvfrom(server_fd, buf, sizeof(buf), 0, NULL, NULL);
+	ASSERT_EQ(bytes, TEST_PAYLOAD_LEN, "recvfrom");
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
+cleanup_nstoken:
+	close_netns(nstoken);
+cleanup_client:
+	if (client_fd >= 0)
+		close(client_fd);
+cleanup_tc:
+	bpf_tc_hook_destroy(&tc_hook);
+cleanup_server:
+	close(server_fd);
+cleanup_put:
+	SYS_NOFAIL("ip netns del seg6_3");
+	SYS_NOFAIL("ip netns del seg6_2");
+	SYS_NOFAIL("ip netns del seg6_1");
+	bpf_link__destroy(put_link);
+cleanup_pin:
+	unlink(SEG6_PIN_PATH);
+}
+
 void test_skb_trace_cross_hook(void)
 {
 	struct test_xdp_meta *skel = NULL;
@@ -1485,6 +1672,8 @@ void test_skb_trace_cross_hook(void)
 	if (test__start_subtest("lwt_xmit_to_tc"))
 		test_skb_trace__lwt(skel, "lwt_xmit_to_tc",
 				    skel->progs.lwt_xmit_meta_write, "xmit", true);
+	if (test__start_subtest("tc_to_seg6local"))
+		test_skb_trace__seg6local(skel);
 
 	test_xdp_meta__destroy(skel);
 }
diff --git a/tools/testing/selftests/bpf/progs/test_xdp_meta.c b/tools/testing/selftests/bpf/progs/test_xdp_meta.c
index 5c7ff7464ecd..a21cf1ad73cd 100644
--- a/tools/testing/selftests/bpf/progs/test_xdp_meta.c
+++ b/tools/testing/selftests/bpf/progs/test_xdp_meta.c
@@ -947,4 +947,20 @@ int lwt_xmit_meta_write(struct __sk_buff *ctx)
 	return BPF_OK;
 }
 
+/* Read stashed metadata from seg6local End.BPF */
+SEC("lwt_seg6local")
+int seg6local_meta_read(struct __sk_buff *ctx)
+{
+	__u8 *meta_have;
+
+	meta_have = bpf_map_lookup_elem(&meta_map, &ctx);
+	if (!meta_have)
+		return BPF_OK;
+	if (!check_metadata(meta_have))
+		return BPF_OK;
+
+	test_pass = true;
+	return BPF_OK;
+}
+
 char _license[] SEC("license") = "GPL";

-- 
2.43.0

