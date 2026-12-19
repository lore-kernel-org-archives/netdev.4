Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679844;
	b=0Fv37wfJSbppvyZuQZp8IMLXKhIE85pZt5BghHi2CzSaRWfcciGbRl2Nl0CnEpEzdJV+
	 rkPocK8zbFjC0AiyikIwYjObW7mEexSwnVMU7VfqHxaXiPfJr2OujWLzyPbdcFaL5NpYk
	 vwr8YbGIBJUEBjlntFcOdHRSH11ISSGqFtAi33v8m+KkH3oWJD5CKc8O9GhblLwsKekod
	 sJqQ3hhh4VhecdjInDq79ZEj14/GF/WKtex9g8SAIMSnISQ9ZU9gek4mTZ/opneyP5nNA
	 JeYMbACIrCmlA3eOfdjdCwYZLOAVF/0pRM5muIRRLD6teIZlhv6zR62i1DTqXFx+SQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679844;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cpzaCo9SI89BRv5NRm0AEZQ8RhByPqE/IdHfI41BKqU=;
	b=CK/NZmFTInVZDYZsUGAjj4Qx74HFXPrX74ASLHBVx4mNwPGwnBmQ2Ncb3V3cl/Xyuib4
	 QFiFjz0/OZMrAWQZzsGmkQIOVlzBhlkG7kY4r5+LS+AK/mF65IazqrLWP5BN+BLX/zmJq
	 d0DjSfeZGR/z9iSYuURJFuyCoGG8ravRz/Dez25E+aO3NUoqQnrk+kEC3b0yDqz85t8ZQ
	 41S/shGBdw8FhIST6XGYBN7rWf8FPJMY8JOnEk0YDw+J174B7MHGB0mELetBmkobP121D
	 +Xn8lsyOUxoqK1FiiDjUxqxGdCJ/+mUIS7GjHe4OFoEM+WOpPaqv5Eo9+8SB/v8Mkiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=WeIBdjm4;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23CD5606A32F
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 11:30:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23CD5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=WeIBdjm4
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c56ac34384bso396097966b.0
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 03:30:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797679842; x=1798284642; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cpzaCo9SI89BRv5NRm0AEZQ8RhByPqE/IdHfI41BKqU=;
        b=WeIBdjm407+pr9TYUBjb+iNsuIpNiabfw7rzV8uLgGux40xp3LEcA8LxEXV1FBRPWY
         rxK3Y/SWg9PKrT5Iosil8YSKEKqU4MjKMFgw1eqIdwINi9muCbNGaxKjJWBd8t5k2fM9
         lW+i3rsO0GnF+7WfMD3OUChU/n4jNfsAk0fraSM+Ix7JyflJchQUpDmUttnzX04OI5N+
         6IVknMBRBt31x+QjObeiUx7hRy04CDIHBqVOq6ysyplnCYcAwzNaglCuvtht8FoJyhnz
         uc/djx3Rqr8SqojjmyKEOW86MjhkvpZv6GrZM4kQZoRsmcQgFxn6H54BkXMVh0dWAwbp
         ZxEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797679842; x=1798284642;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cpzaCo9SI89BRv5NRm0AEZQ8RhByPqE/IdHfI41BKqU=;
        b=FxLXhbcLo8r52Q2fRwzeDcWXar5Q8Kv7n+68oSIQ2XWvkYKGyUPBIU2XRzIcm8zTMv
         B89gWyQrevx2dPNEj+vzTOvL/DKloZx1fPJxTjivfHXZ4kibNHzLWQGuWmLu4J69MOvm
         tJntejQDEVHknYRvmzhi6u5U5c1AfkUe375WIIkSWJtkEZg56u1daoDD2DDCi/eFkup+
         mLwHF8R2IqmffRLufm1+KdlOoUZB5USqNiLG7GLoeQh4ng3LQpLXbSB57QQnNpu3Jffa
         G78zE7XEB3sccPyzqKAgBbMUUE4h1vXM0AcAVH1sHisssvhhsG9KDWY57gTPNRvtD4K3
         iYyg==
X-Forwarded-Encrypted: i=1; AL+hErFcbqUJ/Mcj5KaZTo1cBiFVDmPoEbXlTFZ7/VjYowj2nV/McZHjHYfQu1/CGU9p4NU1AHKuuK8=@vger.kernel.org
X-Gm-Message-State: AB4q+uG7peUd6DfMCvsvg+R8zUVU3oDfc3YHfdT/HpjNZLEuIUjtlfBr
	Ehn6IO+QZxBiUw7Tdq7OyzNe1DXFWUBlPkCj0HAy06lnPI9Ldz/yyr77Zc26hbfHoQ==
X-Gm-Gg: AZFdTZd7db+f2PRszH3Z2sjm7Q/7GiNwumns2ZQaKyLJ4oNX7BIdVW6QiM0VxXDr93c
	Idr83z4Jtu4KSTCMyzbnhkfWR9Vd1Z52BUY2RzqWXb8rV1L7incYnhiL9pp0HAgTeil7j+bgu8T
	f2feUXsefpCG5fCUEBosaIzri2gN03m59VZonWhWs6zZk4+YDpDd2WCz4SEtF3pCNhBbKP+V+BG
	4jiIeB41onSRndk8CIEd8Rc+zZbNnuPUHbwRhgLkMOzxvQDI/P2FwN4VCxC3A6m+Z7WowpmyFVc
	PFWbL0TrSZpGWWFzV5V10Yu3/I1LfFUDhXoN1GX9OkmCO23lQUsU8d47jQsjSp2Le+wReWrU3GL
	e86YinF+1JQknWzSSaw1EsSoD1gdSqRCEs7ZPwjZPBJyUclhueFGk7j6tP1zMER3xL1asDzg9kb
	W6T41UIlDp/mWpR/+LPuDXVWDWm+J2eQTlSB4Ko8lDFjAxVI05pnyvis7ENWjsu6uw6veBManB7
	vzCYHcbZNc3H1lARDWg5uLPGou/xXvYDSQZpXR3M3qhUu3A9RIu9e/Ypb/D2yEQagPlU2TLY9Hc
	QnyPPo1BNG9fgH2Kio1xF2G136LrRMAxvZHZWaF3u07Unv3MfiVdwKH8a0bIaGXcHyfh1BV9UcW
	HTPE6kJ0e38W1G9U//8Du/UQVMBpS5AMULT8q/awvbeunAyt30LdBc4gaRhKBl0VieCb5f550BA
	bxqMEWkydNvJzjRoCww8aJxjE2ab+PmiGUzyNIu0zZgQTiFMX6QPlSNrRFquhivT4hjeEgRvQXx
	tWY+DsmYD2x9hR9/E/XC+qGg/LBON/AyqQznOSN68E81nrXDVh0EsLMYDscrxQQ2ZMZ7n30Puc2
	XovJqgqe+wEFGb9MmQxn5ywkzOJC6Kb46A==
X-Received: by 2002:a17:907:60ce:b0:c33:923b:ad51 with SMTP id a640c23a62f3a-c599c775383mr60499266b.45.1797679842483;
        Sat, 19 Dec 2026 03:30:42 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6374fdsm34057666b.62.2026.12.19.03.30.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:30:40 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netfilter-devel@vger.kernel.org
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	Felix Fietkau <nbd@nbd.name>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Shuah Khan <shuah@kernel.org>,
	coreteam@netfilter.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH nf v3 0/4] netfilter: flowtable: untagged pvid of a bridge port
Date: Sat, 19 Dec 2026 12:30:37 +0100
Message-ID: <20261219113041.2591059-1-julius@bairaktaris.de>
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

Patch 3 checks a port that keeps the bridge VLAN: with the address on
the bridge itself, a port that sends the bridge PVID untagged takes an
untagged frame into its own PVID, which reaches the bridge untagged only
if the bridge has that VLAN untagged too. Otherwise the frame would be
routed with the flow of a VLAN it is not in. Patch 4 adds these cases to
nft_flowtable.sh.

The switchdev path was reproduced in QEMU with dsa_loop and a switch
model on a veth, in three modes; with this series the flows are
offloaded in all three. nft_flowtable.sh: with v2, the four new "bridge
port vlan device" checks of patch 2 fail; with this series all 78 checks
pass, three runs. All runs with KASAN and lockdep.
No struct grows: the two removed fields were bits of existing bitfields.

I used Claude (Anthropic) to help write these patches.

Changes in v3 (from Sashiko's review of v2 and a local review with its
prompts):
- Rebased onto nf.
- 1/4: keep the tag in the lookup when a VLAN device on the port itself
  receives the frame, and when the frame carries a second tag of the
  bridge protocol; read the port PVID first; depend on BRIDGE ||
  !BRIDGE_VLAN_FILTERING, so the flowtable stays built in with a modular
  bridge without VLAN filtering; remove ingress_vlans and
  in_vlan_ingress, which nothing sets after this patch.
- 2/4: new case with the address on a VLAN device of the port; flush
  only global addresses; skip without the bridge tool; a "slow" mode of
  check_counters() and a transfer helper that resets the counters first.
- 3/4: tell a VLAN device on the bridge from the bridge PVID by the last
  VLAN of the flow, not by reading the port again; the message says when
  the bridge knows the host if the bridge has the port PVID untagged.
- 4/4: the cases are unrolled, and the last one adds a static fdb entry
  in the bridge PVID instead of relying on the entry learnt before it.
- v2: https://lore.kernel.org/netfilter-devel/20261206230517.631458-1-julius@bairaktaris.de/

Changes in v2:
- Patches 3 and 4 (new): the PVID check for DEV_PATH_BR_VLAN_KEEP.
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

 include/net/netfilter/nf_flow_table.h         |   6 +-
 net/netfilter/Kconfig                         |   1 +
 net/netfilter/nf_flow_table_core.c            |   2 -
 net/netfilter/nf_flow_table_ip.c              |  50 ++++-
 net/netfilter/nf_flow_table_offload.c         |  10 +-
 net/netfilter/nf_flow_table_path.c            |  61 +++++-
 .../selftests/net/netfilter/nft_flowtable.sh  | 199 ++++++++++++++++++
 7 files changed, 303 insertions(+), 26 deletions(-)


base-commit: 6902a2bb708c4075d3de6ec18ab6a5864c4c1aa2
-- 
2.53.0

