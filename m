Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798479496;
	b=0HCQwhQ3bbc1Ds3atd7vj+9hylcq24jKYTXV/I8yEZZ2SsB77gt2AXilpoNARokN3bdo
	 YA7TFvTU0LqpY9sZ1P9f4rXuN6Ticiu7PXKFzcREeCcbSIO+lrc//WxoWLqZviaTeNmmY
	 njmGWmukKMhATSU+fsdrwXoEruYsr/c6fCskFpRw0jIC+pUueXoS/Qbb7AzAAYqxRWa68
	 DitmrEb/68arijR8iOs0AafunSGvisY8oqidbRkJnGmcjH79E1+qilBC1Nhs1kIQ5c7fV
	 rncZ05RjGSK9DB6QZmusTIESSzm5Mjj06UYXdVd3eVfxTN1/u4+3hCW3HW1BUwaM7hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479496;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Xn+sJwQf10YEOy/pyxMUwhiZCtvNMryFSdWM512G37I=;
	b=y4ArU4qf8nx8QrK32nZXGqzwWj4S9uy6E2FOBoLUsigKqfht2C3JGKegUYu4Y34t1DX9
	 DV9e74D+7lt/1rPLM+gtLILKpNZ47i2Z41j0LbSASO0jSlROYqG/1XEGNQdh8AlbDOPTz
	 U7FHSTfRaK1DOLJr+z33emTsKSxy1BY45HJ9uKISojqYva1bXhmY17sI4KRJuI1jnW2q1
	 5Uv6yIjzxCNEfGnGXpoCn71iL9P0bKmopZuXc94FOvjHDYhjQnR8YW3eOrT9sTtL0Miab
	 Rdksu4xzOO2gaE3Grq9o0JiQo8LFeFyFIf+IXwJgs9vWgJwxi3G3/oQzCvpGQEVRnpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=RFK1acMz;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7332606A335
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 17:38:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7332606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=RFK1acMz
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6d27e65e629so8764975a12.0
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 09:38:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798479494; x=1799084294; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Xn+sJwQf10YEOy/pyxMUwhiZCtvNMryFSdWM512G37I=;
        b=RFK1acMzuYZAsWAdADi4b9RCS3RvKG0Yk4vGJFTM3XGt4mkvJEBf4Xo0jn5vL9EhzK
         xt9ziSif9HDTuA9G0wZXQxK3q1Y5P5hCWfTMTXU03L7fSpEZilqLhjIsBJriup0eCxgN
         tEhH617I4n/3KLddrRx9J8cqPnIn1pIOtC0gMphShlr8VA37wg6KpsQDfKHh3eZ8FqLW
         xvdvJazlRg0DUqYRlI9MHd2fmjBTFGTeicloTdmduNP3KjJPyNdXcQ5vKyoE6hqddiVr
         rc3ZwbULBjKfK1ALGtEkQDbDLWyIjdbAQyozyFyOnQ7KACN09Tsq3tShx1xH6Zva9QLN
         FKVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798479494; x=1799084294;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xn+sJwQf10YEOy/pyxMUwhiZCtvNMryFSdWM512G37I=;
        b=aIW5EwmkXV6P11MwXmAiDLYh7flIHbJKWGMvyNoP2AIj33trI+QQskvWrHO0IYXlRk
         59bUYQCNYb2FM5B5A4kTV8pO/LFVgsdOIwCw51tOnT+IQvbQ0QO1dfy4asiKYBso2bKP
         V4ZBeFVO49mtF/ICyEPG+hTmyarLhvoaVaHjVht6qLX6IYMkSa8xowf4oOnx1CpBSj6L
         fHvIK6Jnr4l4eGUa8JM2YV52irqwi0lAPEie0ffz4nEF5lXfFZhrtkqXoDoa0o+1hXti
         gYlj2bIheKqst3IRnlGUIdAy/AQfIPnwzlHe8femYIrxx8HA2c+cIoee2HYJO+lDwWVw
         /3HA==
X-Forwarded-Encrypted: i=1; AL+hErEoYNDYaf4kxLI/cGbgH9+tQspa/YERmmudCOjaE3gHO4m6cihRDO115iKnIM0wyKZNkzekftA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEnXAWcuhkXG3x+hbF6oC292AmNlqwsePys2dgYj0mXCW0HxboH
	WIO3jBu/W/I9ahzZkkIDpohL2ZZcxF4oHXfe/VuzyUjD+ceJMzgQrePEhac45ti0kg==
X-Gm-Gg: AZFdTZdSxjYKfE/vIt3OrtEbkrQfrz/4BI5yhfvSJL/AhYhaDB92odkEzhLpIGFPsE4
	kI3SLWA5fFzV3lr+ItoxFr1yTwVnuVgHYuf3rvxvEUWYCLM2Zk+SKolUrEjg8vc5Ta3GraTvsFY
	szxEM74lb6VfkzPNRUi92VhaeokRubxatY9Soq+vW9+S9x0MAnXytEx2AoM3QYLFbApOyYrcRRj
	WijR1ZG1MP9D531CGn+HDJ+KQpnKw7NOFXxgqM0rBkYEljp+6+U7vCi4wNy/CII/VgYcKRFxeLY
	wYWxBY/4hR+H5OuH3DHSa9TP2uEu79T5JCMocgqD8OhFTTkIAw3wGWK35bOL/JF2OB/8hqf8u6f
	3cWf7Jp+fL0uef55anpe5x7hjkPgObIPv5umddwUJtImznWWtmZcQlsrMX/d2GMsy9Hrxe45I7u
	a9pEHwMkAIl7iqHyMw5lQxIl53y+tJ7TQ6Z6XhF9jDfH2FpHhii2phscbCFuXqvKQEm/wQkgUot
	WMZ+jrbn/d0kWQ5QCZ5sAbXDZlajXV0X+rLkx/dsAOFvJPgjselbwpr7poH1bq5u/z41BsfHs6Z
	oZt6iJFBvwECll/6pPdBknpRjF+ANFW9gXDU9QwZoKCYmRKyXDmyMI9eTlspeynWuUA2RdMtKOI
	o9dMr7YM5DMyDMk2iVWCH5tTwZtsr2oXnTWdEeSBDR1bMa6mzMK8EixyiWDvBwkjTxPdBGZXKa9
	lPDr6S2rENG9bCxWtvrKd/J0t0UUuL8QsZgk+phGzQbta34BuTEJtAqlef8SKPAjRrY6ObQcP8B
	mfa5Qd7G1gHR9yW1GSAMMtoRT4Suz+3RNUBv8bcNVu2DWEccjQRChhcLwfC63+FKEpcbMBZ+m5H
	YoTwAQXWhaK7iYOB17ZUTGplCW3RSJ/DkzPOmy+QzWjOx8jyLiVDaOxPm5p7tQ==
X-Received: by 2002:a05:6402:c550:b0:6d6:38e:ba62 with SMTP id 4fb4d7f45d1cf-6d6038ebf39mr4603379a12.43.1798479493603;
        Mon, 28 Dec 2026 09:38:13 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd951383c.dip0.t-ipconnect.de. [217.81.56.60])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d124ad6e32sm6492147a12.7.2026.12.28.09.38.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:38:13 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netfilter-devel@vger.kernel.org
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>,
	bridge@lists.linux.dev,
	Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Shuah Khan <shuah@kernel.org>,
	netdev@vger.kernel.org
Subject: [PATCH nf v4 0/2] netfilter: flowtable: untagged pvid of a bridge port
Date: Mon, 28 Dec 2026 18:38:09 +0100
Message-ID: <20261228173811.3078484-1-julius@bairaktaris.de>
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

On a router with its LAN address on a VLAN device of a VLAN-filtering
bridge over switch ports, TCP connections stall once the software
flowtable takes them, because the replies leave the port with a VLAN tag.
OpenWrt issue 27001 shows it on a D-Link DGS-1210-10P.

Patch 1 leaves the untagged PVID of a bridge port out of the flow and
ignores its tag in the lookup. It adds a bridge helper for that. Other
VLANs that a port sends untagged and some stacked VLANs, on software ports
as well, are no longer offloaded: frames of another VLAN matched their
flows. Patch 2 adds the cases to nft_flowtable.sh, with a software bridge.

Tested in QEMU with KASAN and lockdep:
- dsa_loop, changed to use the mtk tag, with a model of the switch that
  delivers frames of the PVID untagged, or tagged with DSA removing the
  tag, or tagged with DSA keeping it. Without patch 1 the replies leave
  the port tagged in all three. With it both directions are offloaded and
  the replies leave untagged.
- nft_flowtable.sh: without patch 1, the checks for five of the six new
  cases fail, IPv4 and IPv6. With it, all checks pass, three runs with the
  bridge built in and three with bridge and flowtable as modules.

The check in the lookup takes about 36 ns for a frame with the tag of the
PVID and 30 ns with another tag, in a KVM guest without KASAN; untagged
frames skip it. struct flow_offload stays at 296 bytes; the two removed
fields were bits.

I used Claude (Anthropic) to help write these patches.

Changes in v4 (the first five from Sashiko's review of v3):
- 1/2: keep the tag of the PVID in the lookup if another VLAN tag follows.
  With an 802.1ad bridge, such a frame matched the flow of a VLAN device
  on the port.
- 1/2: one bridge helper instead of several calls and a hash lookup per
  packet.
- 1/2: do not offload a VLAN on top of the untagged PVID if a frame with
  only the inner tag is in another VLAN.
- 1/2: read the PVID and its untagged flag consistently while they change.
- 1/2: a bridge port that is a VLAN device itself: compare the port with
  the lower device of the VLAN device, not with its real device.
- 1/2: with the address on the bridge itself, offload only if the PVID of
  the bridge is also the untagged PVID of the port. This replaces 3/4.
- 2/2: new cases for a VLAN on top of the untagged PVID and for the address
  on the bridge, which replace 4/4; ns1 uses VLAN devices and static
  neighbours.
- Rebased onto nf, commit messages rewritten.
- v3: https://lore.kernel.org/netfilter-devel/20261219113041.2591059-1-julius@bairaktaris.de/

Changes in v3:
- 1/4: keep the tag in the lookup when a VLAN device on the port receives
  the frame; depend on BRIDGE || !BRIDGE_VLAN_FILTERING; remove
  ingress_vlans and in_vlan_ingress.
- 2/4: new case with the address on a VLAN device of the port.
- v2: https://lore.kernel.org/netfilter-devel/20261206230517.631458-1-julius@bairaktaris.de/

Changes in v2:
- Patches 3 and 4 (new): the PVID check for DEV_PATH_BR_VLAN_KEEP.
- v1: https://lore.kernel.org/netfilter-devel/20261205211954.22155-1-julius@bairaktaris.de/

Julius Bairaktaris (2):
  netfilter: flowtable: leave the untagged pvid of a bridge port out of
    the flow
  selftests: netfilter: nft_flowtable.sh: cover the untagged pvid of a
    bridge port

 include/linux/if_bridge.h                     |   8 ++
 include/net/netfilter/nf_flow_table.h         |  17 ++-
 net/bridge/br_vlan.c                          |  49 ++++++-
 net/netfilter/Kconfig                         |   1 +
 net/netfilter/nf_flow_table_core.c            |   2 -
 net/netfilter/nf_flow_table_ip.c              |  28 +++-
 net/netfilter/nf_flow_table_offload.c         |  10 +-
 net/netfilter/nf_flow_table_path.c            |  46 ++++--
 .../selftests/net/netfilter/nft_flowtable.sh  | 136 ++++++++++++++++++
 9 files changed, 266 insertions(+), 31 deletions(-)


base-commit: 4fce10a18a46651e1994b112e8fb44038d1c02b3
-- 
2.53.0

