Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796358823;
	b=WBkmtSOxK8X50462kz6f9IfJYLyj50SAHu52F5H+ze04SaA+HNcfaySJqW4M2kMUvb5l
	 iDgyz3aj6k2HGgE72sqI6Wa8zxFv58psfayCsY7w7BlZz/UFH5whuEJsxkfyn4FXtLP/c
	 F+uhqAQg35befpTI42rzqDsmlBS+1k0siHkyyB22YnAdYlWgJG3tnyihOlfLxUe5FZV04
	 r21l6x68Je545I8kOGqIAoCRavsjuyaI1FNje5KZ8KrHHBZgeh+l9VAz3/2XAXiMNjZ1+
	 bn2XL9EspBjNCzTkUafhnzx1apoyUrbK2pLMf+jfNYY78GJ86GQyxrUyLtHu4OqC4Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796358823;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=DKm/lVZ8pmombeqppCByA/k81I+aCwCY5yeOFau0rFU=;
	b=p4bqHiUaeAqFLXRwd8oG411MGizwDY3uz7d87Gy6ABg1twYcyk0wvkvhMXgjyJRaHcmk
	 0SZ1icx6XwftnsXuCXke3D2MqXGKZJapK+ztGWsCrJgKzFZrmMVbUh/6tLghbTy0oyNhT
	 nclknRFRqySvDNFVuIKtwP5zoTXxx8tSIImKOin1q8HSEC/ec1ji0tcICmc1e+V2/159Z
	 HSHEJClRTXWKy5KId1zIKSfxf/IV+Y9POdxt0zGOLLXlsVBgWScjsizGo87gmC4Q2Cd4b
	 r/g20zAOws4LbCjqD+wN7Ief1+IWXwdYCQRh7lhXL+Igbr7WmTUUbp/aReyIciKMDJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.161.71
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD280606A68D
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 04:33:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD280606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-71be386bb06so539377eaf.1
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 20:33:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796358822; x=1796963622;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DKm/lVZ8pmombeqppCByA/k81I+aCwCY5yeOFau0rFU=;
        b=OApNFvq58Ox8czrouWW8yITauLpwjH6Qh1rtQAH1FTf0bB9W24MiSaNuWxUic1ApYi
         EAMS7sq9b5l8GJbwZKfBI96zVqz5mlC87FIGqE3QZF5ndZLafAOQZjpfO1zlsUScrLMk
         RaDPtSk5Rp/Jngx2cftq5WjUG6pUHpsyycEbby5YfcRY8qWZvucqZXvsB4E6LIVP6Bjr
         llWx2Esd8FGWGLZfLtF4jh26lkP2/B25Hu2AV92EDGykEfLgkrk3xHoJUF6uYuF40Tc4
         2c6KIYcpLeBncHBNUNvOyV91kLLmg1r0UeX7WhASyc5OOMrlJBaNgexuQ5zJIsM5xo8B
         XGhg==
X-Forwarded-Encrypted: i=1; AL+hErExU0LKtjYQYjkn42h5XJSTZzxe8bao+AWI2WfE0589fl/bydHXwWCuN/JO/CdsP7E9IeMSJXw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/D5Bo/2TcaUesyC1+dWVUuA8xbkiBkbdvGT6HBWK7Tb+zg28uX
	n3Iw7abDKlRWZ+Wcp8cW1udA8eNeWChlLyTE4b37lIyI54FAoickmz0Vd+/qsSTmcPC/v7Ylb3l
	c9/J4A6VKWSr1KsMQ2GU5IDN4DRZGG34mQZACzqWGkziBSJ+Nm5VKUPiFyVQ=
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6820:c2cc:10b0:71a:f794:49c2 with SMTP id
 006d021491bc7-71bf20764eemr543945eaf.55.1796358821977; Thu, 03 Dec 2026
 20:33:41 -0800 (PST)
Date: Thu, 03 Dec 2026 20:33:41 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b1242a5.22b41460.29d412.0205.GAE@google.com>
Subject: [syzbot] Monthly netfilter report (Dec 2026)
From: syzbot <syzbot+list1b69d18386a0eb9cf6e5@syzkaller.appspotmail.com>
To: fw@strlen.de, linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
	netfilter-devel@vger.kernel.org, pablo@netfilter.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello netfilter maintainers/developers,

This is a 31-day syzbot report for the netfilter subsystem.
All related reports/information can be found at:
https://syzkaller.appspot.com/upstream/s/netfilter

During the period, 0 new issues were detected and 0 were fixed.
In total, 11 issues are still open and 202 have already been fixed.
There are also 2 low-priority issues.

Some of the still happening issues:

Ref Crashes Repro Title
<1> 162     Yes   INFO: rcu detected stall in rescuer_thread (2)
                  https://syzkaller.appspot.com/bug?extid=d5f7a5097c24c7c2dbbb
<2> 9       Yes   INFO: task hung in nf_tables_valid_genid (3)
                  https://syzkaller.appspot.com/bug?extid=83439cb981624bd8d068
<3> 207     Yes   INFO: rcu detected stall in br_handle_frame (6)
                  https://syzkaller.appspot.com/bug?extid=f8850bc3986562f79619
<4> 160     Yes   INFO: rcu detected stall in NF_HOOK (2)
                  https://syzkaller.appspot.com/bug?extid=34c2df040c6cfa15fdfe
<5> 152     Yes   INFO: task hung in nfnetlink_rcv_msg (5)
                  https://syzkaller.appspot.com/bug?extid=c4b20b80ee6a7a2f5012
<6> 112     No    WARNING in nf_conntrack_cleanup_net_list (2)
                  https://syzkaller.appspot.com/bug?extid=122256c3e2bf6ec9f928

---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

To disable reminders for individual bugs, reply with the following command:
#syz set <Ref> no-reminders

To change bug's subsystems, reply with:
#syz set <Ref> subsystems: new-subsystem

You may send multiple commands in a single email message.
