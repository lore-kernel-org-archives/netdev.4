Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797718961;
	b=S4einECsiDMbGBk9i/daq8iPqSvijU6TJWVpCmcRu5wyp5EM7Dm0jhRffRCfKhU1qb3s
	 hfkWFjI8l+AL5qJh/rNW6HHsIy9nXU8Au5ipO2SL6lA09DLE6mhhGKIgRKiCtlozYhpiv
	 Kg0Wybns2GMD0oKs7wg/OenV15jUCSwTy8cf58Ykqiaa/za2FzVpZlKvQl4Mk0RPoM+B+
	 aa68g2wQr02Epb0z9TAyZpSFQsEdo8IflhSPs32mNszVct8I0P1249YZMLVqMSPDzBFeL
	 S+oLlu8UocbIW4rzQoW2+rWQwRp1SENA+qYmsfMcz84xmDIOj7uFZbIfB6u1uafufkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797718961;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=AhyTLdel8Wxt/R9WmHY+51JKiWeK1Z+0rBmk4dJ+Qv8=;
	b=WZMdUF4TOdrLtUxrmpVxz9CkbpVSozgGpuyBRSvgeyhsArl6af0Gz8ueo+tsTQDcZuF4
	 BrZDHGlrriNokdXPdDn5iIvQOPTFms7PWHKUSYYTSzdYgaxKJh8fAv2xrmW7Re9A3qoVh
	 RXJrdqbkJvxyt5SoiEHQfmOgkyGvvurpirABnCNIcpjT9NFoJgOxDVaDy4jz8ew3dkrrl
	 JVVqTblMd7fY1OpTxTPEP91I0oH4fDs+TJNq4aYRfi9WVGeJDCkaOdH5K5Voe1dqaMhI6
	 IpCWf5bmSzD4EjaBsfRPxZyXNAr8+nMOi6OCEW/KSdjZMgZEFgV/9Y06uGyLnxDCERg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.134
Received: from mail-oo2-f6.google.com (mail-oo2-f6.google.com [74.125.231.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A640E606A332
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 22:22:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A640E606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oo2-f6.google.com with SMTP id 46e09a7af769-86520115f81so1244389a34.0
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 14:22:40 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797718959; x=1798323759;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AhyTLdel8Wxt/R9WmHY+51JKiWeK1Z+0rBmk4dJ+Qv8=;
        b=a8kJxvo87jSoBaEIWYH+WRmU7pFPaoTwcejbY5UyUKAens0TTLoyn4mS7b7cxtVOs1
         QZJzEDn/gMsK9MCDwJ1r2Ba36lVWxoPw0F69d/20yiu+MF7pTpA+A0/uvzconiSR7eey
         RsyAsIwEXhg0K7rXi31a1ando5Ajqn1oc3M2mF3IJ1VPI5q4khV57kMucBdNici9s0tQ
         2ha23SmNhKPSx6mnQcleRt7wzJvS1BRLw975OTahw81mokK6W8K8sHXMG+bxmp5X8UJX
         nRerZ18/I1096qf9nUW9ISPWq1dtjzwpl38m2pBa1XyO+khOGpgt9yjFMLpOTbOebqZE
         uZuQ==
X-Forwarded-Encrypted: i=1; AL+hErG0llbUp1koQpUxw4lJDE0kSr0XPNV+zxIw2UztyRGqmunMxJ3jQw2Gu9Laxaj8PiKuQo4p4/U=@vger.kernel.org
X-Gm-Message-State: AB4q+uGijamfUtjzA1nQRYd9GalRvkxkNKP/yubTfaGjMD+snKowtNyP
	44OQbW+3YxBkI17VXMrYeNjgaQ8O4VsfX4qxtakY2napp3EUzyTSAWb8UIe7PSb261qrFgF2Hiu
	OH/Mw35fpd/Bl6bUyTW/6oXoXPQCPgwqtNkPOSgTZkN9t8yzSzy1qbnb+iq4=
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:1388:b0:574:6f37:6728 with SMTP id
 5614622812f47-58543b9f111mr2061331b6e.67.1797718959734; Sat, 19 Dec 2026
 14:22:39 -0800 (PST)
Date: Sat, 19 Dec 2026 14:22:39 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2703af.5704dc2f.1201c0.0005.GAE@google.com>
Subject: [syzbot] [net?] KCSAN: data-race in fq_pie_reset / fq_pie_timer
From: syzbot <syzbot+35aa3f316d1a1d6b905e@syzkaller.appspotmail.com>
To: davem@davemloft.net, edumazet@kernel.org, horms@kernel.org, 
	jhs@mojatatu.com, jiri@resnulli.us, kuba@kernel.org, 
	linux-kernel@vger.kernel.org, netdev@vger.kernel.org, pabeni@redhat.com, 
	syzkaller-bugs@googlegroups.com, willemb@google.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    9e74372f2d5d Merge tag 'fsverity-fix-for-linus' of git://g..
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=1250a76d580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=56904b035e217f5a
dashboard link: https://syzkaller.appspot.com/bug?extid=35aa3f316d1a1d6b905e
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8

Unfortunately, I don't have any reproducer for this issue yet.

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/b843f5f7a726/disk-9e74372f.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/8e5524edc47e/vmlinux-9e74372f.xz
kernel image: https://storage.googleapis.com/syzbot-assets/861f7409b83e/bzImage-9e74372f.xz

AI-generated root cause summary:
During qdisc teardown, __qdisc_destroy() in net/sched/sch_generic.c invokes
qdisc_reset() -> fq_pie_reset() without holding the qdisc lock and before
calling ops->destroy() (fq_pie_destroy()), which is where fq_pie's adapt_timer
is stopped via timer_delete_sync(). Furthermore, shutdown_scheduler_queue() and
dev_graft_qdisc() reassign dev_queue->qdisc_sleeping before calling qdisc_put(),
causing fq_pie_timer() to lock noop_qdisc's (or the replacement qdisc's) lock
via qdisc_root_sleeping(sch) rather than sch's lock. As a result, fq_pie_timer()
can run concurrently in softirq context with fq_pie_reset(), racing on struct
fq_pie_flow fields such as flow->backlog and flow->vars.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=35aa3f316d1a1d6b905e

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+35aa3f316d1a1d6b905e@syzkaller.appspotmail.com

netdevsim netdevsim1 netdevsim2 (unregistering): unset [0, 0] type 1 family 0 port 8472 - 0
netdevsim netdevsim1 netdevsim1 (unregistering): unset [0, 0] type 1 family 0 port 8472 - 0
netdevsim netdevsim1 netdevsim0 (unregistering): unset [0, 0] type 1 family 0 port 8472 - 0
==================================================================
BUG: KCSAN: data-race in fq_pie_reset / fq_pie_timer

read to 0xffff888138e25e54 of 4 bytes by interrupt on cpu 1:
 fq_pie_timer+0xe4/0x1d0 net/sched/sch_fq_pie.c:405
 call_timer_fn+0x36/0x280 kernel/time/timer.c:1749
 expire_timers kernel/time/timer.c:1800 [inline]
 __run_timers kernel/time/timer.c:2375 [inline]
 __run_timer_base+0x40c/0x610 kernel/time/timer.c:2387
 run_timer_base kernel/time/timer.c:2396 [inline]
 run_timer_softirq+0x31/0x70 kernel/time/timer.c:2406
 handle_softirqs+0x109/0x310 kernel/softirq.c:669
 __do_softirq kernel/softirq.c:703 [inline]
 invoke_softirq kernel/softirq.c:542 [inline]
 __irq_exit_rcu+0x40/0xf0 kernel/softirq.c:786
 instr_sysvec_apic_timer_interrupt arch/x86/kernel/apic/apic.c:1062 [inline]
 sysvec_apic_timer_interrupt+0x74/0x80 arch/x86/kernel/apic/apic.c:1062
 asm_sysvec_apic_timer_interrupt+0x1a/0x20 arch/x86/include/asm/idtentry.h:674
 ptep_get include/linux/pgtable.h:496 [inline]
 vmf_pte_changed mm/memory.c:5872 [inline]
 do_anonymous_page mm/memory.c:5624 [inline]
 do_pte_missing mm/memory.c:4798 [inline]
 handle_pte_fault mm/memory.c:6692 [inline]
 __handle_mm_fault mm/memory.c:6844 [inline]
 handle_mm_fault+0x3715/0x3880 mm/memory.c:7011
 do_user_addr_fault+0x3ce/0xde0 arch/x86/mm/fault.c:1343
 handle_page_fault arch/x86/mm/fault.c:1483 [inline]
 exc_page_fault+0x62/0xa0 arch/x86/mm/fault.c:1536
 asm_exc_page_fault+0x26/0x30 arch/x86/include/asm/idtentry.h:595

write to 0xffff888138e25e54 of 4 bytes by task 379 on cpu 0:
 fq_pie_reset+0xfe/0x200 net/sched/sch_fq_pie.c:550
 qdisc_reset+0x51/0x2e0 net/sched/sch_generic.c:1118
 __qdisc_destroy+0x60/0x220 net/sched/sch_generic.c:1157
 qdisc_put net/sched/sch_generic.c:1189 [inline]
 dev_shutdown+0x2e0/0x390 net/sched/sch_generic.c:1558
 unregister_netdevice_many_notify+0x999/0x15e0 net/core/dev.c:12781
 unregister_netdevice_many+0x19/0x20 net/core/dev.c:12865
 ops_exit_rtnl_list net/core/net_namespace.c:188 [inline]
 ops_undo_list+0x21d/0x410 net/core/net_namespace.c:249
 cleanup_net+0x38d/0x5e0 net/core/net_namespace.c:713
 process_one_work kernel/workqueue.c:3512 [inline]
 process_scheduled_works+0x583/0xa90 kernel/workqueue.c:3595
 worker_thread+0x56c/0x770 kernel/workqueue.c:3676
 kthread+0x248/0x2a0 kernel/kthread.c:436
 ret_from_fork+0x146/0x330 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

Reported by Kernel Concurrency Sanitizer on:
CPU: 0 UID: 0 PID: 379 Comm: kworker/u8:6 Not tainted syzkaller #0 PREEMPT(lazy) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 11/25/2026
Workqueue: netns cleanup_net
==================================================================
bond0 (unregistering): (slave veth1_virt_wifi): Releasing backup interface
bond0 (unregistering): Released all slaves
bond1 (unregistering): Released all slaves
bond2 (unregistering): Released all slaves
bond3 (unregistering): Released all slaves
hsr_slave_0: left promiscuous mode
hsr_slave_1: left promiscuous mode
veth0_vlan (unregistering): left promiscuous mode
IPVS: stop unused estimator thread 0...
netdevsim netdevsim0 netdevsim3 (unregistering): unset [0, 0] type 1 family 0 port 20067 - 0
netdevsim netdevsim0 netdevsim3 (unregistering): unset [1, 0] type 2 family 0 port 256 - 0
netdevsim netdevsim0 netdevsim2 (unregistering): unset [0, 0] type 1 family 0 port 20067 - 0
netdevsim netdevsim0 netdevsim2 (unregistering): unset [1, 0] type 2 family 0 port 256 - 0
team0: Port device netdevsim1 removed
netdevsim netdevsim0 netdevsim1 (unregistering): unset [0, 0] type 1 family 0 port 20067 - 0
netdevsim netdevsim0 netdevsim1 (unregistering): unset [1, 0] type 2 family 0 port 256 - 0
netdevsim netdevsim0 netdevsim0 (unregistering): unset [0, 0] type 1 family 0 port 20067 - 0
netdevsim netdevsim0 netdevsim0 (unregistering): unset [1, 0] type 2 family 0 port 256 - 0
veth1_to_bridge: left allmulticast mode
veth1_to_bridge: left promiscuous mode
bridge0: port 1(veth1_to_bridge) entered disabled state
hsr0: left allmulticast mode
hsr_slave_0: left allmulticast mode
hsr_slave_1: left allmulticast mode
hsr0: left promiscuous mode
bridge0: port 1(hsr0) entered disabled state
bond0 (unregistering): Released all slaves
bond1 (unregistering): Released all slaves
bond2 (unregistering): Released all slaves
bond3 (unregistering): Released all slaves
bond4 (unregistering): Released all slaves
bond5 (unregistering): Released all slaves
bond6 (unregistering): Released all slaves
bond7 (unregistering): Released all slaves
bond8 (unregistering): Released all slaves
bond9 (unregistering): Released all slaves
bond10 (unregistering): Released all slaves
bond11 (unregistering): Released all slaves
bond0 (unregistering): Released all slaves
bond1 (unregistering): Released all slaves
bond2 (unregistering): Released all slaves
bond3 (unregistering): Released all slaves
bond4 (unregistering): Released all slaves
bond5 (unregistering): Released all slaves
bond6 (unregistering): Released all slaves
bond0 (unregistering): Released all slaves
bond1 (unregistering): Released all slaves
bond2 (unregistering): Released all slaves
bond3 (unregistering): Released all slaves
bond4 (unregistering): Released all slaves
bond5 (unregistering): Released all slaves
IPVS: stopping backup sync thread 11391 ...
hsr_slave_0: left promiscuous mode
hsr_slave_1: left promiscuous mode
hsr_slave_0: left promiscuous mode
hsr_slave_1: left promiscuous mode
hsr_slave_0: left promiscuous mode
hsr_slave_1: left promiscuous mode
IPVS: stop unused estimator thread 0...
IPVS: stop unused estimator thread 0...


---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

syzbot will keep track of this issue. See:
https://goo.gl/tpsmEJ#status for how to communicate with syzbot.

If the report is already addressed, let syzbot know by replying with:
#syz fix: exact-commit-title

If you want to overwrite report's subsystems, reply with:
#syz set subsystems: new-subsystem
(See the list of subsystem names on the web dashboard)

If the report is a duplicate of another one, reply with:
#syz dup: exact-subject-of-another-report

If you want to undo deduplication, reply with:
#syz undup
