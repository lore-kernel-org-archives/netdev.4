Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798644292;
	b=3biVx+qI7PufCbZVG/8eSVA+whcsAluZH2h7K7U8D5iZdAe9ljnG1wR6iW1d9mKf/uCw
	 9JYlq2HZQ4/fuj4lsg2yj/ApdxmG09en3Mq498txfILIzzoYLf9Ur1hF0OfCsNHk/baOs
	 yW0A1gq3SN4Qf6Un3F3cx/Dwnl8SeL/ZS9NG38u66NQE3vzGu/eNchy2lxnKbfi7GIIb1
	 eu4mwUwkcggC8gEbppj5f9sodZX8/Z9wnCTkgIj+jYP+ZmI7VjJUu6WBV6CM9vv3dvjvP
	 sASjXIGu7GR5dFFXd/8Z5jpba9mk8+yGcGdiUyvYEcKCt5pUBUJwBxAxP+ZOE1g09Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798644292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yfcS2tlsNk7l2lV+9rhhROFPqpkvN5b+KNjB1qrgFgE=;
	b=QvcDXXSrtVsyD4iZ/SHu4l6LoiaNFj9iIBwfGihl1aPJVxM8ZR5cUtl/ruI7yAQo6+5R
	 6KWrP1AwSaVeSSEUmLYs7gPHZCZFDTrJJp9PgLbYVCJiC4Art6qjLRblvGd9/7T/gsgaV
	 TB2j6NLWXT9lwKyUT5jyjI1U31BpCVOGkBowrQ+NQHgzLgIKVRiAYw9MeoKMTZ2RTglGY
	 wFNyhoeLl1HuDZyhGsNwy2V3DGW7JXRvhKaoxsdufNsq8qVlxpq5k+vV+nWWf5GZ08xC7
	 Usfx/jaoDIwiXwOD1vnrQeo4XTdzmL7tOuC42h12pm5B9Y1ua6SwwYHbCw/fahTOBhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GhI205dS;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FC00606A683
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 15:24:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FC00606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GhI205dS
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so52220265e9.0
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 07:24:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798644290; x=1799249090; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yfcS2tlsNk7l2lV+9rhhROFPqpkvN5b+KNjB1qrgFgE=;
        b=GhI205dS09Iwz9xfUcNu2FotjzQ1juEQ2iAC0jE/7u9svG+j4bHZx3J3eLc8e8vCLV
         CQMmXWw6xfHNGbjaxeVPyc5MVN4yCugqIh4evjuq5rqzj+xkwg3chFjUVPXZFSCI/Grg
         s2KFpGBM6LZUA4/hhB7sLeWuJB/XJq7CdFGREpWxw3Aqfrk1jriFSeawHfsP0Kgzy2jW
         ySN7lBz5LdiCnOWEALf3iUvMyVSaGvNtPk2XEexFT8TaNZjMWwOK/5K/4psI4dTEeHb6
         3qXN23XU+M7krZLa0kCPu9YrMDIqeJfPcrbg6PAH+jX9WM6xl8OPe05xbX/WS8gI62iz
         pxMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798644290; x=1799249090;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yfcS2tlsNk7l2lV+9rhhROFPqpkvN5b+KNjB1qrgFgE=;
        b=MpF3AWScZrkzrO9w7qgo7l4K4bQT2SJeaIbL34hh0fysL4AFl/hiU5ape04zd62rXr
         g1U8kyfNkRg2cKjVhmeG9CTUQKTQtVbj6YxKiSqRhxsalmekybaenqQOFwTFRb5uoS0C
         IV4hjNBVKQiqnlgOQ4NabDqiHnx8R76oX7Cik7C9hlAtepwXkYZLl2EFCiIaNC5FsdGQ
         snXFZW9yNfG8pi55ciFrVSPClp5usHzRhQbMHVhXnrHmFqq+PAveQupcNc1gmR9tG75x
         +W+1YZCCrRTL7jJ0uJQMduuoPhHhrDzPuGQU8VSHAZRNAncy3QKhnpS14LjKl4JFwP48
         weNA==
X-Forwarded-Encrypted: i=1; AL+hErG4aFZbn3SE0UXHeKdlHKLIcK0J71luleu1nV6TwDY+CXBo0BLdR57mSV2wLP7R7mKX3MsT1JY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHKmc8UHu3/AtJNRnJPghpRj79WlT/Fm96GtQbx+LmKTh2OzOgw
	FB9pbtz+1/wufFHhz9+vrorpmj4qyWW46MMUX7a2e97zcZ/Bus6EMCBQ5VOllb3T
X-Gm-Gg: AZFdTZcr35GbBZ6lhkDDSOuJFx79IxnO+WtuiCwWSJgj0f2+0xVjM5bFY4yktFRj2+i
	M+A1tjHESwF0Q9CcvpEB/umFTMnTpa+1142aw8uiz86OQDr8z2z64AqL8G7g70ekQ5X8se9qRuX
	u4IUgz+W6ywC/C/yWpG/IfLJrzZjnA5bpDZYf5InweFKNLXj1bGEzos0Cqpy+3I83o0NT+2CNoT
	6OJTRCSBdPXTECyx/07wZB6UWduSwvKpXOnbHXpuU4LaU5wo8LYwzt4oSWfxmWrUgZjvrtWiciZ
	B4ifVSSHtiR1Eg7NO3F7EX9B/ikBSkTLzyLNEAQqHfEyOQB2CBjwOFBUOt4CYArR3H29MUcIo/e
	r2c616h87rRv8NXZVTU7KCLWc1BBMVd2cfzJdzRaDbV1tVSjfDLzzi1DMBJAljLE3hLjQwZa00m
	e64iuIaqExB/fM6R6fs9wt3V6JaTt7r8oUxkkJ31XdXryKyESjLJ52CLk6sWfHlQFkhK+slmXkh
	V/Pn4udu08dyldykuvBn0IFqSmrosHNF78E8rWt2JXFCccNR0otRtM3X0Zl6hUS0SfEz+zoRVGF
	rjfJ47BhxWNrNVCuvfslp33WhwpaPfONTPU3QTDuhztgCLAJSQnKW/nhkqgNRmR1g0xfEfj5dK5
	4Ib6yOvhvcsePuAlk8T9xwJFsNjfgag==
X-Received: by 2002:a05:600c:3e87:b0:4bd:b783:56e1 with SMTP id 5b1f17b1804b1-4bdcf85bc2emr400562745e9.4.1798644289806;
        Wed, 30 Dec 2026 07:24:49 -0800 (PST)
Received: from pop-os.. ([51.39.17.161])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4aee05fsm600830945e9.4.2026.12.30.07.24.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 07:24:49 -0800 (PST)
From: Ahmad AG <ahmadag1001@gmail.com>
To: Antonio Quartulli <antonio@openvpn.net>
Cc: Ralf Lici <ralf@mandelbit.com>,
	Sabrina Dubroca <sd@queasysnail.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	openvpn-devel@lists.sourceforge.net,
	stable@vger.kernel.org,
	Ahmad AG <ahmadag1001@gmail.com>
Subject: [PATCH net] ovpn: don't send SIGPIPE to a random task on TCP transport errors
Date: Wed, 30 Dec 2026 18:24:32 +0300
Message-ID: <20261230152433.1014367-1-ahmadag1001@gmail.com>
X-Mailer: git-send-email 2.43.0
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

When a write to a TCP socket fails with -EPIPE, sk_stream_error() sends
SIGPIPE to current, unless MSG_NOSIGNAL is passed.

ovpn passes the flag only when the owner of the socket asked for it in
sendmsg(). A packet sent through the tunnel has a zeroed control block, so
it goes out without MSG_NOSIGNAL, although current is then whatever task
runs ovpn_net_xmit(): a process that sent a packet to a VPN address, or,
for forwarded traffic, the task that the softirq interrupted. SIGPIPE
kills it by default. A FIN followed by a RST from the VPN client is
enough, as the RST sets sk_err to EPIPE in CLOSE_WAIT.

Set nosignal in ovpn_tcp_send_skb(), which every tunnel packet and
keepalive goes through. Set it as well for a message of the socket owner
that could not be sent in full: the rest is sent later from the TX worker,
from release_cb() or in front of the next tunnel packet.

Do not pass MSG_NOSIGNAL always: since commit 36bb1d713a15 ("ovpn: add
support for MSG_NOSIGNAL in tcp_sendmsg") the owner of the socket chooses
the flag for its own sendmsg(), and that does not change.

Found by code inspection with the help of an LLM and confirmed on an
unmodified kernel in a VM, without error injection: a TCP client sends
FIN and RST, while an unprivileged process sends UDP packets to the VPN
address of the client, or an unprivileged process with no socket runs on
the CPU that forwards packets to it.

Tested with the same program: while the peer was not yet removed,
SIGPIPE killed the process in 20 of 20 runs in both setups before the
change, and in none after it. A second program leaves an unsent rest of
an owner's message in front: 12 of 12 before and none after. The ovpn
selftests pass before and after the change, run with a small TCP sender
in place of iperf3.

Fixes: 11851cbd60ea ("ovpn: implement TCP transport")
Cc: stable@vger.kernel.org
Signed-off-by: Ahmad AG <ahmadag1001@gmail.com>
---
Tool use: an LLM coding assistant (Claude Code) found the missing flag
by code inspection, drafted the patch, the test programs and this
message, and ran the tests in QEMU guests; I reviewed every hunk, the
results and this message before sending.

 drivers/net/ovpn/tcp.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ovpn/tcp.c b/drivers/net/ovpn/tcp.c
index f6a64e04d9af..8aaa058e7ef5 100644
--- a/drivers/net/ovpn/tcp.c
+++ b/drivers/net/ovpn/tcp.c
@@ -264,8 +264,11 @@ static void ovpn_tcp_send_sock(struct ovpn_peer *peer, struct sock *sk)
 						      peer->tcp.out_msg.len,
 						      flags);
 		if (unlikely(ret < 0)) {
-			if (ret == -EAGAIN)
+			if (ret == -EAGAIN) {
+				/* the rest may be sent by another task */
+				ovpn_skb_cb(skb)->nosignal = true;
 				goto out;
+			}
 
 			net_warn_ratelimited("%s: TCP error to peer %u: %d\n",
 					     netdev_name(peer->ovpn->dev),
@@ -388,6 +391,9 @@ void ovpn_tcp_send_skb(struct ovpn_peer *peer, struct ovpn_socket *sock,
 
 	*(__be16 *)__skb_push(skb, sizeof(u16)) = htons(len);
 
+	/* current is not the owner of the transport socket */
+	ovpn_skb_cb(skb)->nosignal = true;
+
 	/* we may be called while a transport socket spinlock is held (even
 	 * this same one): never spin, defer to the worker instead
 	 */
-- 
2.43.0

