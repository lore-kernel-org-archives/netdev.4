Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.29
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796011955;
	b=i6x/7TW2Fzpsp8cOxPFqsofFnmuvxUn+tX7DCUBLHOAD5wImUgpW+7AUsRcgsfIX/msx
	 /9buZf3L7Pwp71RucAwnLLyvXxNf0KFuwVWx1iVZSDSroksEZBw/ghjPVneb1W4OCywVQ
	 lyMFh1OwDbitkbeGJJiHyQyZoZZdnIUf1IZzcYhoIhWLx2XafvNzQVfpXiwE6FyGL8HWs
	 NW4eQBosi2+UU9JDD3bxsnWKbDV5GIybVNgGoSZg/WTp3z9zN/VNOzW5Zf8prP34ULBQd
	 r24inuJ0wY6TPWrx+ol0p3S7sQlPgVDMCVCTQsUS65Ggd+oksXqJSOnZJW4TffbbYfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796011955;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iIUpl4RFKxoaeQKswcvAUACSu3MOGoGQnKdYczXnhRc=;
	b=Tb/RPJg984viKBvVLbL6L0DOkptTmN5IpYKNX0lO5cpJYsrioHjuNFxuBtEl4X8GU/c2
	 /RzVJFCfLfNQeGFcGzERXcOhNLFavHzzTJgm4Kt5zbmAHnDPsiJumAlSd1aHylHqCrhi3
	 xQH9e7859/bMewHvT9yuYKvry/vdvhnMHgmiEdQem0c5bJrtssIdzMnfngCVR711WcgJf
	 agMbAQ/o1ukbZk8JE+g0gFgMocN7rAuzR2kSS35D9B0hLHSc8pmEu2wp3gpXFyiWd1fZZ
	 4Q8+fsSMGIy6uLQv7mujyeJ4s1A/bBeF/PuyIu8tHE0VKUb8FvgInhfWSt1MSQ+Aq4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=pibr00Er;
	arc=none smtp.remote-ip=95.215.58.29
Received: from mta1.migadu.com (out-29.mta1.migadu.com [95.215.58.29])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10B0E606A32A
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 04:12:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10B0E606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=pibr00Er
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=oRarQ9Cu9jXs4J4cUcerjTJL/oci7nQ+U/XKFAtPjME=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796011952; v=1; x=1796616752;
 b=pibr00Er/le8+flHvta/AS6oGjxVtIjB+TCteEbXPrsNwLc77ofcAF0dwzVSosg3NAnefgN3
 F3utfOlHVfVur82og+imm/ThzHn8D9K8+82Elw6nbu1aptRpQXdczLAZVoyUWrCEczJJ59wFcgQ
 idUsxiHQdQnDnbtdMvBMew44=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 25448d5daa5ab954;
	Mon, 30 Nov 2026 04:12:32 +0000
X-Mizu-Trace-ID: 25448d5daa5ab954
X-Migadu-Flow: FLOW_OUT
From: Jiayuan Chen <jiayuan.chen@linux.dev>
To: bpf@vger.kernel.org
Cc: sdf.kernel@gmail.com,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Eric Dumazet <edumazet@kernel.org>,
	Neal Cardwell <ncardwell@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Matthieu Baerts <matttbe@kernel.org>,
	Mat Martineau <martineau@kernel.org>,
	Geliang Tang <geliang@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Shuah Khan <shuah@kernel.org>,
	Xu Kuohai <xukuohai@huawei.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	netdev@vger.kernel.org,
	mptcp@lists.linux.dev,
	linux-kselftest@vger.kernel.org
Subject: [PATCH bpf v3 2/2] selftests/bpf: test bpf_setsockopt() in inet_csk_clone hook
Date: Mon, 30 Nov 2026 12:11:43 +0800
Message-ID: <20261130041156.295524-2-jiayuan.chen@linux.dev>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130041156.295524-1-jiayuan.chen@linux.dev>
References: <20261130041156.295524-1-jiayuan.chen@linux.dev>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Set SO_KEEPALIVE, SO_SNDBUF, TCP_CONGESTION and IPV6_TCLASS in the
lsm_cgroup/inet_csk_clone prog. Check them on the accepted socket and
check that the listener keeps its tclass.

Also accept a MPTCP connection, SO_SNDBUF on the passive subflow
calls subflow_write_space() before the msk is attached.

Signed-off-by: Jiayuan Chen <jiayuan.chen@linux.dev>
---
 .../selftests/bpf/prog_tests/lsm_cgroup.c     | 45 ++++++++++++++++++-
 .../testing/selftests/bpf/progs/lsm_cgroup.c  | 18 ++++++++
 2 files changed, 62 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/bpf/prog_tests/lsm_cgroup.c b/tools/testing/selftests/bpf/prog_tests/lsm_cgroup.c
index 41e867467f6c..a151adce1a23 100644
--- a/tools/testing/selftests/bpf/prog_tests/lsm_cgroup.c
+++ b/tools/testing/selftests/bpf/prog_tests/lsm_cgroup.c
@@ -11,6 +11,10 @@
 #include "cgroup_helpers.h"
 #include "network_helpers.h"
 
+#ifndef IPPROTO_MPTCP
+#define IPPROTO_MPTCP 262
+#endif
+
 static struct btf *btf;
 
 static __u32 query_prog_cnt(int cgroup_fd, const char *attach_func)
@@ -64,6 +68,7 @@ static void test_lsm_cgroup_functional(void)
 	DECLARE_LIBBPF_OPTS(bpf_prog_attach_opts, attach_opts);
 	DECLARE_LIBBPF_OPTS(bpf_link_update_opts, update_opts);
 	int cgroup_fd = -1, cgroup_fd2 = -1, cgroup_fd3 = -1;
+	struct network_helper_opts mptcp_opts = { .proto = IPPROTO_MPTCP };
 	int listen_fd, client_fd, accepted_fd;
 	struct lsm_cgroup *skel = NULL;
 	int post_create_prog_fd2 = -1;
@@ -74,8 +79,9 @@ static void test_lsm_cgroup_functional(void)
 	int bind_prog_fd = -1;
 	int bind_link_fd = -1;
 	int clone_prog_fd = -1;
-	int err, fd, prio;
+	int err, fd, prio, val;
 	socklen_t socklen;
+	char cc[16];
 
 	cgroup_fd3 = test__join_cgroup("/sock_policy_empty");
 	if (!ASSERT_GE(cgroup_fd3, 0, "create empty cgroup"))
@@ -227,6 +233,30 @@ static void test_lsm_cgroup_functional(void)
 		  "getsockopt");
 	ASSERT_EQ(prio, 234, "sk_priority");
 
+	/* Set by the inet_csk_clone prog on the child, not on the listener. */
+	val = 0;
+	socklen = sizeof(val);
+	ASSERT_OK(getsockopt(accepted_fd, SOL_SOCKET, SO_KEEPALIVE, &val, &socklen),
+		  "getsockopt");
+	ASSERT_EQ(val, 1, "keepalive");
+
+	val = 0;
+	socklen = sizeof(val);
+	ASSERT_OK(getsockopt(accepted_fd, SOL_IPV6, IPV6_TCLASS, &val, &socklen),
+		  "getsockopt");
+	ASSERT_EQ(val, 0x28, "child tclass");
+
+	val = -1;
+	socklen = sizeof(val);
+	ASSERT_OK(getsockopt(listen_fd, SOL_IPV6, IPV6_TCLASS, &val, &socklen),
+		  "getsockopt");
+	ASSERT_EQ(val, 0, "listener tclass");
+
+	socklen = sizeof(cc);
+	ASSERT_OK(getsockopt(accepted_fd, SOL_TCP, TCP_CONGESTION, cc, &socklen),
+		  "getsockopt");
+	ASSERT_STREQ(cc, "reno", "cc");
+
 	/* These are replaced and never called. */
 	ASSERT_EQ(skel->bss->called_socket_post_create, 0, "called_create");
 	ASSERT_EQ(skel->bss->called_socket_bind, 0, "called_bind");
@@ -267,6 +297,19 @@ static void test_lsm_cgroup_functional(void)
 	close(client_fd);
 	close(accepted_fd);
 
+	/* The passive MPTCP subflow has no msk yet in inet_csk_clone. */
+	listen_fd = start_server_str(AF_INET6, SOCK_STREAM, "::1", 0, &mptcp_opts);
+	ASSERT_GE(listen_fd, 0, "start_server mptcp");
+	client_fd = connect_to_fd(listen_fd, 0);
+	ASSERT_GE(client_fd, 0, "connect_to_fd mptcp");
+	accepted_fd = accept(listen_fd, NULL, NULL);
+	ASSERT_GE(accepted_fd, 0, "accept mptcp");
+	ASSERT_EQ(skel->bss->called_socket_clone, 2, "called_clone mptcp");
+
+	close(listen_fd);
+	close(client_fd);
+	close(accepted_fd);
+
 	/* Make sure other cgroup doesn't trigger the programs. */
 
 	if (!ASSERT_OK(join_cgroup("/sock_policy_empty"), "join root cgroup"))
diff --git a/tools/testing/selftests/bpf/progs/lsm_cgroup.c b/tools/testing/selftests/bpf/progs/lsm_cgroup.c
index 3bfa479104be..a3108b1aacf3 100644
--- a/tools/testing/selftests/bpf/progs/lsm_cgroup.c
+++ b/tools/testing/selftests/bpf/progs/lsm_cgroup.c
@@ -168,11 +168,19 @@ int BPF_PROG(socket_alloc, struct sock *sk, int family, gfp_t priority)
 SEC("lsm_cgroup/inet_csk_clone")
 int BPF_PROG(socket_clone, struct sock *newsk, const struct request_sock *req)
 {
+	char cc[] = "reno";
+	int sndbuf = 65536;
+	int tclass = 0x28;
 	int prio = 234;
+	int one = 1;
 
 	if (!newsk)
 		return 1;
 
+	/* MPTCP calls the hook for the msk too. */
+	if (newsk->sk_protocol != IPPROTO_TCP)
+		return 1;
+
 	/* Accepted request sockets get a different priority. */
 	if (bpf_setsockopt(newsk, SOL_SOCKET, SO_PRIORITY, &prio, sizeof(prio)))
 		return 1;
@@ -184,6 +192,16 @@ int BPF_PROG(socket_clone, struct sock *newsk, const struct request_sock *req)
 	if (prio != 234)
 		return 1;
 
+	/* The child is set up. */
+	if (bpf_setsockopt(newsk, SOL_SOCKET, SO_KEEPALIVE, &one, sizeof(one)))
+		return 1;
+	if (bpf_setsockopt(newsk, SOL_SOCKET, SO_SNDBUF, &sndbuf, sizeof(sndbuf)))
+		return 1;
+	if (bpf_setsockopt(newsk, SOL_TCP, TCP_CONGESTION, cc, sizeof(cc)))
+		return 1;
+	if (bpf_setsockopt(newsk, SOL_IPV6, IPV6_TCLASS, &tclass, sizeof(tclass)))
+		return 1;
+
 	/* Can access cgroup local storage. */
 	if (!test_local_storage())
 		return 1;
-- 
2.43.0

