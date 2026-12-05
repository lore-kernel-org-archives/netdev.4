Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796500964;
	b=leuW4qiPvnBajlm2dOqy3YSknLe47yDvvSfqqqv4JEo7YodgyCAaXqlqHhm/Iim9qZCO
	 uLkkhaIMOWoofAewmtGzlnRv+LPC+P84E0M1YISmYx/Y2sBbtGy17D/GQlmZ6Dfg/K/DL
	 vYHJUg8BfRN0h9lvevotWWZAfjgpzX3dy+4v3v49qAzLsaHcXX0yfLU6p1/FvIlgaKKlS
	 ++J3yfRO7+BBBvgsuWiGfJDf9p9eaomPQFYoCfkc2kwY07EKAAoKCPv2PVrtXkYKxgbXV
	 VArRO01JI9oDvNrng2jS8ZMuDcobQkoCGzJCarTKX2AxLnbu8DV3Azha8dZOweMlwSQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796500964;
	h=Received:DKIM-Signature:Received:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:From:Date:Subject:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rasmeo2s03Yw5GWrVj0smhIlV//t5UQVMBYHVoR3WBk=;
	b=z5eLSZL0ytZ+tD+QFq0DKvW6ASS0WsicwHjpdZNpSrHfy2hvtAI5GcR+ZJ/kTNChMxw3
	 cacGi6psp4+Ur0HLEK7IirvvHyGkwiOuqfDE3318ZOfPU9Zok5mFV4Ug8FFwMTQFt21vg
	 SgPWuq2RBucbS04qwBUV7h3mMfICuhfu6+l2vK4TAekmtef3Ci/UZwh/kVqOIlvE66ola
	 gjItKEQ8bD1m8+Ks3KDvj86aPpO7QHv4B2YTUVCoF4kgwFGBpreQSdhqDvKMIvrManT1X
	 WKTffqWuzP0CnbD5vx++b7K2WvryNrFHfiTd+uslIZgWterqp5YyrMv3gH4hjTHiR5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="VN/qb0cA";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB2E6606A31F
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 20:02:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VN/qb0cA
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796500964;
	b=GA9Zyngp99vSZ0kRII/M9ylJzvNrDNcn5hW8ZYRAmnSGUC5RYKtvlBjzA9/0DW0ruFDV
	 W5zg7fOTvxKXct5lrbRokI5TvCCS+CY3qiAJLQZNeC+ZgLUH9ZbeuKrNnaqqjgMgGnF6G
	 wEePggKayUgwtjSMr4s4henacehMpQ7JG+We4fYHi2Mgc6jrk8cluTO3pdRiAe4xuN+tP
	 tUaOiOuTfD4UzkImP3FWV0P+AY+8Hwqwv9SQCnxj+xDhmO7vtbK2Z5d4JhBzv2nm3zNJh
	 f+UwhfduvbAJXxOtysxGZafSd/lVL3zAAWsUKHsQlfGF5Mx8e7JlX9YHlEUNG8wR/Fg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796500964;
	h=DKIM-Signature:Received:MIME-Version:Content-Type:Message-Id:
	 X-B4-Tracking:X-Change-ID:From:Date:Subject:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rasmeo2s03Yw5GWrVj0smhIlV//t5UQVMBYHVoR3WBk=;
	b=RQrd5D1Dm47TegB29cUuIrAECd/hOkG9zxY47SxPZ6AnyDJQii2D0kT/H3tXhY76J5nO
	 +9dOZrjgdQQSJ4HA04HwVy4vf22kJP9HgzNweXhoqMJDv6fBIwqXDlJZwSYlAuUaVHwDu
	 uiwkMel6UhBAixb9Ep8Smklgin+2nHtmlXKhXHtY/yXLJNjrn4lVP3YzzRCLw42qZHXvY
	 CRinKIm1IR4BcvAkWYPpu3j7VQGQfxrrGa8K0UfxvmAucLP0dQY1ElelQv9ydz3/jaUDu
	 b7y3LKestAEhT+j5/CfsOvA+PH2yPD2+M3E7zbXgfQ8J1aW9SUp51bNGvgaYOe47Dtw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E2D8F1F0092B;
	Sat,  5 Dec 2026 20:02:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796500964;
	bh=rasmeo2s03Yw5GWrVj0smhIlV//t5UQVMBYHVoR3WBk=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=VN/qb0cAXFGlbCRUrapWOQ9oNv8JkMNpkWeisXV8OoIdb/+6wXsx8lHX1KWKq1I1v
	 F/F2wOJdN5Syrt9O2BN1qgvQiTzJQ78a5aveDqk4pUZ7MIL5HFWXa3MQ6M4tH4KuTM
	 z8MgoyGuh7cTrop1/bK8iaz5XLsi8XwoUPOM6RgunhEsKU3OzjGOw71rUQBUusEk8P
	 w2AZ2kK4S0qZrRBURnaJem2yMdaauKyw8mPVUGiZCj/QalB6AZv0ociabuP5rj5D5Y
	 UAx4chPA/fjSBSZrY8Q80ZbqblKBCirTU4NvADhr7ZTJOPc72KuQO//AyTSeM19cza
	 jUeahEqWSyCcw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 73A0850455;
	Sat,  5 Dec 2026 20:02:43 +0000 (UTC)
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
Message-Id: <20261205-sched-ematch-v1-1-24c0efb35d6d@certik.com>
X-B4-Tracking: v=1; b=H4sIAHJsFGsC/yWMWwrCMBQFt1LutxfaBkXdiviRx4mJaCK5qQile
 zfRzxnOmZUEJULoPKxU8I4Sc2ow7QayQacbOLrGNI/zYZrHPYsNcIynrjawgvNe4ehPylC7vAp
 8/PxyF0qodP1LWcwdtvZQnxktYFN0sqErQXI15wd3T9v2BQBlzxOVAAAA
X-Change-ID: 20261205-sched-ematch-3edff3e8f93b
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Sat, 05 Dec 2026 06:14:04 +0000
Subject: [PATCH net] net/sched: bound ematch container evaluation
To: netdev@vger.kernel.org
Cc: jhs@mojatatu.com, jiri@resnulli.us, davem@davemloft.net, 
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, 
 horms@kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796500594; l=2484;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=HyUhpzoAnWvV1eD0yy1ts/f0X/ZojUYrw/0C+Swj6YU=;
 b=r8K88gptPw8QOg4EyfJCcKFYJE9OPwR+En/2D9KKdQ9ceghfblXd7Ois0lzkOF6cokDbbCyjM
 syz+5mkU5DSCbDsY5ENqciNf/ZoIO4UT8eygM0e1wcuuWfzjr3aaGDx
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com
Content-Transfer-Encoding: 7bit

From: Dickson Wu <dickson.wu@certik.com>

Several AND containers can point to the same later match sequence.
The ematch walker bounds nesting depth, but it visits that shared
sequence again after each container. A small filter tree can
therefore take exponential work to classify one packet.

An unprivileged user in a user and network namespace can create
such a tree through rtnetlink, and every packet that reaches the
filter then keeps its CPU busy in classification. Bound the number
of evaluated matches in proportion to the configured tree size and
return no match when the budget is exhausted. A tree without
shared or overlapping substructures remains within the budget.

A reproducer is available on request.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
Matched net-tip x86_64 W=1 ematch.o builds: zero warnings.
KVM with mapped UID 1000: the nonshared control completed on both
images. The base shared-container trigger stalled with RCU traces
at 22 and 85 seconds and timed out at 100 seconds; patched completed
the same K=3, L=31 send in 0.000016 seconds.
Matched basic tdc: 47 passes and 13 shared failures on each image;
three needed unavailable skbedit and ten needed unavailable canid.
There were no patched-only failures.

This was found and the fix prepared with AI coding tools (OpenAI Codex
agents, with review by Claude). I went over the analysis and the patch
before signing off.

 net/sched/ematch.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/net/sched/ematch.c b/net/sched/ematch.c
index a8e06cf053c9..92e568c8e6c2 100644
--- a/net/sched/ematch.c
+++ b/net/sched/ematch.c
@@ -506,9 +506,12 @@ int __tcf_em_tree_match(struct sk_buff *skb, struct tcf_ematch_tree *tree,
 	int stackp = 0, match_idx = 0, res = 0;
 	struct tcf_ematch *cur_match;
 	int stack[CONFIG_NET_EMATCH_STACK];
+	unsigned int budget = 2 * tree->hdr.nmatches + CONFIG_NET_EMATCH_STACK;
 
 proceed:
 	while (match_idx < tree->hdr.nmatches) {
+		if (unlikely(!budget--))
+			goto match_limit;
 		cur_match = tcf_em_get_match(tree, match_idx);
 
 		if (tcf_em_is_container(cur_match)) {
@@ -546,6 +549,10 @@ int __tcf_em_tree_match(struct sk_buff *skb, struct tcf_ematch_tree *tree,
 
 	return res;
 
+match_limit:
+	net_warn_ratelimited("tc ematch: match limit exceeded\n");
+	return 0;
+
 stack_overflow:
 	net_warn_ratelimited("tc ematch: local stack overflow, increase NET_EMATCH_STACK\n");
 	return -1;

