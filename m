Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797940801;
	b=C04Mcl3YRnDNEYrxTm6HK6Jxp8e1AXAsRo5gTMNTGGkg7775THb0d9FbvebkBGuBeNoi
	 KwYiE2o3573rOkhMZ6T7xjFVWdPWdqpeHxdmCI1cq7xvceOqo1zBc5CkcKixC/ft5SqXz
	 dVxnxLlF76GEf6mHd6J8RCQbYEK3ps9IYigLllaHx2xVVYmp/VhpZeB+0Fjj7aaeJ4NbZ
	 vQUaiE1fIrwIFyS963qwoGffgw1NE35nnJjmyxU8wJX0E2QPCjYaOtmFSr3XB79lY46pj
	 FPy/LZiF94qR8GElcY+JGTckZDe5wShzENKBw+KazQGaCXFjJEyrwoSiyQrqCzd1wJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797940801;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=u5kt+yG7bR7u2N8JHEXX9X1/S/mNzmNb784axjlKQRU=;
	b=quWQ93INV/7pKoTS4yoIvMjrryv7H/lR49UJ5CeQL0G/OD3VWdI67RjUUBcnaQjCcbrP
	 8d4ahA0F5y2gH85xpwFhsrZJCjTxEFq6hKD9O98NFw0Bc7rNKoIAQIsm3+zuIDAiZaYpU
	 kiwPmh3QIpZ5uVQ/yZSPBAeHaNh/EXtTm4TfBnpWP1vEPTGekLKLgUv+YQKEU+Bf8Cm3s
	 iZTTlj/hPZ3Jtxfsv8GjNA/tky3R++VK7xdSK1V0BvQ7V2L3Yzds38sYHUPmBZZkAbcp9
	 2NMK0lT6shdwAZaaUS/8b3bqrYUfMAOUkiHCd9NeexrajG7cVujDtD893bms1zozbnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vWayzAu7;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E43F606A33E
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 12:00:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E43F606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vWayzAu7
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f720af013eso5063335ad.2
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 04:00:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797940801; x=1798545601; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u5kt+yG7bR7u2N8JHEXX9X1/S/mNzmNb784axjlKQRU=;
        b=vWayzAu7J8XS7s9dQNsIQVvcUmqu4+2mWwYoEqUr2DQH5U1WBm5/FVc9QiAuhOzq+3
         A9uwzHRdOuA0eYkGxZ5g4qRS5A8PoZDm8wwZ2kBJsewbE5kCDZ071D1QXRbNWog2nNHC
         14OMTBQA3ybGamwBF+MpOO5mNYvTEfs6H77EfeorrGr2VB/UJtGZn/PZhwzyO86LGU/g
         jA1o5LKCiXUPHyXnAtxK4Gb4j1NFFE1ZVRClUjKQ2bP1FO3LYMUUNOApGr2w6tXVDtjk
         7NVXxKOELCDln1AgFDXtyCQnWyl6Xt3EaUi1jLcUav0QTy1sIIQ6eJASSezeKyvVmN4K
         M39w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797940801; x=1798545601;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=u5kt+yG7bR7u2N8JHEXX9X1/S/mNzmNb784axjlKQRU=;
        b=AVvBbD0iueqxb7+24oLC1NTht6m2xseTgRin/uXNfHL4U0rE3OZ7O+uK3LPPzK1GFo
         USYWbftW8jKhunzdVmtfNgZozZwVF903E/s3w3t8rrC6rrtsHA4TXtrCAiveDpzLImtV
         PYLrMD9LpQvTwCuXAuNxU4yOaWysAMsafQrGSOLqGzUnlJYob67Yi4WVLspkQSL4+QX7
         BrOVQalbZ00/Ci1nNHnj+hLj7mIZ81Ysg7dZ6aOwAXuv7dnVGgcZAQivfsb9XDprmi5p
         kePP23KwndSB9l3quekAmjO6jNcgBo3itkPgay2anpq51RAhsMzvOA/KPsK7m0XNJym1
         Lghw==
X-Gm-Message-State: AB4q+uF/C5UJRUD7R2Y+miMwSNrmE5VD2Zevn1cW8tC04S4qhVWy/INB
	9PkHrEXvRh907y0UqdPbmCQu89HNWQbrY3aSdpfuKjAlNbA0jCpyqFt7nJd4ww==
X-Gm-Gg: AZFdTZcDNhz7nOpAauOeJx0LLTrZX35aTL88LHCQqtb0OsaJZ6SyRAk7Cyj1fZS7MYS
	pD8xTXvx0X3S1nu80SmFkFiC2ypIX0D0BDGz1YztqBkinOxsf6zNhfZYImGWF8zC6nKj0B/LUcV
	mV7ETqAujpzkHHXKxsDVq9P9YwrrmwzzXFTSrhb9pQo2m9HKV7xJLptzsc2Tbiv0ErhsvcuSd/t
	NSYo5kHCQK4BWIN1BhGBvDmS/9zQ7gYQRgC0+6N0wp3puRN7U9L6FbMPqY4zE/d3KaiPpdqC+MH
	thP6GQgG6YVXv75gbwrvDSem1zcsEOnbMNT+yEUycWpkqZOvYjYUVO78zY/rulPihzrb2aPPXFN
	UwXAT8VC/syptOnUjhj5e2kUEOYadDBV2aJGF7lCuXZg1T/xtFVw6uL35dXGgQgT+MqCdjFJd7o
	gfXuvD7OHEhcwVQ1Jy26szL+ZEoZGBtxwvucVQWW3hdf30TY9sfm7dW3rpscDrRjLkzznu2T6Rv
	1dA1SFXZ0TyeDlm0XA8H51TCN6I9Hku2N/yDLRdZjckCA2jV0r3bCkJQ2fyNdSyPrzLjItcs9Cn
	guLR3p0Q0pDiVdxdVE8DkzwmSxDdjYw+HazYDQ5g1+5eR55AxffKdfne99Myqsv1NJfMTxYYtFa
	XtL1mp+eAkW5MJq8a7kJvk182x5eZJbGN1txGVwKBk0Hs1umPyK6lbi+8EDFYJ8Qe5Duse/9ZZN
	w=
X-Received: by 2002:a17:903:3783:b0:2f7:77fc:1794 with SMTP id d9443c01a7336-2f777fc1796mr12047665ad.58.1797940800604;
        Tue, 22 Dec 2026 04:00:00 -0800 (PST)
Received: from localhost.itotolink.net ([1.53.115.97])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58d8ad16esm67334215ad.60.2026.12.22.03.59.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:00:00 -0800 (PST)
From: Lee Seong Hyeon <ihopenre@gmail.com>
To: netdev@vger.kernel.org,
	linux-afs@lists.infradead.org
Cc: dhowells@redhat.com,
	marc.dionne@auristor.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	linux-kernel@vger.kernel.org,
	Lee Seong Hyeon <ihopenre@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net v2 2/4] rxrpc: Fix call not being disconnected after being aborted in recvmsg
Date: Tue, 22 Dec 2026 18:58:05 +0700
Message-ID: <20261222115807.289718-3-ihopenre@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222115807.289718-1-ihopenre@gmail.com>
References: <20261222115807.289718-1-ihopenre@gmail.com>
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

If a received DATA packet fails verification, the security class aborts
the call with rxrpc_abort_eproto() from rxrpc_verify_data(), which runs in
the context of recvmsg() or rxrpc_kernel_recv_data() rather than in the
I/O thread. This completes the call and sends an ABORT, but nothing
tells the I/O thread, which is the only place calls are now disconnected.

The completed call therefore stays attached to its connection channel
until something else makes the I/O thread process it, which may never
happen: rxrpc_call_timer_expired() and rxrpc_propose_abort(), which is
used when the socket is closed, both ignore calls that are already
complete. In the meantime the channel cannot be reused and, if the last
socket using the local endpoint is closed, the connection is still in use
when the endpoint is destroyed:

  rxrpc: AF_RXRPC: Leaked client conn ffff888003b86800 {5}
  kernel BUG at net/rxrpc/conn_client.c:64!
  RIP: rxrpc_purge_client_connections
  Call Trace:
   rxrpc_destroy_local
   rxrpc_io_thread

Any peer that a client using rxkad or RxGK talks to can cause this by
replying with a DATA packet that does not verify.

Completing the call there is also not serialised against the I/O thread,
which changes the call state without a lock.

Fix both by having rxrpc_abort_eproto(), which is only used by the
->verify_packet() implementations, hand the abort to the I/O thread with
rxrpc_propose_abort(). The I/O thread then completes the call, sends the
ABORT and disconnects the call. recvmsg() still returns -EPROTO, but the
call may complete slightly later. The abort trace line no longer carries
the sequence number of the bad packet.

The bug was found and this fix was written and tested with the help of an
AI coding assistant (Claude).

Fixes: 03fc55adf876 ("rxrpc: Only disconnect calls in the I/O thread")
Cc: stable@vger.kernel.org
Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>
---
 net/rxrpc/ar-internal.h | 27 +++++++++++++--------------
 1 file changed, 13 insertions(+), 14 deletions(-)

diff --git a/net/rxrpc/ar-internal.h b/net/rxrpc/ar-internal.h
index 865f05fe37ab..3447f9ab3bd6 100644
--- a/net/rxrpc/ar-internal.h
+++ b/net/rxrpc/ar-internal.h
@@ -1444,20 +1444,6 @@ extern const struct seq_operations rxrpc_local_seq_ops;
 void rxrpc_notify_socket(struct rxrpc_call *);
 int rxrpc_recvmsg(struct socket *, struct msghdr *, size_t, int);
 
-/*
- * Abort a call due to a protocol error.
- */
-static inline int rxrpc_abort_eproto(struct rxrpc_call *call,
-				     struct sk_buff *skb,
-				     s32 abort_code,
-				     enum rxrpc_abort_reason why)
-{
-	struct rxrpc_skb_priv *sp = rxrpc_skb(skb);
-
-	rxrpc_abort_call(call, sp->hdr.seq, abort_code, -EPROTO, why);
-	return -EPROTO;
-}
-
 /*
  * rtt.c
  */
@@ -1500,6 +1486,19 @@ bool rxrpc_propose_abort(struct rxrpc_call *call, s32 abort_code, int error,
 			 enum rxrpc_abort_reason why);
 int rxrpc_do_sendmsg(struct rxrpc_sock *, struct msghdr *, size_t);
 
+/*
+ * Abort a call due to a protocol error found outside of the I/O thread.  The
+ * I/O thread makes the abort and disconnects the call.
+ */
+static inline int rxrpc_abort_eproto(struct rxrpc_call *call,
+				     struct sk_buff *skb,
+				     s32 abort_code,
+				     enum rxrpc_abort_reason why)
+{
+	rxrpc_propose_abort(call, abort_code, -EPROTO, why);
+	return -EPROTO;
+}
+
 /*
  * server_key.c
  */
-- 
2.53.0

