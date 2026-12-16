Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797453225;
	b=Fu2wlvlJfoSrmnJs4JbiKdnW0vYCRaW1OxPf9Q/HfYDbv5P75/IcuBcUoCLOrvX0iQZG
	 u5da2sp12M+ywxfHPVbb5wurR1mYK/Q0DX2Ci03czYx6TX7WViwcxz3i0QMHqam+JRNV6
	 H2VUK9y6IaF1m3pRrGc5F0vhZSkSKEKbWoajjwJ27ZcxeyLtKugpoYRZIm7fu9rcJmZ4j
	 YwmqDDdLohVa8YNFCJRTVCGPzatxmsd/TbfdF+HxufQICmeak2aSgQxw2DanP4u57iVMQ
	 YK3+NGkozb1aobCKMbecKTYNe2KevUvP5/5OKjv86e3wGmPVtONyB42Z4084uCKCWaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797453225;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=3D02b0HdzviR2B1AfI+qBNhi/uV9agaLxk1O604NX28=;
	b=OqbhMYyysj2z57erfdJZYd2ru05UDDFjDcC8PNaq655aSPmJIJL4oyUeAWRaU/qkvpJu
	 Jmcxu2bc4tTWWGr/jtt595GYx9DjCUgt0Iq3qHVrfhBvfsxrtMu7trt0bgqRhoNUGCQDZ
	 XKvmoRWGQ9IDimjVe4RdoTb+qGPIkOUDkmJyPZLmijo8qiXoZstKswGrksg5AB1qfz4fA
	 6+SVwDEacPr0riuK2wG7hiSvnWVFLEbjkZBqGv2Ub/6EmIC+0/igidUYL/TVcHbOgqPj/
	 kbODlt36xsy6o4w+Pc8TubYdfZ+6oEicghdIF3TApUVIJA5ySILtLKaTASI8uTPlaDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.161.72
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com [209.85.161.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89321606A6AD
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 20:33:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89321606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oo1-f72.google.com with SMTP id 006d021491bc7-7150e6da54bso79601eaf.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 12:33:45 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797453224; x=1798058024;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3D02b0HdzviR2B1AfI+qBNhi/uV9agaLxk1O604NX28=;
        b=jskeoh11PjF/tKmQrqGwZc/wKpD+HVbY6ZSMKOWPwO414SENQbxwVRrItQDOU1Pyw1
         58xw+fpIGzcgvSwCBvOq2z8PlIZAw2rhKe9qT7BWULFFb5v8V90EeTuNLqo2HyvLGems
         PQedIDWAfVPeMVc2kh/ch/oBSb6QwbpuyUCstdOnwgzQ4NY9t4gYXPHS0c7d3WoCXpc8
         f4YVKMX3+9l0aj/fPmYEdbvANRGYAG5pIuL//RsWK5E3+0qAeNplQewERipjlwhxkjjm
         8pTal6upK8e8nEkR86dHMZv/JKatuK3hy3z0npP89/hTeLSuT2Gl7zSvoST8ajVv9tBG
         XT/Q==
X-Forwarded-Encrypted: i=1; AL+hErEoXhTDp6JnClNbK1xHChOnZY+tfFpRZCiu8VxlrCKP/r+oDdds1JVVtw9novG2nAUTV/EBjQI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFmaszdPee2G+qmDLJ/8sXP1XasEI5eCHwIQwm7oAI+ZMZPddsw
	mwLJdlmaUmErhkNzshC8gYvlqRC2zCq8xnZkjW5n3ZORAP0cgGFgAiMrt6B8ATmjQk1vdKpksON
	PaXUMACLtfmNmQpP66JUpuFNQ0z67O/Px7yBeR2IAYYaFvcTE7Uvy/EjiHKo=
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6820:a003:b0:717:da:ba31 with SMTP id
 006d021491bc7-71ff83942b7mr2318106eaf.78.1797453224463; Wed, 16 Dec 2026
 12:33:44 -0800 (PST)
Date: Wed, 16 Dec 2026 12:33:44 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b22f5a8.4d0c2b3a.33b95a.000a.GAE@google.com>
Subject: [syzbot] Monthly wireguard report (Dec 2026)
From: syzbot <syzbot+list0603dae75075aefb6e08@syzkaller.appspotmail.com>
To: Jason@zx2c4.com, linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
	syzkaller-bugs@googlegroups.com, wireguard@lists.zx2c4.com
Content-Type: text/plain; charset="UTF-8"

Hello wireguard maintainers/developers,

This is a 31-day syzbot report for the wireguard subsystem.
All related reports/information can be found at:
https://syzkaller.appspot.com/upstream/s/wireguard

During the period, 1 new issues were detected and 1 were fixed.
In total, 5 issues are still open and 23 have already been fixed.
There is also 1 low-priority issue.

Some of the still happening issues:

Ref Crashes Repro Title
<1> 170     Yes   BUG: workqueue lockup in wg_packet_encrypt_worker
                  https://syzkaller.appspot.com/bug?extid=ce2a09d03fdc079a46e9
<2> 84      No    KCSAN: data-race in wg_index_hashtable_lookup / wg_packet_decrypt_worker
                  https://syzkaller.appspot.com/bug?extid=434045ea68296f3f0219
<3> 8       No    BUG: workqueue lockup in wg_ratelimiter_gc_entries
                  https://syzkaller.appspot.com/bug?extid=4610f17b25e845477657

---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

To disable reminders for individual bugs, reply with the following command:
#syz set <Ref> no-reminders

To change bug's subsystems, reply with:
#syz set <Ref> subsystems: new-subsystem

You may send multiple commands in a single email message.
