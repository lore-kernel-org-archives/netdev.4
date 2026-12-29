Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798567308;
	b=MFAWEe0VYpLPfgbBrXoid7eJ/j+RWOdvKAmDcjCN8W/CJAixGFS9eVxbwzsJr9wS2jOp
	 44a0gbHK4U7nxKALiSc0OfQLclVyepBmd0hKkmKpv9JG2wLI+KUucsFwAbVEKW2jDruda
	 j93yQiG1auYTvgE45K3aO7+fjPWh/Q8W5/QFzoXSJU7NlamDI1ptzQYNFhJLFdVvgFx2M
	 98+1v+pQcQt8xTLyfy4QjVxrN/Wp4V5mnm8g2XeKNmUEU4j3asyJnTHv2O4nNb6H104iF
	 UTXuZywFUmSzbRjeTy14B7U6eGJiWeT5WNAsRv3Yis363mUKGToSP28JEXJkzt4raXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798567308;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=L3GTqILdvaSC3l63bhlL16Uz4pH7wmjxKozOR5luezQ=;
	b=qHhwCYV/bsj59sDUaBbJIIN59VPMqiF9WUSEKQ3CQKTgV7HiIJFNPr65Lsegq6y+i9H8
	 awTySHg2lfVRGaLl9MMYtAcBLNA5Qa6hKTHr+ARuf4Z9gARAZ+fT9N/Vt9Y7HBemmbodL
	 HggIlv0sSZco7ft0Z8f4vv7zUe4Hnab1c//s3MDKjFTufShMgk996slWuOcdxtcD0/JEK
	 53NbpWFLcPckC/v+PGmZevcpPsY37usaLL3sbbAJ7Q1C8WCrtv2wuCjRpvxXj+IEWNFbg
	 ne9C7U7Cn4D2zvSk4Nk4sCr2adYZmNDuLc+SEa+6r6BGsAgDmZ+ItMaIW4KcPPG8u1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b="qS/JF84L";
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86E71606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 18:01:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86E71606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=qS/JF84L
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-953d77ea9dcso744067785a.1
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 10:01:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1798567306; x=1799172106; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=L3GTqILdvaSC3l63bhlL16Uz4pH7wmjxKozOR5luezQ=;
        b=qS/JF84LoO4FtPssO24XffHuDTycjJDR3mStALuW5j2HEJf+bH8ij9SYbtt4XhP/c5
         uIcVhk6xGQxcsE9wSOmAYFL0n7sYfqzOXJ/arFUn+PzgRWQSikHGqXt1tB+Y3J1zTjwE
         NO8BiQhIlVNakJafEyWIpI8F0mTORjZSDHQIk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798567306; x=1799172106;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L3GTqILdvaSC3l63bhlL16Uz4pH7wmjxKozOR5luezQ=;
        b=Cv79ZCvaLst8CZc+tO4RfetreIc2fnBAYwHoRuHELx3nffWguZCwEFxCk7vs1fV46F
         GFi7E44JTK/ov+1zdCnikPJiJDCpIyZSiQ3dnwi6zTXRnoCMaBrT5W8+Q+MDbWg/d/eF
         7jGVdN3e4/um8ABm/9ibw9JWiiif/neCVNbiKi/uiZjIRF8UyfnfJOdErAnTjGzcMjZu
         +UHC5Ihvi3XaUvWY1u3GyriYI6gzFTAPeLj4r7EhmjKBPmASmyo7gCfckdQ2KnoNhVmg
         dE6jayozhNiU87pQaJn/m6RmbMrU838M2DxTIAcg3KgexKq1ZeMORycUk+r/LORf1T0A
         fQZA==
X-Gm-Message-State: AB4q+uH7W7o0e628hASzvY6e5BjFJ3qNDIycIvTsYHYOXirzltJ8BoWg
	Qlsd9D+TJ9f3PvYoY9re/3+WU7k8jZylW8eLFFwVX2cZP+5D+kg18SaNvSmfh40JeQEoG1Sw+IY
	I/O0=
X-Gm-Gg: AZFdTZcfSp2DIt6YdAh/DyzIVblgf5yEOUeR0cAWb5A8M78tSjshyprbyOjIr0zJz2J
	nIB4+AYZpQWYkdAuajWSPO3CMZrNKbgo8ABXIC2z8QwF2lsmyo6IsIFTuAA+979xoqioDWwQpyy
	oMxmCec1stMrCpFDA6y/J67ngRs7K7PShPN79QGGA8vxUh2YKp6njfSfoyDuF7hAfptci2PXug6
	FpVMTawX2uVE6A6u3grP0DIAKbK9qeVfdvY22FLq2GYfpAHhrKf+JF4gg7SgF/MURrWqH0Xrz0u
	r2WbwILNCQhrzehzXLi+7PUIIjuMvkUN12Fl+Dzv8Bjw4oI5JLqKUyeJaRUwi6BIOclZf8wwacW
	SJD+cb/8A2RFeuhxtwxU6nxYl8nL39FD2AtCy/oXQs4vtX8zELGXLYKjZ+iwd2oGLlAlDE63lqL
	FhC/CbmIyfKq8KlC6toczEYKi75PMRcRVgsEOZBdHf5GxS/F4KsxdIu0oXasBFwl/ZO15X5jWrP
	Ft6vpPIg4KOmO86tmzLqssnqAegIie4r3bwJUFKQpyiZOhmQZ2d6YP/yc0THlTHo5GbO1WsHR7F
	M1J0SmkpTPU314BEyHd8kQurcnxoEjRrTQRz0LtY04gJZ0uv+0JtyD44vlrvPpCHmJMjNY7aDum
	AMabI3TY9u8gO363g1IjAXjKzn9GFU+cTDKeN8R67N0ahSac1A5FSpgTqibpIOtjGxwRh5kUhbZ
	qRT3ooqqYDSnBP0Bj8og+P
X-Received: by 2002:a05:620a:258f:b0:949:8d0d:6f66 with SMTP id af79cd13be357-9562d088706mr3950748385a.68.1798567306462;
        Tue, 29 Dec 2026 10:01:46 -0800 (PST)
Received: from tg.tail33bf8.ts.net ([174.94.28.232])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dc34bdb9sm2352427385a.6.2026.12.29.10.01.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 10:01:45 -0800 (PST)
From: Jamal Hadi Salim <jhs@mojatatu.com>
To: netdev@vger.kernel.org
Cc: Jamal Hadi Salim <jhs@mojatatu.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Jiri Pirko <jiri@resnulli.us>,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Victor Nogueira <victor@mojatatu.com>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@redhat.com>,
	stable@vger.kernel.org,
	syzbot+00f5a4ef4bcb8f4d19f1@syzkaller.appspotmail.com,
	syzbot+9744ccaabe337c6fb123@syzkaller.appspotmail.com,
	Sashiko <sashiko-bot@kernel.org>,
	Kyle Zeng <kylebot@openai.com>
Subject: [PATCH net v2 0/2] net/sched: fix qdisc destroy-time timer and backlog races
Date: Tue, 29 Dec 2026 13:01:19 -0500
Message-ID: <SER-QDTR.v2.r0.20261229113907@mojatatu.com>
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

This series fixes two related teardown races after commit 47e8dbb6e763
("net/sched: do not reset queues in graft operations").

Patch 1/2 serialises the SFQ perturbation rehash with reset using a private
per-qdisc lock. The timer takes the root lock and then perturb_lock;
sfq_reset() takes perturb_lock alone on the destroy path, so the slot
lists and queued skbs cannot be corrupted.

The RED, PIE, FQ-PIE and DualPi2 timers touch only scalar state and do not
walk or free the queued skb lists, so they need no equivalent lock.

Patch 2/2 drains the qdisc being replaced under its sleeping-root lock
before unlinking it. Transmit root replacement resets the per-queue roots
through dev_deactivate(), which also resets the empty ingress/clsact
queue; ingress/clsact replacement leaves transmit queues untouched. mq,
mqprio and taprio graft reset the old child under the same lock before
swapping it out.

Draining only the replaced child keeps the mq-band-graft benefit.

HTB offload is not covered: htb_offload_move_qdisc() (d03b195b5aa0) can
still move a live leaf between tx queues while the SFQ timer resolves the
vacated queue's root lock; that pre-existing offload-only issue is handled
separately.

The destroy-time timer/reset corruption was reported by syzbot and by
Sashiko (nipa) in its review of Kyle Zeng's earlier series:
https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261030042312.74363-1-kylebot%40openai.com
https://syzkaller.appspot.com/bug?extid=00f5a4ef4bcb8f4d19f1
Sashiko (gemini) reported the detached-child backlog walk in its review of
Eric Dumazet's earlier posting, and both providers re-raised it on v1;
syzbot also reported the qdisc_tree_reduce_backlog() warning:
https://sashiko.dev/#/patchset/SER-QDTR.v1.r0.20261224151213-2%40mojatatu.com
https://netdev-ai.bots.linux.dev/sashiko/#/patchset/SER-QDTR.v1.r0.20261224151213%40mojatatu.com
https://syzkaller.appspot.com/bug?extid=9744ccaabe337c6fb123

Changes in v2:
- Patch 2/2 resets the replaced qdisc under its sleeping-root lock before
  unlinking instead of calling cops->find()/leaf() from the RCU backlog
  walk, and drops the related leaf check, mq/mqprio rtnl_dereference()
  and purge-before-repoint changes. A transmit root graft resets the
  queues; ingress/clsact replacement does not.
- Patch 1/2's code is carried unchanged; its commit message now explains
  why it is still needed with patch 2 (HTB offload is not drained by it).

qdisc tdc: 416 tests, 415 passed, 1 known FQ-PIE class-stats failure on
both arms.

Kyle Zeng authored the earlier combined series and Eric Dumazet posted the
withdrawn tree-lock patch; the patches carry their links.
