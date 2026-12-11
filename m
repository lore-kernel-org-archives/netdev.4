Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=18.194.254.142
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796976761;
	b=lvKDzJOfs9lidSfUMgSyfQL//AnFdQalsOoKvmOLcUFaDs+k0v3BRNHgdfCYmXD/T5PW
	 QlK366xOTFG6KAlu6+5aUgCg1UudRsgp9YwDmJ8M+SYdvEIZ19H5n49VLmv1f3Y3Hw4gU
	 RH8lWKLJx5qQ0G29xSvUnv2DrNuuHCOwy2fdA+vQlAW9uNsPGL/DUf/sx2UOQV4wmtGiL
	 xx97ZREKhb2cy3OniFmRl0SuJCzFchU7Tl/yt8R9y4+eVa8b2SB2i8iaswu3i/dZXsDLK
	 7fW/3cUeDZCzWbwX53M4xXYqqpFmCjrh//FX22D0Wx2snjRnheGQ9O6ZiS04cW1Wkcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796976761;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=eX0iAwhMFwP84Etm0iJTPELJPhW0njh+qCzHt5pARRA=;
	b=LLaB9UusjrLqm3Ttv6Lvhb+1aTEqQe3+tlVITU5oZ1PnvXqt/+/0SSG9udtdBvZeKxNb
	 fEe2aBe4AFOjmQRX4ndztAQCGOlKzWQ00SlguIavfnNiFt8w/bgj85ezB00CfW6or4zYq
	 ow2il9nf+7dClhRhofhVnurlYUDNKPj932HyU1SF0Wk6TwdLhYdBbK2uZHxGi7JFGEEIf
	 yTs0DwIguiUhEFvpdQt3rtZ2GCX3bCAikfqeAaoh2dmg6uDbioGPLs3CW6aCKDqtYJfxW
	 /vH38FrMf2lJ14OwXV2/aorx9rje7pC/9HDVi/sFBBcF7BOsgLUplfH8pcYstFGhUhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=net-swift.com;
	spf=pass smtp.mailfrom=net-swift.com;
	arc=none smtp.remote-ip=18.194.254.142
Received: from smtpbgeu2.qq.com (smtpbgeu2.qq.com [18.194.254.142])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6C3E606A329
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 08:12:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6C3E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=net-swift.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=net-swift.com
X-QQ-mid: zesmtpsz7t1796976711t634a4851
X-QQ-Originating-IP: lgKYRp94AVkcoAo5g0taZOEHEYOg+drVKXKYNIIp+zI=
Received: from localhost.localdomain ( [115.204.248.63])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Fri, 11 Dec 2026 16:11:49 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 12015831606148691880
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
Subject: [PATCH net-next v3 0/3] net: wangxun: improve statistics support
Date: Fri, 11 Dec 2026 16:11:26 +0800
Message-Id: <20261211081129.31638-1-mengyuanlou@net-swift.com>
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
Feedback-ID: zesmtpsz:net-swift.com:qybglogicsvrgz:qybglogicsvrgz5b-1
X-QQ-XMAILINFO: MZfDsubgptlmjDlrxU4rI/7wKxe7eoVl/v1SAY5XasdBx4zMNTGovWpN
	uS9WwdzHzvqbRRTFpZRzWPTFD+LIjKZngltBuPEPDrgSxFVH+1RPX8D6y+pzb7OoM233Dlr
	rw+ELLbmlRGmEjO/XfrdZ+6t36+55944ipBhEUqOxc1YNf6zTKKp3pF7g9waGnN/qmlYiwo
	Jz5PoH2Q085SSNBRMCzPWeBTkMOPSoOkOy42VvoNzMJXgsJZGhECR7SEMQhb51NEN7pK0S2
	gstl+0hDcDyw+Y4ifcD8TcmmavFWSYaiRfWZO7AG5pWxwSpcU3KP3RQNc2xNPwpkwyyKNc5
	yQYtJ36xpT/5lpINg7uc0OTS5xvEMdolMgoYrOiIVMPGTaiA0EZhl921Lx9Sm/bffJQztA0
	39p7E9XE4YTJNxouFNuIPvlX9khZ5TGwRYxGSF9Mw02WtulC3GHTAvoff/Nt0sh/Ieuoeav
	uCXfcSu8BMQOHCxutH4YkFL+BYh1Ss1VkVe7xr4QFKKW/c2yZWVyxNDyFE+qYp+nmL/1lXr
	bfvW0WuS+bsEmJaVS69dx9c065lmuaobcj9pWfR2/K27RUYTS9jDqvmsaTYBJxntQ54YDPb
	f/NgL9db9rJdQaPRND1gqvZV65vRMhuRb5Yg54vjyvIaQ0I95EAXFQ7eK/kddYFP5V0m30z
	FRHCWseRs5ezg5F7Ofs3tTN9z1vyr763vRx6LyIIQr2h6m5KlMlBMqXAQkOgspEtFt8nNS9
	cy6yW4OfItQP3ZhULBdz+9wyyD4sb9XkdOhTKJhpxxwBGia4OQLjF9rxejcSIAZH3HkLNII
	xMRESbMPQXFl4zZ/n06d0Fjm/XsFX7vvgn0VgDUeaXPdFMKWIRPSSuZLxCWzYJ0V9OxNyFN
	DdSvri9+y4205B0e+5n+z91fx/OoMPdKp0v9vlinXJrYGH0lg1fQnTMvIlDErp83QOEjkiv
	cuAcn2VDUta0xS+6k5yOFfPJy74oGOoUd77MBPkDSVmjjP9CqhgEEiHPbgoI6CoY+c+FNSn
	00Cj28TaDJlaJSo3gsgDCCkHQ54OceD2EfymH/FStec2MuQCSzWKlxPDwuZ7MMfObL9yHuM
	VN2HwyrZbHUI03h0jTqTFlVSlDMV9rRtlZ4Pwn6ugfaxayzkpytgX7G1TW3sSolPo0WH5ow
	Olq5VclSoPuD+p26jD1/D1dOkA==
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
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

Changes in v3:
- Rebase on current net-next. The PF/VF role fix is no longer part of
  the series; it is upstream as commit cfb957f31984 ("net: libwx:
  determine the device role without pci_dev::is_virtfn"), and the
  three remaining patches apply on top of it.
- Sample num_rx_queues and num_tx_queues under hw_stats_lock in
  wx_get_stats64(), so that a queue count cannot be paired with base
  values from a later reconfiguration.
- Count the stop in wx_maybe_stop_tx() before the reprieve re-check,
  so that a queue-full pause which is immediately restarted still has
  its stop counted. tx-stop is defined as queue-full pauses in
  Documentation/netlink/specs/netdev.yaml, so the tx hang stop is
  deliberately not counted and tx-wake may exceed tx-stop for that
  queue; the commit message says why.
- Count the page pool refill failure in the rx-alloc-fail attribute as
  well, instead of only the failed skb allocations. The refill path runs
  from ndo_open() as well as from NAPI, so the counter is updated with
  the irqsave variant of the u64_stats helpers, and the napi_syncp
  comment names that writer.
- Leave the register sweep inside hw_stats_lock in wx_update_stats().
  The sweep is read-and-clear and can run concurrently from the
  service task, ethtool -S and ndo_get_stats64, so it still needs
  serialization; it takes no sleeping lock and performs no allocation.
- Spell out why rdmdrop is not reported as rx-hw-drop-overruns.
- Keep the seqcount initialization in the queue stats patch, and explain
  in the commit message why no Fixes: tag is added.

Link to v2:
https://lore.kernel.org/netdev/20261130083407.78429-1-mengyuanlou@net-swift.com/

Link to v1:
https://lore.kernel.org/netdev/20260731074958.19333-1-mengyuanlou@net-swift.com/

Mengyuan Lou (3):
  net: libwx: preserve queue stats across reconfiguration
  net: wangxun: expose queue stats via netdev-genl
  net: wangxun: expose VF stats through ndo_get_stats64

 .../net/ethernet/wangxun/libwx/wx_ethtool.c   |  19 +-
 drivers/net/ethernet/wangxun/libwx/wx_hw.c    |  72 ++---
 drivers/net/ethernet/wangxun/libwx/wx_lib.c   | 258 ++++++++++++++----
 drivers/net/ethernet/wangxun/libwx/wx_lib.h   |   1 +
 drivers/net/ethernet/wangxun/libwx/wx_type.h  |  85 +++++-
 drivers/net/ethernet/wangxun/ngbe/ngbe_main.c |   1 +
 .../net/ethernet/wangxun/ngbevf/ngbevf_main.c |   2 +
 .../net/ethernet/wangxun/txgbe/txgbe_main.c   |   1 +
 .../ethernet/wangxun/txgbevf/txgbevf_main.c   |   2 +
 9 files changed, 345 insertions(+), 96 deletions(-)

