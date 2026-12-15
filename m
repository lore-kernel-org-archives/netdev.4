Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360892;
	b=IfvVPNPHb4SUp77SBQnZ/PMqomVZiwmsL0UbKShybHe9EJMV6jxuR3rKGsmwHzAEX/zO
	 GcEl+DoHX0WiLHpP1FOK3s0cn4sLYInrGTGPNP+7UMaLKI5Y5LGJTH2SGT2/Hh564pH/T
	 YYO7aRfdqWVWuEx/r7ckFvUeUDVTU8LlsW8gB/qYMB9I/gAgRRuk2AyY7cWcYTpQzlvkw
	 qXjEWIWsJU0f72YfrabD4L+BbGqpnbwl0DKoXNCu7v9Wo/2phfdKKu5+qFfOM3Aftch8c
	 uWqLT88iyzMXTyMrBY8KOsZQw7q36YdPpwVS9Z1VeNVEL2gs5hydO1cyFT7gUjgQnnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360892;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=vqu6VaszAz2Qw8vPQozzCEjAkGOhEYpY3iZnLVO8ckE=;
	b=Cg2C6i2ONEQSWcRMjvnKSKHqAZ7sNuEuQnxMLGqzmgnIQpsEnxCjtPloK+hA9aynWZTL
	 gfAMgjG3exzj3ibYscWdzOHq/zoMCvt9+Hvpy6vwtSA1NQPZRTIUdtQvDu/B5Q8m+ANS8
	 7stke/fleU6vFRajwX0NI0BM2c3FNX+95M9bT6L+Y4UkHEDGUOLzf4DsbQYVnaKyFvbi+
	 mu+76qapc05fZJxxsoP+YhVn0wvTvO8TM7RIGKI5j26UxnXLX11Nhu41I5JMJcD5ptB3n
	 pBIjogLRygVxX/h6k2HSjGc9+hXceZ5iqqTKEA/3n54qunGDe9KnOK60L+Ng3U2OIJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EFSHT6mG;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFF77606A322
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 18:54:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFF77606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EFSHT6mG
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so804328b3a.0
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 10:54:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797360891; x=1797965691; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vqu6VaszAz2Qw8vPQozzCEjAkGOhEYpY3iZnLVO8ckE=;
        b=EFSHT6mGx8wRDT4LdrJLW3o9V2jmlBstjOsyupw/K+4pxEcD0TIMRdNBXMgrv+WM+y
         OqXEp4MVF53PDBkKXMmewn2tnv6HdizqboSnMa7avLd9heIH06AzG/7802UAHjritduy
         F0fhz3IXnVgO6UkDP3Lp2KtlFPYxj2acT2rI4z90/Tq7A8bt/JqhaIC805lSW6FgEn1G
         k/Y8mivX8JfH6Lr+lsemieT8Spqt0S6VK5eRAXuwIEVby/+lj1eVb3pO+vgN/MOVycBF
         9aaoPr/st0V4eucldlE6qAXsc0fYtAIBQHdRlEgKAWVVGQRnEATRYjf/y3xfRwatvL7k
         jynw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360891; x=1797965691;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vqu6VaszAz2Qw8vPQozzCEjAkGOhEYpY3iZnLVO8ckE=;
        b=Ur45X1TiNlWXBHviwqagaHzxjA+EmDfqO+Zmx5yIa/KII31v0mhce7BVjXXfcf3JNN
         87fSdzenIgJkvvqLgD+MjTECOs1AHrB08YeWrctScuxUBt59AEdAz4V7sf5jyApZP5PB
         c1U3t1Up7nGcAasON2Gh0rPADCp1N2d0dpMzvq1QmcFJdQ8C4UdHEW3Gv8jKsMpVhFWI
         geDhd9lrvkb/y6x097X4CzRVTBP1b0+nx2rnznc0oljZswfyYVFvv3t9fYuxno4Pp73o
         v25EB/M2/cBNk0TqtX76Dg8aAmAUa6oCS5xzAEpKWB0M761goPrWwd450AKcSCTORZJm
         ZDCw==
X-Gm-Message-State: AB4q+uHr4eipA/Oapng+a6ixYon/tnmpa+mc4IeJigPZgvTIo+0ItfRe
	Qdy2coYZmbE0gIyWEPOQygUo+5jhSsf9PYNRslW/0pvTS8y5VFHQofNC/dH3J1EP
X-Gm-Gg: AZFdTZe//P1kFGmDapqh2O3turmB8DZY/XtizTVM7EAjFt7XWrTe4ug+ZbSK3JX/2Nk
	8mj2ChxqyEC15x8MYkD7an53glU4u+dr/K5p8tOzNd+Gs7zgWx1hMIXWvlI576/p6pd/41zmSE5
	QKjM1R5YkVAh/mdPa4wOZgcgf5Lghnmp45JalLOPKFdChT1KQfZ/26CFYU/3UJnEwT/ugzw8h/H
	BiTEK0q8hUcUEjJvrDG8WisDZW5vN8xSk0awDSZTJbMbCmHCSqpO7VcYYrxp8+4oCZTAy+oqMcu
	jPV0zopNw3Csc/zOp1IxGiKE1+yqcAr0MmsekxMNup2exQIf6xO1F1KI9zaTX9t6bMA5jKHXuhh
	jsdhWwuTOMe4Eq0ERs3yfWDxcBNqJ6112IcQcK80Q7V2Krffr8MqWA7dynV/dRdwCpVU1qoLIVU
	FcLdGCAqwqmPTzmw2/0PwRoQE2ymsksSyL42hTzDtywzfwr+Pzo7WM918GkyBvkFVDP8FVj5YgE
	lIxQ4cjwUW3IIYRUjxDLdjtWoURZ7pqNqmmZnvj0Ec13f+nMHQ6KOiIPh7l/las3xfPn6lbzyKu
	nRNdtDDpIvYDTx7m1Iym/5iSzfOFcUwZiIYD3vwA1BpjA2CZfy4mo3nh2ngbbbWJ3ZnsPa1PQ4S
	hJ6QayTBpA3pkp/JlqtdXR9q6OAM=
X-Received: by 2002:a05:6a00:4514:b0:8e1:128:425d with SMTP id d2e1a72fcca58-8e9eb2a2be8mr8803111b3a.59.1797360891118;
        Tue, 15 Dec 2026 10:54:51 -0800 (PST)
Received: from Inspiron-14-5420.. ([2402:e280:21c6:671:d2:60ce:e9d8:8ac8])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608c3a3sm2874556b3a.5.2026.12.15.10.54.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:54:50 -0800 (PST)
From: "Hemendra M. Naik" <hemendranaik@gmail.com>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	jiri@resnulli.us,
	jhs@mojatatu.com,
	shuah@kernel.org,
	donald.hunter@gmail.com,
	ast@fiberby.net,
	toke@redhat.com,
	liuhangbin@kylinos.cn,
	j.koeppeler@tu-berlin.de,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	vishy0777@gmail.com,
	tahiliani@nitk.edu.in,
	"Hemendra M. Naik" <hemendranaik@gmail.com>
Subject: [PATCH net-next v12 0/4] net/sched: sch_fq_pie: add per-flow class statistics
Date: Wed, 16 Dec 2026 00:24:30 +0530
Message-Id: <20261215185434.389210-1-hemendranaik@gmail.com>
X-Mailer: git-send-email 2.34.1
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

FQ-PIE runs an independent PIE controller per flow but exposes no
per-flow statistics. This series wires up fq_pie_class_ops to expose
per-flow AQM state (prob, delay, deficit, avg_dq_rate) via
'tc -s class show', following a similar pattern as FQ-CoDel.

This patch series is accompanied by a companion iproute2 patch series that
will be posted on net-next as well.

Both the kernel and iproute2 patches can also be found in GitHub:
- https://github.com/H-N41K/linux-net-next/tree/fq_pie_class_stats/
- https://github.com/H-N41K/iproute2-next/tree/fq_pie_class_stats

---
Changelog:

v12: 
- Addressed Sashiko review comments:
  - Addded doc strings for type variable in tc_fq_pie_xstats.
  - Revised commit message to clarify iproute2 companion patch's behavior with older kernels.
  - Removed WRITE_ONCE() macro on variable vars.accu_prob.
  - Added WRITE_ONCE() macro on flow->backlog.
  - Clamped flow->avg_dq_rate to U32_MAX.
  - Updated tc-pie-xstats doc strings in tc.yaml to reflect the clamping of avg_dq_rate to U32_MAX.

v11: https://lore.kernel.org/netdev/20261204190143.633361-1-hemendranaik@gmail.com/
- Addressed Sashiko review comments:
  - Made use of WRITE_ONCE() macro on per-flow variables: deficit, qlen, backlog, vars.accu_prob
  - Updated tc-pie-xstats doc strings in tc.yaml
  - Updated the commit messages in patches 1/4 and 4/4

v10: https://lore.kernel.org/netdev/20261109071017.438478-1-hemendranaik@gmail.com/
- Update Documentation/netlink/specs/tc.yaml for fq_pie

v9: https://lore.kernel.org/netdev/20260928043358.6866-1-hemendranaik@gmail.com/
- Add a blank line between structs in commit 1/3.

v8: https://lore.kernel.org/netdev/20260922205924.32173-1-hemendranaik@gmail.com/
- No code changes since v7.
- Reword commit message to reflect usage of div_u64().

v7: https://lore.kernel.org/netdev/20260919060125.38063-1-hemendranaik@gmail.com/
- No code changes since v6.
- Rebased over the latest net-next tree and re-submitted patch.

v6: https://lore.kernel.org/netdev/20260917204225.275251-1-hemendranaik@gmail.com/
- Address Sashiko review comments:
  - Revert the fq_pie flows range to [1..65536]. 
  - Also drop the accompanying selftest 83be change.
  - Compute the per-flow delay with div_u64() on the full 64-bit
    nanosecond value.
  - Widen avg_dq_rate to u64 before scaling it by PSCHED_TICKS_PER_SEC.
  - Document the 36 to 64 byte xstats growth in the patch 1 commit message.
  - Fix selftest 83c0. The ping payload exceeded the TBF burst so no
    packet ever reached fq_pie, and the missing -W left the run waiting
    out ping's default timeout.

v5: https://lore.kernel.org/netdev/20260902035231.81866-1-hemendranaik@gmail.com/
- Addressed Sashiko review comments:
 - Omitted .tcf_block / .bind_tcf / .unbind_tcf from cl_ops (statistics
   only being exported; filter attach to fq_pie is now disabled).
 - Dropped empty tc_fq_pie_xqd_stats placeholder; class_stats is a direct
   struct member.
 - Limited flows to [1..65535] so per-flow class handles fit in a 16-bit
   TC minor.
 - Rewrote selftest 83c0 with TBF + fq_pie, ping traffic, and
   matchCount 1 on per-flow stats output.
 - Updated selftest 83be for the new flows limit.
 - Dropped the tools/include UAPI mirror changes from patch 3/3.

v4: https://lore.kernel.org/netdev/20260727164056.106203-1-hemendranaik@gmail.com/
- Fixed unaligned commit message; moved typo fixes to another patch.

v3: https://lore.kernel.org/netdev/20260630183702.170798-1-hemendranaik@gmail.com/
- No changes since v2.
- Resent after the previous submission was deferred due to the
  net-next tree closing during review.
- Updated corresponding iproute2 patch in response to review comments;
  kernel patches unchanged.

v2: https://lore.kernel.org/netdev/20260614125000.6058-1-hemendranaik@gmail.com/
- Addressed ABI backward compatibility issue for tc_fq_pie_xstats.

v1: https://lore.kernel.org/netdev/20260531125314.22492-1-hemendranaik@gmail.com/
- Initial submission

Hemendra M. Naik (4):
  net/sched: sch_fq_pie: add per-flow statistics via class ops
  selftests: tc-testing: add fq_pie per-flow class stats test
  net/sched: pie: correct tc_pie_xstats field documentation
  Documentation/netlink/specs: tc: describe fq_pie per-flow class stats

 Documentation/netlink/specs/tc.yaml           |  57 +++++++--
 include/uapi/linux/pkt_sched.h                |  23 +++-
 net/sched/sch_fq_pie.c                        | 110 ++++++++++++++++--
 .../tc-testing/tc-tests/qdiscs/fq_pie.json    |  27 +++++
 4 files changed, 193 insertions(+), 24 deletions(-)

-- 
2.34.1

