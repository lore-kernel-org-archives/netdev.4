Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798863644;
	b=dJKn2deo8QN1S3ceHIwoOab/gtXOYLVSIXO7BA5Cu8PD9Lsm82FKyAML/BW3QnIqrQt5
	 x8cZ6f32aWhmEwL7sn1BWYA2YcrAz4yA5HRxysIpntY5DOvYwlB+OaJSLzqKV2lr/zcWv
	 E2HfoJov5RsxUmEsC0z+UdZ+qQTY3VDy3IDQgVxwigu6IjfQhtsg369fkWBMQ5TidoRGF
	 Ip3WonN8iKC+5gaRd6W0I1v2Y/dH+pN9r46gyK3DmwrCab54iN5GZteeT37pN42shLfDM
	 c2kS1DiR4HHSfYaXW10oFf4T31K3/M3Ol4vfYPDogATk0Zm/bcHwrIIQXcd4VeRSrNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798863644;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=2GnlRSGJXDdwzX0FbGi55kIPDpHxqpjBevbU/lATRuk=;
	b=SV6n9dLcJ3n3ngtIcuStoV+5S6HkV5HGjbpxq726YJRwP7SWcmkdLEGvG+urwO4oGPNc
	 dGuz1StRSYG4JO8InybvvdrLL3xyhze3/BWvvqvTKDvmkd8vC/fK3xLYbBq62vC6n4oOQ
	 WyVpyR9r2QRFsytJhnCSKXJKbgJCrq64UzydBpj2TQev1Se+Ho5W64HitF+OK6aMBzLKS
	 09FyU/rj7K1BL38fuW6k+h+1xECFX1fHFErNmv6maahdJ6LyGE6J5hE5uzU+/qAe8XwCf
	 sZCRrnz4h5AcsLnna+QD/4Clf3qROHAL9V+aOq0+XAWWwbREifnmGK6jN75CXLqQe7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.210.80
Received: from mail-ot1-f80.google.com (mail-ot1-f80.google.com [209.85.210.80])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CF4E606A31F
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 04:20:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CF4E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-ot1-f80.google.com with SMTP id 46e09a7af769-86658b5223aso7973483a34.0
        for <netdev@vger.kernel.org>; Fri, 01 Jan 2027 20:20:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798863643; x=1799468443;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2GnlRSGJXDdwzX0FbGi55kIPDpHxqpjBevbU/lATRuk=;
        b=BmbngXbqoVmh3Xr5hxIU/jo3PwxVMQpmJZXHy6HzxeTiVqblSsctd3IE5Z7+EneeCy
         gCTjpGTj0ulbwnXRBMxEnceLeiu2XcRxV8iVW9bqbzkeH79Eof1Ug0QLXSl6JHcjuZOG
         x1wv6jxtGSGME+DHAFmq5a/xUYP23GPBVcwOr6QDgW+2Hs81mP+H9PQvnj7lkBeY4eH+
         ORe/jNHhu9mT7x0+5OjUXtcvArWJ1ZFrHhXG/6zvesdwFm3xlYg3m87QebZEiCQIU7Xo
         V9fVzGICMuLtehRi/l6cqLEFp8Tt13w3ufB1O90ZH9p4OVw2WTWtlf7BCf1BpEPHhd37
         OF7A==
X-Forwarded-Encrypted: i=1; AL+hErHJC98vXjJfD5Wddrm1LlVQofU/EVbFR2XjKvgYVQXHY59rLT9uA9uRh758CPJG7lM2exH4s2o=@vger.kernel.org
X-Gm-Message-State: AB4q+uHygRQgogeu38Kp7/iNwnshATFeNEce5aUzEF8yOjHI5qP2Qs5a
	L++Yg+ZgAAFHpLZR/muYkygDmywRKfL2xvsJbXhGR0Wya0GzUeTa5aXW6qoi+Drk9ZPXYA8Mrwf
	WBQJUiGhv23Qp683+jAU7krSlooIPHE+gJdbjqCW2btkSor4mxqN9FuwoUPU=
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:1207:b0:4d6:9133:cfee with SMTP id
 5614622812f47-5892e28e6f7mr23629796b6e.51.1798863643356; Fri, 01 Jan 2027
 20:20:43 -0800 (PST)
Date: Fri, 01 Jan 2027 20:20:43 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b387b1b.6a70fc7c.20349.00b1.GAE@google.com>
Subject: [syzbot] [tipc?] KMSAN: uninit-value in tipc_node_create
From: syzbot <syzbot+4a6ea4b385bc01f22cfc@syzkaller.appspotmail.com>
To: davem@davemloft.net, edumazet@kernel.org, horms@kernel.org, 
	jmaloy@redhat.com, jon.maloy@ericsson.com, kuba@kernel.org, 
	linux-kernel@vger.kernel.org, netdev@vger.kernel.org, pabeni@redhat.com, 
	syzkaller-bugs@googlegroups.com, tipc-discussion@lists.sourceforge.net, 
	tung.quang.nguyen@est.tech, willemb@google.com, ying.xue@windriver.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    19ccdec18fd3 Merge tag 'for-v7.5' of git://git.kernel.org/..
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git
console output: https://syzkaller.appspot.com/x/log.txt?x=101b6a87580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=460eede322bee63d
dashboard link: https://syzkaller.appspot.com/bug?extid=4a6ea4b385bc01f22cfc
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=14f3a7b5580000

The issue was bisected by AI to:

commit 25b0b9c4e835ffaa65b61c3efe2e28acf84d0259
Author: Jon Maloy <jon.maloy@ericsson.com>
Date:   Thu Mar 22 19:42:51 2018 +0000

    tipc: handle collisions of 32-bit node address hash values

reasoning:      https://syzkaller.appspot.com/ai_job?id=2ac22962-b89a-4514-baa1-55f9691ca0dc

AI-generated root cause summary:
`tipc_msg_validate()` only guarantees a basic TIPC header between `MIN_H_SIZE`
(24) and `MAX_H_SIZE` (60) bytes and `skb->len >= msg_size(hdr) >=
msg_hdr_sz(hdr)`. When processing a `LINK_CONFIG` discovery message,
`tipc_disc_rcv()` (`net/tipc/discover.c`) does not verify that `msg_hdr_sz(hdr)
== MAX_H_SIZE` or that `msg_data_sz(hdr) >= NODE_ID_LEN` (16 bytes).
Consequently, when `TIPC_NODE_ID128` is set in `msg_node_capabilities(hdr)`,
`memcpy(peer_id, msg_node_id(hdr), NODE_ID_LEN)` at `net/tipc/discover.c:223`
reads up to 16 bytes past the end of the received packet data into uninitialized
skb page-fragment padding (or `struct skb_shared_info`). Those out-of-bounds
bytes are propagated through `tipc_node_check_dest()` into `tipc_node_create()`,
stored in `n->peer_id`, and formatted in `tipc_nodeid2string()`
(`net/tipc/addr.c:117`), triggering the KMSAN uninit-value report.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=4a6ea4b385bc01f22cfc

AI patch candidate, your feedback is welcome:
tipc: validate header and payload lengths in tipc_disc_rcv()
https://lore.kernel.org/all/6a43da52-44ea-43d4-b673-ab892ae8ee8e@mail.kernel.org/T/

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+4a6ea4b385bc01f22cfc@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 25b0b9c4e835 ("tipc: handle collisions of 32-bit node address hash values")

tipc: Started in network mode
tipc: Node identity 4, cluster identity 4711
tipc: Node number set to 4
tipc: Enabled bearer <eth:tipc_tap>, priority 10
=====================================================
BUG: KMSAN: uninit-value in tipc_nodeid2string+0x866/0x970 net/tipc/addr.c:117
 tipc_nodeid2string+0x866/0x970 net/tipc/addr.c:117
 tipc_node_create+0xaca/0x3c00 net/tipc/node.c:543
 tipc_node_check_dest+0xb7/0x2080 net/tipc/node.c:1195
 tipc_disc_rcv+0x178f/0x1c80 net/tipc/discover.c:252
 tipc_rcv+0x12e7/0x2770 net/tipc/node.c:2139
 tipc_l2_rcv_msg+0x339/0x4b0 net/tipc/bearer.c:721
 __netif_receive_skb_one_core net/core/dev.c:6504 [inline]
 __netif_receive_skb net/core/dev.c:6617 [inline]
 netif_receive_skb_internal net/core/dev.c:6703 [inline]
 netif_receive_skb+0x430/0x10f0 net/core/dev.c:6762
 tun_rx_batched+0x1e4/0x990 drivers/net/tun.c:1609
 tun_get_user+0x6472/0x7450 drivers/net/tun.c:2116
 tun_chr_write_iter+0x3ef/0x5c0 drivers/net/tun.c:2163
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

Uninit was stored to memory at:
 tipc_nodeid2string+0x85f/0x970 net/tipc/addr.c:117
 tipc_node_create+0xaca/0x3c00 net/tipc/node.c:543
 tipc_node_check_dest+0xb7/0x2080 net/tipc/node.c:1195
 tipc_disc_rcv+0x178f/0x1c80 net/tipc/discover.c:252
 tipc_rcv+0x12e7/0x2770 net/tipc/node.c:2139
 tipc_l2_rcv_msg+0x339/0x4b0 net/tipc/bearer.c:721
 __netif_receive_skb_one_core net/core/dev.c:6504 [inline]
 __netif_receive_skb net/core/dev.c:6617 [inline]
 netif_receive_skb_internal net/core/dev.c:6703 [inline]
 netif_receive_skb+0x430/0x10f0 net/core/dev.c:6762
 tun_rx_batched+0x1e4/0x990 drivers/net/tun.c:1609
 tun_get_user+0x6472/0x7450 drivers/net/tun.c:2116
 tun_chr_write_iter+0x3ef/0x5c0 drivers/net/tun.c:2163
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

Uninit was stored to memory at:
 tipc_disc_rcv+0x49f/0x1c80 net/tipc/discover.c:223
 tipc_rcv+0x12e7/0x2770 net/tipc/node.c:2139
 tipc_l2_rcv_msg+0x339/0x4b0 net/tipc/bearer.c:721
 __netif_receive_skb_one_core net/core/dev.c:6504 [inline]
 __netif_receive_skb net/core/dev.c:6617 [inline]
 netif_receive_skb_internal net/core/dev.c:6703 [inline]
 netif_receive_skb+0x430/0x10f0 net/core/dev.c:6762
 tun_rx_batched+0x1e4/0x990 drivers/net/tun.c:1609
 tun_get_user+0x6472/0x7450 drivers/net/tun.c:2116
 tun_chr_write_iter+0x3ef/0x5c0 drivers/net/tun.c:2163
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

Uninit was created at:
 __alloc_frozen_pages_noprof+0x801/0x1160 mm/page_alloc.c:5606
 alloc_pages_mpol+0x329/0x830 mm/mempolicy.c:2577
 alloc_frozen_pages_noprof mm/mempolicy.c:2648 [inline]
 alloc_pages_noprof+0x131/0x2a0 mm/mempolicy.c:2668
 skb_page_frag_refill+0x326/0x550 net/core/sock.c:3271
 tun_build_skb drivers/net/tun.c:1743 [inline]
 tun_get_user+0x2255/0x7450 drivers/net/tun.c:1897
 tun_chr_write_iter+0x3ef/0x5c0 drivers/net/tun.c:2163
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

CPU: 1 UID: 0 PID: 6155 Comm: syz-executor737 Not tainted syzkaller #0 PREEMPT(lazy) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 12/15/2026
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
