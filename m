Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797097347;
	b=q2Geu7oYxv4wf2L5E8Et6XSIyYbu66OScRaSAcQARJjJeZMhjyJtD/CbcIi2SYyJFVvn
	 T4WOm5gKpMRD34s0ngrLGyj+3yHQ4Wx5ZGuwkP8x5DUge9X/02cd6heYOBa1zJrRAhqY/
	 pdAXOpBYO/CuDOZrF2T9/WF95oO0ERHBeMxIflo3NxI8d58erDfA2JKwPPPJxB+vynqF4
	 eOh6i6eq+A1hZEW/QqdLatXFfOwdM1oitM4Oxxpw+1ZydaPz7Z9ihuEaypPbeZEbGzxdp
	 /ilIkhWrdXE4GdibvWUMIj54SpgjGSVnR6588Zad+prZFk1gzzx7rYjUbKW7FMsCMRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797097347;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GKleHOzc4752wYG1ceAPeNAPh607O4XRaDlJsys34QM=;
	b=0Zdn1lNvhYRpnmQCZ93TKy3z/C2qva8npq0Ru4iRtA3KPWtL+1EKOOWJHIk0QW4c2ULS
	 EPvT9gyEj2aTn+TOgspEfr6K/OoXj6KfoGDepgmaLyT8dvEJ3uMhSldRsJuLFxbv7pG/9
	 8qSON5he8VoRJklnrxIWUOzYtLYiqlq2+LIPWXKsJ/xnDwaS87jdLvS4xl7o6jmDGvhNA
	 ORJP15yds3wE7ksSVaIaonOyYs4xvrll1Wi9tYd3/6nDxsKn3MtX9ttvMhppRVZeP6PDx
	 eKneHQ8l4qbXxT+5zpq8BSeBOAl8diV3qSv70yQQbXnf7WaTQ5fZrXg50zkFfFaoZXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mNoBr2WS;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 245CA606A31A
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 17:42:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 245CA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mNoBr2WS
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f020d0169eso9694545ad.0
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 09:42:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797097346; x=1797702146; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GKleHOzc4752wYG1ceAPeNAPh607O4XRaDlJsys34QM=;
        b=mNoBr2WSvTPhLeZvinbGvdvd4/ynpCY8StX189zxDX3V0Sx/dErBFxNaCmZ7S58sg7
         etvgTJjgC8bjiX4b7MxuBFv6b7sG90v1fbHX+vLQ1iAzTwcAbEg1UYjxM8GLv8uS4E+w
         s3BDMwJQHaaEDMECVdhlx93/vV7rVX3bTgd2LC+At9u3JBHKtnhSTnypc4V01r8e8omV
         wtmvk2ho1KUNwNj3ytAfpPjPmWQ2lDZFevphwAYZXF8h4/O/ybAj8kqXRk9l3dRXz62P
         GMXVcXzK8ad7xTRytDzdFeuIy3t++dJ6W/L6HbGQZAVqzFqjl6PPNjKDUEIwfL9QhPYx
         PXxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797097346; x=1797702146;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GKleHOzc4752wYG1ceAPeNAPh607O4XRaDlJsys34QM=;
        b=Ve+agvJIkxI+oXRYhm5mq90LrWdIJvW/4H9FT0aR2ex1zWmK9NI4HsCBki5R73W8Yy
         oL0ORvP45kL1IQsOffnofA1OacNHyqTDikokM8VdhfLByNlv9HVi69hDg0qbpxZkHN+R
         3wIXW6icTQFKRYLb6YakyoljATQSJ486RjUrvREeoV9rHaLf0rMA7GOYxZa3cZB7cgZR
         ueNI26zQcy+BLBOwihRVfrOrt1OcTJPkOXHRNdjO1+DS4TYSVEvHSMv4e/HqxgMaCSii
         sltP1h0eqnlijGj7lE0uoTJDBKEdyV6Cm1HMxoJgo/usN5BkOr2Hw9vJktf8xCVTSfHi
         qxdw==
X-Forwarded-Encrypted: i=1; AL+hErFJZhv5M5dzKeYstGNmiZHp9reShcsDP8ZldwQLLW1598WcjeAM9DOfi37J0WLIi8UltHRYpjY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFYP5ViIDMSa+0flozrooB5hl/jJfLuz5Rz6OCrXymwzrrOApXd
	sq2OjqWhK+TxUmi2zh9ltNdvflvmuv80bEw/ntsmvxf8i0TEqxPKd5Av
X-Gm-Gg: AZFdTZd+DazkUocmJx/2x355230hsEkgegmGbAOZRrTdJo6POkDAN1gZe3k+UwSaOwV
	78QZpHF1dxJvs3li/0H2907O2VkAbs34A7you3TlvGrg+YKgQHHcw7HEzcOp+Z+7KIt7tuAq8z1
	xNQkNy0ZpYTwhCGZHB5P3UFj969DvMyNOuRk8HcchcdBthde0yvFpEbyyQTkvB5OT87g2pMakSX
	ytqcI3qFeOhVoFGpY6A4QKN4Jvc4jG4Yv7QEOGhTr9zcAeX3J9vYYYOY/RTRx9b1Pfwf7jC+X9J
	99+DFFTVchwqDfmWk8CRJgHd0bG2mmZw3UnI3EKIuTGL7jRJUljV8SLqz6W5+IMIICJGRfwzeww
	MkitCwDVdjeDzzDwV/Sh6USxhKSiFxUgFfUzke/2cnMdKL7d2Xx/wL6DVpVaJxvdRL5RbGIcWRj
	VqChdoxZg1s8AWTkT2k6oTM5PhbIJRz8Vj2XQ6XUJNyc8kIpnCBNvy+6fcL7foqxf0X9psIOpkg
	ReNI2t8u8nbVqPMfx9gwYZM8X9IN/HLjBfuS+fSwZCcWTLjD0WTUL36WU+2eGtPqzUUITG43FOx
	uVDHoWdiXbcNFd1D3mdVcPvUohFfyRRjClPoS6se32u49uz9ze8ks8lhFI/Cv2FGIu4A0bVabXy
	bE5dzL9CtEAl27GzEMXvuGlhbPQTU9E8T9/McJT3nbUCfIgNMlZwlo9bLYsIaCEfXY2FT6oLk2a
	984L7XRY4=
X-Received: by 2002:a17:902:d2ca:b0:2e9:787c:8e68 with SMTP id d9443c01a7336-2f4a8e47b75mr11734155ad.0.1797097346335;
        Sat, 12 Dec 2026 09:42:26 -0800 (PST)
Received: from localhost.localdomain ([42.119.84.11])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b7044fsm6224725ad.43.2026.12.12.09.42.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 09:42:26 -0800 (PST)
From: Lee Seong Hyeon <ihopenre@gmail.com>
To: dhowells@redhat.com,
	marc.dionne@auristor.com
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	willemb@google.com,
	netdev@vger.kernel.org,
	linux-afs@lists.infradead.org
Subject: [PATCH net RESEND 1/4] rxrpc: Fix use-after-free of the socket in rxrpc_post_challenge()
Date: Sun, 13 Dec 2026 00:41:27 +0700
Message-ID: <20261212174130.138-2-ihopenre@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.3
In-Reply-To: <20261212174130.138-1-ihopenre@gmail.com>
References: <20261212174130.138-1-ihopenre@gmail.com>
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

The bug was found and this fix was written and tested with the help of an
AI coding assistant (Claude).

Fixes: 5800b1cf3fd8 ("rxrpc: Allow CHALLENGEs to the passed to the app for a RESPONSE")
Cc: stable@vger.kernel.org
Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>
---
 net/rxrpc/conn_event.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/net/rxrpc/conn_event.c b/net/rxrpc/conn_event.c
index 611c790bc6d0..ba7dcf120bd6 100644
--- a/net/rxrpc/conn_event.c
+++ b/net/rxrpc/conn_event.c
@@ -451,6 +451,13 @@ static bool rxrpc_post_challenge(struct rxrpc_connection *conn,
 	for (int i = 0; i < ARRAY_SIZE(conn->channels); i++) {
 		if (conn->channels[i].call) {
 			call = conn->channels[i].call;
+			/* A released call may still be on its channel, but
+			 * its socket may have been freed.
+			 */
+			if (test_bit(RXRPC_CALL_RELEASED, &call->flags)) {
+				call = NULL;
+				continue;
+			}
 			rx = rcu_dereference(call->socket);
 			if (!rx) {
 				call = NULL;
-- 
2.53.0

