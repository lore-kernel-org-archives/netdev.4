Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798510261;
	b=jEK5aFDN5q9FunWTyHxT6suzjHiq6LoJir3RcSq+LAVSaz8U3+s+KOkobonOqTb3WvqM
	 MVVE/H/zhw1TcYl6fHWJWEeLE3+MevZ0MTAe05bn0eLapCdXcAnZzvCrIChdNlLrSBKul
	 1tojbQD0Uhff55k22bSY/rDpF4tzm7IyP7FKgm90sUDymdRQv2fkBcY/cNT/gi/8F2ozi
	 uavDnJbKMZRq0Ba3n+oPICT6R950qzSpZxCDXqb4b7YPZxBV8i5Yks2fVfOGzY8Sfxd98
	 TdK/5CmMUjexrI+KXvI2wSQAnfeUCJLqjI12Ug7DTHrilTS0qpMGDR/ez93XsWSNSDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798510261;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hfGAWk1LeE85JlgLfZeQI3pNrRWFZi9lyZbm0rHVxY4=;
	b=B5eywrdTcOLvsjaukDV5KjstActB0Qs50EUQBc1DtS8rauoU2C8msOFqHbsPiU26ZniA
	 qENTN1CH9ByoA8dERYp5wC9klStir0Cq7S37zZnFW4XEn7U/1d7p4ZEsYba5K5NfNl9Jn
	 aTcI9tSP5jEzH3LS1Nx60nEe7hGsnLgJkdTJHzMphqD/AuQGqzd8KaT9cdm8Vp6cZkHLk
	 OK+FnThSNLpuK2eJfompmD1ULKq7VXReoNEUXQYinClP068AJbm/WLVwLEg+dDifwheDC
	 ynvGbK3yVEYZTFBAGm6VrHL8INPJHd9QFGBpgCWFoivmoL9MK83a6L/0ncZjqez3oJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UpnBf081;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76E3C606A684
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 02:11:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76E3C606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UpnBf081
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so3450011a91.1
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 18:11:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798510261; x=1799115061; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hfGAWk1LeE85JlgLfZeQI3pNrRWFZi9lyZbm0rHVxY4=;
        b=UpnBf081OCxFZcP6zoNBuZloxm2PvkknOQeEMdRtBN1T8TjYOmjdKoaHwej9gK7mQC
         Y9+AzSluJEPrrGGkWNCRg0Hs2OYW4FjMgg/A6JHeyvChyaFDVXw7o+M/FHRd69tkSmng
         eAE0AgVANRcj5fKL7bDZEZEa6bj6vtodrHkughhY5AeFjug1eXQdpTYSBYkQaf96GNN2
         v9ne/LggDiotAJIUrzZg1Z4n+6HtGc2jn1UeuFHi5za4K+eqYTYwrVvbYypFxXPzlmRS
         7kdcoHRJ9fBOckx9BOxDUU8Alx9adhWBCY7qlU0ZJPkQBnPs4aCRX8HEG29xWZN3eQ8Y
         7cRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798510261; x=1799115061;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hfGAWk1LeE85JlgLfZeQI3pNrRWFZi9lyZbm0rHVxY4=;
        b=hJWtIB6SXNaP4wWVtj5rXv598vjLuedXDfpDoAtInWoZ0r7IC3xutpflN+su0fO2el
         Yn1cYWKRd2jXzQWp0x2rsiWMzKx3cIqaHFbezgAdhuSSLn2VsFCEQggMzbucmI38XGG9
         BbsuyR3xkUuJh2Iq/4mzXN7hYuaC7PYN9QAsAgHqKtZabOSuWTJ96rgBh3T70Xlrg2pZ
         tHcoeILv4rRS83O3LKYdD29n6eBMxlI8h85BiyL6Cui9JBZTHrQm7vlKXtlvi4OoaSGZ
         A5BVJ4708VLTuhaRlqPwmiuE1C1icYQXNGvIGamxyuwEz8Jnn2/IQlzmsWHpXnzonoIY
         p0HQ==
X-Forwarded-Encrypted: i=1; AL+hErHRfuyLqz2mgkXK52cRbu7XgPBRVadLP2Uwj/frCE0uUV5v7feA3ncT5/SH43m+ssAzgzcR1q8=@vger.kernel.org
X-Gm-Message-State: AB4q+uH8NBUrsKfzNmqNxSq49BVwo8BHCNhnxRZJgYntdrQWKcDkamyK
	CAp2CBcmQUuIx3MxeucpeGJj70h7F3jSlkpAmUJo11Cxdq/M/sYPeuOa
X-Gm-Gg: AZFdTZfdDJJXbV/EDJsKZlqQgqlbe4K/+yZwj771tvQGPnaEnvIRHSNOHgAFDPGx42q
	HTSWzx0Lc4zd8OiaPG5ElPnfNG6egccQOcMRlgKFcWhZGHagSrjozM+QAs/oJVqq7PgIyqJF689
	NB6Q1wroSUMYcMiPcdww8ltjwamZP15Av5CXReyvxs+5Jki41rFaYNagVCEd+37/vU1Bwrtw78+
	piMynFFzSLACN6zYkqtE0FhHMucQUrd7K1yytiJ8BVTFFMRUsIvtIOA6bRiROdX3BVlTSwpKhCx
	yeB3jFlc77jTDCCSDYhChj/6i2OfZHAKblKl7I6jEqtyXT5VOBTEoLiuKjIZ9vd7wba7IbY1omW
	52+u8KyXUcoTZjZTJmh3dCLJ1W1nG3Oy/egUnFF03usCPHx1eJBKiD4UiV7jPkYM8xbxrnQQ6ps
	uw4oNlWU0PDVAv1N0UttL8qoX4SgfFI+eFoAVrtya1jZcJm71sULgOAMRWpn75kZxP4tpxG/uVy
	iOqfNq7T76KFxFhYvaRgSj3eZT1rj94LLnldmksLEshLAsyUwpW6eZnsqlcsi86BT5i/VIqlmdp
	XB4uQLZWjm29Hu6LaZWamQ5VmrWczZBuxmzX0KlGhTXCb4h5xLpY/s31qeI18sMLEq8wYPTrWZt
	J/TFR4Mk6qUM=
X-Received: by 2002:a17:90b:4b0e:b0:3bb:8f99:f9e3 with SMTP id 98e67ed59e1d1-3bbbb5c1242mr19969648a91.41.1798510260786;
        Mon, 28 Dec 2026 18:11:00 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c27e43c6sm49535058a91.12.2026.12.28.18.10.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 18:11:00 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: David Howells <dhowells@redhat.com>,
	Marc Dionne <marc.dionne@auristor.com>
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-afs@lists.infradead.org,
	Minjun Choi <sbfmt06@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net] rxrpc: Fix rxkad using the first token of a key
Date: Tue, 29 Dec 2026 11:10:54 +0900
Message-ID: <20261229021054.1063-1-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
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

A key can hold tokens for several security classes. The security class of
a client connection comes from the first token that the kernel supports,
but rxkad.c always takes the first token of the key and reads it as an
rxkad one.

With CONFIG_RXKAD=y and CONFIG_RXGK=n, that is wrong if an rxgk token comes
before the rxkad one. The rxgk token is then read as struct rxkad_key,
which gives the wrong session key, kvno and ticket. The server rejects the
connection, and building the response reads out of bounds:

  BUG: KASAN: slab-out-of-bounds in skb_store_bits+0x3ec/0x850
  Read of size 4012 at addr ff11000006a3f19c by task kworker/u11:0/48
  Workqueue: krxrpcd rxrpc_process_connection
  Call Trace:
   skb_store_bits+0x3ec/0x850
   rxkad_respond_to_challenge+0x26d/0x420
   rxrpc_process_connection+0x2a4/0x970
   process_one_work+0x8cf/0x1870

An unprivileged user can reach this without a namespace.

Look for the rxkad token instead.

The bug was found, and this fix and changelog were written, with the help
of an AI assistant (Claude). It was tested in QEMU on x86-64, on mainline
and 6.18.71.

Fixes: 0ca100ff4df6 ("rxrpc: Add YFS RxGK (GSSAPI) security class")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
The reproducer is not posted here, I send it to the maintainers separately.

 net/rxrpc/rxkad.c | 23 ++++++++++++++++++-----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/net/rxrpc/rxkad.c b/net/rxrpc/rxkad.c
index ca9f0e82cb9..79e0aabc2ab 100644
--- a/net/rxrpc/rxkad.c
+++ b/net/rxrpc/rxkad.c
@@ -47,6 +47,19 @@ struct rxkad_level2_hdr {
 static void rxkad_prime_packet_security(struct rxrpc_connection *conn,
 					const struct fcrypt_key *cipher);
 
+/*
+ * Find the rxkad token in a key.  A key can hold tokens of several types, so
+ * the rxkad one isn't necessarily the first.
+ */
+static const struct rxrpc_key_token *rxkad_find_token(const struct key *key)
+{
+	const struct rxrpc_key_token *token = key->payload.data[0];
+
+	while (token->security_index != RXRPC_SECURITY_RXKAD)
+		token = token->next;
+	return token;
+}
+
 /*
  * Parse the information from a server key
  *
@@ -182,14 +195,14 @@ static struct rxrpc_txbuf *rxkad_alloc_txbuf(struct rxrpc_call *call, size_t rem
 static void rxkad_prime_packet_security(struct rxrpc_connection *conn,
 					const struct fcrypt_key *cipher)
 {
-	struct rxrpc_key_token *token;
+	const struct rxrpc_key_token *token;
 	__be32 tmpbuf[4];
 
 	_enter("");
 
 	if (!conn->key)
 		return;
-	token = conn->key->payload.data[0];
+	token = rxkad_find_token(conn->key);
 
 	tmpbuf[0] = htonl(conn->proto.epoch);
 	tmpbuf[1] = htonl(conn->proto.cid);
@@ -266,7 +279,7 @@ static void rxkad_secure_packet_encrypt(const struct rxrpc_call *call,
 	/* Now txb->pkt_len % FCRYPT_BSIZE == 0. */
 
 	/* encrypt from the session key */
-	token = call->conn->key->payload.data[0];
+	token = rxkad_find_token(call->conn->key);
 	fcrypt_pcbc_encrypt(call->conn->rxkad.cipher, token->kad->session_key,
 			    rxkhdr, rxkhdr, txb->pkt_len / FCRYPT_BSIZE);
 	_leave("");
@@ -412,7 +425,7 @@ static int rxkad_verify_packet_2(struct rxrpc_call *call, struct sk_buff *skb,
 	len = round_down(len, 8);
 
 	/* decrypt from the session key */
-	token = call->conn->key->payload.data[0];
+	token = rxkad_find_token(call->conn->key);
 	fcrypt_pcbc_decrypt(call->conn->rxkad.cipher, token->kad->session_key,
 			    data, data, len / FCRYPT_BSIZE);
 
@@ -710,7 +723,7 @@ static int rxkad_respond_to_challenge(struct rxrpc_connection *conn,
 		return rxrpc_abort_conn(conn, challenge, RXKADEXPIRED, ret,
 					rxkad_abort_chall_key_expired);
 
-	token = conn->key->payload.data[0];
+	token = rxkad_find_token(conn->key);
 
 	/* build the response packet */
 	len = sizeof(struct rxrpc_wire_header) +
-- 
2.43.0

