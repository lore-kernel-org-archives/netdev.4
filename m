Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647199;
	b=WM+MzmJhzbHq8UdD6ESygZJB2xgET3vYJXmrNWVgKRfoi/0wiDksf1ktDvz8oVAkARZj
	 KHzHfwqOCYXGQmePrVSqjtHepjJeevBTui5raxSuRCdPXpd/sdADBg8UKRbc+z/vNNXIe
	 qrxWhumYyZ4/mf6+LIX5Vvgh+q8BC4LOIXiJaj+n0wnhnqprqmWyAkEy0by55LnHmM2Zp
	 9skJGAod1QK9OFhChaYjUy+x/je2cc2gICmjqqtRFqADfLElhasCI+uVLI6HLQ2Wq0PAw
	 DquOwddlXVliY9LkAc20/woA027xBlU7lYlvzcuCHhk4hqxxgpKVIxMri06geTw6BLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647199;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=TYB65tLz73IJ2Kx50d0TV9ZcLJrUeMoDpea86np0X+k=;
	b=gSKwQlGrnXw442wqicL5RaG7amZhipt+EEGs301TZqi/u9COfQV/+KtcAA7306ff53G9
	 ish+OeFr+cFRBfyXW4GdKS/fMYnHbb9dZ03uWAM7nOrS4HjXx5vWUYOMS8oFey5ZlAhVL
	 umii9E9EfLRqwgLOGipXeW4soTuWVawWshAzSNP1tjNJyhRN36yiBby/eNXvd+cIVrl3R
	 apg3SwnK6C3HMFvIMBs8mmQ7PR55M3xPxy3b5qZ119+uZuyu5tA8ifoDUQUWVA9dXMjtL
	 e7rvpIOrecdihxkV/Ixv7Sd/d3ksu0WIaIi0B6XyGFjyvxlSju6FOeTNCyRnOHrp/Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B8C4606A322
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 12:39:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B8C4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-57ce46ad0c1so4412602b6e.2
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 04:39:59 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796647198; x=1797251998;
        h=content-type:cc:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=TYB65tLz73IJ2Kx50d0TV9ZcLJrUeMoDpea86np0X+k=;
        b=Dpxc8nJe6/OLjzqCg6NVt0hS2bEBLsQG+gEhoe8RQ8BEwJ0urBfx6SFF39DP32AqGv
         o3hWRpjEzgpsENNrj4PTjBQzju9MSDEqGfjxuzJdnVUgKbWVNPadbtTEKE1pJ53vrJYi
         6zehx4HKt5p4ZqebzGct8MiM2mcRTzCiqNjtSUUZD2vpnCpYlnpJFEIOoawEOtGJ2DAq
         jqKlksL44+MzJr2xd1xq1XRIUYbAzdkI66JC/EVXibmO9bleail7rIWIAhDfIxX6qoRB
         oixAJZvxkBTgLn6k19iqMsAfQXSTzaO5B05UkoxyEKWuMWOPUY4ASBS1MjAbzZXtZZnk
         +dNA==
X-Forwarded-Encrypted: i=1; AL+hErFxlnt8jMpi3py81Qwr78mSgKD3sZiArrjOYGLJ5Rd/mc89TQjyz4xt4xuB8HRRrJniuS7zazA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEbcR7+wxP8Sk4gmoJaBQwcTYaEo3mSnkmuwIbOVeUtfjPUdwPd
	2Cb18yABNCGUj28rtg1OR+B7bGbsA/0Ogkq1EdyttA0AZOO4ga7vXmrrmUkXBwMDZOM9I/OLjJH
	P4q/cUBwASQgqAVZMZwgGFhce2rDcuMJFLvgrJBS5FIwZ/SQdQpaWIizYzVM=
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:5091:b0:4ef:2584:78a3 with SMTP id
 5614622812f47-57f207f5bb3mr9336587b6e.52.1796647198721; Mon, 07 Dec 2026
 04:39:58 -0800 (PST)
Date: Mon, 07 Dec 2026 04:39:58 -0800
In-Reply-To: <20261201075058.64049-1-alex000young@gmail.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b16a91e.7375a9b9.1d867b.110c.GAE@google.com>
Subject: [syzbot ci] Re: net/sched: cls_u32: fix hnode UAF in u32_change
From: syzbot ci <syzbot+ci1bcb264438a12aa1@syzkaller.appspotmail.com>
To: alex000young@gmail.com, davem@davemloft.net, edumazet@kernel.org, 
	jhs@mojatatu.com, jiri@resnulli.us, kuba@kernel.org, netdev@vger.kernel.org, 
	pabeni@redhat.com, willemb@google.com
Cc: syzbot@lists.linux.dev, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

syzbot ci has tested the following series

[v1] net/sched: cls_u32: fix hnode UAF in u32_change
https://lore.kernel.org/all/20261201075058.64049-1-alex000young@gmail.com
* [PATCH net] net/sched: cls_u32: fix hnode UAF in u32_change

and found the following issue:
WARNING: refcount bug in u32_change

Full report is available here:
https://ci.syzbot.org/series/1b653b63-c59b-4f41-9eb9-1fcdd4fb1cc4

***

WARNING: refcount bug in u32_change

tree:      net
URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/netdev/net.git
base:      229a3df3965f65d673a40b89433518812091eee5
arch:      amd64
compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
config:    https://ci.syzbot.org/builds/83abc2fb-6cd9-45ff-9b1e-8a87d34f7326/config
syz repro: https://ci.syzbot.org/findings/d85e6c64-1a47-4938-b47f-50940dab463b/syz_repro

------------[ cut here ]------------
refcount_t: decrement hit 0; leaking memory.
WARNING: lib/refcount.c:40 at refcount_warn_saturate+0x82/0x110 lib/refcount.c:40, CPU#0: syz.1.18/5850
Modules linked in:
CPU: 0 UID: 0 PID: 5850 Comm: syz.1.18 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.16.2-1 04/01/2014
RIP: 0010:refcount_warn_saturate+0x82/0x110 lib/refcount.c:40
Code: 30 83 fb 01 75 48 e8 cd 4d d7 fc 48 8d 3d 16 69 d7 0c 67 48 0f b9 3a eb 46 83 fb 04 75 26 e8 b5 4d d7 fc 48 8d 3d 0e 69 d7 0c <67> 48 0f b9 3a eb 2e e8 a2 4d d7 fc 48 8d 3d 0b 69 d7 0c 67 48 0f
RSP: 0018:ffffc90003aff0a8 EFLAGS: 00010293
RAX: ffffffff84f201fb RBX: 0000000000000004 RCX: ffff888170318000
RDX: 0000000000000000 RSI: ffffffff909a1580 RDI: ffffffff91c96b10
RBP: ffffc90003aff298 R08: ffff888170318000 R09: 0000000000000005
R10: 0000000000000004 R11: 0000000000000000 R12: 0000000000000000
R13: ffff88801345e310 R14: ffff88801345e310 R15: 0000000000000000
FS:  00007fa907efb6c0(0000) GS:ffff88818bdf2000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 00007fa907efaff8 CR3: 000000010dd56000 CR4: 00000000000006f0
Call Trace:
 <TASK>
 u32_change+0x1d79/0x2900 net/sched/cls_u32.c:1240
 tc_new_tfilter+0x1324/0x1900 net/sched/cls_api.c:2468
 rtnetlink_rcv_msg+0x802/0xc00 net/core/rtnetlink.c:7169
 netlink_rcv_skb+0x226/0x4a0 net/netlink/af_netlink.c:2591
 netlink_unicast_kernel net/netlink/af_netlink.c:1342 [inline]
 netlink_unicast+0x8ef/0xa80 net/netlink/af_netlink.c:1368
 netlink_sendmsg+0x7f0/0xb20 net/netlink/af_netlink.c:1927
 sock_sendmsg_nosec+0x14e/0x190 net/socket.c:800
 __sock_sendmsg net/socket.c:818 [inline]
 ____sys_sendmsg+0x49f/0x790 net/socket.c:2713
 ___sys_sendmsg+0x2f8/0x3d0 net/socket.c:2770
 __sys_sendmsg net/socket.c:2802 [inline]
 __do_sys_sendmsg net/socket.c:2807 [inline]
 __se_sys_sendmsg net/socket.c:2805 [inline]
 __x64_sys_sendmsg+0x1b1/0x290 net/socket.c:2805
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7fa906fa9b59
Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
RSP: 002b:00007fa907efb028 EFLAGS: 00000246 ORIG_RAX: 000000000000002e
RAX: ffffffffffffffda RBX: 00007fa907235fa0 RCX: 00007fa906fa9b59
RDX: 0000000000000000 RSI: 0000200000000300 RDI: 0000000000000006
RBP: 00007fa90703a18b R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000000
R13: 00007fa907236038 R14: 00007fa907235fa0 R15: 00007ffccb7d3178
 </TASK>
----------------
Code disassembly (best guess):
   0:	30 83 fb 01 75 48    	xor    %al,0x487501fb(%rbx)
   6:	e8 cd 4d d7 fc       	call   0xfcd74dd8
   b:	48 8d 3d 16 69 d7 0c 	lea    0xcd76916(%rip),%rdi        # 0xcd76928
  12:	67 48 0f b9 3a       	ud1    (%edx),%rdi
  17:	eb 46                	jmp    0x5f
  19:	83 fb 04             	cmp    $0x4,%ebx
  1c:	75 26                	jne    0x44
  1e:	e8 b5 4d d7 fc       	call   0xfcd74dd8
  23:	48 8d 3d 0e 69 d7 0c 	lea    0xcd7690e(%rip),%rdi        # 0xcd76938
* 2a:	67 48 0f b9 3a       	ud1    (%edx),%rdi <-- trapping instruction
  2f:	eb 2e                	jmp    0x5f
  31:	e8 a2 4d d7 fc       	call   0xfcd74dd8
  36:	48 8d 3d 0b 69 d7 0c 	lea    0xcd7690b(%rip),%rdi        # 0xcd76948
  3d:	67                   	addr32
  3e:	48                   	rex.W
  3f:	0f                   	.byte 0xf


***

If these findings have caused you to resend the series or submit a
separate fix, please add the following tag to your commit message:
  Tested-by: syzbot@syzkaller.appspotmail.com

---
This report is generated by a bot. It may contain errors.
syzbot ci engineers can be reached at syzkaller@googlegroups.com.
