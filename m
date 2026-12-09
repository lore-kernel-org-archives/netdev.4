Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816490;
	b=5PbekNh5XOanQx3dxeMppjGh8AAsfpT3OaIjrH7+Cp3b3ewqpeQ7LcPORK6x7mD9PwTx
	 XLn3xlHJmZ2IWSkpnwla+/haX5YPp59kHY73f1qAk9MLeDADR5E8RW8gnfd5wIBn277lN
	 FiPFLcfU27vcQJNCBUFBNAj1D9JmLc2zWnUUfsx9NYgWt+6pQtxct9HeTJxCZqSg1OHPf
	 p5RpFh0lXhDGicdfjnBv3dEcFway+uhxCHedyiYsosOL2W6z9R2M6iCFWmUMRZIDjZ/wr
	 6X2hOM7huQQLwhHBOPsGwR1p0kdFtXSv0bV5ayIuvhWTUsqa6CaIjibj+FWpte9GIqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816490;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=aM/rCwHT4zrDzOuUcDhf1e5poHhRafNRdN1lM3twvqc=;
	b=AK4mljTaJBmM0yPZXYLW9OSQVwiDarFvydUbAHfo9hSgi9xMjEzJmEjTkCuLot/bABjF
	 3OjFZD7/XY1b5155bJkP9c6NfHeSrjrOPl/6Dc9iJxqrx5QOxOieYCDzsXgDMaUtBGVND
	 yJZqAFAUxXKR5Zb4TW//GhylhLkfG9oWbKdQ/JQYkKi9/3NWqNCxRns7zgmSH/0GBZX1Z
	 5XMAqGyMZG2dzm5FJYaVEXKjbHj4371ErvNu0+PvhQ3BATO9izPj7ASp/lnZuGGk3dJjY
	 5WMiROz/j8ZpPNBDeFFCoqFW/sL/UMV5Jot1yZFtgGw+XULU9KLPOeDvXgJedf6dOdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A007606A32D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 11:41:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A007606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4eb0b989f0eso996656b6e.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 03:41:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816489; x=1797421289;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aM/rCwHT4zrDzOuUcDhf1e5poHhRafNRdN1lM3twvqc=;
        b=IrJHLJ4pRvVvUfdaebK+FnQsv7n1cBFGYZPGc4QtzgA7YYt9vgVBVjak68WFBR+jND
         X2HSISog3bi6UdSxSnkipqCKWVqJ8KXRyVZza815KONRF+jKHKZd1fsnwk3vttd8ojEB
         NSqPypHsH/EyPnacj9TaDm4aNdWBcfOIlG5lLTwOJu2o/4Hk30wvu6BZOtB+b8oBVWg2
         Y6tY6eqmD3XwayXmH2BoHHGO4VsmeFG1CUyJ8js/50DL8KQF/eHNFjnQ0UjOEVdFtgqD
         RbtDGQR2aX+on++w+vQOYzzVZ1D/acjPZRfKzDwo0xfqjRij+mboMQfsQbl4A8xVyPOf
         wtUw==
X-Forwarded-Encrypted: i=1; AL+hErHHig9NfwSDqrDv1PkcSMcuFZmiAB5TbvguMeDMvmPev3aGX41Gw2Z0BBYgjHXow//kgwz4gVc=@vger.kernel.org
X-Gm-Message-State: APuU4Z87YbgagoznG1pXMByg9srux+Kb4/Y0OAGTpveaZxUpdkRjRxH9
	2S5X2PagMhfN6U4OPwPnlTSKB10Ch1+YTU51KlCTJy4KCL/oq7oP8niamWNAgL/xdcOXHkKtQbl
	cT5QbAuGSQyrTlkufymo1wBjx3Ft1HrYHQ/KCEMVXt8aihEUWMuNNeYf5T4A=
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:1494:b0:4af:aaca:7be3 with SMTP id
 5614622812f47-57f7ade8438mr4398947b6e.12.1796816489151; Wed, 09 Dec 2026
 03:41:29 -0800 (PST)
Date: Wed, 09 Dec 2026 03:41:29 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b193e69.032c4f57.1554a0.0000.GAE@google.com>
Subject: [syzbot] [net?] WARNING in inet_csk_get_port (4)
From: syzbot <syzbot+9e2979f57ea95c9dd682@syzkaller.appspotmail.com>
To: davem@davemloft.net, dsahern@gmail.com, linux-kernel@vger.kernel.org, 
	mmanning@vyatta.att-mail.com, netdev@vger.kernel.org, 
	rshearma@vyatta.att-mail.com, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    305deb54c6c2 net: stmmac: xgmac: do not treat TBU as a TX ..
git tree:       git://git.kernel.org/pub/scm/linux/kernel/git/davem/net.git
console output: https://syzkaller.appspot.com/x/log.txt?x=12d5b831580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=c4b098695335c89f
dashboard link: https://syzkaller.appspot.com/bug?extid=9e2979f57ea95c9dd682
compiler:       Debian clang version 22.1.8 (1~deb13u4), Debian LLD 22.1.8
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=16d5b831580000

The issue was bisected by AI to:

commit 3c82a21f4320c8d54cf6456b27c8d49e5ffb722e
Author: Robert Shearman <rshearma@vyatta.att-mail.com>
Date:   Wed Nov 7 15:36:02 2018 +0000

    net: allow binding socket in a VRF when there's an unbound socket

reasoning:      https://syzkaller.appspot.com/ai_job?id=a344e855-ccb1-4adf-aa07-0c4af6c35e0a

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+9e2979f57ea95c9dd682@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 3c82a21f4320 ("net: allow binding socket in a VRF when there's an unbound socket")

------------[ cut here ]------------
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


---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

syzbot will keep track of this issue. See:
https://goo.gl/tpsmEJ#status for how to communicate with syzbot.
For information about bisection process see: https://goo.gl/tpsmEJ#ai-bisection

If the report is already addressed, let syzbot know by replying with:
#syz fix: exact-commit-title

If you want to overwrite report's subsystems, reply with:
#syz set subsystems: new-subsystem
(See the list of subsystem names on the web dashboard)

If the report is a duplicate of another one, reply with:
#syz dup: exact-subject-of-another-report

If you want to undo deduplication, reply with:
#syz undup
