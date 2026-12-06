Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796549086;
	b=HXY0tvudEcufgOm7dwMxIhTmswEYJJc6+50izUpVlvnkF1p23j15hMkspuFoBZc6SiVr
	 iex7Gh+sCk8AIost40XhxrLWNijGysXljTD6YOoXVKUwidFWCORgOM7Ix2nol+X7aNfYq
	 8Xz3IQLGJcmpa99UZ/jj6rriToMJ98SeX4N9dd7AP7kbiUbCXMSsXjqcJpRzTRLbuB8da
	 Q2Uo8guk/fO7RQ81vgCcXUDEGm+/6DjE9g64n0u2vkfQytPtudcEk56hio6A68aX6DBR+
	 Hx/7kJ0b6+2YmlYK1cOXAbLDuWaulExWINhqp5iT8Mf4zlYMqDplux3yZd0xybxehsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796549086;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=/45FbYQJP/HqpI21SJsExkojJEqeRqSIZrrW1WqpsWY=;
	b=Zc9gsWeFqchrCEw9sE+QCRd1f0SghryqTBXYS/R7q7zMmpsaZeVsPnCzaqUf8ufrYrCM
	 c4FwcwmL38pXnt/Qx3DzgMoxCo4TkyhzujR9xk9tX3HuSnjsGqUIwdjV733X8A/6ta/ff
	 pZgYARF5gFBFAw3SzKStHyGHuffktFkFYi2K4unHE5Ci4YtC4WIRdlitwmC5qftpDwTEK
	 0xn8z8z8Mq8AfH6KnBd9VpXLDWbvCkU1YT1fXTU6TMCsQuebCd59VGQBdP3hEVRgSrXIo
	 8Qx2ZLTgRFlsx3eLKaupmi76+w4vXXEkMPE0EeIo0EEIW/WIgJc/CZm64Ar/hahHh4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=wmtqQRXa;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3C14606A32F
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 09:24:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3C14606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=wmtqQRXa
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c516a574bffso375516266b.3
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 01:24:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796549080; x=1797153880; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/45FbYQJP/HqpI21SJsExkojJEqeRqSIZrrW1WqpsWY=;
        b=wmtqQRXaDNOKnZYpX87BRtsjib94cvUL8K1f6SJ2Ui3vJ1vxSrsB1ijbnmNnpeuteH
         fQhIduPXkSnksaeF/kreSWF15wO/Ye3mMHfC475CdsigQ8N4IjL14H2kB7xbhVg280Hh
         dCU1B0wXyPbqZtgzlyen4t+wM0picEY6kXm7iQEdGVAcunlz8wUFvJIBywW4gTDIhCU8
         JNN8DeP/hr9G9dD7LdgWzqdrp6wMcQGx1mlFXiEWxG92TsuwAhrzQnxk9LpHh6uQyTiS
         9biG36iGestlXlS73YbohZm1EOxemOEFwDWehpg55xFv8pZnkaqLxePhj2olCuVnePII
         UvYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796549080; x=1797153880;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/45FbYQJP/HqpI21SJsExkojJEqeRqSIZrrW1WqpsWY=;
        b=p1098Cygnu+SnqPv66JPOVvEKaQgILkdOBR4GFCqIiiaJC2mStCaa1swXKXVEIj91v
         ogHTNNe3zb8MGX7vEWqJs4asrladCtoDiBMkfk/dLy+595zLgqchbGZMLaKUt2PtWkpp
         lAIZGBiR1P4/sLRw1vxOyvNm1izjtmv7HfujMjxiTw3VVsSe2QCshSAHDZ4WcFCA77ed
         GKyu8YVDVitgBOYVpq3xRYrTsxpE5YXamFnnjb1DCyXn5bj3y8LWrwrZD0/TNyrKWdez
         AbpTysOrEfdPBodaIODjB66lN2GqWzOCQEXQc8n6qGsTutEVAWGQKYtXBU5qT+9A6LTO
         q3Sw==
X-Gm-Message-State: AB4q+uH87tGafveBnrK+e7AGTLWL9LMEvMiCXEd+sYSrJu/tzD91YQVY
	A7mp5f+UBfXsAPzVbcZhHfbilf9NQo3GM0oJ5kKMOoqavkhbfpzImJ8c5GPIrZLqwg==
X-Gm-Gg: AZFdTZc/z54l6azoPQfZ7psFi+l3fXmRlXp2oQcrJVL5CXdAdctAdj2N3aTftM0R1A3
	fMrIS3WKRmw44PnYzds61ezxhVipISYQWWI9t4/ZEOt2+d1Aon2ZcpuK3Eg6dshwmFI8yZ7DR6V
	Tz3VL7xohYqA1jh1zoUj8xGogn815Q7Zo4NAhYY3550PsQAi5ZKy0ouF8X7BLr6iYD49eeC6qvb
	UxHeuahAs02wtMP92tyArxk3fugnSdCT2b7JRoNOOGr3yvqlNdcxoLHxoFfARZ0tmC9GEjQfXWm
	EcrxpsOk4APvlyJb5CoJ0K+KaMyBkr+vwGv7oyNjTTI1/2EFu3rjrKZ862uy+2NDrQf4FMNVjYQ
	BrbFKcn3Y+Ow8Q1c00X1UDekExtLy5umznxuCxtiPMx2YvwamLgNrcd5b5sJdvv+KUnswuxAksn
	LCMUiNNu91wjGEPwwIAFHuQUxXl5Bq4snyUHUnCTqxQvVavR6XVf9usSAaKmmrksLjCuqnZoNyX
	QU2rffljf20J9Bd5ncEgHbf5A6V5cYxXeYWIu0PJBycriVG+CCDStB+q6EBJ3muPXKfD5ZPCtsz
	DO7s72YtDEQKEQkWQB1ypBAGcrPAh7+pfG6fz8NuSp6BaDwrYlzGE3J4RhcDm5kmTGObepY/fdD
	2g5QdbDR0spLHolD4+hiQLD1x838pd1eNVU2J7rRdSj8o35Uu2CxZfQ4p0XToigZCIbOsAdbLLD
	Kb7nFLt33rIO+rco0og0FcBrv82B47FK98Yp0tjoWOtrUyPlw2cFS6b+N4Utto7d9kiRVMKfQqH
	hi6lmB820pNDsX+wkTgXQTYawfN5A/2nGM39V4My9jNspE9y4EhV2anztNxdp4olcO86y0RtfPu
	2AoeTFDXj9fct4M4TeOrjO4mrrMWck136jLqmME1yNs=
X-Received: by 2002:a17:907:60c9:b0:c52:5afc:7baf with SMTP id a640c23a62f3a-c5261a39498mr414684366b.7.1796549080334;
        Sun, 06 Dec 2026 01:24:40 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54affbb4.dip0.t-ipconnect.de. [84.175.251.180])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5546d69674sm75055666b.26.2026.12.06.01.24.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 01:24:39 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>
Cc: netdev@vger.kernel.org,
	bridge@lists.linux.dev,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>,
	=?UTF-8?q?Alvin=20=C5=A0ipraga?= <alvin.sipraga@analog.com>,
	Florian Fainelli <f.fainelli@gmail.com>,
	Tobias Waldekranz <tobias@waldekranz.com>,
	Linus Walleij <linusw@kernel.org>,
	Pawel Dembicki <paweldembicki@gmail.com>
Subject: [PATCH net v4 0/3] net: dsa: FDB events and tagging after a port left its bridge
Date: Sun,  6 Dec 2026 10:24:35 +0100
Message-ID: <20261206092438.95580-1-julius@bairaktaris.de>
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

Patch 1 drops the FDB events still queued when a port has left its
bridge, and frees the bridge only after its lockless readers are done.
Patch 2 holds the device that a queued FDB event reports to. Patch 3
makes the taggers forward a marked frame on behalf of the bridge only
while the port is in a bridge that has a number; it relies on the grace
period that patch 1 adds before the bridge is freed. Patches 1 and 2
change the same exit of dsa_user_switchdev_event_work(), so they go
together.

The rollback oops of patch 1 was pointed out by the hosted Sashiko
review of a DSA host FDB series, patch 2 comes from an LLM review
(Claude) of a DSA FDB change of mine, and patch 3 from the hosted
Sashiko reviews of v1 and v2 and an LLM review of v2. Each patch was
run in QEMU with KASAN and dsa_loop given test-only FDB operations, TX
forwarding offload and the vsc73xx-8021q or dsa tagger; the numbers
are in the patches.

I used Claude (Anthropic) to help write these patches.

Changes in v4:
- Patch 2: store and hold the device only for an added entry; a held
  deleted entry made unregistering a foreign bridge port wait for the
  FDB events queued ahead of it (hosted Sashiko review of v3, Medium).
- Patch 3: the message and the comment of dsa_xmit_fwd_offload() say
  what happens to frames the bridge marks when a driver grants TX
  forwarding offload for a bridge without a number, as mv88e6xxx does in
  a tree that mixes chips with and without a cross-chip port VLAN table
  (hosted Sashiko review of v3, Medium). Code unchanged.
- Not changed, and older than this series: an FDB event that the
  notifier queues while dsa_port_pre_bridge_leave() replays the
  deletions, or after it until the port is unlinked from the bridge,
  still runs while the port is in the bridge, and a deletion the replay
  misses is dropped if its work runs after the port left. With assisted
  learning an address learned on a foreign port in that window stays on
  the CPU port after the port left (in QEMU, 43 to 217 of 40000
  addresses learned while a dsa_loop port leaves, in 3 boots). DSA
  counts these events per CPU port address, and the replay is not
  ordered against them; the fix is to keep the host addresses per user
  port and release them when the port leaves, which the host FDB series
  for net-next does.
- Rebased on net 6902a2bb708c.

Changes in v3:
- Patch 1: the message says why no in-flight path can take a reference
  to the bridge, and what the grace period costs, after Paolo Abeni's
  question on v1:
  https://lore.kernel.org/all/dfe749f5-83de-4802-bcff-7517ea6b7283@redhat.com/
  Code unchanged.
- Patch 3: forward on behalf of the bridge only when it has a number;
  dsa_xmit_ll() sent a FORWARD tag for bridge 0 from a bridged port of a
  mv88e6xxx switch without a cross-chip port VLAN table (hosted Sashiko
  review of v2, High). The message names a redirect into a port of a
  bridge that has a number as a case that remains (same review,
  Medium), and an mv88e6xxx tree that mixes chips with and without that
  table, where such a marked frame now goes to one port.
- How each patch was found and the QEMU runs moved below the --- line.
- Rebased on net e9d78fc6741a.

Changes in v2:
- Patch 1: the remaining lockless readers of dp->bridge use READ_ONCE()
  (hosted Sashiko review of v1).
- Patch 2: rebased on patch 1; v1 did not apply after it in NIPA.
- Patch 3: new.

v3: https://lore.kernel.org/all/20261204222045.214014-1-julius@bairaktaris.de/
v2: https://lore.kernel.org/all/20261128133503.3887987-1-julius@bairaktaris.de/
v1 of patch 1: https://lore.kernel.org/all/20261121185821.1471559-1-julius@bairaktaris.de/
v1 of patch 2: https://lore.kernel.org/all/20261122173347.791590-1-julius@bairaktaris.de/

Julius Bairaktaris (3):
  net: dsa: do not run queued FDB events after the port left the bridge
  net: dsa: hold the device a queued FDB event is reported to
  net: dsa: forward a marked frame only while its port is in a bridge

 include/net/dsa.h           | 10 +++++---
 net/dsa/port.c              | 50 ++++++++++++++++++++++++-------------
 net/dsa/port.h              | 26 ++++++++++---------
 net/dsa/tag.h               | 20 +++++++++++++--
 net/dsa/tag_8021q.c         |  2 +-
 net/dsa/tag_dsa.c           | 11 ++++----
 net/dsa/tag_sja1105.c       | 19 +++++++-------
 net/dsa/tag_vsc73xx_8021q.c | 10 +++-----
 net/dsa/user.c              | 36 ++++++++++++++++++++------
 9 files changed, 121 insertions(+), 63 deletions(-)


base-commit: 6902a2bb708c4075d3de6ec18ab6a5864c4c1aa2
-- 
2.53.0

