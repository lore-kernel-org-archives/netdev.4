Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798844370;
	b=jjDbmNr9gQMK8KrK1Lc2GSBBMSiCxKZQWPeNYv1wdYkECTpQzmueJ+X4631uD9MGR3lG
	 2ihkjmgSoDWvoSxo+e6QGXWrdToT0Ok5rwbTv2Fc20WbKVBTqn9n+hbHJT+1fV3s86xxJ
	 HerI8Y8mC+L6XyeI/S/JEZSA7csnulQdua5li8+JOSZ7NuTgIgDz66IndnFkyVOm+jdu9
	 vPTU5yP1bJrv4kSjjaT4ysiY/ihoSqIcMEHkuo+AfqGi+Etm/6Jt2qY5HlMY6HhFDCM3S
	 3JIsLLiiA/EGAe6E+tIV8cHlfddhE5Xc/Tf0b5DKuoZMe8dGmU7gNxSQn3oQqgMjt/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798844370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qqWJ0+v2hlMKP4r/5zO8VJ8XZDNK9xNa0T8lj3xTYL4=;
	b=fjSc2Ixtsgh9NmNEATu3gz/Ex5X8VCT5lOTXADK1EIz4YECv3/R6c68MCq1saepIeVnQ
	 4qx8zbu1MqPb4xGAePKznFuh8rjTFnZn88yExmKBqjvR55tTi66EXglyB5R2WMrT4xTEZ
	 gd2iWXdh5PmPbU0SyMXEQLiGcyKGkoOInbZONYa2EC0qjHKksE6l0paPr4ZFp+zDw0Oao
	 cLxU48NqKh9R06Z6CeedaVo8sMR0f1B0n4+b392Gp7NEpKaEq6JkVTGNG9LW9fJYu68tO
	 LWoCsar1PV8TVe1/fM54d1fer/ABGmUGNLtfZDvtgf5RJYqMxGCnxG0sYAII6ETPFXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pJT8zZo7;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 658E9606A31F
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 22:59:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 658E9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pJT8zZo7
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3bed610fb3bso248293a91.2
        for <netdev@vger.kernel.org>; Fri, 01 Jan 2027 14:59:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798844370; x=1799449170; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qqWJ0+v2hlMKP4r/5zO8VJ8XZDNK9xNa0T8lj3xTYL4=;
        b=pJT8zZo7pQnASbJDW1eP9raq0iT7sz20e6DY2IGLJKBFqOaBa9AWdPW02TZ91ORMUl
         McOGcySyyNz9SwBl0V2LirkirPGjrNW4L493Tg14uwixxWT2+bubrrY/lcFQxdA/9AeP
         N5dHOJls12MICXq0m40OIvyJX6uAICbum2J5df3oqEvifkbi/59Mjei9hyBzb3lQM1o+
         d6v03qpVlr36tDbINVLB5/BXGcG66Ok43xeFylHdwnZgrjDVJkYJjPQrXWUbJ72saE4w
         a1M38GbuBjSvB12La+FL6CzewzWwFKQep1bEXX+Jx77I+bNT3cHd50a1lU4ufX3VLg3S
         Pwug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798844370; x=1799449170;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qqWJ0+v2hlMKP4r/5zO8VJ8XZDNK9xNa0T8lj3xTYL4=;
        b=N4iNMO0P827Vqu9Ugm6NangmISvdN/Inkh8Zx+gHfZXX1QpJ5jbHfYHNXzjYsWzedx
         wMoefXDMGnujFT4ODiY/GRLTGMHpttOkTVjh+q1zQ4sz3zLIQI5EUTHjCjl0HgI89yYu
         XTpob8Ck0k+wwoS52Ap3VNCfGv5v9d6eOS6SBreJlq57ub8wCgC9uw2R94Fq5hv7B3i1
         8Bb/f2sUTjgLwXmF6gjEKJYe5ogRxyRLd2Eg8od4f54ailbV3oCctVgeMAq1dvRa9DZC
         jsaMXReMrSLZOx8e48rSA/L0SzqLDBRPr30D1LUzJ4wqDu2Axf7WzaXi+I9ohBoLAscj
         nxXg==
X-Forwarded-Encrypted: i=1; AL+hErFLvNWWaI5qtV0D9YbujiaVOYXpnzY0RxYNZXTDr6dSkBn5/aVtThIHM/g3gaE0FVDopV+x2UE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHAKPj8uNivW8UnLmcw8Koz6faZEtdUH8MhA/5yZBEI8hONY7Kj
	AwrPH6Vj36Eoy4Vi9k9/WD/4JGHarlOpJWBDeK3TXSnrkNH6Lcu+9Lo7
X-Gm-Gg: AZFdTZf8C34UArS/jJyWX0QMiW9GKS6mzMt0L+fYqGq/yF1lzRHkJAZQ1sNTMrig1ED
	zZhwQxAxKa1fmYmv8BtFFB8zqob/v3hogKLFMHRYjURQ1vz1uo/qW6HXtAnropjfZoJK8zTGFJT
	x1/TMOlODFiqoh2pt/TmVu3g/O4YL1XoM1BHsJy2fnfp8H/UXcvmM2AGFZ3syJAv6UI1wp0CdK0
	SeZLx+dGZoKSsqKTzlPI1BtdlZMAYo310j5icIjgX6jYrtNhweQHtgaaaskCo3o8TrwU8opdx6t
	AkwYoWP9ANqlpYMW9b7s/A7SEEU0x+S4wvqOyT/vJ5RzxmKFDRUSm30nVQtwd3qaquDKo7WYNZr
	5GJHeQ6TJ24qxeOBcqo3VGdbeLoToGDDxlJVuMOhQjs4XKWaC7mpOhF7eHNRG9BPAbO8Ivq578V
	ZXbRdzCEz2ZN81drGjH2gtiiwPnKGud9uKmcawnkulwe14PKysImDRBgDnWHq9JLJNVhsQJ+tSC
	9zmVHSEIMd3xNVbnGi9IkfVBDs45g9KlGkFjXfZpBxiYT8dEZg6uT7vUwJlFz9Vho9g2rMfaE1b
	aGOHl1CHwRduWVqqFNE0pbNl8WO1CXsddcsz3ZneKVLmLETBaG7CdZHOHtDeLsRQmQ==
X-Received: by 2002:a17:90b:4aca:b0:3bc:d1a1:480a with SMTP id 98e67ed59e1d1-3bcd1a148e4mr9134523a91.29.1798844369553;
        Fri, 01 Jan 2027 14:59:29 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6f38fab0sm65150905a91.1.2027.01.01.14.59.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 14:59:29 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Eric Dumazet <edumazet@kernel.org>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>
Cc: "David S . Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Florian Westphal <fw@strlen.de>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Stephen Hemminger <stephen@networkplumber.org>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	toke@toke.dk,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	netdev@vger.kernel.org,
	Minjun Choi <sbfmt06@gmail.com>
Subject: [PATCH net v2 0/4] net: fix double free of shared conntrack extensions
Date: Sat,  2 Jan 2027 07:59:18 +0900
Message-ID: <20270101225922.1546-1-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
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

All four patches fix the same mistake as commit 3b06e1686f15 ("macvlan:
drop the conntrack entry of source-mode clones to fix a double free") and
commit 81da8512a8c6 ("macsec: drop the conntrack entry of delivered clones
to fix a double free"): several packets share an unconfirmed conntrack
entry and are received on different CPUs, which corrupts the extension area
of the entry or frees it twice. An unprivileged user can trigger each of
them in a user and network namespace.

Like these two commits, they drop the entry where a packet is copied or put
back into the receive path, and add no check to netfilter.

Patch 1: clones that a VXLAN device sends to several local remotes, or
back to itself with route short circuit. It also stops the conntrack state
of a packet from crossing into another network namespace.

Patch 2: ICMP errors that VXLAN and GENEVE build for a flooded packet that
is too big. With it, a stateful firewall also recognizes these errors.

Patch 3: packets that netem duplicated on a loopback or VRF device.

Patch 4: the segments of a GSO packet that tbf or another qdisc split on a
loopback or VRF device. It adds a line to each of the five qdiscs that
split packets. The other patches do not depend on it.

The reproducers are not posted here, I sent the ones of v1 to the
maintainers separately.

Changes in v2, from the review by Sashiko:
 - Patch 1: cover the route short circuit, and do not clear the mark, which
   also holds the group policy ID
 - Patch 2: no change to the code
 - Patches 3 and 4: fix it in the qdiscs instead of in the loopback device.
   This covers VRF, and no longer breaks the answers to rejected local
   packets. v1 had this in one patch
v1: https://lore.kernel.org/netdev/20261229072014.143-1-sbfmt06@gmail.com/

Minjun Choi (4):
  vxlan: drop the conntrack entry when the encapsulation is bypassed
  tunnels: drop the conntrack entry of the packet from PMTU replies
  net/sched: netem: leave an unconfirmed conntrack entry to one
    duplicate
  net/sched: leave an unconfirmed conntrack entry to one GSO segment

 drivers/net/vxlan/vxlan_core.c |  1 +
 include/net/pkt_sched.h        |  1 +
 net/ipv4/ip_tunnel_core.c      |  2 ++
 net/sched/sch_cake.c           |  1 +
 net/sched/sch_dualpi2.c        |  1 +
 net/sched/sch_generic.c        | 16 ++++++++++++++++
 net/sched/sch_netem.c          | 18 ++++++++++++++++++
 net/sched/sch_taprio.c         |  1 +
 net/sched/sch_tbf.c            |  1 +
 9 files changed, 42 insertions(+)

-- 
2.43.0

