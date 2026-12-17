Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535516;
	b=LyujwVODJFRbtMQqzcexDjron81CP4RS5lHGa/iM3U8a6kr35HJtTN6F0ezykgQT+WXl
	 uiJuvlzOW6GTuopYbibQvbjC73DhJfXbKjeHs4YWl4+0En1n2xVpqLk6Q5M2b0dZTD65j
	 AT96fzEQgFrSR9GM9zgBa3qdpKsy9vbCe1xFzfuOYgohPcnwAhJvpQK9JEapeY96FpxgV
	 y81eVrbv0oxKKQxwt92o70VdNX9A7fBEPlQUKnjJJE/gjTjxVm0v7ldMnZPzMxjMAmfWn
	 EI96bVv65vJ8rH+r73tB5DSzd9Q2TCaTi56l5IS9OYuWPmQehe5MpR4inE6eMO2sb1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535516;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=xUEJgB0wXlXu3ngpEo9uq8Irrf1Do+dzzyml1vjCcqQ=;
	b=GmZMoJlnkbkax3fhaI0aDw20b/ZOD0WljBWSRK3rSfIHKd+aISRn18POw1PafiQdsatP
	 s4qq916ETYAE9YhvrIZT/2R+kCkGLayHqf916USubVR4g7CjZ0hJ9LpNnEpNMwviV7PrZ
	 Dj7SWljPz/W9+oZEUQnWr/X4MihG1GsPIzVCK7ca859JZ87XKx1VxvmY89ZFJfH/dqiIU
	 B7Geb98qiPYnxnQnrJuxo5f7Txg0rrjq4axUuKi1e30C3Jz/V9cxn0Xh213pFHEqAT9tS
	 wWgOGGo1tBql6NuTxj6V8foyouawDW2/y5mgjrWn91hsrJyvQhhYXAkcd6AKTlKZTAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Ee5OeC2t;
	arc=none smtp.remote-ip=209.85.222.99
Received: from mail-ua1-f99.google.com (mail-ua1-f99.google.com [209.85.222.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 419D6606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 19:25:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 419D6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Ee5OeC2t
Received: by mail-ua1-f99.google.com with SMTP id a1e0cc1a2514c-9a18039df77so497400241.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 11:25:16 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797535515; x=1798140315;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xUEJgB0wXlXu3ngpEo9uq8Irrf1Do+dzzyml1vjCcqQ=;
        b=wpVmrmNZjpxwNgA/nXgxr2r83ONtF9B23l25SE7Lfu6EEmh9WW3MYj8rXDXuz3/yKu
         V8c7AMXJgYYT1wiZjUaAtEZ3BJdpxVtrQYY1zxQaWL6cUIaaTTdFk08ljGuTGzTlHJID
         KZeGDx8AU2Wtka+4cbBbZwLuZKtgVz14L+3jyHi/VNyIsks6Nja6UMSpnNl44Gwazqep
         lSuGYteFoYFPxrRad/MbKia5an71n3q8I1zvDkELsqT5dIniN4SZv1+8tLLc3wG1xaiP
         sZabVtpwlADgOhVuxzbz3FYRbsJJfPI0yZBq/X8TrFVStfCJZBavi7J7EDqKFodKySd7
         OPkA==
X-Gm-Message-State: AB4q+uEKKP+lVDikWxMTRXwpMuDWSy07F4XjSLHYpdkG0SLrli32JVT9
	1LcsSFQIjvtxIuclyyjggoVvu+f6b6YjgkmW97nIlS+wGZKqfCkewzzMG1OYYjDl4k2Vu5lbx5g
	1Zm/i240WHT2l5DZUjOAtTJbQWum8AjoHu7uVerxOKzFLEiIJl8Ril8NFjrlsmhetuZw5vebGR6
	OMuCm95jHl/R25jqxsOeSiUbBaT7v5l78ZLgwsD2G5VeZZMiyOGVuT85jvBjxqVVNGw3+GT0JeP
	3oLVlx9lEDiR7s6
X-Gm-Gg: AZFdTZcH1pD2ZnzmQAHdoq46DiK6QqB1L84Lx7Ym3caxgBNjcQiWDSqaJ7G58RNirUP
	LwId6AJ2IQMM261ZB3TLUPOsHjp/AmOvXTMW5zrxfUdrtv43UuTyoLIaT+L1+HkEtfRIR7OadzN
	oKOlHpoyxUnMyrrvyG/d4vxrCXYhWdznhMLniR73iMEfdfh5+AFR5YCvpRAGShyJQKyqA4Pryjc
	ao4miL2gZ2Kcez9W+yd1LhXUD7qatk5N+otjKzsyNURI0T5xPYuL9vDww9uZ1JhYj7Yoe+ODyaT
	vkgejNmhKz6QSnJVFlbe+t9Zaud5jfDnNkyrWLuEQsUIRw9/EMlgXVnv5cSPj8RKJYMu6GaH3MZ
	/q5ELpoUg7GqNiESfJwLbSIIWwJ/qKiheUTDizKBZRxXsmz/Gj4nTjwjCSeLGVQFYXLXgab2+21
	PW5CjqTdKZp8Wk9fLHAuUHj24PQlG11f4CjK/dkNiVgnoa/NtE
X-Received: by 2002:a05:6102:5090:b0:7db:1828:d61d with SMTP id ada2fe7eead31-7dd6c337ffamr1689698137.8.1797535515155;
        Thu, 17 Dec 2026 11:25:15 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id ada2fe7eead31-7dd791a26absm9171137.17.2026.12.17.11.25.14
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 17 Dec 2026 11:25:15 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55eac9b7e31so17348621cf.3
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 11:25:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797535514; x=1798140314; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xUEJgB0wXlXu3ngpEo9uq8Irrf1Do+dzzyml1vjCcqQ=;
        b=Ee5OeC2tTXrm9fGMcukit49tYVMnjRaWGKpxxbcoaRFJntqDx7eRjKmbVPtceZXsOm
         coi3LWvKBgqP0zxhh2GY8qv4jmojDd/7FUKl1qKGcgP/8FdhzGEqKICuLVZWnayRvmP7
         FX2OMpNZKPkfiUz+kjvntsgtG12k3DaKl84MI=
X-Received: by 2002:a05:622a:1788:b0:55e:b02a:12b5 with SMTP id d75a77b69052e-56050ab9676mr50891941cf.46.1797535513715;
        Thu, 17 Dec 2026 11:25:13 -0800 (PST)
X-Received: by 2002:a05:622a:1788:b0:55e:b02a:12b5 with SMTP id d75a77b69052e-56050ab9676mr50890481cf.46.1797535512545;
        Thu, 17 Dec 2026 11:25:12 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924355bea5bsm50486466d6.4.2026.12.17.11.25.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:25:11 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
	andrew+netdev@lunn.ch,
	andrew@lunn.ch,
	bcm-kernel-feedback-list@broadcom.com,
	bridge@lists.linux.dev,
	conor+dt@kernel.org,
	corbet@lwn.net,
	coreteam@netfilter.org,
	davem@davemloft.net,
	devicetree@vger.kernel.org,
	edumazet@kernel.org,
	f.fainelli@gmail.com,
	fw@strlen.de,
	horms@kernel.org,
	idosch@nvidia.com,
	jonas.gorski@gmail.com,
	krzk+dt@kernel.org,
	kuba@kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	netfilter-devel@vger.kernel.org,
	olteanv@gmail.com,
	pabeni@redhat.com,
	pablo@netfilter.org,
	phil@nwl.cc,
	rafal@milecki.pl,
	razor@blackwall.org,
	rdunlap@infradead.org,
	robh@kernel.org,
	skhan@linuxfoundation.org,
	willemb@google.com
Subject: [PATCH net-next v4 0/8] Add Northstar FA TCP/UDP NAT offload with per-flow bridge validation
Date: Thu, 17 Dec 2026 11:24:49 -0800
Message-ID: <20261217192457.2164510-1-florian.fainelli@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

Add nftables flowtable offload for the original flow accelerator in
BCM4708/BCM5301X. The eight patches provide bindings, B53/DSA metadata
and exception paths, cached-owner validation, per-flow bridge cache
revalidation, an RCU-safe STP accessor, the bgmac backend, KUnit tests
and a qualification guide.

Support a standalone WAN opposite an untagged LAN bridge with wired
ports and software members such as a PCIe WLAN device. Wired IPv4 TCP
and UDP SNAT/DNAT can use FA; software members keep software forwarding.
Two standalone DSA router ports remain supported. Require distinct
LAN/WAN router MACs, MTU 1500 and one hardware flowtable in the initial
network namespace. Include only physical wired DSA ports in that table.

GMAC2 and switch CPU port 8 (IMP0) carry the inline data path. GMAC0
and switch CPU port 5 (IMP1) carry TCP control, TTL, MTU and ingress
exceptions outside FA. Both protocols require the auxiliary connection.
Shared source-MAC guards force continued tuples arriving on another
physical port through Linux learning. Resource exhaustion preserves
software forwarding. Existing device trees must explicitly opt in.

Changes in v4:
  - Rebase onto net-next/main at 06497eda6e95 ("net: dsa: netc: Hide
    multicast entries from FDB dump").
  - Add Reviewed-by: Rob Herring (Arm) <robh@kernel.org> to the binding
    patch. Its schemas are unchanged from the reviewed v3 version.
  - Drop the prepended Broadcom tag link-local prerequisite, now upstream
    as ae8e5ef9fa9e. Keep the four remaining independent prerequisites
    separate from the eight FA feature patches.
  - Adapt the ownership prerequisite to the synchronous flowtable purge
    introduced by net-next. Retain one-shot teardown and release the
    admission bit after inline destruction as well as normal GC. Add a
    regression that fails before this adaptation and passes afterwards.
  - Allocate DSA_TAG_PROTO_BRCM_FA value 39, following the new upstream
    LAN9645X and RZ/T2H protocol allocations. Resolve the B53 and test
    integration against the new baseline.
  - Preserve the edited v3 commit messages, refresh per-patch changelogs
    and repeat build, KUnit, binding and exported-mail validation.

Changes in v3:
  - Replace the FA-only binding fragment with a complete BCMA GMAC
    schema referencing Ethernet and MDIO common schemas. Reject unknown
    properties and remove the exact unit-address constraint.
  - Replace global FDB notifications and namespace-wide generations with
    per-flow bridge-path validation during GC and admission. Retain
    validation-only routes for software bridge caches, including
    hardware-capacity fallback; leave other MACs and bridges cached.
  - Keep bridge learning and packet lookup unchanged. Document recovery
    through GC and queued hardware deletion, including transient loss
    while a moved client's old owner retires.
  - Split the cached-owner API, bridge GC and STP accessor preparation.
    Pair the STP accessor's READ_ONCE() with WRITE_ONCE() in br_set_state().

Changes in v2:
  - Support the usual bridged-LAN router layout and software members,
    with shared source guards and ordinary LAN switching preserved.
  - Validate actual cached routes and neighbours without creating entries;
    obtain the authoritative reverse peer MAC for ingress guards.
  - Strengthen TCP control, next-hop, route-policy, low-MTU, exception
    guard and notifier lifetime handling, and expand qualification.

Dependencies:
The base-commit trailer identifies the net-next snapshot. The four
prerequisite-patch-id trailers identify the independent fixes supplied
in the accompanying dependency bundle, applied in this order:

  net: ethernet: bgmac: validate RX length against the DMA packet capacity
  netfilter: flowtable: do not forward frames not addressed to the host
  netfilter: flowtable: retain offload ownership until deletion completes
  net: ethernet: bgmac: update netdev MTU after changing the MAC

Fresh validation of v4:
  - 39/39 combined QEMU KUnit cases, including the synchronous-purge
    regression, cached-route/FDB checks, source guards, RCU STP reads
    and Broadcom tags. The standalone ownership suite passes 4/4.
  - ARM W=1 module image, full module link/modpost and targeted built-in
    and FA/bridge-disabled builds. Existing unrelated full-build warnings
    are recorded separately; changed files introduce no warnings.
  - Binding meta-schema, YAML lint/style and both compiled examples.
    Both schemas match the reviewed v3 content byte-for-byte.
  - All eight feature patches pass checkpatch.pl --strict without
    suppressions. All four dependencies and eight features replay in
    order and reproduce every intermediate tree and the final source.

Earlier hardware qualification on BCM953012ER / BCM53012 ran on December
2, with binding qualification extended on December 9. It covered TCP/UDP
SNAT and DNAT in classic, software-flowtable and hardware modes; payload,
checksum, TTL and raw-key checks; unrelated FDB churn; continued-tuple
movement; mixed software/hardware forwarding; and ingress guards.
That hardware campaign has not been repeated on the v4 rebase. No fresh
24-hour soak or actual WLAN-radio test is claimed. The prior software
bridge member was emulated with veth. BCM4708/BCM53011 hardware, every
physical LAN port, FA2/FA+, PPPoE and maximum throughput remain outside
this qualification. Register access still depends on the bootloader's
GMAC3 state as documented.

v1: https://lore.kernel.org/all/20261116222519.1416501-1-florian.fainelli@broadcom.com/

OpenAI Codex assistance covered implementation, tests, documentation,
lab orchestration and submission preparation. For v4 this included the
requested rebase, conflict resolution, the purge-path regression and
adaptation, validation and this cover letter, using kernel sources,
the existing series and supplied review feedback.

Florian Fainelli (8):
  dt-bindings: net: describe the Northstar flow accelerator
  net: dsa: add Broadcom FA metadata and IPv4 exception paths
  net: flow_offload: allow drivers to validate and invalidate cached
    paths
  netfilter: flowtable: revalidate cached bridge destinations during GC
  net: bridge: allow RCU readers of the port STP state
  net: bgmac: add Northstar IPv4 TCP/UDP NAT flowtable offload
  net: add KUnit coverage for FA and flowtable path validation
  docs: net: document Northstar FA setup and NAT qualification

 .../bindings/net/brcm,bcm4708-fa.yaml         |   52 +
 .../bindings/net/brcm,bcm5301x-gmac.yaml      |   55 +
 .../ethernet/broadcom/bcm-ns-fa.rst           |  648 +++++
 .../device_drivers/ethernet/index.rst         |    1 +
 MAINTAINERS                                   |    7 +
 drivers/net/dsa/b53/Kconfig                   |   12 +
 drivers/net/dsa/b53/b53_common.c              |  520 +++-
 drivers/net/dsa/b53/b53_fa_test.c             |  124 +
 drivers/net/dsa/b53/b53_priv.h                |   16 +
 drivers/net/dsa/b53/b53_regs.h                |   39 +
 drivers/net/ethernet/broadcom/.kunitconfig    |   24 +
 drivers/net/ethernet/broadcom/Kconfig         |   39 +
 drivers/net/ethernet/broadcom/Makefile        |    1 +
 .../net/ethernet/broadcom/bcm-ns-fa-test.c    |  795 ++++++
 drivers/net/ethernet/broadcom/bcm-ns-fa.c     | 2209 +++++++++++++++++
 drivers/net/ethernet/broadcom/bcm-ns-fa.h     |   30 +
 drivers/net/ethernet/broadcom/bgmac-bcma.c    |    5 +
 drivers/net/ethernet/broadcom/bgmac.c         |   30 +
 drivers/net/ethernet/broadcom/bgmac.h         |    2 +
 include/linux/dsa/brcm.h                      |   34 +
 include/net/dsa.h                             |    2 +
 include/net/flow_offload.h                    |   14 +
 include/net/netfilter/nf_flow_table.h         |   11 +-
 net/bridge/br_stp.c                           |    9 +-
 net/dsa/Kconfig                               |   23 +
 net/dsa/tag_brcm.c                            |  166 +-
 net/dsa/tag_brcm_test.c                       |  200 ++
 net/netfilter/Kconfig                         |   15 +-
 net/netfilter/nf_flow_table_core.c            |   22 +-
 net/netfilter/nf_flow_table_core_test.c       |  274 ++
 net/netfilter/nf_flow_table_offload.c         |  174 ++
 net/netfilter/nf_flow_table_offload_test.c    |  243 ++
 net/netfilter/nf_flow_table_path.c            |    3 +
 net/netfilter/nft_flow_offload.c              |    6 +-
 34 files changed, 5771 insertions(+), 34 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/net/brcm,bcm4708-fa.yaml
 create mode 100644 Documentation/devicetree/bindings/net/brcm,bcm5301x-gmac.yaml
 create mode 100644 Documentation/networking/device_drivers/ethernet/broadcom/bcm-ns-fa.rst
 create mode 100644 drivers/net/dsa/b53/b53_fa_test.c
 create mode 100644 drivers/net/ethernet/broadcom/.kunitconfig
 create mode 100644 drivers/net/ethernet/broadcom/bcm-ns-fa-test.c
 create mode 100644 drivers/net/ethernet/broadcom/bcm-ns-fa.c
 create mode 100644 drivers/net/ethernet/broadcom/bcm-ns-fa.h
 create mode 100644 net/dsa/tag_brcm_test.c
 create mode 100644 net/netfilter/nf_flow_table_offload_test.c


base-commit: 06497eda6e95608178ea0fa6a64214e4936ebee2
prerequisite-patch-id: cc5740b3c0df34f00a185bc49b48af0de0b4f246
prerequisite-patch-id: 4a2aa7a8f7a1670091364bf8856b1286bdd4e371
prerequisite-patch-id: cca662d83a3dd8c491d79fb30258117d2e73d74d
prerequisite-patch-id: bfc2b85226ebd6baac17d44e5909873c908e821c
