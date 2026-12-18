Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.204.34.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576446;
	b=0CEwLWDi9JAJhldG4SusLi8trZLoUhWEhHkvBJN10hzNlqFjkfy+TWmpAU9kmdujh309
	 L1DTROHDB/34uJp63iloS41dORgwvWeY/594C26Ec0+iVnKIG/P4PtonqZf780f0OUtP/
	 mSMUhkSXdbIQZpnGlRjGbxadmCS5m+VZ9jpBs9tPNZMsd9rWbcJUlXarB/ra77qNiNz1w
	 KRZ3ocYps8SUMTa9Sf4npQPVrzxtETKZh42wWoG7pie9BsaWggSEWzh0V9mp5V+btR3nK
	 qbvFkJgRlli6D5bBNmlxE+pWFeEpK0RX4hSpg2Xux4ZcUruEFO5c6Ey+SMrx9uxd8kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576446;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=O3VnNMR9IruX9ARc5vYMRGL8tWyqUxWFzl+Lh3qdUu0=;
	b=hNPLSUH7aMT34r05BIVbZRr7nh8td0zVTkwqJQkrHtVhLss8KHQNlxx/BSPeXWIc6Xp9
	 +eFdDpJjA/tV9mKf0medeEadM0ehl77YCQ+WIlPYpIHbYsHtzuPR8phkigepUAXO+ByxX
	 N2nXYQhruci4Cb6Xq7DUPEMmLSdQg2nfu/l8CfBjRLXLQhvIAx7udPGfPl8leGe70Gx+D
	 M6LSPJ3Ff6nATO28O4R5GEG4n3xrigFdhjCKTI2KoHUWrtUCr4cWD5GN1NtkUte8V7KSm
	 +qZyItk1iPJfJITFIfnaUmXIEtK7EvOj76CvDOafpI01B+w03GdV+7V30Pn4xtV0gbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=net-swift.com;
	spf=pass smtp.mailfrom=net-swift.com;
	arc=none smtp.remote-ip=54.204.34.130
Received: from smtpbguseast2.qq.com (smtpbguseast2.qq.com [54.204.34.130])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43C5D606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 06:47:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43C5D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=net-swift.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=net-swift.com
X-QQ-mid: esmtpsz10t1797576391tf628fa29
X-QQ-Originating-IP: ycqhEIv7idULHnqZysmaunv/h8lGxUrBPZk4n0RDcmg=
Received: from localhost.localdomain ( [115.194.178.82])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Fri, 18 Dec 2026 14:46:29 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 3310264717402171703
EX-QQ-RecipientCnt: 11
From: Mengyuan Lou <mengyuanlou@net-swift.com>
To: netdev@vger.kernel.org
Cc: Jiawen Wu <jiawenwu@trustnetic.com>,
	Mengyuan Lou <mengyuanlou@net-swift.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	duanqiangwen@net-swift.com,
	linglingzhang@net-swift.com
Subject: [PATCH net-next v4 0/3] net: wangxun: improve statistics support
Date: Fri, 18 Dec 2026 14:46:20 +0800
Message-Id: <20261218064623.7307-1-mengyuanlou@net-swift.com>
X-Mailer: git-send-email 2.30.1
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
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpsz:net-swift.com:qybglogicsvrgz:qybglogicsvrgz5b-1
X-QQ-XMAILINFO: MCg5+ArSTX6cBQQTsKAo4a9kPEkLTJXfRYmgymQjdXikfqmswytnJV6K
	mBqVtaVt0C+HRLZqTXC+7BXGYCiylGd4rfrUAFG+0uz1pOssIesRu/ylTiafIhh1QB52JZp
	LDs32JrNrGvFfB3/BycrlB21A3OBRbooLnkv/IVmB8RGcJnhBYj2aUfZcDINxLtq5o6yMoj
	w0h9LYubxsB16LSbs2XKJl7HgmHFXbgzomPeKpVCGkbfn/l4xFEVFITlraUDsHzVvWMMPb6
	4n5Q3mLgDuzEydfXTZrjH6JDz1rIy1Hpoea1e+cLmihbCqeXaTEiv6pUV2okNhfBZ+8Ed0y
	dCkWxeLyxmsgblQcKruV+xWAkcydyK/WykM8k/i2ESIIOec3191r7hjrh6nrYi1q1JbLrL3
	8dS6h1/F29UyDOhtG0ST1RKiFA1e4ywlIR0VbQas2O6TL9HVqdK+PcVH5tYKBhFdOQ25Ra2
	XNJOlb3NL7OBWWdCPInJzmBJahA9Bvz6jO7YAOM+PIJTcdj1DITgcVS/9x0mGSUoooh41mb
	H2HaqY4lcuKxYwvmPQE1KsLORcFU0IVupUXSkl/lJWh9EdFm1Q9MDj9zDfGSk0HWzGpFxWK
	FnkjNMB9EIWHLz+o4MbHZdru7zgpPAsr6CsooGWX8qbNWg2AhR62mukvxj3eR5lSh7ftqKs
	RHP+IrOAy9qL2AdmVFORpvGnrYzudFUeCteaAWeXXF1uG2fKvuXkeugpBSQ5LzNfRGkLnMm
	nkCAYLfs1MsGT4/5S24av0EK5ygLx8rSKM5U70SftQZNcqniJ1E0MWVmDgXhqZh3n6KvGw6
	C40YyiRMtcU2Vh8coNo6IdEHMySsV6GF2UyidIRa5Gpr2bKO36172V6N94ez2B6bnzUeJRf
	nR5kXcJCOpVLggeXDa4RdlI6WHWciMaGTnzGkSEygfp9qYzebu2FgeBKYYeOHAo9QgybJln
	MUQgmJr5ZkroqI5RG7xkWoZf9sx+zLuo1XCCng9ihSfGJkdjTeZe4mHmASCPAF7YqRGLIBd
	/TjKqjqf+CW7OZCAWpDC4GqvuU/SdqoFDBQZE5AzFr0fDs957Olj+xWcrn29VgsfisGcaJR
	g==
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
X-QQ-RECHKSPAM: 0

This series improves statistics support for the Wangxun drivers.

The legacy counters are aggregated from the queue rings, so they lose
their history whenever a queue vector is freed: an ethtool -L channel
change, enabling or disabling SR-IOV VFs, or a suspend/resume cycle on
ngbe and on the VF drivers, all of which tear down and rebuild the
queue vectors. The VF drivers neither expose per-queue statistics
through netdev-genl nor provide ndo_get_stats64(), so ip -s link
reports zero counters for them.

Patch 1 keeps the per-ring counters in qstats_base_* accumulators when a
queue vector is torn down. Folding a ring and clearing its pointer happen
under hw_stats_lock, and every read that pairs the rings with the base
values takes the same lock: wx_get_stats64() and wx_update_stats() hold it
across their ring walk and their queue count samples, and
wx_get_base_stats() takes it for the base reads. A snapshot therefore
cannot mix a ring with its retained value, count a ring twice, or pair an
old queue count with base values from a later reconfiguration. The
software aggregates are refreshed on every update, but the hardware
register reads are skipped while the device is down or resetting, so
retained values stay visible through ethtool -S after queue teardown.

Patch 2 implements netdev_stat_ops in libwx and registers them for ngbe,
ngbevf, txgbe and txgbevf. The per-queue callbacks report the live rings;
get_base_stats() reports the counters retained by patch 1, so netdev-genl
totals keep including the traffic of queues that no longer exist, and a
plain sum over the current queues no longer adds up to them.

Patch 3 registers ndo_get_stats64() for ngbevf and txgbevf. A VF must not
read the PF-only statistics registers: they sit in the PF register block
where an access from a VF hangs the system, as commit 694de316f607
("net: libwx: fix VF illegal register access") records for WX_CFG_PORT_ST,
so wx_update_stats() skips them for a VF. The drivers record the role in
wx->is_vf, which the VF drivers set before the hardware is touched; that
field is upstream as commit cfb957f31984 ("net: libwx: determine the
device role without pci_dev::is_virtfn").

Testing:

tools/testing/selftests/drivers/net/stats.py, run with NETIF set to the
interface under test. All four interfaces are on the same host, with the
VFs enabled through SR-IOV on it:

  enp6s0f0   (ngbe)     pass: 6, fail: 1, skip: 2
  enp4s0f0   (txgbe)    pass: 6, fail: 1, skip: 2
  enp6s0f0v0 (ngbevf)   pass: 4, fail: 1, skip: 4
  enp4s0f0v2 (txgbevf)  pass: 4, fail: 1, skip: 4

The skipped subtests are pause (VFs only), the two FEC subtests (all
four) and check_down_ts_stats (VFs only), features the devices do not
support.

Both failures are unrelated to this series:

 - On the PFs, check_down_ts_stats fails with KeyError: 'tx-pkts'.
   wx_get_ptp_stats() fills the timestamping statistics only while
   wx->ptp_clock is set, and ndo_stop() clears it through wx_ptp_stop(),
   so the statistics disappear while the interface is down. This is a
   separate driver bug, not a regression from this series.

 - On the VFs, procfs_downup_hammer fails when it queries the channel
   counts: the VF ethtool ops do not implement get_channels/set_channels,
   since ethtool -L is not supported on a VF, so the subtest cannot run
   there.

Every other subtest, including qstat_by_ifindex, pkt_byte_sum,
check_down and procfs_hammer, passes on all four interfaces.

Changes in v4:
- Convert the per-ring counters to u64_stats_t and update them with
  u64_stats_add() and u64_stats_inc(). The snapshot helpers copy the
  counter blocks with u64_stats_copy() and read the fields with
  u64_stats_read(), so the 64-bit snapshot no longer depends on how the
  compiler lowers a struct assignment.
- Fold a ring into the qstats_base_* accumulators through a new
  wx_qstats_base_add() helper that does the add in u64, instead of
  u64_stats_add(), whose argument is an unsigned long. On 32-bit that
  truncated the 64-bit ring counts to 32 bits.
- Read the aggregate counters in wx_get_ethtool_stats() under
  hw_stats_lock, since every wx_update_stats() caller rewrites them
  under the same lock and the u64 stores are not atomic on 32-bit.
- Reword the No Fixes: note in the queue stats patch: the seqcount
  initialization could be split out as a fix for 3c47e8ae113a, and the
  patch now says that, instead of claiming it cannot be separated.

Link to v3:
https://lore.kernel.org/netdev/20261211081129.31638-1-mengyuanlou@net-swift.com/

Link to v2:
https://lore.kernel.org/netdev/20261130083407.78429-1-mengyuanlou@net-swift.com/

Link to v1:
https://lore.kernel.org/netdev/20260731074958.19333-1-mengyuanlou@net-swift.com/

Mengyuan Lou (3):
  net: libwx: preserve queue stats across reconfiguration
  net: wangxun: expose queue stats via netdev-genl
  net: wangxun: expose VF stats through ndo_get_stats64

 .../net/ethernet/wangxun/libwx/wx_ethtool.c   |  25 +-
 drivers/net/ethernet/wangxun/libwx/wx_hw.c    |  82 ++---
 drivers/net/ethernet/wangxun/libwx/wx_lib.c   | 289 ++++++++++++++----
 drivers/net/ethernet/wangxun/libwx/wx_lib.h   |   1 +
 drivers/net/ethernet/wangxun/libwx/wx_type.h  | 121 +++++++-
 drivers/net/ethernet/wangxun/ngbe/ngbe_main.c |   1 +
 .../net/ethernet/wangxun/ngbevf/ngbevf_main.c |   2 +
 .../net/ethernet/wangxun/txgbe/txgbe_main.c   |   1 +
 .../ethernet/wangxun/txgbevf/txgbevf_main.c   |   2 +
 9 files changed, 410 insertions(+), 114 deletions(-)


