Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795893450;
	b=O5GlEjwJ5m914qp1aGg9F4pLXO4/+433UW8SllxS/sUeYh4fX3bjFXU2rFb19EZGkLo+
	 JkjxH+fE61DS0ADlcT8Cbzkwb66B5KvlSRWa+UryqwJX8vtJtJR2O3vbwYJI05P4S4ZaD
	 ANej7VyrC4eyvc0tu6k9iv4jBe1k+6u9taxJ+16B2JZG1I+COW+rnPuqi9cNEEdGM+BBx
	 El7ZrZVM9dXBEYZYEOOgEpm41xJp8AogPdUZxQBjyhfGs1x0aG3prUyWaj7m6t+TA+910
	 2V8xb7EOtWjIh8lq8jzdl+rsYpPKsFe0Stna1jd0MJPj/uuSGi0EKgBeUx7cmpdDkOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795893450;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QUK5tpsjHfYjC2Y9d3DM84RlQZnppo45FapEyhdYzmc=;
	b=JpBHwf6wLMJdRAwr0Q0tnDc+ol/FxS75RWl8+47kO6WtH4OfZU6vVepZBoPwfSvC/RN8
	 Wq/lXAuWWxBABXtq8DLllhfEdYwnKnTFVP5MmUKFCNUW6Hldedea16AUrY5KNtpzdP4SB
	 VP+0pLMjXOqOLYreOV5O+v7wof/GfozKkkBnNy4AfkEVTQz/Ka6uF4GBQPBfRjrJi6b1v
	 4VqJPOVZIlsFd3DMCe6HQd7ej1MKHGd/TD8PVvAYEa8+cDsts6X86B3E9gw/vnLGxs7CU
	 Ofzci16DQha4vmtalGOolJWE3DjbW3Q0vJXMTU4IDYWHKKyNu6P56ouO/YkvR30xmnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=CLCzjipH;
	arc=none smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 913F9606A321
	for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 19:17:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 913F9606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=CLCzjipH
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-91f0274f88cso121473176d6.0
        for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 11:17:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1795893449; x=1796498249; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QUK5tpsjHfYjC2Y9d3DM84RlQZnppo45FapEyhdYzmc=;
        b=CLCzjipHCDNy2sQTPEgf//VHUlP9n3mADsYmvEZQpba1MB/kzL7ebfIEtw6IVHcPTc
         GnzJYvcY4xB+Komy+HbVGQfeK2gHndCkdJDUA1FsqEi7r+7CPqPZRdyGdnhgU0hWS7e4
         La36W5KeWubPhNS5UDx2fgIVI5kD/FPdNMzj5tTgVs5cG9BO/F5FdYmVWgJxDFA3SUC0
         i7pGY7QKIb/rKVr/Ou6vUi/ChNdqppiZsa21wkA+Fx83JQbUd9WmkutZtUW9vWV8tmsI
         8UXKUYdDYVT8/LvEmdffd9poq5VXtpAWDtrnh+VYg33Racjup29wWti70ZhPFcfBLT62
         onCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795893449; x=1796498249;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QUK5tpsjHfYjC2Y9d3DM84RlQZnppo45FapEyhdYzmc=;
        b=WtZ13dCz6rRAGOcQsXdlZBzkdJuBT/zD8FS/I3wE03Jxj+BT9xA+xQT9wO0nywchMp
         ms0BKEua9Vr/uzv04OZ9jeARtJwFaljHNqrQIeVNkyhbsj7eILV5Hu/LqL8NkXBnKvA2
         Kg/ynrDgIg7GjFhMqW+kq2cElm8PTgWCtYZ4VjaX0UPnDbTL0y8bNBW7+hboEmohQZOD
         KS2GCAUUVBSAXfYLGb+vrmAvnIh6utt8BR+PKkCnuQ/iK6LxoD0PmbI5UDEeAfcuR86p
         QUXpe0E+LwixzwNv/RfjcrDymj3MUzWG9Hl16njhzDk4zEOBRrvrntchFYriqb2SrT3Y
         wgKA==
X-Forwarded-Encrypted: i=1; AL+hErGRIIAB0Yda+pWl9ZZtrDtxNolg8xrSFzbwlUuDD+NrkX9utFFKdGWdlzu//68NnliBapmKvA0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+R8r7NP4m4LSdZlbDaMSNlICw0BvAnKnp/ospCttczU4oHVhN6
	5KOkf78IB7AABj6KMP2iAuFoVYlDzWxAfkuN2oG2SgPqL8DAEOpzdTIVG+QpXLLfgaI=
X-Gm-Gg: AZFdTZfrXBRHLZ4pQa7dEqceRu9pY3nanSJb8VinKxwD8xm+4QTymjH0sP5PcTelen/
	NpDf3AQewc7+GPmDc7NYzQ3M9KAQJgr1xPjcpiHUlygcNxGmaGy+1m3KdglQxTLnDOcnRud1VtR
	6LJusYLLEbeif1bOfG1nFdwK6iYyleoTIHUQlC5OaDkEc9yMfUDM6fINz46BZXi+21PBvEBkaX4
	exuOQpU+gCXz1fjyKDNNkJAZhAUj2RkoWLu3zbNXulMrFFEGiUsXT0+us+iYMz+UE0VH28ilueP
	N/QYTlNdqM/gYrxBx3I6HX7Yw4TC43Nr05juVj5LledJbJ/d8/Q2UbYpmAZ9FD9eCeE/YB+99IT
	lXa6FoVNdNTSdKGP9/vmZjhsQ++JK/z22veOshprDKhhpB3KE/A/oxB6cIqq5sPrkC1UBS8z0pC
	gwUwCPWxV0cH5ZTeCAbSp+pkzngeyAI1hC042ht55kkChCHwSDgte01T3GxkGtSkFeJgCAjFkWs
	0zvxIKjt2bPhKBZZ55hLwUX6fsD7KRhgM4vJikQ2vAexmccND0BoCCZ9VlDur2COOTVEhIhe0ju
	5slIae+MjosgnORiCv840TJjdxPqSS1GobpF7MYchcOLSQ03R3YkKYH5t3PstAED1ZRmTt2aAua
	TLQ==
X-Received: by 2002:a05:6214:5294:b0:91c:9086:ee13 with SMTP id 6a1803df08f44-92134bb76c5mr508660326d6.58.1795893449399;
        Sat, 28 Nov 2026 11:17:29 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:a4e3:fb15:aef5:60c7])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0a454sm246587726d6.35.2026.11.28.11.17.28
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 28 Nov 2026 11:17:29 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: David Howells <dhowells@redhat.com>,
	Marc Dionne <marc.dionne@auristor.com>
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	linux-afs@lists.infradead.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] rxrpc: Fix RxGK rekey on a DATA packet that fails verification
Date: Sat, 28 Nov 2026 14:17:28 -0500
Message-ID: <20261128191728.30154-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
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

From: Andrew Stellman <astellman@stellman-greene.com>

rxgk_verify_packet() passes the key number from the DATA header to
rxgk_get_key() before the packet is verified. If it's the next key
number, rxgk_get_key() advances the connection's key window, and the
window stays advanced if AUTH verification or ENCRYPT decryption then
fails.

For AUTH and ENCRYPT, verify a packet with the next key number using a
transport key that isn't installed yet, and advance the window only
after the packet verifies. PLAIN keeps the existing lookup.

Tested with KASAN in an arm64 QEMU guest on mainline at
commit 7cd8495c0f16 ("Merge tag 'io_uring-7.4-20261127' of
git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux").
After a forged AUTH DATA packet with the next key number, the call
failed with EPROTO and the next outgoing DATA packet used key 1 without
this patch and key 0 with it. Valid 3,000-byte AUTH and ENCRYPT calls
with a token bytelife of 11 completed with and without it.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex) and this changelog with
Claude Opus 5.5, and both were reviewed by me.

Fixes: 7a7513a3081c ("rxrpc: rxgk: Implement connection rekeying")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
A reproducer is available on request.

Separately, with two concurrent 3,000-byte calls on one connection and
a token bytelife of 11, both calls completed (each got its 36-byte
reply) in 424/1460 AUTH and 518/1460 ENCRYPT runs without this patch
and 390/1460 and 528/1460 with it, over five boots of each kernel.
Most failed runs aborted with RXGK_BADKEYNO. The counts varied widely
between boots and don't establish a regression or an improvement. In
temporary trace logging on both kernels, every RXGK_BADKEYNO reject
was a DATA packet with key 0 after the connection's key number had
reached 2.

 net/rxrpc/rxgk.c | 44 ++++++++++++++++++++++++++++++++++++++++----
 1 file changed, 40 insertions(+), 4 deletions(-)

diff --git a/net/rxrpc/rxgk.c b/net/rxrpc/rxgk.c
index 77a67ace1d2481..9be3ff54f7c75a 100644
--- a/net/rxrpc/rxgk.c
+++ b/net/rxrpc/rxgk.c
@@ -587,13 +587,39 @@ error:
 static int rxgk_verify_packet(struct rxrpc_call *call, struct sk_buff *skb)
 {
 	struct rxrpc_skb_priv *sp = rxrpc_skb(skb);
-	struct rxgk_context *gk;
+	struct rxrpc_connection *conn = call->conn;
+	struct rxgk_context *gk, *cur = NULL;
 	u16 key_number = sp->hdr.cksum;
+	unsigned int current_key;
+	bool commit = false;
+	int ret;
 
 	_enter("{%d{%x}},{#%u}",
 	       call->debug_id, key_serial(call->conn->key), sp->hdr.seq);
 
-	gk = rxgk_get_key(call->conn, &key_number);
+	/* Verify a next-key packet before advancing the key window. */
+	if (conn->security_level == RXRPC_SECURITY_AUTH ||
+	    conn->security_level == RXRPC_SECURITY_ENCRYPT) {
+		read_lock(&conn->security_use_lock);
+		current_key = conn->rxgk.key_number;
+		cur = conn->rxgk.keys[current_key &
+			(ARRAY_SIZE(conn->rxgk.keys) - 1)];
+		if (cur && current_key < UINT_MAX &&
+		    key_number == (u16)(current_key + 1))
+			refcount_inc(&cur->usage);
+		else
+			cur = NULL;
+		read_unlock(&conn->security_use_lock);
+	}
+
+	if (cur) {
+		gk = rxgk_generate_transport_key(conn, cur->key,
+						 current_key + 1, GFP_NOFS);
+		rxgk_put(cur);
+		commit = true;
+	} else {
+		gk = rxgk_get_key(call->conn, &key_number);
+	}
 	if (IS_ERR(gk)) {
 		switch (PTR_ERR(gk)) {
 		case -ESTALE:
@@ -610,13 +636,23 @@ static int rxgk_verify_packet(struct rxrpc_call *call, struct sk_buff *skb)
 		rxgk_put(gk);
 		return 0;
 	case RXRPC_SECURITY_AUTH:
-		return rxgk_verify_packet_integrity(call, gk, skb);
+		ret = rxgk_verify_packet_integrity(call, gk, skb);
+		break;
 	case RXRPC_SECURITY_ENCRYPT:
-		return rxgk_verify_packet_encrypted(call, gk, skb);
+		ret = rxgk_verify_packet_encrypted(call, gk, skb);
+		break;
 	default:
 		rxgk_put(gk);
 		return -ENOANO;
 	}
+
+	if (ret == 0 && commit) {
+		/* A later packet with this key can retry a failed advance. */
+		gk = rxgk_get_key(conn, &key_number);
+		if (!IS_ERR(gk))
+			rxgk_put(gk);
+	}
+	return ret;
 }
 
 /*
-- 
2.53.0

