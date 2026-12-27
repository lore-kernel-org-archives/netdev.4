Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798360426;
	b=rpG15QKzKBj5qmjy3EOyzh9B/kYPNUH+JmxSI2/OvMdNTQkahDwlBUebffLfr/2H37Iz
	 gF8+3u39IWVl8QBPfcDlNDOQE0f4QG/0kf9enBMafPgSmFQ+GQNOdj8SM4g4rjMdfjJFN
	 T2sZ7I935lSQnZPGimJ75IeZtYkIY6KPOOyvEmCEDw1HSQAn5r2wI/NMAeYaZHCMISIbZ
	 IAV5jIRWUUxGs6JM7MsbaDB5pkQ+tCkpSqo6wCyMwJy/HDxIAhOgtx/yC5+yUmMygpTbf
	 d7CcMm5mScRD7njJDXAJ0WGNzPkgmWdF+jDXeO5JOL6IyBZJJrwIFxNVJ6H3mvQ7USQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798360426;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=NbUsEXzhhWIhSZcEtnGCwX+5zzt3tyy7ibKqNkWrhqQ=;
	b=bndNfT5c1wFQ2lJ8SI6myuy1+YlZzBaRGvM2VppjKbfYgK0qru7JCJbtfu47MQ4PzyAT
	 +pk+cerIa/owiQQjewX3KfkNgsHHaM7fQjdW426eO5g9P4PjGEO0JmsvCZQIFnH5eskYF
	 +w2KrWq/E1c5rHOp0kz16S3lZnJR/I1cuppBcs9zIuiZQC1nIU0444T1umXoJWnYPWFOe
	 SgdQNyhqtwhe+ZMmL/mGpzgcoazaQ63KzGB7+R8R1yW8R4rVKs6KrcZSOZ9v5GpZ9iyyp
	 0QbActDhSs+Hfpg9ENikiKAkqCWKIEeca+LaBZX+nP8RhZC5uFtuABRQQDqAVJqeXJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 203D5606A31A
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 08:33:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 203D5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4dc57e2a3f2so5634921b6e.0
        for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 00:33:45 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798360425; x=1798965225;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NbUsEXzhhWIhSZcEtnGCwX+5zzt3tyy7ibKqNkWrhqQ=;
        b=Ot3Ha/i6oX1TPktCvvKZIXa6kx9ggO3PjR2RpO0Dav0uh8VydzcCc33j82YIKcFrTa
         Cpj5jIhRaipLuA/5q3KRFVefSuFRPz/mTZpP7KVBZdWNki9Gwvkdm+dJlN8zU02R62k5
         moM4DOjUhnXxccenAqjW6BVTc/mdISq4Cj8HrR4P837HjY23nxdI4TuxfRtjTpkzMD5m
         ONNU4I8xhzeV2JrOqzJUZdO/bbNnJYBEKBptcukVsXWIQLeOdQkh+HOw5p/wftFqbgcC
         rDrFYNo93NykdZwXm6ZS/mTnFV0Tl4yfJ0cRJaXyOimxgQStFYHQo0lpvRzlEmvpdGtK
         I1Jg==
X-Forwarded-Encrypted: i=1; AL+hErFlCuivIvVE42v5vBYmKVi6DkNlTg+ASlqaT1RfP2uaEJU5ky/zLlq5fDASRRf3xuBKyO82yFg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFGGfZdNvo12+KtbAVP3y4i6XfZMm+3Ft4bjBjjhNv276GZ5Xhm
	2G8wf7D6pr0znbo1ljftfBn+7DaeQlPuCuE5LQLkEgGGexdmsTQhalvlV3RA/RVnLvcYNWtiqzk
	NEkQ0zOfjfGvz/VV6aPuPZ91G4J6xGcjEq8NBv59AJv1A7LFH1XCQ55bZJn0=
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:164c:b0:4ab:230c:5faa with SMTP id
 5614622812f47-5899d7b3f6cmr14515011b6e.18.1798360425162; Sun, 27 Dec 2026
 00:33:45 -0800 (PST)
Date: Sun, 27 Dec 2026 00:33:45 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b30cd69.00b9346b.be1cf.0754.GAE@google.com>
Subject: [syzbot] [iommu?] [net?] KMSAN: uninit-value in dma_map_phys
From: syzbot <syzbot+0be490756ab5ac6cbbb2@syzkaller.appspotmail.com>
To: almasrymina@google.com, dtatulea@nvidia.com, iommu@lists.linux.dev, 
	linux-kernel@vger.kernel.org, m.szyprowski@samsung.com, 
	netdev@vger.kernel.org, pabeni@redhat.com, robin.murphy@arm.com, 
	sdf@fomichev.me, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    902b6b938e50 Merge tag 'for-7.5/io_uring-20261221' of git:..
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git
console output: https://syzkaller.appspot.com/x/log.txt?x=118b216b580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=91dc2afa3484dd
dashboard link: https://syzkaller.appspot.com/bug?extid=0be490756ab5ac6cbbb2
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=1144b66b580000

The issue was bisected by AI to:

commit c153da3993549a420d706b8dced0bc2d84335b6f
Author: Mina Almasry <almasrymina@google.com>
Date:   Fri Oct 30 08:35:37 2026 +0000

    netdevsim: support devmem RX and TX bindings

reasoning:      https://syzkaller.appspot.com/ai_job?id=12a5a1df-ce31-41d2-b67a-fdd0c6ef8ac8

AI-generated root cause summary:
`page_pool_dma_map()` pre-maps freshly allocated, uninitialized order-0 pages
(allocated via `alloc_pages_bulk_node()` without `__GFP_ZERO`) using
`dma_map_page_attrs()` with `DMA_ATTR_SKIP_CPU_SYNC | DMA_ATTR_WEAK_ORDERING`
and `pool->p.dma_dir`. Because `nsim_create_page_pool()` configures `.dma_dir =
DMA_BIDIRECTIONAL` and enables `PP_FLAG_DMA_MAP` whenever the `netdevsim` bus
device has a non-NULL `dma_mask`, `dma_map_phys()` unconditionally calls
`kmsan_handle_dma(phys, size, DMA_BIDIRECTIONAL)` for non-MMIO mappings without
accounting for `DMA_ATTR_SKIP_CPU_SYNC`. `kmsan_handle_dma_page()` then runs
`kmsan_internal_check_memory()` across all 4096 bytes of the newly allocated
uninitialized page and reports a KMSAN uninit-value bug.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=0be490756ab5ac6cbbb2

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+0be490756ab5ac6cbbb2@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: c153da399354 ("netdevsim: support devmem RX and TX bindings")

8021q: adding VLAN 0 to HW filter on device eth9
=========
=====================================================
BUG: KMSAN: uninit-value in dma_map_phys+0x1b2/0x520 kernel/dma/mapping.c:181
 dma_map_phys+0x1b2/0x520 kernel/dma/mapping.c:181
 dma_map_page_attrs+0xbd/0x120 kernel/dma/mapping.c:202
 page_pool_dma_map+0x11b/0x7e0 net/core/page_pool.c:556
 __page_pool_alloc_netmems_slow+0x458/0xb90 net/core/page_pool.c:647
 page_pool_alloc_netmems+0x146/0x270 net/core/page_pool.c:688
 page_pool_alloc_pages include/net/page_pool/types.h:269 [inline]
 page_pool_dev_alloc_pages include/net/page_pool/helpers.h:104 [inline]
 nsim_pp_hold_write+0x7f6/0x9a0 drivers/net/netdevsim/netdev.c:970
 full_proxy_write+0x1aa/0x380 fs/debugfs/file.c:389
 vfs_write+0x45a/0x15a0 fs/read_write.c:670
 ksys_write+0x1da/0x470 fs/read_write.c:724
 __do_sys_write fs/read_write.c:735 [inline]
 __se_sys_write fs/read_write.c:732 [inline]
 __x64_sys_write+0x97/0xf0 fs/read_write.c:732
 x64_sys_call+0x19ce/0x3350 arch/x86/include/generated/asm/syscalls_64.h:2
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x12b/0x360 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

Uninit was created at:
 alloc_pages_bulk_noprof+0x1458/0x2020 mm/page_alloc.c:5420
 alloc_pages_bulk_node_noprof include/linux/gfp.h:231 [inline]
 __page_pool_alloc_netmems_slow+0x2d9/0xb90 net/core/page_pool.c:637
 page_pool_alloc_netmems+0x146/0x270 net/core/page_pool.c:688
 page_pool_alloc_pages include/net/page_pool/types.h:269 [inline]
 page_pool_dev_alloc_pages include/net/page_pool/helpers.h:104 [inline]
 nsim_pp_hold_write+0x7f6/0x9a0 drivers/net/netdevsim/netdev.c:970
 full_proxy_write+0x1aa/0x380 fs/debugfs/file.c:389
 vfs_write+0x45a/0x15a0 fs/read_write.c:670
 ksys_write+0x1da/0x470 fs/read_write.c:724
 __do_sys_write fs/read_write.c:735 [inline]
 __se_sys_write fs/read_write.c:732 [inline]
 __x64_sys_write+0x97/0xf0 fs/read_write.c:732
 x64_sys_call+0x19ce/0x3350 arch/x86/include/generated/asm/syscalls_64.h:2
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x12b/0x360 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

Bytes 0-4095 of 4096 are uninitialized
Memory access of size 4096 starts at ffff88813558f000

CPU: 0 UID: 0 PID: 6149 Comm: syz-executor386 Not tainted syzkaller #0 PREEMPT(lazy) 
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
