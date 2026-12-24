Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798072466;
	b=pkJd8TF0yZHq/zLLxi37VSU5dcR9ItH7LbNlkjvOm/C79XpAakxqIPED2yVEd1NPZBKG
	 I2HMF1vv/lAxV1yCej5a8cts4yDIHfzGdD2vvpmnx8S1VhLqE7ct1E4N7rUyyRbS7hP19
	 lT+f8AN0xhpbi/2eWA24PESeWwoH0JgqtBYj5h4c8hc0LEN7JOEkyVriAURSeqJiY1cyX
	 PPWA178MUonoZyjfGHFcvpsNbmSvgISFxeY1aKZXqtu/cJuO3dH1V4dUI6/bLFQ2I9l1S
	 e9BUopnguO/Iao7aDva/4kXi8ub9+tbpRha4/W1ZKaWj+cXLEzO5T0fr63EjfE1g8BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798072466;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=Wkuy/CVzhWOxcnlyUqyVoc5FqqzANUtAfuQ4pPtsqvY=;
	b=wAs37MWJ/ySK/ykwB2ArzXs4mGvbJeKP9WiXpXEpHVOwnzIMWPBDbjhnSXXr0M5w68+C
	 dHEQzbgCvkPhoL9KzcOMan/bdDpqYbX0/9prTfNV4sH+Jya1k2msLF+jQicSROLtWN4er
	 U74WGVzorltlKFogNqTsWdSMR+Iyrek0NdHuJ20N478OmcBolaZMIDwIO4z3LT1v4zCFp
	 ZiGW2pYndK6JyIXIqfAiq/fkCyhQ2swIJgaAKfywGdXHM2XWLF13NPI/IaIz54HQWvBa6
	 xtums1dPA1pHzDkG8j02NAqm4bCdQw7Qwkn2/h6ANd1IQYXjONLjZH7LxElT/SnqUaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.135
Received: from mail-oo2-f7.google.com (mail-oo2-f7.google.com [74.125.231.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4178A606A31A
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 00:34:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4178A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oo2-f7.google.com with SMTP id 46e09a7af769-8666a01f6dfso333582a34.0
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 16:34:26 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798072465; x=1798677265;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wkuy/CVzhWOxcnlyUqyVoc5FqqzANUtAfuQ4pPtsqvY=;
        b=qjOH0JIpBfEL4wIFFpU5+jqKrFpPGRmQiy5wh/wXZEuww/naEtSNoeqbSwEAZeSXDL
         5HTrlUIjRA24a9ByNGZqIaTSHOBAlIkG8UwjkJBp/ynWL/XDofmbKMI9CKM+ZLpUDyXr
         9tiWzFeVX1Fget6J0INr5J7v8XOvP9KsAbwbY5SUKvG/lzcy5qeJz7WEWDCtJOcaQ1+m
         qJgW8y6UvlI1xwu/wGW1kTGHPULeWF3ldhB4RSqqiHY6BuD5mLwydZSXC4sGRZPyM3kq
         0Jv/YlIQ0NqVZ1zygiryvZvAiZ0RwVUvV4vlyPF+vXeCssjCBNtQE8UJjyP1gtTJr79i
         JcuA==
X-Forwarded-Encrypted: i=1; AL+hErE6PPjU6RYkaYXLVZpF3EBJ6EXhP2thyhMIuiTmsfv/8JgWpESpkGGti9u6tfcqinX5fZk6dJc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHurZKDd0FuhhQDasJus3SnfMPNMWiTG065P8pI7AhzD6xXqazf
	Rfw25HoSSIW0F675uv71MvUBrmYvsh8034cwEHnIaKwhaznwPaBkK3RD9GOptAtT4VcmuGDti1Y
	2fdSI6tGWra23PFt4HV63E2tBFObwoEoyFwbew2p4NmwP336GQ5ypnGyXnRY=
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:2389:b0:586:9258:74f5 with SMTP id
 5614622812f47-5899b58ec36mr6841537b6e.5.1798072465350; Wed, 23 Dec 2026
 16:34:25 -0800 (PST)
Date: Wed, 23 Dec 2026 16:34:25 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2c6891.730ae3bf.1c51ce.003a.GAE@google.com>
Subject: [syzbot] [wireless?] WARNING in mac80211_hwsim_tx (3)
From: syzbot <syzbot+aff609de9ebd785bf4b2@syzkaller.appspotmail.com>
To: johannes.berg@intel.com, johannes@sipsolutions.net, 
	linux-kernel@vger.kernel.org, linux-wireless@vger.kernel.org, nbd@nbd.name, 
	netdev@vger.kernel.org, ryder.lee@mediatek.com, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    f0457033b41d Merge tag 'wq-for-7.5' of git://git.kernel.or..
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=11e048ed580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=cbf6201c33b07640
dashboard link: https://syzkaller.appspot.com/bug?extid=aff609de9ebd785bf4b2
compiler:       gcc (Debian 14.2.0-19) 14.2.0, GNU ld (GNU Binutils for Debian) 2.44
userspace arch: i386

Unfortunately, I don't have any reproducer for this issue yet.

Downloadable assets:
disk image (non-bootable): https://storage.googleapis.com/syzbot-assets/98fce4d0b21b/non_bootable_disk-f0457033.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/f935f80dfa97/vmlinux-f0457033.xz
kernel image: https://storage.googleapis.com/syzbot-assets/b9e0c9d7fb25/bzImage-f0457033.xz

The issue was bisected by AI to:

commit d5edb9ae8d568745f893c5c5fa3837d85311b131
Author: Felix Fietkau <nbd@nbd.name>
Date:   Tue Mar 14 09:59:53 2023 +0000

    wifi: mac80211: mesh fast xmit support

reasoning:      https://syzkaller.appspot.com/ai_job?id=cd3c5066-8075-42be-96fa-581cb90a7276

AI-generated root cause summary:
On mac80211 drivers that implement legacy .sta_add/.sta_remove callbacks instead
of .sta_state (such as non-MLO mac80211_hwsim), a mesh peer station added
without NL80211_STA_FLAG_AUTHENTICATED remains in IEEE80211_STA_NONE with
sta->uploaded == false and uninitialized sta->sta.drv_priv (sp->magic == 0).
Such a station can still be installed as an active mesh path's next_hop via
NL80211_CMD_NEW_MPATH/SET_MPATH (mesh_path_fix_nexthop()), and
mesh_fast_tx_cache() caches the path without checking sta->uploaded or
WLAN_STA_AUTHORIZED (unlike ieee80211_check_fast_xmit()). On subsequent frames,
ieee80211_mesh_xmit_fast() calls __ieee80211_xmit_fast() with this unuploaded
sta; ieee80211_queue_skb() returns false because ieee80211_get_txq() rejects
!sta->uploaded, causing execution to fall through to ieee80211_tx_frags().
Unlike __ieee80211_tx(), ieee80211_tx_frags() does not clear control.sta when
!sta->uploaded, so it passes the unuploaded station directly to drv_tx(),
triggering WARN_ON(sp->magic != HWSIM_STA_MAGIC) in mac80211_hwsim_tx().

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=aff609de9ebd785bf4b2

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+aff609de9ebd785bf4b2@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: d5edb9ae8d56 ("wifi: mac80211: mesh fast xmit support")

------------[ cut here ]------------
sp->magic != HWSIM_STA_MAGIC
WARNING: drivers/net/wireless/virtual/mac80211_hwsim_main.c:258 at hwsim_check_sta_magic drivers/net/wireless/virtual/mac80211_hwsim_main.c:258 [inline], CPU#3: syz.4.372/7189
WARNING: drivers/net/wireless/virtual/mac80211_hwsim_main.c:258 at hwsim_check_sta_magic drivers/net/wireless/virtual/mac80211_hwsim_main.c:255 [inline], CPU#3: syz.4.372/7189
WARNING: drivers/net/wireless/virtual/mac80211_hwsim_main.c:258 at mac80211_hwsim_tx+0x1f17/0x2a20 drivers/net/wireless/virtual/mac80211_hwsim_main.c:2248, CPU#3: syz.4.372/7189
Modules linked in:
CPU: 3 UID: 0 PID: 7189 Comm: syz.4.372 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
RIP: 0010:hwsim_check_sta_magic drivers/net/wireless/virtual/mac80211_hwsim_main.c:258 [inline]
RIP: 0010:hwsim_check_sta_magic drivers/net/wireless/virtual/mac80211_hwsim_main.c:255 [inline]
RIP: 0010:mac80211_hwsim_tx+0x1f17/0x2a20 drivers/net/wireless/virtual/mac80211_hwsim_main.c:2248
Code: b6 58 1b 89 de e8 29 15 90 fa 84 db 0f 85 e5 ee ff ff e8 0c 1b 90 fa c7 44 24 38 0f 00 00 00 e9 0c ff ff ff e8 fa 1a 90 fa 90 <0f> 0b 90 e9 7c e5 ff ff 48 8b 44 24 10 48 05 88 04 00 00 48 89 44
RSP: 0018:ffffc900217e6f58 EFLAGS: 00010283
RAX: 00000000000002d5 RBX: 0000000000000000 RCX: ffffc90038000000
RDX: 0000000000080000 RSI: ffffffff877f30e6 RDI: 0000000000000005
RBP: ffff888071fbed90 R08: 000000006d537749 R09: 0000000000000000
R10: 0000000000000001 R11: 0000000000000000 R12: 0000000000000000
R13: ffffc900217e7110 R14: ffff88805c9732c0 R15: ffff88804f1b0f00
FS:  0000000000000000(0000) GS:ffff88809553e000(0063) knlGS:00000000f541db40
CS:  0010 DS: 002b ES: 002b CR0: 0000000080050033
CR2: 000000000c327ea8 CR3: 000000006d2ba000 CR4: 0000000000352ef0
Call Trace:
 <TASK>
 drv_tx net/mac80211/driver-ops.h:38 [inline]
 ieee80211_tx_frags+0x5c9/0xa70 net/mac80211/tx.c:1810
 __ieee80211_xmit_fast+0x834/0x2b70 net/mac80211/tx.c:3894
 ieee80211_mesh_xmit_fast+0xbc1/0x1260 net/mac80211/mesh.c:823
 __ieee80211_subif_start_xmit+0xb36/0x16a0 net/mac80211/tx.c:4484
 ieee80211_subif_start_xmit+0xf8/0x7c0 net/mac80211/tx.c:4741
 __netdev_start_xmit include/linux/netdevice.h:5471 [inline]
 netdev_start_xmit include/linux/netdevice.h:5480 [inline]
 xmit_one net/core/dev.c:4072 [inline]
 dev_hard_start_xmit+0x121/0x760 net/core/dev.c:4088
 __dev_queue_xmit+0x1bef/0x48d0 net/core/dev.c:5104
 dev_queue_xmit include/linux/netdevice.h:3485 [inline]
 packet_xmit+0x24b/0x320 net/packet/af_packet.c:277
 packet_snd net/packet/af_packet.c:3179 [inline]
 packet_sendmsg+0x32eb/0x5010 net/packet/af_packet.c:3211
 sock_sendmsg_nosec net/socket.c:798 [inline]
 __sock_sendmsg net/socket.c:816 [inline]
 sock_write_iter+0x560/0x5d0 net/socket.c:1267
 new_sync_write fs/read_write.c:580 [inline]
 vfs_write+0x6af/0x1040 fs/read_write.c:672
 ksys_write+0x1f8/0x250 fs/read_write.c:724
 do_syscall_32_irqs_on arch/x86/entry/syscall_32.c:79 [inline]
 __do_fast_syscall_32+0x14d/0x8e0 arch/x86/entry/syscall_32.c:286
 do_fast_syscall_32+0x32/0x70 arch/x86/entry/syscall_32.c:311
 entry_SYSENTER_compat_after_hwframe+0x84/0x8e
RIP: 0023:0xf702efbc
Code: d2 74 05 c1 e8 0c 89 02 8b 5d fc 31 c0 c9 c3 90 90 90 90 90 90 90 90 90 90 90 90 90 90 90 0f 1f 00 51 52 55 89 e5 0f 34 cd 80 <5d> 5a 59 c3 90 2e 8d b4 26 00 00 00 00 8d b4 26 00 00 00 00 58 b8
RSP: 002b:00000000f541d50c EFLAGS: 00000292 ORIG_RAX: 0000000000000004
RAX: ffffffffffffffda RBX: 0000000000000005 RCX: 0000000080000e40
RDX: 000000000000000e RSI: 0000000000000000 RDI: 0000000000000000
RBP: 0000000000000000 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000000
R13: 0000000000000000 R14: 0000000000000000 R15: 0000000000000000
 </TASK>
----------------
Code disassembly (best guess):
   0:	d2 74 05 c1          	shlb   %cl,-0x3f(%rbp,%rax,1)
   4:	e8 0c 89 02 8b       	call   0x8b028915
   9:	5d                   	pop    %rbp
   a:	fc                   	cld
   b:	31 c0                	xor    %eax,%eax
   d:	c9                   	leave
   e:	c3                   	ret
   f:	90                   	nop
  10:	90                   	nop
  11:	90                   	nop
  12:	90                   	nop
  13:	90                   	nop
  14:	90                   	nop
  15:	90                   	nop
  16:	90                   	nop
  17:	90                   	nop
  18:	90                   	nop
  19:	90                   	nop
  1a:	90                   	nop
  1b:	90                   	nop
  1c:	90                   	nop
  1d:	90                   	nop
  1e:	0f 1f 00             	nopl   (%rax)
  21:	51                   	push   %rcx
  22:	52                   	push   %rdx
  23:	55                   	push   %rbp
  24:	89 e5                	mov    %esp,%ebp
  26:	0f 34                	sysenter
  28:	cd 80                	int    $0x80
* 2a:	5d                   	pop    %rbp <-- trapping instruction
  2b:	5a                   	pop    %rdx
  2c:	59                   	pop    %rcx
  2d:	c3                   	ret
  2e:	90                   	nop
  2f:	2e 8d b4 26 00 00 00 	cs lea 0x0(%rsi,%riz,1),%esi
  36:	00
  37:	8d b4 26 00 00 00 00 	lea    0x0(%rsi,%riz,1),%esi
  3e:	58                   	pop    %rax
  3f:	b8                   	.byte 0xb8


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
