Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798634016;
	b=a31nkcCEeKrTS7xAzhzgrAC0nxVeCZYb8526KEQjx6ylYsRQ0YUvZfoMPgIk2nkMXo8f
	 l/i1ZAYKcalkR+PRGV+RMv0o4+7eEBW0llBEHwHB2KIu9Ejlc/sJDLAPZoLd3INwztP+a
	 iJ4kdnsT+nYeaZXaUYeBpdN6XXwjDLd25DFS1qR7pxZ4YULki2OIvXZ0XAqe/LrGFSLag
	 ByD+2uM0wJRwtMI3hWBxW6E7SyQDFevT1QLBfieZQA47MqZ5hoCdIulVZs9VRorUQjeLM
	 /p+OM+O+5ASS1cNQWooQNqFMOtTF1c6arIMP6SPxyB0GppVHCBJ2IpWLp3HSqaD4B9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798634016;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=58v6JpfRbVTw8mlj8utFtEHu1e9SSvg5tFqu5Oi52K8=;
	b=4iPiDY/Mo8PV6at2jvRVIt8ew3Up3aCgSUyG9e+BN03ifxSEs5Isez71t3q3SGncSwO8
	 FHdvjZjOEMtp2zp5yQYJeYB4ZlxhRVncHu+NtncPb7jhJziCvJGuhSFNSyoxoP7+7VW9B
	 NUrxav8QMpOgjy355wWmLoq6knupPrTyHh0ATV38LrGf4e7ATWKj1Iwad3qZtTHjuBVbB
	 hEUG4Sla4aNyZ67hMBA1FCYwQJfHTG2vrKcIuMdXaPaLUJQnyKXHi229tZ0sxSGX6OsoF
	 wbgqeiy/TKT/JxFd10Mq4AOKm+jo60x2ur2iif/4qhulzWIBxrRwrFVYpfyVILQUn2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48FC9606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 12:33:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48FC9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4c734afb8deso7541502b6e.1
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 04:33:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798634015; x=1799238815;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=58v6JpfRbVTw8mlj8utFtEHu1e9SSvg5tFqu5Oi52K8=;
        b=EIyz0fxsTZ8z8Q+qyxyG9vVLVj/41SzLDx43kEtWg8PsX7fnEP1rM/kXNjWtQmz0P3
         J6C2ztu8SYQ3NjfLGFYfE6NkPomTAnfUhZt8Sg9xiSKnTRZnE7FK71DfkprUNDbYyNlF
         AAimEjenkeOha6swchmfjmiB2cEkj5QfEYW2Tm4NhQsllPJffJuKv1sPyooSFMCX7LOE
         g8isRsdl4K7nF+vLsx60V4ipTukuY+VRCHKxu6vdv7qGU7XftvRlIbzpM/84sPbGIax2
         e92kwN8VBHZFCQfOrgiwj8SlSv9lfu8mOCddxHDjyCQxOo4Z5eMF3ThMXdfayb2FjZYK
         VLAA==
X-Forwarded-Encrypted: i=1; AL+hErG+AcTZhpjcTzSABfpUg6459KahdXpQkJqaPObJz2QVDKQeZFeT5E7CECPpYarFSSSM0FVQK+M=@vger.kernel.org
X-Gm-Message-State: AB4q+uGDmP3DuU6fIBPeAptdaUyhdKczFDQ7cEq7deTKbqfmZA8BFIn7
	QQJYTmDTGB4NHGxJSCsKiUKfwIsn/NcLRbrVVoMQpuFmgeXk59clJePiq9aCwnyTZ5SoF6Xnemu
	qev+8cfWdvTixDVFKAOcnmz+4azIE3b8qJr7r3TjlgNrz3CtWJuSc9bPRBMo=
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:2387:b0:572:e0b1:18e3 with SMTP id
 5614622812f47-589a333f853mr22518405b6e.37.1798634015332; Wed, 30 Dec 2026
 04:33:35 -0800 (PST)
Date: Wed, 30 Dec 2026 04:33:35 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b34fa1f.2bb10d91.2b21c9.0276.GAE@google.com>
Subject: [syzbot] Monthly bridge report (Dec 2026)
From: syzbot <syzbot+listf3b4f7bf99a358deb041@syzkaller.appspotmail.com>
To: bridge@lists.linux.dev, idosch@nvidia.com, linux-kernel@vger.kernel.org, 
	netdev@vger.kernel.org, razor@blackwall.org, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello bridge maintainers/developers,

This is a 31-day syzbot report for the bridge subsystem.
All related reports/information can be found at:
https://syzkaller.appspot.com/upstream/s/bridge

During the period, 0 new issues were detected and 0 were fixed.
In total, 6 issues are still open and 47 have already been fixed.

Some of the still happening issues:

Ref Crashes Repro Title
<1> 65      Yes   BUG: workqueue lockup in batadv_tt_purge
                  https://syzkaller.appspot.com/bug?extid=61b202fdc410840f0198
<2> 10      Yes   WARNING in nf_ct_bridge_post
                  https://syzkaller.appspot.com/bug?extid=a8ba738fe2db6b4bb27f
<3> 472     Yes   INFO: rcu detected stall in sys_unlink (3)
                  https://syzkaller.appspot.com/bug?extid=c4f62ba28cc1290de764
<4> 457     Yes   INFO: rcu detected stall in sys_socket (10)
                  https://syzkaller.appspot.com/bug?extid=de8e83db70e8beedd556
<5> 212     Yes   INFO: rcu detected stall in br_handle_frame (6)
                  https://syzkaller.appspot.com/bug?extid=f8850bc3986562f79619

---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

To disable reminders for individual bugs, reply with the following command:
#syz set <Ref> no-reminders

To change bug's subsystems, reply with:
#syz set <Ref> subsystems: new-subsystem

You may send multiple commands in a single email message.
