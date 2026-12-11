Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.8.160.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000545;
	b=URzJSngEE2qDLSPcPmk/tW94eAa4Iy2kL0k8a3v0sZSXsatLZtUqMqpWiljdX61hZxJa
	 5+ah4Lbvx4TTAQvEU5WyE3ocv6v/5liE11BBvHTabm+uSy5Ju8DxNoRqLlQ+D+NH8cffP
	 50rbpocj3J/z8e7LdIaPfQPEJEciisGek8ySzcSoPk4zVjut+veRpLh62SCN6xLuOmo3j
	 yAhqkpmovxfcwSbHvDJEhiQ75DC1OfeSaJ80jh3vHIUHtQOpyjImKcBCSCimeAQtkH0FI
	 Lf1Jlj4dcl58aocP4eVUE367KX1VAejZOMktO99/8GWDieB9dh64yr0rsbfK4x4Oing==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000545;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:X-Citrus-Version:
	 X-Citrus-ID:X-Citrus-Virus-Scanned:X-Citrus-Spam-Score:
	 X-Citrus-Spam-Report:X-Citrus-Spam:X-Citrus-Trust;
	bh=jD7LchZ59AkHFtre/LUDZBRrgG6BDkoVhkQUQno5Bjg=;
	b=KUwW+LlBgzTJGW+QvcVdi9GAZAylSQsmHGeGWlh5BMbinH4Zfncu1GiDbcP1IIQ5+7F9
	 M6L0/3HGsFAL1wa2EuAVXnHtvAs4fi45CzYIqPE27ltvP0gwudyuxfJ1gG5Iab3mqLEo4
	 A9XwqptNt1UzdwrJ22bJJEWNY9npdOGBE5xSn2+1ceDaySerp+eqHZR2N4LnYIDvK39k2
	 AXxiQgGVuW4a6C1oOBPdrW2pmImEgKV16jTbL+oeSoe0GHGC/mawGzOENsTIzxl8f1exU
	 i/i/aOAU83yy1YZMIa/QpVxVHSmOkWbEgtILGLN2c0+632LkltnDMfEJB2B0mEKHfpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=citrus-it.co.uk;
	spf=pass smtp.mailfrom=citrus-it.co.uk;
	dkim=pass header.d=citrus-it.co.uk header.i=@citrus-it.co.uk header.a=rsa-sha256 header.s=moruga header.b=aOU2jKYZ;
	arc=none smtp.remote-ip=159.8.160.46
Received: from mail.citrus-it.net (trinidad.citrus-it.net [159.8.160.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74EFD606A31D
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 14:49:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74EFD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=citrus-it.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=citrus-it.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=citrus-it.co.uk header.i=@citrus-it.co.uk header.a=rsa-sha256 header.s=moruga header.b=aOU2jKYZ
Authentication-Results: citrusmail; dkim=pass header.i=@citrus-it.co.uk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=citrus-it.co.uk;
	s=moruga; t=1797000521;
	bh=hgC8RAMP9pjVFz2pMd5Qvl+R59pwBUZ5dWVW5et86O4=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	b=aOU2jKYZ7PrA7lHuh8YNMDC/RH/j8LipeKDdkmqvUyUfbgmyEHV0fcM1T4Z+h6xNP
	 8tPlfI4V+zH2YOcHYGx1AHct1eFxHLkA/rX5mC4xcXhKnKMmYuxav1DiqRZUPOVN5J
	 KULojMDQG92K3UOMkhHL9LA3EfSGSGmtMDzQkUMs=
Received: from ibm2-cl8012-fil-03.pve.eticore.cloud (99.b5.089f.ip4.static.sl-reverse.com [159.8.181.153])
	(authenticated)
	by mail.citrus-it.net with ESMTPSA id 6BBEmbJR012456
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 14:48:41 GMT
From: Duncan Austin <da@citrus-it.co.uk>
To: steffen.klassert@secunet.com, herbert@gondor.apana.org.au
Cc: davem@davemloft.net, chopps@labn.net, edumazet@kernel.org, kuba@kernel.org,
        pabeni@redhat.com, horms@kernel.org, netdev@vger.kernel.org,
        ipsec@lists.linux.dev
Subject: [PATCH ipsec] xfrm: iptfs: pin the IP-TFS timers to the CPU that starts them
Date: Fri, 11 Dec 2026 14:48:34 +0000
Message-ID: <20261211144834.224703-1-da@citrus-it.co.uk>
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
X-Citrus-Version: 6.0.708f41c
X-Citrus-ID: 106BBEmbJR012456
X-Citrus-Virus-Scanned: Clean
X-Citrus-Spam-Score: -1.4
X-Citrus-Spam-Report: ALL_TRUSTED -0.01,SMTP_AUTH -3.3,TO_NO_BRKTS_PCNT 2.5,TXREP -0.571
X-Citrus-Spam: False
X-Citrus-Trust: Trusted

IP-TFS sends its queued output from iptfs_delay_timer(). The timer is
started with HRTIMER_MODE_REL_SOFT, so with timer migration on
(kernel.timer_migration = 1, the default) it can expire on another CPU
than the one that started it. The aggregated outer packets of one SA
are then encrypted and transmitted from several CPUs, through different
transmit queues, and can arrive out of order. The receiver's reorder
window absorbs some of that; what falls outside it is dropped.

This matters most with per-CPU SAs (RFC 9611, e.g. strongSwan
per_cpu_sas): each such SA is used only by the CPU its packets are
queued on, so its packets would otherwise leave in order. We measured
it on a sender with per-CPU SAs, where all of one SA's output was
queued on CPU 0 (a single shaping IFB in front of the xfrm interface):
counting esp_output() per SA and CPU over 10 seconds with bpftrace,
6-9% of that SA's outer packets were encrypted on CPUs 1-3, and every
one of those had iptfs_delay_timer() <- __hrtimer_run_queues() <-
hrtimer_run_softirq() on its stack (run from ksoftirqd). With
kernel.timer_migration set to 0 on the sender, the same test encrypted
all of that SA's packets on CPU 0, with no timer expiries elsewhere,
at the same rate (3,159 against 3,051 Mbit/s for that SA in the
sample).

We have not traced why the timer moves. It is presumably the usual
idle-CPU case: the timer is started from softirq processing on IRQ
exit while the idle task is current, the CPU counts as idle, and the
expiry is moved to a busy CPU.

Start both timers pinned. The delay timer then expires on the CPU that
queued the packets, and a per-CPU SA stays on its CPU. An SA used from
several CPUs is no worse off than before: its timer still expires on
the CPU that last started it. The drop timer (receive reorder window
and reassembly) is pinned for the same reason, since its expiry
delivers the held inner packets on whichever CPU it runs on; that part
is not separately tested.

Tested on Ubuntu 7.0.0-48-generic, where this code is the same as
mainline, with this change and kernel.timer_migration = 1 (the
default) on the same sender: capturing its outer packets for 10
seconds in each of three runs, 5.1 million packets on four per-CPU
SAs, none left the sender out of order. The mainline version builds
without warnings (W=1) but has not been run.

The cause was found and this patch written with an AI assistant
(Claude, by Anthropic), working from our bpftrace probes and the
source; the testing is ours.

Fixes: 0e4fbf013fa5 ("xfrm: iptfs: add user packet (tunnel ingress) handling")
Signed-off-by: Duncan Austin <da@citrus-it.co.uk>
---
 net/xfrm/xfrm_iptfs.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/xfrm/xfrm_iptfs.c b/net/xfrm/xfrm_iptfs.c
index 6e6fd30d304..058783590f3 100644
--- a/net/xfrm/xfrm_iptfs.c
+++ b/net/xfrm/xfrm_iptfs.c
@@ -98,7 +98,7 @@
 
 #define NSECS_IN_USEC 1000
 
-#define IPTFS_HRTIMER_MODE HRTIMER_MODE_REL_SOFT
+#define IPTFS_HRTIMER_MODE HRTIMER_MODE_REL_PINNED_SOFT
 
 /**
  * struct xfrm_iptfs_config - configuration for the IPTFS tunnel.

base-commit: bc86677763374a47d1722270f7bc5d37d586708a
prerequisite-patch-id: 0e6f30bf650436c1b69c4545a8f1de92b96c9f26
prerequisite-patch-id: 6190395f70c7683769c3760faa2aba0c8a41ab7f
-- 
2.43.0

