Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.209
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796119237;
	b=UPsIFajqTgPiJ6c+Z+mIUoU7Vb/lYTcXAyvECEBGBPyLK3bcTUNhljuPzRJTbSdvGhmc
	 wmPSPUu27zNf32l9kCt8GRqFA0p23GB/qQZ1mEzOWcNxYmU94hGUzWKDjN6KgqjDb2QCc
	 WRWYx2g7EqjYYYoWbNtlcJze0gyzmBhaXScnV4JyyTZ/b8C+H63E7Ru8ZdM6HnYslX/Lg
	 zD0+QHOs1i2jVhyRPBP9zsnCIO1jSe7hayYzd0qAhHge9mxKxx0IZxCm6pvhlLPCiTJ9Q
	 wwSaZqh4e7CjkW/gqtPJbbMOBThGWf3qMpbspTJBge6rW8AFaBV1PpVAUt1Zks3dVUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796119237;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=tk3tcxx8k7itBpMmG9E9TeXC76f01LbKHZpNCTC0xt4=;
	b=PjiaP4OeIfuAlvLrKRkLVKUubZkb2Vw87D5YbBQT3ORSsqR+LfSVNKbrkBbSO8zwRKLk
	 Hc9WCqae4OvN8T2CS1icro07OLZ9Wdb4FYu1kfBIy8PPkvgrf9SnvLftM0cbB3O3/BtUY
	 HFqGD/PqBN20/oLTqeJdczd3yWRy1iZ5sDZ0vCw8YkfvT0V6GG469ddol4VAFGdqHsTAR
	 ltxHtVKN4xPJGlKmA3dXdfZaDVNa1Q5chMB9K0ZNA99Vf2ttjO1LLV5dBZnPQsiXQx7GR
	 f4flKxDNIurJb3YVh2OyF2gvio19BZwP53n3JAVZ1mR0fiZZZfsfQAatA/SX/Ft1baw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xXRTRzWW;
	arc=none smtp.remote-ip=95.215.58.209
Received: from mta1.migadu.com (out-209.mta1.migadu.com [95.215.58.209])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60F63606A32C
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 10:00:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60F63606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xXRTRzWW
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=gTF+GEO8gmuvCky8BkYXt3uBUXFHTfg9ADy6Tj3tuH8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796119234; v=1; x=1796724034;
 b=xXRTRzWW3HRndKbUeFXBgxsGKz+JLGVXkOehcwTsmXv4QxUijTzK+8y/JLl+yGbbIMNz+OXm
 7Mfg35KQ4iXbsd19JAMsSs80mwPfrZiw9aNC81PvYrX81JRSfzwb+Ut04mTebXl8VAJg6dokrgI
 ZvAKy0zjfPjJBGEZjgRgCm6A=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 4ffe7fba5e348ffb;
	Tue, 01 Dec 2026 10:00:34 +0000
X-Mizu-Trace-ID: 4ffe7fba5e348ffb
X-Migadu-Flow: FLOW_OUT
From: Jiayuan Chen <jiayuan.chen@linux.dev>
To: netdev@vger.kernel.org
Cc: Jiayuan Chen <jiayuan.chen@linux.dev>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Neal Cardwell <ncardwell@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>
Subject: [PATCH net-next] tcp: rstreason: introduce SK_RST_REASON_TCP_LISTEN_OVERFLOW
Date: Tue,  1 Dec 2026 18:00:23 +0800
Message-ID: <20261201100024.183043-1-jiayuan.chen@linux.dev>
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

In tcp_check_req(), the RST sent for accept queue overflow and others
and the RST sent for a SYN in window both use
SK_RST_REASON_INVALID_SYN, so the tcp_send_reset tracepoint can not
tell them apart.

Add SK_RST_REASON_TCP_LISTEN_OVERFLOW for the former.

Signed-off-by: Jiayuan Chen <jiayuan.chen@linux.dev>
---
 include/net/rstreason.h  | 6 ++++++
 net/ipv4/tcp_minisocks.c | 4 +++-
 2 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/include/net/rstreason.h b/include/net/rstreason.h
index 979ac87b5d994..05bcc84b740c3 100644
--- a/include/net/rstreason.h
+++ b/include/net/rstreason.h
@@ -23,6 +23,7 @@
 	FN(TCP_STATE)			\
 	FN(TCP_KEEPALIVE_TIMEOUT)	\
 	FN(TCP_DISCONNECT_WITH_DATA)	\
+	FN(TCP_LISTEN_OVERFLOW)		\
 	FN(MPTCP_RST_EUNSPEC)		\
 	FN(MPTCP_RST_EMPTCP)		\
 	FN(MPTCP_RST_ERESOURCE)		\
@@ -123,6 +124,11 @@ enum sk_rst_reason {
 	 * disconnecting, so we have to send an RST.
 	 */
 	SK_RST_REASON_TCP_DISCONNECT_WITH_DATA,
+	/**
+	 * @SK_RST_REASON_TCP_LISTEN_OVERFLOW: listener queue full
+	 * Only sent when net.ipv4.tcp_abort_on_overflow is set.
+	 */
+	SK_RST_REASON_TCP_LISTEN_OVERFLOW,
 
 	/* Copy from include/uapi/linux/mptcp.h.
 	 * These reset fields will not be changed since they adhere to
diff --git a/net/ipv4/tcp_minisocks.c b/net/ipv4/tcp_minisocks.c
index a05bb02e204c3..be467a0e13d19 100644
--- a/net/ipv4/tcp_minisocks.c
+++ b/net/ipv4/tcp_minisocks.c
@@ -689,6 +689,7 @@ struct sock *tcp_check_req(struct sock *sk, struct sk_buff *skb,
 			   bool fastopen, bool *req_stolen,
 			   enum skb_drop_reason *drop_reason)
 {
+	enum sk_rst_reason rst_reason = SK_RST_REASON_INVALID_SYN;
 	struct tcp_options_received tmp_opt;
 	struct sock *child;
 	const struct tcphdr *th = tcp_hdr(skb);
@@ -960,6 +961,7 @@ struct sock *tcp_check_req(struct sock *sk, struct sk_buff *skb,
 		inet_rsk(req)->acked = 1;
 		return NULL;
 	}
+	rst_reason = SK_RST_REASON_TCP_LISTEN_OVERFLOW;
 
 embryonic_reset:
 	if (!(flg & TCP_FLAG_RST)) {
@@ -968,7 +970,7 @@ struct sock *tcp_check_req(struct sock *sk, struct sk_buff *skb,
 		 * avoid becoming vulnerable to outside attack aiming at
 		 * resetting legit local connections.
 		 */
-		req->rsk_ops->send_reset(sk, skb, SK_RST_REASON_INVALID_SYN);
+		req->rsk_ops->send_reset(sk, skb, rst_reason);
 	} else if (fastopen) { /* received a valid RST pkt */
 		reqsk_fastopen_remove(sk, req, true);
 		tcp_reset(sk, skb);
-- 
2.43.0

