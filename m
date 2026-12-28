Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798450964;
	b=ptFER3l6O+eaop5DxqBhmlm0SmQF8CP72vZIITdGLvAKruaubjk67N7hE2I6wnYM55He
	 bcs7fWC94nPwyhBLIzFrRM449RmNxevEAM4i6rNXVThOKzDtQfgujuVkUTF6NId9sSHrd
	 5zRabCa3QALvlxRziWe6tiOCoyvBt7TCDmh4OBaYibcfA8CfEFND2bw6LPaZUGBhXlFQP
	 viMohQQRRfmA7+tJpKm6/ckMsUWL//bWKJmXdoy1C8Od7qNk3+8WJVKtwycXyNYflNZIB
	 CznVhcgLGaqxfDM/odaiIwAW3n5c78iHHFpjIMBXH4eQCDun1hrdBKMX7wt+vJY37PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798450964;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=r5rPQ9wT/JTBhKq/C5SHBS+TzYysQ5aDw0JCE5blAz0=;
	b=mG0DTBGTT4rWHkipnUuO8VNEcXUO90+vbgPIk7JD0TrHW/9RgjuvUJYg/xTfC9zEdON4
	 fqucjdR393tzKHW68iL9aSHnQZpLCQB5dfeBN8vKmVdJ3XxGGtVjkXRLsBfrdxg4AvUWA
	 M8DLhuVH0zOoIaQ7vCKL8NpSCCdca0Bpatl1MCwVoFb1NKh/QROHFFgTmw2C0o59b1TgO
	 x7K76WKCwbS6Rk9k7k8ECGseSYj9c/CNRvao8ymPhmPaUYUIU9dBckU/Dea93UXwvq64S
	 q6gydHsEItF/qjAfjPqa8Xn3Iq08ZDW8HlyaN0BgugDoOb+vc1Bg/WsdVq+QXfj8Xyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40CCA606A683
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 09:42:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40CCA606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-58c1a07f9e7so2404961b6e.1
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 01:42:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798450963; x=1799055763;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r5rPQ9wT/JTBhKq/C5SHBS+TzYysQ5aDw0JCE5blAz0=;
        b=QqcZ7dErjxk6XOYipx9cxypO86nm9AVbl8Fm71Yl7L8CYCPni7tPFrRzw1nZjS528a
         79fU5eiCwFgfAzANKh7PZ4qmQDDClOn2sWobQd/E/yXvkacbVjp0ZW2I6FppAdIqdFAK
         iWrCY/hpg432ktXZKq8ZBPwKH6HRCbolVoE6XfOCZgBqmPVttF0f4fHbvyz3f3NwI+Ge
         5VnybLML+VOFrj0oUkUPQdwzsf15BE8+OhUH6SB5lluWnlrRat0EUffRUDlQzcVPbcZX
         0WxbTPwFoH3C4MFYNFBvAxoYvqLxn7P9irq1oJKvhPVaH5vtkXhjjvyQ7n3q1+MyQoNl
         lxvA==
X-Forwarded-Encrypted: i=1; AL+hErFS/LvSxoPZfkdsekIsAL9avkntd9mO6iETM7lTxrrpZ99vnGX/bnn9GRH/ALazupzVTG0Z+2U=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKopAxFj+W2boadrqW0i8iCaZA9s+GRO6k2aoNFmCk0fpSSoew
	WIZ9yq3RJTyjHioKPodbK5cBus9uhSWG0A/uiM/Y0gkIeRGr3HYgj0cA6cbe1eLq/zO3Iq59JOR
	6gFCTeMr9aAphtyYyVMwH4X2THMymIIO1yGhcwBUfLMzCZxgA5UZEbkz1wQ8=
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:350b:b0:583:3349:d687 with SMTP id
 5614622812f47-5899e2afdcfmr16076708b6e.48.1798450963273; Mon, 28 Dec 2026
 01:42:43 -0800 (PST)
Date: Mon, 28 Dec 2026 01:42:43 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b322f13.4c78ddbf.218105.0013.GAE@google.com>
Subject: [syzbot] [wireless?] KASAN: null-ptr-deref Read in trace_event_raw_event_rdev_set_monitor_channel
From: syzbot <syzbot+4b6540aac4dbf45801ba@syzkaller.appspotmail.com>
To: johannes.berg@intel.com, johannes@sipsolutions.net, 
	linux-kernel@vger.kernel.org, linux-wireless@vger.kernel.org, nbd@nbd.name, 
	netdev@vger.kernel.org, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    c4a6ad67fcaf Merge tag 'perf-tools-for-v7.5-2026-12-21' of..
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git
console output: https://syzkaller.appspot.com/x/log.txt?x=17b7fe4b580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=b944fa01dfa41a84
dashboard link: https://syzkaller.appspot.com/bug?extid=4b6540aac4dbf45801ba
compiler:       gcc (Debian 14.2.0-19) 14.2.0, GNU ld (GNU Binutils for Debian) 2.44
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=166f48ed580000

The issue was bisected by AI to:

commit 9c4f830927750a2bf9fd9426a5257f0fdce3b662
Author: Felix Fietkau <nbd@nbd.name>
Date:   Wed Oct 9 08:25:47 2024 +0000

    wifi: cfg80211: pass net_device to .set_monitor_channel

reasoning:      https://syzkaller.appspot.com/ai_job?id=81e19da0-a92f-4f1f-8496-cd750cac3267

AI-generated root cause summary:
In net/wireless/trace.h, the NETDEV_ASSIGN macro used by
TRACE_EVENT(rdev_set_monitor_channel) unconditionally dereferences netdev->name
and netdev->ifindex without checking if netdev is NULL. However,
nl80211_set_wiphy() legitimately invokes __nl80211_set_channel() with a NULL
netdev (both when no NL80211_ATTR_IFINDEX is provided and when
!nl80211_can_set_dev_channel(wdev)), which defaults iftype to
NL80211_IFTYPE_MONITOR and calls cfg80211_set_monitor_channel() and
rdev_set_monitor_channel() with dev == NULL. When a wiphy has a running monitor
interface (and no conflicting non-monitor interface on the target radio) and the
rdev_set_monitor_channel tracepoint is enabled, memcpy(__entry->name,
netdev->name, IFNAMSIZ) attempts a 16-byte read from offset 0x120 (struct
net_device::name) off a NULL pointer, causing a kernel NULL-pointer dereference.
All driver set_monitor_channel callbacks either ignore dev or explicitly handle
dev == NULL, making the missing NULL check in net/wireless/trace.h the root
cause.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=4b6540aac4dbf45801ba

AI patch candidate, your feedback is welcome:
wifi: cfg80211: avoid NULL deref in NETDEV_ASSIGN trace macro
https://lore.kernel.org/all/05ddf2a3-695e-4a13-8959-83ef0e0502b4@mail.kernel.org/T/

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+4b6540aac4dbf45801ba@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 9c4f83092775 ("wifi: cfg80211: pass net_device to .set_monitor_channel")

==================================================================
BUG: KASAN: null-ptr-deref in do_trace_event_raw_event_rdev_set_monitor_channel net/wireless/trace.h:1411 [inline]
BUG: KASAN: null-ptr-deref in trace_event_raw_event_rdev_set_monitor_channel+0x1cc/0xae0 net/wireless/trace.h:1411
Read of size 16 at addr 0000000000000120 by task syz-executor261/6129

CPU: 3 UID: 0 PID: 6129 Comm: syz-executor261 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
Call Trace:
 <TASK>
 __dump_stack lib/dump_stack.c:94 [inline]
 dump_stack_lvl+0x100/0x190 lib/dump_stack.c:120
 kasan_report+0xdf/0x1c0 mm/kasan/report.c:595
 check_region_inline mm/kasan/generic.c:186 [inline]
 kasan_check_range+0x10f/0x1e0 mm/kasan/generic.c:200
 __asan_memcpy+0x23/0x60 mm/kasan/shadow.c:105
 do_trace_event_raw_event_rdev_set_monitor_channel net/wireless/trace.h:1411 [inline]
 trace_event_raw_event_rdev_set_monitor_channel+0x1cc/0xae0 net/wireless/trace.h:1411
 __do_trace_rdev_set_monitor_channel net/wireless/trace.h:1411 [inline]
 trace_rdev_set_monitor_channel net/wireless/trace.h:1411 [inline]
 rdev_set_monitor_channel net/wireless/rdev-ops.h:497 [inline]
 cfg80211_set_monitor_channel+0x644/0xa80 net/wireless/chan.c:1881
 __nl80211_set_channel+0x243/0xd40 net/wireless/nl80211.c:4353
 nl80211_set_wiphy+0x1370/0x3900 net/wireless/nl80211.c:4549
 genl_family_rcv_msg_doit+0x214/0x300 net/netlink/genetlink.c:1116
 genl_family_rcv_msg net/netlink/genetlink.c:1196 [inline]
 genl_rcv_msg+0x560/0x800 net/netlink/genetlink.c:1211
 netlink_rcv_skb+0x159/0x420 net/netlink/af_netlink.c:2591
 genl_rcv+0x28/0x40 net/netlink/genetlink.c:1220
 netlink_unicast_kernel net/netlink/af_netlink.c:1342 [inline]
 netlink_unicast+0x668/0x950 net/netlink/af_netlink.c:1368
 netlink_sendmsg+0x9ac/0x10c0 net/netlink/af_netlink.c:1927
 sock_sendmsg_nosec net/socket.c:798 [inline]
 __sock_sendmsg net/socket.c:816 [inline]
 __sys_sendto+0x49e/0x4f0 net/socket.c:2281
 __do_sys_sendto net/socket.c:2288 [inline]
 __se_sys_sendto net/socket.c:2284 [inline]
 __x64_sys_sendto+0xe0/0x1c0 net/socket.c:2284
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x123/0x7b0 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7f88bd22fb77
Code: 48 89 fa 4c 89 df e8 98 1d 00 00 8b 93 08 03 00 00 59 5e 48 83 f8 fc 74 1a 5b c3 0f 1f 84 00 00 00 00 00 48 8b 44 24 10 0f 05 <5b> c3 0f 1f 80 00 00 00 00 83 e2 39 83 fa 08 75 de e8 23 ff ff ff
RSP: 002b:00007ffc9817db70 EFLAGS: 00000202 ORIG_RAX: 000000000000002c
RAX: ffffffffffffffda RBX: 0000555562913400 RCX: 00007f88bd22fb77
RDX: 0000000000000024 RSI: 00007ffc9817dd10 RDI: 0000000000000003
RBP: 00007ffc9817dc10 R08: 00007ffc9817dbe4 R09: 000000000000000c
R10: 0000000000000000 R11: 0000000000000202 R12: 0000000000000003
R13: 0000000000000026 R14: 0000000000000004 R15: 0000000000000007
 </TASK>
==================================================================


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
