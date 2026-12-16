Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424580;
	b=PMfh+GTU2SWvmB34w46xmu3WTwc/lwKI0S5SZMMPcTyn0xtvS7ABCxXuEjZx7laqwLrM
	 nEVuqR4RoTKYbUzU3z6VmtBk8MLnnomGk3zxoPRTbLLWVHH46RqZo2gJgQ7KQXRFWHRJB
	 xx9PMwmxf2WahC5I1bdMAMudQREZdEeeGmWJepnbeiu86vkO4lZa2mZ6LeaqnHw/o69Uw
	 DvYczNnNxZ4SIMZISQvGqeObph2vOTyC9Wu1mub6RlBQ4di1wMz/EMJufw0h6BjOXKndY
	 vHgkheKAE3DixtvSO7G7mkVIrpjzzUXdWWth9s6hSugiIJ5zmkQwh5kb+WISZV2jWmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424580;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UZ1AeYegtNMlIO8O8y6YPoJj9KVbY93AdbqNPLomGFw=;
	b=Wn8lNMsTfjVBA6CM4Z5MBlLLgZ+mH8mhI0KnrurNj0IeDEDTGPk3UTspsx/5AMrqInVb
	 8urh0FHyqCsSx/7W0kx/y9dSzYkv3PUx/J6wUBRB2ZiMvwRasPD+1fqhtBrDSIT1H1qRm
	 A7nDhkvD1TBQkTAbdrAxnA+Cj6PBHvgaKoH2lwf2kWLFIj/bNUznkmjWNxWm7JMu6BG2C
	 IYzE7kmSoiUnwGpDyKvsds8eZFy/xF6eOu0zgjxgUyUEE44poNK272Rh7wn/P2x1dFxbl
	 WX4Yg6vCnLtzFaF+opKfBAxVY2tuVvDL7ntZe8/xyEsPSwAQhSIqhLNideodIm9HcZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dJYUtlwH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34EDB606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 12:36:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dJYUtlwH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0F531F00936;
	Wed, 16 Dec 2026 12:36:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797424579;
	bh=UZ1AeYegtNMlIO8O8y6YPoJj9KVbY93AdbqNPLomGFw=;
	h=From:To:Cc:Subject:Date;
	b=dJYUtlwHMGUjskIwalIIXd8XQYeJSNvDLgwQdGVcO+zLAHSk+hhlz62CLUesviNGu
	 TN8a+hlO0669kuOgkSKwoqTMFQ+ViohORpgewUvMj1xizEziAFl0RfzFJj0JECzBDX
	 AhO2jhdK+ViLHp1HjQJILDodxBVEToG+dVQtaiX6ZT3IzP7iFsQTPNXXG06KRQylfR
	 xUlFc08LjFeqJIHZoAx+mZIhWcs/wZmwag7IAVznNTQOyEGuy28MNutRkspW7jnFts
	 bUKgo/O/20UMCkG3yinu2G5SlTBmu81n3lWH09QTQMyvc5nfMsGfbGJQ/bNwzuu+Ud
	 +N+0bJZR2vH/g==
From: Eric Dumazet <edumazet@kernel.org>
To: "David S . Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Neal Cardwell <ncardwell@google.com>
Cc: Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Eric Dumazet <edumazet@kernel.org>,
	Manas <manas@hacktron.ai>
Subject: [PATCH net] tcp: fix divide by zero in tcp_rcvbuf_grow()
Date: Wed, 16 Dec 2026 13:36:15 +0100
Message-ID: <20261216123615.208371-1-edumazet@kernel.org>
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

Manas reported a divide error in tcp_rcvbuf_grow():

  Oops: divide error: 0000 [#1] SMP DEBUG_PAGEALLOC KASAN NOPTI
  RIP: 0010:tcp_rcv_space_adjust+0x352/0x9e0
  tcp_recvmsg_locked+0x1c72/0x2e70
  tcp_recvmsg+0x28f/0x780

tcp_rcvbuf_grow() divides by the previous tp->rcvq_space.space value,
which can be zero. tcp_init_buffer_space() initializes it to
min3(rcv_ssthresh, rcv_wnd, TCP_INIT_CWND * advmss), and rcv_wnd can be
zero at that point, for instance when TCP_REPAIR_WINDOW was used on a
socket in SYN_SENT state.

The first recvmsg() copying data after an RTT sample then crashes.
tcp_data_queue_ofo() calls tcp_rcvbuf_grow() too, so the same division
can be reached from softirq context.

When there is no previous sample, assume the sender doubles its rate,
instead of dividing by zero.

The report does not state how the issue was discovered. It came with
a C reproducer (connect() with the SYN-ACK held off by a socket filter,
TCP_REPAIR_ON, TCP_REPAIR_WINDOW with rcv_wnd == 0, TCP_REPAIR_OFF_NO_WP,
then send/read 48000 bytes) which needs CAP_NET_ADMIN in the netns and
no kernel modification. The reproducer kills an unpatched guest at the
first read() and runs to completion with this patch.

Fixes: c3916ad9320e ("tcp: smoother receiver autotuning")
Reported-by: Manas <manas@hacktron.ai>
Signed-off-by: Eric Dumazet <edumazet@kernel.org>
---
 net/ipv4/tcp_input.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/net/ipv4/tcp_input.c b/net/ipv4/tcp_input.c
index 61f42203dd296eebc8aa9b4bf404af228633647a..22d566f31c1727387ee0949c1689befb74d25d43 100644
--- a/net/ipv4/tcp_input.c
+++ b/net/ipv4/tcp_input.c
@@ -967,9 +967,12 @@ void tcp_rcvbuf_grow(struct sock *sk, u32 newval)
 		 * but will avoid sk_rcvbuf inflation and poor cache use.
 		 */
 		grow = div_u64((u64)rcvwin * rtt_us, rtt_threshold);
-	} else {
+	} else if (likely(oldval)) {
 		/* slow start: allow the sender to double its rate. */
 		grow = div_u64(((u64)rcvwin << 1) * (newval - oldval), oldval);
+	} else {
+		/* No prior sample (zero initial window): assume doubling. */
+		grow = (u64)rcvwin << 1;
 	}
 	rcvwin += grow;
 
-- 
2.53.0

