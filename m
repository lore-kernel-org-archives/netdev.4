Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798649630;
	b=S5HLVI9W7R7XqPhBVUKmZ6GijGPm7R+lBqPnb2IxNnw9m3d5qsWoK9GGFl8UnHAfl/v8
	 kdF7ZmJgRnhWEH2ms4OslSUy95LHe6XUFongVFYcYMT3cPWqHQaA3kFAPwd1hxNdKamRD
	 xQWmT5rHWYXP19j9lZF8xjTfiCNWFbGC4kvR63PWSu9TI4Z1ckpup+mVOsDK7OpwFFuoE
	 LAaKhp6JJCwRyws4hjeCgMdH/epB1HHV1zFPyPkucCo4GQTpI09IrqyFKmPCarLCVecqF
	 NZK8dgBk6s2v3aBfaE1foiiTwbXc16gVwkzAbQIBTV9hWVYFbvbpR3fGUHvqxB3/gXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798649630;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=bmutIBOgVVYiEZ54FCxI609Jip5C/3durkBVnJcpgdI=;
	b=nFQ3p0DVp7NzPQRbaKtmS2GTBNyqp/6lSs4qHuavtBIxR9LHyFAMDnc3Z0xGI274bk5k
	 BPGKRYCx06HAXG1Nr2qY1/UhFmlmih01gR9xXBympgjck9H3cgAFA7qs6/IYx7A6NCx4r
	 VqfwCshU5c0edwtvZ4o3fkCWlR4yE2mexosu6GT32o5KLnWTXqVkCrRz+bQoy8e13talT
	 KZf3Ji/sXv0VBEORklM8QxBddrvG5clP9hpUcSIC7kYeLfTKZ7tuOZtzCNjkURkK8dN8z
	 ukZNuxyDHVziPl2W7Fmsp6j9IAk7cYOg8FCJJnyfFeLofC8nyLecnCRgBBWXLuQlYzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.200
Received: from mail-oi2-f8.google.com (mail-oi2-f8.google.com [74.125.231.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46D58606A684
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 16:53:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46D58606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi2-f8.google.com with SMTP id 5614622812f47-5866c498471so578770b6e.1
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 08:53:50 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798649629; x=1799254429;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bmutIBOgVVYiEZ54FCxI609Jip5C/3durkBVnJcpgdI=;
        b=BhqdBgBIFb9lZuK4VhWdsWQQC698fJpsaX7bJ9so86dw4q0walP/9omIvAwp3VH850
         xbyRZxqV6sLYi50b7Srv4RNY5UD6Jp1SYLIlUs4W1FnP8ImdyH/mZlrOcKj95Lrg4QgF
         JnKeaNZGVtnAe/ptxsVt1VrIyZdABWMJbUMufzhh1ncn50Gyxbc7Jt5vgG863cDB0wJp
         j/eHTynDhzc2HpFonmRN/WlhkxjTMBPE5A9Zqe116gXZZRcaiZGW8sz3cqePwQIhgYf3
         bGL0Ai+Vd5hHVln5gbWVD89oqugnFtU3K1xl2bOrqCmLg3k5RMaCk8GYCKqEHf6PPmf/
         NrbA==
X-Forwarded-Encrypted: i=1; AL+hErH2qAQCreIGVGvZnUq3n7rslrBOe+gGdt3U5m2NI70mGC3vEudqEZ1ZkijtASno1dIuugWL80o=@vger.kernel.org
X-Gm-Message-State: AB4q+uHVII5uoDBHhNpZN2fU3ksDHMcNiErvxpV6xIc53pQIqUWysXFN
	1ouFmx2/eLPE5XFGsgtIPhDIVoHsB623EjkH9FE0g7pn6+jglXxpHFDkgYQqdvtR0lFQGBFqx2F
	mrlz7mxO2KAC5fwcyctwQC87a846iIUV0ZVqZnQpDRW/V2oUOlct1BK+OByw=
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:171a:b0:53b:1d13:dffd with SMTP id
 5614622812f47-5899b58ef6cmr20355974b6e.7.1798649629316; Wed, 30 Dec 2026
 08:53:49 -0800 (PST)
Date: Wed, 30 Dec 2026 08:53:49 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b35371d.00b9346b.be1cf.0776.GAE@google.com>
Subject: [syzbot] [wireless?] WARNING in cfg80211_scan_done (2)
From: syzbot <syzbot+5fe46da6d1ab766ce3ac@syzkaller.appspotmail.com>
To: johannes.berg@intel.com, johannes@sipsolutions.net, 
	linux-kernel@vger.kernel.org, linux-wireless@vger.kernel.org, 
	netdev@vger.kernel.org, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    a79543c10b20 Merge tag 'gfs2-for-7.5' of git://git.kernel...
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=14dfdf73580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=7e8d55f22b0423eb
dashboard link: https://syzkaller.appspot.com/bug?extid=5fe46da6d1ab766ce3ac
compiler:       gcc (Debian 14.2.0-19) 14.2.0, GNU ld (GNU Binutils for Debian) 2.44
userspace arch: i386
syz repro:      https://syzkaller.appspot.com/x/repro.syz?x=12b2fd83580000
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=11c3efb5580000

Downloadable assets:
disk image (non-bootable): https://storage.googleapis.com/syzbot-assets/98fce4d0b21b/non_bootable_disk-a79543c1.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/3855cc981d3a/vmlinux-a79543c1.xz
kernel image: https://storage.googleapis.com/syzbot-assets/41446fb6e147/bzImage-a79543c1.xz

The issue was bisected by AI to:

commit a05829a7222e9d10c416dd2dbbf3929fe6646b89
Author: Johannes Berg <johannes.berg@intel.com>
Date:   Fri Jan 22 15:19:43 2021 +0000

    cfg80211: avoid holding the RTNL when calling the driver

reasoning:      https://syzkaller.appspot.com/ai_job?id=e661e8fa-ec4d-416b-878b-868a2d90b31b

AI-generated root cause summary:
cfg80211_wext_siwscan() in net/wireless/scan.c (called under rtnl_lock() without
wiphy_lock) checks rdev->scan_req || rdev->scan_msg without holding
rdev->wiphy.mtx, and then acquires wiphy_lock and unconditionally overwrites
rdev->scan_req = creq without re-checking. Racing against a scan started under
wiphy_lock without rtnl_lock() (such as nl80211_trigger_scan() or
cfg80211_conn_scan()) causes cfg80211_wext_siwscan() to clobber the active
rdev->scan_req, fail rdev_scan() with -EBUSY (because mac80211's local->scan_req
is already set), reset rdev->scan_req to NULL, and free only creq. When the
original scan completes via __ieee80211_scan_completed() ->
cfg80211_scan_done(), intreq matches neither rdev->scan_req nor
rdev->int_scan_req, triggering the WARN_ON at net/wireless/scan.c:1229 and
leaking both the original scan request and its net_device reference.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=5fe46da6d1ab766ce3ac

AI patch candidate, your feedback is welcome:
wifi: cfg80211: hold wiphy mutex throughout WEXT scan handlers
https://lore.kernel.org/all/d0e7c9ac-8cae-46c5-b980-1aae522e5624@mail.kernel.org/T/

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+5fe46da6d1ab766ce3ac@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: a05829a7222e ("cfg80211: avoid holding the RTNL when calling the driver")

------------[ cut here ]------------
intreq != rdev->scan_req && intreq != rdev->int_scan_req
WARNING: net/wireless/scan.c:1229 at cfg80211_scan_done+0x207/0x5c0 net/wireless/scan.c:1229, CPU#1: kworker/u33:8/1169
Modules linked in:
CPU: 1 UID: 0 PID: 1169 Comm: kworker/u33:8 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
Workqueue: events_unbound cfg80211_wiphy_work
RIP: 0010:cfg80211_scan_done+0x207/0x5c0 net/wireless/scan.c:1229
Code: b8 00 00 00 00 00 fc ff df 48 89 fa 48 c1 ea 03 80 3c 02 00 0f 85 8e 03 00 00 4d 39 bc 24 f8 f9 ff ff 74 09 e8 fa d2 ad f6 90 <0f> 0b 90 e8 f1 d2 ad f6 4c 89 fa 48 b8 00 00 00 00 00 fc ff df 48
RSP: 0018:ffffc90006bef9b8 EFLAGS: 00010293
RAX: 0000000000000000 RBX: ffff88806a370028 RCX: 0000000000000000
RDX: ffff888025f54b80 RSI: ffffffff8b621734 RDI: ffff88804e4301b8
RBP: 0000000000000000 R08: 0000000000000000 R09: 0000000000000000
R10: ffffffff928df25f R11: 0000000000000000 R12: ffff88804e4307c0
R13: 1ffff92000d7df39 R14: ffff88804e432678 R15: ffff88806a370000
FS:  0000000000000000(0000) GS:ffff88809508d000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 000000005810d1fc CR3: 000000005236c000 CR4: 0000000000352ef0
Call Trace:
 <TASK>
 __ieee80211_scan_completed+0x33d/0xe30 net/mac80211/scan.c:515
 ieee80211_scan_work+0x472/0x2010 net/mac80211/scan.c:1198
 cfg80211_wiphy_work+0x2ba/0x550 net/wireless/core.c:609
 process_one_work+0xaeb/0x1b20 kernel/workqueue.c:3522
 process_scheduled_works kernel/workqueue.c:3606 [inline]
 worker_thread+0x5ef/0xe50 kernel/workqueue.c:3687
 kthread+0x373/0x450 kernel/kthread.c:436
 ret_from_fork+0x730/0xd60 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245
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
