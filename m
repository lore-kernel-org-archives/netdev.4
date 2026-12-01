Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796127766;
	b=Q7+1oiJPgegrsqS5KKDhKGfbUzo7Ae0SZ4FFhEjh3JKqcYlKBMLaHE6DPb5F6cdWTSXE
	 jhTMPQ9Qao1GHa+BG6VqV4m/VRrOp45i7yP1+GnIeTCKk5Aq8tvx+dR5XOb/rrob58NzK
	 Eny278j/fvtB5pX5vVJVHD6Pbd3+H9lp6Y6TdfpZ86gsuV7Xwb3QamH/MlJbnaTT037E8
	 PCZK68CNzOC1jJLg8XrBV5uhuvX8oNNBr2qnpeX+tQUt5WD0QwWm38tfmetdqy93UJPbp
	 LKd8dulcX2vKPPUf2SUlkU08ThHM/hHY+Gxp857WNA3Myas04PeuGN/haLlbOSdUbJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796127766;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QztZm4mlN0ouxgvbqSSOnp39UdxDKrdTdGbCZmEv2/Q=;
	b=Ex2Os9CUAjkYGbRHpdsn9MlFmQtB/howsJy8ZiVkz6Vx7LrtFqyLJKL/o3OVAnVwGyUp
	 Qov3Jsi4fuDhH5Y6L89SilRrke19EQ5qrzc2q9RQxPun32NzwkbrwL5rZKhWW2TW6978a
	 f/fo4LXDH7+4eT84nM2HUIqBIyPzB0zTiIoBOYRd/HNWfhz6xoH8b3nZ3J/F9G5O3Oq1I
	 1Imh2L7554f/J6QbAhDPdBTnTa6/hpbcnVU7C4ce+FASJHrPZcnwdWUw2c+yRfnNozDhr
	 CJh9Gmi4J7Bw+TRTpT/nbebfLobOUSAzOsMP/POD93dO0i27Fxo3hHWPuKmsZlaRf2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=cKn90T3B;
	arc=none smtp.remote-ip=91.218.175.72
Received: from mta0.migadu.com (out-72.mta0.migadu.com [91.218.175.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7239606A32A
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 12:22:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7239606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=cKn90T3B
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=4leMXSPuUAPtOYEiyxlqxwznQbTWmlATGeGrly814MQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796127763; v=1; x=1796732563;
 b=cKn90T3Bd6szdcq6RbDp45oZ06SgAES+XN3azToNwQwgfAvyjpKUIHialuVAf5QMR7nrKT6r
 Gf1rbLZK9cv+rvg2Vb20nUj5ZfLmWP25ams3x6Xl/oihhmQ89r6RZHQLMJ/r1ActnLDDOBsufzV
 JcVOlE0STNW25lc44UvK1TpM=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 4aa737073f3684b3;
	Tue, 01 Dec 2026 12:22:42 +0000
X-Mizu-Trace-ID: 4aa737073f3684b3
X-Migadu-Flow: FLOW_OUT
From: Jiayuan Chen <jiayuan.chen@linux.dev>
To: bpf@vger.kernel.org
Cc: Jiayuan Chen <jiayuan.chen@linux.dev>,
	John Fastabend <john.fastabend@gmail.com>,
	Jakub Sitnicki <jakub@cloudflare.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Willem de Bruijn <willemb@google.com>,
	Neal Cardwell <ncardwell@google.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Shuah Khan <shuah@kernel.org>,
	Sechang Lim <rhkrqnwk98@gmail.com>,
	Mattia Meleleo <mattia.meleleo@coralogix.com>,
	Michal Luczaj <mhal@rbox.co>,
	Zijian Zhang <zijianzhang@bytedance.com>,
	linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH bpf v2 03/10] bpf, sockmap: Fix empty sk_msg queued by ingress redirect
Date: Tue,  1 Dec 2026 20:18:51 +0800
Message-ID: <20261201122055.269577-4-jiayuan.chen@linux.dev>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201122055.269577-1-jiayuan.chen@linux.dev>
References: <20261201122055.269577-1-jiayuan.chen@linux.dev>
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

An SK_MSG program can pop the whole message with bpf_msg_pop_data() and
then redirect it with BPF_F_INGRESS. tcp_bpf_send_verdict() does not
check for that and calls bpf_tcp_ingress() with nothing to send. Its
do-while loop still walks the empty ring, charges zero bytes and queues
a zero sized sk_msg on the peer's ingress_msg.

__sk_msg_recvmsg() hits the zero length element first, returns -EFAULT
and never dequeues it, so every later message on that socket sits
behind it and recvmsg() keeps failing. Only tearing down the psock gets
rid of it.

Return early from bpf_tcp_ingress() when the message is empty. SK_PASS
and egress redirect already send nothing in that case.

Fixes: 5d609ba26247 ("bpf, sockmap: Several fixes to bpf_msg_pop_data")
Signed-off-by: Jiayuan Chen <jiayuan.chen@linux.dev>
---
 net/ipv4/tcp_bpf.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/ipv4/tcp_bpf.c b/net/ipv4/tcp_bpf.c
index e59103e77aa5f..7191b95c7b1c7 100644
--- a/net/ipv4/tcp_bpf.c
+++ b/net/ipv4/tcp_bpf.c
@@ -39,6 +39,9 @@ static int bpf_tcp_ingress(struct sock *sk, struct sk_psock *psock,
 	struct sk_msg *tmp;
 	int i, ret = 0;
 
+	if (!msg->sg.size)
+		return 0;
+
 	tmp = kzalloc_obj(*tmp, __GFP_NOWARN | GFP_KERNEL);
 	if (unlikely(!tmp))
 		return -ENOMEM;
-- 
2.43.0

