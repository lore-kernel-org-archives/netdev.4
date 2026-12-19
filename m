Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797719543;
	b=5dlit3p6gtgBl/q5NJyCHVYlr6IfQn8Q/mWMT6+4A9R/w0CvRQudLrqdNwIjRz4Rz7ML
	 Pp7KRxqfrpm3BDftKyqJcQ2Rt+ASCBzpJ6XI3Fc725+C6CWBN7Ay8/0nxPBwKRJlsWX+Y
	 zx1Byf2H/7nUe5MbaSG/ti4IXGZSmtXR0+W189RDcUaVKWlLo9sSqudz/9GwwX/eCh16g
	 YXJ44M8RDKDzIFZgh+TQphs35YmWw9BBP16X2K/AB8rolOKoCJyGcBwvADG6IMRQgbFjB
	 FsA+tqKZMPka83/eVuEyMoOHwmK1OoYi6+jk0bCziDCCQxjsojHC7YJaY7K7p0S7dqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797719543;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=X3I04FMtQIVP63xtXZDJob+1Es9BAOCNi16audV9uIM=;
	b=gZcMRIKPUHBqyo9YvvUyDTZPk0zCLaQyMz8JjfR660eVka1VYPDr5rkotOs0Rugc+t5J
	 4zr/ZNMo8YOImrcWswwDqkqSw6Ee4Op9oOnQJdIfr/oOz1u2URPEmhBrYpqejXbsYr7D/
	 VZjp5vWsKrRS3rPVmyMuu2BMTIzXaAkW4P2ZiJ+iu5k4A8z96RvDETUSYN0CdxA2acLA5
	 lBTHFeZCR/W9BepRwNtSwAqgSNcPK3+9ppM6txx8K12t5CgOce83xrkKbp8dnW3yy+bKV
	 eHR485oOPAh3SuTESFN8quW/bVXCAUkfXV0vdk43RVRMksUc9FPj/w0Gkkj58hv9x2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KNg0L+Ip;
	arc=none smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20167606A32F
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 22:32:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20167606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KNg0L+Ip
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-67da62357acso2832916d50.0
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 14:32:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797719542; x=1798324342; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=X3I04FMtQIVP63xtXZDJob+1Es9BAOCNi16audV9uIM=;
        b=KNg0L+Ipee59ery+461xsa2uAl27oHK4LHJ6iOOGX1R7HmdQG+3fN/HYqyn/d3kYAZ
         n59k9+GYt1Lb07VAY9JAAIYv1AC9lOfwGMlMFBdMLbQSUxJH9242ryI5+uWFFTVqXsi3
         GujXkX1kAGQabv8MLY7n99fKwJN86bLpi1IKckiD5qwovh3bxc5rldzJJumFHcs99NE5
         81VTx/OuJ1R5+0PGE8M3KREDN9LI4uueFmXAo2NyZXztdKuaBFwa5+WAXo4m8NW4Cr1g
         aTv1e96K/RBy/0nWxNP06/2bADjmfqLSYmsGxIHIaAVQPDhePqQwPXJM1osEjIoNU5E5
         b3PQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797719542; x=1798324342;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X3I04FMtQIVP63xtXZDJob+1Es9BAOCNi16audV9uIM=;
        b=R3yKJX5QmwfP52NiJT+lx6QIptFju1BoB6WhcSowXiL8UOC3Z0edpms9vB6ctjcy05
         TrDun/p79rXx1mYL0nVSRjqLC4r3dyeB440ddWlhWo3njVv+l6VhDgttEFSpEydAx8Xm
         cwwDZVUP3CzLZ0qMakzE8tAb1AUInl/DqrmGG2xopm2bzxTz0AMgBu369YsJim/OGHQ6
         mVDsx8bP7Ifx55lGg7MBj6adKcMRzjE1B8ekM8ciDbidtjrymMk1Hmn+sScwrds0ZqAv
         1brtNLn4Ewe04niQq147YvSZBEJ6lTDXJMMiXxtO4tFXCDQI9KThflgkm6Ol7UEitJoE
         zPYQ==
X-Gm-Message-State: AB4q+uEnW4ZQUO4Q1UlDFChoKNUoHjRy2ghtq0/hbD0VvZbMTfTRB41E
	P6TA75ywyuYDxDsiMgWJjuvyPFEcOLuUfxsBngD88qcvMNiaWiwwJbIaaa5jevBf+H9/Xg==
X-Gm-Gg: AZFdTZe0/oQNfTVq0sQb4/d4Y1rFYgyLg/+35yUG4cNiNkTZey5i4HmQac7/rWU9wMw
	zXWxBufjfe6uTbWbrxiasDk7bqVyZO10Ubn4PX1qJn9w8w7C5kNrubY/n9mf74njQOmYNyXwTvI
	/5W4+/9R6L+mQqt0oJoWQU6fqzjaFgNtNWR14gy6MMeHKuOOdc097+u4DGNz9jj7nGQm6uf7hNR
	raZ8+2RQTCIljWBemAdn8ZoaoUY5cSgN08SWnuL40V0ymrJOhUkBDO+rjg1rQvk1TQw9+crRUcB
	l0+ke8atdJ/InnjubhuZdu7IGxMPjdoc2b0roQB+kfPAQYZV9pjHxB3A9xf7CQYuZ2csU1cY43y
	bdyqTMXCzGohXkkqW/nl8dMuhfD3TNgoV0FdV8C2AgYYV7SVnvmEeHeIbLEbbqHolbFqjpFnIXv
	Zr+OrTqQxdzIlgUhXqdjtsEE1kZ7D2+1XC6lun3/xosNY0stx0hzir6l9a6iR7TKKdkvEzx0NxU
	tZc/8KzsuUrdFfpahXKYY4AenFgbW7YS/xWMhb5sZVtraon8uQU931mzNtUiM70K20ZNXsFVMoN
	RnLCRjxPJdUfYs2afrvkqUE6rRqf+y2s1tVonwOCvcxkaTKtlgVoGf6Vc49+YKRmbeAEd9ZuMwY
	=
X-Received: by 2002:a05:690e:400d:b0:680:168a:99db with SMTP id 956f58d0204a3-681da904a95mr916968d50.83.1797719542169;
        Sat, 19 Dec 2026 14:32:22 -0800 (PST)
Received: from VPN-158-226.vpn.usf.edu ([2607:fe50:0:f802::4046])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94bdc0bsm1040065d50.13.2026.12.19.14.32.19
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 14:32:21 -0800 (PST)
From: Juan Agustin Niccolini <juanagusnicco@gmail.com>
To: netdev@vger.kernel.org
Cc: Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Juan Agustin Niccolini <juanagusnicco@gmail.com>
Subject: [PATCH net] udp: fix IPv4/IPv6 route type confusion in udp_sendmsg()
Date: Sat, 19 Dec 2026 17:32:15 -0500
Message-ID: <20261219223215.43919-1-juanagusnicco@gmail.com>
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

udpv6_sendmsg() passes a send without an address to udp_sendmsg() when
an IPv4 datagram is corked on the socket, so that it is appended, but it
checks the cork without the socket lock. If another thread sends the
corked datagram first, udp_sendmsg() finds no cork and handles the send
as one on a connected IPv4 socket: it uses the socket's cached route or
caches its own, whatever the family of the socket and of the route.

On a socket connected to a native IPv6 peer, this caches an IPv4 route.
L2TP transmits on such a tunnel socket with inet6_csk_xmit(), whose
__sk_dst_check() accepts the route, and ip6_xmit() reads rt6i_idev past
the end of the rtable:

  BUG: KASAN: slab-out-of-bounds in ip6_xmit+0x1411/0x18d0
  Read of size 8 at addr ff110000206c6ad0 by task cfroute/208

ip6_xmit() then increments a per-CPU counter through the pointer it
read. On a v4-mapped socket, the same path can use a cached IPv6 route
as an rtable, when one has been left there.

An unprivileged user can trigger this on their own UDPv6 socket, with
one thread corking and sending IPv4 datagrams, another sending without
an address, and a PPPoL2TP session on the socket.

Fix this by refusing a send without an address from an IPv6 socket in
udp_sendmsg(). An IPv6 socket only gets there in this race. A send that
loses it now fails with -EINVAL, also on a v4-mapped socket, where it
used to go out correctly as IPv4. Sending it as an unconnected IPv4 send
would keep that working, but needs the IPv6 peer address in IPv4 code for
a send that only happens in this race.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Juan Agustin Niccolini <juanagusnicco@gmail.com>
---
Tested on net f9586e5537ad with KASAN and an unprivileged reproducer:
594 reports in 60 seconds without the patch, none with it.

The root cause of the bug is the lockless handoff in udpv6_sendmsg(). Moving
it under the socket lock fixes it there and keeps the check off the
IPv4 send path, but it needs a larger change, moving udp_sendmsg()'s
append code into a helper, and that does not apply to 6.18 and older.
This one applies cleanly back to 6.1. I can send that version instead 
if preferred.

A v4-mapped socket can also end up with a cached IPv6 route: when the
cork is flushed between udpv6_sendmsg()'s two reads of up->pending, on
an AF_UNSPEC send, or when a send races connect(). I kept that out of
this patch because the cause is different. The connect() race can only
be closed under the socket lock or where the route is read, which is a
larger change for a smaller impact: after this patch, the only reader I
found (L2TP over a v4-mapped tunnel) stays in bounds. I can send a
separate patch for it.

I found this bug during LLM-based audit for type confusion
bugs in the networking stack.

 net/ipv4/udp.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/net/ipv4/udp.c b/net/ipv4/udp.c
index 10fb54148d74..919c2dee9ace 100644
--- a/net/ipv4/udp.c
+++ b/net/ipv4/udp.c
@@ -1347,6 +1347,12 @@ int udp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
 	} else {
 		if (sk->sk_state != TCP_ESTABLISHED)
 			return -EDESTADDRREQ;
+		/* An IPv6 socket only gets here to append to an IPv4 cork
+		 * that another thread has since flushed. Its cached route
+		 * can be an IPv6 one, which IPv4 code must not use or replace.
+		 */
+		if (unlikely(sk->sk_family == AF_INET6))
+			return -EINVAL;
 		daddr = inet->inet_daddr;
 		dport = inet->inet_dport;
 		/* Open fast path for connected socket.

base-commit: f9586e5537ad77b981cc3d4647fe3de68c49c69c
-- 
2.53.0

