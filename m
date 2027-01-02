Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798915970;
	b=FxFvDObtqG9RjDSiqnTWewUGFKkQuC4FASEo43YojPpuweldhlWjrQObN1loSr9Prc/D
	 oY0JoFrBCJJuR4GVZ1wP0exaylXhzP0XujPo4V3BN8j2xXOE0GXTpE/u62siqYMzNiEZD
	 GNLB6kK9CME/AsDSh9uKlokiFooE57exrrstYh+XdYJNBqjaE3sqlSOWTo9nbMd7x5chP
	 e9NtSXWj9hj4TnLKeaxmmNtR7NS3J8AtNhkv9Cq7/IRx20lkr+icwtPoes52DT7JNP1fb
	 zcqNiZwge8LihWb3YiwmdTQMsoUVVhS9WG+v2FZrDSdwvc0uaXahA3XQQPpvGxqpZgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798915970;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=vAKRw8+sqxfIH5AuGkHwYiTu1VOnpJCF6ofFTmEWyA4=;
	b=OeSY7+4AtmhvfsUzkiNwSQztfAvTswfoiE+LSGB/6iiwdk09hMM16ZgwW687v1/5HUrN
	 /N0PxJGtn6CBJyEgFDTBLZZ1NI1/rUwaXTNtHlZQAk6/rgFzv/L+c9/JHx0LpD8Chm/1j
	 B7NfMbsbGd8Xt1XEgBvsKGr2PTPcJHriB3acTC9EWQLmSIP+8S4h5yVY0T5oDHFEicxtr
	 eJ6AgfXJ2QmfIwmlVouEOR9ADDtet1D9fQtsYYt33RYufbmRyRIoQmXwIdfoU6K/VcJZw
	 GZTq7ozdtoxTYRl8sQ0KNpDFK8TlY5UrtArGmVDIaQaK4H/RilDrO1wqoYtPAogizgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.203
Received: from mail-oi2-f11.google.com (mail-oi2-f11.google.com [74.125.231.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D336606A683
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 18:52:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D336606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi2-f11.google.com with SMTP id 5614622812f47-58b2e1bbb7aso3804027b6e.1
        for <netdev@vger.kernel.org>; Sat, 02 Jan 2027 10:52:49 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798915969; x=1799520769;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vAKRw8+sqxfIH5AuGkHwYiTu1VOnpJCF6ofFTmEWyA4=;
        b=NovuEM3BSdxApyabHDK2EFiMfnaHa6rP2UPXRxXVMZ0y7yeUVm6rLHUyQd2tQJZA2M
         QwGr8wbyf6GaHKoy8/EhJ96Fzj4qNCx23/O4/vkqYOKKevbfLngSXvcQ4alaFpuQeMf0
         b6elGl7tdbJOuGBTOL2jkXb2gqufQQe1BrujVwrMOorW3vGvrVyXGGY4xFPu9MtM7W++
         22jKxCF+DyD79aPajkc4Zexou4/OzQBPd8S8FUK6q2GGaIh883rf5Tv4mkz7bFrYtUBl
         F6ci5Y6oCr2/ys1R5KhmVxcI8MMFVUhURnfzVGX52j39451uGXNFbV+wYz3zQmSmxrPA
         3cEQ==
X-Forwarded-Encrypted: i=1; AL+hErGV2I92w0Z1GtpeQQHC7/1ujqj7BsW7Deg8LtIN29h0zw2hELw7SiIVImybcOiMTe1wie6fbTI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZ8tZMYUSRicY2xTPAB3fndKb92g9107hhVLBV5RX+wNFHAA7C
	p/Kr5Z5gm609woEWBhTp2PCb/AZ39tPhcmTc5HwDcCu5vBsowOLyRlE/E3XTWGmIm6ZfHo8N7LM
	v+NT9+M5MwhtkTPobTNSa0S/9VLWvWMiyYoYoqXremqyW5UvJuKdc+UeZgHs=
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:6b96:b0:587:4a06:1540 with SMTP id
 5614622812f47-589a2d3c42cmr32885466b6e.26.1798915969034; Sat, 02 Jan 2027
 10:52:49 -0800 (PST)
Date: Sat, 02 Jan 2027 10:52:49 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b394781.00b9346b.be1cf.0785.GAE@google.com>
Subject: [syzbot] [wireless?] WARNING: still has locks held in genl_rcv (2)
From: syzbot <syzbot+8b3d9179a00d83e8defc@syzkaller.appspotmail.com>
To: johannes.berg@intel.com, linux-kernel@vger.kernel.org, 
	linux-wireless@vger.kernel.org, mcgrof@kernel.org, netdev@vger.kernel.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    742bc5bf1c12 Add linux-next specific files for 20261221
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git
console output: https://syzkaller.appspot.com/x/log.txt?x=1386305b580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=6f08896d5db00402
dashboard link: https://syzkaller.appspot.com/bug?extid=8b3d9179a00d83e8defc
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=15b4f039580000

The issue was bisected by AI to:

commit 1ea4ff3e9f0b8d53e680a2bb9e8e644bf03aeb4d
Author: Johannes Berg <johannes.berg@intel.com>
Date:   Wed Sep 13 14:07:22 2017 +0000

    cfg80211: support reloading regulatory database

reasoning:      https://syzkaller.appspot.com/ai_job?id=b16dd6a6-30f2-4347-b70b-2ed27fdb4ee9

AI-generated root cause summary:
The nl80211 Generic Netlink command handler `nl80211_reload_regdb()` invokes
`reg_reload_regdb()` while `genl_rcv()` holds the read lock on the global
`cb_lock` rw_semaphore. `reg_reload_regdb()` calls synchronous
`request_firmware("regulatory.db", ...)` (and `valid_regdb()` ->
`regdb_has_valid_signature()` similarly calls synchronous
`request_firmware("regulatory.db.p7s", ...)`). When direct filesystem lookup
fails with sysfs fallback enabled (`CONFIG_FW_LOADER_USER_HELPER_FALLBACK=y`),
`_request_firmware()` enters `fw_load_from_user_helper()` ->
`usermodehelper_read_trylock()`, which calls `try_to_freeze()` whenever
`usermodehelper_disabled == UMH_FREEZING` (during PM suspend/thaw). Calling
`try_to_freeze()` while holding `cb_lock` violates the freezing invariant,
triggering lockdep's `print_held_locks_bug()` warning and entering the
refrigerator (`__refrigerator()`) with `cb_lock` still held.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=8b3d9179a00d83e8defc

AI patch candidate, your feedback is welcome:
wifi: cfg80211: use request_firmware_direct() for regdb
https://lore.kernel.org/all/86952992-6c8a-46ca-bd6c-a53220db417e@mail.kernel.org/T/

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+8b3d9179a00d83e8defc@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 1ea4ff3e9f0b ("cfg80211: support reloading regulatory database")

faux_driver regulatory: Direct firmware load for regulatory.db failed with error -2
faux_driver regulatory: Falling back to sysfs fallback for: regulatory.db
faux_driver regulatory: Direct firmware load for regulatory.db failed with error -2
faux_driver regulatory: Falling back to sysfs fallback for: regulatory.db
====================================
WARNING: syz-executor258/6087 still has locks held!
syzkaller #0 Not tainted
------------------------------------
locks held by syz-executor258/6087: 1, on CPU#0:
 #0: ffffffff91d4bb88 (cb_lock){++++}-{4:4}, at: genl_rcv+0x19/0x40 net/netlink/genetlink.c:1219

stack backtrace:
CPU: 0 UID: 0 PID: 6087 Comm: syz-executor258 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 12/15/2026
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150 lib/dump_stack.c:120
 print_held_locks_bug+0x82/0x90 kernel/locking/lockdep.c:6847
 try_to_freeze include/linux/freezer.h:62 [inline]
 usermodehelper_read_trylock+0x202/0x2b0 kernel/umh.c:228
 fw_load_from_user_helper drivers/base/firmware_loader/fallback.c:157 [inline]
 firmware_fallback_sysfs+0x16e/0xa50 drivers/base/firmware_loader/fallback.c:248
 _request_firmware+0x1021/0x1750 drivers/base/firmware_loader/main.c:898
 request_firmware+0x36/0x50 drivers/base/firmware_loader/main.c:948
 reg_reload_regdb+0x94/0x580 net/wireless/reg.c:1071
 genl_family_rcv_msg_doit+0x233/0x340 net/netlink/genetlink.c:1116
 genl_family_rcv_msg net/netlink/genetlink.c:1196 [inline]
 genl_rcv_msg+0x614/0x7a0 net/netlink/genetlink.c:1211
 netlink_rcv_skb+0x226/0x4a0 net/netlink/af_netlink.c:2591
 genl_rcv+0x28/0x40 net/netlink/genetlink.c:1220
 netlink_unicast_kernel net/netlink/af_netlink.c:1342 [inline]
 netlink_unicast+0x8ef/0xa80 net/netlink/af_netlink.c:1368
 netlink_sendmsg+0x7f0/0xb20 net/netlink/af_netlink.c:1927
 sock_sendmsg_nosec+0x14e/0x190 net/socket.c:798
 __sock_sendmsg net/socket.c:816 [inline]
 __sys_sendto+0x435/0x5c0 net/socket.c:2281
 __do_sys_sendto net/socket.c:2288 [inline]
 __se_sys_sendto net/socket.c:2284 [inline]
 __x64_sys_sendto+0xde/0x100 net/socket.c:2284
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x00007f9ae5e32c9e
Code: 08 0f 85 f5 e2 ff ff 49 89 fb 48 89 f0 48 89 d7 48 89 ce 4c 89 c2 4d 89 ca 4c 8b 44 24 08 4c 8b 4c 24 10 4c 89 5c 24 08 0f 05 <c3> 90 41 57 41 56 4d 89 c6 41 55 4d 89 cd 41 54 55 53 48 83 ec 08
RSP: 002b:00007f9ae55b8f48 EFLAGS: 00000246 ORIG_RAX: 000000000000002c
RAX: ffffffffffffffda RBX: 00007f9ae55b96c0 RCX: 00007f9ae5e32c9e
RDX: 0000000000000014 RSI: 00007f9ae55b8fd0 RDI: 0000000000000006
RBP: 00007f9ae55b8ff0 R08: 00007f9ae55b8fc4 R09: 000000000000000c
R10: 0000000000000000 R11: 0000000000000246 R12: 00007ffc853fe168
R13: 00007f9ae55b8fc4 R14: 00007ffc853fdf40 R15: 00007ffc853fe028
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
