Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797401526;
	b=hgQvgY3HxA3v0wCHOIdezF7yMNmpCpM+NxYlImQgyOxUZHsFGDzN/yvSXvRuvU/WfVcU
	 9L4iM+6OF+UV72hjy9SCVoPQZZw6dDpxyV2hCWtVyuRdL7FWEDQ/GmMv0SHWj1Id0nW38
	 I4R5baw81IpjsS3XX7lEGWk4zJU5qKcRg954gOCGI8DWNDiWXVcPwXAJlEVWnd4rqa4/l
	 wg6eWYIyXbo4KtTBebGvzL/g5Aqc2z4kiJrUsWClIKH9ips3fAqbbIq8rIHGeKdV7rLgd
	 WJsY9tz5YeoAux9H4aWpIZaYpMUexf2NFRWVYjp7DqCU2dCjT6zoMFdluCiwOEr8mEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797401526;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=/RwmfxDuRDOZ/YtJGHzOz8SHTyuJ0bHv+N6U1tb4e1c=;
	b=5pGROCcdX/308KnKcAp8tWrQ3iUHd/6c7osOPFIXdA4HFjF9YaTJ57StufIrr7a7H4VW
	 /ciSeGIjtGkNSDfYf1iQlUoYubFjf2VlJ1+fsGx9Q7wok3Cm32R5tCfSVWGiehxRNpHhQ
	 WHAKeTnRBtAqHDXz6bf5OMyDfA1ODyF/VOLq+ll+T1zek9NWmF+x8NQo2D4vRcWmmW56G
	 zjXH4WH3evRJ3ONqZlp4qi11o5PYngpSFBNo8I+ueO6CZ1Gr6Kg+CyP5HZHgZ543RAfcP
	 QimZdqRc2hED2IHUev8b7epHWeUOgp5iw5y679J5Qj3GFqG4gGMxNzDBbtKNz9dmclA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hUZ6ODL1;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 218EF606A31F
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 06:12:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 218EF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hUZ6ODL1
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce14d974ca7so502998a12.0
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 22:12:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797401525; x=1798006325; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/RwmfxDuRDOZ/YtJGHzOz8SHTyuJ0bHv+N6U1tb4e1c=;
        b=hUZ6ODL13RZzlD6Y6ibuWe319szUdPFXjrIafYWZh2VEd8HtocXJQ0f9kLvPMbs0aI
         /KIDfSCT7CAlM4vxoY8vwifhxoy1KrDolQB+/8hMia6T0BKxKHcrv21xuJScRmAAGzws
         UEKx4xmnF0ALseE+JLRmFZSmfktvl6e97uLUeWMHrLPBz/OjCsHSon/bSc09zXgAE48h
         5AyRnfAOw/TE7Y4PNs3Zmao4sjJ3YNnOHOTjXR+3Ly+nhlTHbtE5yd7MwnjDckVsVNe8
         EuEPAhvFJ0fBB+bl/JEXJEiHNS84cCeSakNvvXNQprp7VCR6U9ukXaU94K5ObWBjS4g0
         s71A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797401525; x=1798006325;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/RwmfxDuRDOZ/YtJGHzOz8SHTyuJ0bHv+N6U1tb4e1c=;
        b=OAldX8rsC/7NMn22pNUcvI0/ra2igi5uVseu7ujSqJCntTKLdYWDg0Lmfq3J1w9ZFV
         1oHu3kYz8y9sTr7NYvH/3+4WfDAfNE0IxH5AMUYb7sfrfUcgBcVqQx66wx6TVaJ59+Ii
         E/Bug26efwFV9X+yIDzUksXIWHf0iNlw/uvR+46LIKRAf91+GFs5lcFqnmIY8rBRvW7f
         SvnfGZJtoQaUnXU2u+NvNxmxEp3f4qWbaosuBm85prO7YCAMXwgTRQQ3HCfaz+ceu6Od
         sPUh7dwIgmTCkAKrp4heZpkpEzbIyTcXUN4qGVTuIS9qB5sz5BqinLP8irxhFudIK/Kn
         YxtQ==
X-Gm-Message-State: AB4q+uGYe+ZjmPlBXntyKIiKEMhYqSJkyG40u+CxP/YIgcJ5+zwSymI7
	nK7GF7vqL0beqY8vylwBYy5ZywDblGU5UBn2fjGSPEWp4JoXxHBTYMRgcRjcQv3gPKTPftNxOe1
	uVuMBSpc=
X-Gm-Gg: AZFdTZelvf04ctQK3OHn9DMgjAGdTEQfZd37RTrJ3wkuoYQ0e48JaNEsz7Iv83KWyT6
	GZnegzskIaoWl+1ts2NJn+nJoXW030Xc4Tdjt2tJahkhkqr5jSwkuZxKJL1py+JBtZY5XBoVLG6
	vRXmvhsAQ7uEbpcCYeJmRJDmmOZMmEs9SSN7WY7vNvNazbhkpcDwPAgpNbI4YH5IBk/4nFhISim
	u9e3A8nfCfQZipYQUc4GbySDw8aXmqakF3jKDuRyeA3ofxGn8ySICM8s6uKQdBlp3cCtFo857IT
	7WIF6OPeBZEdph+6U48mFPZMClG4eiveEUUe9RMoW/AIYu+sISY0ZGrhb4DKDNR7pfEacsD0gET
	3fRM9o9+Bal+dwHezusxHIeCLGqnnNE8hdmXSFG5vEXbdeZyl3+kXaVhuKnkre8koWz7S69wT4P
	Tw9ZZgCT/FRRNoT+9vENMvRo9ZWHySb3O6goT7WSmW/vU5stEdpT26SM3Q9HrrjfSDYp7e00mQl
	9DiwLxFvLtLvKDy81iXvQqz1Qa0hMv5mDCHYSD0lxtBU5Q1qYNn1bACdL/upVax1s0KoFUPCzWz
	j1QCWUQdoFWucYIvj9Cyj9KA3uaa7dNs0dBFpQJ7zlcdb2wW/vZeOipzIGmVUSAgDzelOh5y69y
	sDRFZzmLA6xormmQ=
X-Received: by 2002:a05:6a20:c914:b0:428:2012:4c2 with SMTP id adf61e73a8af0-428317cd9f8mr1689378637.76.1797401525329;
        Tue, 15 Dec 2026 22:12:05 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef799f81a4sm3950754b3a.25.2026.12.15.22.12.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:12:04 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2-next 00/17] replace atoi() with validating parsers
Date: Tue, 15 Dec 2026 22:04:13 -0800
Message-ID: <20261216061203.430016-1-stephen@networkplumber.org>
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

Lots of places in iproute commands use atoi() as a quick short cut
to convert string to a numeric value. But atoi() has no error handling
and it stops at first non-numeric character. This leads to user
errors like:

 $ bridge fdb show vlan 12x
is interpreted as 12 and worse bare "x" is interpreted as 0.

This series adds helper for vlan's and then converts all the
tools to use existing callers in bridge, tipc, ip, rdma and the
misc stat tools to the get_*() helpers, one patch per command.

The first patch is deals with duplicate code that prevented
use of the helpers in rtacct. It had its own conflicting
version of generic_proc_open.

Two notes.  The helpers are called with base 0 as elsewhere in the tree,
so "010" now reads as octal 8 rather than 10 and "0x10" is accepted
where atoi() gave 0; rdma keeps base 10, having never taken anything
else.  Several converted variables are signed with a negative value
meaning "not set", where an out of range argument could wrap negative
and make the later "value >= 0" test skip the attribute rather than
report an error.

A few atoi() calls left behind are deliberate:
 - ip/ipmacsec.c parses a buffer it just printed from a __u8
 - ss/output.c and lib/utils.c read the COLUMNS and HZ environment variables
   and already discard a zero.

Stephen Hemminger (17):
  rtacct: use the common generic_proc_open
  utils: add get_vlan_id helper
  bridge: fdb: validate VLAN ID arguments
  bridge: mdb: validate VLAN ID arguments
  bridge: vlan: validate VLAN ID arguments
  bridge: link: validate numeric arguments
  bridge: vni: validate VNI arguments
  tipc: bearer: validate numeric arguments
  tipc: link: validate numeric arguments
  tipc: media: validate numeric arguments
  tipc: node: validate numeric arguments
  tipc: peer: validate address argument
  ip: validate numeric arguments
  ifstat: validate scan interval and time constant
  nstat: validate scan interval and time constant
  rtacct: validate scan interval and time constant
  rdma: validate numeric arguments

 bridge/fdb.c    |  25 ++++++----
 bridge/link.c   |  13 +++--
 bridge/mdb.c    |  20 +++++---
 bridge/vlan.c   | 125 +++++++++++++++++++++---------------------------
 bridge/vni.c    |  36 ++++++++++----
 include/utils.h |   1 +
 ip/ip.c         |   4 +-
 ip/iplink.c     |   3 +-
 lib/utils.c     |  14 ++++++
 misc/ifstat.c   |  16 ++++---
 misc/nstat.c    |  18 +++++--
 misc/rtacct.c   |  50 +++++++++----------
 rdma/rdma.h     |   7 +--
 rdma/utils.c    |  11 ++---
 tipc/bearer.c   |  27 +++++++++--
 tipc/link.c     |  31 +++++++++---
 tipc/media.c    |  10 +++-
 tipc/node.c     |  19 ++++++--
 tipc/peer.c     |  13 +++--
 19 files changed, 274 insertions(+), 169 deletions(-)

-- 
2.53.0

