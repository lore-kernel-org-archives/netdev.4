Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466055;
	b=gdAZBQNJOAXFo4FR97anUoTu3zYv4WHqwuj/9tApc5i/G3hG3h5JmspLFPFvcuu8lLOu
	 fD9ArGmJ6aJ727Zw8MBBNHjsUwrF8z4oreBzVdBDsfbtUEyRLzVNgrNjxWC314h3GRTKj
	 tedngAb9vfMiI9bBPMeZ2L+UnONIWuU7hBGDmkclSaCLVXAZLNID1UpgrJ9sD89Hkn/pj
	 hSMRSMo03Mzj9BNbmXlHQgV4hbrc50DtxSUB/aFLdNBCa6yp96XA8m5HfOcC26vi34RvH
	 waKyOs2Db/U0QWgfHy+j0W4hLa5i+vIYQSm9TV3VG5C4kfBaQWy89pwTAKi97dljCig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466055;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=2kN/pcyEeM3da62ng5J+9qpC+7tqd9mtFmCAwZyMwsI=;
	b=O5pctP3BnQdwCBhzlXtjUDzjVOb4HxI6FveSosAnd0AKsGN9FuasB2RLGlVb7G7GnoLz
	 LImEFOpYugzVpEzErTRX4/0zmHPV77Et0RMuKflkTWUf4lN139dBevcuuUUN1gscv1Axh
	 oGhlChS13MNRn48SC3EJqcONYS7tw3IvzVnm99TSQgso+49mmjk90ayulY+WXFv689vA1
	 F3nZRvfntJBOAI1xMZcIY5EHH+Yp3b1yT7VY4UHAElgqddIH0L1O+tZFdOMZS2zBtV3lt
	 lJ4/X7oIInog21eaiy2E+pqoyXEqrGyjG5tC8Hqp34Gl6cWVUHlU8gGCLp8v/8r4sug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="fjaJwrS/";
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BC43606A683
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 13:54:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BC43606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=fjaJwrS/
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c567aacc198so770723566b.3
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 05:54:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798466054; x=1799070854; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2kN/pcyEeM3da62ng5J+9qpC+7tqd9mtFmCAwZyMwsI=;
        b=fjaJwrS/zSHEI7w67W9gJs9Pgi8CoH9LdIr22TeNZNaz0vpxzS5YyaKKhcESUh86aA
         MLDbcglmUPfgMUI/wITp7u1vaXi7J4hpyekJfodHi9+XPUfPXTDsBobw1CZONPvQ3nLM
         LEASXjYsP8aychAYazZ289iXZ1zPeJpQms0Ov6PelnvMP4P5nvvc+jbs3aBAHwAHObK9
         M6GJcor++7GrsnJ8TCVZIHH+C9g2CMY0v6P7efAM+CSpO+G5HljuDxigxU+jwrmVINTC
         zdY0xe5nniQOaJsN7Vcn6Ayr/s7KvXGMdcVNxKZFWFVqHof3w4m1dsBdyjGkO7HG6ubr
         rTJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798466054; x=1799070854;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2kN/pcyEeM3da62ng5J+9qpC+7tqd9mtFmCAwZyMwsI=;
        b=cLd/hqUFKYTHAtNd58dpzcVw8FcVjOPUZsEZMbx+iblF2vHnWTGLMd7TxcgSoW7Wrf
         rQ4JqugN7pdD5aqYM1T7bLC8KCutCt9/F2zX58XYcEyEn36kxWWcZSu1PDLTXjEbh4qW
         VGfLsfs+7tRfOAXZHcw0XsCK8kj7jKI5216BIq4Ib2UCBlafAmywsb+5q1+hqwQkN4SH
         UVnRd/GEoeFkYwOCVpmiBhOBn0rjIPBONKxgvw29VM6I+LZPLiqSVSQBwJoKMx68qmRA
         O296NAVdqUw8e+aIfwFVvYQqVj34a0/RTiT2tehq3vOJ/RuBfiw7VJE6SY5UL8mWPY/1
         tNSg==
X-Gm-Message-State: AB4q+uFvUkOdJseAA1Q/kpCPk1Jd7hplXdzh16fOMC2z4FJUpA03QSFJ
	GgKJaR+bZUIg+gzowKnaLimbhjkLrt0RPuOBORLODCJw07DvKFaU/yyMd9Fj8Dcm/gl2MUc7CdI
	kewsb0PEo
X-Gm-Gg: AZFdTZf3kJaWgigW6Tkq488eXR2T42o6F36yR3EBqQ7HAPFu3hZ/GV5MTXyoQJfNehR
	vskf99DUj7Jx17MyaeSNMAFqZ1dQ5VXt0tywCHeHJejYusqo2NkY7C97nHw4yj5QTchUgmetrRM
	RXXZqKri/jA1XYjR/iogH9VfxzkX1wYfpu87yBFcEV8afcYuuvcSA6Pxe2JiULXTQiJVWC9pKmi
	8ztVPttbdj9MwMQynLmp6qmmLTi53Jpu59WOoSwEsWQP459zf4ofjh9nhpff2EOqa1NoaXLZqNi
	lC/p8iLIdglTn997jbKrs0QpBQn0dMThPuCymjePbiW0p+Em5p9JtLM0EWS9ttWKMEfSpZdksTn
	2CUuP0oJx0+QRkb1zRhFQliF2gp6uI3OZBGwEhSx99VmKNp8b23OqR+W0nzFPLG/rOLKuUmv017
	7vmc6mIb4orst7eotacXOvPvdO2/aPLkPtMAbMsIKJYhZTNdF0itpxWjftqLG07FbKyuRL5kE+L
	5kJ0nQf+QsaSlbR3Jg+HWcYNM0E7kUx3zQ/TmuOCZ27p+Xpo/wjM2vXs3p/tI7J0sp+ch1R5cbH
	L3NgjISozvmjuQ0z5er24I1lefq214BLk6CcqhYW79KE5LtikOde0fkY6shlfvlsx/gR7n4ile7
	61xkIG1VlImWzKjjh1+dZvWX28HFigvr3vFUSfJk/bwAK/pAy3R1gJC2IDSkoKPBy6/FMkbaDjl
	hb+z+cigr0X+vda6HIFa+boz3yswb0R8C4WuDTqpJH+BP9kncHzHDYPwOE/JqndJnL7/HeMBqO2
	Qq/kYDjqp9ZHFjI4ImwrYzpsbLD+iYVbk9y5YxE21P4mv/0Kp18lxCk1tUDyXjM53z9w+hL1LtK
	45ZS852dbYkxS4nj3I4AGFvfaZ2GRjj4kNAyQIsCoajkt5+CXNSsbEhLHS2A6L4=
X-Received: by 2002:a17:906:99c2:b0:c59:c1ed:e4e5 with SMTP id a640c23a62f3a-c59ea82506amr1078862866b.38.1798466053766;
        Mon, 28 Dec 2026 05:54:13 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513ab7.dip0.t-ipconnect.de. [217.81.58.183])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43f789sm781973766b.12.2026.12.28.05.54.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:54:12 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	willemb@google.com,
	willemdebruijn.kernel@gmail.com,
	dsahern@kernel.org,
	idosch@nvidia.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	steffen.klassert@secunet.com,
	nbd@nbd.name,
	kuniyu@google.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 0/2] net: gso: TTL of fraglist segments
Date: Mon, 28 Dec 2026 14:54:08 +0100
Message-ID: <cover.1798465950.git.julius@bairaktaris.de>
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

Forwarding decrements the TTL or hop limit only in the first header of a
fraglist GRO packet, and the other segments leave with the one they
arrived with. Patch 1 copies the changed fields to every segment when
the packet is segmented. Patch 2 adds a forwarding selftest for it.

Eric Dumazet asked about this in his review of the ipmr GSO patch [1].
On an IPQ8074 router running OpenWrt (kernel 7.3) with rx-gro-list on
its LAN port, 37 to 78 of 4000 datagrams per run left with the sender's
TTL; with patch 1 none did (IPv4 and IPv6, 3 runs each).

In QEMU, with veth and net at 38541e187605, 3900 of 4000 UDP datagrams
and about 13100 of 14000 TCP segments kept the sender's TTL, over IPv4
and IPv6, and the UDP ones also through a multicast route. With patch 1
none did (3 runs each).

I used Claude (Anthropic) to help write these patches.

[1] https://lore.kernel.org/netdev/CAL4Wiiq+z9rcCXUWyscc1=EJPaDwvHBNbXRbFunSurVy2wiuew@mail.gmail.com/

v2:
 - patch 1: read the fraglist flag where it is declared, so that the
   patch applies next to the pending "net: keep the TCP fixed-ID flags
   on the header they describe" (NIPA)
 - patch 2: skip the test when the hardware forwards the packets, drop
   the TCP cases, which plain TCP GRO passed as well, and fix the other
   findings of the Sashiko review and of shellcheck
v1: https://lore.kernel.org/netdev/cover.1797599766.git.julius@bairaktaris.de/

Julius Bairaktaris (2):
  net: gso: give every fraglist segment the TTL of the forwarded packet
  selftests: forwarding: add a fraglist GRO forwarding test

 net/ipv4/af_inet.c                            |  14 ++
 net/ipv6/ip6_offload.c                        |  13 +
 .../testing/selftests/net/forwarding/Makefile |   1 +
 .../net/forwarding/router_fraglist_gro.sh     | 226 ++++++++++++++++++
 4 files changed, 254 insertions(+)
 create mode 100755 tools/testing/selftests/net/forwarding/router_fraglist_gro.sh


base-commit: 38541e1876059ae879107224d2e9e86d11bb7504
-- 
2.53.0

