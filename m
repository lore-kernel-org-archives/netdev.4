Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798642361;
	b=WoLv8EPlhwAkNXENmyPKIXlHvLlv3M0vMR6sHbO/HaXZlCe5I0TZVSND8pJ+tOPQpkNW
	 q+YZYzYoPKc3fR6SzWyVqettyK/TKEDsXMj6KJizyC0Q1rPzyfxvTP+tR3ojkZq1aCfbe
	 w8FgbBO9EkamFmAoxNe3hI04JCu+zHdokGTGf+31qKx8D5pUcD/kmWKLosp94LIyLoYU+
	 igPt0vEHJg3uRSkNbXn/gohYN3Hx8zC5orxQK/z3VRlUkxTmN6jFRarJ5vxUdOfswf/oj
	 +dXbHlJ2XwLItLS95uKRJ1qKS5cTe5L9A9fj4dGw+mkNkithI9Zq0TEFVE7qX7XjOSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798642361;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=LJkOefu9p1zp73Oa0+VxL9kQG+mS6/Yw6jfAF4VcN0s=;
	b=UFseBfJVrNpILKSCV7dvrfFF55JvMN3wITAle8W7Onh1LXLSmyej6LlsGUsEC5nP3TJ+
	 BBrVG1mDj1kpcgG/0H90446vfFHSL4U022oLlVEwFj6vi78koC8BgDuU7g2tl4Wgv7bs5
	 R4BUERQ+m8MZitcUnV2Rc07chPRgasbtrZk1Odv7W2xd5jDWoVxquTHjqLdLGpa8163j7
	 ZxpqRReJkn+boLb8G2iruavDVUIiGax7SUrEahHeE2jmh6AkqdA3gkg/ltea9LYsXmPav
	 nI1hk8861s1EndqH5nNrQ81Hjf00ycQBnns0PJnWpWSi+W+JpId+EupF8yJxXKXKz6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.136
Received: from mail-oo2-f8.google.com (mail-oo2-f8.google.com [74.125.231.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 585F3606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 14:52:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 585F3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oo2-f8.google.com with SMTP id 46e09a7af769-86653f6990fso2809804a34.0
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 06:52:41 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798642360; x=1799247160;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LJkOefu9p1zp73Oa0+VxL9kQG+mS6/Yw6jfAF4VcN0s=;
        b=ffGdML0IKRdbR9IgV0XdPpvzZEjgZmwlYcPmY7HnKqzSFQZGw9cAYKEZZDwXpwbRqk
         qzSKA6+MIZ0BIbwbh1XTIFiI5e+Ym77yMOCQWdOFFFUpln/C3LxOvPKM/j8yCSGzJKb+
         yG7DSYljNpAR2vuRoRoCJaogm2mVF/PUODlR+47WmXdTEejb0PXyZmbvyUHs7ZOMPWb4
         JPknzuqu3n18hKRRk8CpYE07dDoXUgkLgHqE63hO18y5uxdV1FlfGl9Nj65i398W3c/B
         walq2l5dchkC043L9pqXo/RzfmA8tW5Rm7FN7cIkHF2twvvbe3gkhySc1NSaQJH1iQCf
         IByA==
X-Forwarded-Encrypted: i=1; AL+hErEWKaQQcX0TLbNw1AICf2AyZvUizjmUrg7LSTdTH7gJbx6pKAlyYHJcJHF9u5oQqjMXU1sM1d4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEw3wdDyzK/HqrxnJNofNYSYbUx5Nol9gwWjZtuw4LdUEhN9vqX
	X7BzfZ8HRdLpr20mC63GHndwtt1C7EJLNm86KIdNy0Qsgw0qbzu/9jQ/e2e02MlSBYXR+T3R6ZE
	YsF5aTYzgpC2JLnvfW+xamdqUQSNtlnIPmsFqbY8n3Zn/L1/GWUFeLSsXPms=
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:6616:b0:4ec:d521:9124 with SMTP id
 5614622812f47-589a2d46e61mr21320537b6e.30.1798642360449; Wed, 30 Dec 2026
 06:52:40 -0800 (PST)
Date: Wed, 30 Dec 2026 06:52:40 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b351ab8.6a70fc7c.20349.0009.GAE@google.com>
Subject: [syzbot] [afs?] KMSAN: uninit-value in udpv6_sendmsg
From: syzbot <syzbot+39a4cf8e90e1613a1b8a@syzkaller.appspotmail.com>
To: davem@davemloft.net, dhowells@redhat.com, edumazet@kernel.org, 
	horms@kernel.org, kuba@kernel.org, linux-afs@lists.infradead.org, 
	linux-kernel@vger.kernel.org, netdev@vger.kernel.org, pabeni@redhat.com, 
	syzkaller-bugs@googlegroups.com, willemdebruijn.kernel@gmail.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    a79543c10b20 Merge tag 'gfs2-for-7.5' of git://git.kernel...
git tree:       upstream
console+strace: https://syzkaller.appspot.com/x/log.txt?x=1457da87580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=460eede322bee63d
dashboard link: https://syzkaller.appspot.com/bug?extid=39a4cf8e90e1613a1b8a
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
syz repro:      https://syzkaller.appspot.com/x/repro.syz?x=17af5fbb580000
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=1726ea87580000

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/dc93d7dc8743/disk-a79543c1.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/e63cc7dc2670/vmlinux-a79543c1.xz
kernel image: https://storage.googleapis.com/syzbot-assets/28639e7c025c/bzImage-a79543c1.xz

The issue was bisected by AI to:

commit 72904d7b9bfbf2dd146254edea93958bc35bbbfe
Author: David Howells <dhowells@redhat.com>
Date:   Thu Oct 19 11:55:11 2023 +0000

    rxrpc, afs: Allow afs to pin rxrpc_peer objects

reasoning:      https://syzkaller.appspot.com/ai_job?id=de8e928f-09ee-4df7-bda9-cdf14d44d47f

AI-generated root cause summary:
`afs_merge_fs_addr6()` (and similarly `afs_merge_fs_addr4()`) in
`fs/afs/addr_list.c` allocates `struct sockaddr_rxrpc srx` on the stack without
zero-initializing it, leaving `srx_service`, `transport.sin6.sin6_flowinfo`, and
`transport.sin6.sin6_scope_id` (and IPv4 padding) uninitialized.
`rxrpc_create_peer()` copies the entire `srx` struct into `peer->srx` via
`memcpy()`, propagating the uninitialized bytes into the heap-allocated
`rxrpc_peer` object. When `rxrpc_peer_keepalive_worker()` later transmits a
keepalive via `rxrpc_send_keepalive()` -> `do_udp_sendmsg()` ->
`udpv6_sendmsg()`, `udpv6_sendmsg()` reads the uninitialized
`sin6->sin6_scope_id` at `net/ipv6/udp.c:1598` to decide whether to set
`fl6->flowi6_oif`.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=39a4cf8e90e1613a1b8a

AI patch candidate, your feedback is welcome:
afs: Zero-initialize sockaddr_rxrpc in afs_merge_fs_addr{4,6}()
https://lore.kernel.org/all/b75bedaf-086a-4150-b5a3-9669e5ed886d@mail.kernel.org/T/

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+39a4cf8e90e1613a1b8a@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 72904d7b9bfb ("rxrpc, afs: Allow afs to pin rxrpc_peer objects")

=====================================================
BUG: KMSAN: uninit-value in udpv6_sendmsg+0x24b1/0x3ed0 net/ipv6/udp.c:1598
 udpv6_sendmsg+0x24b1/0x3ed0 net/ipv6/udp.c:1598
 do_udp_sendmsg net/rxrpc/output.c:30 [inline]
 rxrpc_send_keepalive+0x3dd/0x9d0 net/rxrpc/output.c:916
 rxrpc_peer_keepalive_dispatch net/rxrpc/peer_event.c:290 [inline]
 rxrpc_peer_keepalive_worker+0xe0c/0x1bc0 net/rxrpc/peer_event.c:356
 process_one_work kernel/workqueue.c:3522 [inline]
 process_scheduled_works+0xed0/0x1f00 kernel/workqueue.c:3606
 worker_thread+0xee0/0x1580 kernel/workqueue.c:3687
 kthread+0x54b/0x600 kernel/kthread.c:436
 ret_from_fork+0x202/0x8c0 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

Uninit was stored to memory at:
 rxrpc_create_peer net/rxrpc/peer_object.c:299 [inline]
 rxrpc_lookup_peer+0x489/0x1140 net/rxrpc/peer_object.c:358
 rxrpc_kernel_lookup_peer+0xf4/0x1c0 net/rxrpc/af_rxrpc.c:285
 afs_merge_fs_addr6+0x1c7/0x6c0 fs/afs/addr_list.c:344
 afs_parse_text_addrs+0x1127/0x1640 fs/afs/addr_list.c:222
 afs_alloc_cell fs/afs/cell.c:181 [inline]
 afs_lookup_cell+0xff2/0x2910 fs/afs/cell.c:273
 afs_proc_cells_write+0x4de/0x700 fs/afs/proc.c:125
 proc_simple_write+0xd2/0x1c0 fs/proc/generic.c:1120
 pde_write_buf fs/proc/inode.c:520 [inline]
 proc_reg_write_iter+0x7b6/0xab0 fs/proc/inode.c:531
 new_sync_write fs/read_write.c:580 [inline]
 vfs_write+0xbbf/0x15a0 fs/read_write.c:672
 ksys_write+0x1da/0x470 fs/read_write.c:724
 __do_sys_write fs/read_write.c:735 [inline]
 __se_sys_write fs/read_write.c:732 [inline]
 __x64_sys_write+0x97/0xf0 fs/read_write.c:732
 x64_sys_call+0x19ce/0x3350 arch/x86/include/generated/asm/syscalls_64.h:2
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x12b/0x360 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

Local variable srx created at:
 afs_merge_fs_addr6+0x4b/0x6c0 fs/afs/addr_list.c:330
 afs_parse_text_addrs+0x1127/0x1640 fs/afs/addr_list.c:222

CPU: 1 UID: 0 PID: 4896 Comm: kworker/u9:1 Not tainted syzkaller #0 PREEMPT(lazy) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 12/15/2026
Workqueue: krxrpcd rxrpc_peer_keepalive_worker
=====================================================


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
