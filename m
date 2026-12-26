Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798264230;
	b=Am7csEzlPnaGbiP1nF+BeXbTb5PflRVAFqJ3QnMh75N4urg0DLYohhWmCvwOP9CJ+7ek
	 ZK5zgiJPl+dh+RXAfTknOaMDxYp5043QKq+/fylrC7/z61fXdqrw7TRp5r+W7r2evGPse
	 Bo7ghC0NTBfKhRY5FU1jNx/mTVLDvjVkfVU7cJvby5O0ztQlNOespG+H00emCD0uuRRGX
	 tCe5g3Nak6j1rZaRrJ8RIM4vDceN2iZvQhlDJneA59/4o05qDrJJdHeMhe/QCC79/fa1g
	 cPrw+XjPXmPwFvRKJmwVJtyVa75wWZe8TchMQyh38r2J/sOcys5x10uOHDeW5zvhyZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798264230;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=LEOfkhY+lwvfUQb12Io00BS7KkZplaDZY6yFSyy6blU=;
	b=j3I21nFfsrcpPPF3ZD9+G6akQrYxICTBIjoe5qpL6WLoaXp7jrjcGhOIieIVMmXpW5GD
	 N1uAkJ6Kwz5JDWVq0XkO2O2/1nkRnS5S4zFkwSuL24mKBKc/LhuIKMTejhZY0mKK8Hk+L
	 FszgeabMwgKTwBlsiJycoSh/OKeShmj1/rd0x2aoJ2iIv2QFGVrFDehs06Bo2qEySfBwQ
	 LY71YRqg45ahZVCtsq/w1aVwA1bjUpRG1x7XbBI2do1j87zS75t3YS4zRuhbWHkMNUcuS
	 cDpoEmIobIQNH5gA9EVIV0UKj/nXm1SOlzghHhkz+EkzxTk1WKWTiJXJtgn64KYX7yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Wc8w/ZnG";
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2787606A31A
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 05:50:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2787606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wc8w/ZnG
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38ab33ecd26so596874eec.0
        for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 21:50:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798264229; x=1798869029; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LEOfkhY+lwvfUQb12Io00BS7KkZplaDZY6yFSyy6blU=;
        b=Wc8w/ZnGfUMG8N1uGqHd12rWT/oa4DdHlvbx9k8fuUgUt2yOUt4yiO9CujPq6O7E1t
         JG+j7aQyZeXbHJWjFygNnTvmWoZna5ahuyhyUqnR2bCyWD6oqekGCcN7FgykfUrDQPLp
         +UOrRNKgSos+Q8o2e4xCUEQzkjyPhsCjOeNO842nHVTxDlK5H/dlRn1lCdN5Uh774rJu
         jRa5rXWPhYGngXi2X6ctSUQXyHk2XwloZshTlZoDfeRxGDPKxK39Lk/judU97j7R+aeY
         5MT6joneLXUyNmr/wr47TjAPU9OPnlYn7+D/wHy9AFDwmqXT7r3g8AfjuNsC/9qDrNL7
         6dCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798264229; x=1798869029;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LEOfkhY+lwvfUQb12Io00BS7KkZplaDZY6yFSyy6blU=;
        b=stjKoQCR4VUl0HsWxRQcZLaTJTBZ7jHKLV9sKaBcpKzvZd23mksqFHmlSGLQz14m8O
         l/T2LuRCHnJ0Fbwo6Gxz5ov2ot3aINR6gY5c83iqM8p4ReYKXGMzCavykrIShCLEaNzy
         x+X4aflh8DMK3T+g/rNEEVQiGtqErDN09fD+RQwbSTbnINH/y9dBuRv5S57Xd2gdSJFA
         mJriffGsNlLufT3Z/Xwh9HV67zN3fpzLWpYsEj+5NAxfZPLqnTvLR6ZVcUQvoEVt4bat
         eTjURXjqbHzmzuaGwIqi5EdvWgWg+mFlV3b7nPRB0bIP0bJhBuLAduk3L2/VCt+nK0bY
         C9bw==
X-Gm-Message-State: AB4q+uFnnxv2UD9JLdOBeEgViX9wibVRRCHJl9krQy5cKeCM6FlMUJvT
	TsokzOF3/SIZc8gXs8WkAmjddrZmzYyJBndHy7IOs25Khpl6cMnZWbHP
X-Gm-Gg: AZFdTZfVgkaPo3BhCYIlFpYDhje/WxlfTNVuEJTlCd0Vh4rb04HkcH1u3Up6JWglKqt
	oUZQWvxbfFGWxcT/qrbH/u+U0FKvZ8mboQnLNGkyAcJ5IaMZOpv+hj53k9UPm9r0vgIK7bhS4mx
	Y6iOl+DrH4cbPugegiorRYsYsYQ4f6eSztVDr2u4YBkQEJZKcH8FWEcOMG+vnn9+f4dKmvFYtLL
	JRnbnMojx2Tn0drHKMTCZVXCYfov9DFLzhlKoSQfp7dGaYGRHoafCukRHpAW0Atvrhu2vBT6rx+
	DKxxPe2kzMoq1OTHz6Qq4G3rQrZiOurfMb3A4/ZtusOdCmwNa/l0VajR8SDZCAiQO6my4zst5ir
	NEQn7JlbLL+saWQLwhaVXO3vV6Vn/wGsvCwMpSMzICqL0U5MafJAYoefF7ERAhAEwtk+6idT/Zu
	n+HXvSRS2mL4DlIGI5OZ0iv/HunqlcXSL0z7nP6CKh0suCWNgpH9drqdvUcgNs0BUUX3Bqb+ZyF
	CRxeDbjxW4Ya2IMw/ZIjHc8r3KlOvDWncJnVmC18MKCZiXblnnntjFuKdSZzxK1DOcel4bUPqMF
	T29ZgIGw0IZjkA17tjt6zZQj+vrMGsFu/8JsOydbJWalLmQts1xmcq2IS3tSZGj+n/6zntSsW7p
	HF5wmtmJsOipoBKbAqCmM9fGY6TzTZST/c4PU4/8gbaP174/RE55LdhUX
X-Received: by 2002:a05:7301:7d01:b0:38a:a65b:2922 with SMTP id 5a478bee46e88-38b14299942mr17608532eec.0.1798264228936;
        Fri, 25 Dec 2026 21:50:28 -0800 (PST)
Received: from localhost.localdomain ([114.205.61.184])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d10adacf8sm28076904eec.8.2026.12.25.21.50.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 21:50:28 -0800 (PST)
From: Sanghyun Park <z2ad0nam@gmail.com>
To: Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Aaron Conole <aconole@ovn.org>,
	Eelco Chaudron <echaudron@ovn.org>,
	Ilya Maximets <i.maximets@ovn.org>
Cc: netdev@vger.kernel.org,
	dev@openvswitch.org,
	Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	Paul Blakey <paulb@nvidia.com>,
	Yossi Kuperman <yossiku@nvidia.com>,
	Zero Day Initiative <zdi-disclosures@trendmicro.com>,
	Aaron Conole <aconole@redhat.com>,
	Eelco Chaudron <echaudro@redhat.com>
Subject: [PATCH net v4 0/3] net/sched, openvswitch: fix skb state after conntrack defragmentation
Date: Sat, 26 Dec 2026 14:50:08 +0900
Message-ID: <20261226055012.2343-1-z2ad0nam@gmail.com>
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

act_ct and the openvswitch conntrack action queue fragments under
IP_DEFRAG_CONNTRACK_IN + zone (IP6_DEFRAG_CONNTRACK_IN + zone for IPv6),
the same defrag user that the netfilter defrag hook uses in PRE_ROUTING
outside a bridge, so fragments of one datagram in the same family and
zone can share a queue across all three. The skb that completes a
datagram is turned into the head of that queue, so it comes back
carrying the state of the first fragment: its tc_at_ingress,
tc_skip_classify, nf_skip_egress and tc_depth, its head and headroom,
and its link-layer header and mac_len.

Patch 1 makes inet_frag_reasm_prepare() keep tc_at_ingress,
tc_skip_classify, nf_skip_egress and tc_depth of the completing skb, for
all users of the reassembly code. Without it, a mirred redirect in a
filter of the egress device's root qdisc gives the skb away and the
qdisc enqueues the freed skb.

Patch 2 makes act_ct drop a reassembled packet, on ingress and egress,
unless it has a link-layer header of the length mirred would push.

Patch 3 does the same in ovs_ct_execute(), with a new drop reason.

Not changed here, on purpose:
- A reassembled frame leaves with the first fragment's link-layer
  header, VLAN tags included, when it has the expected length, as it did
  before. In openvswitch the flow key's L2 fields still come from the
  fragment that completed the datagram.
- Other fields of the first fragment, such as mark, priority, skb_iif,
  redirected and from_ingress, stay on the reassembled skb. If mirred
  had redirected the first fragment, generic XDP on the next device
  still skips the packet. With act_ct on an IFB device, IFB returns the
  packet to the first fragment's device and direction, or drops it if
  the first fragment was not redirected there.
- The fragments on the frag_list keep the nf_skip_egress they were
  queued with. When the datagram is fragmented again, the frames after
  the first can still skip the netfilter egress hook. That also happens,
  with and without the series, when all fragments go through act_ct on
  ingress.

Jamal asked about eBPF. On ingress, cls_bpf and act_bpf push mac_len
bytes before they run the program, so after act_ct they now see a
link-layer header of the length they expect (zero bytes on a tun
device) or, on a mismatch, no packet. The helpers I checked
that change that header (vlan push/pop, change_head, adjust_room) keep
mac_len in line with it, so the new check should not drop packets
because of them. BPF_F_NETFILTER_IP_DEFRAG uses the same defrag hook,
so patch 1 covers it.

Testing, in QEMU on KASAN + DEBUG_NET kernels built from net at
4fce10a18a46 with and without the series:
- the v1 reproducer (IPv4 and IPv6): use-after-free without the series,
  clean with it;
- first fragment queued by act_ct, datagram completed by the netfilter
  defrag hook (ct rule or BPF netfilter link, IPv4 and IPv6): the first
  frame skips the nft egress chain without the series, not with it;
- first fragment from a tun device, completed on tap ingress before
  mirred or act_bpf: no Ethernet header without the series, dropped with
  it; the mismatches on egress from v3 are still dropped;
- mirred ingress on one of the fragments, then netem duplicate, and the
  RED qevent case from v3: as for the completing fragment with the
  series, as for the first one without it;
- the openvswitch cases from v3, with and without push_mpls: a wrong MAC
  header or a skipped nft egress chain without the series; dropped with
  the new reason, or the egress chain run, with it;
- fragments that take the same path with the same link-layer header,
  or that only netfilter defragments: same result with and without the
  series;
- tc-testing actions/ct.json: 25/25 with and without the series;
- selftests/net/openvswitch/openvswitch.sh, over several runs: each
  test gives the same result with and without the series in my guest;
  upcall, tunnel metadata and psample fail either way, the others pass
  or are skipped.

As in v1 to v3, I used an AI coding assistant to find the problem; it
also helped adjust Jamal's patches and write the changelogs.

Changes in v4:
- patch 1: keep the fields in inet_frag_reasm_prepare() instead of
  restoring them in act_ct, so that a datagram completed by the
  netfilter defrag hook is covered too (sashiko, Jamal); keep
  tc_skip_classify as well; new subject
- patch 2: check the link-layer header on ingress as well, against the
  length mirred would push (sashiko, Jamal); a reassembled skb without a
  MAC header is now always dropped
- patch 3: drop the save and restore of the three fields, which patch 1
  now covers
- rebased on net 4fce10a18a46

v3: https://lore.kernel.org/netdev/20261221222319.9125-1-z2ad0nam@gmail.com/
v2: https://lore.kernel.org/netdev/20261218102225.148646-1-z2ad0nam@gmail.com/
v1: https://lore.kernel.org/netdev/20261216082959.90885-1-z2ad0nam@gmail.com/

Sanghyun Park (3):
  inet: frags: keep the tc and nf egress state of the completing skb
  net/sched: act_ct: check the link-layer header after defragmentation
  net: openvswitch: conntrack: fix skb state after defragmentation

 net/ipv4/inet_fragment.c    | 12 ++++++++++++
 net/openvswitch/conntrack.c | 15 +++++++++++++++
 net/openvswitch/drop.h      |  1 +
 net/sched/act_ct.c          | 16 +++++++++++++++-
 4 files changed, 43 insertions(+), 1 deletion(-)


base-commit: 4fce10a18a46651e1994b112e8fb44038d1c02b3
-- 
2.47.3

