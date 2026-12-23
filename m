Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798013108;
	b=fpHb86MO+foPiY55dcY2cAfB6yRQDAlFGbntlw3FX2Z7BdGDz7qvm3lyGvip9Zc4zoHs
	 47VlPG4IjfeHPyaazX8DRKtEhN7xZiVyhbKIyGp7E9jcNqEu+9wg0qS6H9gYF+NfEYecB
	 kWdtXmMx9HjgIxTyDc/1PG4h/8ML+fJGXg1eKb4CrM3zQSdHwBTmtpqSzS0ez6Wqy2L3L
	 RzhTvO0/dyn2mijULmRvva8Z+p2kmR2vBFSfJjDtX9uhCyGbVVHDmODoIPAHIh6GZouP3
	 hEsg2BxnqwCAqi6bT8CC+EOeOuooTHeP2jC6QjGfvC1K9xTKPEUYl6FK7LMh+0IPtWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798013108;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=mHDGEF+QItxrJiLr2nRtD1IXCj1nqfHOX3Oc9l73cNI=;
	b=dyJUSuv5o46E53Ch34mL20JJSJeoARpeAmzQPJmszi37RJAPEtGlYtiQOHoUjC5sCUkL
	 kl2b8C40ZIKWwhU/8CDebXHwCEDLm9XhRC8bVm0kCCdZbV1d/CLpbG3nV8CguyFK5qPed
	 cJQeCe3iHbCeSQcsqI3BmfVJnbgWoEBV084BL37O8tnvZTn+GXjimHK8K1omLG5roslpd
	 YYjqUt9DVWflBKlF51En1vxEyoWqnhEWctu6CfJf5v9tKpXqaUT8MXHA1xA2xlsyRXegb
	 GbU+8llgp2kOx3k41cV3y1wD/mM+aVmFeXFWWF46vyiOI5PlNifWTjdyVP/pFeJFiYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=B5AJsmiZ;
	arc=none smtp.remote-ip=91.218.175.154
Received: from mta0.migadu.com (out-154.mta0.migadu.com [91.218.175.154])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54650606A336
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 08:05:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54650606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=B5AJsmiZ
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=2s9K6ewGtu6+FAos/Ad0rr2Pez/G3oUdG/NNr00xeJU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798013105; v=1; x=1798617905;
 b=B5AJsmiZrLK7+grS5b5eYDuNbV+bNenaAxv2IyUIHJ8birT/UeHaoVxrFJEyDqQwxwrlqlF+
 a0jMhbSlJrRjNQGxRGkRTC7BZyZ1zTKDCpEBDj/hFROvS1PXd7K38/jU0M6AAyowrO/AYRXicrI
 3SYhxVAs06L4yFY9xqZ50DOY=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 967c898c3207284d;
	Wed, 23 Dec 2026 08:05:04 +0000
X-Mizu-Trace-ID: 967c898c3207284d
X-Migadu-Flow: FLOW_OUT
From: Gang Yan <gang.yan@linux.dev>
To: netdev@vger.kernel.org
Cc: edumazet@kernel.org,
	ncardwell@google.com,
	kuniyu@google.com,
	davem@davemloft.net,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	Gang Yan <yangang@kylinos.cn>
Subject: [PATCH net-next] tcp: fix Sparse warning in congestion control default
Date: Wed, 23 Dec 2026 16:04:56 +0800
Message-ID: <20261223080456.110997-1-gang.yan@linux.dev>
X-Mailer: git-send-email 2.43.0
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

From: Gang Yan <yangang@kylinos.cn>

Use the RCU pointer conversion helpers when atomically replacing the
per-network default congestion control algorithm. This preserves the
existing xchg() semantics while making the address-space transition
explicit to Sparse.

Signed-off-by: Gang Yan <yangang@kylinos.cn>
---
Notes:

While refactoring the MPTCP sched_ops [1] along the same lines as the
TCP congestion-control ops, I noticed that the TCP congestion-control
code also triggers a Sparse warning:

    net/ipv4/tcp_cong.c:304:24: warning: incorrect type in initializer
    (different address spaces)

This patch follows the existing pattern in net/smc/smc_sysctl.c and
net/ipv4/tcp_fastopen.c for atomically replacing an RCU pointer.

Could you please confirm whether this is the preferred way to fix the
warning? If this is considered harmless Sparse noise and is not worth
fixing, please feel free to drop this patch.

Sparse also reports the following warning in net/ipv4/tcp_nv.c:

    net/ipv4/tcp_nv.c:170:12: warning: symbol 'nv_get_bounded_rtt'
    was not declared. Should it be static?

I have intentionally left this warning unchanged. If it is worth fixing,
I can send it as a separate patch or fold it into v2.

[1] https://lore.kernel.org/mptcp/20261223075540.102789-1-gang.yan@linux.dev/

 net/ipv4/tcp_cong.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/ipv4/tcp_cong.c b/net/ipv4/tcp_cong.c
index 526f6ef12..42f5874f7 100644
--- a/net/ipv4/tcp_cong.c
+++ b/net/ipv4/tcp_cong.c
@@ -301,7 +301,8 @@ int tcp_set_default_congestion_control(struct net *net, const char *name)
 	} else if (!bpf_try_module_get(ca, ca->owner)) {
 		ret = -EBUSY;
 	} else {
-		prev = xchg(&net->ipv4.tcp_congestion_control, ca);
+		prev = unrcu_pointer(xchg(&net->ipv4.tcp_congestion_control,
+					  RCU_INITIALIZER(ca)));
 		if (prev)
 			bpf_module_put(prev, prev->owner);
 
-- 
2.43.0

