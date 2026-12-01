Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796155400;
	b=p5S7p/t9ELet6g5K5XfWth1398AZOOK96/LYUZMUnTkczoMB7I2tMC8wP343C8/nzUHV
	 k3+K9UGclQX0I6FHoIkkGuztvV8hvtMJNpPaFJyJjQ7YzT76I/at3oxZ1QYx3A1rFXbeC
	 A7q+2BjjvHbQipyM97J4v1a1E1cfbpiU1X2jOJjQ34oPjgCcFkxno49NCiXfSj6ZrJ5Fi
	 IWGIYbTTtLBw2VvElhK8DaAwGBUtZy8UMKdfAp+eGXeGuFxd1PIAn+uST7r378ryMOd0l
	 odsp8YQIATVvlQ0MF3u1Dfp3HB0jy5tkqrK33xAdF41LAyRSP2tYF+mUguT2Gs1LKog==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796155400;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=tAAD9pAWiPe29obmNPBE2PjW6SgmmR9Z2esvaqlh6+w=;
	b=2Lqhc9+1+2DGtTEQHFXGv9gY3IukpB09iNDH+ztIOMaDdhI0MRsHNhDLd7fqQZSqvTsy
	 OdSmNq+EeF6MpOBUJAI2HwFuJLCmYW3AcPQdBg5Xo0ge4LV2NbyRhL89WgUmkEOmxZNLF
	 42wlxwveCXDcTHhH+TbbTy9SlisYBvnC9bai63YU3d5YqsbOc3vZ2lZfqr8hrIhfrdmfG
	 bHnI0A83Mdxo8u4rg3cWAFkpjx2oUvHJfOqwtyYRllaLFiOa7przwuKgiynmn7noRHtNa
	 xZUyoBiOf4TDJrdrxz9zso4dYQe9Bj44NZp+t/QFwSDDdKhwQz/R2wqFxB9E6YTlj/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=berkeley.edu;
	spf=pass smtp.mailfrom=berkeley.edu;
	dkim=pass header.d=berkeley.edu header.i=@berkeley.edu header.a=rsa-sha256 header.s=google header.b="qlmN//z3";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 657B8606A31A
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 20:03:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 657B8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=berkeley.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=berkeley.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=berkeley.edu header.i=@berkeley.edu header.a=rsa-sha256 header.s=google header.b=qlmN//z3
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8d1aec63541so2245850b3a.3
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 12:03:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796155398; cv=none;
        d=google.com; s=arc-20260327;
        b=pzS6xopTzfHpS23WZNOv/X2k4tIPDOIdX58MjYAjhqgJ6Ia/XC2rSNa9eQ1YrO+20L
         BzhYCpy++x4kjdZiTVbKxBgsQ6zYNENoNw2lKbA6Y1nnufVLBBTEQdmmrph0zUnEmtud
         Z6bMrmlwKs49vCJxFjgqwVeMZZ7uxUPNQ43oCmhypDHJ99NyDRFc/WLRsgTYwKSbWCBG
         2mNvGS554rl9OxGkz12e4LvJ1Hh6edmTM3g7+HN9ihvvD4ndm8YpWN1BE4jC105G4u5K
         C1al/TqThv4er8fF4UJkKgAQXZifoQKGA+58vtGeUmHZln6cjiu6Ll+Zku9vSSAM7z7z
         e0VQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=tAAD9pAWiPe29obmNPBE2PjW6SgmmR9Z2esvaqlh6+w=;
        fh=YVihpZVHcm7MS6JRIdVK2quCc2i9IjQLSnSb2G3G4tM=;
        b=DMtgP1WUAd51haoUIoO+3HIEtbsfQ7AnOAUKwoSLUewK8a/gJtpnb1x4vALtdRJDEH
         D+Av8HzvStiNdM9cqlJzWiQDbwS+p2fQUPApRe1TgYhg9+OXrmR40tmHRmEeVZGab159
         /1ybXlS0PoYcXm8b9fVftRP4ij3vF+jaRsv8oSceE+mGT01tPpQeaXnVFbiN79lOT5lw
         lwOpZUhT8iit2RoFy3ydVN47XMZ0xjM8IpRHHJgPfnzmc2i+lvkvAbJjEvfcwCYTF1gZ
         sRNu8N1OGm/6r+Hn4IF9sClGfPgSbCp/CntBRxdGEoVk9J40pTHxnsXYp70OEmCFE3fe
         pzDw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=berkeley.edu; s=google; t=1796155398; x=1796760198; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tAAD9pAWiPe29obmNPBE2PjW6SgmmR9Z2esvaqlh6+w=;
        b=qlmN//z3lRqTf7lIGRHdQCvLgpWVc4rmmNRY4loGDg01r9Z7V0PJYFz4pjgc/BgNoM
         qu5fRO6tBsVFUHW+eqv/dl8TG3Z1ba0M4H3AN8bOKLw31xrb8rd84gaDkTumDYGBeg/l
         u0UxUVBVsIJlI4sGJK7uybdOsw23R9odxGdKK4djsrfLDcH9+nzWj0lsU5wJ3ItaAj+O
         7kutkIT4zG/cJv0B++niv/ZxIqFeTqhkLI8bvQo4TjvqqyVv3ngtiMuRIYp1GTQ2yeu7
         uUaAmCj32cLIsYZUMvNuJFUNFoRkcmimR1DLJ1NaMj+dElqZJ7zs93YBTK5Bh8cLfa2v
         tFpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796155398; x=1796760198;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tAAD9pAWiPe29obmNPBE2PjW6SgmmR9Z2esvaqlh6+w=;
        b=Zx+62NPclX5R5Z1P72UMj0TPzdpI8jNm+zhH+F1ISkt7iY0KR+pEju9Xx/PLb7rsi6
         qVvC+CMV09iSvqBNluehStkz6pPQ/fqjeUoMR+Qz5qlsqEJSVhiQTkZfzU/h6JhEubQ2
         Dm1LonhlGePShMiVH3TH2iNLiEZlwhyyDIzhRRdltNf9ugIPI8UgctP+XF4oUQ6L6cxB
         Gnr8i6rA5NtCgfdr3hPLs1+uUcXWkknvbyzNQLjcyP6h43aGh85G3uxIwoVeYjIIiCWM
         H36jzUXawsXcY6oM6JNhLr9xgYzbQc6EB9JnjBecl72UeOdF+1Nnlr57laF1q/sJLsac
         qaZA==
X-Gm-Message-State: APuU4Z/8ftem1Do5Efz5r3D8x0Jl5fsVCBT0FEZF06agiqhfZTtgiONm
	4MwS1xWLp7g+tsBvV+F1zfkixjmoJEczKYBHqTiQD310+ysVYum2QOyLu8dUCrEgGs6IPpYGtV1
	d6eLdQFsfBQAB+/pCKPlm1fKhsIhd6lVImOnDbtxv
X-Gm-Gg: AZFdTZd1HdsiXnHyIY/wv9m5HH9my8WkrWpY7s/kvve7h9ux1X/ncsGZw7Mio1mmrtx
	fwrSl/zVTZYffsJ41Le4AHTa1Kaom7RM5CXOgKC8ke+0+kdONs40XS/dC+G2dYBkLxHSj6LzPr3
	IdNFIoGOW0woD7W5K8Cxjoy+rkhKsrPkZNv4GnKk93DBH66p2BfaBSdiprSXXiIBzmKEZ4ifmNO
	xY2BtLol3/P8KSFJxJ8Wn1Ap3o0Fo6uje5ZvNdeQL+nzuvzqdTHvIqNCYF+OUxpKlsDnBrtUtKm
	qs2eGKaM0uIfQbaSHdUhVW4y3f6Tr6qdi1LIniD5b9ZmUFr4TJkcULyK2Z5T7xP8AUwhUpOBP8R
	OmrMmZ+MsMH3zOWDP4kB5U5zyCjhuGMF9pdqgzbGNMHivNcXDNOxib5c4I24tkDs8W/ZdpUeDy4
	Jwd6sji7DarYg/oYFI8mM=
X-Received: by 2002:a05:6a20:3219:b0:407:957:5e2 with SMTP id
 adf61e73a8af0-407095706a9mr23082680637.9.1796155397358; Tue, 01 Dec 2026
 12:03:17 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Farhad Alemi <farhad.alemi@berkeley.edu>
Date: Tue, 1 Dec 2026 13:03:06 -0700
X-Gm-Features: Aa3M54rGUBXjVuTpiRlmwD-52ZGCk-HZ8cKzcc_ncI0ckW8_afFZsXhX7SRb2eM
Message-ID: <CA+0ovCgSDKiVasjoHRqR00+qSWp+9E1+aH8D3XEgO6L7GtpjPA@mail.gmail.com>
Subject: [BUG] BUG: unable to handle kernel paging request in asix_resume
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Eric Dumazet <edumazet@google.com>
Cc: netdev@vger.kernel.org, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: multipart/mixed; boundary="0000000000006ce10f06619804ee"

--0000000000006ce10f06619804ee
Content-Type: text/plain; charset="UTF-8"

Hello,

We are reporting the following crash (reproducer attached):
Linux version 7.4.0-rc5-00048-g693c2e04e3f1
Build Config: UpstreamAppArmorKASAN (KASAN + UBSAN, panic_on_warn=1)

[   29.649311][ T7316] usb 1-1: new high-speed USB device number 2
using dummy_hcd
[   29.799942][ T7316] usb 1-1: New USB device found: idVendor=0b95,
idProduct=172a, bcdDevice=0.00
[   29.801165][ T7316] usb 1-1: New USB device strings: Mfr=0,
Product=0, SerialNumber=0
[   29.812101][ T7316] hub 1-1:1.0: bad descriptor, ignoring hub
[   29.812118][ T7316] hub 1-1:1.0: probe with driver hub failed with error -5
[   30.643961][ T7316] asix 1-1:1.0 (unnamed net_device)
(uninitialized): registered mdio bus usb-001:002
[   30.650737][ T7316] asix 1-1:1.0 eth1: register 'asix' at
usb-dummy_hcd.0-1, ASIX AX88172A USB 2.0 Ethernet, 56:fb:67:74:00:cf
[   30.739956][ T9489] kernel tried to execute NX-protected page -
exploit attempt? (uid: 0)
[   30.743866][ T9489] BUG: unable to handle page fault for address:
ffff888020eb4000
[   30.747392][ T9489] #PF: supervisor instruction fetch in kernel mode
[   30.750369][ T9489] #PF: error_code(0x0011) - permissions violation
[   30.751799][ T9489] PGD 1325a067 P4D 1325a067 PUD 1325b067 PMD
8000000020e001e3
[   30.753321][ T9489] Oops: Oops: 0011 [#1] SMP KASAN NOPTI
[   30.754423][ T9489] CPU: 0 UID: 0 PID: 9489 Comm: (udev-worker) Not
tainted 7.4.0-rc5-00048-g693c2e04e3f1 #1 PREEMPT(full)
[   30.756548][ T9489] Hardware name: QEMU Standard PC (Q35 + ICH9,
2009), BIOS 1.17.0-debian-1.17.0-1ubuntu1 04/01/2014
[   30.758571][ T9489] RIP: 0010:0xffff888020eb4000
[   30.759514][ T9489] Code: 00 00 00 00 00 00 00 00 00 00 00 00 00 00
00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
00 00 00 00 00 <00> 00 00 00 00 00 00 00 00 4e 74 8c ff ff ff ff 75 73
62 2d 30 30
[   30.762013][ T9489] RSP: 0018:ffffc9000615f5f8 EFLAGS: 00010293
[   30.762601][ T9489] RAX: ffffffff872ab162 RBX: ffff888024f4b000
RCX: ffff888020521b80
[   30.763416][ T9489] RDX: 0000000000000000 RSI: 0000000000000000
RDI: ffff88810d77eb80
[   30.764176][ T9489] RBP: ffff888024f4b000 R08: ffff888020521b80
R09: 0000000000000002
[   30.764938][ T9489] R10: 0000000000000003 R11: ffff888020eb4000
R12: dffffc0000000000
[   30.765673][ T9489] R13: 0000000000000000 R14: ffff88810d77eb80
R15: ffff888020eb4000
[   30.766398][ T9489] FS:  00007fb1f94509c0(0000)
GS:ffff8880d898d000(0000) knlGS:0000000000000000
[   30.767216][ T9489] CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
[   30.767814][ T9489] CR2: ffff888020eb4000 CR3: 000000001a35b000
CR4: 0000000000752ef0
[   30.768591][ T9489] PKRU: 55555554
[   30.768942][ T9489] Call Trace:
[   30.769302][ T9489]  <TASK>
[   30.769612][ T9489]  ? asix_resume+0x8e/0xb0
[   30.770062][ T9489]  ? usb_resume_both+0x5bc/0xaf0
[   30.770548][ T9489]  ? __pfx_usb_runtime_resume+0x10/0x10
[   30.771098][ T9489]  ? __rpm_callback+0x316/0xa90
[   30.771577][ T9489]  ? ktime_get_mono_fast_ns+0x2d2/0x2f0
[   30.772138][ T9489]  ? __update_runtime_status+0x11e/0x2b0
[   30.772749][ T9489]  ? dev_pm_disable_wake_irq_check+0xb5/0x160
[   30.773340][ T9489]  ? rpm_resume+0xfb1/0x16d0
[   30.773792][ T9489]  ? __pfx_usb_runtime_resume+0x10/0x10
[   30.774336][ T9489]  ? __pfx_rpm_resume+0x10/0x10
[   30.774813][ T9489]  ? __pfx_autoremove_wake_function+0x10/0x10
[   30.775404][ T9489]  ? __pfx__raw_spin_lock+0x10/0x10
[   30.775914][ T9489]  ? _raw_spin_lock_irqsave+0x9c/0x100
[   30.776449][ T9489]  ? __pfx__raw_spin_lock_irqsave+0x10/0x10
[   30.777028][ T9489]  ? stack_depot_save_flags+0x33/0x6e0
[   30.777561][ T9489]  ? rpm_resume+0x876/0x16d0
[   30.778019][ T9489]  ? __pfx_rpm_resume+0x10/0x10
[   30.778495][ T9489]  ? _raw_spin_lock_irqsave+0x9c/0x100
[   30.779028][ T9489]  ? __pfx__raw_spin_lock_irqsave+0x10/0x10
[   30.779601][ T9489]  ? mutex_lock+0x95/0xf0
[   30.780032][ T9489]  ? __pfx_mutex_lock+0x10/0x10
[   30.780548][ T9489]  ? __pm_runtime_resume+0x69/0x90
[   30.781049][ T9489]  ? dev_ethtool+0xcf5/0x2940
[   30.781536][ T9489]  ? __pfx_dev_ethtool+0x10/0x10
[   30.782037][ T9489]  ? inet_ioctl+0x491/0x570
[   30.782506][ T9489]  ? __pfx_inet_ioctl+0x10/0x10
[   30.783047][ T9489]  ? kasan_quarantine_put+0x26/0x180
[   30.783582][ T9489]  ? tomoyo_path_number_perm+0x4c5/0x5d0
[   30.784155][ T9489]  ? dev_ioctl+0x393/0xfc0
[   30.784592][ T9489]  ? sock_do_ioctl+0x23e/0x320
[   30.785061][ T9489]  ? __pfx_sock_do_ioctl+0x10/0x10
[   30.785558][ T9489]  ? sock_ioctl+0x59a/0x7c0
[   30.786010][ T9489]  ? __pfx_sock_ioctl+0x10/0x10
[   30.786491][ T9489]  ? bpf_lsm_file_ioctl+0x9/0x20
[   30.786976][ T9489]  ? __pfx_sock_ioctl+0x10/0x10
[   30.787458][ T9489]  ? __se_sys_ioctl+0xfc/0x170
[   30.787930][ T9489]  ? do_syscall_64+0x128/0x420
[   30.788404][ T9489]  ? clear_bhb_loop+0x40/0x90
[   30.788863][ T9489]  ? entry_SYSCALL_64_after_hwframe+0x77/0x7f
[   30.789452][ T9489]  </TASK>
[   30.789757][ T9489] Modules linked in:
[   30.790150][ T9489] CR2: ffff888020eb4000
[   30.790562][ T9489] ---[ end trace 0000000000000000 ]---
[   30.791066][ T9489] RIP: 0010:0xffff888020eb4000
[   30.791072][ T9489] Code: 00 00 00 00 00 00 00 00 00 00 00 00 00 00
00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
00 00 00 00 00 <00> 00 00 00 00 00 00 00 00 4e 74 8c ff ff ff ff 75 73
62 2d 30 30
[   30.791078][ T9489] RSP: 0018:ffffc9000615f5f8 EFLAGS: 00010293
[   30.791083][ T9489] RAX: ffffffff872ab162 RBX: ffff888024f4b000
RCX: ffff888020521b80
[   30.791088][ T9489] RDX: 0000000000000000 RSI: 0000000000000000
RDI: ffff88810d77eb80
[   30.791092][ T9489] RBP: ffff888024f4b000 R08: ffff888020521b80
R09: 0000000000000002
[   30.791097][ T9489] R10: 0000000000000003 R11: ffff888020eb4000
R12: dffffc0000000000
[   30.791101][ T9489] R13: 0000000000000000 R14: ffff88810d77eb80
R15: ffff888020eb4000
[   30.791106][ T9489] FS:  00007fb1f94509c0(0000)
GS:ffff8880d898d000(0000) knlGS:0000000000000000
[   30.791111][ T9489] CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
[   30.791115][ T9489] CR2: ffff888020eb4000 CR3: 000000001a35b000
CR4: 0000000000752ef0
[   30.791121][ T9489] PKRU: 55555554
[   30.791127][ T9489] Kernel panic - not syncing: Fatal exception
[   30.801395][ T9489] Kernel Offset: disabled
[   30.801945][ T9489] Rebooting in 86400 seconds..


Regards,

--0000000000006ce10f06619804ee
Content-Type: application/octet-stream; name="reproducer.c"
Content-Disposition: attachment; filename="reproducer.c"
Content-Transfer-Encoding: base64
Content-ID: <f_mx54j6qt0>
X-Attachment-Id: f_mx54j6qt0

I2luY2x1ZGUgPGZjbnRsLmg+CiNpbmNsdWRlIDxzdHJpbmcuaD4KI2luY2x1ZGUgPHN5cy9pb2N0
bC5oPgojaW5jbHVkZSA8bGludXgvdXNiL2NoOS5oPgojaW5jbHVkZSA8bGludXgvdXNiL3Jhd19n
YWRnZXQuaD4KCiNkZWZpbmUgRVAwX01BWF9UUkFOU0ZFUiAyNTYKCnN0YXRpYyBjb25zdCBzdHJ1
Y3QgdXNiX2RldmljZV9kZXNjcmlwdG9yIGRldmljZV9kZXNjcmlwdG9yID0gewoJLmJMZW5ndGgg
PSBVU0JfRFRfREVWSUNFX1NJWkUsCgkuYkRlc2NyaXB0b3JUeXBlID0gVVNCX0RUX0RFVklDRSwK
CS5iRGV2aWNlQ2xhc3MgPSBVU0JfQ0xBU1NfSFVCLAoJLmJNYXhQYWNrZXRTaXplMCA9IDY0LAoJ
LmlkVmVuZG9yID0gMHgwYjk1LAoJLmlkUHJvZHVjdCA9IDB4MTcyYSwKCS5iTnVtQ29uZmlndXJh
dGlvbnMgPSAxLAp9OwoKc3RhdGljIGNvbnN0IHVuc2lnbmVkIGNoYXIgY29uZmlndXJhdGlvbl9k
ZXNjcmlwdG9yW10gPSB7Cgk5LCBVU0JfRFRfQ09ORklHLCA5ICsgOSArIDcgKyA3LCAwLCAxLCAx
LCAwLCAwLCAwLAoJOSwgVVNCX0RUX0lOVEVSRkFDRSwgMCwgMCwgMiwgMCwgMCwgMCwgMCwKCTcs
IFVTQl9EVF9FTkRQT0lOVCwgVVNCX0RJUl9JTiB8IDEsIFVTQl9FTkRQT0lOVF9YRkVSX0JVTEss
IDB4MDAsIDB4MDIsIDAsCgk3LCBVU0JfRFRfRU5EUE9JTlQsIFVTQl9ESVJfT1VUIHwgMiwgVVNC
X0VORFBPSU5UX1hGRVJfQlVMSywgMHgwMCwgMHgwMiwgMCwKfTsKCnN0YXRpYyBzdHJ1Y3QgewoJ
c3RydWN0IHVzYl9yYXdfZXZlbnQgaGVhZGVyOwoJc3RydWN0IHVzYl9jdHJscmVxdWVzdCBjdHJs
Owp9IGV2ZW50OwoKc3RhdGljIHN0cnVjdCB7CglzdHJ1Y3QgdXNiX3Jhd19lcF9pbyBoZWFkZXI7
Cgl1bnNpZ25lZCBjaGFyIGRhdGFbRVAwX01BWF9UUkFOU0ZFUl07Cn0gcmVwbHk7CgppbnQgbWFp
bih2b2lkKQp7CglzdHJ1Y3QgdXNiX3Jhd19pbml0IGluaXQgPSB7ICJkdW1teV91ZGMiLCAiZHVt
bXlfdWRjLjAiLCBVU0JfU1BFRURfSElHSCB9OwoJaW50IHJhd19nYWRnZXRfZmQgPSBvcGVuKCIv
ZGV2L3Jhdy1nYWRnZXQiLCBPX1JEV1IpOwoKCWlvY3RsKHJhd19nYWRnZXRfZmQsIFVTQl9SQVdf
SU9DVExfSU5JVCwgJmluaXQpOwoJaW9jdGwocmF3X2dhZGdldF9mZCwgVVNCX1JBV19JT0NUTF9S
VU4sIDApOwoKCWZvciAoOzspIHsKCQlzdHJ1Y3QgdXNiX2N0cmxyZXF1ZXN0ICpjdHJsID0gJmV2
ZW50LmN0cmw7CgkJaW50IGdldF9kZXNjcmlwdG9yOwoKCQlldmVudC5oZWFkZXIubGVuZ3RoID0g
c2l6ZW9mKGV2ZW50LmN0cmwpOwoJCWlmIChpb2N0bChyYXdfZ2FkZ2V0X2ZkLCBVU0JfUkFXX0lP
Q1RMX0VWRU5UX0ZFVENILCAmZXZlbnQpIDwgMCkKCQkJcmV0dXJuIDE7CgkJaWYgKGV2ZW50Lmhl
YWRlci50eXBlICE9IFVTQl9SQVdfRVZFTlRfQ09OVFJPTCkKCQkJY29udGludWU7CgkJcmVwbHku
aGVhZGVyLmxlbmd0aCA9IGN0cmwtPndMZW5ndGggPCBFUDBfTUFYX1RSQU5TRkVSID8gY3RybC0+
d0xlbmd0aCA6IEVQMF9NQVhfVFJBTlNGRVI7CgkJbWVtc2V0KHJlcGx5LmRhdGEsIDB4MDEsIHJl
cGx5LmhlYWRlci5sZW5ndGgpOwoJCWdldF9kZXNjcmlwdG9yID0gKGN0cmwtPmJSZXF1ZXN0VHlw
ZSAmIFVTQl9UWVBFX01BU0spID09IFVTQl9UWVBFX1NUQU5EQVJEICYmCgkJCQkgY3RybC0+YlJl
cXVlc3QgPT0gVVNCX1JFUV9HRVRfREVTQ1JJUFRPUjsKCQlpZiAoZ2V0X2Rlc2NyaXB0b3IgJiYg
KGN0cmwtPndWYWx1ZSA+PiA4KSA9PSBVU0JfRFRfREVWSUNFKQoJCQltZW1jcHkocmVwbHkuZGF0
YSwgJmRldmljZV9kZXNjcmlwdG9yLCBzaXplb2YoZGV2aWNlX2Rlc2NyaXB0b3IpKTsKCQllbHNl
IGlmIChnZXRfZGVzY3JpcHRvcikKCQkJbWVtY3B5KHJlcGx5LmRhdGEsIGNvbmZpZ3VyYXRpb25f
ZGVzY3JpcHRvciwgc2l6ZW9mKGNvbmZpZ3VyYXRpb25fZGVzY3JpcHRvcikpOwoJCWlmIChjdHJs
LT5iUmVxdWVzdFR5cGUgJiBVU0JfRElSX0lOKQoJCQlpb2N0bChyYXdfZ2FkZ2V0X2ZkLCBVU0Jf
UkFXX0lPQ1RMX0VQMF9XUklURSwgJnJlcGx5KTsKCQllbHNlCgkJCWlvY3RsKHJhd19nYWRnZXRf
ZmQsIFVTQl9SQVdfSU9DVExfRVAwX1JFQUQsICZyZXBseSk7Cgl9Cn0K
--0000000000006ce10f06619804ee--
