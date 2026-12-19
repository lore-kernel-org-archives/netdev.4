Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797697351;
	b=BF4Pq63XKc+KYpl+GpoLahfbkxWWz7NyRd60OfTFXvUVjHrt0QlEab1X461KgVCqppES
	 +oDDHW4FlMrWbHvhtOFe29laA0hQ7y0r/bUtSS44leT9uaxnO9iANg1QigzMSgWnPe1xh
	 A32VSJRoJS3OolTM28k++DjG2tvlwv8vfQhZwj+tYTxjDRrNDgJ4NboZyKa28uAFTYvDv
	 5Diutl+zraiR6eeQDmhOohwcndWSqWf6+Ug9SLZKK57hQA7l0wx8pi3+iNejwc5EzpfRs
	 yljogYO//bGNpSCo374mRnImxq4NHA8t37//iHZvwjj9ipbroiub6nLvppwGto/11Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797697351;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Kp7RMzRkyUcaxtWCS3NZf1Ll9ngQWdGzTyTeTreMIhk=;
	b=P8zgm0lJfaZ3qIF6vK3l370dSmWRsZGE0tlFYNxIPm3RVE/53sf2FlSVNHXudoLhCFE9
	 o0SDMYKwAAgamCK4P2tnPvMXTxZ8IVhdy9r1khE3Vf6i+Vnz+oWLO+QSA6B7NaQ9b6BMz
	 6fJQoc8igGWuh8IJ10ON8o6EPWIbymsAaCW3vYf7eYI23yEMaWbA9BqRX8BiKA8txc5ND
	 gTBeVfvkG/3H6cw6IVIMTLdLQUk+aK3xzxFL7eB9Cm54GANieWxeK53f6LhZlZBHqDhFJ
	 4sglU3AHn68bxCoHnkGRdFDpyAcGvMUIZEXMBQ/2O+o+2kFuPAEnagUzsVjzNQdL8iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WuxRcqif;
	arc=none smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E79CC606A32F
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 16:22:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E79CC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WuxRcqif
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b8f0a24ec2so713017b3.2
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 08:22:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797697350; x=1798302150; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Kp7RMzRkyUcaxtWCS3NZf1Ll9ngQWdGzTyTeTreMIhk=;
        b=WuxRcqifK9ssAb2vt9KBC+xx5XkavfY1tQqj1iJfcgK9ZMiJpUq8b9JLws1IKRQu6C
         mMplMJW362oiCbEJjLR9kCWajwK6fdiNAguQyXn84+KdDKZE2swUXfd85mmI6ItsDVY6
         n+qBdgIatYYZRrsI1kOciKwPjVKP5d+7gqKzthgw3zyFjO2gD4SH0iFj18OfCYPBwNo/
         bGpNLrzTwsbL/W/yxyq3zn+4UnTuzhdY/FKtwMjNe7vlzSa8qHTr3osFEsQXIwj/yYXv
         vQAwwPHOBK1XTSjaUf+/AUz2y2hAaeSw75LZLRRE8w9NwF7icth+wiELY9SyTMfdsEgZ
         OzKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797697350; x=1798302150;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kp7RMzRkyUcaxtWCS3NZf1Ll9ngQWdGzTyTeTreMIhk=;
        b=Z9oQeLGOkWzRBk6punBImKbOVbkL8smj9KgwXjj2+iXZbV24uSXixWxgzBoiSSIqRj
         XzItBSlC7MvlQv3ckOsN0GrSGh0Noc0inwgN9O0XTcOpEOqnwvKjopo6PLh259MH+E3H
         M97PRgDLqZRh0uZ3n5uEaaxH80G8ip1nIj/kR3qya/wAiy6S9O0dGAO7LasGl3MOu/yA
         05hMLoC7Cttjx2dH2OK5WAZvMfX0CMIOFaEpeVV59CyPM+ot0TrwCTpGTQaf0FKiyKzr
         ZNkDvJ+Sjkgu8rT8EKyPkS9MHQHeRFnjJWtKWCdRuRynXi9sLtC/TI3ScZNlZmx/r+kS
         Jttg==
X-Forwarded-Encrypted: i=1; AL+hErEVlq8zn4HCfHyaJvVDoMg+oAAhaSdcn1ZIFEWKdGkJkkvM3wqcDy9MZV5zR5XpaUPoGJdb6Wg=@vger.kernel.org
X-Gm-Message-State: AB4q+uH8D5/sMVS6dTon66AqDJhXkkTi4bUW48FpS9oGi0zcMLPIFpts
	AoD0GNkChnJ3SqW1L1N/B8B9a1MrUqg9M9YvfPIRskSgweDjhLf97USa
X-Gm-Gg: AZFdTZfXZBxr/0gJJe0Uq+cx7+HvHd268EryGzNN9l4NpQC9ZKJOve8wZk/2WqPnQRe
	BwZjuVBZGm0aBTPpQMKU2q8NbPSerCIUofVLH8eoQrOQTh7GO0UF3548estVAY5evYKLYAm2aHx
	Npfbsgh6tIJC0w0wIUv99/gBIl/KeST1nkXeRqlOnK5LlQGGdu1g+Pr/edNMJUhsNBBsy9YIAw2
	7cU9nzjaQv4AKgJfuLZtuUkRbNow6+l5eXwMgbMZTJ69cu4zhZgOJAKY9hUjCdRaaOhu/m2/MSq
	wIuZUtLH0WFNCZdVJ+OzJsN5YOlct19pk9bBc8W4TQ6eMK+MYp0UYCq6JUWgGUC/qplWdUdJa+t
	FPSR554QECdjZpg/ixkY98FL2QJ8HR3TvkWPMCQbip+F3mz89tl6XlnJT133y9f4VTXhwm/WNRm
	bsUmJX26HT4YLRs2YVBpT3KIv1FtNmMx39pHLRJqSA7D5h+gHE7ZsLSnBTo5WkWIe3dh2p+wkdS
	FlhmjbYQyhgR1DlnqWarURqOuHz5slAkFcfRfOaIQA26NRYU5g+VMHYUHohNNFC/SYX25hk98DJ
	vNrKnvIa4jQ7wrXkzrmcDncnRwP1ira/xaQQFbtmhIuN+wsRTY65S1vr+hEHkZzES4/yOO6WUvQ
	K6Xq7HNTNlYQ/
X-Received: by 2002:a05:690c:6213:b0:8b4:e794:87ff with SMTP id 00721157ae682-8b8e4d8616amr7702877b3.23.1797697349804;
        Sat, 19 Dec 2026 08:22:29 -0800 (PST)
Received: from VPN-158-226.vpn.usf.edu ([131.247.244.158])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2ece3b1sm10040337b3.28.2026.12.19.08.22.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 08:22:29 -0800 (PST)
From: Juan Agustin Niccolini <juanagusnicco@gmail.com>
To: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Neal Cardwell <ncardwell@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Dragos Tatulea <dtatulea@nvidia.com>,
	netdev@vger.kernel.org
Subject: [PATCH net] tcp: fix nasty UAF when listen() fails on a previously connected socket
Date: Sat, 19 Dec 2026 11:21:12 -0500
Message-ID: <20261219162112.25733-1-juanagusnicco@gmail.com>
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

inet_csk_listen_start() sets TCP_LISTEN before calling get_port() and
hash(). A socket that was hashed as a connection cannot listen: hash()
rejects it since commit 8cc3aef0cb19 ("tcp: Do not allow buggy
transitions between ehash and lhash2."), and get_port() fails when no
port is free. Either way, the socket is in TCP_LISTEN for a while
before listen() fails.

tcp_v4_rcv() and tcp_v6_rcv() test for TCP_LISTEN without the socket
lock, so a SYN found while the socket was still connected can be
handled as one for a listener during that window, and queues a request
on it. The final ACK of that request goes through the same lockless
test, so one that arrives during a second failed listen() is passed on
to tcp_check_req(). If the socket has connected again by then,
tcp_check_req() clones a live connection. tcp_create_openreq_child()
does not reset the out-of-order queue, and as the parent is not
listening, the child is destroyed at once, freeing the parent's
out-of-order skbs:

  BUG: KASAN: slab-use-after-free in skb_rbtree_purge+0x2c/0x90
  Read of size 8 at addr ff110000111219f8 by task listenclone/256

The parent still points to the freed skbs, and closing it frees them
again, along with the pages they hold. The sender chooses those pages:
with sendfile(), they are the page cache of a file it can only read.
The second free then releases a page that the page cache still holds,
and once the page is reused, reads of the file return whatever its new
owner writes there. Any local user who can create user and network
namespaces can widen the race enough to trigger it.

Fix this by rejecting such a socket before TCP_LISTEN is set. The check
comes after reqsk_queue_alloc(), as mptcp_listen() drains the subflow's
accept queue when listen() fails. A listen() that failed with
EADDRINUSE now fails with EINVAL, as it already does when a port is
free. After the failed listen(), getsockname() now shows the port left
by the disconnect, where it used to show 0.

The check relies on unhashed_state, which inet_unhash() records when a
socket leaves ehash. __inet_hash_connect() also takes a socket out of
ehash, when it cannot allocate a bind2 bucket, without recording it, so
record it there too.

Fixes: e994b2f0fb92 ("tcp: do not lock listener to process SYN packets")
Cc: <stable@vger.kernel.org> # 8cc3aef0cb19: tcp: Do not allow buggy transitions between ehash and lhash2.
Signed-off-by: Juan Agustin Niccolini <juanagusnicco@gmail.com>
---
There is another bug in the other direction, connect() of a former
listener, and Eric is fixing it here:
https://lore.kernel.org/netdev/20261217160243.823744-1-edumazet@kernel.org/
Idk if that one also causes a UAF. Eric didn't mention it and I didn't
find a way.

I tested the patch on net bd2385ea3263. Without it, the reproducer hits
the report above on the first try; with it, it never shows up in
thousands of tries. The only other change I saw is that getsockname()
after the failed listen() now shows the port left by the disconnect
instead of 0. I also made the bind2 bucket allocation in
__inet_hash_connect() fail with fault injection: listen() on that socket
then succeeds without the patch and returns EINVAL with it.

It applies to 7.3, 6.18, 6.12, 6.6 and 6.1 with a 3-way merge.

I found it during an LLM-based audit looking for memory safety issues
caused by concurrency bugs in core networking.

 net/ipv4/inet_connection_sock.c | 4 ++++
 net/ipv4/inet_hashtables.c      | 1 +
 2 files changed, 5 insertions(+)

diff --git a/net/ipv4/inet_connection_sock.c b/net/ipv4/inet_connection_sock.c
index 1404f2132e84..2e3f78a2aee0 100644
--- a/net/ipv4/inet_connection_sock.c
+++ b/net/ipv4/inet_connection_sock.c
@@ -1385,6 +1385,10 @@ int inet_csk_listen_start(struct sock *sk)
 	sk->sk_ack_backlog = 0;
 	inet_csk_delack_init(sk);
 
+	if (unlikely(icsk->unhashed_state &&
+		     icsk->unhashed_state != TCP_LISTEN))
+		return -EINVAL;
+
 	/* There is race window here: we announce ourselves listening,
 	 * but this transition is still not validated by get_port().
 	 * This socket enters to hash table only after validation is
diff --git a/net/ipv4/inet_hashtables.c b/net/ipv4/inet_hashtables.c
index 95b8cb300284..ab8884f739f1 100644
--- a/net/ipv4/inet_hashtables.c
+++ b/net/ipv4/inet_hashtables.c
@@ -1234,6 +1234,7 @@ int __inet_hash_connect(struct inet_timewait_death_row *death_row,
 	if (sk_hashed(sk)) {
 		spinlock_t *lock = inet_ehash_lockp(hinfo, sk->sk_hash);
 
+		inet_csk(sk)->unhashed_state = sk->sk_state;
 		sock_prot_inuse_add(net, sk->sk_prot, -1);
 
 		spin_lock(lock);
-- 
2.53.0

