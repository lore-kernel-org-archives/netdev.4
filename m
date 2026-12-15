Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.62
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797314833;
	b=TRZGHbk/8vOT1VbODw/BHTJH6B3m9dtM5hon6dX+6zsnUkiGRNez69gysWLuDzzVkxGX
	 1ONDMFt6pxmhBy6Ri0cG5jx2bE7bK5BnDqeR41vDucCz8SQvZDW4/RexKyl3+go+NjjBw
	 pGS0WkDh3KQblbM9QB9VZczNXyWwIUdCreTESos8AKm/crJwvg5qvmLacERuhPAYiEn/e
	 G8CvvF6n3fjQLo1B5Opx2JxyYbJIETenTV5BhkEy+IwLY7Teia5EDra3JUZ2FEAtorBqW
	 48Kuh4gTAPes9DYcqMzLn0Qn5XOa61aOMSYiGWeHpTVf/TuyRuoz/ZRzp2bCr/g4OPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797314833;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer;
	bh=FklEl0hbFI+KdHs+5tdEpnBDtiFO66Hd0IT2+LeZJQ4=;
	b=BNRqDn7PQxFcpUrJoQQUendKc2p3+hBr42nku8KiekqPS571RClEXsg0LCRt7DnRhBLU
	 7lXChAkGZ/jYNAqDEiF8NEwOCLDEM6gJSGpV6S93IbKjbQT1m0Btea2IfxdE3wxuOihr7
	 RsIYbeyk3A1JJR4PfONM9+fvsadrX0919MR22B4QYxNvDUQZYHKvOhtMZZCKlDFk+nrId
	 EON7elD/BWXdGzEcy2NkKPCUeUNs1VpZdI/UATHjTmTD9Bgr9htbzoemss9OhE0TbBxBU
	 fr4LDwv7/FXRj4geCkOCsyx7SVGmIm9nuTfxxaw3i2qLi+dKsd0KH1u+Z147d9FwSmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=sHK32yvA;
	arc=none smtp.remote-ip=91.218.175.62
Received: from mta0.migadu.com (out-62.mta0.migadu.com [91.218.175.62])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D90AF606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 06:07:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D90AF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=sHK32yvA
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=1UeVnzCM45U5UZ6YLFwU3DuRaO2GZkJefS4d6nSfuzM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797314829; v=1; x=1797919629;
 b=sHK32yvAiDd42KyWw4b8xE4w7ZYDwa3fVw9AxOdeH5Vghg4YRmEEHRjelVHDTyAH5x36Few2
 SsWm4R0eC4WbCFNpBnO0oX8v635RL8aMqPpbfLS+gRAJtLt22/lNQE8jL+sv2a2EGDI5l53r9FH
 IxAWHXMcFEiEVc86WPG0Hong=
X-Envelope-To: netdev@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 128ed5c61acfb77b;
	Tue, 15 Dec 2026 06:07:09 +0000
X-Mizu-Trace-ID: 128ed5c61acfb77b
X-Migadu-Flow: FLOW_OUT
From: Hangbin Liu <hangbin.liu@linux.dev>
Subject: [PATCH net-next 0/3] bonding: fix ignore_updelay for
 balance-rr/broadcast and update selftests
Date: Tue, 15 Dec 2026 14:06:38 +0800
Message-Id: <20261215-bond_balance_rr-v1-0-9a19f8aedac3@kylinos.cn>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWM0QqDMAwAf0XyvEJSQXC/Moa0NWrGiCOtQxD/f
 d32eBx3B2Q24QzX5gDjt2RZtQJdGkhL0JmdjJXBo+/IY+viquMQwzNo4sHM0YSE2PXUxxZq9TK
 eZP8db6BcnPJe4P43eYsPTuU7hPP8AEHZVEJ9AAAA
X-Change-ID: 20261203-bond_balance_rr-1f01006919b3
To: Jay Vosburgh <jv@jvosburgh.net>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Willem de Bruijn <willemb@google.com>, 
 Paolo Abeni <pabeni@redhat.com>, 
 Jonathan Toppins <jon.toppins+linux@gmail.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: Hangbin Liu <hangbin.liu@linux.dev>, 
 Jay Vosburgh <jay.vosburgh@canonical.com>, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 Hangbin Liu <hangbin.liu@linux.dev>
X-Mailer: b4 0.16.0

When a bonding interface has no active links, bonding.rst 13.1 says
the first link that comes up must be reused immediately even if
updelay is set. For active-backup this is implemented with
curr_active_slave; other modes were switched to usable_slaves by
f8a65ab2f3ff ("bonding: fix link recovery in mode 2 when updelay is
nonzero").

balance-rr never builds usable_slaves (bond_update_slave_arr() is
only called for xmit-hash modes), and broadcast discards the array
in bond_set_slave_arr() after 45fc134bcfad. In both modes
ignore_updelay stayed false forever, so a bond with no active links
had to wait the full updelay before recovering.

Use curr_active_slave for those two modes as well, same as
active-backup. Modes that maintain usable_slaves are unchanged.

The issue is discovered by Sashiko when review other patches. The fix
could be verified with the updated selftest.

Before the fix:
  TEST: mode (0) bond recovery updelay 2000                           [FAIL]
   No connectivity
  TEST: mode (0) bond recovery updelay 5000                           [FAIL]
   No connectivity
  TEST: mode (0) bond recovery updelay 10000                          [FAIL]
   No connectivity

  TEST: mode (3) bond recovery updelay 5000                           [FAIL]
   No connectivity
  TEST: mode (3) bond recovery updelay 10000                          [FAIL]
   No connectivity

After the fix:
  TEST: mode (0) bond recovery updelay 500                            [ OK ]
  TEST: mode (0) bond recovery updelay 1000                           [ OK ]
  TEST: mode (0) bond recovery updelay 2000                           [ OK ]
  TEST: mode (0) bond recovery updelay 5000                           [ OK ]
  TEST: mode (0) bond recovery updelay 10000                          [ OK ]

Note:
1. In default modes 5 and 6, enslaving links that are still waiting for
   updelay can build an empty usable_slaves array. This is not related
   to this patch and should be fixed separately.

Signed-off-by: Hangbin Liu <liuhangbin@kylinos.cn>
---
Hangbin Liu (3):
      bonding: use curr_active_slave for ignore updelay if available
      selftests: bonding: test recovery updelay for all bonding modes
      selftests: bonding: add tests to verify updelay is honored

 drivers/net/bonding/bond_main.c                    |  4 +-
 .../testing/selftests/drivers/net/bonding/Makefile |  3 +-
 .../selftests/drivers/net/bonding/lag_lib.sh       | 49 +++++++++++++++++++++-
 .../drivers/net/bonding/mode-2-recovery-updelay.sh | 45 --------------------
 ...e-1-recovery-updelay.sh => recovery-updelay.sh} | 21 ++++------
 5 files changed, 61 insertions(+), 61 deletions(-)
---
base-commit: 7a02f53f22e1a15e214072636238e042583d0d89
change-id: 20261203-bond_balance_rr-1f01006919b3

Best regards,
--  
Hangbin Liu <liuhangbin@kylinos.cn>

