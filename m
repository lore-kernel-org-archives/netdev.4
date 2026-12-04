Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796422847;
	b=TZfFCxVp9314FeEFg0N2HtP0mZTSB9vKWTNIhC0Mw0u28pboRTh/rKaecx+KiCeej6Vx
	 YJ1HJA8dKWJCiBQOo94A/S7wtHWvAQ8ckjxJBPImumJY5RQy0MDwbC4N2Dew9YhVYTHCZ
	 IEJQHPY64Z8ZOkOpaolaNWgUdQWOIwx2h9P9XrEDvT9BfRQ9ZizAMNEQ5W3CqMXjFA+kc
	 hUcDH6U5iswaAsxVD6LwQwfqhENxMhNKPnjzOC1mvBOxUp6J4wIWuX//SIQilnMqGhd34
	 oazT6G13si9pYftuuK9Lvw//gkumOYuVR4aw7LdaBlcQQvOHX9cg5wpuVCitQ/uqisg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796422847;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=qDKO39aswlsETc3dOCVWJjVruImEoy98LipIgpTzYIo=;
	b=bR+Ym5C6xdBVSf8x4t9T0D5xWTFDYBt2JhPSUzQtrFdZKaHDTUd/NixCXNOvzap8aUna
	 aswBhsAFNax7iNjLls4suvp8t+wivtk06yVd0yZ4eiZV6ScFK+8Ev6rP+tVbyJ+n9OLh5
	 NwAqswzvUUeYtJjATXsgSv1g0mciMNar9wQT2WES5AEXH1c4ryYwKKfYV/0kp3/ZYus1R
	 h7IrD2ZyGU5OQfQMVH5VHiGkWZojE9LdxZn0mEYfgL+lj7H2nptpgQiWVg0qvFY0i2ZZW
	 l83zG9fPI9fSbHnixqcTkAqpAqlsBKD43ZiHtoHkdsF9AcblTqZmz86qoydGk7qkDQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=C5SOcS1U;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A29CB606A322
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 22:20:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A29CB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=C5SOcS1U
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c523a954b36so219698966b.3
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 14:20:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796422845; x=1797027645; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qDKO39aswlsETc3dOCVWJjVruImEoy98LipIgpTzYIo=;
        b=C5SOcS1UoQafo+fKU3ciYCLCC3AXpzEK7kHfc6l6zl9sbBAybmOptSApFy85V1GQSt
         OPd4kZRCibszdiz4H5J3YjAhQ84yetw8IfBFtQs+aNUf1Egd/f7DGqyb+7g/BgrvvRpY
         UcytzscqlGByD0Aa1KQCAuL6N+HOlRu2xXUWlGjh+a31thIz5BsTTfFFtdzXrp0w1jL6
         KUmYAcl7PhiZ637snXkxxNUo5TsYeXn4QHisRfwXYQkH85d5ujJkIe5ZZEUfyX9xzx7b
         KVe9iXKNj93J30PShbQuBkkh0U6xlDrG0gNeNcT6VNL8Qim6Hf1SzQkZ3rSwuwpuHwoE
         LBHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796422845; x=1797027645;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qDKO39aswlsETc3dOCVWJjVruImEoy98LipIgpTzYIo=;
        b=PB2q5TtMtDLdHF2184z4140dL1fp8QZX/By+gtIt+ckMDZ3XKIUJImCL6G9yq71eYm
         NPX/ZJ6gWeu5IZsl8Tl90xhnB/NntFhk8Wc0FugXM1w3Ysqxi9EHrx75ucPYYaco7cqi
         hTKrZoGkwCJUiETlDwKTuED2LPuMsYtn4aBPW0zYssvcRE79S44QfF0j55v3SGMkvYoo
         MYdwMiuZWezYcuQvPgdsJzJRJzonV9CWUXNyPAcrUqoz/fpZxsVGJsPxpShdZ5YDDP3k
         /+HEI+eXpKmJdTbfBdNvmFm6Ztm8cF8ySkWKFvKrR9UDgFzv+bZjz2AijcygX8A1LJT7
         OhQw==
X-Gm-Message-State: APuU4Z+UK4ZTWJ2qnyxBPuvJqwpTtCA/y87vHuc4IAjLJq+4tEB97LTh
	6oIOswG3ns/IUWWExBShCaYuW5ARGa3mllk3hvSLyK30V7uV+zrU4x/StP5lzH7dFA==
X-Gm-Gg: AZFdTZcRk9M4VUsXov0UNjDv3B/vWzKp9Q8OfcX/VTorY9/6mdjX3b+wLC3flHGSQA7
	tbzQKSLr5YZtPlr4GNSQQo+z13rfHl3dZoWuYTvj3UCR6mYUhhk+6/ATok8T76nw9tWI4QLOLq/
	rwjLQ/2CmLNBJFjndjlS7Jhwjo9HBO6SiTKsZXYxY0nGrcUG6ol4NJMN50va/GCiD9ken1XhS1N
	hLTmx0znr7X7YCaAxG5qHKOCSiV2i4v31+loRsD+e542SC4qXuxq2+IqAnKtyN8j5EI/EzavG3z
	0GPMmBzzrH+KcEhW1cCIAozTnokwnjn2VpgyaHhq9vxgb44PtaFAvnzyfWlAjphh74KB9NCyQSV
	j+VBWiPbWSCdDu/we19CrAIP0lLpPw8lnNVre6arm558AEoUShbn+J4FMeDmJdztwQQjLM1qhtP
	U3yXzSVsqCyaWL1UaQCNiw/Zki1m2TH0qo22WS/AkLdT4rws3F/381+RYOUZwgIGE0bF99Lq7mu
	HKJVq6Z/TmnE+SJkjAv3L384wN5/V2P76WjqkM/T7xySOB35/u8JAI4VbIEGmlmg7RhweCifOIu
	ld9NgehmaS+k5/6Q5KEEKOngryENgHQyRLrqTuPcvclW1soxV2kHJotWAQTQJi+Fvzz+JOdug8W
	GLu6EEInuNsSwtyOlGuov4JGfFDMAyjoz4eRTwv9qSV6Gtr+tM13KPc4KMF1ZfaP3ugxtWMOKd5
	jjtlj5+SgxyLR8wsSJgrfhT19z+nKEa0Yqv4bPTNrNH0T9lDskvCQddU8GGjE5l0djh0myzyA0G
	HDXEsSOp1q6dUiwoNUUOCHx6E7t4taVHGRs/T9AUVuoFhX1W0CUQUEhZwMMwgw2QQnj050lUR1U
	go2xPhrGsFQtpy6lO7Gy8G+sQvcYVLA2zrdGRpir1ceo+DP8zkZyQPFIwQ1CBMk=
X-Received: by 2002:a17:907:73c6:b0:c40:80eb:c543 with SMTP id a640c23a62f3a-c5261eca96fmr230080366b.4.1796422845063;
        Fri, 04 Dec 2026 14:20:45 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513dea.dip0.t-ipconnect.de. [217.81.61.234])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3ffac1sm170779166b.52.2026.12.04.14.20.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 14:20:44 -0800 (PST)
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
Subject: [PATCH net v3 0/3] net: dsa: FDB events and tagging after a port left its bridge
Date: Fri,  4 Dec 2026 23:20:42 +0100
Message-ID: <20261204222045.214014-1-julius@bairaktaris.de>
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
 net/dsa/tag.h               | 18 +++++++++++--
 net/dsa/tag_8021q.c         |  2 +-
 net/dsa/tag_dsa.c           | 11 ++++----
 net/dsa/tag_sja1105.c       | 19 +++++++-------
 net/dsa/tag_vsc73xx_8021q.c | 10 +++-----
 net/dsa/user.c              | 31 +++++++++++++++++------
 9 files changed, 115 insertions(+), 62 deletions(-)


base-commit: e9d78fc6741ac06d438cf64e314c28e57014432a
-- 
2.53.0

