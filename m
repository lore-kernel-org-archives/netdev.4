Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795926829;
	b=tgRm9yf/KwAN0FYs38uzHgsGP2pYYlePJdo2SZM8Azz+5BibpQ/S7sgaTS3fMeYgNJH/
	 JXRDsXCFSWDjXyDqVjoW/86EcSoALQOXKsyGOlKyJ72rMEYilFAwKyzejOVKa0S5XSH6A
	 CZs0h++sJbBChssoppY2347A2xk0+zaxmrMBWT15W2E89lWUjeKWawoMi9irUgSRUGpee
	 kKQ/reZe3gR4fAVd12UAW8dSZ+xosJXp0QBvNWHOAdy+GVIoWURxKTrJkEA2ivYP05TtL
	 ByXt9cLt6L+zzYbaGh16/f4DiBE7oThTbuEAqNi+SXLnxSeH5zlp5bOXo8GmFZBZTMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795926829;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=NG4gtxa5P5y0zt8fPZZ9kKWqvrtPgqo/0fiTjnGosxk=;
	b=nKMl9V98iR5VlhS9eKZSxmVA1VZE4UrApiUBoVLEOL/8KZGWhOa/dkOkAJIBcd7MxTLW
	 yoNx3BQnV3IMPw5gqzcaogcfnVK1gzH3nJ6y0b0I98diibpUJc1TjcNCjc4Ic33GIGAkY
	 sANeJB1WKKNve/kyYHMiPM06ZbUiH23Ec0STPnvl0Ho+3ARrBzmVDryGJtSE5qurvm0e7
	 Ul308fdf4ZAisCIu8BC5JhuZKa2nbtdFSdUptUrXbSDj5ao1gE/rTu3OTH75BuxCj9sEt
	 EURdpjmo/miNjb1+ru6p5+yoAEhEFNUDm3FKC8ZEyocrYqPJFi8hg+mJyLBGE3zLpAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77894606A31C
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 04:33:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77894606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4ea2c058e67so9803410b6e.1
        for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 20:33:49 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795926828; x=1796531628;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NG4gtxa5P5y0zt8fPZZ9kKWqvrtPgqo/0fiTjnGosxk=;
        b=JpQw0q3rSK0G3gbRtowvSbyIOQYoCmbNV238O3p1e3zgBFOaVYGc8n7Lu3Sh3y1AE5
         5dyxllqlZFbTTZ7woszOOnV4eL2vfkROYfi4cw5eJB0LbOrzGymoqOEqctHAL8z7+n2u
         G+ggv5GepD+k3OrYAqoF1EfV/BoR1BnmAWtgnLJ4D67y/LpgWP3Q4dTkmL3JGNIwCX1d
         hvhl0TJSNmTFXo0F/I67g/Ae6pK9N4ecUpoQFcw/zqgj5jtNpLc4i+zpFq8R3CdSDpgH
         BDOraxlExIC7I+MHjtBTP5RQCHC7HAQrTeTfylIBvtVsdhFgRY0i/roiYRnUoEkRffUf
         bsTg==
X-Forwarded-Encrypted: i=1; AL+hErFDMd/z8l1mHlovxp87+nadCiklezM9jN7VToesdUDTXrWiotrBw5ziC18cmjgTNZ5FRVR5XcE=@vger.kernel.org
X-Gm-Message-State: APuU4Z979t6PwtBDyObBPTE4ue6VhjBuaPKeGQLiSbnuKEKzXlkz8v7w
	IMCUr6i1rg0P+QCP1rjAWHNiYsKlYF+LFMu6eqjUJ/6C3dxovRV2yN9bafBlUoQIeXWHkB2drgc
	e6I+piOK+KjL+WsXp6nDzlzVNOkgopWPSyGDxgfBEuZ9wl4AR9f+bTK8PTYU=
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:2391:b0:4f4:3790:660b with SMTP id
 5614622812f47-57a0a60d67amr29849253b6e.29.1795926828456; Sat, 28 Nov 2026
 20:33:48 -0800 (PST)
Date: Sat, 28 Nov 2026 20:33:48 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b0bab2c.218a765f.b2f5d.01e3.GAE@google.com>
Subject: [syzbot] Monthly bridge report (Nov 2026)
From: syzbot <syzbot+list086aad87cc7c2e9225e3@syzkaller.appspotmail.com>
To: bridge@lists.linux.dev, idosch@nvidia.com, linux-kernel@vger.kernel.org, 
	netdev@vger.kernel.org, razor@blackwall.org, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello bridge maintainers/developers,

This is a 31-day syzbot report for the bridge subsystem.
All related reports/information can be found at:
https://syzkaller.appspot.com/upstream/s/bridge

During the period, 0 new issues were detected and 0 were fixed.
In total, 5 issues are still open and 47 have already been fixed.

Some of the still happening issues:

Ref Crashes Repro Title
<1> 10      Yes   WARNING in nf_ct_bridge_post
                  https://syzkaller.appspot.com/bug?extid=a8ba738fe2db6b4bb27f
<2> 206     Yes   INFO: rcu detected stall in br_handle_frame (6)
                  https://syzkaller.appspot.com/bug?extid=f8850bc3986562f79619
<3> 7       Yes   INFO: task hung in br_ioctl_stub (2)
                  https://syzkaller.appspot.com/bug?extid=6bdeba54c73aa6a6219d

---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

To disable reminders for individual bugs, reply with the following command:
#syz set <Ref> no-reminders

To change bug's subsystems, reply with:
#syz set <Ref> subsystems: new-subsystem

You may send multiple commands in a single email message.
