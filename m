Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598319;
	b=syoLGqwSB42Al+F7F/kUUVLgzS7IMB3H0OYD0V7fOLMSveK6oyApQxl3JCCjC/nnB6x+
	 vTiLwPOPuNglLei4tqQDG8th+F2bRh0h5yTUafYRLVyrofqohCkuuArv+6E5LUKAUJ66A
	 S3OqJvZbBZ+CmrbK5DxpLZafiRNS6ifeno0x/GsP1o52pDwtdkSWZsUpxa3JSmnzGl2xp
	 kDk+USBuPYuvg11Mq2pcN84jKBGCSGm6t660ID+jkT439+tzsHVOKkylvFk1yUzXS90Q1
	 ctO7NP1UzZg32Ha0xV30b0TPMO061UYcIvDuG79483qTRLH71V7g+WSOErjaVkWY7uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598319;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pRCkh0dpHRLFWfxSP3kzRHQkC2khFB5CaRA9OUrdSNU=;
	b=kzq8b1o2U+O7LA/SnU3CXwZ78wCP6rGnskVD+/XGMGoOK3+BZU5YGNJQIX4OWVdheOrt
	 IpwPFgSCh2hin31oqj/gWSe5Q6Un140xSwSUJIfjWWV90+GI6vVlMxpJZOt688ZRCC7y1
	 cYYHNxA9B2+e40m/fKJjr+uQsrzPW8M51p4vCnAXMSDX9us7Z7UjcVw6XBOssywOZOTSm
	 RCas1OaWd6oZ0mCAmzoL1csLG1k9IbFjRHizx8r7b1+6wE4hXIBUq99i6wq0KFmpmDflb
	 E68++5VsSdQe1rFVFgA+bZpir64iDkZ9UR+dtfa+XgzZSZVMkNMWeFlBIVLkzdOu+Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=sOj9TsGJ;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E70BD60A381A
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 23:05:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E70BD60A381A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=sOj9TsGJ
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c5336a723adso198837266b.2
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 15:05:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796598317; x=1797203117; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pRCkh0dpHRLFWfxSP3kzRHQkC2khFB5CaRA9OUrdSNU=;
        b=sOj9TsGJq2MccuCxs9Y1JIvRmb4hifuHgJ/x7h/6mbleMbEerF2hDa8jxCZrCvyi6D
         VsufIl5bjeZRwgZlB0v5muHr+h4qBbAaVq6FOO5uTTj6G9X3jCZeRmod5ymgJmcJ7ins
         YpTaU5DYP1CznmIpTy29Zx+FaeygrdZT+2HMO0/p8ehQotiXLSLDxbkZCKCgctQCbkFN
         gQfmYOnevaSpdy98GqjyNi82dOlTEXdsWe/Znq5oQiIFCmK6UKsrzy7F4/LnYVTOL5lc
         JEOAedBXhYn7Z2AVGAJZbo+KtYo7hmOnP1g8ny5Mnult4WpEhqSqcv+rV2jUbmKNFR0x
         yvCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598317; x=1797203117;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pRCkh0dpHRLFWfxSP3kzRHQkC2khFB5CaRA9OUrdSNU=;
        b=PXGPVFnNZwgNSO4ZV2C3eiRX27T6SqQHvpZxpBHmiIahhG7nSjWn2WuZrRStx0iCRB
         iQKnuXmHeDmXZ2sUYbNHIw5iPElpkifGcHJgtyzCmkfYIyJtg+KdWj/DKTmXphacbjJZ
         K5Ofxa/BAMuCgePI5RcvazO0p5HGo8/hBgB57CcBk7Lnp1XmB9M0ZROiLpZFQ7ukEZzF
         7xFctjObtsSEZjqFmxTWaZuXktWzqaV/L8esP3s/KBSSI7f9+LDZLuswvSKQo1mKQYrf
         zLB2+f9X95FDVI4NS4D5N/2uTkp+5q1Itxantu4Z9VzsR9dV5KbxvBuZ51Q2dqoK69pd
         cGNg==
X-Forwarded-Encrypted: i=1; AL+hErH3x+kfDt7RNuh25Ye8BKWB0eTghTsCZS3c/ynWgplsIQoR+Wm18Rzj5OVJHaJ3ffhaCo28zIU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+fXYVPmp6ktf9L3wYe0DcpVy1rCisZf74nO7M5BIiBP6+ghA2w
	f8+HWT8+pki1KwC2UxytMZPj6hqs9REpbjzTkBSOuNHToMrE3O5hPFRIhwMlsXiFGw==
X-Gm-Gg: AZFdTZch9E3BOIydNFJa/xGEP8yNwfgmp3EfgqRbuJvog9acjnVHltr7zEaA35xUKsD
	jl/jX/MsEh9wFn9v9zV2KUrzKsWM7hKMS/AMpaPCXSkpgT/OYEJu5ncLjQ0hlfhd08HVBWvltNk
	r+Wfwuv2vm358wGPwWMwm9anXLSDh72KRkPpd244xp/FjGh2gn80bBVXe605AIsC19c1j0IykHc
	NR8/skxI/xYl4kR6NRZriuwGuAtqprTnnf63aBhisYxCemokm1y6+J3+z9AsIo1du53mRMGh/lf
	+xS3/8V33cqbcy1s32WriF5mWXzvEHx9h9FL6UF2xnxnimroERiu5XrVyQw8cpe5TSF4LH3h1A3
	vvQ7msPzdXPHoVQocn0cVqkqu3VBDUt2l1B/A6Fn0K80S1s8mjhazEdikzi7OQuNIfgarmXMf9N
	biGdmHagoJqjTx1a/sKfI0Kr4LgWXtGHqDtSUK4vZPibzOKWCw0uVEtA+GP45jcFkZtZE/xIQrS
	jlE11oY2THJB4Vp74suYXJHt13neCRLHFyfwpsykmikRYVHmUGhfcmhLQFChfUfLYpGUrdMalNE
	NuJnVOEokTlfE4yjboU5lIkGvXv075bcNxzybMlFYjl8UpS81la9J+3hIbGhzBWi5B+H9tde6/J
	eF2HNseZytcsYcvOEz0U/znH/2RqxUvuCZ/fxv7sTwqZY4THFLr/VoOe1c0Dv6UbetxpgwkXFOR
	WBFZb9sh+mbw1uyj1pdWdbQzwBxw+s0w4IhriaPkSKMuUf4A4oz/IC07IsHgQr6ILoK3jHfdiys
	8O9jhn7ExwoE1dxK9FM/q0NEgSeOc9DS/uNFcO20utp7ed0wn70qU75bzKVi+OdKkMGCEbhPYLq
	aw08S7KY2A16mGC6lsgXYbP6iyWFOmUI0P1HVIxgrvk=
X-Received: by 2002:a17:907:c48c:b0:c42:2f4e:522a with SMTP id a640c23a62f3a-c52624d3568mr549624866b.25.1796598317525;
        Sun, 06 Dec 2026 15:05:17 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3b724esm369946266b.42.2026.12.06.15.05.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:05:17 -0800 (PST)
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
Subject: [PATCH nf v2 0/4] netfilter: flowtable: untagged pvid of a bridge port
Date: Mon,  7 Dec 2026 00:05:12 +0100
Message-ID: <20261206230517.631458-1-julius@bairaktaris.de>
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
the LAN tagged. OpenWrt reported it on a realtek switch (Link in 1/4).

Patch 1 leaves the untagged PVID of a bridge port out of the flow, for
switchdev ports as it already is for the others, ignores that tag in the
lookup when the switch adds it, and offloads only a VLAN that is the
untagged PVID of the port. Patch 2 adds the software-bridge cases to
nft_flowtable.sh.

Patch 3 (new) checks a port that keeps the bridge VLAN: with the address
on the bridge itself, a port that sends the bridge PVID untagged takes
an untagged frame into its own PVID, which reaches the bridge untagged
only if the bridge has that VLAN untagged too. Otherwise the frame would
be routed with the flow of a VLAN it is not in. Patch 4 adds these
cases to nft_flowtable.sh.

The switchdev path was reproduced in QEMU with dsa_loop and a switch
model on a veth, in three modes, as for v1. nft_flowtable.sh: with v1
only, the four "other port pvid" checks of patch 4 fail (IPv4 and IPv6,
two transfer sizes); with this series all 74 checks pass, three runs.
All runs with KASAN and lockdep. No struct changes size.

I used Claude (Anthropic) to help write these patches.

Changes in v2:
- Patches 3 and 4 (new): the PVID check for DEV_PATH_BR_VLAN_KEEP.
- Patches 1 and 2 unchanged.
- v1: https://lore.kernel.org/netfilter-devel/20261205211954.22155-1-julius@bairaktaris.de/


Julius Bairaktaris (4):
  netfilter: flowtable: leave the untagged pvid of a bridge port out of
    the flow
  selftests: netfilter: nft_flowtable.sh: cover the untagged pvid of a
    bridge port
  netfilter: flowtable: check the pvid of a port that keeps the bridge
    vlan
  selftests: netfilter: nft_flowtable.sh: cover the bridge pvid kept on
    a port

 net/netfilter/Kconfig                         |   1 +
 net/netfilter/nf_flow_table_ip.c              |  41 ++-
 net/netfilter/nf_flow_table_path.c            |  61 ++++-
 .../selftests/net/netfilter/nft_flowtable.sh  | 245 ++++++++++++++++++
 4 files changed, 338 insertions(+), 10 deletions(-)


base-commit: e9d78fc6741ac06d438cf64e314c28e57014432a
-- 
2.53.0

