Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795965108;
	b=rajg9PKDMoTVEcGpvIa1/wGErlWATK94qGpqBxHH/tHcLAqZoxygQB50np9Zfa7oSoD+
	 BUhvDXdhyEw23v3jrQsFyJHMCGkao4yaY0WkHde39Xf1Vh27HMdaoK+48+JlIzMQzNtC8
	 q1cqWeYYdBjishYL0ckLDZyKv2yYtkteHeQoTIL8oShwRnSTI5nB+EY/i5/fDQlqGIUlL
	 yvEFtnotFusOKs5crBKrvjFK78t+f4ldoMTl5gBOrMwJqODgTecDvJXfM1RdAfUyoiXkg
	 qdzS1BUBAiHpoiMiAuHvI0m0piPcyJHLcViBRD/xoXg7oqj7qonTvM/X2bjVaQHM/Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795965108;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=KjjYYY3XL9WiaR/OrufoDSUgmQwXbuqiQj13UApWGz4=;
	b=uDSQnFwTWivG1rBDFd7Q3umKsdX+BHJQ5MABsxzdOHnpKZY8eMoXJmdNS9R1ubZSELgg
	 IFSxZOBMB+nH6rfXHN/oOsqtGTmhaSapQbIEixuv6wHL2iJY8/WkYwZBcVil847stAkCT
	 0XkI55q/YsR1ekxd+MOtm/9St4/UuWs6kQEZNcvW1X5HwSo1mqSLAC1dqwonzI5E98A9+
	 p1kiFi4kElZ5BwlIhuvgqNvwWwIn1+eKocERYqJ7elMxgC1fSz8o5RmpR03k6333AKwfL
	 JuEHoUMfnQI4d5WnaYDOT6+KXwrq1xHQ/KYO9x/FfUiYiMFCiTvc9iLhse0quyyAntg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=OggI9yen;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E2EB606A31C
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 15:11:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E2EB606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=OggI9yen
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so12126661a12.2
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 07:11:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795965106; x=1796569906; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KjjYYY3XL9WiaR/OrufoDSUgmQwXbuqiQj13UApWGz4=;
        b=OggI9yenHemG5yc1UzsWcGaobdfFhl71+1Ci66sNzvmtc7H1bfgmrfUIK31/rN+SWD
         oE5BfqckJFAKohyOvZhySxycLIXnCbECsNfteqI3gIUNmxzi2dHTbACNh/srTfCyWQMd
         +Se/BBF4qkdyddwQWIQWqlO0OxZXk26MLYnmcyEFd8n6PtZIjJsaEMurwGrr6AZapaWk
         ppvseoSZQGKyvZh3kzW+yutmiHLWAYv+0jSLCXR8krAG4aZnU/s6mMqPvRBHPoA/+Zot
         xwgqdJHE9iXBz7CGHqnF3xwMQIc9Vsk8RkAId9gfujeTEPWqsEN+onYUfVW6TvErPDs+
         vKEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795965106; x=1796569906;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KjjYYY3XL9WiaR/OrufoDSUgmQwXbuqiQj13UApWGz4=;
        b=MxQ2tAMY3pGd8Xox4Xol7MOf3rUKUcZ0ZzaerLyLrgSsv44sPsr0rUAuaT5K5K1yfC
         g1mEgc9OEieQJu2bU+rMZj43TtQMi59p4bc/BxgF5m0x1yjUuktNtN6VlvpZ/l2Cb1PA
         LG3SQYxuQWejh2ng013HJtGsyGLmwOX1/wubSiYRIXhv7BFgkPmbKkIuR+eRWQowswmr
         tEJoCO/KnYKPcgsOsWSEXa1QgsFjA+84Eg3RUHbK+akfcUh65D0a5+5+XqtV2JKua3F3
         OhBIkC6OOl/ZnOmf6fc2Qb7Pyi7SJtgoDh6Qecvm8gLXz/Ss+gvxCHhBGhDbJyZdIYPP
         FBPw==
X-Gm-Message-State: APuU4Z8bLh5SHFRf+XAzOYnqZRfehuB6sazDMfuhaPEAjQATiAb45/9H
	gDkHeo+MhYbtAm6eQlj/Hlu7zaP2S9Csi0d1t6KDhks5O0s2AywJA/pzhD+U+4XL1A==
X-Gm-Gg: AZFdTZc/nJqNCmNjTEz6j/mGUMWl1WCxU1Bt4G/+GH/DD6iDDoWGL0w+ukMtgyxJ9Ad
	GFfXK1aWj3aD09+6rAfhYTh1jFRymY7z45fzEfG7bpUT+PE7FSQHbWIqL+aABq2bdz2P6QAsbMB
	3C6IKkl//NOyPYBu9eIviEcT7B+OGjuzv1pAN/lOeaPnFw79Du80tCsZyCevshm5yApV1skJNsd
	8jiVaLSLlODHjruK2Hs94XYqm3tY8BZhFxFe5NUKFNtA4u4tnOOR/LpF/kMNhzXWGuVrRpGrnoT
	Ay/bsuX4g+yP16VumUHSB7/hrFhQWgcf8rpzOdZ3S6MSI7rYUw6Tc+ypVIUoKvYpxJvQMJBEjTa
	mCRVy1UgGSBSydigMGO5XvtS5sBiM397fDHixEMj034gnGvkLVOMEBhPmZB1k4fKqcLdgFQ7ynZ
	Q0QO3UGnvrDJQKuN3vByKc0pB18x7Duqb4MlZ11HI98kesM9Ka7f420HDuIxPGancsG2w0Ye8+N
	0W3+wXgBGPCbpOPBc+5GYeUDJR/tS5+1XkKNo1Myzn6klkD8ryqcKru1M0kqGEegfQbx8zvnrU/
	PAKRDdIeYC8mXlCFbJMc5n4anvEnAUoVQa54mBAjjDwyJ8kxC2qp0ERv5C08BHoBj3tAzpzEp9z
	OlyEqlTHzKtOBC+qvOvw0u5a9YmhlSADXO+aCxmFDXwPaTyAIZSNGI+DspE8ADr+bYMcsiHlK8q
	QHRcfkorqg9fsB50KuDrOWIs6dV0Xpl2Wq10BbZr/qZC1qd490JN2kq5PHGSUE99L74BmqjODax
	GvFlQG5K861UWPgpL9N8/AxfJIe+RC9J/ScMoFRc1mOEeZ2jcPej+8O5WqeMl37wYAY2zN87LlD
	rJFw5HzsWAvntg==
X-Received: by 2002:a05:6402:360d:b0:6bb:b38b:5295 with SMTP id 4fb4d7f45d1cf-6bbb38b5458mr2378991a12.11.1795965105875;
        Sun, 29 Nov 2026 07:11:45 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([217.26.234.239])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba3710721bsm13772795a12.29.2026.11.29.07.11.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 07:11:45 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
Cc: netdev@vger.kernel.org,
	cake@lists.bufferbloat.net,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Victor Nogueira <victor@mojatatu.com>
Subject: [PATCH net-next 0/4] net/sched: sch_cake: per-packet cost of a shaping CAKE
Date: Sun, 29 Nov 2026 16:11:40 +0100
Message-ID: <20261129151144.2194312-1-julius@bairaktaris.de>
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
Content-Transfer-Encoding: 8bit

These patches cut the work a shaping CAKE does per packet.

Patch 1 lets the shaper's watchdog fire up to four packet times late,
capped at 100 us, as sch_fq does with its timer_slack.

Patch 2 draws the dither of the flow quantum from a per-tin prandom
state instead of get_random_u16().

Patch 3 keeps a GSO aggregate whole in its flow queue while its wire
time is short against the AQM target, and splits it at dequeue when
COBALT may act on it. Patch 4 skips the flow dissection and the host
hashes for a packet whose flow already holds an active queue.

The series applies to net-next on its own. Jamal's "net/sched: cap the
accounted backlog before it can wrap" [1] rewrites the classification
and the split-GSO path of cake_enqueue() that patches 3 and 4 change, so
whichever lands second is rebased onto the other. The split that patch 3
adds at dequeue refuses only to wrap CAKE's own backlog here; with both
applied it needs the ancestor check that [1] adds to the split at
enqueue as well, which goes in with that rebase.

Tested under QEMU (KVM) on net-next: the cake and cake_mq tc-testing
cases pass with the series (46 of 46, 1 run). For patch 3, forwarded TCP
that veth GRO turns into frame lists goes through cake with split-gso at
900 Mbit/s and a 300 KB memory limit: the aggregates are queued whole,
the memory limit splits and drops segments, and the backlog returns to
zero when the traffic stops, with no warnings in 1 run.

Measured on a Xiaomi AX3600 router (IPQ8074, four Cortex-A53) with the
patches on OpenWrt's 6.18 kernel:

- Patch 1, CAKE at 900 Mbit/s on the host path with 8 TCP streams and
  four busy loops on the CPUs: 850/851/850 Mbit/s and an RTT p99 of
  7.1/8.3/21.0 ms, against 807/851/849 Mbit/s and 43.3/15.4/36.5 ms
  without the slack (3 runs each).
- Patch 2, shaping at 330/168 Mbit/s with 8 TCP streams: 6.4 % fewer
  cycles per packet on the download and 4.3 % on the upload (3 runs
  each; the noise between identical arms was about 3 %).
- Patch 3, a TCP download shaped at 320 Mbit/s: 10.5 % and 9.9 % fewer
  cycles per received packet than with every aggregate split (69505
  against 77660 and 62298 against 69153, one run each on two test
  images, so only the ratio counts), with the probe's p99.9 delay rise
  at 1.8 and 4.3 ms against 3.0 and 3.2 ms.
- Patch 4: in a perf profile of a shaped download before it, the
  dissection and the two host hashes took 736 of 11380 cycles per
  received packet (one profile).

I used Claude (Anthropic) to help write these patches.

[1] https://lore.kernel.org/all/QDISC-BA27.v13.r0.20261127065026@mojatatu.com/

Julius Bairaktaris (4):
  net/sched: sch_cake: give the shaper timer slack
  net/sched: sch_cake: dither the flow quantum from a per-tin generator
  net/sched: sch_cake: keep short GSO aggregates whole
  net/sched: sch_cake: skip the dissection for a packet of an active
    flow

 net/sched/sch_cake.c | 329 +++++++++++++++++++++++++++++++++++++++----
 1 file changed, 303 insertions(+), 26 deletions(-)


base-commit: f89726ffabef1b08c52e6163b7ab94b0d5f15503
-- 
2.53.0

