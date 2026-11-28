Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795872904;
	b=DaPfewMf2d1tibeu5MLSayGVn8P+19LKKHxxlp9RIAQSImYoK3t/l62sBIc57KMO2fS5
	 bY2YEmkvNyD9RODAl7sBH8jVw+bwkxu61/F71dohW7gBopE8CrwjCi8RL/rXW32j9aA+W
	 bDGlWOQkld8h5INyJ6we7MdrcasSFIjk3AFylhcbM0qQrdBERKs9bipipl1/3Vmeu2GIP
	 DkOcOSatlw9XmukTfm+eXPcKHbd+xjaF5kTBommjtsiPKVbYzTgq8XPJVPZAm9gQh29oV
	 leQ3G91kLwWWPwW5ovA7S7QZHTOovYHLjcTqpQ7+XeFDze2j6rDAXAazWrya9Zo+vyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795872904;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Pb5cBp5dUZxwGBeRkw3J65oThTXF6wchKIazw/qlrvA=;
	b=GyT+3VKFeA5FI6i8Ww9woxugWkEXiHLZlsjZOg6pXPdKd2xUqFHkC0leftWNsaEp2RPV
	 6ckDmnqj9LqRVFpD+DJCGYU+/ZiAFPmvmRX5YR+AGRMmfbzVPgKXn8eb58iQl8vtyVdk5
	 pt0UbhGH8EN0v/3UIGKAVsPxVuTI8WRpB6/v+zzSCJscVxC1j4GEWXCnTwrMNs6unYrVH
	 9zj2WeOIsja6du5V+wRjpvGERmm4FeMZDNyc1fRnxS9oudMokrgiy7Ss8AdxdZaQRGzm8
	 hPFHMD54hEhCy8149lsTgQuZCYn7zqjt0jYuzwbHdngYqSV5ruajO8db7xyyBYM8pbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=O9QycS5B;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D1F4606A31F
	for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 13:35:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D1F4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=O9QycS5B
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c513a854320so536952866b.0
        for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 05:35:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795872902; x=1796477702; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Pb5cBp5dUZxwGBeRkw3J65oThTXF6wchKIazw/qlrvA=;
        b=O9QycS5BZ4I2mJ/RK6qZkVSRRSr5XUC+YH5/7DjnH9BD8ydDDw0922hyE/9VgaAYj0
         s7ta7YBc/TrOOxYe1LuDb17Vfz5715nPHCzi0jwKsdwwWwkW06MeNt25BtDVmyRJ2Te9
         +mAU8w+BQSbt5gP7W+LYSWGndP4Q04eGztimoHPqtzUSt7TECdZGqYwuimWg27PVSfgq
         yempYg0k/O7QAkfyx3tbL7SHH7Utc1vrBSc50W3vW4/qVu+K7K/yo4P9Pj+zW1EG4u/8
         PFcazxwwO/09CuVYu7zWyAuPt0XTW4E6h/edIUANqgJJEbfc2T/ybI3DZXbkgAoR+WN6
         UOMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795872902; x=1796477702;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pb5cBp5dUZxwGBeRkw3J65oThTXF6wchKIazw/qlrvA=;
        b=FtSO+6Esut6gz9v8RhtHCn/JnkLZwPRlzDvacXAEyhjUt6i0E8TFdgBeb71Hm+eMqF
         8nwkg1cq59ZpkQNgR6bsKTFz++8srjSQQqcmCRQMkcZdCoFQhvoji27B7qbAHpbZ4oop
         gZXcDDiEK4MKClNbxQbCG0+pvAQcpECSckSEJWUoDJKHuC23Es21eHHgMsKzaRqIaUb8
         4p0vWVCFucwRkYf/87FyL9muDcRaCb+rVJYUN7i/F43KFCmDW0fziAR2nvnCVwFUGEdR
         5U0W+YaIga4fbwXP0Y3aVVFPA3B/BoULhJjzjRXiFgj0jXRbfvc61GaCCTzivrr/SZiQ
         X4ww==
X-Gm-Message-State: APuU4Z/oo0RjjmC7rc4viQa1ewxM/s43Qj0DaHTuiJjPyM5S9ZOuXghN
	/8FFy0x+VSWpPgghWq4Fg9/sRj8XMJF8mJhefmtUf2BQrO+znPoVMWvXnPqcTjadOA==
X-Gm-Gg: AZFdTZe1gYCbv2d7UfODf187pUBUBrSkHvGyJoFcE2hvnIUwV3m0Rx+3ftjCFxusqv4
	Qi6ACS24IYKCUuutdiUiZDIjLn2LrNVsyv4JcaODC76vG1LS2+sfoaihnsusiNOOT7Cx7nUWmxg
	1PIhveCyuxtszCxRshfJ18kCCKRDNQgO0O5CTO+sqKkeB6W8649Sdni8LoWN+LQC7xlkz1Nr0eV
	ww7cdpPnmyfweY0hEGt+ivFw32Ln5z/QBd2tvVYoRcaP2Y56irlvpCzJSillJj5eVj8FURfEQjR
	cpZgoPPU3AU4Gu1SNI+SoXXFipm2yFL7PvJeCmF/5co6oqypTCifKWdXnUjBUXpCaODrDQgmJCN
	ncsIvR7tjgvIIqSAfNtWzJOlz5he7sVTSS8lmJeJaglKjVY91z6HoQGor9fBvs2eGMCY7hjWiJx
	1ASSmwpWtWmZRwfOox2xpj6MkI8GsjHLsIQV2kaaiac5nHYdxKN1g3NojVrzJ9BMpbLvnoLU2YP
	rn7IGISg3W2p+52lG6ccuLeP0aLTPLRj9Ce0BD1/y83A+kiY2XmVE0j7E9qsyKyBsb/5ZJeUNQh
	MilFkugtiEXeSC6kgBJH4qzmxsfFL+2TmAHwCo77zDu5T3Ozoa/z3/sI4hLRg49hWGyH4dp08kk
	V/cWZtZtXPszaUS6W1MdCPJAyvmw4DwAC9PAyWPe/tZJaoeYQrcSazbLhl+pd7zqEVFnNlUz01V
	4OrGysubgcCVFgpcEyuKXtuXmFhUyBhp330GV1jiAXc3trPMQex2Jz3Bo4u1NtgERPpJrkRGc45
	lcvBlWhGxkWBh95xDWFaXQHrkFrTMCLKYpY/+YxBGb8M1s6rqjd8Wp2Z0/bRMdxrLbQlWWBGegh
	L1+XtPaCiENOkWdOFLB6aplOTPizZ7MK8iGcPdOthfJ+K6EAnY3/cR5PXkvRTTFwjmeHqK38Rgg
	=
X-Received: by 2002:a05:6402:370d:b0:6bb:2a86:1a37 with SMTP id 4fb4d7f45d1cf-6bb2a861c68mr9404086a12.31.1795872901813;
        Sat, 28 Nov 2026 05:35:01 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p200300f247080f000000000000000a27.dip0.t-ipconnect.de. [2003:f2:4708:f00::a27])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bb1d49d992sm5282111a12.26.2026.11.28.05.35.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 05:35:00 -0800 (PST)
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
Subject: [PATCH net v2 0/3] net: dsa: FDB events and tagging after a port left its bridge
Date: Sat, 28 Nov 2026 14:35:00 +0100
Message-ID: <20261128133503.3887987-1-julius@bairaktaris.de>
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
while the port is in one; it relies on the grace period that patch 1
adds before the bridge is freed. Patches 1 and 2 change the same exit
of dsa_user_switchdev_event_work(), so v2 sends them together.

Trigger, impact, and what helps until the fix:

1: a bridge join that fails in the FDB replay (an allocation failure),
   or a bridge leave or switch unbind with FDB work still queued, all
   done by a CAP_NET_ADMIN user while the switch learns addresses.
   NULL dereference or use-after-free of the bridge in the DSA
   workqueue. CVSS 3.1 4.1 (AV:L/AC:H/PR:H/UI:N/S:U/C:N/I:N/A:H).
   Nothing short of the fix helps.
2: a bridge port that is not a DSA port (veth, Wi-Fi, USB NIC) is
   unregistered while an FDB event for an address on it is queued, on a
   switch with assisted learning on the CPU port (mt7530, felix,
   sja1105, rtl8365mb, mxl862xx, motorcomm), or with a static entry on
   that port. Use-after-free read in br_switchdev_event(). CVSS 3.1 4.1
   (AV:L/AC:H/PR:H/UI:N/S:U/C:N/I:N/A:H). Nothing short of the fix
   helps.
3: on a switch with TX forwarding offload (mv88e6xxx, sja1105,
   vsc73xx), a tc redirect from a bridged user port to a user port in
   no bridge, or a qdisc holding bridge frames on a user port that
   leaves the bridge. Kernel oops with the sja1105, sja1110 and
   vsc73xx-8021q taggers and CONFIG_BRIDGE_VLAN_FILTERING, a FORWARD
   tag for bridge number 0 with dsa and edsa. CVSS 3.1 4.4
   (AV:L/AC:L/PR:H/UI:N/S:U/C:N/I:N/A:H). Until the fix: no tc redirect
   to, and no queueing qdisc on, the user ports of such a switch.

I used Claude (Anthropic) to help write these patches.

Changes in v2:
- Patch 1: the remaining lockless readers of dp->bridge use READ_ONCE()
  (hosted Sashiko review of v1, Low); the tagger that reads NULL it also
  reported (High) is patch 3, the use-after-free of orig_dev (High) is
  patch 2.
- Patch 2: rebased on patch 1; v1 did not apply after it in NIPA.
- Patch 3: new.
- Rebased on net 28a371228d4e, test runs redone on it.

v1 of patch 1: https://lore.kernel.org/all/20261121185821.1471559-1-julius@bairaktaris.de/
v1 of patch 2: https://lore.kernel.org/all/20261122173347.791590-1-julius@bairaktaris.de/

Julius Bairaktaris (3):
  net: dsa: do not run queued FDB events after the port left the bridge
  net: dsa: hold the device a queued FDB event is reported to
  net: dsa: forward a marked frame only while its port is in a bridge

 include/net/dsa.h           | 10 +++++---
 net/dsa/port.c              | 50 ++++++++++++++++++++++++-------------
 net/dsa/port.h              | 26 ++++++++++---------
 net/dsa/tag.h               |  4 +--
 net/dsa/tag_8021q.c         |  2 +-
 net/dsa/tag_dsa.c           | 15 +++++++----
 net/dsa/tag_sja1105.c       | 23 ++++++++++-------
 net/dsa/tag_vsc73xx_8021q.c | 14 ++++++-----
 net/dsa/user.c              | 31 +++++++++++++++++------
 9 files changed, 113 insertions(+), 62 deletions(-)


base-commit: 28a371228d4eb4857cc31eeb1a0d7d01e9c3ea2f
-- 
2.53.0
