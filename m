Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796661283;
	b=dRcJFf2q0cIV7UPJW4Ion1H8AlcVyowgZh8+Hfzvgcw/93+IerHx5KJ5DRNZGZGbKxMq
	 3GbMfqEStwAnf86JJqJNQBXj7cJfQSms/bk0no3JMXDTa0opthb8HBR2Zm43JGp8XnFHz
	 7f165EM7heS8eX1OxI4TyiHHdruDq+xAPXNugL3VAt5suj7rwXMopBCSJ4KiTiC5jE6XM
	 KnMmdnxDSRzB5BUWGA2oblTz7ERKxzkim7R0fjX8mOUBC7lLgEK0StYItSdnM4T4R9ner
	 3DnP+0nNt5fLg59F/a+MeFqoB9GDSwQ525nymyqYS+genmDYOH0pZPpN+3XC94vbUPQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796661283;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=936G6f0c/v+5nsMeUdUUGyKgYK7c4wcde6j6c850ajo=;
	b=MedjuCaKhYUtMwuHoiEh5WGuVVYfLk5byOwqIPIdCLST8ObATlETzGfC25XHK0OVRBK2
	 EKr0u67dpkj2YkpYo+qA8J9UVcC/9aMa9VCpm+l+Y67MbMtyRlnhrls9VuiFWtNVvL4VU
	 cdF1uRoZjm2r566cm0h70mevxRuNJWAu0WXLH4U0wCOP7lwnvGk5Yp8smrSjTcoKZ6BcF
	 JgIctAcXGHfyX/PCYBPOvwqgzYPxv+n/pkwoB6nAl86tPG7JhRJCZBqbEHzX8NpVRbsZe
	 NRgEoD4cGhKdzQ60GVIz7KcJcuob6hLyosJtpH4Ptl4elL2HJXemcUWlIo0xU44qhNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="VQlcQY/5";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F584606A31D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 16:34:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F584606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VQlcQY/5
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-921e1922e92so36259606d6.3
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 08:34:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796661282; cv=none;
        d=google.com; s=arc-20260327;
        b=looLTBE0XWJCQrXfsbGoYIIR6D1PXYexWl5qkQO49iH28RvNiFh/aJoIbw8NC59l1j
         0e9UriHgkIfPK2m9UyHZarI3z+MIqCsSPV/kQXuACN/323XzVwnsozsSXPtb1jmeHoF6
         QuTwkQld9QqdLnH1eB1Ia8ddA+ZpwXl2qiczH00do2sAsZbkAXtVLTHHgOlzhofBgHnF
         rUfvUR7eAh2dwXd21hAw9yfjZcwK2ewpdJdU26cS6Mkb/GQmi0iYcmmqIlvJhSC1zi1U
         Hrlza8g3Zzmdec6jF+sZGcAY3AL/NKOfsEc3DwRvlf27LgDsqUHJyE9dW0pB2OCvN13Y
         yHKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=936G6f0c/v+5nsMeUdUUGyKgYK7c4wcde6j6c850ajo=;
        fh=gJjhyI/k9HLQTl/XxepzOfMi2bGg4mmDjvagBGu6g6Y=;
        b=gab5MWT82FCiwCOdAOaCpcn1HxWjfti8uEHvbWOHgYevIPlkWO4qdC/tEuabIEALhi
         SWg4mDHS11eXafkP/Nan+1SGzAG4Ri9qJAjq2u+xR7YQljukj5hQj8RlAiM+Yybilk8w
         +MqdVGYzjwq8V30mytXDqwH88ZAYtFiQdC0kGO7X1/yxzBtwbNr2SY0iwrL8/ihxGeeE
         Pdy+We05BK42s5bYZlro3r8XWIGAcPMTUqQoeXv+pqsViedjqc6xsUj4kSGeY8luzoAL
         EM5nRpbEP2kC7m2S8bUh6Kp7nnwaYGxAU3FGR90E+KMvVxnBreKjGIclaxfzdHnHkKo7
         oyfA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796661282; x=1797266082; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=936G6f0c/v+5nsMeUdUUGyKgYK7c4wcde6j6c850ajo=;
        b=VQlcQY/58mhr3BshmlPFnmWbyF5SimfuQKMrQ2k0UrFHpMt9sjoiHhQ+uLAGle+jYw
         KHoeC8vdC+e0xETYWS8zm+L0ZblSBNkoctSwz8BLe6loOYNaQ/VkfCHFvDoL/Jgl9uZW
         ZsG2LfoFf+fgGHOnobtYyFH3ne3xmM+Nqc9awGkZ5ovqIp2WJFN9rTrmpU/O59OLUpNh
         vO00rdvoIpCEs6n089uHljBRg7X6n2IQ3nmWMi1rcLzMeSnKosaIF3efhbArTplWyaat
         B/wvU5bP2GK+o0oGrp/G6uc9fahEPqEL/mGJkYfHup9llfD23NDyTOwy3LqAWWuB/TQx
         ndRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796661282; x=1797266082;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=936G6f0c/v+5nsMeUdUUGyKgYK7c4wcde6j6c850ajo=;
        b=xGBPHzyBcW2cVGyKoiwJeu3sdblAgcyyCUCAaEDlmqyE9joVQXmSncc7U2npV/KLmu
         7qWX9RCH6FB5vTrWTV8zIEyGhGpv5vCJ5S60TlNN1oaWhJHgvTDYs2x1Jlz/RZtvRU2H
         1Ivm2X4bXF+VeOjF8+Bo1IwMPiKVtAMW0eEyM73ZAt0CWpxh8kA7RUZQCGgCavfo3mO5
         zvCw8OvbeQym8XCR3naRVhRwJ/TTTNcW/tY1JPm6YcIa1qvIgfyD65puURJKZ5jFL7Sv
         7OOK1W8cIYM7vVd0/neSKZkSQ20lhEcNMUWv0lxXNhlDAn9Ax+17bw8CB1kX/MJEaPGw
         jLNw==
X-Forwarded-Encrypted: i=1; AL+hErGSK1svQnodkD/0v4PVo9kwA0cUSFViAtqRCyDr5ashl3kXQTk84ELa5Zn9D7tO75z09Ratl3w=@vger.kernel.org
X-Gm-Message-State: AB4q+uGflWYRqIEn/59ipQgN1Ymy6952yFhzzRd/4MdRz4Jkwoqxjle8
	+8uS1BzVWutjYGXpu+V+akqDy0Rhucf03TlhEsnTf/KF9gJfHgENGSsWR5pRwzT54ofWZhG9RE4
	BlEBDn7HGqMR7UsZIo7+awTl2280CVLNtqwopw6Qd
X-Gm-Gg: AZFdTZcqBsS4Guxys0dotNhTVa7V8rOaA0QhM5ZOxfc2kEp1akwcZfxMB29S+4EUCBS
	YYnNWcotFt/M5oLWxchtQrExI96n62Y8ouA7vv9PodvzZkiTtdyBpIggnl7li6CuD7Z8RNSwgqv
	pjMRc5avfEVyVmyTKj7SMRapmCWMm2CYPnet9w7ScVEQWcAYcriPw33C8dMNuwKvjkHQVDr23nI
	MsahIBWpzPcmaD0uvrDknMHUyFzScqOlv01qrmWMKf/QK1shuPyxuTMHf3y5u6BhPlBopZH0qIG
	/6hEtqCFK50qBuZkWLNgD7YDVVlexQvKFm2PzdRX9xQjBfNnzFq+iESMFnfF0SYYiR//KsEPrlO
	sjaoBEz8z8saoc55sWZ0pOG8ysVGCnBAJ3C3J1RzyAziCC65Xy/dw3+iWgK/m1tRwGfLmt3KIR8
	t5bA+rLUlaSzvL4IPVJolbSn0=
X-Received: by 2002:ad4:5aa2:0:b0:921:dfc3:1de7 with SMTP id
 6a1803df08f44-921e267ebf9mr172634196d6.10.1796661281020; Mon, 07 Dec 2026
 08:34:41 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201085814.82573-1-alex000young@gmail.com> <6b16d881.7375a9b9.1d867b.110d.GAE@google.com>
In-Reply-To: <6b16d881.7375a9b9.1d867b.110d.GAE@google.com>
From: Pimyn Girgis <pimyn@google.com>
Date: Mon, 7 Dec 2026 17:34:28 +0100
X-Gm-Features: Aa3M54opACBisu7ZtxGl9KXB8V5iNij_GBADxm7NagAk6FIDmwVvW1WP3rfBKWQ
Message-ID: <CAJWNTGxGD0asuog1wj6US4vcTB1GK88YOdqdiqpQm=CDKkBjFA@mail.gmail.com>
Subject: Re: [syzbot ci] Re: netfilter: conntrack: serialize helper extension allocation
To: syzbot ci <syzbot+ci53d57d49879c4422@syzkaller.appspotmail.com>
Cc: alex000young@gmail.com, coreteam@netfilter.org, davem@davemloft.net, 
	edumazet@kernel.org, fw@strlen.de, kuba@kernel.org, netdev@vger.kernel.org, 
	netfilter-devel@vger.kernel.org, pabeni@redhat.com, pablo@netfilter.org, 
	willemb@google.com, syzbot@lists.linux.dev, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

#syz upstream


On Mon, Dec 7, 2026 at 5:02=E2=80=AFPM syzbot ci
<syzbot+ci53d57d49879c4422@syzkaller.appspotmail.com> wrote:
>
> syzbot ci has tested the following series
>
> [v1] netfilter: conntrack: serialize helper extension allocation
> https://lore.kernel.org/all/20261201085814.82573-1-alex000young@gmail.com
> * [PATCH net] netfilter: conntrack: serialize helper extension allocation
>
> and found the following issue:
> INFO: trying to register non-static key in nf_ct_helper_ext_add
>
> Full report is available here:
> https://ci.syzbot.org/series/6761df87-b76d-4b3c-80ff-3b3a54bb4242
>
> ***
>
> INFO: trying to register non-static key in nf_ct_helper_ext_add
>
> tree:      net
> URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/netde=
v/net.git
> base:      229a3df3965f65d673a40b89433518812091eee5
> arch:      amd64
> compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
> config:    https://ci.syzbot.org/builds/ac38eb7b-80da-4211-9d9f-aff64c934=
cfe/config
> syz repro: https://ci.syzbot.org/findings/10737bbe-8ad3-46bd-b701-be3b829=
48430/syz_repro
>
> INFO: trying to register non-static key.
> The code is fine but needs lockdep annotation, or maybe
> you didn't initialize this object before use?
> turning off the locking correctness validator.
> CPU: 0 UID: 0 PID: 5897 Comm: syz.0.17 Not tainted syzkaller #0 PREEMPT(f=
ull)
> Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.=
16.2-1 04/01/2014
> Call Trace:
>  <TASK>
>  dump_stack_lvl+0xe8/0x150 lib/dump_stack.c:120
>  assign_lock_key+0x133/0x150 kernel/locking/lockdep.c:1028
>  register_lock_class+0xcc/0x2e0 kernel/locking/lockdep.c:1343
>  __lock_acquire+0x10c/0x2de0 kernel/locking/lockdep.c:5162
>  lock_acquire+0x115/0x350 kernel/locking/lockdep.c:5942
>  __raw_spin_lock_bh include/linux/spinlock_api_smp.h:182 [inline]
>  _raw_spin_lock_bh+0x36/0x50 kernel/locking/spinlock.c:205
>  spin_lock_bh include/linux/spinlock.h:353 [inline]
>  nf_ct_helper_ext_add+0x23/0xb0 net/netfilter/nf_conntrack_helper.c:187
>  xt_ct_set_helper net/netfilter/xt_CT.c:94 [inline]
>  xt_ct_tg_check+0x5d6/0xa00 net/netfilter/xt_CT.c:204
>  xt_ct_tg_check_v0+0x191/0x2c0 net/netfilter/xt_CT.c:251
>  xt_checkentry_target net/netfilter/x_tables.c:1115 [inline]
>  xt_check_target+0x619/0xca0 net/netfilter/x_tables.c:1138
>  check_target net/ipv4/netfilter/ip_tables.c:511 [inline]
>  find_check_entry net/ipv4/netfilter/ip_tables.c:553 [inline]
>  translate_table+0x17a1/0x1f70 net/ipv4/netfilter/ip_tables.c:717
>  do_replace net/ipv4/netfilter/ip_tables.c:1136 [inline]
>  do_ipt_set_ctl+0xa53/0xe20 net/ipv4/netfilter/ip_tables.c:1635
>  nf_setsockopt+0x26f/0x290 net/netfilter/nf_sockopt.c:101
>  do_sock_setsockopt+0x17c/0x1b0 net/socket.c:2399
>  __sys_setsockopt net/socket.c:2424 [inline]
>  __do_sys_setsockopt net/socket.c:2430 [inline]
>  __se_sys_setsockopt net/socket.c:2427 [inline]
>  __x64_sys_setsockopt+0x13d/0x1b0 net/socket.c:2427
>  do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
>  do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
>  entry_SYSCALL_64_after_hwframe+0x77/0x7f
> RIP: 0033:0x7f0941da9b59
> Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f=
7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff=
 ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
> RSP: 002b:00007f0942d26028 EFLAGS: 00000246 ORIG_RAX: 0000000000000036
> RAX: ffffffffffffffda RBX: 00007f0942035fa0 RCX: 00007f0941da9b59
> RDX: 0000000000000040 RSI: 0000000000000000 RDI: 0000000000000003
> RBP: 00007f0941e3a18b R08: 0000000000000248 R09: 0000000000000000
> R10: 0000200000000080 R11: 0000000000000246 R12: 0000000000000000
> R13: 00007f0942036038 R14: 00007f0942035fa0 R15: 00007ffe2b8be498
>  </TASK>
> BUG: sleeping function called from invalid context at ./include/linux/sch=
ed/mm.h:322
> in_atomic(): 1, irqs_disabled(): 0, non_block: 0, pid: 5897, name: syz.0.=
17
> preempt_count: 201, expected: 0
> RCU nest depth: 0, expected: 0
> INFO: lockdep is turned off.
> Preemption disabled at:
> [<0000000000000000>] 0x0
> CPU: 0 UID: 0 PID: 5897 Comm: syz.0.17 Not tainted syzkaller #0 PREEMPT(f=
ull)
> Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.=
16.2-1 04/01/2014
> Call Trace:
>  <TASK>
>  dump_stack_lvl+0xe8/0x150 lib/dump_stack.c:120
>  __might_resched+0x36a/0x4c0 kernel/sched/core.c:9250
>  might_alloc include/linux/sched/mm.h:322 [inline]
>  slab_pre_alloc_hook mm/slub.c:4673 [inline]
>  slab_alloc_node mm/slub.c:5011 [inline]
>  __do_kmalloc_node mm/slub.c:5530 [inline]
>  __kmalloc_node_track_caller_noprof+0xec/0x720 mm/slub.c:5662
>  __do_krealloc mm/slub.c:7075 [inline]
>  krealloc_node_align_noprof+0x19a/0x390 mm/slub.c:7096
>  nf_ct_ext_add+0x1f3/0x4a0 net/netfilter/nf_conntrack_extend.c:126
>  nf_ct_helper_ext_add+0x2f/0xb0 net/netfilter/nf_conntrack_helper.c:188
>  xt_ct_set_helper net/netfilter/xt_CT.c:94 [inline]
>  xt_ct_tg_check+0x5d6/0xa00 net/netfilter/xt_CT.c:204
>  xt_ct_tg_check_v0+0x191/0x2c0 net/netfilter/xt_CT.c:251
>  xt_checkentry_target net/netfilter/x_tables.c:1115 [inline]
>  xt_check_target+0x619/0xca0 net/netfilter/x_tables.c:1138
>  check_target net/ipv4/netfilter/ip_tables.c:511 [inline]
>  find_check_entry net/ipv4/netfilter/ip_tables.c:553 [inline]
>  translate_table+0x17a1/0x1f70 net/ipv4/netfilter/ip_tables.c:717
>  do_replace net/ipv4/netfilter/ip_tables.c:1136 [inline]
>  do_ipt_set_ctl+0xa53/0xe20 net/ipv4/netfilter/ip_tables.c:1635
>  nf_setsockopt+0x26f/0x290 net/netfilter/nf_sockopt.c:101
>  do_sock_setsockopt+0x17c/0x1b0 net/socket.c:2399
>  __sys_setsockopt net/socket.c:2424 [inline]
>  __do_sys_setsockopt net/socket.c:2430 [inline]
>  __se_sys_setsockopt net/socket.c:2427 [inline]
>  __x64_sys_setsockopt+0x13d/0x1b0 net/socket.c:2427
>  do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
>  do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
>  entry_SYSCALL_64_after_hwframe+0x77/0x7f
> RIP: 0033:0x7f0941da9b59
> Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f=
7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff=
 ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
> RSP: 002b:00007f0942d26028 EFLAGS: 00000246 ORIG_RAX: 0000000000000036
> RAX: ffffffffffffffda RBX: 00007f0942035fa0 RCX: 00007f0941da9b59
> RDX: 0000000000000040 RSI: 0000000000000000 RDI: 0000000000000003
> RBP: 00007f0941e3a18b R08: 0000000000000248 R09: 0000000000000000
> R10: 0000200000000080 R11: 0000000000000246 R12: 0000000000000000
> R13: 00007f0942036038 R14: 00007f0942035fa0 R15: 00007ffe2b8be498
>  </TASK>
> ip_tables: iptables: counters copy to user failed while replacing table
>
>
> ***
>
> If these findings have caused you to resend the series or submit a
> separate fix, please add the following tag to your commit message:
>   Tested-by: syzbot@syzkaller.appspotmail.com
>
> ---
> This report is generated by a bot. It may contain errors.
> syzbot ci engineers can be reached at syzkaller@googlegroups.com.
>
> --
> You received this message because you are subscribed to the Google Groups=
 "syzkaller-bugs" group.
> To unsubscribe from this group and stop receiving emails from it, send an=
 email to syzkaller-bugs+unsubscribe@googlegroups.com.
> To view this discussion visit https://groups.google.com/d/msgid/syzkaller=
-bugs/6b16d881.7375a9b9.1d867b.110d.GAE%40google.com.



--=20
=E2=B2=A0=E2=B2=9F=E2=B2=93=E2=B2=99=E2=B2=8F=E2=B2=9B =E2=B2=84=E2=B2=89=
=E2=B2=B1=E2=B2=A3=E2=B2=85=E2=B2=93=E2=B2=9F=E2=B2=A5 - Pimyn Girgis
Software Engineer
Kernel Dynamic Analysis
pimyn@google.com
