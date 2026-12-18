Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585141;
	b=L7/8W9YMwp/UNhMZe3qCE4DFDhrgJGiX5PL+MDtyhFn/isEwpsEV0ZQmqYpWU3mW6qTL
	 enj80/urAW5iLvvHGrnBCPfsKm+5ziynXDcGa5izIK1dUnVsl5CYF2xk19qWvoESWjUHk
	 M6g3bR/kCY+y4QMA0qTPe5pqcsQPDyyl+uIlQPRL3J5pNGg0HcKBNJtnNYjgWTYQLjfjm
	 SgTjuF6DKZmCBFs0w0D+CO0K4ofnstSAirtvKLHm9bAsKXIMoMqTzITPpQ7JrkXjpJZhT
	 JcIvez/tP0S77iw6YgU7XM+FncFlYSGAPl9rSHtLsYj5GAROnIXz0KOvBOdmKSZ0y1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585141;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Kgze+7r/u/F+oF3yrtIymvsaEZnotd+9GlAIcDfT4lQ=;
	b=wPL9erQCSjzx0FMRUasT0QsKbzjIeXLBFBMRIk5pugohv7px8PpC0hlAkwxB/KBXyuFi
	 WccRX0FWj7mQICs1rdlMUrspZ/UxB1pjulp/EV6c1PR/LUfdPVZRxQqgxLQfPnDg+nTz9
	 7L+hSMn4aTYZ2wBlpQZtjQCcSOqbAbtTuAle2d/XaqkxHdEapud2M95E5pduxat6iNVBH
	 dtwXoJP7X1dmJYuVPofeD/ZkEZPZnBv8GkQ0LuZ809cZiL4CqRvL03FxowlspOouVnHBw
	 ggfdToaxLFNTygohyUFnZizut/saHctGzJZfLnMh7Yl6N/MIzN0mKEuq9IhaZSKB+Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=sLHJ6ND3;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 825BC606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 09:12:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 825BC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=sLHJ6ND3
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b87408c797so2202001a12.1
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 01:12:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797585139; x=1798189939; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Kgze+7r/u/F+oF3yrtIymvsaEZnotd+9GlAIcDfT4lQ=;
        b=sLHJ6ND3Afk1JuoA53xjGSTrqIMjfPaDMs7LtLxdm39iTUBDATCWGtV2jtubmnPWt+
         4/ujAsvPr3J5v5Q3VRSsViNnp4HSxFrYCkWFt5sz9ctYCZtqcLIv2zBgLHCYgXLnzGBV
         FsrbzzHOcDcvWfkdnROoddKNeW0bsqDKgARlZ3gaMEQwdyL/A8Y+ppLSmKOA57RSEaz0
         xh4x62M4MQAdmWTUO6Q9i3NHO/Yr0iRiJ65smj6sH+5wil70qFvSHijtGK+VfvF2Qe1H
         i0F3o6aTE3u/G168UIJFGFnPDQM9r3q7ueRMJfqsxJm9rsKIxyFTfov3tKVvivcuRlsJ
         G+gQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797585139; x=1798189939;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kgze+7r/u/F+oF3yrtIymvsaEZnotd+9GlAIcDfT4lQ=;
        b=ip57Q1VQFXSLmtjidEOOGYwTCpafAEq/48uJhh+w49qEj9kRjcVzTrdGDCUtIubjgw
         sj6zFgewaPG5bRjFUYRE508Ox8sUbFn8rit9g0oXRMxnnVfEJp0BOpZxEnkjwftU4EQp
         CtgavQ+PFlsjgPs87QgTKUxoV02utxYmaA0dNgqfru6ZWN9ZZgfhf+o4z7s1ofrpEm+1
         /q4SmEEPxEysebp0JmKnpNXizIPnGp5t3Gz+5XErAwXiysaBv6UrMO9/4S0h09n/+eZw
         PCdDm5jLOa89ZSel4Q3wU85O9pRAULWlS4EGZZoliaVuMWi1DcgkUqhTcDYrgKeWJ8oS
         kshw==
X-Gm-Message-State: AB4q+uF+5mWY/dn5/eYzgC7lg4EDJuDEikPXXXLZYkAUUF1bamrWT0jS
	Zxj5bXqribgM+Fex6JEeYJR42nTbyUxKPD6bvjpUKUZ2wY5tFoOslPbaGSJWowzKvAi/AKqWZx0
	JOJUqvZn0
X-Gm-Gg: AZFdTZdG1w36kTL2Fi7ot+zVULU3lae8w7GVXippM+YZyWXGyrfH5Q4a6Djl2YwDtTj
	VBO4QzjlJ8z+oGtIml9ymDJqYG2SHO8DfRYDXGJ74XNzCns3QBuJmYNZf1X0H89NgAYrrt1kggI
	OM13FX58wuhytP0DEAXCzo9U59iKRH43a9r1UXQcgNbKSboAYH9gdsKW3GhwPDgzRa/eDqdoWZ8
	s/0nergabxJE1E7eoLU4Lmi0sKM8sf07R981j+1u3oM2ypO5+YYDfyXO2GPsHTxOl/YeHTTGRcP
	3IfnVQcbdidJcmUVg6DOwoZ/CG/U8VgdkpbAryQARAGsWUnBcqU58vldkzjsg5z5u19LPrnPDQl
	b6oWgooB9bR6YYDoHZLqQTdVkFwE+pHyq+g5pNAK7COV/ztHHOcrhjVA+3bjgst44vWET/+x+zv
	q7j6oHjL5mQ96+F8n/0r+Cl4rCiJUY4oYgnMABmLfH1CxLK44OAoVF16ldbadCaRtcXIjeU3zGN
	TMMRFV9Z8lUmZ3yJqHi51Hvn7XIRUaCQ0kgqrvnx8LzvmEx+MIfdKRR1t8eL3l18NhEidGTdxJy
	hw7k7RnX3yctRNlmJ9WqVnzFTVLkCE57iXlBXbLIi6qiBj/QNhSpJapHA3ayjQxG937CFi/sOnF
	iF/v6fBN3hA9Jnm7agaQlBbwMuuJ76tqNJFd8Zpi7yqZ94Chov05DYpdpKTnoFhKUiVnr+3wTTa
	QjzkLGmVCkS3rIA6F4tmte4iAJcUsqgYp3dVdaqkja9NBqGyM1XhTpb8OZ2mLfrvZGlm5eoJvNA
	czCKbrYbVUitU5zGervTbCoV/o45d3Cz9w7M2itXoYGG0o4880ZG7VFaxVBfXD03OYmtcdPypQJ
	MijFIx2jAmReb3iHsMpNDDuNmCTYfO+WYjQMuQEHOz9cq5Ck+/KA53XaOsw6To23
X-Received: by 2002:a05:6402:4007:b0:6b5:4baf:ad96 with SMTP id 4fb4d7f45d1cf-6cb349b8511mr2818699a12.17.1797585138724;
        Fri, 18 Dec 2026 01:12:18 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff2fe.dip0.t-ipconnect.de. [84.175.242.254])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8064d7f8bsm3757851a12.31.2026.12.18.01.12.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:12:18 -0800 (PST)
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
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Tobias Waldekranz <tobias@waldekranz.com>,
	Linus Walleij <linusw@kernel.org>,
	Pawel Dembicki <paweldembicki@gmail.com>
Subject: [PATCH net-next v5 0/4] net: dsa: FDB events and tagging after a port left its bridge
Date: Fri, 18 Dec 2026 10:12:15 +0100
Message-ID: <20261218091219.1546567-1-julius@bairaktaris.de>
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
grants TX forwarding offload only for a bridge that has a number, as
DSA did until the grant moved into .port_bridge_join(). Patch 4 makes
the taggers forward a marked frame on behalf of the bridge only while
the port is in a bridge that has a number; it relies on the grace
period that patch 1 adds before the bridge is freed, and on patch 3 for
the frames the bridge marks. Patches 1 and 2 change the same exit of
dsa_user_switchdev_event_work(), so they go together.

The rollback oops of patch 1 was pointed out by the hosted Sashiko
review of a DSA host FDB series, patch 2 comes from an LLM review
(Claude) of a DSA FDB change of mine, patch 3 from the hosted Sashiko
review of v4, and patch 4 from the hosted Sashiko reviews of v1 and v2
and an LLM review of v2. None of them was hit on hardware, so this
version goes to net-next, with the commits the bugs go back to named
in the messages instead of Fixes tags. Each patch was run in QEMU with
KASAN and dsa_loop given test-only FDB operations, TX forwarding
offload and the vsc73xx-8021q or dsa tagger; the numbers are in the
patches.

I used Claude (Anthropic) to help write these patches.

Changes in v5:
- Target net-next, rebased on d3b2e59b37b1. Patch 4 now sits beside
  dsa_link_local_offload_fwd_mark() in tag.h.
- Patch 3, new: dsa_port_bridge_join() grants TX forwarding offload
  only for a bridge that has a number. mv88e6xxx granted it for bridge
  number 0 when the last switch of the tree has index 31, and in a tree
  that mixes chips with and without a cross-chip port VLAN table; with
  v4 the bridge's one marked flood then reached only one port (hosted
  Sashiko review of v4, Medium, forwarded by Willem de Bruijn).
- Patch 4 (patch 3 up to v4): the message and the comment of
  dsa_xmit_fwd_offload() say again that the bridge marks frames only
  for a port whose bridge has a number.
- Not changed, and older than this series: an FDB event that the
  notifier queues while dsa_port_pre_bridge_leave() replays the
  deletions, or after it until the port is unlinked from the bridge,
  still runs while the port is in the bridge, and a deletion the replay
  misses is dropped if its work runs after the port left. With assisted
  learning an address learned on a foreign port in that window stays on
  the CPU port after the port left (in QEMU, 45 of 40000 addresses
  learned while a dsa_loop port leaves, in one boot on net-next). The
  fix is to keep the host addresses per user port and release them
  when the port leaves, which the host FDB series for net-next does.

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

v4: https://lore.kernel.org/all/20261206092438.95580-1-julius@bairaktaris.de/
v3: https://lore.kernel.org/all/20261204222045.214014-1-julius@bairaktaris.de/
v2: https://lore.kernel.org/all/20261128133503.3887987-1-julius@bairaktaris.de/
v1 of patch 1: https://lore.kernel.org/all/20261121185821.1471559-1-julius@bairaktaris.de/
v1 of patch 2: https://lore.kernel.org/all/20261122173347.791590-1-julius@bairaktaris.de/

Julius Bairaktaris (4):
  net: dsa: do not run queued FDB events after the port left the bridge
  net: dsa: hold the device a queued FDB event is reported to
  net: dsa: grant TX forwarding offload only for a bridge with a number
  net: dsa: forward a marked frame only while its port is in a bridge

 include/net/dsa.h           | 10 +++++--
 net/dsa/port.c              | 57 ++++++++++++++++++++++++-------------
 net/dsa/port.h              | 26 +++++++++--------
 net/dsa/tag.h               | 18 ++++++++++--
 net/dsa/tag_8021q.c         |  2 +-
 net/dsa/tag_dsa.c           | 11 +++----
 net/dsa/tag_sja1105.c       | 19 +++++++------
 net/dsa/tag_vsc73xx_8021q.c | 10 +++----
 net/dsa/user.c              | 36 +++++++++++++++++------
 9 files changed, 124 insertions(+), 65 deletions(-)


base-commit: d3b2e59b37b1d0ac7523f8af27388cd013f86b6a
-- 
2.53.0

