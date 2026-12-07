Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646817;
	b=DnONdKZqBr7K/k8+QPv1W+4Zrjf1ipyJEgghCH2sGTLW7W2x3Rip1tYK+wQhQ1VJYWZJ
	 kIJhX7FZZwMNB060nspnZw5jzHisLAX4yblmIBKJmh81Ok3uneZRbiREPmlnqGn88RSQD
	 H429e6J0Q3CxoD5AcAaVmWaon3JAfLauSrjWFqHxhJ2zlv73Np5lcOlpXfb/v2NUG5xb/
	 wEeqX9SwVswGPkE+1bJjax+z5eg4m0Me7ZaJj0g2X+KUJfOXqvkdtMwysKq6PAk7wB6w9
	 SolAqIoQAyv6/jeLrZhnOOVUU8IwozJpj0Zk2vxDfTHDddAzOfVqnAPr5m9yNBaL+Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646817;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=FXlUis8Uwh3z9vM81tChHWmulYX08aoNRzzIJtAXvC8=;
	b=ONfhzf8mT83nf7zAAFyvfm4rH8kfGjoBHh+t++Ta5RNJSB0Jxrtgc0Ildr/yJL6bYkL6
	 OffQoRC9IbXX7zuRWJo5c5d8HWGkhFZbDhJKrnr/JPhswee39OZedDTSYfjTFp9t33Dqq
	 Mi2Vkq2vg/ejlQC9ruUEgjt0U3IrBQZHYXTQ3m8QDNrP9nxx7/ezZQBS2Yfjkgl5DYjYy
	 TtkKsYyaui9/B7Uqvcu/dy0BQVET9BxZZufmx6caaNglIpqeAZxHQ5KWQhrpgaRmh4RGR
	 Yb0B3x3YMgY3tnRRLZtkEqpWK6yOa/KlUpk4LBtcAiiZDpWY8JZhHW/n61bJyaWDLwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 704B4606A685
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 12:33:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 704B4606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-57eec0f63e8so2887646b6e.2
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 04:33:37 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796646816; x=1797251616;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FXlUis8Uwh3z9vM81tChHWmulYX08aoNRzzIJtAXvC8=;
        b=YF8EiL7zt9XwFeEff8x0MdDDMQ9S2SJ/JZhRgmWask3+7mzUpC0IF1QvxbvobYsgeZ
         sIT0YhtlmriFEDDHYG0fb3pi/uMSm36DXk/FV48gBrHVHD6reYD6aeiYOWGLGkpHf+mj
         I0+J1e+sHzkv8jcEU7vIhOK3n9yE8k2/IjyI1/p/nfD2O4qy9iQCz/JcUsvQhhj6J3nM
         6iszOIePSixkxw3K53kKvU8bRptZZ/Ub65a5nasHQyf1lz2spvQSg/vm8miKLZTaP5xn
         WdZDEiIsMTbWuv8Mr+WNtVHfmAgnnpkGlmJ/KDiIeLI8bAI2YDy6ZA0hg9U0ratE6xq0
         uOgw==
X-Forwarded-Encrypted: i=1; AL+hErGush1p/n5unerjBQkRfZX07mDmtKbbdvZQuClkZ/PHRCSV74XNjGqskr8YJslap8xFRj0ZxGw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+F0Iv+OP0gH1k0yUX6eCZc9+nxGCTRiaxDJ8Bf4raHSmSqYfeN
	N82CtNSPe05njsw5xGaQH1fkyte+IVjv5Ar2t8/6+cOHUJVAiHLBC9exB5FkcnKXD6MKkgPGlR0
	zWyGmf9pSaKk9T/dHjiOEG955osiuvpj6h+yUBT/fhq1LpOMJLSbPKOhEoM8=
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:1811:b0:567:c9d6:b2b2 with SMTP id
 5614622812f47-57f20806496mr8340507b6e.47.1796646816667; Mon, 07 Dec 2026
 04:33:36 -0800 (PST)
Date: Mon, 07 Dec 2026 04:33:36 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b16a7a0.fe9f304b.d2479.019f.GAE@google.com>
Subject: [syzbot] Monthly wireless report (Dec 2026)
From: syzbot <syzbot+list119b17d63ad77c24ff9b@syzkaller.appspotmail.com>
To: linux-kernel@vger.kernel.org, linux-wireless@vger.kernel.org, 
	netdev@vger.kernel.org, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello wireless maintainers/developers,

This is a 31-day syzbot report for the wireless subsystem.
All related reports/information can be found at:
https://syzkaller.appspot.com/upstream/s/wireless

During the period, 0 new issues were detected and 0 were fixed.
In total, 13 issues are still open and 220 have already been fixed.
There are also 7 low-priority issues.

Some of the still happening issues:

Ref Crashes Repro Title
<1> 2528    Yes   INFO: task hung in reg_process_self_managed_hints
                  https://syzkaller.appspot.com/bug?extid=1f16507d9ec05f64210a
<2> 1392    Yes   INFO: task hung in crda_timeout_work (8)
                  https://syzkaller.appspot.com/bug?extid=d41f74db64598e0b5016
<3> 370     Yes   INFO: task hung in ath9k_hif_usb_firmware_cb (3)
                  https://syzkaller.appspot.com/bug?extid=e9b1ff41aa6a7ebf9640
<4> 49      Yes   BUG: workqueue lockup in reg_todo
                  https://syzkaller.appspot.com/bug?extid=b733a65a200ab7aa2cbe
<5> 25      Yes   INFO: task hung in cfg80211_event_work (4)
                  https://syzkaller.appspot.com/bug?extid=5506b2556159a1ab6923
<6> 120     Yes   INFO: task hung in reg_todo (4)
                  https://syzkaller.appspot.com/bug?extid=8f72a490f8e8879ee7e6

---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

To disable reminders for individual bugs, reply with the following command:
#syz set <Ref> no-reminders

To change bug's subsystems, reply with:
#syz set <Ref> subsystems: new-subsystem

You may send multiple commands in a single email message.
