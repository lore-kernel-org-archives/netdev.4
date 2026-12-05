Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796505598;
	b=pcy93tywfEq3g0swnub21vzBiHXfl6rPWYRZ/bSMTcR/9oIZrhFAQ/Hb0JNs4Jd4wlOc
	 aGCSgDtYOGMhSGi1w8v62kIfOVhpSiIn8kVaL4nKUePGvmGpEDgX5aJaWmzKFVCk91rFr
	 GjzYB3A/AJR8Ckp1/RRYN5o7tYGpAvbtyaYkFfCbIXxdoendwDyPblpePOSDN6RsM8IX0
	 vgNI//HWkZ74h4jMZ11rO4i/KE0ZaJJlfeoMYtyIomPZY7JPHmiHqt9OPsPdycU9OWyKU
	 JwfuCtBzaGQcmSYn+ADfvO6qE5oaFr+Yen98oHk16DyG77ZHO6rIpnXWe6zgppQk2zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796505598;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8eaa8Gu5ihbattkoyMmUPLO+XFUMYg1PXNskPJ+f40c=;
	b=to+iM4ZUh/yldmdxcgdSZkJlcNlgNWR3q00U386SVu8ZvU73JPBkMumOnDCDbmCX76zG
	 Q7k90a6n8gBIChdZLNdrIPJ/FU19xWsAtmPiSAKxIyXAGWWrusxzeFV+WlgIp70QICADe
	 YKXnOozxuGZtRVMKmJDZySzz7+AzbIs+6wSBh/4l/AhARSokdAK+q1bD43FSyLQ9Iefwl
	 bkhrKXs/RgxmlY7W2rgYE3bbzASP8z3du2Q2Tj7sqP0qZAkhghEe1PSp40yofNk1fER8U
	 /L29wuqMn16B79hbro3QDqGIWDu8/9T1aJbyHmRap+F3kj2CjIbrgwlVYQdOTV4zz4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=OZXIu+qH;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B788C606A330
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 21:19:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B788C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=OZXIu+qH
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c4d28f75d62so351284166b.0
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 13:19:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796505596; x=1797110396; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8eaa8Gu5ihbattkoyMmUPLO+XFUMYg1PXNskPJ+f40c=;
        b=OZXIu+qHpMDnEkyiGlI8yBWrt5Q17gXdXEx3L5iBDOLFgjM8z8fBqq2ztkZJaB2YI2
         oMsVpq/TJo00UveKZT6qwNe0xbZA7vB9cYqpbi9L2t/z+qkwH9s8mVJCW3TuGHq7Wubo
         fO3fLuxYQilzx2J27mjVo9tppMBXSrCc8bBoZoSRmtSpRsKMEosH5kZirCtubj4z57YL
         KurvY5qGjgKgrzOX6IKZXH6/BMZJDCU7r1IhDWziDK1Qx/WcmTxHQcoPVkHNQ+u7sqcc
         5YxUyrx+7vI54VML0QnzDQOIjZnjAF78uxktRWz/J3H2DiTBhxboZ0/M1bHXWfgaFv7o
         ycMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796505596; x=1797110396;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8eaa8Gu5ihbattkoyMmUPLO+XFUMYg1PXNskPJ+f40c=;
        b=QxCM3ql9KvPsjA9vifNmUE2IHMNyoeTywD51N5sxCc467kuCezNP0sx9AolDQtx8y7
         G3zTASOB/vdGrOcCp+OYg3WCrDaVGct6Zb/EHJsitDNP4s8x+qZkqeaqhumhYTtFiw2/
         46GJKAcpZwAG274+RAx3FbKcpLtuZg7/vVjjYnC9INL0tx3E7EH4BjgEWJX//UGjbSuA
         +B3qyQinbOSoBrzqCkGg8ChC5sa8bRPzGejSqK1vDBRdi25jL0CDsA1YaNmCdUoaV36F
         5fAXjTBzibbwty66Hu78YYYHt+HT1xZMeXWEAhG1wg8pqs6oQKnKNQbzN500ew3YeU0i
         TEqw==
X-Forwarded-Encrypted: i=1; AL+hErGxVidXu5cyiYCa+/AyYjKPF5xwwu6BSyTcUlOZ/k9a2BNCvCqcXzC1uaVATuMCjn01TO/g8bQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9wca9UTaG3OO839EbtYAfmhM4bihEqvu/JmIin1xdTQpYYkSps
	PGX4q7J7dpJs3p2PlusalhTPndlOBk7DGal0fGI6VyuCYLTuwI89cTzltQsPqmI31w==
X-Gm-Gg: AZFdTZc690C4IS1/Dn1pmLRigBP/9NOowz709AiwUuLaaZo+fdu8RJgeTxFBLOcS/ne
	XkryGWB68r5yUz1I/qybhkS5Qpcc+f62ygx2LnbynB61pXvK7vt2dIilw9ovaiI70wW+opIAXyV
	WYZNS/jrS5XnkYhGl9ZICwf30/1mIMEQjMejdcdoXRkHIQqjzMa4KjOpPQSRa9J1jf44QJpo9H0
	hD2IktEKLbt40ttN3SEz2L1k5or4oU1jBhbTAz46lerAG/42QLi6PNRsZr0noAnpAJ01SvmUvSB
	iQxLKB+xQjBwfWDQv1hUYfOHCwHfjkqFRbHWl2kW38rcGcbXTc7pwhDsl+DI8+vBffOp8TM8sOY
	u1bR0VacxI/ztVMZudANXWz430vV4pIPE9Gr64o6dHwqP1MYifm90ywRsXdSD3cIuu/KOSyT3KB
	sU6+duIbdicnS5J3BX35WLRqt7ekEGrtH/B2I2Xi90xCJRMzmoVqmo66kZn2Babno+UNXm/gzss
	gKtkKXnD5LCzf6aJByO+y2pbI8vl7F89EOE4pT1Q0t80zS/Fgq/dUYra61O5Zug8tVsjhXKJz9+
	y1WGZDNwn4G4B45qUOTqDixi+x7zXKhfnQV80KcRQabV8uZFolyslNVSNRwpXsbUNt/QIY5FHKx
	4jWh9qoZ8YZ+nwxEpg2UYhmaH7PVrwOx5uti7mNm0a1Nr3F1iYGFZhAlq2G+RNVx+2EXFcGnErh
	VgW0fRRmKGiECDpB3gHgR8gC0HLbqFYh7YTQnD2gADHapoWSLfqdP9adBv5UkKQJqy1iSYQ3ltT
	wQfF9gnEmOwPnRYBPDURYmR00qHlmtcqhwTcctl06SGiO8BECg9ktxPCGLEskHDA/VJgcRIbLm2
	FwyEm9Jp7pYQQpf3PsrnZ5tVIYHt+8ApuA==
X-Received: by 2002:a17:907:ea5:b0:c31:7495:e57 with SMTP id a640c23a62f3a-c526252d478mr404884466b.44.1796505595770;
        Sat, 05 Dec 2026 13:19:55 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.220.106])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b64bf15sm282593966b.75.2026.12.05.13.19.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 13:19:55 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netfilter-devel@vger.kernel.org
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	Felix Fietkau <nbd@nbd.name>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Shuah Khan <shuah@kernel.org>,
	coreteam@netfilter.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH nf 0/2] netfilter: flowtable: untagged pvid of a bridge port
Date: Sat,  5 Dec 2026 22:19:52 +0100
Message-ID: <20261205211954.22155-1-julius@bairaktaris.de>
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

On a VLAN-filtering bridge over switch ports, with the LAN on an untagged
bridge VLAN, the software flowtable never matches packets from the LAN
and, since the transmit path pushes the VLAN itself, sends the replies to
the LAN tagged. OpenWrt reported it on a realtek switch (Link in 1/2).

Patch 1 leaves the untagged PVID of a bridge port out of the flow, for
switchdev ports as it already is for the others, ignores that tag in the
lookup when the switch adds it, and offloads only a VLAN that is the
untagged PVID of the port. Patch 2 adds the software-bridge cases to
nft_flowtable.sh.

The switchdev path was reproduced in QEMU with dsa_loop and a switch
model on a veth, in three modes: frames to the CPU untagged, the PVID tag
removed by the DSA core, and the PVID tag kept. Without patch 1, every
packet from the LAN takes the forward chain and the offloaded replies
leave the port tagged; with it, both directions stay in the flowtable and
the replies leave untagged, IPv4 and IPv6, UDP and TCP. nft_flowtable.sh
fails its four new checks without patch 1 and passes three runs with it.
All runs with KASAN and lockdep. No struct changes size.

in_vlan_ingress is no longer set after patch 1; I will remove it in
nf-next.

I used Claude (Anthropic) to help write these patches.

Julius Bairaktaris (2):
  netfilter: flowtable: leave the untagged pvid of a bridge port out of
    the flow
  selftests: netfilter: nft_flowtable.sh: cover the untagged pvid of a
    bridge port

 net/netfilter/Kconfig                         |   1 +
 net/netfilter/nf_flow_table_ip.c              |  41 +++++-
 net/netfilter/nf_flow_table_path.c            |  29 +++-
 .../selftests/net/netfilter/nft_flowtable.sh  | 132 ++++++++++++++++++
 4 files changed, 193 insertions(+), 10 deletions(-)


base-commit: e9d78fc6741ac06d438cf64e314c28e57014432a
-- 
2.53.0

