Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798343159;
	b=DpurIGwb5fvcOXRoh8U4yg9NIgbCvvqsiIQmoDKfdk/VnYoal7WIt7hNGSO5/ehXMg3a
	 +7qgXU4HrwKE+eWK1tJdsRJlXNtCj0Cj4rUUyKzxZGgYfEf15nJ7118aZiFiCA9UsMrfN
	 C1u0i7HR3udLgJXe9Ma5LS0DCRigjpAnD1qxlzFgOAEy2DdGqGisqZ9AJ4de5VQNUDhbl
	 vtrMz+UgaBZbaLGOXILIwqlGfLTK2zrOOrYNeYk9dzw5Pr1heOoARz7TdjKcSvzbSIAGJ
	 z17N1Rpb4i6jiaMQL5xUn4opeTQ3GG5UJBSN6BorUf50tCV1zqkiwjJhSbSRwyHXI8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798343159;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1iPHjCO9q9w5jYyFLEfPMr4uiRW3FPXvHrV51k2Pd+o=;
	b=QG4XqxL6meEVHKtLwRil7FbDY54H5L5/GvlPmG6u+e8luKdBuYS3Zyud2f8lyuv9McLE
	 OXHv1wJStaXOjzH0SsdMdnEL3A1gy+UGE6qblCL9Y+PGpU3AxLflXJyhGU7+Q3Rku2EgS
	 x5V8VBXLkdho8bNIS4EZ8IWJxI1O+8+0iZFlb+S1+RZ7ZKGe6BqKjmgTs1P8SWgC6Ong6
	 gASv3J5Xn8CYK6FmK5OcThEF8c9xkZo/5XfYzHFmVbDQjcaqyroL9XWUzBrdtpPnozRrJ
	 i1kIUBjrPjUWm2A97a+tG4JscozuYEqWYCtyR4aIRo3mFMY+4C2lPv8FG0pPM29c9Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jKUJZSUH;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B89DE606A31A
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 03:45:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B89DE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jKUJZSUH
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38aa42d64daso7248500eec.0
        for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 19:45:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798343158; x=1798947958; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1iPHjCO9q9w5jYyFLEfPMr4uiRW3FPXvHrV51k2Pd+o=;
        b=jKUJZSUHyuatxDijCio79vNKojpzPTikpp+5J8KV2l59MMjo5Ra7gp8truLQCfBln0
         IpSMUBjnA30FEc6RyC/jsZ5xHAkxyFoJc8/hnNWXqMl76x8QxCDvlwGTYLWB0uwYCGfx
         rUHIZ6tHcmpMso9/uDeE/NuwtcgV6GXxdQaKzWtOgNwwA557kOlnoDGZ5uxp9kzLkWOF
         4m8nCeZoTZ0oLnNYCLonKDDzS8Kvh/2cM+h/8RtAqtBmf4LiKbF+vsr9hPC9ObX8nFRD
         mQpZNuw0RkgMwthqzQ5eBPe8R/2Pl2mpkdautAAw0yHoQe4I6YMUzZi25ycfBWFh5pVG
         xzDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798343158; x=1798947958;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1iPHjCO9q9w5jYyFLEfPMr4uiRW3FPXvHrV51k2Pd+o=;
        b=nKl/MFB+szGc44RNtG+s/cOnMmtlaQVME5wUu5eRUcWKgFl11nSKhSCDMoSTajlbGG
         ohwfpYHmgQCG2IXfJHYnZBZiQ3osYVrUhJaINWMduCRHz6Y2qGu3F+doOPdIPCcIGtVg
         28Qom/kkl4gGm50BpF3OTf021KvD3NbZQcmP3viML79owAvgORRWmm+diZGjult2xiyk
         xq2wmvf7Zvj/gCpVbI4qk53LSXzBxEdPPYHAe3EicH6MCTViJ77z0lf99sdpnm19qXWd
         8DkHOz8v0EjdVrJFcRIV/RdAtHp4AU8LhzgkWiQVI1iPit5SnQpP5JfPcsZOONXxSTpg
         IBsg==
X-Forwarded-Encrypted: i=1; AL+hErEuwkzD82XcSLGsKZcpNVGv0mN+Vz3UzNZ9gLMSAPwQ0cDeTSQNGWyFxOKKhytIAoT2N3f+8/c=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKNgaTwDA8qvfjwWK26Coj6IIs+mYlBhZlRq1a7sAnxdoZmHsn
	w3ZaYHVcKuTmIEW/+BaXY5OdVwtGBV5jbjjwIkiPzbDleqVVC2GktkGH
X-Gm-Gg: AZFdTZfXJhXbcOD45hL/9mEHDgEmY0yi9HCY+RR1uDqlQ5/AhJbHn3l+oVLqC+1gTnj
	EFdUguM5uZBVIxEbkaL9sthnMk3VobCcb353JLNTXinkUZYXhScr1zMlpjoREu3nsF0r1OirCdO
	XhDHqP0nAQy8sJxREm5aQfxve2x4J5I8lj+sOfqEGD444ui4+rC4/5vieLdpoRMBWrD5IpaMhIE
	IggWQNlw0xYgUkLG3rvapBeidHRCFyYb5V5Zwf4yZXlmyRIn5Ha92YAttvGrDBQemK5cq3OcGgH
	5dZZ+ZItL9DR98kulCnhls6On9EbFGGQMsVHu7ccTUu0eioNqzAb6xm8sDKf1Y6JC0pln2Uc2xT
	Olw+Coe2ZGJewZJfAsqjbdxFysRzIOUA6goh0mzjGQyqHZe86/Xc5JzcLczGeBEQAEcNtYnLgn/
	EYJCcVZZFYtW2un+R5yIqpgZUYjrEPnCVlkgFmHlXp2AgfljNkS3swTtN5TwvzQpD3pgno0Yox0
	2C4XWFxWgF9jDprWcH0vnor5EKGuHA5hsNDn3IB5K+dzSZC1GLz5NX0uca4y5ZlhiWBRed4SGoe
	l2xhRd2RyUlgnc8qazJGOvfT9Uixir/zj3qCQFaiDo6DTz3W0+lkOPhid+u5pzM9xzONaCdyGPN
	cl99xJNNheJiNtJq++KpIIjgnKABOvwXgL08ChIFuN8w=
X-Received: by 2002:a05:7300:6da2:b0:38d:d75:c300 with SMTP id 5a478bee46e88-38d0d75ce71mr18194384eec.32.1798343157650;
        Sat, 26 Dec 2026 19:45:57 -0800 (PST)
Received: from samniyama.tailbcd61.ts.net ([76.20.4.3])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3ca39f9asm11720626eec.19.2026.12.26.19.45.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 19:45:57 -0800 (PST)
From: Koral Ilgun <koralilgun@gmail.com>
To: Vladimir Oltean <vladimir.oltean@nxp.com>,
	UNGLinuxDriver@microchip.com,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Ioana Ciornei <ioana.ciornei@nxp.com>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>,
	netdev@vger.kernel.org,
	Koral Ilgun <koral.ilgun@adtran.com>
Subject: [PATCH net v2 0/8] net: mscc: ocelot: fix the offload of a bridged LAG
Date: Sat, 26 Dec 2026 19:45:45 -0800
Message-ID: <20261227034553.633508-1-koralilgun@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: Koral Ilgun <koral.ilgun@adtran.com>

This series fixes the offload of a bridge on top of a LAG of ocelot
ports. Patches 1 to 7 change ocelot_net.c, which only the VSC7514
switchdev driver (mscc_ocelot) builds. Patch 8 changes ocelot.c, the
switch library that felix, seville and ocelot_ext also use.

- Patch 1 stops the offload of the link of a LAG to another LAG. The
  outer LAG and a bridge above it work in software.
- Patch 2 refuses a bridge join of an offloaded LAG that holds a port of
  another switch, before either driver joins the bridge.
- Patch 3 walks all ports of a bridged LAG, passes a join error on, and
  undoes the join of the earlier ports when a later one fails.
- Patch 4 skips the lowers that do not offload the LAG, and passes the
  port and the LAG to ocelot_netdevice_prechangeupper() in the right
  order, so the bridge frees the hwdom of a LAG that leaves it.
- Patch 5 runs the LAG leave only for a port that offloads the LAG.
- Patch 6 finishes a bridge leave when VLAN filtering cannot be turned
  off, instead of keeping the bridge pointer of the port.
- Patch 7 fixes the test in ocelot_bridge_num_put().
- Patch 8 clears the bridge of a port whose bridge join fails.

The order matters. Patches 2, 3 and 4 change lines that the patch before
adds. Patch 3 needs patch 1, because the walk would otherwise join every
port of an inner LAG to the bridge of the outer LAG without an undo, and
patch 2, because the notifiers after ocelot now see the bridge join.
Patch 7 needs patches 3 to 5, because each one stops a bridge leave of a
port that did not join the bridge.

Stable: in a git apply check of the release tags v5.11 to v7.4, the
whole series applies from v5.19 on. Patch 2 calls
netif_get_port_parent_id(), which has that name since v6.17
(ffea11683461); before, the function is dev_get_port_parent_id(), so
patch 2 does not build there as it is, and patches 3 and 4 do not apply
without it. Patches 5 to 8 apply alone there, but patch 7 without
patches 3 to 5 lets ocelot_bridge_num_put() clear the bit of a bridge in
use or call clear_bit(-1). So before v6.17, patch 7 needs patches 2 to 5
and a backport of patch 2, which I can send. The fault of patch 2
becomes reachable only with patch 3, and its Fixes tag names an older
commit than those of patch 3, so a tree that takes patch 3 also gets
patch 2.

What a user sees:

- A LAG of ocelot ports inside another LAG keeps its offload, but the
  switch no longer forwards in hardware between it and the other ports
  of a bridge above the outer LAG (patch 1).
- A bridge join of an offloaded LAG with a port of another switch fails
  with "Cannot bridge an offloaded LAG with ports of another switch"
  (patch 2). This also hits a LAG whose other port would not offload
  it, because ocelot cannot tell. A port of another switch that joins
  the LAG after the LAG joined the bridge is not refused; ocelot gets no
  event for it, and has nothing to undo if its driver fails.
- A bridge join of a LAG that ocelot cannot offload fails with the
  error, as for a single ocelot port (patch 3). Before, the LAG joined
  without the offload.
- A port leaves the bridge also when VLAN filtering cannot be turned
  off, and the kernel logs "Failed to disable VLAN filtering" (patch 6).

v1 review: the Sashiko review of v1 found four faults on 2/6 and one on
1/6, and Paolo asked to address the four on 2/6. Patch 1 fixes the two
nested LAG findings. Patch 6 fixes the dropped error of the bridge
leave. Patch 2 fixes the later notifier that fails the join for the case
of a port of another switch. Another notifier after ocelot that fails
the CHANGEUPPER event of the bridge link still leaves the ocelot ports
joined, because __netdev_upper_dev_link() removes the link without an
unlink event. The order finding on v1 1/6 is fixed by the new order: the
skip of patch 4 comes after the walk fix of patch 3, and with the
argument order in the same patch.

Changes in v2:
- New patches 1, 2 and 6.
- v1 1/6 is now patch 4, after the walk fix, with the argument order
  from v1 4/6.
- v1 2/6 is now patch 3, and tests the lower with the new
  ocelot_netdevice_offloads_lag() of patch 2.
- v1 3/6 is now patch 5, with the bond test of the unoffload from
  v1 4/6. v1 4/6 is gone.
- v1 5/6 and 6/6 are patches 7 and 8, with the same code.
- Shorter changelogs; the order notes moved here.
- v1: https://lore.kernel.org/r/20261213194301.3216915-1-koralilgun@gmail.com

The separate patch "net: mscc: ocelot: allow a VLAN filtering change on
a port with a PVID" fixes ocelot_port_vlan_filtering(), which counts the
VLAN reclassify filter of the driver as a vlan modify rule since
36dd1141be70 ("net: mscc: ocelot: treat 802.1ad tagged traffic as
802.1Q-untagged"). It applies before or after this series, with the same
result. With it, the port of patch 6 can join a bridge with a default
PVID again once the tc rule is gone.

The bridge series that follows this one fixes a hwdom leak in the bridge
itself:

  [PATCH net v5] net: bridge: switchdev: fix the hwdom state of a port
  that stops the offload
  https://lore.kernel.org/r/20261212010142.3570196-1-koralilgun@gmail.com

v6 of that series drops its ocelot patch and follows after net applies
this series.

Tools: Claude Code (Anthropic) read the source, wrote the code and the
changelogs under my direction, and ran the W=1 builds, sparse,
checkpatch and the apply check on the stable tags. Three reviews by a
separate Claude model instance covered v2: two the code, and the third
the final changelogs, this letter and the separate patch. Their findings
led to the present form. I reviewed each patch.

Testing: none of the faults was triggered, and no fix ran on hardware. I
have no VSC7514 board. A Tested-by on a VSC7514 board would cover the
series; one on an LS1028A, T1040 or VSC7512 board covers patch 8.

Koral Ilgun (8):
  net: mscc: ocelot: do not offload the link of a LAG to another LAG
  net: mscc: ocelot: refuse to bridge a LAG with a port of another
    switch
  net: mscc: ocelot: walk all ports of a bridged LAG and pass on errors
  net: mscc: ocelot: skip the lowers of a LAG that do not offload it
  net: mscc: ocelot: leave a LAG only for a port that offloads it
  net: mscc: ocelot: leave the bridge if VLAN filtering stays on
  net: mscc: ocelot: free the number of a bridge that no port uses
  net: mscc: ocelot: clear the bridge of a port whose bridge join fails

 drivers/net/ethernet/mscc/ocelot.c     |  14 ++-
 drivers/net/ethernet/mscc/ocelot_net.c | 126 +++++++++++++++++++++----
 2 files changed, 121 insertions(+), 19 deletions(-)


base-commit: 38541e1876059ae879107224d2e9e86d11bb7504
-- 
2.43.0

