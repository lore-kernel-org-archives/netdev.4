Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797406095;
	b=VpCHV30aawe2PXBlhWVGUok2v93AUqPh51RZ3Jq4OaRA2EVoS7HjMowxKPpb6ECyUu9A
	 PYPboeEGBKDoLvPPf4cEaFVfL318F8AcGK4UGgcSRXqm6GyD4E3K28OvlSHJ6KJRwjIyA
	 XgEkZwUOySE2YCvfn7x2KAzrMTxBWCp0Jyw3C16DGNUuQEllr+ElBSZEoXo7+xdMXX2fx
	 enb6KhvhTmDev+YWw4aw6qMVbAQVwTrVGNOUre1rIYqV3epuLN7KdWfTHOeGEUxvcqAV/
	 kkpgaFoms5kgqoz9G8N3oQ7WbmB8rXimXaR5O3xju2q9vjheAQ81fSOLDmT68iU/3+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797406095;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=AEzlQQG3Uq6ksQtIS91+16QEOJpzjlLJ/YOuAm3do2Q=;
	b=NvdO2qDSCX/xPp8NN4IsBzPadpVpmrIefucTkKNc0JkzJ/EDtWYk0RMWcRjW7wbofBGu
	 zZ34smbpz+Y9/lxxVPcxy5WGvVBm8L7vhWpUU08pSFBrUjibJS5NXVq24G0uj9NGAsZHD
	 E+TiT5ylkai8cKkgvgVqp72PP6vC02w6NOlxN8OFRPTNM8Xp1aHp4FsiCzXlOJjVVXpAb
	 G4uT4IF2z99I05+RfuiExMN6qpp5c6WDeWNbiQ2wbsHZH6wG+miTgzhxWNIJY9xYoKsiG
	 Qr0Qos8HZ4Fd7opiwQsosZNsJD/9SmK+1J8PLnxS4aG38/xa5WB9FexMtZR1JCNmFjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NW4+qOXD;
	arc=none smtp.remote-ip=209.85.215.198
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B30C606A33B
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 07:28:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B30C606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NW4+qOXD
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cd652c0385bso1230920a12.2
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 23:28:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797406093; x=1798010893; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AEzlQQG3Uq6ksQtIS91+16QEOJpzjlLJ/YOuAm3do2Q=;
        b=NW4+qOXD2yWpz5D3rjsh1iUhraiwmkRf4eYbuumZNiaYivpTLAT6FAGuPkuijnCcCs
         yW58APeOw1ZO0NqxqbuETKE5arjpkgYLsA31mtj1D6vx404Ju/cC6eHaC4owMu3u+Tud
         VVB8PMGCtxOahgKSlaEV1jGbdykKHB5WJysvbUjKfEzPqRMMvygOe8soxe65DH6HHuy9
         JTxVd3PmMPQTcHSaXcGMyvMpCGHBm/8c2I+piHaijZcA8roOyu9mUelGOC+4hrcg/SkM
         PLX/fVnWaa5/FyBBm8tZa4t4l6CDDBJECDC3TpwZsu3YIfa9PDaDY8RyH/bN2fEDRyOH
         TbWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797406093; x=1798010893;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AEzlQQG3Uq6ksQtIS91+16QEOJpzjlLJ/YOuAm3do2Q=;
        b=ylun1/pCqOelcHb7YR0mjlrZ0ZQ6I2pfYRihBIqxMWIBwsnukSEFRcmy6suJk3WydA
         AlWpdMxfCvYS3c7DGVvEChUjf3H1FEZW/JCQR9iGAKh0uOnDLucn4fnbLtXW9W/0Kz29
         hNlBaIavnyF0Y8WKjr/fAK311rhBvLthD5jO0V8s9YUj4f64RHxHLCfU/8ntoiNa+d8x
         qIs2iaUeOQzUZsnfI3lEWzYUMFf1Sh9Ef5ecaEfT+o2Nj9OBmzKSmWIdsv0X8CUWQ6Ba
         BBh6GeFX+DD7B3In+lald7Cs98hwYrhUWk2r5ytiudjgTzf8f2ZOzGMeGbd17djwOSOK
         V93g==
X-Forwarded-Encrypted: i=1; AL+hErEkIoeEySruEwREdo2FXsruKhIKU5DDspGZlCEzAprjKf/nH6WOHk5FPP8JeZzbKPDZEPN4HEc=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4bGnxJbTM71LBbzI/ZYxH1/R1ZudNxnDgekVFs6RFw9aBvB5i
	lHwkpEkCZHtnDcbYV5/T/HFPsM7iki+Riekvv5Yk0vqc7StXEjeZnWmXoiayv33rAiGTdUESCjZ
	KrJhMdQ==
X-Received: from pgji32-n2.prod.google.com ([2002:a05:6a02:86e0:20b0:ce1:4f55:3dfd])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6372:45b0:b0:3f8:885e:cba1
 with SMTP id adf61e73a8af0-4285f2baf15mr1388874637.21.1797406092692; Tue, 15
 Dec 2026 23:28:12 -0800 (PST)
Date: Wed, 16 Dec 2026 16:27:10 +0900
In-Reply-To: <20261216072809.1914227-1-kuniyu@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216072809.1914227-1-kuniyu@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216072809.1914227-3-kuniyu@google.com>
Subject: [PATCH v1 net-next 2/6] tcp: Forbid SO_REUSEPORT after bind() or with
 reuseport group.
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Eric Dumazet <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>, 
	"David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>, Kuniyuki Iwashima <kuniyu@google.com>, 
	Kuniyuki Iwashima <kuni1840@gmail.com>, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

SO_REUSEPORT can be toggled at any time even after bind() or
listen(), which causes various inconsistencies in TCP:

  1. After bind(), inet_csk_get_port() caches sk->sk_reuseport
     in tb->fastreuseport and tb2->fastreuseport, and
     inet_bind_conflict() reads sk->sk_reuseport without lock_sock().

     Flipping SO_REUSEPORT after bind() leaves the cache stale and
     races with concurrent bind() conflict checks.

  2. After listen() or attaching a reuseport group, sk->sk_reuseport
     and sk->sk_reuseport_cb can diverge.

     While inet_hash() and inet6?_lookup_reuseport() check
     sk->sk_reuseport, inet_unhash() checks sk->sk_reuseport_cb.

In addition, the following patches will sort reuseport listeners
in lhash2 using sk->sk_reuseport_cb whenever sk->sk_reuseport is
set, which relies on the two staying in sync.

Let's forbid flipping SO_REUSEPORT for TCP when sk->sk_num or
sk->sk_reuseport_cb is non-zero.

In the following case, a socket can have sk->sk_reuseport_cb
even when it is not in bhash2:

 * setsockopt(SO_REUSEPORT) -> bind() with port == 0 -> listen()
   -> shutdown() with net.ipv4.tcp_mirate_req=1

 * setsockopt(SO_ATTACH_REUSEPORT_EBPF or _CBPF) before bind()

Note that UDP/SCTP/SMC have the same problem and will need
similar fixes.

Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
---
not intended for stable fix since this is uAPI change.
---
 net/core/sock.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/core/sock.c b/net/core/sock.c
index 3dbb240db536..1d5dfdb911a2 100644
--- a/net/core/sock.c
+++ b/net/core/sock.c
@@ -1299,6 +1299,9 @@ int sk_setsockopt(struct sock *sk, int level, int optname,
 	case SO_REUSEPORT:
 		if (valbool && !sk_is_inet(sk))
 			ret = -EOPNOTSUPP;
+		else if (sk_is_tcp(sk) && valbool ^ sk->sk_reuseport &&
+			 (sk->sk_num || rcu_access_pointer(sk->sk_reuseport_cb)))
+			ret = -EBUSY;
 		else
 			sk->sk_reuseport = valbool;
 		break;
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

