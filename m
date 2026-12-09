Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816792;
	b=DEa1gomtdrGUCb/tZV1zgPUoRoFqS/3bPmW4AMsAJGrWzjtdPGDSJxuLldFG6xp96Z/T
	 Vl+r4FENZJqejFhaal+yoiPzCHmxX71YvOS0Ef62sIIiuQTkgibS+km/DRmzeHJT33ewD
	 4XzdrkaNssfREZ5m5y97jlfXtPSfTaem8690S/3riRGkZnPd5CeTwGGge/7QztDV3Yt50
	 ISWL9I+TKHLMKp3q5xrh5wvq0MpmAMDyRsmFbxynYyws3ZrX3X65G5Nh8wuvms5HyoDNp
	 hBsjB2saYXWGX8ezsgiNexuakAnHOm9W6RQZWGpihjLjMiBUCVSlg8a4qC0r04ggmgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816792;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=abjbBbfcDQr1vKmDL4zuWPIKvaOAHzCHaFupa8BDt28=;
	b=2Ycgupp5yNYi9fvkGQNreHqrgqI9BPuzQkmxsWxLjmgYLT1PgiIUXxQbo722WEF9YbXi
	 WCY0BrVvhJjCchwexEbIWVjmHUG9OkuulUdnIehqMYdVw1VR6U7MAaUfcovXzMo80wrFH
	 KLbwyf7OtoCGZMZVC7ZJci2sa9k8FXQLTeg4JwKWJ0e9QtGcBDhJZoZokEnOGJVdUer2D
	 gQjmgL+kCQB+W+tPPRiXDtYI+DYrjYvLccLoMlEItKHNJzQMBt1Xm+DHXTtzANFUZY/Ch
	 8yVPGO1m21FL8hMseckAAOALdfO/2VbNvBaalgsCybim7sVnWD5j2yo45M8kpTkEtNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="IsFOGoO/";
	arc=none smtp.remote-ip=209.85.215.197
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88741606A330
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 11:46:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88741606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IsFOGoO/
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce17e0975abso9557a12.3
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 03:46:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796816792; x=1797421592; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=abjbBbfcDQr1vKmDL4zuWPIKvaOAHzCHaFupa8BDt28=;
        b=IsFOGoO/5/W5xEh89byurHKkHelh+2BXyFuSarQfEF8pxKOxvZMi3s60CUPztJPF+l
         Allzz4h1VX+F/g2mu5lsWJSA4e8sWM0jIGfDZdjmMyU8l/QjeN5RFCTYqFXbnU49Rguh
         VEFc2qCVckqQT/E6jOTH+0j8281AfR3bF4yfNmBYujz7Q7gASkYOZwCrM63Odqgzgo1h
         dc9hYnFsElMQ6Q2uFJWvKp2p0xVIUkg+DgNa292EbXPk9NM/kuG5pKd0mF0qlALuNfFx
         Y4VjPA1OZJFYPIZPHmkHXB2StthS8GZpszhCA3VW9ZTkJQaNtf4Su0Lblvx7CrUl1whx
         +aGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816792; x=1797421592;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=abjbBbfcDQr1vKmDL4zuWPIKvaOAHzCHaFupa8BDt28=;
        b=1Cpbqz4g7iD2/C1MZIZqcuaJQErLenFmSbsNtszQvL3hQw2qBERthDmhkyxQre4ASq
         80UkOkH4fvU/LWmeM7HzacyQzCPrPmms4PIlZY0CBkVMfo2/GoGcCwDgaCq4GMSJP8HB
         m5zhac2OG8Ee6svQ2H78Wm8nzhSITjkbwQ9aYS6kCsQmQc2FGj/8DntoQj99S4RjmNyY
         A+ohdZ0K4rP5nt3v0wPaMIg/rp/fuSMpmz6rQz/8b1wzK4c5HvKEswxVuACTTc8jLTqy
         LkQaq5ZWMdFrcDujoWANgYGQ4M7X+1ZIDTBe0Pn3beI+AWuNNvC40YJHQ0w0MunVhqdo
         /G8w==
X-Forwarded-Encrypted: i=1; AL+hErEWkBSoHiQ5ZSmS+VsfrUSA4oiE8tC1w8vjC5n2O1uumM+fKQAEm4W9MQX1jWa3i13WMZDic+Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z/LT8xevkIjpiFsQ0LcmfJdqC4LpUdTcxiX908gCpSQlZTFRuWW
	Beogpkpmm2mK1Mgboy00HbBs2tEmdVanT6KWCt7qQECdEWHWhdqV0c9Ud2moOeWQ+0l+M5ZxXZt
	ldRcvkQ==
X-Received: from pgby16-n1.prod.google.com ([2002:a05:6a02:6510:10b0:cd8:c6c2:d403])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a21:4ea1:b0:3e2:59b5:a697
 with SMTP id adf61e73a8af0-41c5abffa6dmr3023234637.20.1796816791751; Wed, 09
 Dec 2026 03:46:31 -0800 (PST)
Date: Wed,  9 Dec 2026 20:45:38 +0900
In-Reply-To: <20261209114629.3120399-1-kuniyu@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209114629.3120399-1-kuniyu@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209114629.3120399-2-kuniyu@google.com>
Subject: [PATCH v1 net 1/2] tcp: Don't allow changing l3mdev between bind()
 and listen().
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Eric Dumazet <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>, 
	"David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>, Joanne Koong <joannelkoong@gmail.com>, 
	Robert Shearman <rshearma@vyatta.att-mail.com>, Kuniyuki Iwashima <kuniyu@google.com>, 
	Kuniyuki Iwashima <kuni1840@gmail.com>, netdev@vger.kernel.org, 
	syzbot+9e2979f57ea95c9dd682@syzkaller.appspotmail.com
Content-Type: text/plain; charset="UTF-8"

syzbot reported the splat below. [0]

This can be triggered if SO_BINDTODEVICE or SO_BINDTOIFINDEX
is changed between bind() and listen().

  import os
  from socket import *
  s = socket()
  s.bind(('', 0))
  os.system('ip link add vrf1 type vrf table 1')
  s.setsockopt(SOL_SOCKET, SO_BINDTODEVICE, b'vrf1')
  s.listen()
  [  214.449820] WARNING: net/ipv4/inet_connection_sock.c:579 at inet_csk_get_port+0x7dc/0x7f0, CPU#55: python3/1118

Also, the same warning can be triggered in two other ways by
changing the effective l3mdev between bind() and listen():

  by changing master:

  os.system('ip link add dummy0 type dummy')
  os.system('ip link add vrf1 type vrf table 1')
  s = socket()
  s.setsockopt(SOL_SOCKET, SO_BINDTODEVICE, b'dummy0')
  s.bind(('', 0))
  os.system('ip link set dummy0 master vrf1')
  s.listen()
  [  333.460375] WARNING: net/ipv4/inet_connection_sock.c:590 at inet_csk_get_port+0x10da/0x1440, CPU#14: python3/1113

  by changing net.ipv4.tcp_l3mdev_accept:

  os.system('ip link add vrf1 type vrf table 1')
  os.system('sysctl -w net.ipv4.tcp_l3mdev_accept=0')
  s = socket()
  s.setsockopt(SOL_SOCKET, SO_BINDTODEVICE, b'vrf1')
  s.bind(('', 0))
  os.system('sysctl -w net.ipv4.tcp_l3mdev_accept=1')
  s.listen()
  [  281.368280] WARNING: net/ipv4/inet_connection_sock.c:590 at inet_csk_get_port+0x10da/0x1440, CPU#37: python3/975

So, this cannot be prevented by simply forbidding SO_BINDTODEVICE
and SO_BINDTOIFINDEX after bind().

Once this happens, the newly allocated bhash/bhash2 buckets
are leaked, the socket bypasses the conflict check, and
reuseport grouping gets broken.

Since no one has hit this for 8 years, there is no such use cases.

Let's return an error in inet_csk_get_port() when the buggy
l3mdev change happens.

[0]:
inet_csk(sk)->icsk_bind_hash != tb
WARNING: net/ipv4/inet_connection_sock.c:580 at inet_csk_get_port+0x14eb/0x1740 net/ipv4/inet_connection_sock.c:580, CPU#0: syz-executor329/5951
Modules linked in:
CPU: 0 UID: 0 PID: 5951 Comm: syz-executor329 Not tainted syzkaller #0 PREEMPT(full)
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 10/07/2026
RIP: 0010:inet_csk_get_port+0x14eb/0x1740 net/ipv4/inet_connection_sock.c:580
Code: fe ff ff e8 c7 29 7c f7 4c 8b 64 24 08 e9 01 f8 ff ff e8 b8 29 7c f7 c7 44 24 28 00 00 00 00 e9 c1 fb ff ff e8 a6 29 7c f7 90 <0f> 0b 90 e9 8a fc ff ff e8 98 29 7c f7 90 0f 0b 90 e9 a7 fc ff ff
RSP: 0018:ffffc9000351fc10 EFLAGS: 00010293
RAX: ffffffff8a4be6da RBX: ffff88807715ae00 RCX: ffff8880286f8000
RDX: 0000000000000000 RSI: 0000000000000000 RDI: 0000000000000000
RBP: ffffc900018184a8 R08: ffffffff8a4bf580 R09: 0000000000000000
R10: ffff88807715ae00 R11: fffffbfff22f4e90 R12: 1ffff1100f039286
R13: dffffc0000000000 R14: ffff8880781c8d00 R15: ffff8880781c9430
FS:  0000555577589400(0000) GS:ffff888123abf000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 00007ffea795aedc CR3: 000000007a876000 CR4: 00000000003526f0
Call Trace:
 <TASK>
 inet_csk_listen_start+0x17c/0x380 net/ipv4/inet_connection_sock.c:1358
 __inet_listen_sk+0x2d3/0x5c0 net/ipv4/af_inet.c:225
 inet_listen+0xa5/0x110 net/ipv4/af_inet.c:247
 __sys_listen_socket net/socket.c:1999 [inline]
 __sys_listen net/socket.c:2014 [inline]
 __do_sys_listen net/socket.c:2019 [inline]
 __se_sys_listen net/socket.c:2017 [inline]
 __x64_sys_listen+0x1c7/0x240 net/socket.c:2017
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x166/0x520 arch/x86/entry/syscall_64.c:84
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7f978c41ca97
Code: 73 01 c3 48 c7 c1 d8 ff ff ff f7 d8 64 89 01 48 83 c8 ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 b8 32 00 00 00 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 c7 c1 d8 ff ff ff f7 d8 64 89 01 48
RSP: 002b:00007ffea795c108 EFLAGS: 00000202 ORIG_RAX: 0000000000000032
RAX: ffffffffffffffda RBX: 0000000000000003 RCX: 00007f978c41ca97
RDX: 0000000000000000 RSI: 0000000000000003 RDI: 0000000000000003
RBP: 00007f978c479224 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000202 R12: 00007ffea795c160
R13: 0000000000000002 R14: 00007f978c479240 R15: 0000000000000002
 </TASK>

Fixes: 3c82a21f4320 ("net: allow binding socket in a VRF when there's an unbound socket")
Reported-by: syzbot+9e2979f57ea95c9dd682@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/netdev/6b193e69.032c4f57.1554a0.0000.GAE@google.com/
Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
---
 net/ipv4/inet_connection_sock.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/ipv4/inet_connection_sock.c b/net/ipv4/inet_connection_sock.c
index 1b4cd5a968a7..1404f2132e84 100644
--- a/net/ipv4/inet_connection_sock.c
+++ b/net/ipv4/inet_connection_sock.c
@@ -522,6 +522,9 @@ int inet_csk_get_port(struct sock *sk, unsigned short snum)
 	struct net *net = sock_net(sk);
 
 	l3mdev = inet_sk_bound_l3mdev(sk);
+	if (inet_csk(sk)->icsk_bind_hash &&
+	    inet_csk(sk)->icsk_bind_hash->l3mdev != l3mdev)
+		return -EINVAL;
 
 	if (!port) {
 		head = inet_csk_find_open_port(sk, &tb, &tb2, &head2, &port);
-- 
2.56.1.987.g2ec0ab4260-goog

