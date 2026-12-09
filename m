Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796819740;
	b=E6KdACff1rEE8YeAtFDoz+sKNJogZowtjJ5K5z5L4XjvxXPOcsjIHlGcvahP3xRCaACA
	 TxHfhQWFVvP9+yu+IFn1vge0REEFU7RruYVGK5R4bAej4CpXITHSOvSVICpZyj/cnqY4Q
	 ++EVVGe+A5HfL737RNLTRhF2gHEYLSGpKAaGJ8XP3lv3dXiPPuvJKLeSxLtzQkKyvte+S
	 s3Km+Py+lx1Z3xwvPlJ6ExeTYtOGZ4Wx76k6pSL+YeryxwsrZfs6JKgdua4lC2yWQc3xL
	 2R4kGNacmrzg5Ch38aVqlrmWcoQylyeTgAOYn3KUc8VBroUt5xe/x2QZh1b4UFZQmqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819740;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=IUNjt/TJNonEeH/0ZfT6tjMTKJ54VoTOJ/oIsDarTqw=;
	b=Eh6pXohjKJ3ALq5L3bsKop+STkA6/zhthc1i+PvmWsHh/G2n937yXTgirveEQXomZk3I
	 w5/MxZLsqWrT0+DiQchUUb3+8zaiPTAQz4Fuq45dJil/FF9kBq/2aghQfMu+VIU1etGFa
	 1rjHdwcSZpvqDxGtgUnv8NOOUGrLqODADCwXs4k0k8t6Lt7XVgk1PHd3V1AFUZuXAkN24
	 NR2IrdWLcFlkDRNCC6EaY3Bk8sMKgvsotGitGsPWw1vA+dL+s6sF0+xHBEdnEMMOmlceb
	 ptD9+GrK6WqMoU0zR6EFVL1h+Hi1GZgmdQHyK0MIPxTxoe6YPhCKMJuXvh59v5bdo5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.198
Received: from mail-oi2-f6.google.com (mail-oi2-f6.google.com [74.125.231.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A10A4606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 12:35:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A10A4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi2-f6.google.com with SMTP id 5614622812f47-550f311b527so299852b6e.1
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 04:35:39 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796819738; x=1797424538;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IUNjt/TJNonEeH/0ZfT6tjMTKJ54VoTOJ/oIsDarTqw=;
        b=jiyStYBQIAKnujvC2icrmw87+nzHIBKDswR5scdeEHXeACbxo6jcaiuxO4cjwfu5fv
         e3Q4dB1M9orww+5hf8YCK3YEYt00miKWdHi5ie5yX0lB5bbbHkouU0+vjA7u1UAaaQaB
         hNS+9qdCcVjcgydCOSfosSdByXiNVMOrOgZ+wAyDIh0YyGYlDFxy+/We2pjYJnOiwyUV
         qxiHmA1DJoh+KLjGwGH8G3VhPcYkhxc8Ul9x+RVVj0tnr5Dv7tjr0vXsbRVx+93o1yLA
         Gygh0rhaXhLYni8C6gPcya/L2PHKxffINbQ9GU3aTKSC73b8CF8k/28Rjpjl7v3vUUUn
         jI0w==
X-Forwarded-Encrypted: i=1; AL+hErGLTwRVXZOyujvKA4iFukZ8xr6e6NJF8SfS336bhqnGS1LX7o0Mj1m2O5X6mRtTg00Y7fgkkYQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+2qv+YigPzG3NdgMGpvqkSXQUTJAmt+DAjsI6r36s7ayv1/AuB
	BExqA8HkylfPRwcd41JZlqefKjDr/1UKfehOuHVRC/+ZZ+OCcmimXkyOP42JLYExhMEA20jEbO1
	ALMP+5rTkBO/SdybcocUXS7mXYPL6cg8UgypUf5uIClMR/KKIiboLqnsuvSk=
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:4fe4:b0:573:d802:fc1 with SMTP id
 5614622812f47-57f93dabd84mr2222035b6e.30.1796819738568; Wed, 09 Dec 2026
 04:35:38 -0800 (PST)
Date: Wed, 09 Dec 2026 04:35:38 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b194b1a.032c4f57.1554a0.0003.GAE@google.com>
Subject: [syzbot] [net?] possible deadlock in ptp_clock_settime
From: syzbot <syzbot+4b6ee86c06554b4267ff@syzkaller.appspotmail.com>
To: 25031212117@stu.xidian.edu.cn, 26031212468@stu.xidian.edu.cn, 
	anna-maria@linutronix.de, byu@xidian.edu.cn, frederic@kernel.org, 
	linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
	syzkaller-bugs@googlegroups.com, tglx@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    065bc586f60a Add linux-next specific files for 20261207
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
console output: https://syzkaller.appspot.com/x/log.txt?x=116772e9580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=c332b09e9212ff63
dashboard link: https://syzkaller.appspot.com/bug?extid=4b6ee86c06554b4267ff
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8

Unfortunately, I don't have any reproducer for this issue yet.

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/a8e02038edd8/disk-065bc586.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/74bdca7d293c/vmlinux-065bc586.xz
kernel image: https://storage.googleapis.com/syzbot-assets/f98d0ff9595a/bzImage-065bc586.xz

The issue was bisected by AI to:

commit 8db547d3ecd3a1ca528839c43a37371330835eea
Author: Haoli Zhang <26031212468@stu.xidian.edu.cn>
Date:   Mon Nov 16 03:28:53 2026 +0000

    posix-clock: Initialize cdev state before publishing

reasoning:      https://syzkaller.appspot.com/ai_job?id=7c924a3d-40b6-477e-889c-a481641fa25f

AI-generated root cause summary:
Lockdep reports a false-positive circular locking dependency between
`&ptp->n_vclocks_mux` and `&clk->rwsem` because a virtual PTP clock's
`clk->rwsem` lockdep subclass (`PTP_LOCK_VIRTUAL`) is set too late.
`ptp_vclock_register()` calls `ptp_vclock_set_subclass()` only after
`ptp_clock_register()` returns, whereas `posix_clock_register()` initializes
`clk->rwsem` with the default subclass (`PTP_LOCK_PHYSICAL`) and acquires
`down_write(&clk->rwsem)` in its `cdev_device_add()` failure path while
`n_vclocks_store()` still holds the parent physical clock's `n_vclocks_mux`.
Consequently, lockdep conflates the child virtual clock's `rwsem` with the
parent physical clock's `rwsem`, which is acquired before `n_vclocks_mux` in
`pc_clock_settime()` -> `ptp_clock_settime()`.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=4b6ee86c06554b4267ff

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+4b6ee86c06554b4267ff@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 8db547d3ecd3 ("posix-clock: Initialize cdev state before publishing")

kcov: kcov_start: t = ffff88802153bf00, size = 524288, area = ffffc900060a1000
debugfs: creating file '0xffff8880144e8000'
debugfs: creating file 'mask'
======================================================
WARNING: possible circular locking dependency detected
syzkaller #0 Tainted: G             L     
------------------------------------------------------
syz.3.1597/13277 is trying to acquire lock:
ffff88802d5648b0 (&ptp->n_vclocks_mux){+.+.}-{4:4}, at: ptp_vclock_in_use drivers/ptp/ptp_private.h:123 [inline]
ffff88802d5648b0 (&ptp->n_vclocks_mux){+.+.}-{4:4}, at: ptp_clock_freerun drivers/ptp/ptp_private.h:140 [inline]
ffff88802d5648b0 (&ptp->n_vclocks_mux){+.+.}-{4:4}, at: ptp_clock_settime+0x17c/0x290 drivers/ptp/ptp_clock.c:100

but task is already holding lock:
ffff88802d564128 (&clk->rwsem#2){++++}-{4:4}, at: get_posix_clock kernel/time/posix-clock.c:25 [inline]
ffff88802d564128 (&clk->rwsem#2){++++}-{4:4}, at: get_clock_desc kernel/time/posix-clock.c:213 [inline]
ffff88802d564128 (&clk->rwsem#2){++++}-{4:4}, at: pc_clock_settime+0x17d/0x2b0 kernel/time/posix-clock.c:298

which lock already depends on the new lock.


the existing dependency chain (in reverse order) is:

-> #1 (&clk->rwsem#2){++++}-{4:4}:
       down_write+0x91/0x200 kernel/locking/rwsem.c:1631
       posix_clock_register+0x167/0x1c0 kernel/time/posix-clock.c:174
       ptp_clock_register+0x1187/0x1650 drivers/ptp/ptp_clock.c:452
       ptp_vclock_register+0x3e2/0x7a0 drivers/ptp/ptp_vclock.c:256
       n_vclocks_store+0x2df/0x940 drivers/ptp/ptp_sysfs.c:230
       kernfs_fop_write_iter+0x41f/0x610 fs/kernfs/file.c:351
       new_sync_write fs/read_write.c:580 [inline]
       vfs_write+0x612/0xba0 fs/read_write.c:672
       ksys_write+0x150/0x270 fs/read_write.c:724
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #0 (&ptp->n_vclocks_mux){+.+.}-{4:4}:
       check_prev_add kernel/locking/lockdep.c:3209 [inline]
       check_prevs_add kernel/locking/lockdep.c:3328 [inline]
       validate_chain kernel/locking/lockdep.c:3952 [inline]
       __lock_acquire+0x164c/0x2de0 kernel/locking/lockdep.c:5284
       lock_acquire+0x115/0x350 kernel/locking/lockdep.c:5941
       __mutex_lock_common kernel/locking/mutex.c:646 [inline]
       __mutex_lock+0x197/0x15a0 kernel/locking/mutex.c:821
       ptp_vclock_in_use drivers/ptp/ptp_private.h:123 [inline]
       ptp_clock_freerun drivers/ptp/ptp_private.h:140 [inline]
       ptp_clock_settime+0x17c/0x290 drivers/ptp/ptp_clock.c:100
       pc_clock_settime+0x243/0x2b0 kernel/time/posix-clock.c:308
       __do_sys_clock_settime kernel/time/posix-timers.c:1152 [inline]
       __se_sys_clock_settime kernel/time/posix-timers.c:1136 [inline]
       __x64_sys_clock_settime+0x253/0x2a0 kernel/time/posix-timers.c:1136
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

other info that might help us debug this:

 Possible unsafe locking scenario:

       CPU0                    CPU1
       ----                    ----
  rlock(&clk->rwsem#2);
                               lock(&ptp->n_vclocks_mux);
                               lock(&clk->rwsem#2);
  lock(&ptp->n_vclocks_mux);

 *** DEADLOCK ***

locks held by syz.3.1597/13277: 1, on CPU#1:
 #0: ffff88802d564128 (&clk->rwsem#2){++++}-{4:4}, at: get_posix_clock kernel/time/posix-clock.c:25 [inline]
 #0: ffff88802d564128 (&clk->rwsem#2){++++}-{4:4}, at: get_clock_desc kernel/time/posix-clock.c:213 [inline]
 #0: ffff88802d564128 (&clk->rwsem#2){++++}-{4:4}, at: pc_clock_settime+0x17d/0x2b0 kernel/time/posix-clock.c:298

stack backtrace:
CPU: 1 UID: 0 PID: 13277 Comm: syz.3.1597 Tainted: G             L      syzkaller #0 PREEMPT(full) 
Tainted: [L]=SOFTLOCKUP
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 11/06/2026
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150 lib/dump_stack.c:120
 print_circular_bug+0x2e2/0x300 kernel/locking/lockdep.c:2087
 check_noncircular+0x12f/0x150 kernel/locking/lockdep.c:2219
 check_prev_add kernel/locking/lockdep.c:3209 [inline]
 check_prevs_add kernel/locking/lockdep.c:3328 [inline]
 validate_chain kernel/locking/lockdep.c:3952 [inline]
 __lock_acquire+0x164c/0x2de0 kernel/locking/lockdep.c:5284
 lock_acquire+0x115/0x350 kernel/locking/lockdep.c:5941
 __mutex_lock_common kernel/locking/mutex.c:646 [inline]
 __mutex_lock+0x197/0x15a0 kernel/locking/mutex.c:821
 ptp_vclock_in_use drivers/ptp/ptp_private.h:123 [inline]
 ptp_clock_freerun drivers/ptp/ptp_private.h:140 [inline]
 ptp_clock_settime+0x17c/0x290 drivers/ptp/ptp_clock.c:100
 pc_clock_settime+0x243/0x2b0 kernel/time/posix-clock.c:308
 __do_sys_clock_settime kernel/time/posix-timers.c:1152 [inline]
 __se_sys_clock_settime kernel/time/posix-timers.c:1136 [inline]
 __x64_sys_clock_settime+0x253/0x2a0 kernel/time/posix-timers.c:1136
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x00007fa6575a9c99
Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
RSP: 002b:00007fa6583af028 EFLAGS: 00000246 ORIG_RAX: 00000000000000e3
RAX: ffffffffffffffda RBX: 00007fa657835fa0 RCX: 00007fa6575a9c99
RDX: 0000000000000000 RSI: 0000200000000180 RDI: 00000000fffffffb
RBP: 00007fa65763b18b R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000000
R13: 00007fa657836038 R14: 00007fa657835fa0 R15: 00007ffeb9bc5678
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
