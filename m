Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797378099;
	b=0BY4NONq18FpW/23/lPppDcNQ5i7Eur90JnvvidtUVPzwQA1KGMBQpTJ2DqZb/hn8kFu
	 5QtDv8CmLXVt4KZBHIfn5R2ynAxlbEDEndO8Ekr2M8wleoRShb4IfDtyyRcWedynfk4sj
	 DYPTpPeDkmOCTs98pcHGDZ1QDMSWzzcAa/T1VFpEqN0fxxsX2j7yekQw551M3zX3xhqzw
	 LCvkpZRdm4vCvSDlToh4Y3tywqrvjXJqG4NGtlJ3c52kprDA2HFU25+XiiprXxlpantws
	 WLcoehBzIf7VrC4QUADOzsxYRjstlN+rlm/02ErhiAn1jWbSeSyjVbTPRvPCuP6wR+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378099;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=PjTXAp7obHCeuFeLORlTglxOX8Z2ij59pLfLUO8ip1Y=;
	b=cE/vEUQgYp5uI64bj53hx0PVdty27OvPLQZCbAn1tCDnVeN5JzqtOzVUN5D3l3AcBVd1
	 NavjVAbdrUajlvlFdBwnvVvIHVGG1wNVFZOD23rUblCpp2MP8cOrF7WDbulMBS8MYotdP
	 SdVabxQFLWSMN6EirCkK9ntC+7VJZWyFl7DxdnPDJXO8S+Ju4hpcvY8QjEtSsbw8AW/zj
	 fMnxxIpBju4fhkMhIJA/UUiT6RPApYeWS9c14p9aDA8IAfn1rhyi+i61KsjfgzQb0CDz4
	 BOEHxhtD0crcD+uE/xocpPrlXYNtK+Rc8RMm4yQu5zkFzof3QpLdiS+40enn4eIiCSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="PHG/tS2m";
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 615D3606A331
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 23:41:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 615D3606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PHG/tS2m
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-94c3441515fso150558585a.0
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 15:41:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797378098; x=1797982898; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PjTXAp7obHCeuFeLORlTglxOX8Z2ij59pLfLUO8ip1Y=;
        b=PHG/tS2mD+rLXH9VlbwiE6qdlizyquWRUEJQPAPcn9JA7WRrhkMUlaCj31YvhncGKn
         x5+3O5UCgESWfEq2KHwukA81jJwJjgysKpbNVzZMdHneW1zRyBSIyC1LAMsQPg73eyOi
         YpCO0FL1+V7Xm1iRRPAqT4ynq4xba1b+RI1lpel9dXC592CvXUnOKCN48mHwmfQfN6EF
         qYtMkYseuaLuWiaH3toAihneP5JwGOhdckz+J5GnoAs2CK6BRdOXVN+t0WY3hc0sEp3y
         So8EocjcAhOisjXhC6f9/0gNRR+/6/JQENJsZrZSeiP8V4c3gOGfU0iKob2EiVYaUZG/
         dEvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378098; x=1797982898;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PjTXAp7obHCeuFeLORlTglxOX8Z2ij59pLfLUO8ip1Y=;
        b=IPZuIXuFSFpBmJSkDijerPXRrzTKjTQvzQ7oLBe6OspyigODGrmVu2f4mcu37whfg+
         Fxh1tHT+ZiqjgSveD5cxGtYlwc7etKVVUMQQklg0WTYACDdaMef/uzq2qFM2lyz00HpX
         bc0qNPTPhKk7bRSzZDC952huyY/IyLFXgvCf2/1G+/spAhJuvNyo350Pcp5lQVwTII6V
         9LXCuNXDj4H9t9pBXJuE59y94vtganT+Z6FpvJ0kDLD2UOiJy1kM0OoGRUAqbZ+K2XPC
         qMzycSkfQYuift23bM+JUiuEOuvMXwZtH9x/JYm3kG9VloHY8azMu7CYUWL7qC47c0fy
         7qjA==
X-Gm-Message-State: AB4q+uEKuXLzy6Ib39kLmRKK7Ee7+0efHkxFZak0CeEiD1iVHMrez1el
	hKEVBHz/ILyjLw0OBcRZgpLDriKjcabVz0okwzNx4nROuEqM1wNs3jX+Tl4WyQ==
X-Gm-Gg: AZFdTZdt2Yo2VMU9aSanqyvNZ5jCq021d6TZmrKP1LB+JkM71TpV/0o2OWOGOnGWFef
	iMHUt+pFp6yWkvTSVzqJMPwASssOLCGp5JR7qo/AkTSPLHFlp6+T7jDaV2vuUFaouBwAfJwZOsr
	u4FdmwgL4oKFhn1ErLzSBkwEoJ8TftZud9W+fdp2BEe1jFG95p4RshsI0TvzDQiU/g+M6S4bQyh
	bZavP5kjjnxpoZCJcv1lsU238oULT+YH6aqFz+YCZTxKaMuDQRKAK7PNggsxOA1+lDCxO868qWa
	78G4nXzTlL6YBb3w2pdBFuZVlFtVM0jPwpvCeCF5WcyMNT9C7+Wj90Wz6oR+rru+KwlTmVFP+AV
	0RLecqCuZ6IvYAiQOYFaxfC9I4Lrl/fRj7XGtSBewIK0mJz0L93sw+7ohfVodwKZp80oAIc3c9Q
	OXkswiP038Er/YoaYM9nDoXXoIIGkXxDHgrTrbWOYDl1ZTHrM1wzhRSENOpYRsL3IdpnO1K4bnl
	VQUyjRUyZlhlWPmn9l0raxdtvjyAnp4Q2kEBeJV/vd5IDIRJ7i/sD5VJAkt+or0puzTn39WfFnH
	lEqeO8Kd2iopSjqa3j0OWPk+Xg==
X-Received: by 2002:a05:620a:17a6:b0:949:a6b9:25e7 with SMTP id af79cd13be357-94d8463fab3mr32729385a.38.1797378098354;
        Tue, 15 Dec 2026 15:41:38 -0800 (PST)
Received: from localhost ([2a03:2880:31ff:2::])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3ec831efsm58450385a.33.2026.12.15.15.41.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:41:37 -0800 (PST)
From: Mohsin Bashir <mohsin.bashr@gmail.com>
To: netdev@vger.kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	shuah@kernel.org,
	juanlu@fastmail.com,
	bobbyeshleman@meta.com,
	dw@davidwei.uk,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v3 00/11] selftests: drv-net: Test tc-flower police offload
Date: Tue, 15 Dec 2026 15:41:25 -0800
Message-ID: <20261215234136.574254-1-mohsin.bashr@gmail.com>
X-Mailer: git-send-email 2.53.1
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

From: Mohsin Bashir <hmohsin@meta.com>

At Meta, we intend to use tc-flower ingress rate limiting to limit the
ingress rate of containers. Each container has its own IPv6 address,
and a tc-flower rule on that destination address with a police action
limits the traffic the NIC delivers to it. This series adds
tc_flower_police.py, a drv-net test that covers this use case on any
device that offloads it. The existing police tests either need a switch
topology, only cover the software action, or are tied to a single
driver.

Patch 1 extends Iperf3Runner to send UDP at a given rate and read the
results on the receiver. Patches 2-8 cover the offload itself, and the
last 3 patches check that policing keeps working across channel and ring
changes and a link flap, and next to ntuple steering and RSS contexts.

A device that does not offload a rule or a configuration the test needs
is reported as an expected failure. Missing prerequisites outside the
device, such as the environment or tc support, still skip.

The series was tested on mlx5 (ConnectX-7) in switchdev mode. mlx5 does
not offload peakrate and overhead and has no ntuple filters in
switchdev mode, so those tests XFAIL. police_no_leak skips because the
device accepts all 1025 rules.

# TAP version 13
# 1..22
# ok 1 tc_flower_police.offload_flags
# ok 2 tc_flower_police.police_no_leak # SKIP Device accepted all 1025 rules, cannot fill it
# # Unpoliced UDP rate 200 Mbit/s
# ok 3 tc_flower_police.link_baseline
# ok 4 tc_flower_police.police_rate
# ok 5 tc_flower_police.police_isolation
# ok 6 tc_flower_police.police_dst_prefix
# ok 7 tc_flower_police.police_params.exceed_pipe
# ok 8 tc_flower_police.police_params.peakrate # XFAIL Police parameter not offloaded: Error: mlx5_core: Offload not supported when peakrate/avrate/overhead is configured.
# ok 9 tc_flower_police.police_params.overhead # XFAIL Police parameter not offloaded: Error: mlx5_core: Offload not supported when peakrate/avrate/overhead is configured.
# ok 10 tc_flower_police.police_params.pkts_rate
# ok 11 tc_flower_police.police_independent
# ok 12 tc_flower_police.police_shared_action
# ok 13 tc_flower_police.police_priority.slow_first
# ok 14 tc_flower_police.police_priority.fast_first
# ok 15 tc_flower_police.police_delete
# ok 16 tc_flower_police.police_channels
# ok 17 tc_flower_police.police_ring_size
# ok 18 tc_flower_police.police_with_ntuple.ntuple_first # XFAIL Device does not support ntuple-filters
# ok 19 tc_flower_police.police_with_ntuple.police_first # XFAIL Device does not support ntuple-filters
# ok 20 tc_flower_police.police_rss_ctx # XFAIL Device does not support ntuple-filters
# ok 21 tc_flower_police.police_link_flap
# ok 22 tc_flower_police.police_add_while_down
# # Totals: pass:16 fail:0 xfail:5 xpass:0 skip:1 error:0
ok 1 selftests: drivers/net/hw: tc_flower_police.py

Changes in v3:
- Report XFAIL instead of SKIP when the device does not offload a rule
  or refuses a configuration change, following the netdev preference
  for HW tests.
- Patch 2: Build the control rules before adding clsact.
- Patch 3: Drop -force from the refill, so both fills stop at the first
  refused rule, and print tc's error. Explain the 1025 rule limit.
  Reword the commit message to say which leaks the test catches and why
  it waits for police actions to be freed.
- Patch 4: Drop the explicit port and iperf3 check, as Iperf3Runner
  already does both.
- Patch 6: Skip if tc cannot add the action in software. Add
  _xfail_rejected() and keep tc's error in its messages.
- Patch 9: Restore the channel count and ring size only after a
  successful change.
- Patch 10: Turn ntuple-filters on with set_ethtool_feat(). Move the
  channel count change to _require_channels(), and restore it only
  after a successful change.
- Patch 11: Use a udp6 ntuple rule as in patch 10, since some drivers
  do not take ip6 rules with an RSS context.

v2: https://lore.kernel.org/netdev/20261207053305.1619757-1-mohsin.bashr@gmail.com/
v1: https://lore.kernel.org/netdev/20261204000521.3396802-1-mohsin.bashr@gmail.com/

Mohsin Bashir (11):
  selftests: drv-net: Iperf3Runner: Support UDP and server side results
  selftests: drv-net: Add tc-flower police offload test
  selftests: drv-net: tc_flower_police: Test that rules do not leak
  selftests: drv-net: tc_flower_police: Test the policed rate and its
    scope
  selftests: drv-net: tc_flower_police: Test destination prefix rules
  selftests: drv-net: tc_flower_police: Test police parameters
  selftests: drv-net: tc_flower_police: Test multiple policers
  selftests: drv-net: tc_flower_police: Test rule removal
  selftests: drv-net: tc_flower_police: Test policing across
    reconfiguration
  selftests: drv-net: tc_flower_police: Test policing with ntuple
    steering
  selftests: drv-net: tc_flower_police: Test policing with RSS contexts

 .../testing/selftests/drivers/net/hw/Makefile |   1 +
 tools/testing/selftests/drivers/net/hw/config |   2 +
 .../drivers/net/hw/lib/py/__init__.py         |   4 +-
 .../drivers/net/hw/tc_flower_police.py        | 823 ++++++++++++++++++
 .../selftests/drivers/net/lib/py/load.py      |  49 +-
 5 files changed, 864 insertions(+), 15 deletions(-)
 create mode 100755 tools/testing/selftests/drivers/net/hw/tc_flower_police.py


base-commit: a53bed0517b24acc34c90244e81c675f9afa6056
-- 
2.53.1-Meta

