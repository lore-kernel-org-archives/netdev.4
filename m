Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796483519;
	b=qGcu7Fbcq8b2JPcwJ4S0rF/vyxeJ6jOmH+csU/GXcXeptYWxwZVwxeBhxUA2aP23X7Fk
	 7eIGimUdL5WFF1F30Tyt3+EuGihChmjs7axAnYys/Jdt1wS0WM39Skc/0gw06KMhDPEOy
	 vgV8XOiAyHauoFC079zLgLEsINUpmjhyG71eLV2NIV6qJq5Khgp/u/Bqg5MNxvZpZa7Z8
	 5Ov2Xqa0ExOAzxB7SkBXg3ykzErfMjREjcFo9+siYpZleMptPv840JCQE0cAZl2tae0Ao
	 fF1eua0d7er6EN27Fx12qJj9+S9jOlipjaOwkQxoq8Rsr3nnm1xCnwYkRem3zi26rpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796483519;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=3STSUui19MAjvjMx9oC2543bJy0/BNe6L39R/1O3kzU=;
	b=RHKp9fA+rLWnnzXQq29MQQBvTcGgtfFL6HkSSS8d+v4Mo6PJr2RvwP6fAT7JSo+QfnQS
	 je+bfx5cRPqVdr1T7X1MytMN1zv6+MbXrZG4WqEFPsWjor0sgyIOVgxzUqlCA88TSQIuh
	 homqUlbNVCc4TYCmLjLHjkO2LmiFRjJpbbcLL2BqUwOWn5iZVse8upNvcyrcAEjscxk2O
	 xh79XnvUvMXofdF3vByYTRBzkrRvaYEVR/6ebgSzPcpDEEmTK7JoayV2+RMlhNanpszwY
	 yWmzj5K2k3FBn77tubdXSsUDK5y8LD2v2drcdldET9oHJKnh1FmyQ9BwPLvVO/7JS2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=FoYNWWkT;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC4C9606A322
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 15:11:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC4C9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=FoYNWWkT
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6bab377105dso2303355a12.1
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 07:11:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796483517; x=1797088317; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3STSUui19MAjvjMx9oC2543bJy0/BNe6L39R/1O3kzU=;
        b=FoYNWWkTispsYs8DgCx4MkGo/fsVh97kghlUSiQRYNNDRN0xc2H19RUl2BmcdY7tws
         JbBvxZwjV8ojF9K+cE+//nl5GgzQcwJK7xhnFj5rW9thPDSFkp4wRc7D/fTkMW1lq2uS
         XeiOpxNV9vgpLQNAlozPOvE6Qa4zTSP0WXYcWvS9cKqEmml0RdZLpbNF3Aq3ZGVekdYr
         eBiUhALEin8JlgO6uibz2ZCBV5eDpcRRbTx7/PM2NgUQpSVJlGRzf3kORrFFlc8IESBF
         /qWaCcomptWRrGR5Dmj5QaYvvGC2fYNkG4GZrFsw1YKOYCvxgk6lZHRvR85IUbXxg8c0
         0UVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796483517; x=1797088317;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3STSUui19MAjvjMx9oC2543bJy0/BNe6L39R/1O3kzU=;
        b=FZinlilvdrVfibi+RpPxhhT2MBW5nx/O+uwALK4SHZZoCdk0QcQX97Qcj2oG5gG+p7
         NJ1u8Pui90vYn8gLc3s870amrMgFMhJkN/7ORhm8uaCt1pnz+Lx50EO7+yoF/RHHdplD
         R6rD7oJdhQpb0PeHWGz25F3grKkNlGb4HL6tjl5IoBiJXjR3bcSlAnd1WtCSAT8vdaTG
         QFbGamOPTHSCzE/60/cg1jJTI//9bKmBf9GFT8L2i6BUb15NJ+L90LS0LcoS69HG8wDm
         +IRZ9TEjdV1dBG/9W3qgiedo+AwRBq+hC+hVAfeCPMN/g9W5FdMLyhVYOnY/WWDyt2VM
         HulA==
X-Gm-Message-State: APuU4Z/WKSUqf1c4EQHSHisdKWtOPjgX9aQ6cNeU6sLXD8hos1pENBGl
	kKHfXGvwbYmH5SJi+LVP2lfXwMpdq1pF5ZtcFZGjcgYvQf1xp3qRZbrlqTqIXYMpjA==
X-Gm-Gg: AZFdTZf5n0BP/TaQCz0oboY9iVh9CXyKlqgTwMEUj8CGf0EOkqAQrtw3MK+BuUY7DBd
	091Vjx0B3C99W224nClyxXT6vM3zT7u8oQ+JY1rbyDqLeKzCdPTYECZ3QxM8jjjGBOT02i/Y0bD
	tFnGNMd4fqnkDl+RJxlwcOKwovnRp5T0kXg+dSf2hbzKd32+lHR4x7IReHC8aCNtqjNtgRbpCFp
	uZfABlZ1uPp9zHHWx7NNZi6geTsDsN2FwT3XEpy2IanpvDHD0iuu34LlP530TJetvUn2pEEp73I
	EmoyfEQY1DrRHIGimhDBTm8gMES+iIh+3Mf/VQ1ns4NiOKx3deIVbg7YVPLpZ8kgHphRhEaF1+z
	J05GpCS9E6lzqYyo/yYU4Tz14q5zKJ7uz6C6F40q6AKh8DRYk4mS/G4v8hgin5tp+rDPg0yjy5s
	SrvB2rg3Ycx6D0Lcd8LDMARCM2X/X5Sp+5Oz42rTD9E17d2lujcpMtp42oegzLt7ZNQoRAv9HIi
	ehV1K+Y5ejN3a7pnv4Y5n34LBap9qE2191N5LtwqP9dKGkzii9mOm64dVndIEkqpRiZDGyBcURJ
	AdDMZvX2/pxNqmliLH5mIQ+raMfv83iSRj+roQ8/PJudjPGwZbTs7TjCoXaxtEvtlbQXASNNoZh
	WiBSFx724Mx2bzm5BjAisXLqr5VWsv9CQLH99xty6uG/AVerldoSuxL4K03axK+21TvZxRYq/zr
	w73y9IxO/uN4K5xR75UQSApzckmgnaRlC238qGbqFvynRXmlwTF9S/+HsvGJ1gXoDvxofhOx+Zw
	ARrfXexU2kMqzAOSN3B8SssyyorLqAZ82ck79tLzOQT2GYO1iD7u4Zi0FxC7odgzSuaHwNdhHck
	EzTv/dtHLpojNLrNfIU2SsRZsKzaDa88tZgND1CC7g==
X-Received: by 2002:a17:907:1810:b0:c54:9fc0:dfdc with SMTP id a640c23a62f3a-c549fc0e158mr139285866b.16.1796483517061;
        Sat, 05 Dec 2026 07:11:57 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513575.dip0.t-ipconnect.de. [217.81.53.117])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b38059bsm250753266b.17.2026.12.05.07.11.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 07:11:56 -0800 (PST)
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
Subject: [PATCH net-next v2 0/4] net/sched: sch_cake: per-packet cost of a shaping CAKE
Date: Sat,  5 Dec 2026 16:11:52 +0100
Message-ID: <20261205151156.2702805-1-julius@bairaktaris.de>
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
capped at 100 us, and keeps it exact where one packet time is longer
than the cap.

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

Each patch now carries its numbers from a Xiaomi AX3600 router
(IPQ8074, OpenWrt's 6.18 kernel). Tested under QEMU (KVM) on net-next:
the cake and cake_mq tc-testing cases pass (46 of 46, 1 run); forwarded
TCP that veth GRO turns into frame lists goes through cake with
split-gso at 900 Mbit/s and a 300 KB memory limit with the backlog back
at zero afterwards and no warnings (1 run); each v2 fix has its own
reproduction, which fails on v1 and passes on v2 (in the patch notes).

Changes in v2:
- Patch 1: no slack below about 121 Mbit/s, where it only added delay;
  message no longer compares with sch_fq (Sashiko).
- Patch 2: message states the call rate (Sashiko).
- Patch 3: buffer_used no longer wraps on a split whose segments carry
  less truesize (Sashiko, and a soft lockup a user of a downstream build
  hit); the autorate window is left alone by a split (Sashiko, and our
  own review); the parents count every memory-limit drop; only
  aggregates queued whole are split later; WRITE_ONCE() for flow->head;
  comment and message corrected (all Sashiko); SCTP (GSO_BY_FRAGS)
  aggregates are not kept whole (Sashiko's review against the
  development tree); nothing is kept whole without a rate; a failed
  split corrects the tin's packet count.
- Patch 4: message names the miss cost and the nat case (Sashiko).
- Rebased onto net-next d5cf954cebe4.
- Two older bugs Sashiko's review led to, an autorate window that wraps
  when the ACK filter drops a longer ACK and the overhead of an SCTP GSO
  packet, are sent to net as their own series.
- v1: https://lore.kernel.org/all/20261129151144.2194312-1-julius@bairaktaris.de/

I used Claude (Anthropic) to help write these patches.

[1] https://lore.kernel.org/all/QDISC-BA27.v13.r0.20261127065026@mojatatu.com/


Julius Bairaktaris (4):
  net/sched: sch_cake: give the shaper timer slack
  net/sched: sch_cake: dither the flow quantum from a per-tin generator
  net/sched: sch_cake: keep short GSO aggregates whole
  net/sched: sch_cake: skip the dissection for a packet of an active
    flow

 net/sched/sch_cake.c | 357 ++++++++++++++++++++++++++++++++++++++++---
 1 file changed, 332 insertions(+), 25 deletions(-)


base-commit: d5cf954cebe4f175dfd834e1dc471a3aa203ec7d
-- 
2.53.0

