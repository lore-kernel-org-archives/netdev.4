Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758126;
	b=znHBh3r4+/HFpkGr6cBVzNAV29s5CL8grzjjauo68J+DmH0rQetGP7irJ0fCwY3I6c42
	 dLJ4BYfqy14cpi8kQO+tIZ4c5yYX0nFOpezq0duZjpGidW5mwOhsWOvQv9SPAjtUF5ssj
	 5EMvIl/l0DggiI32bLQItKV1AkIisvPjvcxkEhPYbdzgsILYpQuxv/FEOHygpzt18EklA
	 /HaFPN2fCDDPmGoEpZeaMPETkBTZenVxFd7+Ld87iSW9jC3m0isEw3OtYK5/fJBcc3Qc/
	 l+1arDQAPqfUNlEgAkf32MCOwDemgLCDQCu1f24F/Liay59n/ZUF8NleIdzvY2N5rEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758126;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=PGXEvIO/4ob00Uh4sd2Prf6ElR2oy2uU6INTZ8V9CTM=;
	b=VE0pP0kNIxG5RFckwRqpPx8fOpZq0/3e3M4wKkGZ1q/03h5xOsTDRvoxOQ0RaQoR9u7H
	 +fgfgoGVdlc20tYM/oKfFeLrcP1E1FvmAEcNwaDCtZ8t0Dgz9f3Achle+mfP25R91IVtF
	 EG8p6wiKmuFC2lHWjyrRXeWh4F+hg091G1Au93FwqW+2B1jn+z2Ce21Hj62HQFNwzdjhS
	 13wVQ3n338/xDKGS9sjZiwN+9ro2+lukeZdT8m4nXNIarC9004fIN8nH81CQPcfG38xH3
	 k5MB9jeegG8peS5DOcwIjBSDQy79YMsDDvMkifweL4Y/+nmp7w+4pDV8cyGpYsnpRNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dama.to;
	spf=none smtp.mailfrom=dama.to;
	dkim=pass header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=LihWs0yB;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 228B1606A32D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 19:28:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 228B1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dama.to
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=dama.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=LihWs0yB
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f041f88577so1410625ad.1
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 11:28:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dama-to.20260707.gappssmtp.com; s=20260707; t=1796758125; x=1797362925; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PGXEvIO/4ob00Uh4sd2Prf6ElR2oy2uU6INTZ8V9CTM=;
        b=LihWs0yBUP7/yOooK8IUjZrFYmWuJ0f5SGd3xAY7k4cZVBEZCSdbNt2FnFKFxKe42B
         Qrc6N9X5ElyVCAdeQPwH3gBHS1PVtvvbH06AR5Wvh4TyZVIG2M5dRNWmM0WuxpNrmG5g
         DBEZanvummjZ5Its0jpzOI+Iwi7V/6/LkkuvqLX07MP/DBb/NlkAN8LOjamrhp14BHc6
         UyiWlh5GWz+Mp5BqEsrqL2FSMBmHppgKj/h/DQizmK5vyJyZldEUA92M6eq4WoGSErMd
         a1Mw3gfYlwlccs3zEmdaxICjpWRw6OQgFBo5CHVt7DQ+bvgfCxnYypNdavYxf/R7JR1i
         AOEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796758125; x=1797362925;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PGXEvIO/4ob00Uh4sd2Prf6ElR2oy2uU6INTZ8V9CTM=;
        b=N33NNgScC5Yay0GAdj+9a41oDucYMyWHZG8nCac3z/Y1C8RnZ6x6MxLNQiBWlwmKqg
         pPpVVUn8hWoVdtw+v+uFuINhEghm/56zqpXgZT+sfVYBpyUkZkFezooAPltC8AcITtf6
         HLiIp2EFGjAUQchgLuAY3Fn5FJohq5FIo04dJerSa9ulmc19wC/gVv3DgakNhz0wjcHw
         jBOm2PIk9cS8aLU2Lh+GskEt7guZ0J29PVAal90F3f+ij67tQp5U1O0PVzf+g2Nbi8oU
         lU6iiG9O9u8HWRHQ/ytZdOX7Dez8+upMOtWXgKHzzKROtvEeyFBWSSpPqGwC1buh0PmA
         syUg==
X-Gm-Message-State: AB4q+uFC85SVLLwcs6vJP/qG7CckdzS3rjKKyo5fs4Fv7WHVPB6Avsny
	oXo1omCU9lK8MdmmcM44fTYlBaDKzXViTID3/GZ42EurF0gwECiP4ALCUujmb/tdC8WGtUt4Xzr
	qHP/c
X-Gm-Gg: AZFdTZc+dN3+GR5fprcLpkvhvN8CJaQfoW2vyNZCI4ZtagHjz4cXZx8nxjuaINjtAAv
	eVEP2Zp4rAob6VkaO0fjU5e/SoK6qkuSuywnLyAB/+LvMu6f+Y/uUfy5kOIjyh+Rkk59T8Zwa3n
	QAhJ1Xa/fsFhZPswfPwljSn3NKcNuz/CKrhYzmBxIOlhQOd3BYu106PgnlqjFZJYz0eXiwwNMkr
	R1xD/pixeedhFWnDXgMl6kC1lS0/WwQ0S7rW6rR4ve2udk8T+stud6Mxkp3+/A1hsPP8YLNvsdw
	xyESFbIrYth8tDvK4SdCiaDtxeXw8kTUryq1ICMA8NsQ0mk1LwtB5zQXsN+bXT6fVwQavCwEMUi
	hGD1qsFf7ZXv7dfZJ2iwjA9RzAPwQ9pe9Pz4a7HL0Er69zyw7L6fxsrU0zcZa3KWrXZ8mrPaQgY
	0a9UhKiUVyaIDd0u+pZCJu+2ferBZsjQhpQT/yB34DYQ7KmPgRzPeo5qnGmNrKUgbe6aWx5xAOj
	VVIiaPDbuwxnBZiB6j+PLjkhL1DRNGW24HKfqPGusxQ+AwSenOT/+0l9I49DDyZVYOXNvc0MGHb
	hFe9/ogLNUzqeA+8bvFOlH1rFzE/8fPlVRo1UySXwE9uPahobwsiXyi7vEgtJmQ=
X-Received: by 2002:a17:903:4687:b0:2f0:458a:5de6 with SMTP id d9443c01a7336-2f42c55f503mr1994675ad.48.1796758125392;
        Tue, 08 Dec 2026 11:28:45 -0800 (PST)
Received: from localhost ([2a03:2880:2ff:6::])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b5c31sm1026645ad.16.2026.12.08.11.28.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:28:44 -0800 (PST)
From: Joe Damato <joe@dama.to>
To: netdev@vger.kernel.org
Cc: Breno Leitao <leitao@debian.org>,
	Matthieu Baerts <matttbe@kernel.org>,
	Joe Damato <joe@dama.to>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	linux-kselftest@vger.kernel.org,
	Paolo Abeni <pabeni@redhat.com>,
	Shuah Khan <shuah@kernel.org>
Subject: [PATCH net-next 0/2] selftests: drv-net: netpoll_basic: check the device after netpoll
Date: Tue,  8 Dec 2026 11:28:36 -0800
Message-ID: <20261208192840.2808568-1-joe@dama.to>
X-Mailer: git-send-email 2.53.1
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

Extend netpoll_basic.py to check that the device still receives traffic and
does not have a TX queue time out.

The current test drives the netpoll poll path, but only checks that
netpoll_poll_dev was called.

After a recent discussion about a netpoll issue related to a series of bnxt
patches [1][2], I thought it might be a good idea to try to extend the netpoll
test a bit.

The issue addressed in bnxt seems quite hard to trigger, but I imagine there
might be other drivers that mask the IRQ when budget=0 and then never re-arm
it and extending this test should help detect these cases.

Tested on a Broadcom BCM57504 (FW 238.1.138.6) and the test passes.

Thanks,
Joe

[1] https://lore.kernel.org/netdev/20261207223627.1713589-1-joe@dama.to/
[2] https://lore.kernel.org/netdev/CACKFLi=kCau+yvw9aSoEwyCYbbDG9bgCKSWRnJPSEAujg-ZxHA@mail.gmail.com/

Joe Damato (2):
  selftests: drv-net: netpoll_basic: report the number of polls
  selftests: drv-net: netpoll_basic: check traffic still flows after
    netpoll

 .../selftests/drivers/net/netpoll_basic.py    | 41 ++++++++++++++++++-
 1 file changed, 40 insertions(+), 1 deletion(-)


base-commit: 32f501970f1d0449b2f30e037de77afc8adc0689
-- 
2.53.1-Meta

