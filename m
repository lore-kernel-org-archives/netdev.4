Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796551508;
	b=MqzaLFfC2Ciq+pc0YWKPEgBB9uVJPhmWGnkqG1vROE46xLKEgNcXH/s0CGjnrBoPBBKa
	 Ru2N9YlJ7tm3vY7csWf0sD66E7K5ptBoGAt+EbzwtRBndTk5PfjiPeeM9qcgvGPdbQASo
	 klLvgWC8EgWNHCUiPgtxe2nYa+vpvZJ7uEmfeLeL2L/tcBZktxw3pmxpkDiaQ2N1mYsgZ
	 HZEvjJmWJEj+aZ0lzzExu/5ReNg8C6xaGZCbSdP7PcOnmTunc//MMljtJABDYkhNZp4le
	 xT1dOXo4GD7a+wyODyJFcSuQC4TG38SZowpzl2KF7zDZ0uKwtq7OLh31oD8LzpAOg/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796551508;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FlbDsOC+9JUBhT0SvKjuU/YLDi1oQpttjssrBLEIRNk=;
	b=MrRgIjsCUgMgDoViHy9TnQdk3H3dBCJh4D1NOGNaQJTedQFzod62Dn2ETWx0QF4TaZYu
	 +2iy5x9Csue7nNkjqCENYX9YZ2v050Ek1poiRThvXvFV/e2pc/CPGuyz9oKP4zKYDfuKP
	 JZijHghs+1SGtzjX0b+EA1Qt9JO08PcPO1HuFuR3pLudsuLaPFhcvKREwaDwuIsMzepZ+
	 WX8k2/xT77ggfQQbe0Zri0SxKCUAgPurw5eYpS65odkHySstfwQ1BGcB7zNx/0cyZqs8w
	 vxng7kq2O1PDzb1tNkiR+7zngClchqPGGvUVkB2cqybuzLVlaunTR8zSPSTrzpoJILw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=EJUR53Yc;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB36D606A31F
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 10:05:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB36D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=EJUR53Yc
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c54f99933e8so114940666b.0
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 02:05:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796551506; x=1797156306; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FlbDsOC+9JUBhT0SvKjuU/YLDi1oQpttjssrBLEIRNk=;
        b=EJUR53YcQYN8dppn2fxDqeuFbbrRwC6g3jZA+g40ZRMgeOrWdlLPHPtcpUHQ0pbWB5
         bzOteRxn7OqOP2eMmGVrfv8frML6P2jqaZt3fucGIXRdNrvNWc9ogTfZ71L9Im7ZuUo7
         QhqTXcgnMmRvv+aNJHznKha0hE/88Ta7+9fU/2AlOGCtn+O3MhX5qbMXv28G3fGZjtkG
         nHQfkWGvm11cJE732J6fnkNPVLyNY8kO/kVKll55V+Ga+mRoNB9Z5A/3tMhlnZxXPUOl
         tc5m1XykWYaEeuYqKRLBrAwRPIIDVC7nOhxMY42X1pfNwijNKZluvuiaVvMykNZ5ptFR
         U2Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551506; x=1797156306;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FlbDsOC+9JUBhT0SvKjuU/YLDi1oQpttjssrBLEIRNk=;
        b=li60cDQj3kBWJnIGonAHkh8gJLHwtIKPsXr7I8nHvAjjat+eaC9k8tIYtsvnBjzx0k
         Ft2XaLHsN+ez5kcKw7DSaM2xUPqbzc2LnGcuvuxZMyxxnIugQqLvaFaMhkFk2sR2wHBl
         8dLbYIbowlbtEric5qjphyo5tMajToCPS3Cviz6L0+PuaTqAhqq104thtpDr5bWYtRW3
         bMFlOr0fhZ08Cbxo7vpjj7s16vUGxqBSpqhWSgsCppDs1nZ0CqQbryl8njlLdRmJImtU
         pRZJjdlBpTtXc2y7zj4UWhjWz/VuqTd8kXmj7zne2cW4V8GPU78VjpL0FI9cSGOjuXaT
         gwYg==
X-Forwarded-Encrypted: i=1; AL+hErElYHMpcheex8sW58I5h9gmxZL9NnaWy7Pcymr0+7jc9q80O9qrTydozbaf+avK01IhlS+G5h8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+CH6wa3Pa17zjR6EsvYTkC/QxEkpJ6yGCsmgJXuCRyfdgJYaKW
	qAFPnFsAhiHnfE8yh4N/4XIAE8sCHxycZmZSwpxd5a2Xv4hPaOTAeNWysrSWXlYvSA==
X-Gm-Gg: AZFdTZewrR8JFyEQFM65XXa6EuPehNj4qky2qaeDjzYI0aiUwd2SpvLdmZ+/RkWW8D1
	fPYQPiZM7mElHkkD1n/Gla8CUFOilSChMZNvxOaFLx0cOP07bPEFNlmDDqdd/eAXiLQdZQkl4pZ
	z7Af57dK7dhtYLCRpN2Kffjxfpxnxieq7WSJND038iFBXtmZ6GC3kzsT/8/beSXJqLYbWzgjt8J
	C/y2jzW2osVsfDzywCWioK+I+xjHuNM707iOlivJCRmKV0iP4xNGKgR6NsVuY/glCeWnYqxy9Gd
	ztCCzpnfqxcfkdssqHZ7Jw6QvfEo7GrPSFlSM/seW9p8dZRp184OCzkNWxpBjWkJe5PH2O5OZN6
	VfeP3SG8m2NWaXAnsWpOuybQUdUYXxoiGxq800Gz4IJPZkHOPYZzeVPFpf4+nh+9be9STL/ChMr
	TLZzvOQf/M4Hy/PLF3I0xQaVo7tcndhzajCfu4jNbI9+L03vJzGSj9yfWCEoCo2OxSmj2EAhNTk
	/v536iooIrbg1G6sInuMVsw9RG2IpErldFtaVurUQHv9ugHXCoTQ+pKhjZggL/5kpGgjbKRwPC3
	gHQXysYq0KYBbCq0Sbg+iAJE9l26DW0s3ZvsxTBZrg6FFKK5YDN+lciW41fCVfGiCEdS2LMXOqE
	7+XExdB3umuX2NHt8Dj5QtEGTS0IOnH8dVBUQTSHfECVw7qWIw1A001NoMWkgOTNMJlat2uuDF+
	745ZBxhVDEBfC6ak+6ci4bzISsDqwEFrOMehM8vCPWSniFFyzMCq3teU5ieaAXmc5mFHRnv3cg/
	IPTIkxfDc9OSMghDosdCkmJMPhSeDMX5cQpABgsXq+zzjfFUUCfja01/P6eTuTGqAU1MyVbr9JE
	b7JATxrYnxBNDzBGeKKK03Lr606gquKytuJogBgvLiSj
X-Received: by 2002:a17:907:7b89:b0:c52:1f8a:6597 with SMTP id a640c23a62f3a-c52619f69demr486327366b.4.1796551506207;
        Sun, 06 Dec 2026 02:05:06 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54affa7c.dip0.t-ipconnect.de. [84.175.250.124])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2baac1sm329371166b.1.2026.12.06.02.05.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:05:05 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	=?UTF-8?q?Alvin=20=C5=A0ipraga?= <alvin.sipraga@analog.com>,
	Stanislav Fomichev <sdf.kernel@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Florian Fainelli <f.fainelli@gmail.com>,
	Pawel Dembicki <paweldembicki@gmail.com>,
	Tobias Waldekranz <tobias@waldekranz.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Russell King <linux@armlinux.org.uk>,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 0/7] net: dsa: bridge numbers across switches
Date: Sun,  6 Dec 2026 11:04:57 +0100
Message-ID: <20261206100504.1409651-1-julius@bairaktaris.de>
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

This is the bridge-number half of v1, split off at Willem de Bruijn's
request. Patches 1-3 of v1 (offload_fwd_mark at xmit) are superseded by
"net: dsa: FDB events and tagging after a port left its bridge" v4:
https://lore.kernel.org/all/20261206092438.95580-1-julius@bairaktaris.de/
v1: https://lore.kernel.org/all/20261128165206.3248835-1-julius@bairaktaris.de/

DSA hands out bridge numbers across all trees; a bridge with ports in
several trees has one number, and each switch has a limit
(max_num_bridges).

1. dsa_bridge_num_find() returns 0 from a tree that offloads the bridge
   without a number, and a later tree then takes a second number for
   the same bridge.
2. A switch that joins a bridge another switch numbered gets the number
   without a check against its own limit.
3. On 32-bit, mxl862xx can take number 32, past the end of the bitmap.
4. A bridge loses its number when its last port in one tree leaves
   while another tree still uses it.
5. Every join overwrites the tx_fwd_offload of the shared struct
   dsa_bridge, and mv88e6xxx then skips the PVT remap on leave.
6. A failed join is undone with dp->bridge still set and the bridge as
   it was before the join, so mv88e6xxx keeps the port in the bridge's
   port VLAN maps, and the port keeps the bridge's learning, STP state
   and VLAN filtering.
7. Trees, ports and switch notifiers are added and removed under
   dsa2_mutex only, while bridge code walks them under rtnl_lock().

2-4 were found by an LLM review (Claude), 1, 5, 6 and 7 by the reviews
of v1 and of this version. Tested in QEMU (x86_64, KASAN, lockdep) with
dsa_loop changed for the test (switches in up to three trees,
per-switch bridge limits and ageing limit, a sleep in its cross-chip
bridge callbacks and teardown; not part of this series), on veth
conduits, one run each:
- three trees, the middle one without numbers, a bridge with a port in
  each, the port of the first tree taken out, a new bridge created
  there: on net the new bridge gets the number the third tree still
  uses; with the series the next free one (1 and 4);
- the bridge numbered by the third tree, then joined by the second and
  the first: on net the first tree gets a second number (2 against 1);
  with the series the third tree's (1);
- two trees with limits 31 and 1: on net the second is handed bridge
  number 2; with the series its port is bridged in software with "Range
  of offloadable bridges exceeded" (2);
- a join to a VLAN-aware bridge that fails in
  dsa_port_switchdev_sync_attrs() (bridge ageing time below the
  switch's minimum): on net the driver's leave callback runs with
  dp->bridge still set, and the port is left learning, in STP state
  disabled and VLAN filtering; with the series the callback runs with
  dp->bridge NULL, as on a normal leave, and the port is back to no
  learning, forwarding and no VLAN filtering (6);
- unbind/bind of one switch against bridge join/leave on the other
  tree, 20 ms sleeps in the cross-chip callbacks and teardown: on net a
  general protection fault in notifier_call_chain() from dsa_broadcast(),
  calling through the freed switch's memory, within the first seconds; with the series 704 unbind/bind and 944 join/leave cycles in
  150 s, no splat (7).
3 and 5 are from reading: dsa_loop has too few ports for 32 bridges and
no PVT.

I used Claude (Anthropic) to help write these patches.

Changes in v2:
- split from v1 (patches 4-6 there) (Willem de Bruijn); 1, 5, 6 and 7
  are new;
- 1: unnumbered trees are skipped by dsa_bridge_num_find() (Sashiko,
  Willem de Bruijn);
- 2: own extack for a bridge offloaded without a number, join order in
  the message (Sashiko);
- 4: Fixes d3eed0e57d5d (Sashiko, Willem de Bruijn), relies on 1;
- 5 and 7: from the Sashiko review of v1; 7 also covers the switch
  notifiers;
- 6: from the review of this version.

Julius Bairaktaris (7):
  net: dsa: look up a bridge number only in trees that numbered it
  net: dsa: do not hand a switch a bridge number above its limit
  net: dsa: do not take a bridge number past the end of the bitmap
  net: dsa: keep a bridge number while another tree uses it
  net: dsa: only set the shared TX forwarding offload flag on bridge
    join
  net: dsa: undo a failed bridge join in the order of a leave
  net: dsa: change the tree, port and notifier lists under rtnl_lock()

 net/dsa/dsa.c    | 32 +++++++++++++++++++++++++++-----
 net/dsa/port.c   | 33 ++++++++++++++++++++++++++++++---
 net/dsa/switch.c | 11 ++++++++++-
 3 files changed, 67 insertions(+), 9 deletions(-)


base-commit: 6902a2bb708c4075d3de6ec18ab6a5864c4c1aa2
-- 
2.53.0

