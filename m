Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796818400;
	b=tSN1pw7+HfiazRtwdY5FbypgfrMzPoDCAmftivCuFO43lZTwWk8Qdxk29DPymjMnbaek
	 U+trQiiQUfQHD4dcvQ87kUAbTTjwwxf3tYpKa3jfhRyI06UyFHTeEWrNg7kWA7fotZX0r
	 fQKshQvUph8MAv4uirCG0zAQuMeLA/SgFdmoahU0qcgrNm0PvHu2QHNcctc053jIcgZBW
	 5qL0LDjH+AkV2VTGTd9Y8ZwHvSAjUI7l20Cp/AzhfRCZGUCUItAQt6uGoB+uXwwwJdGET
	 UZ/Qv5MjGOslcv6Uo1mh0OTKTQ3Vgnae5HNiML8uw79YDc6PEazaCAdmdddFgRyiZZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818400;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NuaHj0Sj2a4u3vr4XpmLk5xAuQU4TrHOEZJYZp1cHLY=;
	b=S8f9tE0w9d2e0DbU38lEtefOlji8gSJaflGPZ+w2vsOc6SbQzoeJUfg/J+isZuT+8uhV
	 tGRDuCAh5A05NMUe5fkzVrEbIRCCheIgAJo7U41mtex0A9UD7e8UwvZOjzyj8a+E7IhuC
	 E57DsjtukM4upWhGSBHbOOXZexaYRzHg/2HlBKaheSwSoi9k50rU4KQ6eTeb4qRrRzisg
	 C28vz9qKWvzz1B/+rnALD8Kt6+bQFhDEaQGFkglFmIi/vRCk5s0AelcfbeN2rwgAtrAqn
	 EPivHGAsow9WzMeEQ5sXsSInxGgRLUij72OKtwo4ISPg0LDiyY32ukKR0EF0Mbh44hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bnbt2bAj;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF493606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 12:13:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF493606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bnbt2bAj
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f05b465cd1so6105345ad.3
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 04:13:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796818399; x=1797423199; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NuaHj0Sj2a4u3vr4XpmLk5xAuQU4TrHOEZJYZp1cHLY=;
        b=Bnbt2bAjPPtfz5NxcUbxZFeKKBxyxu+6mnrARX3Ao4S5gx+chFiftYy1KSnkcrjaxM
         sOrbtuJ3+r6c8ae05ILY2XZPtWiLeCO8Q5aHsQCb2Z/SVoCjQc2RMTbYdVo0H2BZPaeN
         kVFqn9wMlqhVCH1V7K399iRdLv3vbvm5puZ2/ftS7t0ITLX0gE7UkiAR7hCvQJMa2H0a
         R2cZPVSwFUIQPDs9EMjEqt9z9qcxAiO2ys+P+w3im7WllEJqzqJeU9X0nEtnvNTH+wzX
         KeMzWb6SAgOg6WbW0k7RgMyhJE6lmIllL0Up/hQ7vflUdSyPMPNK01lRMzYhs9rMMHpV
         D4BQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796818399; x=1797423199;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NuaHj0Sj2a4u3vr4XpmLk5xAuQU4TrHOEZJYZp1cHLY=;
        b=cHVKxJx9Zup7roMHYBArEYMF2dWqA5pfzoKmyeKFi9BAEmlQ34Z+rVmQCIdRXhyoSz
         uZbp8GOG4l395tS/RtDP+7SSOsFXv+dsI92c38o0emlbuXffFrwF4rcaDWN8RVCZhjvD
         +ETnP02TO9K9iqTFfaCTuoRse0aO3A6z9ZYF1OgBzJtZSxz07l6PZpEMY6073Xoovcn2
         NWezYdWdi+IhzisCkNEKcYsCxSy3ITdgHWn0eadTS8E1AdJAtoXE6VniGubJ3OwsaKgy
         24lViAW9OO/tfHOBILj0ILbkgmUjMmLpPlUaZFLsFItP6bbG00itTjU3G78ZLZfxp43A
         3zRA==
X-Gm-Message-State: AB4q+uHZVUj5Eu2ZzzPP80IRF4v9JtL/HC8Ax93kL/9ZiRNkGAf3txze
	Y9zhEzqwLuvsSqKFIkSBrGs3bNycFXFn7fenwNKj+oRmbq0H7QBU2xjpASOrC3REYMU=
X-Gm-Gg: AZFdTZd6QusR4M3yvQLbwiij0fFjZxHLWQDI2Bipv8qfMtUMlJFXNlt52FR3jLGF8/6
	kQtOYXSLI1zwRa71JxuxaWDo5I8pJn383jtc43PVdBf8Yz4J+nJJ9sOpJc6vtdAs1ClwVFwE2SO
	O12GT+4emYqXpL3kUczECzxSsi59Ghbww88lr+KBTinMmf6603foUQ7zvpJqEndMhAT/YzkHcTn
	7j7yyQAuQUij5DxyaxdwWtvYj34lWFIhXznEeRbRveVOj4x4lo/STIRxcQ7eBsLJXn01CEKcs3B
	AKRGeftKYa909i+COzOtP4Hmknmfk4t0LIEblpS7n0lHSWG48gwMqsgjLfLcmBKkl4meuYXg4/0
	g7D+hgY8j3GG1xHISv6HeYGlXxpnMJSLN2DFzeg1uyYRz56sCczx84MmjBPxMq30jz6OYaHid7w
	QU3XVtsY551nRpwjOow0AerH6G2s0bFfwtVk20Q/X/ODmrNTKjw0kztW4YTJFqYC5qIreoWssht
	cBIit8UlI+TiXw0D1VkC+DuPvaVqF7zeHuf40mqRHrFg21LILoPCUzxzSWgDl5uIM88pObKLA6H
	WVDJQBUgtqIF25XKC0pGhiMzjn7wO2e/2/NXQvVHs1Bo57r1PBZsFtKlRdCh
X-Received: by 2002:a17:90b:42:b0:3b1:b66a:c05 with SMTP id 98e67ed59e1d1-3b86f370fd4mr2484884a91.14.1796818399094;
        Wed, 09 Dec 2026 04:13:19 -0800 (PST)
Received: from localhost.localdomain ([125.81.164.105])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fbf8cf25sm1646249b3a.33.2026.12.09.04.13.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 04:13:18 -0800 (PST)
From: Jack Wang <163wangjack@gmail.com>
To: netdev@vger.kernel.org
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	"David S. Miller" <davem@davemloft.net>,
	David Laight <david.laight.linux@gmail.com>,
	Eric Dumazet <edumazet@google.com>,
	Elena Salomatkina <esalomatkina@ispras.ru>,
	Simon Horman <horms@kernel.org>,
	Jesus Sanchez-Palencia <jesus.sanchez-palencia@intel.com>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	Jakub Kicinski <kuba@kernel.org>,
	linux-kernel@vger.kernel.org,
	Paolo Abeni <pabeni@redhat.com>,
	Victor Nogueira <victor@mojatatu.com>,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>
Subject: [PATCH net v6 1/2] net/sched: cbs: use signed 64-bit math for BYTES_PER_KBIT conversions
Date: Wed,  9 Dec 2026 20:13:00 +0800
Message-ID: <20261209121301.66308-2-163wangjack@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209121301.66308-1-163wangjack@gmail.com>
References: <20261209121301.66308-1-163wangjack@gmail.com>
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

BYTES_PER_KBIT is unsigned long, so ILP32 uses 32-bit unsigned math.
Since v6.8, negative sendslope turns positive, breaking software CBS
and cbs_dump(), while high idleslope and port_rate overflow.

Cast speed in cbs_set_port_rate(), and qopt->idleslope and
qopt->sendslope in cbs_change(), to s64 so the multiplications use
64-bit arithmetic on all architectures.

Found by manual code inspection and verified on an ARCH=i386 kernel
build under QEMU.

Fixes: 000db9e9ad42 ("net/sched: cbs: Use units.h instead of the copy of a definition")
Fixes: 397006ba5d91 ("net/sched: cbs: Fix integer overflow in cbs_set_port_rate()")
Signed-off-by: Jack Wang <163wangjack@gmail.com>
---
 net/sched/sch_cbs.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/net/sched/sch_cbs.c b/net/sched/sch_cbs.c
index 1c93469c56e3..9ef31ecdaa05 100644
--- a/net/sched/sch_cbs.c
+++ b/net/sched/sch_cbs.c
@@ -335,7 +335,7 @@ static void cbs_set_port_rate(struct net_device *dev, struct cbs_sched_data *q)
 		speed = ecmd.base.speed;
 
 skip:
-	port_rate = speed * 1000 * BYTES_PER_KBIT;
+	port_rate = (s64)speed * 1000 * BYTES_PER_KBIT;
 
 	atomic64_set(&q->port_rate, port_rate);
 	netdev_dbg(dev, "cbs: set %s's port_rate to: %lld, linkspeed: %d\n",
@@ -405,8 +405,8 @@ static int cbs_change(struct Qdisc *sch, struct nlattr *opt,
 	/* Everything went OK, save the parameters used. */
 	WRITE_ONCE(q->hicredit, qopt->hicredit);
 	WRITE_ONCE(q->locredit, qopt->locredit);
-	WRITE_ONCE(q->idleslope, qopt->idleslope * BYTES_PER_KBIT);
-	WRITE_ONCE(q->sendslope, qopt->sendslope * BYTES_PER_KBIT);
+	WRITE_ONCE(q->idleslope, (s64)qopt->idleslope * BYTES_PER_KBIT);
+	WRITE_ONCE(q->sendslope, (s64)qopt->sendslope * BYTES_PER_KBIT);
 	WRITE_ONCE(q->offload, qopt->offload);
 
 	return 0;
-- 
2.53.0

