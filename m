Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589363;
	b=drtO0OCz1w1mhXu+xzSs39pIgbrLA2BwXnYt2iA0HuMfngv7f8xBeb8AoYuLRy1KoXxY
	 HPflgJLSeXWM9hr+eVvRrmbILf023YJ2rOChYlfENo7uFdXEct7VSKUD/WFEvknvar7dJ
	 zLyNiQ1Lff2IsnTEM1SNwSmBSZESU3zxq+eT8BXaS4noW3aHle1rGVyaF26aoFco7daBJ
	 XAnlFyGaYCPn/GW2/7nS1DfPyQdNepKSmAejqYdySr0nrPeRU5hXz4RgpXdpOy3HAtAU6
	 HU/AGcYTcyD75uXa33Q6DPl7kn6VghLhTC3CiAGMu6uezFVNMOAHbggG9qewP6WR5Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589363;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=shXd4Dvb/eq+rqDvFanxMmKITQ3qzxitPeqJR1as1t4=;
	b=hFVrU8x96ahBIsawTokpHsuKuIWPRYVZaPwtfNSN3uPPi9W3P4YubotVZLvXWb6yAIq+
	 5Rfdl46OwhVyOAqxkEVQklpiK4Q7nqqNfmCIhp5LkSsSBH4HVEugm1eJKSf63pfzBeoSU
	 hEwqPeX1mw0DMC9j+dC7NIwPYQst1GXy0K7gLXzRir5fDFrZpTbIJc7zpU1m/b+/9FSV8
	 32y9eXuV0HxqepLxM1GkCnUytYZqDh7OzEPTjYmOlKCIfWcanZHtbNo/E1VUAymLnEHYo
	 2W2PiLTak3RLYM85UPnGg2vvE1h/Q+idgGtdMiP/PdjNo/Tub/+zboNxYOwwoClXdvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rDrrEZqW;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5317B606A33A
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 10:22:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5317B606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rDrrEZqW
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38751528506so216208eec.2
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 02:22:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797589362; x=1798194162; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=shXd4Dvb/eq+rqDvFanxMmKITQ3qzxitPeqJR1as1t4=;
        b=rDrrEZqWQyndg2Y+d+fVJBhVdZqokLb8zSRRw2hcu/GF9RCMvc0aB//mM9jCjvhL3I
         RHD4QV+2V/fLnsTC0AxVz31FW2O4XC2IC2kFBfqkY6eroyS4m07JLd5rPnRufGmqgV6I
         UE85dJycwyzpMS9n6HAFDRgv3WqSz2oICnaos0smxcHLxbcBwplCrRIOjS2SbRMU7Rmk
         7NGM/PIUPcIlcedXlOOr/8nWdVQV8KgbmVr0rKzH12DcwLQMdInJUfIRpyS6GiEpuQky
         0R++zo3A5Nq3zqkxqAFArcTE6Um77Of6JcfbVf2kgbq+VzTkAjZGmaQqO0m7cRlTOe6I
         oK6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589362; x=1798194162;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=shXd4Dvb/eq+rqDvFanxMmKITQ3qzxitPeqJR1as1t4=;
        b=Gaqm501gl9Z9RdZQAYyU881yPAqdKtOE6ZIz4DL/UAvejm3r8xbEARFK/K5xqoS7b3
         vwb03W2N+yp1ZhOOkYqPD9tS9uTe3iHBQvJXoo6tRhVmiGM/zj4P5OXgZ/KftMXX+v1+
         NA7rpIA0t6/no/+hMaJRahBYG/a5Q64Ht5DoNv7HYo1V15wtOyJhfdIpEPuX1uKrEdPf
         MgUz8y7ePM+PwevNuRAs+bUq1W0A6TMZCWk1L4dGKn68vymHDwum9vAYfin4ClDXgNKu
         /1fAeHmTHXRul7sESyPBHFAM0AQXfG35YjPpOAdgWZB+CNUdXw3NOjtkk7v7Jk0j1OP/
         ebaQ==
X-Gm-Message-State: AB4q+uENcWE/lfaXIpB22UEJqjnkYgNshcJPYatwchxBEOVxHz92HLXJ
	wNYeD09H5fCrzDdnkwAjSbHcuCduHJDknIfcKPV5bCUJTIgymsLGQV4U
X-Gm-Gg: AZFdTZeBB55QK7fl7G6LkXPPmsSR5lPtYmwDJg3oPEuhgC1sqZLg4eQJJ3DDN39IrOX
	45/d7lXwU6KrfZs68MCj3Atq+ZQF5u97MhKBuFBgrMuQE8KZ0wn00yGQ13Agwcxi75sm1yxfPlt
	pjRbG1KV7oCNPDZC5ljQtRQIZ3195xx1cbxQaGyj+Ust+QcAmsFiokpLjlffCfgdmT57OPw8X/x
	IJYhTp0iMkPOrkdn2W/CWt/pg1PEfhr0s/glcmkbttTaUrtf8dWyYstirYEBB7FRMnISTckYx3Y
	DfFfHebkZf8aWqmXpuXZaHupQmEKMoawubxUQhiL/ZZxsDiwbnet+XrGmJdKgrXmWkDcZKsKzIB
	UYqxT+9tDvFyZ3Iw+8UxpYXyDpzBL9f14b56PZHlChnulGAQ4Opl5Mht1JdS6xnk23l++Qb1f+o
	9+KfwwvPI4vs3zuqjnrmc4Sv/f2Pkcu6rzacDjxC09eSnCKHiIsPZTHfT5U/Ch8zxYuCk+Y02WV
	YMwa6av08aDsI7+2wLQMTSjtXlnClDDrn47Ai1eEhzx+SVquRIoUIXc9Adt89N5kg03/L26njA0
	R7FPDY/wbR7TFFXbEYVEbsbTNMLAWg+HQLYxCUAmOw+cLALttt0f32W1ARGbEQgR0GPXtfy4P+0
	6ekkA5rmpxmEF8CXzQJ6+rvYWtorQKicnL8EYMxKo/lgGBheUarmWPRpvmA==
X-Received: by 2002:a05:7301:618b:10b0:35f:ea17:d171 with SMTP id 5a478bee46e88-38a72596e6cmr5596944eec.2.1797589362113;
        Fri, 18 Dec 2026 02:22:42 -0800 (PST)
Received: from localhost.localdomain ([114.205.61.184])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a619ea61esm25202610eec.2.2026.12.18.02.22.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:22:41 -0800 (PST)
From: Sanghyun Park <z2ad0nam@gmail.com>
To: Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Aaron Conole <aconole@ovn.org>,
	Eelco Chaudron <echaudron@ovn.org>,
	Ilya Maximets <i.maximets@ovn.org>
Cc: netdev@vger.kernel.org,
	dev@openvswitch.org,
	Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	Paul Blakey <paulb@mellanox.com>,
	Yossi Kuperman <yossiku@mellanox.com>,
	Zero Day Initiative <zdi-disclosures@trendmicro.com>,
	Aaron Conole <aconole@redhat.com>,
	Eelco Chaudron <echaudro@redhat.com>
Subject: [PATCH net v2 0/3] net/sched, openvswitch: fix skb state after conntrack defragmentation
Date: Fri, 18 Dec 2026 19:22:22 +0900
Message-ID: <20261218102225.148646-1-z2ad0nam@gmail.com>
X-Mailer: git-send-email 2.52.0.windows.1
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

act_ct, the openvswitch conntrack action and the netfilter defrag hook
share one IPv4/IPv6 defragmentation queue per zone
(IP_DEFRAG_CONNTRACK_IN + zone). The skb that completes a datagram is
turned into the head of that queue, so it comes back carrying the state
of the first fragment: its tc_at_ingress flag, its head and headroom,
and its link-layer header. Both actions continue as if it were still
the skb they pulled.

Patch 1 is v1 unchanged: act_ct restores tc_at_ingress. Without it, a
mirred redirect in a filter of the egress device's root qdisc gives the
skb away and the qdisc enqueues the freed skb.

Patch 2 makes act_ct push back the link-layer header the reassembled
skb has rather than the length it pulled, and drop the packet if it
pulled one and the reassembled skb has none.

Patch 3 does the same for ovs_ct_execute(), dropping the packet with a
new drop reason when the reassembled skb and the flow key disagree on
whether there is an Ethernet header.

Patches 2 and 3 are based on the patches Jamal posted in the v1
thread. Changes to them: act_ct recomputes the offset only when it
pulled a link-layer header, instead of on every egress run, so that an
Ethernet first fragment completed on the egress of a device without a
link-layer header (tun) does not go out with the Ethernet header in
front; this also makes the saved `ingress` flag unnecessary. act_ct
now drops, instead of pushing nothing, when the reassembled skb has no
link-layer header. The openvswitch patch checks
skb_mac_header_was_set() like the act_ct one.

Not changed here, on purpose:
- After reassembly the flow key's L2 fields still come from the
  fragment that completed the datagram while the skb carries the first
  fragment's; patch 3 only makes the two agree on whether an Ethernet
  header exists, which is what the push-back depends on.
- A reassembled frame leaves with the first fragment's link-layer
  header, VLAN tags included, as it did before for fragments with equal
  header lengths.

Testing, in QEMU on KASAN + DEBUG_NET kernels built from net at
210f0db78707 with and without the series:
- the v1 reproducer (IPv4 and IPv6): use-after-free without the
  series, clean with it;
- act_ct with fragment pairs whose first fragment has a shorter
  link-layer header (skb_under_panic without the series), a longer one,
  one from a tap device, one from a tun device (dropped with the
  series), and an Ethernet first fragment completed on tun egress (sent
  as a plain IP packet with the series, with an Ethernet header in front
  with the act_ct patch as originally posted);
- openvswitch with a first fragment queued by act_ct on a tun device
  and the last one sent into a datapath port: the reassembled packet
  left the output port with a zeroed MAC header without the series, and
  is dropped with OVS_DROP_FRAG_MAC_PROTO_MISMATCH with it; fragments
  that both go through the datapath are still reassembled and
  forwarded;
- tc-testing actions/ct.json: 25/25 with the series;
- selftests/net/openvswitch/openvswitch.sh: same results with and
  without the series (the ct and NAT tests pass on both; upcall,
  tunnel metadata and psample fail on both in my guest).

As in v1, I used an AI coding assistant to find the problem; it also
helped adjust Jamal's patches and write the changelogs.

Changes in v2:
- add patches 2 and 3, based on Jamal's patches from the v1 thread
- patch 1 is unchanged

v1: https://lore.kernel.org/netdev/20261216082959.90885-1-z2ad0nam@gmail.com/

Sanghyun Park (3):
  net/sched: act_ct: restore tc_at_ingress after defragmentation
  net/sched: act_ct: recompute network offset after defragmentation
  net: openvswitch: conntrack: fix skb geometry after defragmentation

 net/openvswitch/conntrack.c | 12 ++++++++++++
 net/openvswitch/drop.h      |  1 +
 net/sched/act_ct.c          | 16 ++++++++++++++++
 3 files changed, 29 insertions(+)


base-commit: 210f0db78707eca357ab77be475bb32593532aa6
-- 
2.47.3

