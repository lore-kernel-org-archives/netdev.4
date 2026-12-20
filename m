Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797786014;
	b=QEiCT6ELO8k25iSZHGYLWYHEtVHB91EEwiwbrYHk1JRvjVGX8YOfQEycps/pz917jOBF
	 9a+wb9V300KTQ0cnzPpx6ZctiZJ0d5AStPyaoemf0v81dV5UU6CVMlLQ/z6D5vFSifN6R
	 Rqn0k8eOSwZWkzTSjhS55xZ9TDDYHPGf2zvujT+71BBf4+ctUImRwfK/PFopMyn8SoiU5
	 Sr1fW3/1eyII56EMBqFj9GflfvKfiWsn3SEF/HTk8vW+ukRlVtdVm0qYg0wr/dSddG7Sd
	 Me0JqaDTJXbL68a8FaegqTkykrhwgfxmvSJuQ1yHKD2no5SMATfghVqXvaxlhxLDltA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797786014;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=V0uo9qsvw4d3sGI/3lC8q/KhSnMD1jD7MppCsfRrG0k=;
	b=Dt23Yhf7V8jBcMCDyobA0MXSAxJGWw8nZtmWGGVeqDnuLBJdFm1sRbIggReem3xwGsX0
	 Uco05oJLPSVhWzowK44Rq+RKCQEGkZQMZ8xltMDC9YxOIiTpAP5YBnm/GiyUBkZTHicQk
	 q2pfDn6J8RPMUpEw8VjPHjfCe2DCSstqWdffmyyc5vJbsyGUYZ74gnhfJ68GIJJ2CeoGK
	 OfSqzE/ZhNc80w/ZLXG278zNBwXWFndyiiWkHrGsfjxgsrev9vpLDF7C5OVGUOjwh68Rp
	 meAdEP+9IKC4PjvjBtJ4T+3csNU8tW6G2kUeKdc1MTiBJpND/xl6hyNTWu9pV7ObaDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="x/6cN92c";
	arc=none smtp.remote-ip=209.85.160.50
Received: from mail-oa1-f50.google.com (mail-oa1-f50.google.com [209.85.160.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73494606A32F
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 17:00:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73494606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x/6cN92c
Received: by mail-oa1-f50.google.com with SMTP id 586e51a60fabf-4932b13c4ccso2382247fac.3
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 09:00:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797786013; x=1798390813; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=V0uo9qsvw4d3sGI/3lC8q/KhSnMD1jD7MppCsfRrG0k=;
        b=x/6cN92cXnQiEI1DEc8yATIqk0be/ctcxMAcneY66Q14U+2aP2W4sVs4z2BqqGS4Sb
         ZQYaRY+ztEfHoVxpdpkcj4eKJpFHb6zLzGkdLDyJqWTHlHUfDWNwex5BwwJo2q195zSa
         cFNLbQiIb3ZIqMjkRWl9O1oFWTcNTC6rZn63qOm3yM92eBemQv+dQYOEAK904+WvJS/O
         CxTF66wuyEk1j4H3fmYZLXi1LrGRcbyi5FTj2Wgf4fwxw89iS/LEPTpM9nW9Z9D1qwDt
         bk4LO8viFRpys9QLqq/A8SwU3sa6B2M0yr71RLeUeNsAgqNN4iswQiteBalMs2qFRKqr
         /P6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797786013; x=1798390813;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V0uo9qsvw4d3sGI/3lC8q/KhSnMD1jD7MppCsfRrG0k=;
        b=oeSykSoUlGWRt9OqIouFIyXUsgs4ucSDVfmwl5GV4A77axfexeOm+HLmPbFbKAHPxa
         0CZQ7/TfacqKWgIt8BhjxDJJ3eJq5Pp8eI8/Fp/2jgmkVtO5V23l52nsNIaHROmhWBfP
         yc2IjLgUt0OFvyn8kyKPkmNGbkBEYPpxn9UZCRahuv6DGrQiIM2NmRp6TQhrsI5tJeXY
         4h9dqws5ArJ7rvl8Uh85j3uJPTGzgZrbDQODeTZ+2g/48a1se4NKAbxdTFjIqh235WGV
         Wa9pHQr7157uAs/VTqLqQfaRAaBjk4xD4gz3Ooz8rOg0ghiNdNu9XvsOdkYEMdFWlsB+
         uS1A==
X-Gm-Message-State: AB4q+uHyA7ojaqnZVEdSOM04IUstkpPrnPFoxaNWCdN7qHYLmmXfMXEH
	JzNBsbq8G51zjh/tbzZQ7SaUU/7vEfonK4j2dkgOHnsWQz0vAgZbxSrKLDA0SCWl
X-Gm-Gg: AZFdTZd7ko6tJGShKlT5Y/691+/rD/WSh0R8E8Xvm3wGjKWhme47LFoFADzwqax99Pa
	vu9rJIWRe0rFi5xPZ3AkDIF2SoVZkH566Vhj3ePI+G4kd7KpQDD5xmo9R9IqcwxkWqoUQO6TYeP
	TWNfqze1G+FcRyhFaot30vnaVDZFZhdp5mQ67GOEQ6ORe9SC6qwBWqXmqV/ISdEtUw1+qNqsqA9
	zaN83m9XsxxvqW1D2Va6QldDbWZlH54lU5DhDr/u5jkxwPu3VRI9osI3BW5pjCs3WPUWUVTFi9w
	wr6amXDTSrjqK4R99k/ezY/qVNEAt4+Dw3BGJEt8jt1FLcD7kUawy8g6WLGbv/DeshLVNx0gsaf
	ZZH89VJMA21lfTyaI5OLCh8fxEINMqe2UQxiSz18tWCtu4eMvZ3pAP7yIRGSuKMLVwmWDGczpzh
	CqmwMfJnCC+sZeodJ24g4x/OTlpBMNaajxbee4+P6Dx85lBVhtdiU4kMJVgSicAsuoeeR4HlpBN
	vwpohGspOfIR2RQ18Kp9L6277xegwxC5bHGOqJeiNopxKEOiGGKZV+WDKoS23w7AsZUY+5Q37TC
	yKM0DuHynVCNTMl7hD7Ur7SpgXhSqOliikc3yhnRZ4jYsTO+7FkMMuVwjIuRu0bHTTBD01e++4C
	d8GxAYvcvwFLdg2r3v0MYIP8crwOnVzcW1cdL3QI=
X-Received: by 2002:a05:6870:c26b:b0:4bc:b65:20c1 with SMTP id 586e51a60fabf-5121c447ccbmr4062127fac.40.1797786013104;
        Sun, 20 Dec 2026 09:00:13 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5159a1fa9aasm1136041fac.12.2026.12.20.09.00.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 09:00:12 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: Sunil Goutham <sgoutham@marvell.com>,
	Geetha sowjanya <gakula@marvell.com>,
	Ratheesh Kannoth <rkannoth@marvell.com>,
	Subbaraya Sundeep <sbhatta@marvell.com>,
	Bharat Bhushan <bbhushan2@marvell.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Naveen Mamindlapalli <naveenm@marvell.com>,
	Hariprasad Kelam <hkelam@marvell.com>,
	Tomasz Duszynski <tduszynski@marvell.com>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] octeontx2-pf: Fix unlock of unheld mbox lock in VF VLAN setting
Date: Sun, 20 Dec 2026 17:00:06 +0000
Message-ID: <20261220170006.3834318-1-bailuyao1997@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

When both the requested VLAN and the VF's current VLAN are 0,
otx2_do_set_vf_vlan() jumps to the out label before it takes
pf->mbox.lock. The out label then calls mutex_unlock() on the mailbox
lock, which this task does not hold.

This path is reached from a plain "ip link set <pf> vf <n> vlan 0" on a
VF that has no VLAN configured, which is also the default state. With
mutex debugging this triggers a warning. Without it, the unlock can
release the lock while another task holds it and break the
serialization of mailbox messages to the AF.

There is nothing to do in this case (config->vlan is already 0), so
return 0 directly.

This was found with an experimental script that looks for error gotos
whose cleanup chain releases something the function has not acquired
yet. We wrote it for a research project that turns review feedback on
earlier kernel patches into search rules. The hit was then checked by an
AI code review agent, and I confirmed it by reading the code.

I have no OcteonTX2 hardware, so the path was exercised in a QEMU
guest on v7.4-rc7-58-gdb76e4b3b62c with lockdep, by a test module that
calls otx2_set_vf_vlan() with VLAN 0 on a hand-built PF with one VF
that has no VLAN:

  WARNING: bad unlock balance detected!
  insmod/76 is trying to release lock (&pf->mbox.lock) at:
  otx2_set_vf_vlan+0x2e9/0x4b0 [rvu_nicpf]
  but there are no more locks to release!

When another task holds pf->mbox.lock during the call, the mutex is
unlocked afterwards although that task is still in its critical
section. With this patch neither happens. Not tested on real hardware,
and no selftests run.

Also build-tested: x86_64 allmodconfig with W=1 and sparse (C=1), no new
warnings.

Fixes: f0c2982aaf98 ("octeontx2-pf: Add support for SR-IOV management functions")
Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
---
 drivers/net/ethernet/marvell/octeontx2/nic/otx2_pf.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

The fix and this changelog were drafted with an AI coding assistant and
checked by a separate AI review pass; I reviewed the analysis and the
change before sending.

The test module used for the reproduction above is not part of this
patch; I can send it if that is useful.

diff --git a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_pf.c b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_pf.c
index cb602a4adcfb..0ae9749a8d8b 100644
--- a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_pf.c
+++ b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_pf.c
@@ -2691,7 +2691,7 @@ static int otx2_do_set_vf_vlan(struct otx2_nic *pf, int vf, u16 vlan, u8 qos,
 	config = &pf->vf_configs[vf];
 
 	if (!vlan && !config->vlan)
-		goto out;
+		return 0;
 
 	mutex_lock(&pf->mbox.lock);
 

base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
-- 
2.43.0

