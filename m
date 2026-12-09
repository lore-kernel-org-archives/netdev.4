Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796777309;
	b=mzpJly4fsq50A5oMDCPQa52lEQgsATPAuJcYdbwhobUeGjMGHisqdMt7DY7prgZC4PiI
	 TiFWH/IhNysVfkHT4H0SDU8OAej+ASPkH3CsktJqG5TCSkp/4I+0tQS+/eSEDFmGZoydS
	 VYtESMjA2Z/1rV0zpyH3cgCKC5i3rlUl/T4oWKw74qMW4n9OujASjX/t83Jk8fenD0ZCE
	 Enz0T0ti5jC4s4bvOe2BToBG1n3tTDuf2PKIRPni/4RLUJJFIEBWd2szmCeH4ifrXxaU3
	 WZHGh0AMpb3LWV4PN4Uukdwql8XBdtIwBp7CNU+R6zCHNtzYIInwOL0ZHE3GK7ufzpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796777309;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=8aBAxg+ToZfDpMYcDtuC0JeAC3QwykT0uqFrV8KeRkU=;
	b=i38z/4/kjdvxRj/AVTVDZ/dXKS1eEa5RL6O/sz6jR7H0QcQd6I2vfO0xPwUKBE1C/Vhp
	 sciouZ7anh1CEY6ivOjVEddTy/AKShsuXDdyv56CsoOFewIg2VeerEE3M673VxYMP9bGp
	 0PFME7HQ/gQfjZn/7nsj2WBQhd8T34+Y5Fok1a3vArk84BzeHDfSMBwISe6TF+cz7jPzn
	 h13MJ0NEFGs2VXP8pJxuJd9+jsgjXqSkz5uV6t+yQBCIsPGns2/Nb3nKSe6dddP4G2P1Q
	 rJxlfBdtw08aeWxoRmUKAaa5nvbNnxW6rW5bj3ARksf3QzGKVbdqCju3CcumUQqp4Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.134
Received: from mail-oo2-f6.google.com (mail-oo2-f6.google.com [74.125.231.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34814606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 00:48:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34814606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oo2-f6.google.com with SMTP id 46e09a7af769-862990b7bbbso132620a34.0
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 16:48:28 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796777308; x=1797382108;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8aBAxg+ToZfDpMYcDtuC0JeAC3QwykT0uqFrV8KeRkU=;
        b=ZaNAI4JcyNMhsv5ghAd+UiaDQaAWF9j+5FuKzUwyBoLn/LGOrdfJFaZ0z7XjOH5+pk
         UodVNJV/xQmv3iVmuJj6c2WFFPcY2HvJ9cl4fZleOKrfuG5qf13LBZUYpgJ9AsYwVE4Z
         7mtmMgpA+qF1WXSrKSFmg8JW/gBsu316+9G7L8+eE3yZIRl1zVui3G0gSxVi78rp3HMW
         L/E19SH2DUmj026qAx6c6zZ3+C8JwhjK5bRXr5h84cA97VacHp3j765zB5xOfwQi6ll1
         XpnHX0c4XS6SJewUgEDR0ySw3g2SLe7fiqTnpH/R/fY4EOgZXoSLu30E5N+vi3tOQ4Ho
         DyfQ==
X-Forwarded-Encrypted: i=1; AL+hErEMsW0f5t/hC5TIDv10wmhwy6DnPsM+WjuLwCdG1hwllwDNnNxOBzjcDb3A13i7sZgO4/a4LKE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHB9Tp+uqXnYKKRf6Ph82DpcPkkt+MFUy0k+AsCeTrz6z6P9DAb
	a5KKlPr0nuhe5Zb2xlq75gS4d3OMvYKVbwqyM2V8FeEIHTgCF1DBCo64FzelI/1t8z6sBzuykE2
	GrSpbV8NY6NrcQjyBMmcWP8gIEPYN1xl7TgDpxQ145lYZ6QVL9k6lO9IG66w=
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:1a25:b0:574:54c:4dfb with SMTP id
 5614622812f47-57f93e39010mr892032b6e.15.1796777308171; Tue, 08 Dec 2026
 16:48:28 -0800 (PST)
Date: Tue, 08 Dec 2026 16:48:28 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b18a55c.88da4ad6.39c832.01f4.GAE@google.com>
Subject: [syzbot] [net?] [afs?] KCSAN: data-race in idr_destroy / radix_tree_delete_item
From: syzbot <syzbot+6ec884d5767e64c7dfea@syzkaller.appspotmail.com>
To: davem@davemloft.net, dhowells@redhat.com, edumazet@kernel.org, 
	horms@kernel.org, kuba@kernel.org, linux-afs@lists.infradead.org, 
	linux-kernel@vger.kernel.org, marc.dionne@auristor.com, 
	netdev@vger.kernel.org, pabeni@redhat.com, syzkaller-bugs@googlegroups.com, 
	willemb@google.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    007722b8211f Merge tag 'net-7.4-rc6' of git://git.kernel.o..
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
console output: https://syzkaller.appspot.com/x/log.txt?x=1531b5d9580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=12de098a40e11adc
dashboard link: https://syzkaller.appspot.com/bug?extid=6ec884d5767e64c7dfea
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8

Unfortunately, I don't have any reproducer for this issue yet.

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/52c1f39fbd9b/disk-007722b8.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/fdf892b8b3f1/vmlinux-007722b8.xz
kernel image: https://storage.googleapis.com/syzbot-assets/9573335853f3/bzImage-007722b8.xz

AI-generated root cause summary:
`struct rxrpc_local::conn_ids` is an unlocked `struct idr` designed to be
mutated only by `rxrpc_io_thread()`, but `rxrpc_clean_up_connection()`
unconditionally calls `rxrpc_kill_client_conn()` ->
`rxrpc_put_client_connection_id()` -> `idr_remove(&local->conn_ids, ...)` from
arbitrary teardown contexts including `rxrpc_destroy_call()` scheduled on
`system_wq`. Additionally, `rxrpc_release_sock()` only flushes `rxrpc_workqueue`
(not `system_wq`) before dropping `local->active_users` and stopping
`local->io_thread`, allowing `rxrpc_destroy_local()` to call
`idr_destroy(&local->conn_ids)` concurrently with `idr_remove()` running in
`rxrpc_destroy_call()`. This produces an unsynchronized data race between
`idr_destroy()` writing `idr_rt.xa_head` and
`radix_tree_delete_item()`/`radix_tree_load_root()` reading it, as well as
potential races against `idr_alloc_cyclic()` and `idr_remove()` on
`rxrpc_io_thread()`.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=6ec884d5767e64c7dfea

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+6ec884d5767e64c7dfea@syzkaller.appspotmail.com

==================================================================
BUG: KCSAN: data-race in idr_destroy / radix_tree_delete_item

read (marked) to 0xffff88811c274128 of 8 bytes by task 29 on cpu 1:
 radix_tree_load_root lib/radix-tree.c:391 [inline]
 __radix_tree_lookup lib/radix-tree.c:758 [inline]
 radix_tree_delete_item+0x2e/0x290 lib/radix-tree.c:1420
 idr_remove+0x2f/0x40 lib/idr.c:156
 rxrpc_put_client_connection_id net/rxrpc/conn_client.c:48 [inline]
 rxrpc_kill_client_conn+0x73/0x140 net/rxrpc/conn_client.c:736
 rxrpc_clean_up_connection+0x1f8/0x3c0 net/rxrpc/conn_object.c:335
 rxrpc_put_connection+0x179/0x250 net/rxrpc/conn_object.c:380
 rxrpc_destroy_call+0x1f4/0x2a0 net/rxrpc/call_object.c:694
 process_one_work kernel/workqueue.c:3497 [inline]
 process_scheduled_works+0x583/0xa90 kernel/workqueue.c:3580
 worker_thread+0x56c/0x770 kernel/workqueue.c:3661
 kthread+0x248/0x2a0 kernel/kthread.c:436
 ret_from_fork+0x146/0x330 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

write to 0xffff88811c274128 of 8 bytes by task 6353 on cpu 0:
 idr_destroy+0x156/0x190 lib/radix-tree.c:1564
 rxrpc_destroy_client_conn_ids net/rxrpc/conn_client.c:67 [inline]
 rxrpc_purge_client_connections+0x68/0x140 net/rxrpc/conn_client.c:145
 rxrpc_destroy_local+0x15c/0x190 net/rxrpc/local_object.c:451
 rxrpc_io_thread+0x1f58/0x21a0 net/rxrpc/io_thread.c:579
 kthread+0x248/0x2a0 kernel/kthread.c:436
 ret_from_fork+0x146/0x330 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

Reported by Kernel Concurrency Sanitizer on:
CPU: 0 UID: 0 PID: 6353 Comm: krxrpcio/0 Not tainted syzkaller #0 PREEMPT(lazy) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 11/06/2026
==================================================================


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
