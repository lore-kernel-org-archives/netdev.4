Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.196
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529624;
	b=dSc6+625U3eSJbDHupgBzZ9jxsYAwMTFCItl1tlkmKSXikvV4j+DbyhaGd6cgTnegP/t
	 ErTq1f66myuLsnuDr2nrfw1PG2a3i5qqUemhe5kcH0g60hiGhNi0M12lYxKMVhzWPlSSO
	 uE739ZWoYz0mMtndpDe67GjwJ2u5mZGk03oTujbF9WvvSj/cv26EvOo6BAnuLNKPTtLH2
	 cESOCXPrGsvEp2MnfTsH6tsZQ5yaoANcfTMHH0r3wV/RaHhz+kaoQpdJ5wu4QOUSN41J3
	 fWl52O7haHClEQSV4Z88c/R3bu81nSfmclW+h6I+EnaiHzpE2P8fDG8juHjURzPU1SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529624;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Date:
	 Subject:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=fKHsnMSbgYlOK3ys20K0mHKjqHX32XdobPge9gqqBkE=;
	b=fmdkdhOPAQ3bMCuEUjBWxD4UKU1LyALF5WMMeufKWR5OkDWu4kil8eNYATXSkvPGwnjP
	 68+W8XCJXBRKTmSO3ZRsyt7huKSgT8XKLOIXERlPjOTnefYqNNX6SGTw1peaGkm9d5TI3
	 8ZyfVw0lHNvps0PZf0Q7m3msAkQ/zgX2olRKn2YOaAFBj6KsMTEIM3vG0mV/pStJk6uOu
	 uxsCLTGjcckXvSbovTzj1BJITqsz22BNTy/AaFeO9uAm+Ip39bHvTWKTlYWSPJTH0f7q3
	 nEPhvzsMKh0c4AnqDuL0eFjbCTsBTb/tjOUQEJnrC2clkQs6YtOBHJhRfEgOp3b67WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tILkUt5Z;
	arc=none smtp.remote-ip=209.85.214.196
Received: from mail-pl1-f196.google.com (mail-pl1-f196.google.com [209.85.214.196])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BC5C606A32E
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 17:47:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BC5C606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tILkUt5Z
Received: by mail-pl1-f196.google.com with SMTP id d9443c01a7336-2f0634667aaso7459525ad.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 09:47:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797529623; x=1798134423; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fKHsnMSbgYlOK3ys20K0mHKjqHX32XdobPge9gqqBkE=;
        b=tILkUt5ZMhxG0247aD22WKlRvEyev/udEQZQq5rAEPhK873mJk4ud7QMidN2THcYKv
         gDZSC3Ry5PZrDYqWLea+8P/gnJ8Rr+DujQhXUQGZVFsF/ODuiVPk8O6ZpCwk/wJv4nBc
         zGTp7l7Z1t4nGu4tmdyb1IzHui7Msqcm1nIY8yLWITyq0JIzl6Y1KMPr01OcNIyLIyhr
         wGeXn+/W61SRUsdruIASHCVRH89vkJCbWAtC5iEPKrXDamXM2vQFXb31HhMbYY4Bl/ob
         lh1QNH3o3gN6PK2hv78zIZXnc/Vgfw8Nilv/ZlwwjDnIM6llsD5GBq/Fyc4FclqwoZbC
         p0Rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797529623; x=1798134423;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fKHsnMSbgYlOK3ys20K0mHKjqHX32XdobPge9gqqBkE=;
        b=nGk0xffnYpUCzd+okFDwTp9oxqNokKMbtWpIdYpJhnPNnb7Qwoo5L8dBORWwcfOhVW
         Bt42bIQBojwNVacZbXFPJNBTrZ/s69/nXNKTd2qG/G2NTahfTlqZfEeQOGBxO8ZpHvuc
         6oreTp5VQcTO6LcAHRbRC0v+tQNKur+pBHFNHxkI+9cANRHXW59vI4CJSugKFO8i2WvA
         4906W8jBRXd3Hp8N9H/VWph/7WY5ZOh+BVzoQuH8ymJ8Rz075DYBCFNNjfpAOnOihX76
         vt3SbDs7Fq4BQHQnXbO1ljn62zYUhap5edU4czBhPzu3oesro5j7UmmZdnZDyJnb6ppP
         zdiw==
X-Gm-Message-State: AB4q+uFxKdHVSrz+ieuEC/v6kdnW0RpfJ5d0N46vJmKolUcIR5YUzBH1
	o4D8//wzcMKamF4mK8UxhnfPf9Nl3zmuRVQxqEOfqSv9F8RPSElOx5n+h7i55l6kae4=
X-Gm-Gg: AZFdTZc0sNyrXSdip/wK141tlG2GzLN6eKxfda56PcMhclfof8RkLPosHz1Atef/j6v
	iRatlfi84RHae2A0HifEk71MzHLYF27vmQ9OZV7ONmpn0EMMkCjzpzcntAF9KfEKUGQJVR2cKTD
	RX7OZ6L4bv2Yp5EkHE2MI7MGTkNAbX0n7adXywxolBweK3wlvZgsuprT2Ne2+2zYDerw3z4PJ/x
	anHx20BbniSPGbxWcWzSOq2dNE1Aah6prZ6xWK8w7ofOftmuPqBx+J0f1C8uRU8kPutEqHQ/brb
	n+Ur/Zz/rFhakSFP7283djwYFCIm/1B5KXQXMN0SXiy1Q7ZafBXtDaHWbrEF89NdZhNuwukV0VC
	7Ohbf5ds+L2iZa31jvzwUdBWZWe6Q7faLgWhv3Or62ao0Xfw8pdBNGQ/nIlJ2/bHc6wxtUD91a2
	ozjb/K41wob6VhpDStlkXtsotILbcim+pyK4Yyt5oSC12HjD6na6G6gSMpSShiK+n+5VhWoC55g
	C+q1Sbwiy5/cEQo2w3zDP2/Jvo3+rgIkC49S9N+VCvhmhoVwptEw0XSbXm0IGsKd8Y+A1Hb0o+D
	ZTebCJL36H41QJx511va3oHaI2Uc9a0psrFsmm8Bv3OrnasfB4LyVorvrQ==
X-Received: by 2002:a17:903:13c8:b0:2e9:199c:f800 with SMTP id d9443c01a7336-2f53b4c309bmr28496705ad.37.1797529622935;
        Thu, 17 Dec 2026 09:47:02 -0800 (PST)
Received: from [169.254.153.211] ([131.143.181.212])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cf900esm80507435ad.69.2026.12.17.09.46.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:47:02 -0800 (PST)
From: Zhou Qiuyue <n0ps1edzz@gmail.com>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org, dsahern@kernel.org,
 idosch@nvidia.com, weiwan@google.com, kafai@fb.com, kuniyu@google.com,
 hangbin.liu@linux.dev
Date: Thu, 17 Dec 2026 14:09:16 +0000
Subject: [PATCH net v4 1/4] net: core: wait for late dst device RCU readers
Message-ID: <20261217174653.2155100-2-n0ps1edzz@gmail.com>
In-Reply-To: <20261217174653.2155100-1-n0ps1edzz@gmail.com>
References: <20261217174653.2155100-1-n0ps1edzz@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

dst_dev_put() can run from RCU callbacks such as rt_fibinfo_free_cpus()
and fib6_nh_release_dsts().  Those callbacks may run after
netdev_run_todo()'s initial rcu_barrier() and drop the last dst-held
reference to an unregistering device.

The later batching changes moved rt_flush_dev(NULL) and
rt6_uncached_list_flush_dev(NULL) into netdev_run_todo().  Those flushes
also replace dst->dev and drop the old reference after the barrier.

In either case, netdev_wait_allrefs_any() can observe the final reference
while an RCU reader still uses the old pointer.  Freeing the device then
causes a use-after-free.

Collect completed devices, wait for one network RCU grace period after
the whole batch completes, then free them.  This avoids one grace period
per device.

Sashiko reported the missing writer-side grace period.  Ido Schimmel
confirmed it and suggested the fix.

Fixes: 4a6ce2b6f2ec ("net: introduce a new function dst_dev_put()")
Fixes: ca6854799069 ("ipv4: Batch rt_flush_dev() in netdev_run_todo().")
Fixes: f12d2907992d ("ipv6: Batch rt6_uncached_list_flush_dev() in netdev_run=
_todo().")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <netdev-bot+sashiko@kernel.org>
Link: https://lore.kernel.org/netdev/179550368695.3135.12579094604954175182@k=
ernel.org/
Suggested-by: Ido Schimmel <idosch@nvidia.com>
Link: https://lore.kernel.org/netdev/20261125190113.GA421469@shredder/
Signed-off-by: Zhou Qiuyue <n0ps1edzz@gmail.com>
---
 net/core/dev.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/net/core/dev.c b/net/core/dev.c
index fc8b79d604c..4bae07d8baf 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -12018,6 +12018,7 @@ void netdev_run_todo(void)
 {
 	struct net_device *dev, *tmp;
 	struct list_head list;
+	LIST_HEAD(done);
 	int cnt;
 #ifdef CONFIG_LOCKDEP
 	struct list_head unlink_list;
@@ -12060,13 +12061,19 @@ void netdev_run_todo(void)
 		rt6_uncached_list_flush_dev(NULL);
 	}
=20
-	cnt =3D 0;
 	while (!list_empty(&list)) {
-		struct net *net;
-
 		dev =3D netdev_wait_allrefs_any(&list);
+		list_move_tail(&dev->todo_list, &done);
+	}
+
+	if (!list_empty(&done))
+		synchronize_net();
+
+	cnt =3D 0;
+	list_for_each_entry_safe(dev, tmp, &done, todo_list) {
+		struct net *net =3D dev_net(dev);
+
 		list_del(&dev->todo_list);
-		net =3D dev_net(dev);
=20
 		/* paranoia */
 		BUG_ON(netdev_refcnt_read(dev) !=3D 1);
--=20
2.56.1

