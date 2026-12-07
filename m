Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796620208;
	b=uXy/uOhnReVsmS40npnxZ2fhwZrNEBxWlMZkoH3Z+NZ5zYWVzKfuf9r8Mzlpj9ODL5xp
	 4CYqegG6XdfZfPDi6v351vUFQks3M6gOMXRuZTZXs8MOCpXCe3GYUvifQ8Wb86cOI2SO9
	 15cPjD+JINFTx4Qrnr4iOT3AI0rICv/Djd3GqUviMTMAlTrhbZTi3jO0z3oQMk6yDu/sM
	 xgZZ4sgox15lD+0Ed9HdhIdMQfDRtPzgWIee74KWxo3PHryInSz6kBGAR2nv8ZdCVaS13
	 HgcaM/eVmn0U1+kwS0vXqpJbgOt4YeuuGrFnYTEoEgpb0g7SqXnSNnX7ecLtHQkL1/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796620208;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=eKwPnqgZC0HCmkKCdwQ+upxBgl1shg6fY4I6WN5QhI0=;
	b=XD3Qkrjtn4NddoBrj0qOh0+Lmuyf6UHA1qZ0Gzm96jEQ3Zhq8x3DPh1Br2Xt3rLsEI0n
	 1UIN/UDHKEvANV36kheLTn1lgNTUETLx9fjapCLs6BooAX6fKdyT/tzdKwOtWRDgS2yEB
	 DXQwpt3KNjOTARk6P950UzUdPtEbg7P2Ws7Mah0pmUAXcGK2jsEhQyI01Wl3MVoUGEdcP
	 ZnTPE2YNyI0t9Gk5bwIUurJw1Yop9W2D8tSDfU8Iv6Y/hgjY7x2fSP7CCv9dEURc2H9bd
	 xXvomCYWZCodd1vr82VpF6d+ANH6MckJ/aCLRyP10DcWt/yMvA9MIdUZ8c80Jb1VKUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VP9S1BhT;
	arc=none smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F827606A32F
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 05:10:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F827606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VP9S1BhT
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b51871c5c4so27878647b3.1
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 21:10:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796620207; x=1797225007; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eKwPnqgZC0HCmkKCdwQ+upxBgl1shg6fY4I6WN5QhI0=;
        b=VP9S1BhTvwipiX0+kjmdQ795cEs6s6O0WPfPDWJbvdDNUh+xV95n2GAxftxyF+DtHu
         XParePaCvf46DanR5jD3hfOAHAnbPPG2jOWtbRautk/HRExVJNKUxaDpeecquOtsex57
         HZwiROjPYejmsRonE7rsiG0OGJlaWSoeDMuK4V8mH7bM4uuP4oYTVdilmYIkxahzH+Jo
         1rRHzSF6AuJWfxEamUK51lnYoNqEZb9AmtpN9FvLr74gUpSaAlR4sW5TCj9bjXbiKzCk
         htwSrUaLjRrdfs7StNURLTBGgzB5d4EVI0k+PMsr3x/2j5HEBHAGB7hSEHt1AmpJBdtm
         ipkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796620207; x=1797225007;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eKwPnqgZC0HCmkKCdwQ+upxBgl1shg6fY4I6WN5QhI0=;
        b=Lcw2JVgNBfcGFtY5WXcd0ZBA2Fzx3UsA77Qyf4/uVbzG5YgoV46cRqGDGQ9FdhIQPf
         Bp90/Yb0SdldL+tZ7Q7j8SiPV//tfpDctPkIELtNPY/9OVqGLtUIBM8HCH9riMu1Kwgm
         CpQQz5GE3iOGDncxmQg5KCnJ1x2JFx+6n/zupdexE5X0Y75VfN0EwcQJ25KnZtfFUc/m
         O+TogpvL6NBVYTeEraSgXkDeTl3d5IRil6zjEoKhPwHZ6EuAz1SJRrVuMSpY0IUD6PaG
         wom+3qgKv0kFI1jY5WVRbVK5SzY/uZ9/ef5hBhU+u6NduuB/qbeBdTXGzwSoNSRcqX5v
         0Sow==
X-Gm-Message-State: AB4q+uFNog64lsp8b+MGsgRYH41HsA5xa4X1E0B/on+mvrEYuewWDO1+
	LNtRfSAbQuD2rUMNzeyn8d1fn0P6LnSewTcpaANGaG8cCidlikHim3Pq2dHDvUW5CNU=
X-Gm-Gg: AZFdTZdjwxlHr2iw7zqBtGXcjxXAOgNtgTe/spAQbjlxlMy0WpkFCKOHa3WygTnfw56
	qSqOqul0MxGngldwWXXBtzLoHNqA8Q8p7Yi2nz+4V+zv3ybtbwNy2igfd+ONLVZD+TVzOan+OEc
	IG1N6ubQEx4OiLUu/uGAv8hT8iCzK1mZgSmAmmGHuq4IQ3XMN017Kd+6id2iOyIlz9ZgY3WtWIw
	Guu1GopNLPcKX2RHKYZLUkpNFFkYQKQPRChcBOR3Cp9fXoXPajeC4vvSZt7kcsRVgbM7piCBBSZ
	b+Ng+BQ6OlZbND6vAOqDMZUjWsmvfDId3LEDdiJtzUb6YXMsojSDW2FWLKiJG2ILJ0bwlw2gU8z
	iQLX56CsOvLtT399atWFCA6mugeK0yrjBLzAWARqmzy4bAZMATnMS6QO96vP9gOkxhqOEz/IG+v
	6aJWIcgvemTfnljV7oBhk4eBLWH2ft2olfaw7A5h3BAE0lF+czCEgDi2dkTLFT14ywuqD5cHmgu
	4ccSCIlWXPl+mhxwqIv8fYkTNqk4Z2X+g+SHQg5g4+BukSy5fsFWXs+OMO7AKXbrZTy0Q6YAZpE
	yG9KiKmYGtaV03G7yOWCveO6QNEBhLhHW+jBS+NvJMT2SbOaAbCmjQ==
X-Received: by 2002:a05:690c:6e86:b0:8b3:4b5d:b29e with SMTP id 00721157ae682-8b5f614988dmr51756847b3.25.1796620206971;
        Sun, 06 Dec 2026 21:10:06 -0800 (PST)
Received: from VPN-158-165.vpn.usf.edu ([2607:fe50:0:f802::4046])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b6608668f9sm41779457b3.9.2026.12.06.21.10.04
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 21:10:05 -0800 (PST)
From: Juan Agustin Niccolini <juanagusnicco@gmail.com>
To: netdev@vger.kernel.org
Cc: edumazet@kernel.org,
	kuniyu@google.com,
	pabeni@redhat.com,
	willemb@google.com,
	davem@davemloft.net,
	kuba@kernel.org,
	horms@kernel.org,
	brauner@kernel.org,
	lucien.xin@gmail.com,
	jchapman@katalix.com,
	bcrl@kvack.org,
	Juan Agustin Niccolini <juanagusnicco@gmail.com>
Subject: [PATCH net] net: fix use-after-free of a stale cached route in __sk_dst_check()
Date: Mon,  7 Dec 2026 00:10:02 -0500
Message-ID: <20261207051002.12653-1-juanagusnicco@gmail.com>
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

__sk_dst_check() relies on the socket lock: if the cached route is
stale, it clears sk_dst_cache with a plain store and releases the route
it read. L2TP calls it on UDP tunnel sockets, through ip_queue_xmit()
and inet6_csk_xmit(), holding only sk_lock.slock, while udp_sendmsg()
and udpv6_sendmsg() check and replace the cached route without any
lock, with sk_dst_check() and sk_dst_set(). When both drop the same
stale route, it is released twice and freed while the per-CPU route
cache and queued packets still point to it:

  BUG: KASAN: slab-use-after-free in ip_rcv_finish_core+0x16ca/0x1e70
  Read of size 2 at addr ff11000004e62038 by task l2tprace/210

dst_input() then calls the freed route's ->input.

An unprivileged user can trigger this in a user and network namespace:
a PPPoL2TP socket creates the tunnel on the user's own UDP socket,
send() on that socket races with writes to the session, and route
changes make the cached route stale. A netem qdisc, also added in the
namespace, keeps packets holding the route until after it is freed.

Fix this by clearing sk_dst_cache with cmpxchg() and releasing the
route only if it was still cached; otherwise whoever replaced it has
released it. With the socket lock held the cmpxchg() always succeeds,
and it only runs once the route is stale.

Fixes: d2cf3361677e ("net/l2tp: add support for L2TP over IPv6 UDP")
Fixes: 27d53323664c ("l2tp: remove skb_dst_set() from l2tp_xmit_skb()")
Cc: stable@vger.kernel.org
Signed-off-by: Juan Agustin Niccolini <juanagusnicco@gmail.com>
---
Tested on mainline 292ac9b693fa with KASAN, with a reproducer that
runs as an unprivileged user over IPv4 and IPv6 tunnels. Without the
patch both reach the use-after-free within ten seconds and the kernel
panics; with it, there were no reports in ten minutes each. The
reproducer is available to the maintainers on request.

L2TP transmit throughput without KASAN is the same with and without
the patch, also with constant route changes (differences under 1%, in
both directions).

I found this bug during LLM-based static analysis.

 net/core/sock.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/net/core/sock.c b/net/core/sock.c
index 5ed63d2d8976f..8acf868c5f4fd 100644
--- a/net/core/sock.c
+++ b/net/core/sock.c
@@ -608,8 +608,12 @@ struct dst_entry *__sk_dst_check(struct sock *sk, u32 cookie)
 			       dst, cookie) == NULL) {
 		sk_tx_queue_clear(sk);
 		WRITE_ONCE(sk->sk_dst_pending_confirm, 0);
-		RCU_INIT_POINTER(sk->sk_dst_cache, NULL);
-		dst_release(dst);
+		/* L2TP calls this on UDP sockets, whose cached route
+		 * udp_sendmsg() replaces without the socket lock.
+		 */
+		if (unrcu_pointer(cmpxchg(&sk->sk_dst_cache,
+					  RCU_INITIALIZER(dst), NULL)) == dst)
+			dst_release(dst);
 		return NULL;
 	}
 

base-commit: 6902a2bb708c4075d3de6ec18ab6a5864c4c1aa2
-- 
2.43.0

