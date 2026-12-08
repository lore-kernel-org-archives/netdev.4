Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796698476;
	b=4kGGrSMzIJorvTnw8aNipkS7sBte24h/ZmWz4WIFoe81xu5ml4rOclYcZ1I+f7ZlSlCd
	 oK/PGCA43SBM/HVub5raQdfwzRpCIX43oMGShaBIN0/oLL747PnF/QpHbQry2pQoqi0Wt
	 dv9NsUliWAN8UtoPy0LXlNoRT40YiqNp/UkLzkHOrD6BiIdrcvwAPVrJV/rNkXB3GzKD7
	 os+eQrIoHn/EF6CuokuSqrMAXs7n2C16QS4+FW8fj5Dm+dj0RFC4jU07FGwykMD5f/n2T
	 L3FyNfizKnagwrZTTT3ed63pO+/cVf5N9qucIMQWRHsQBbh+SzMfEqn2PC8DmF6R8yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698476;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=AUbFSWfa8GgnV14LfYfCH/7T5Ic3Urtu0bc59b1M9iI=;
	b=IhZNwll4MmZWMtF/vsJbMwltAOW3pwxGhwmo8+8n3tLQuAQ5tjSFj+eXjYtWbDgTxdZX
	 7vCTnriMnbshLzD9zSjUYTXaBIYpDpJ5yANXhufuf5w4XGCzunh2oEGdq/UmCj4YaZaKz
	 ojOH2H2CwODEGTl9SJ6qSmK/Vse3NXhpYxexavYyc6mWz0etTs9u0ndWRmnAYarQc9cPn
	 cJJb3oXsoZIsFSUF11myZAbSuee6c0m8aejR4ZB8LX2mJ9ZQ39YYOSip0UdmaeaZs8Yx3
	 c+9q/y2H1BrLy1c+aMy2OpABuHZvxvWd0vWyh346YQf9Id/v4io0NuN4+tUN1j0Ydaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wU5kbuPZ;
	arc=none smtp.remote-ip=95.215.58.95
Received: from mta1.migadu.com (out-95.mta1.migadu.com [95.215.58.95])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4108606A33B
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 02:54:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4108606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wU5kbuPZ
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=YydCVmsdXmVC0DfzGu+XeHleIbihN7tovMYzznWMIfE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796698473; v=1; x=1797303273;
 b=wU5kbuPZTKbM0zETqJs4YT0XHZdyzsirFoFbYF/0pn6LeyNbnMROyDEEJ6nS1QrsBchR5kAq
 H/yOzPAdZwnxjWaV4yR4sZQvmlG488eLGckogmW0Mik55E8qE2YLfC0lejP+QjItApSSO4XoiGe
 Pe4Ra/5gxymHwXn8wi5WQrZQ=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e147d58a8f41c815;
	Tue, 08 Dec 2026 02:54:33 +0000
X-Mizu-Trace-ID: e147d58a8f41c815
X-Migadu-Flow: FLOW_OUT
From: Jiayuan Chen <jiayuan.chen@linux.dev>
To: netdev@vger.kernel.org
Cc: Jiayuan Chen <jiayuan.chen@linux.dev>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Subject: [PATCH net-next] tcp: drop SKB_DROP_REASON_TCP_OLD_ACK
Date: Tue,  8 Dec 2026 10:54:19 +0800
Message-ID: <20261208025420.405850-1-jiayuan.chen@linux.dev>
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

After commit 944ae66642b7 ("tcp: remove dead code in
tcp_rcv_state_process()"), SKB_DROP_REASON_TCP_OLD_ACK has no user
left, and so SK_RST_REASON_TCP_OLD_ACK can never be reported. Drop
them.

Signed-off-by: Jiayuan Chen <jiayuan.chen@linux.dev>
---
 include/net/dropreason-core.h | 3 ---
 include/net/rstreason.h       | 5 -----
 2 files changed, 8 deletions(-)

diff --git a/include/net/dropreason-core.h b/include/net/dropreason-core.h
index 767f528e099c5..8810942ee39a1 100644
--- a/include/net/dropreason-core.h
+++ b/include/net/dropreason-core.h
@@ -50,7 +50,6 @@
 	FN(TCP_INVALID_SYN)		\
 	FN(TCP_CLOSE)			\
 	FN(TCP_FASTOPEN)		\
-	FN(TCP_OLD_ACK)			\
 	FN(TCP_TOO_OLD_ACK)		\
 	FN(TCP_ACK_UNSENT_DATA)		\
 	FN(TCP_OFO_QUEUE_PRUNE)		\
@@ -333,8 +332,6 @@ enum skb_drop_reason {
 	SKB_DROP_REASON_TCP_CLOSE,
 	/** @SKB_DROP_REASON_TCP_FASTOPEN: dropped by FASTOPEN request socket */
 	SKB_DROP_REASON_TCP_FASTOPEN,
-	/** @SKB_DROP_REASON_TCP_OLD_ACK: TCP ACK is old, but in window */
-	SKB_DROP_REASON_TCP_OLD_ACK,
 	/** @SKB_DROP_REASON_TCP_TOO_OLD_ACK: TCP ACK is too old */
 	SKB_DROP_REASON_TCP_TOO_OLD_ACK,
 	/**
diff --git a/include/net/rstreason.h b/include/net/rstreason.h
index 979ac87b5d994..a6e0a1e5b7cf4 100644
--- a/include/net/rstreason.h
+++ b/include/net/rstreason.h
@@ -13,7 +13,6 @@
 	FN(TCP_TOO_OLD_ACK)		\
 	FN(TCP_ACK_UNSENT_DATA)		\
 	FN(TCP_FLAGS)			\
-	FN(TCP_OLD_ACK)			\
 	FN(TCP_ABORT_ON_DATA)		\
 	FN(TCP_TIMEWAIT_SOCKET)		\
 	FN(INVALID_SYN)			\
@@ -72,8 +71,6 @@ enum sk_rst_reason {
 	SK_RST_REASON_TCP_ACK_UNSENT_DATA,
 	/** @SK_RST_REASON_TCP_FLAGS: TCP flags invalid */
 	SK_RST_REASON_TCP_FLAGS,
-	/** @SK_RST_REASON_TCP_OLD_ACK: TCP ACK is old, but in window */
-	SK_RST_REASON_TCP_OLD_ACK,
 	/**
 	 * @SK_RST_REASON_TCP_ABORT_ON_DATA: abort on data
 	 * corresponding to LINUX_MIB_TCPABORTONDATA
@@ -209,8 +206,6 @@ sk_rst_convert_drop_reason(enum skb_drop_reason reason)
 		return SK_RST_REASON_TCP_ACK_UNSENT_DATA;
 	case SKB_DROP_REASON_TCP_FLAGS:
 		return SK_RST_REASON_TCP_FLAGS;
-	case SKB_DROP_REASON_TCP_OLD_ACK:
-		return SK_RST_REASON_TCP_OLD_ACK;
 	case SKB_DROP_REASON_TCP_ABORT_ON_DATA:
 		return SK_RST_REASON_TCP_ABORT_ON_DATA;
 	default:
-- 
2.43.0

