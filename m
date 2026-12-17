Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.73
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506196;
	b=MSHd6UkdHb24HE9LACdA+TrpS/4nMnPZbXZGpU90dx88zigGtlCt1qjXJHQGsD5Zq6iX
	 yjMV0uASHhUiPIU1SJiK+UDU+cOniuI+1ToF5jHPKkgHNkJ/b6Jpgbz7vtN8YDyVG/3JV
	 cLl18KJ8qc8cApd+fHb4V2YagMjQSh1s1+Yy4gO6qQbDrrjtFrSNxk9Dr+wwOS7b7w0Qe
	 KzpkgxuaY3GO8uO6V03/2trhOLyuszaKd1WrCS4+okfhj/lBuVU8m6LwXxuSnlVpLEOMq
	 BoD6ni1T/x0+a04P4sJ+K2wHtj2Bh0LBJd8LK2RZ57sh7nu6NZurxpLEQeDD8Qy4jOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506196;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=ddKviIM7quaAFw0sFSx54s5TbjtqwmVDlVgYsn30spU=;
	b=LyIK0b3IBHqjJFC06OGtoFMrDjmdqBbIt4jCZZhU7PKLLQTBwJGWLj307/eIKzOJfxfC
	 SmoEZAfUAuGpj9GhUBp5JTQjLHCJdYgW+BGeSrO6A/oMafDGeDSPKukTf3KgmEKpnZAGE
	 eeQWPRWpVRwOzrggZUafiCuQcFqgxbhR6NQTNLpo9pufUry74kSyUmzwDXTZfCIzLCF2n
	 PM4iLkops6fwDnhoCisy8eh4QZNKXGRVQP/UF91DMZYjp7foZWHuUVgYSSjUtvJtgkK0l
	 ZcwpdVpQbKlXXFJUSU0DHJzNN3CqDaf6lSPoI6ckC5vQN4XQAmER7gNQ24shrUEEMAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.73
Received: from mail-oa2-f9.google.com (mail-oa2-f9.google.com [74.125.231.73])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FC12606A32D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 11:16:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FC12606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oa2-f9.google.com with SMTP id 586e51a60fabf-4abbe52a747so236653fac.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 03:16:35 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797506195; x=1798110995;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ddKviIM7quaAFw0sFSx54s5TbjtqwmVDlVgYsn30spU=;
        b=fI2AqBTQtntmKxKPuBGM1ByN2QCA+gIczNJkOm3T/RTfzPHfyaIedYASoKqDROYfoF
         4yX87pSTFThffPSdCw5j2irvg5phfGNl7Ry5YCSPmvAZyzOSzh8wqmE92AE0T0JbAMO/
         reXWWxiYwfqjlKBsgSjKiZYyN+Bimy9Lsr08u7lB4eLurFVkqkAAZLsiFs9qwzi7qCur
         58uBGHStPzrzUCS9e2Suvx/2YN0R5S0j+nMRfI/DlSitf/kAw5XDB/cDZm9BkIZNKMVs
         FaeljsNifl2zFPXFJAxpqhB+o0RXn5TJZidRiBquwy4GQOz71zlgNIH/0nVGCOt4/Eat
         R1NA==
X-Forwarded-Encrypted: i=1; AL+hErGTko6r6l/phtwk0kYQMg4niZYDv91kakLP7D/0QWk8kV6FD83IW3zAenFS/BGKbU09nXR6zEo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLqWLz45o7d9nGwU+E87OGiwGkafVOOBnQquO+i7bnpxdPVhV2
	iUH9FN+55rghtoi+BN5Ovu2n1bqMIWNLASglOXrtM9C13/AS1yoJ7P1MpmeVu1i1l/5PNY/DVf4
	jv5gX+Hm9eTbbqNqcqHB/SXn2k+Ay0XZlhs4CUuKr+4DeBAdARxylTJz0R1Y=
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:1495:b0:580:4fb8:28db with SMTP id
 5614622812f47-58271d2a655mr792116b6e.49.1797506195172; Thu, 17 Dec 2026
 03:16:35 -0800 (PST)
Date: Thu, 17 Dec 2026 03:16:35 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b23c493.24c498d1.e8363.000a.GAE@google.com>
Subject: [syzbot] [rdma?] memory leak in inet6_create (4)
From: syzbot <syzbot+80e8d5d60759b3ec53a6@syzkaller.appspotmail.com>
To: davem@davemloft.net, dsahern@kernel.org, edumazet@kernel.org, 
	fmancera@suse.de, horms@kernel.org, kuba@kernel.org, kuniyu@google.com, 
	leon@kernel.org, linux-kernel@vger.kernel.org, linux-rdma@vger.kernel.org, 
	netdev@vger.kernel.org, pabeni@redhat.com, syzkaller-bugs@googlegroups.com, 
	willemb@google.com, yanjun.zhu@linux.dev
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    741be8d29b7e Merge tag 'for_linus' of git://git.kernel.org..
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=1167336d580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=c3c9cea54f5b25da
dashboard link: https://syzkaller.appspot.com/bug?extid=80e8d5d60759b3ec53a6
compiler:       gcc (Debian 14.2.0-19) 14.2.0, GNU ld (GNU Binutils for Debian) 2.44
syz repro:      https://syzkaller.appspot.com/x/repro.syz?x=1382e111580000

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/13897f7d3e4d/disk-741be8d2.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/32941ac9a92e/vmlinux-741be8d2.xz
kernel image: https://storage.googleapis.com/syzbot-assets/5b56bee71676/bzImage-741be8d2.xz

The issue was bisected by AI to:

commit f1327abd6abed031ae4146825c6b28bdd1456474
Author: Zhu Yanjun <yanjun.zhu@linux.dev>
Date:   Fri Mar 13 02:30:57 2026 +0000

    RDMA/rxe: Support RDMA link creation and destruction per net namespace

reasoning:      https://syzkaller.appspot.com/ai_job?id=cd8a2453-39bb-446d-aba9-9c180b9782c5

AI-generated root cause summary:
Soft-RoCE (RXE) leaks per-netns IPv4/IPv6 UDP tunnel sockets (and their attached
LSM blobs and udp_prod_queue allocations) due to two defects in socket lifecycle
management. First, rxe_newlink() in drivers/infiniband/sw/rxe/rxe.c calls
rxe_net_init() before rxe_net_add(), but returns directly without releasing or
putting the per-netns sockets if rxe_net_add() fails. Second, SK_REF_FOR_TUNNEL
in drivers/infiniband/sw/rxe/rxe_net.c is defined as 2 instead of 1
(udp_sock_create() initializes sk->sk_refcnt to 1), so when two references exist
and rxe_sock_put() runs, it prematurely clears the per-netns socket pointer and
calls udp_tunnel_sock_release(), dropping sk_refcnt from 2 to 1 and leaving the
socket permanently unreferenced and unfreed.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=80e8d5d60759b3ec53a6

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+80e8d5d60759b3ec53a6@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: f1327abd6abe ("RDMA/rxe: Support RDMA link creation and destruction per net namespace")

BUG: memory leak
unreferenced object 0xffff88810a046600 (size 1536):
  comm "syz.0.17", pid 6031, jiffies 4294950481
  hex dump (first 32 bytes):
    00 00 00 00 00 00 00 00 b7 12 2c 0b 00 00 00 00  ..........,.....
    0a 00 07 20 00 00 00 00 00 00 00 00 00 00 00 00  ... ............
  backtrace (crc 132c15c4):
    kmemleak_alloc_recursive include/linux/kmemleak.h:44 [inline]
    slab_post_alloc_hook mm/slub.c:4733 [inline]
    slab_alloc_node mm/slub.c:5033 [inline]
    kmem_cache_alloc_noprof+0x35b/0x3e0 mm/slub.c:5047
    sk_prot_alloc+0x3e/0x1b0 net/core/sock.c:2277
    sk_alloc+0x36/0x3e0 net/core/sock.c:2339
    inet6_create net/ipv6/af_inet6.c:178 [inline]
    inet6_create+0x163/0x540 net/ipv6/af_inet6.c:105
    __sock_create+0x1a9/0x2d0 net/socket.c:1677
    udp_sock_create6+0x6b/0x300 net/ipv6/ip6_udp_tunnel.c:24
    udp_sock_create include/net/udp_tunnel.h:66 [inline]
    rxe_setup_udp_tunnel.constprop.0+0x11a/0x130 drivers/infiniband/sw/rxe/rxe_net.c:277
    rxe_net_ipv6_init drivers/infiniband/sw/rxe/rxe_net.c:848 [inline]
    rxe_net_init+0x162/0x210 drivers/infiniband/sw/rxe/rxe_net.c:895
    rxe_newlink+0x52/0x140 drivers/infiniband/sw/rxe/rxe.c:239
    nldev_newlink+0x26f/0x3e0 drivers/infiniband/core/nldev.c:1860
    rdma_nl_rcv_msg+0x1ad/0x2d0 drivers/infiniband/core/netlink.c:195
    rdma_nl_rcv_skb.constprop.0.isra.0+0x175/0x1f0 drivers/infiniband/core/netlink.c:239
    netlink_unicast_kernel net/netlink/af_netlink.c:1342 [inline]
    netlink_unicast+0x3e0/0x530 net/netlink/af_netlink.c:1368
    netlink_sendmsg+0x36f/0x710 net/netlink/af_netlink.c:1927
    sock_sendmsg_nosec net/socket.c:798 [inline]
    __sock_sendmsg net/socket.c:816 [inline]
    ____sys_sendmsg+0x54a/0x580 net/socket.c:2711
    ___sys_sendmsg+0x12c/0x160 net/socket.c:2768

BUG: memory leak
unreferenced object 0xffff8881276104c0 (size 32):
  comm "syz.0.17", pid 6031, jiffies 4294950481
  hex dump (first 32 bytes):
    f8 a4 0a 00 81 88 ff ff 00 00 00 00 00 00 00 00  ................
    00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  ................
  backtrace (crc 9c2d16df):
    kmemleak_alloc_recursive include/linux/kmemleak.h:44 [inline]
    slab_post_alloc_hook mm/slub.c:4733 [inline]
    slab_alloc_node mm/slub.c:5033 [inline]
    __do_kmalloc_node mm/slub.c:5530 [inline]
    __kmalloc_noprof+0x3ce/0x510 mm/slub.c:5556
    _kmalloc_noprof include/linux/slab.h:995 [inline]
    _kzalloc_noprof include/linux/slab.h:1312 [inline]
    lsm_blob_alloc+0x4d/0x80 security/security.c:219
    lsm_sock_alloc security/security.c:4565 [inline]
    security_sk_alloc+0x2d/0x290 security/security.c:4581
    sk_prot_alloc+0x8f/0x1b0 net/core/sock.c:2286
    sk_alloc+0x36/0x3e0 net/core/sock.c:2339
    inet6_create net/ipv6/af_inet6.c:178 [inline]
    inet6_create+0x163/0x540 net/ipv6/af_inet6.c:105
    __sock_create+0x1a9/0x2d0 net/socket.c:1677
    udp_sock_create6+0x6b/0x300 net/ipv6/ip6_udp_tunnel.c:24
    udp_sock_create include/net/udp_tunnel.h:66 [inline]
    rxe_setup_udp_tunnel.constprop.0+0x11a/0x130 drivers/infiniband/sw/rxe/rxe_net.c:277
    rxe_net_ipv6_init drivers/infiniband/sw/rxe/rxe_net.c:848 [inline]
    rxe_net_init+0x162/0x210 drivers/infiniband/sw/rxe/rxe_net.c:895
    rxe_newlink+0x52/0x140 drivers/infiniband/sw/rxe/rxe.c:239
    nldev_newlink+0x26f/0x3e0 drivers/infiniband/core/nldev.c:1860
    rdma_nl_rcv_msg+0x1ad/0x2d0 drivers/infiniband/core/netlink.c:195
    rdma_nl_rcv_skb.constprop.0.isra.0+0x175/0x1f0 drivers/infiniband/core/netlink.c:239
    netlink_unicast_kernel net/netlink/af_netlink.c:1342 [inline]
    netlink_unicast+0x3e0/0x530 net/netlink/af_netlink.c:1368
    netlink_sendmsg+0x36f/0x710 net/netlink/af_netlink.c:1927

BUG: memory leak
unreferenced object 0xffff888111ed7480 (size 128):
  comm "syz.0.17", pid 6031, jiffies 4294950481
  hex dump (first 32 bytes):
    00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  ................
    00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  ................
  backtrace (crc 0):
    kmemleak_alloc_recursive include/linux/kmemleak.h:44 [inline]
    slab_post_alloc_hook mm/slub.c:4733 [inline]
    slab_alloc_node mm/slub.c:5033 [inline]
    __do_kmalloc_node mm/slub.c:5530 [inline]
    __kmalloc_noprof+0x3ce/0x510 mm/slub.c:5556
    _kmalloc_noprof include/linux/slab.h:995 [inline]
    _kzalloc_noprof include/linux/slab.h:1312 [inline]
    udp_lib_init_sock include/net/udp.h:295 [inline]
    udpv6_init_sock+0x88/0x120 net/ipv6/udp.c:70
    inet6_create net/ipv6/af_inet6.c:244 [inline]
    inet6_create+0x377/0x540 net/ipv6/af_inet6.c:105
    __sock_create+0x1a9/0x2d0 net/socket.c:1677
    udp_sock_create6+0x6b/0x300 net/ipv6/ip6_udp_tunnel.c:24
    udp_sock_create include/net/udp_tunnel.h:66 [inline]
    rxe_setup_udp_tunnel.constprop.0+0x11a/0x130 drivers/infiniband/sw/rxe/rxe_net.c:277
    rxe_net_ipv6_init drivers/infiniband/sw/rxe/rxe_net.c:848 [inline]
    rxe_net_init+0x162/0x210 drivers/infiniband/sw/rxe/rxe_net.c:895
    rxe_newlink+0x52/0x140 drivers/infiniband/sw/rxe/rxe.c:239
    nldev_newlink+0x26f/0x3e0 drivers/infiniband/core/nldev.c:1860
    rdma_nl_rcv_msg+0x1ad/0x2d0 drivers/infiniband/core/netlink.c:195
    rdma_nl_rcv_skb.constprop.0.isra.0+0x175/0x1f0 drivers/infiniband/core/netlink.c:239
    netlink_unicast_kernel net/netlink/af_netlink.c:1342 [inline]
    netlink_unicast+0x3e0/0x530 net/netlink/af_netlink.c:1368
    netlink_sendmsg+0x36f/0x710 net/netlink/af_netlink.c:1927
    sock_sendmsg_nosec net/socket.c:798 [inline]
    __sock_sendmsg net/socket.c:816 [inline]
    ____sys_sendmsg+0x54a/0x580 net/socket.c:2711
    ___sys_sendmsg+0x12c/0x160 net/socket.c:2768
    __sys_sendmsg+0xd5/0x150 net/socket.c:2800

BUG: memory leak
unreferenced object 0xffff88810a0db700 (size 1408):
  comm "syz.2.19", pid 6054, jiffies 4294950499
  hex dump (first 32 bytes):
    00 00 00 00 00 00 00 00 b7 12 17 7a 00 00 00 00  ...........z....
    02 00 07 00 00 00 00 00 00 00 00 00 00 00 00 00  ................
  backtrace (crc 615e9db5):
    kmemleak_alloc_recursive include/linux/kmemleak.h:44 [inline]
    slab_post_alloc_hook mm/slub.c:4733 [inline]
    slab_alloc_node mm/slub.c:5033 [inline]
    kmem_cache_alloc_noprof+0x35b/0x3e0 mm/slub.c:5047
    sk_prot_alloc+0x3e/0x1b0 net/core/sock.c:2277
    sk_alloc+0x36/0x3e0 net/core/sock.c:2339
    inet_create net/ipv4/af_inet.c:334 [inline]
    inet_create+0x168/0x4b0 net/ipv4/af_inet.c:260
    __sock_create+0x1a9/0x2d0 net/socket.c:1677
    udp_sock_create4+0x5a/0x1e0 net/ipv4/udp_tunnel_core.c:19
    udp_sock_create include/net/udp_tunnel.h:63 [inline]
    rxe_setup_udp_tunnel.constprop.0+0x86/0x130 drivers/infiniband/sw/rxe/rxe_net.c:277
    rxe_net_ipv4_init drivers/infiniband/sw/rxe/rxe_net.c:826 [inline]
    rxe_net_init+0x11b/0x210 drivers/infiniband/sw/rxe/rxe_net.c:891
    rxe_newlink+0x52/0x140 drivers/infiniband/sw/rxe/rxe.c:239
    nldev_newlink+0x26f/0x3e0 drivers/infiniband/core/nldev.c:1860
    rdma_nl_rcv_msg+0x1ad/0x2d0 drivers/infiniband/core/netlink.c:195
    rdma_nl_rcv_skb.constprop.0.isra.0+0x175/0x1f0 drivers/infiniband/core/netlink.c:239
    netlink_unicast_kernel net/netlink/af_netlink.c:1342 [inline]
    netlink_unicast+0x3e0/0x530 net/netlink/af_netlink.c:1368
    netlink_sendmsg+0x36f/0x710 net/netlink/af_netlink.c:1927
    sock_sendmsg_nosec net/socket.c:798 [inline]
    __sock_sendmsg net/socket.c:816 [inline]
    ____sys_sendmsg+0x54a/0x580 net/socket.c:2711
    ___sys_sendmsg+0x12c/0x160 net/socket.c:2768

connection error: failed to recv *flatrpc.ExecutorMessageRawT: EOF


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
