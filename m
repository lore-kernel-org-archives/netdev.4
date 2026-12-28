Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798461241;
	b=VVuDt7QlmOncdabupnAm0qGlURjAEP+YP3rB7RaGlqvr1pAajQy48Rm/3mmrD897JJ0M
	 T21nJ03x+Do7nhAbqIkQOcggXHTUJkmO0KsRCeJqXOHDWWpTw/ohzjoS8Wp7w88ur0Ohx
	 BX+9WNDvcBhdAQ+sHxQDufxq+exmmdVnLCWBfrsCcsUEacAZMTw+bFtXhuUOD3t6EF3x9
	 0sY8d150cIk9CGSAvzDqWQF+ga0/PDgeNDeEOuqOE8t1Cv5qiLQSxZ2bGuvXDv1pINxHX
	 z6cnbbN0kjqxA9WQ4PLm+e61CzpkrO7PaHg4FrJ2I2YRl/LCSHXM5b9fn8YpM3aSy5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798461241;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=LMPaRNnEcrNQP4z3eC4PCeBFKQxKNX8/KA4NAZgNzSI=;
	b=NV2wL/Q63iuhaTrdXs9gc4I7BgAkvNBo8gZVUqw0JTCaEeFwqLuiMFWB68gpRC2sQDbw
	 6D7+8zsAGha3SgudnURGkcIe5XnjVieFXXZJ+jg1w7f3E9YXBAVrVL3L/oyRJQ5d4cfDa
	 +nd36IeCmyYBE1o3SWUsI4qoi5GpsLbswceA2HbpAThedAtPPmgh4s57ImGV8siK+mYVR
	 WwWYiGxIeFs6AihJ8unrQKICaa7CHqUqpehQtTEzO81tAo+IKr0tQnyMPXh76owUjlmCC
	 d3fj+FDkxOuFWOfOtLve0xnA1Lk/3ibAxmA536BVQimbKPYfwEtWpISWwtO0c7H3bxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.210.69
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A933D606A687
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 12:34:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A933D606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-8686dab1237so22316a34.1
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 04:34:00 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798461240; x=1799066040;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LMPaRNnEcrNQP4z3eC4PCeBFKQxKNX8/KA4NAZgNzSI=;
        b=nTf1/0NFXnaAEKO3JtLGqWq+yFsa8H/+PNY42NFMcyvZ5XfanJkPLDXBcSvMU+1ERa
         s2ve4ik4tPwBONCqjWOGgKXea5ANhIdx3Lwzn3rVTfCPnv132GKlwgH7ZIRCxlZkUWSD
         IuIJjh01Zb9LZhmGn939iFstkbVvbuVQqNCjyK0KNG+oNxsx/AkTXDmhix6FF0Y3nmZN
         umBBSookwtRAQUw0Fi1CxSxsCJCusvi9LBDm3oKNIZwafjWmCKEfFLQtONytFhIHkcLE
         Mag6IaUT31CNCmfYKiVqbzvaYGm8sfq2k5BkpEmsvkEJ20kD/b5dhZf7k3Ysjh+jb+xB
         wdbw==
X-Forwarded-Encrypted: i=1; AL+hErEUg1dRBLOhrK+S1YuBu3KZrH1ZyVLR0GB1G0JKtGwCM7M6I8LNZPhEmeI630jHtFOORVI6Gmo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFYTR03pcr/cZMunAt94mUAAQ61GYvfB6UOG12A+1k1spr9ytnG
	qou67+e9QatcXr9WL+mZHUURdthd6QT65wgYQd8BGfECagWcULfkUpt6Owsb1zeLfEUrUjHzAIO
	zNvs/49NYZlIZ8nTQBrPcf5C5OLNoCuDAMmjZC9cMJZTDwSGCJhEA67SvePQ=
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:1713:b0:4e9:df3c:c45c with SMTP id
 5614622812f47-5899c7ba78amr16163132b6e.19.1798461239763; Mon, 28 Dec 2026
 04:33:59 -0800 (PST)
Date: Mon, 28 Dec 2026 04:33:59 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b325737.7f7ffe79.20474.0015.GAE@google.com>
Subject: [syzbot] Monthly net report (Dec 2026)
From: syzbot <syzbot+list4523af4ee7eb3c97b3ee@syzkaller.appspotmail.com>
To: linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello net maintainers/developers,

This is a 31-day syzbot report for the net subsystem.
All related reports/information can be found at:
https://syzkaller.appspot.com/upstream/s/net

During the period, 4 new issues were detected and 6 were fixed.
In total, 44 issues are still open and 1870 have already been fixed.
There are also 34 low-priority issues.

Some of the still happening issues:

Ref  Crashes Repro Title
<1>  8784    Yes   KMSAN: uninit-value in eth_type_trans (2)
                   https://syzkaller.appspot.com/bug?extid=0901d0cc75c3d716a3a3
<2>  1114    Yes   INFO: task hung in tun_chr_close (5)
                   https://syzkaller.appspot.com/bug?extid=b0ae8f1abf7d891e0426
<3>  1109    No    INFO: task hung in netdev_run_todo (4)
                   https://syzkaller.appspot.com/bug?extid=894cca71fa925aabfdb2
<4>  598     Yes   INFO: task hung in nsim_destroy (4)
                   https://syzkaller.appspot.com/bug?extid=8141dcbd23a8f857798a
<5>  565     No    possible deadlock in __ipv6_dev_mc_inc
                   https://syzkaller.appspot.com/bug?extid=afbcf622635e98bf40d2
<6>  169     Yes   INFO: rcu detected stall in rescuer_thread (2)
                   https://syzkaller.appspot.com/bug?extid=d5f7a5097c24c7c2dbbb
<7>  35      Yes   INFO: task hung in inet6_rtm_deladdr (3)
                   https://syzkaller.appspot.com/bug?extid=55141a0ffa0d17f01c71
<8>  5       Yes   kernel BUG in rxrpc_purge_client_connections
                   https://syzkaller.appspot.com/bug?extid=e2f5927fc701355ef101
<9>  4434    Yes   INFO: task hung in addrconf_dad_work (5)
                   https://syzkaller.appspot.com/bug?extid=82ccd564344eeaa5427d
<10> 2595    Yes   INFO: task hung in switchdev_deferred_process_work (3)
                   https://syzkaller.appspot.com/bug?extid=d6bbe0f5705cb8a5aa2b

---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

To disable reminders for individual bugs, reply with the following command:
#syz set <Ref> no-reminders

To change bug's subsystems, reply with:
#syz set <Ref> subsystems: new-subsystem

You may send multiple commands in a single email message.
