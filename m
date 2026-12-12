Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797094779;
	b=U++5Pz+6uLNQReBHKu4+6EPv4D+jCLRk67zYHF3aNAC8JSoZvZGVhX8A0CqHONtLsi9r
	 qHrllBRb6eT1jVIi6uJ3Wj53z9aVxDKMTlpO5w64KhJ05ubP1NGU/1KLSciYwBqXJZ7bI
	 IFfnv1ocRfZsgu1UPFwZsDraicrryiBsoCIKFO/yJaMRYwTCK8TnXRsp7HlmXvWN3mCwC
	 kPUNEpYbavbk1bufUaBGpFGteAv1paHLyXGqHBTu7q/MiAGrwWACNNR0GSUMosNBlKRof
	 xXBRjdipaO1M6r1z1+aHB6cwpTAmZM2ojfyPM9BMX3nhMbGbvDerDckZgKRiuyS9XwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797094779;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=y40Ys7k+HG4vKZ9SL+6QgZL8KWtF3uGAQnsQJRnnP2I=;
	b=s5mbeukcSb8iCi9sAi2lDjVrzhiPf4u4puYfMKLmL/lXFDw4SxFDFcin2ti5eWIwxkGX
	 FMZTFik7secXGccgAq+z2zkk6p1Xru90CWsgfshQ3s/323KvlWgS4p/NTESMNC1BNCPex
	 u7I9wpGZ0Zo1uhd7ODZeiC4fwG2/rw4RYb6Ef471L/WD6qaze70z6SUvIasgOm7Q8/A4s
	 jdEiN3qidSXOdMfxAQuwSCV9YE6sUOfoywnPg2tFaDWwdcIBZATi6/2YiP1qH60Xdl1Gn
	 WhuhK80jXvOb0UzsjO81k1XmikfhcaUtT3y+VF/4Fp2lPzdgnfyhb88TI2YhwbstnSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=qxnnaxbn;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33281606A31A
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 16:59:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33281606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=qxnnaxbn
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c55ca0025c1so367059366b.0
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 08:59:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797094777; x=1797699577; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y40Ys7k+HG4vKZ9SL+6QgZL8KWtF3uGAQnsQJRnnP2I=;
        b=qxnnaxbn91QD4BVfIW3S77jmjYRSwfiH7y0BzffB1gjlXnTok9d790RqtyqMiUTqlX
         XvhoyRqaxnJUS2vJWKwv0TvlSYxqiXFrBJyyRsDRIaIS726q830dAXs1px4Xyy/MoZiq
         HKHLKaf6iWiP0TVAAjf3tMGYn18pqwVSIOOxSb9IE/fbooX8rEuBhEXcNdpNS16ZG246
         gfmrY5VpHGmdadd823wY4xeAKTa7A++OhfDGpBr7lZB4d1SuNmKOJgQOGynK+S+13vgf
         p5Den3sTiAt8Wsl6nTv5z3Wpq6M6l3d1P4Fzn0AboBIg37uz+Sq44z0f4et+puAaee2T
         QNrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797094777; x=1797699577;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=y40Ys7k+HG4vKZ9SL+6QgZL8KWtF3uGAQnsQJRnnP2I=;
        b=iZTIVNAADPPDX1RkosF3KWEVgAx7xddKR6CKhGzruX8IsFIHUyn7n8dBQ3pvnPENFu
         +WT1lZnmkRyCM3QMkqcd23JNcfmvxurrJ+TM72O2jSVpeE2a8WHddnPY+XbKKXxRJQVl
         LQxgR45GljdQDroL07FOAuoTIJsu6dZZw/7XyLnW1fcgW6aVYK6HKfpdMA3w28t+hp3r
         w9SAIvrvhr6OHwP2DzSTFTEXGcbd5KXns5JZHfs5k1c8n5136f4GsFQ4V+cMeeWDTTWc
         JVI3qXZ2y9gjFhNMfEADjD24wH57oxwD5LkdGUpRKx/qjXH5Yndr75TFfQmmpFAOKVHb
         eeag==
X-Gm-Message-State: AB4q+uF8KEF6lBbE3UkEuXdbJ4flp5hWFsj8m9mFphMJ221297vQ4q8O
	WKMIx0utFQci3trO0PtqY3pZxzACAGbKsBK+hpBh2EYaiGHMND9PhtmvnSVCBdeMew==
X-Gm-Gg: AZFdTZdrMhp08DADFy1I091oAORiiniVwHsdfSNerpQxFH62KR1M5Iq/wck1kx0fsK0
	u1ug7DVO55Eq1Z74yU/qJU0KJNw0VEX5dhqKbR6ruK8JiWG6WVNWy8WPCvkE0PIzkQtr7BCJTLs
	K0IzV5inS3p/GwysP3Qx8emQeuz2y/K13jN7vTHR2ChgCWQY6TBRIOaKM7TbtJbu2iTLY125gEv
	X1ksAL4LayEEcs8GhF+U8WdvF1H82l1mI9/61ngb7lKfwgp1tomSjfMS8f/Ee3gEdPKYppC88n4
	qu9Q0SOXI/mL3IPXUaeoYBoOoQhmG2vBZScyCTGPbW6IIMryX5/F8+uuO8v5RLor0eLeINAWG26
	qFbyh04C5EsMhzx59BwvQE5o4yVpHQi4rObUjX5dCyOBJLvYHjXB0SETva5B/omuUJfEopsqSjD
	V4q5Xk6Am86niJd/o57W+qDnVnHeia3+qKDV5rPOoNbpCN4ancmVd+zvZC4gxraLunADsJRCmeH
	S42SRn4I1C0JXLHDP+K+9A+0iRg22RiFajDcyyEo/smAR/LPEhruqqZsGaTNEujZzYaL6eeVaVR
	Lqs4VhB/aX7WONi4upqEKDc02qD4ciW2cP6kK7dkhUXJlR1AW0r/gAiRCymbYImx1iztJtCqJ6G
	zOTVNlxX7sFROmm+ZbQKRFD59EA6VDjsiZ0aT6eZWmPpD21i7bgbOCelx6yrxpWSbz4ulxjUiO1
	c7eGxGP/u73JDYKe6+wfWgh3dqqHXSOWTkMGAjchPjxyunflsO0YyWjhllOx4EVqdthZN3HVW1k
	7BRFVrOrof0ILmeE0XmAeFZNZ1oiRXp9y2NQtFwzB4gMXLo7/1+KVCHW4t7aAuQjw7PUTFWgUIM
	z82febchJw52jT/PlnONjhcwRy9mL9LY
X-Received: by 2002:a17:907:3f17:b0:c52:5452:10c9 with SMTP id a640c23a62f3a-c55f39a5926mr79601466b.31.1797094777484;
        Sat, 12 Dec 2026 08:59:37 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([202.71.146.25])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0985528sm205751366b.44.2026.12.12.08.59.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 08:59:37 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
Cc: netdev@vger.kernel.org,
	cake@lists.bufferbloat.net,
	=?UTF-8?q?Jonas=20K=C3=B6ppeler?= <j.koeppeler@tu-berlin.de>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Victor Nogueira <victor@mojatatu.com>
Subject: [PATCH net-next v3 0/3] net/sched: sch_cake: per-packet cost of a shaping CAKE
Date: Sat, 12 Dec 2026 17:59:33 +0100
Message-ID: <20261212165936.4080290-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These patches cut the work a shaping CAKE does per packet.

Patch 1 lets the shaper's watchdog fire up to four packet times late,
bounded by an eighth of the smallest tin target and by 100 us, and keeps
it exact where one packet time, as the shaper charges it, is longer than
that bound. Patch 2 draws the dither of the flow quantum from a per-tin
prandom state instead of get_random_u16(). Patch 3 skips the flow
dissection and the host hashes for a packet whose flow already holds an
active queue.

On a Xeon Gold 6209U forwarding TCP through an i40e NIC into one CAKE at
the default settings, Jonas Köppeler measured [2] that v2's patch 1 took
10-18 % fewer busy cycles per packet with 1 or 4 NIC queues and 5-8 %
with 32 (v2 with and without patch 1, 3 runs each), and that with 128
flows on 32 queues get_random_u16(), which patch 2 replaces, took
12-13 % of the busy cycles without the series. At the default target
and without an overhead setting, the slack of patch 1 is the same in v3.

On a Xiaomi AX3600 (IPQ807x, 4x Cortex-A53) shaping PPPoE at
320/168 Mbit/s with cake_mq on four queues (diffserv4, nat, 8 TCP
streams to a server, the series against the same kernel without it,
3 runs each), throughput is unchanged (297.4 vs 295.7 Mbit/s down,
157.4 vs 157.6 Mbit/s up), and the CPU used by the whole box (21.5 vs
20.6 % down, 14.3 vs 13.0 % up), by the busiest core (29.0 vs 26.5 %,
19.6 vs 17.1 %) and the latency under load differ by less than the
spread between runs. cake_mq divides the rate among the active queues,
so each of the four shapes at 80 or 42 Mbit/s, where one packet time
is longer than the bound of patch 1 and the timer stays exact: the
watchdog fired about 28000 times a second with and without the series.

The series applies to net-next on its own. Jamal's "net/sched: cap the
accounted backlog before it can wrap" [1] rewrites cake_hash(), which
patch 3 changes, so whichever lands second is rebased onto the other.

Tested under QEMU (KVM) on net-next: the cake and cake_mq tc-testing
cases give 45 of 46 with and without the series (4365 "Show CAKE class"
fails on both, 1 run). The runs for patches 1 and 3 are in their
messages and notes.

Changes in v3:
- Dropped "keep short GSO aggregates whole" (Toke).
- Patch 1: the slack is bounded by an eighth of the smallest tin target,
  after Jonas Köppeler's report of a regression with the lan preset [2]
  and Sashiko's review; the packet time is that of the charged frame
  length (Sashiko).
- Patch 3 (was 4): message gives a measurement after the change and the
  nat case (Sashiko).
- Rebased onto net-next 82560a7ce5dd.
- v2: https://lore.kernel.org/all/20261205151156.2702805-1-julius@bairaktaris.de/

I used Claude (Anthropic) to help write these patches.

[1] https://lore.kernel.org/all/QDISC-BA27.v13.r0.20261127065026@mojatatu.com/
[2] https://lore.kernel.org/all/4b9f8cc5-e30e-4392-a8fe-ab45924e7a2c@tu-berlin.de/

Julius Bairaktaris (3):
  net/sched: sch_cake: give the shaper timer slack
  net/sched: sch_cake: dither the flow quantum from a per-tin generator
  net/sched: sch_cake: skip the dissection for a packet of an active
    flow

 net/sched/sch_cake.c | 148 ++++++++++++++++++++++++++++++++++---------
 1 file changed, 119 insertions(+), 29 deletions(-)


base-commit: 82560a7ce5dd73a01856b11124e81fd868e7bf54
-- 
2.53.0

