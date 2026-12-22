Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797940798;
	b=B74c+1RXmjCWNJgmLizCBQvGI1xLglJu7ZVt3CqiWt//9vLki8rsTEzqtHeSA9q8WzI6
	 mxz4w+mEnLgpABGNz1CuuUZEGkPqSyEAd//Ty7U8bLCEXOm7KEwV1lxW3yGSaeMHTstaT
	 lJlSZOVJWldwBRkVZWwsLXZJmcXKNfoB7RBDLgNsjxiXg9KOkEPxFPnW4Xij9kNiIfGfh
	 I6UQqws2K7nFFmq7F8Xw/jhjUeXkko2AyuXrZJQkMeF2NKnykiny9LuC1UDb4M7cYP+dw
	 c5h8shtS1kwkwT2ogk7qJZeWHV2vrX3VFRiZlywCwF7NJjgP6jawcUnbYjloGHSGLNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797940798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=usDkaK6MyFR26yjAF7weXqif2SgAz0lfV55TLL2HOkQ=;
	b=0Zg1DJNJjSbH/OdcZVsuBhcjVT9oU3GCRERNHLHEbljCNVJj1JkjiTHbeXJwrpcIQtDQ
	 6oq0xo6skK6N3Pt3hYXYJYMalr7eMC0bF31+e7LQBPplIPt+dNon6Zkr1C2PwuoteXXTV
	 K7RC5FSa88kU9pRbFhKHcSRf+TQSMEzJV/SrB555/6Pge7G8WGfzeCjpTeuFj08vyKQpR
	 0p/H0YUc15fE5x2mvU87RTxQeNX6h/BzaWN0Jbj/q+isPQL7yYmWXS3/N4xRRHLxTGX21
	 2wamiKQyrmQspjBwwHuhthiNlw4FurPpYnBTJNM0xMp5p/SLO+RAxuaxQjNWFqsJVew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qvcVds6J;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11930606A337
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 11:59:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11930606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qvcVds6J
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8f22cb83019so389038b3a.0
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 03:59:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797940796; x=1798545596; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=usDkaK6MyFR26yjAF7weXqif2SgAz0lfV55TLL2HOkQ=;
        b=qvcVds6JKB0DjotIZGUWRI3uffgpUyii8Owje9EmAeAUCAhlvValbXocfrxvlfn247
         yrjgaO/ZoZ+n6VWdjDgulmn8a/aBhfOFIg6nJILZ3/m8o4cVH6bmRlqU3uv+OMSt/w+y
         E+2NJ5jU9x9AZhC+qyIEX3U3jBRkWESIsgmFpPPzbJ/3Dyl6yt5kZGCgIdfsN8Z3fndM
         4eFXd9POoW0hYp86zmaR0PtlvsXJTrNpxnr8lDi/pO0u6w9sjN4aytIqkzUnjRlFnI5Q
         4PTEGy6BglSsKqdKB505mWyVuCLY0PYdMb1g2Iax8IRyiFnkwnlR5qgvCMDc0H4rPg5F
         Vy5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797940796; x=1798545596;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=usDkaK6MyFR26yjAF7weXqif2SgAz0lfV55TLL2HOkQ=;
        b=S9rPOROkbE7I8N/HvDkzrgyCxm48usWtjljsw0DxQlKmJQeHA1zYqzDDpWh9Tac3Hm
         whGdwttF5reUNILShpVv0fhGS10MVDYRrDaMPFDxkBMg9LpUgsprYQ8VpSytACayp+4S
         Msa16zVMMqF68XAeejbU+5KcjkR05sRKfEMbd75ixwDr57mBQa21UGstJ5/9oIvaT1M+
         kC0LVqAUhqSDp+Dqd3ceBy0Xtu0JQAsR8m4dFtu3/QZ3X9NUKfYKgoK6/pz1ohExPuNp
         CZC+Chq1M1ddhGZrNC9ynqmX1/ZPO1HUbG41u6L/7CLII3Oi8lacwdhicfWFkjSU0I+o
         ifJg==
X-Gm-Message-State: AB4q+uHlT2fVBWl1zvyCES2vkHFGaoKOpArPuy30K5hUCy5jcCjZ4DuY
	0uail0MWVjDy1FERK5Yxy65CXnDLdgv4r8aficGY2PjV7sLxT90isEyddVrx3A==
X-Gm-Gg: AZFdTZf0lQYCuwrpZSDJT+PVM5cDtPH+bgnb6XhGHSzdejDkzYfZYns3W0Ir1PcWm0I
	U/0Jbio02N1pv1JMlTjKG7+bHDLzLWqQoZr/D9gLfwOSfFhVEeLq4EBWtDw73Zo/SIGNhI6+lOV
	MJjvkqSARXR7V0JCPweULE9G3jdCmLROBY0AtwMpHxbZINFx0QvmFJobAe41ztIyi/tFTGfGa3y
	XNQHuKG/Ly5JP3nhI/kJ2Ogrj5BnD5siwmnQarwb80UyQLH1pE+f8MEJylEm1MYO7zM8GeWoLOS
	4xbXLFFSQQX7Lf/NthSYZfVm/Kaz1ywDDAsw8Nl1XPZUFZDRChUEYZWOzWj71vPq3SLwuLH4bk6
	tm2QO0Z56ozbyG4s45FuB3ECZs5kQKjAHmbSVd3HBUVooL+XK0kX4VwZuWTNTL2o+JWQOESPwp3
	BDsHrViMEyq+ZhJeyEfg0MZBDMuTEzzw2keumSByFisXel961kupFQY1zAJq5Vt3acJMfWnG1vH
	YQ1+lRABZ4oSv5G+aIhSC1pgQxFiSsqLbbtrQyYqzQ8svTJuyxhsK8I3plsTOxuDlU7sNgFuSyO
	Q7WkkEkzhGhiPGIl3jRPK91ivPDhCI1tDkhF+BF3Imqai3xbbaVnUnuMzhGvzTv3gGpOYDmSJ6v
	dygqdCYJd92KNLvoSugrwRAeRVrB89kw44+hB6y+wVlf5gUJTkiO+WeLCJVmyFBJomTLYabSXWZ
	Hx
X-Received: by 2002:a17:902:e74f:b0:2f7:34a0:8e86 with SMTP id d9443c01a7336-2f772267ee7mr15650195ad.66.1797940796247;
        Tue, 22 Dec 2026 03:59:56 -0800 (PST)
Received: from localhost.itotolink.net ([1.53.115.97])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58d8ad16esm67334215ad.60.2026.12.22.03.59.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 03:59:55 -0800 (PST)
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
Subject: [PATCH net v2 1/4] rxrpc: Fix use-after-free of the socket in rxrpc_post_challenge()
Date: Tue, 22 Dec 2026 18:58:04 +0700
Message-ID: <20261222115807.289718-2-ihopenre@gmail.com>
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

When a CHALLENGE packet arrives for a client connection whose security
class provides ->challenge_to_recvmsg() (currently only RxGK),
rxrpc_post_challenge() walks the connection's channels and dereferences
call->socket to test RXRPC_SOCK_MANAGE_RESPONSE.

call->socket is never cleared, though, and a call can remain on its
channel after rxrpc_release_call() until the I/O thread gets round to
disconnecting it, by which time the socket may have been closed and
freed.  The peer can then make the I/O thread read the freed rxrpc_sock
by sending a CHALLENGE:

  BUG: KASAN: slab-use-after-free in rxrpc_input_conn_packet+0x3c3/0x910
  Read of size 8 at addr ffff888003813340 by task krxrpcio/0/95
  Call Trace:
   rxrpc_input_conn_packet
   rxrpc_input_packet_on_conn
   rxrpc_input_packet
   rxrpc_io_thread
  Allocated by task 92:
   sk_alloc
   rxrpc_create
  Freed by task 0:
   __sk_destruct
   rcu_core

If the flag is seen to be set in the freed memory, the packet is passed
to rxrpc_notify_socket_oob(), which takes the dead socket's recvmsg_lock.

Fix this by skipping calls that have RXRPC_CALL_RELEASED set, as
rxrpc_notify_socket() does.  The flag is set before the socket can be
released and the socket is freed by RCU, so a call seen without the flag
under the RCU read lock still has a valid socket.

The CHALLENGE is still answered in that case, by the kernel and without
application data, as it is for a socket that does not manage responses.
Dropping it could stall later calls on the connection because a Linux
server sends its CHALLENGE only once.

The bug was found and this fix was written and tested with the help of an
AI coding assistant (Claude).

Fixes: 5800b1cf3fd8 ("rxrpc: Allow CHALLENGEs to the passed to the app for a RESPONSE")
Cc: stable@vger.kernel.org
Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>
---
 net/rxrpc/conn_event.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/net/rxrpc/conn_event.c b/net/rxrpc/conn_event.c
index 611c790bc6d0..474db9952b11 100644
--- a/net/rxrpc/conn_event.c
+++ b/net/rxrpc/conn_event.c
@@ -451,6 +451,15 @@ static bool rxrpc_post_challenge(struct rxrpc_connection *conn,
 	for (int i = 0; i < ARRAY_SIZE(conn->channels); i++) {
 		if (conn->channels[i].call) {
 			call = conn->channels[i].call;
+			/* A released call may still be on its channel, but
+			 * its socket may have been freed.  Let the kernel
+			 * respond so that the connection isn't left unsecured.
+			 */
+			if (test_bit(RXRPC_CALL_RELEASED, &call->flags)) {
+				respond = true;
+				call = NULL;
+				continue;
+			}
 			rx = rcu_dereference(call->socket);
 			if (!rx) {
 				call = NULL;
-- 
2.53.0

