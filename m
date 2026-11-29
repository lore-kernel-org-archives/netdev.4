Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795996633;
	b=gv6MBKZis4KPoLzFHxUri4/W1Blb4fror6hn9ogAOXTWfyn2dQrAEFc0dV8P03qrfTXz
	 cFGcekb+uSzlpfRUw9iWjc/YR/tVaiT8i6BAxXR5ZvnupkFCb8/m1ALmV2IlX1hKXlf26
	 b/b2KEZpzcpMZtEWN/89IEIT38qjqUIiKTnjFOg60RxIT8TXq5hYW2YBpjxBHxbSILmr/
	 DVTmZg63ezVpsYPdtWsmRAECN1JZN1qOWIfd9YTQzPt0B/mOjrcffBZi5mwtPpm5olIN4
	 bU5UnMQ7xjK7YCJNRbIYnq3WvF1Y9zJ95vOiNrl6g/hTG8fg4BN0SoMjZHSUeNpcucg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795996633;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=U5sFoP6Gcpm6Cw2rr4JItJ4kaazb+8lpwmxRGguEC/g=;
	b=NA9fOimOBGP5dImmvg+k9ykNW7fj2oEVwNE9C/iajiqs6xWD9ejHxTAS5Lb1mbm4iC+G
	 hBcoCBFF55ZeCKKHHgzpO16cutR1ls/ZAFhrChq32gjNQ3EUFZ2dwIajU2sidSUVBZOqA
	 OS9s8oqLtG+gMBv0XbpVJ2hajVMsZZSp6x3SpMceY4AIQ+FWTCGJmRmQCW+rj8en4rvzw
	 FIxUYMwldrkOeJ03jG4JpnsioAUDwJNV1YWxaGKBXM4FYHUO3HdX+fGzJzWBKJcqSJlbs
	 jdGLlHOoLTB4+41wnQGRqmdQEwNXjG891CArmPl2Pac4niVl4iJ6NRG3fFRkGQJeWng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrii.net;
	spf=pass smtp.mailfrom=andrii.net;
	dkim=pass header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=mf8wkX1J;
	arc=none smtp.remote-ip=74.125.82.228
Received: from mail-dy1-f228.google.com (mail-dy1-f228.google.com [74.125.82.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E281B606A31C
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 23:57:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E281B606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andrii.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrii.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=mf8wkX1J
Received: by mail-dy1-f228.google.com with SMTP id 5a478bee46e88-386b8f2f671so5677742eec.1
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 15:57:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrii.net; s=gmail-2025; t=1795996632; x=1796601432; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=U5sFoP6Gcpm6Cw2rr4JItJ4kaazb+8lpwmxRGguEC/g=;
        b=mf8wkX1JQOxI5Kk9Ie6sAuTJLK/4LbV+nLzR981zTZAWLV68F7ziKjxC6ML2dnugUc
         iE3443NwVgk6lWF7SdMf4ZRCqeqtQLi177IWYdAR+huUlwnKWmeJvs27FpthVKAEuS34
         gos0q46/ikfIy2NcfmbJF02gQFhwS2w1+bTy/9ckOATbTQSl0dwgRdMT0BPaAlzIUS69
         jmn2WY/N+122cqaCwM1XoKFuYu7irUX7DsPG08YA5f7oUZOUSUUwxtF5ViX1m8a0uYMj
         q+oVOo5o4shv4FqOh5rrD3YliLeMpEajA5prEugfDO1w5d22qipcNpKZld2Qw76VnUIY
         QTuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795996632; x=1796601432;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U5sFoP6Gcpm6Cw2rr4JItJ4kaazb+8lpwmxRGguEC/g=;
        b=u6iFrPTwnQRIxV4SVB8gM+xmnasp8+3IFxp0GRaOlAbwSoKkepttAVH8rFBNTQ2nln
         eNFZrCDNKIkECLasboNJM/1+fj0p/xd1bs2c56OMetyLGsflJr5+liCb+DYXwxagMMMd
         buouuabkUcTWudaCcfGA27jwAI3yaNOs9/JAX/bV2yWhKXu7UgKLzaOYIau+81FxtXlM
         gOPWBgM091m8K0XCY6i6h1Ggsce2C+nLC0HUyyT4C0P21ZcDCXjmjPAvCoRCWq/zdhBf
         3k7EBkpHwibwnJgporc7O6DgM9i7yL5Uz1IKBs75scOV0BCqjb6jeKdJPXv9yH+ezeeO
         RftQ==
X-Forwarded-Encrypted: i=1; AL+hErEEtigjaqgA9USS9NTCt5Zjym1iFBRHuAZcSi0gs6W/NVn8+mY81xA3cBX9JnKRaRlgudI8Ago=@vger.kernel.org
X-Gm-Message-State: APuU4Z9s8T0kRRMoEtwhVjQEuegbqi8qEDuHRYA5jy0el6y26Df/+YKx
	IVKYHelwArZOEhOFDAEcDfFnByNPbEh4H5MmOpN0sMN1w+BkytFMm3rNgaZ7+U8VdYEl6TTd2Zb
	poT5xEomOCVvqRuG23t/tfxgkGP2DoL/N6jeTuKBCT3AeCuXYwKvZ
X-Gm-Gg: AZFdTZfueZPOdYlt6SU2Ppak6qeN4DCipyfWmnv4aSHBz17puOOTw0gSJftAG/gu38T
	mnrbOlhfvFONEwBDdoRH6zXL0WSCpyXo7roHBVHz7GXNrb6Q8Qsg4iQLQsT2cFjzZo1BMc3nEB2
	rouERvTmfS86XZZWHagnl2gd3jo5cS+xLTrVrv8tg+Y8HrcWlOp9iT1XF5qmJltbyJ/DYaWcr0h
	9Z9t+3wBIoRSoxkidqsyFRvHd/5q22JIcPCdIbcJzNLV7hvoqN3i8YoK84rYg5k4rvg4UoHMyok
	2e4qiEFhL7q+9bbgUwq3Red4gwoQoaX56novQXvZX8mnDxi6e33aYcpUFybyQtQQCLG9YCAG4J8
	6r6tHmyM2tk0FWU4TXJE/RQ==
X-Received: by 2002:a05:7300:f68e:b0:386:240c:19d6 with SMTP id 5a478bee46e88-386241b6d72mr27556453eec.6.1795996631870;
        Sun, 29 Nov 2026 15:57:11 -0800 (PST)
Received: from andrii.ai (mac.hestia.andrii.net. [2602:f337:ed:4865:7374:6961:204d:6163])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-38567cad5a7sm4903286eec.24.2026.11.29.15.57.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 15:57:11 -0800 (PST)
X-Relaying-Domain: andrii.net
From: Andrii Tereshchenko <opensource@andrii.net>
To: Eric Dumazet <edumazet@kernel.org>,
	Neal Cardwell <ncardwell@google.com>
Cc: Kuniyuki Iwashima <kuniyu@google.com>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Sabrina Dubroca <sd@queasysnail.net>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Matthieu Baerts <matttbe@kernel.org>,
	Mat Martineau <martineau@kernel.org>,
	Geliang Tang <geliang@kernel.org>,
	Florian Westphal <fw@strlen.de>,
	netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net] tcp: drop skb extensions before queueing a received skb
Date: Sun, 29 Nov 2026 16:57:10 -0700
Message-ID: <bd169df0-f88c-417b-91aa-c9b0f11a28b8@mid.andrii.net>
X-Mailer: git-send-email 2.56.0
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

secpath_reset() keeps the xfrm states when another extension is active
and a clone shares the extensions, so a queued skb can keep an IPv6
IPcomp tunnel state alive past its network namespace:

  WARNING: net/ipv6/xfrm6_tunnel.c:341 at xfrm6_tunnel_net_exit+0xb7/0x180
  BUG: KASAN: slab-use-after-free in xfrm6_tunnel_destroy+0x41b/0x4c0

Drop all extensions in tcp_cleanup_skb() before the skb is queued, except
MPTCP's and PSP's, which TCP still needs there; with those, only the
secpath goes, as before. tcp_add_backlog() keeps secpath_reset(), as PSP
needs its extension until tcp_v{4,6}_do_rcv().

Made with an AI coding assistant, reviewed by the submitter.

Fixes: 9b6412e6979f ("tcp: drop secpath at the same time as we currently drop dst")
Suggested-by: Eric Dumazet <edumazet@kernel.org>
Cc: stable@vger.kernel.org
Signed-off-by: Andrii Tereshchenko <opensource@andrii.net>
---
Sabrina Dubroca's first version of 9b6412e6979f dropped the extensions
in tcp_eat_recv_skb(); Eric Dumazet asked for the drop at enqueue
instead, which is where this patch does it, and Paolo Abeni noted
MPTCP's extension, which it keeps:
https://lore.kernel.org/netdev/879a4592e4e4bd0c30dbe29ca189e224ec1739a5.1739201151.git.sd@queasysnail.net/

Related, not a dependency: Henry Martin's "net: fix xfrm_state refcount
underflow and leak in skb_ext COW" (net, v3, 2026-11-25) fixes the
refcounts of an inactive secpath slot in skb_ext_maybe_cow(); this patch
does not touch skb_ext and applies with or without it.
https://lore.kernel.org/netdev/20261125020718.261041-1-bsdhenrymartin@gmail.com/

Found by an AI coding assistant, checking TCP for the shared-extension
case of the UDP fix posted alongside. It reproduces on unmodified net and
6.18.y without fault injection; a reproducer is available to the
maintainers on request. Tested with it, and with the TCP, TLS, MPTCP and
PSP selftests: no regressions.

 include/net/tcp.h       | 26 ++++++++++++++++++++++++--
 net/ipv4/tcp_fastopen.c |  2 +-
 net/ipv4/tcp_input.c    |  4 ++--
 net/ipv4/tcp_ipv4.c     |  6 +++++-
 4 files changed, 32 insertions(+), 6 deletions(-)

diff --git a/include/net/tcp.h b/include/net/tcp.h
index 869e780fcb48..3f14ea632486 100644
--- a/include/net/tcp.h
+++ b/include/net/tcp.h
@@ -829,10 +829,32 @@ static inline void tcp_check_space(struct sock *sk)
 
 void tcp_sack_compress_send_ack(struct sock *sk);
 
-static inline void tcp_cleanup_skb(struct sk_buff *skb)
+/* Drop what the receive queue does not need, here on the RX CPU: dst and
+ * skb extensions. MPTCP may just have attached its own extension, and PSP
+ * checks queued skbs against a new association (psp_sock_set_tx_key()),
+ * so with either one only the secpath goes.
+ */
+static inline bool tcp_skb_keep_ext(const struct sk_buff *skb,
+				    const struct sock *sk)
+{
+	if (sk_is_mptcp(sk))
+		return true;
+#if IS_ENABLED(CONFIG_INET_PSP)
+	if (skb_ext_exist(skb, SKB_EXT_PSP))
+		return true;
+#endif
+	return false;
+}
+
+static inline void tcp_cleanup_skb(struct sk_buff *skb, const struct sock *sk)
 {
 	skb_dst_drop(skb);
-	secpath_reset(skb);
+	if (unlikely(skb_has_extensions(skb))) {
+		if (tcp_skb_keep_ext(skb, sk))
+			secpath_reset(skb);
+		else
+			skb_ext_reset(skb);
+	}
 }
 
 static inline void tcp_add_receive_queue(struct sock *sk, struct sk_buff *skb)
diff --git a/net/ipv4/tcp_fastopen.c b/net/ipv4/tcp_fastopen.c
index 7f7eb3cc1c04..8558c8415e91 100644
--- a/net/ipv4/tcp_fastopen.c
+++ b/net/ipv4/tcp_fastopen.c
@@ -265,7 +265,7 @@ void tcp_fastopen_add_skb(struct sock *sk, struct sk_buff *skb)
 	if (!skb)
 		return;
 
-	tcp_cleanup_skb(skb);
+	tcp_cleanup_skb(skb, sk);
 	/* segs_in has been initialized to 1 in tcp_create_openreq_child().
 	 * Hence, reset segs_in to 0 before calling tcp_segs_in()
 	 * to avoid double counting.  Also, tcp_segs_in() expects
diff --git a/net/ipv4/tcp_input.c b/net/ipv4/tcp_input.c
index d9a66a1342ef..50f3f2760c94 100644
--- a/net/ipv4/tcp_input.c
+++ b/net/ipv4/tcp_input.c
@@ -5696,7 +5696,7 @@ static void tcp_data_queue(struct sock *sk, struct sk_buff *skb)
 		__kfree_skb(skb);
 		return;
 	}
-	tcp_cleanup_skb(skb);
+	tcp_cleanup_skb(skb, sk);
 	__skb_pull(skb, tcp_hdr(skb)->doff * 4);
 
 	reason = SKB_DROP_REASON_NOT_SPECIFIED;
@@ -6731,7 +6731,7 @@ void tcp_rcv_established(struct sock *sk, struct sk_buff *skb)
 			NET_INC_STATS(sock_net(sk), LINUX_MIB_TCPHPHITS);
 
 			/* Bulk data transfer: receiver */
-			tcp_cleanup_skb(skb);
+			tcp_cleanup_skb(skb, sk);
 			__skb_pull(skb, tcp_header_len);
 			tcp_ecn_received_counters(sk, skb,
 						  len - tcp_header_len);
diff --git a/net/ipv4/tcp_ipv4.c b/net/ipv4/tcp_ipv4.c
index 2fc92a7884fc..014364828e0c 100644
--- a/net/ipv4/tcp_ipv4.c
+++ b/net/ipv4/tcp_ipv4.c
@@ -1926,7 +1926,11 @@ enum skb_drop_reason tcp_add_backlog(struct sock *sk, struct sk_buff *skb)
 	 */
 	skb_condense(skb);
 
-	tcp_cleanup_skb(skb);
+	/* Only the secpath: PSP needs its extension until tcp_v4_do_rcv(),
+	 * and the full cleanup runs when the backlog is processed.
+	 */
+	skb_dst_drop(skb);
+	secpath_reset(skb);
 
 	if (unlikely(tcp_checksum_complete(skb))) {
 		bh_unlock_sock(sk);

base-commit: a8710eac64316fc48f29eb3c2ae0746af2100e2e
-- 
2.53.0

