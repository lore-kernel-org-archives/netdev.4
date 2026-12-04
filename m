Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796410923;
	b=o9wHj5naSwfuPZplZbI7U6Dwl30hODRTyEkdMsR0EN9fCZytQgjEYYbYDFXJPZTfFkWE
	 EM12Mbb218HZNQkoPvOFhBmvPux54LCzbUQ/DwpqDToI03DC8YZSwKSZQXAluFMRhKB0m
	 13P0lzr6f29nDbKJxSfm8ID1sfNVnoG3KnONW9ucr/3j9GpkA6RKXRRJTzaPqtj3j63pj
	 hup1IvnQyk2DBMihh/z3MOql+mhwS/oBeZjegIu2eYL0z+Zx+OaOzsmGKn/pkkaDkh8+N
	 19enHjYwpzrNmFeCcR+lOJislm5UaPePLV4rhwpja6ErXXClSziwsEj7019P9NyueYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796410923;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=LhjFhFm0wW3YjpZbenbUJC9RmZ1qbwZuxCgEk/PyaOg=;
	b=MtGHpUHGUnLiKcnLO+CsiCyq1umKl2hD7M4tk6UXdOFzpcLiZzx+ywxXqHnspVZan+tn
	 W/+DLonucD3HAfP3m08ZIL6Lo3uiDPO7nu0H3gL+d2shfjmYLV6XD1Ky4qmuUjmGAKoay
	 Pocq8YZUJcWeYq6lwz1dsUhS+ddg1hN1NKgnpdxLk7JoocbjpdQ+z2h3tG0wcuB3CyAod
	 AOR5dhJwvNF1S/ulXT/ofdiPpunTAwEet65nSq65smW2SlCaAVm4jGEIsEKGebcv6YD9m
	 ayClsX7HZIVWtIjP0rdsRO0Ls8MQuO063iASSOVsVGUzCDC8ab8HHpKw0MeKQKllHIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UOM70mtS;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF074606A332
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 19:02:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF074606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UOM70mtS
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-385c497bf94so2899757eec.1
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 11:02:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796410922; x=1797015722; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LhjFhFm0wW3YjpZbenbUJC9RmZ1qbwZuxCgEk/PyaOg=;
        b=UOM70mtSvs8NMdO48mcNnbOdKJ8x46uWib/Yy2+qjT6Vay0fwHALQBgKsqkTvuTjWA
         JSV1zb1Si2mVgDKccuJW4YMYZBC2JFPQs7XsyIQWmOKkUx8SkTzwokrVw1CAiOxFiclA
         1e+z5RKFFHC8V3i5NqauQXrndPHCLLFhDigTwH2weYbiRTwKiA70XX4ndvTlJRRq8tfp
         4K+ea66P8hNc8boPhCQYBMFKfdfKcHmcgjLi0Ym4O2myoxwZH/CoECIMlzSG/WQuKp5u
         GsmUVJUiU7UGKYW3iGFaOM8cTHNYx//jVB4QFI1bsE50pEED86TQMm6B8428qs+R+elr
         IL6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796410922; x=1797015722;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LhjFhFm0wW3YjpZbenbUJC9RmZ1qbwZuxCgEk/PyaOg=;
        b=WGYKGBB+i2DMAcYCskR5q1sAXBjWcc2HN2eTX9iBe5l+sRFhaHu+VmErrfivM/OG6d
         w6C/+NUGgUrpIZzBo1uZWaRplUr7HB3LvkjJYL79Zl/J5ehVzgQMSf1KtLtivP+9nuAS
         ZBRht0q7ZTyUAu+FLn1+Kml1ZxIR/g5JAKOWC1NgpRwe/ThjxJz5Fu5oVzzw5o+A2qGD
         mEckud69q9FzgAdKGJlLLg2ZR8RSU/C2Udmeapb5EOTuPujCwJwKbAsZXk88qzka/tFq
         cyATZnHapUKPqCvpZfys+7EwZDpyN4vGDk3u3dsGQsKmmF1XXKjTVdGBrtf0+Gj9cYUi
         wrOw==
X-Gm-Message-State: AB4q+uEnlWyQ4XUFOPddaczmBSWsanxUGj8/67+PNHnSNZIms4+NyEfz
	Iq+AbcMGwojXdRvrVqG1HLFczSXdCnVSjtH/GNBNBQSmTb9H3UbTDIdhgiEyCvVx
X-Gm-Gg: AZFdTZdzFABLu/hSGpCbKVKWDomepgDgqePTaInmg4aUO8ekWCUpH/qBpQJ8pG54tz6
	pTk4F8pgcOXeJHoXiVnK9NL85IC41XvptvcD0j6hmsRs9gBJyJYkAfKXA4MmWpBsjcG/lRI+Ugh
	h5ScmTuz7ppb/B77KNp4wNDD/dwZSq0ycHuCSejvwFQHlDJ0hQgv4dskGGMNd0CJjTXiM64hFeB
	gCTS5gLXOAX18L7lw/WjGCDEaNVxGJApgdzuS7NQtgKgjfA2SEBhE57c0nNqRXM6dKmhhWN6x5G
	mAB4RGOwRfRtU2UBjr0H6HeBeUM+2dPshdZm2THU2VagQoE6GQGw9ykpHIKsj/aZ0tKB8lLnNO7
	a6qUKzSfBo/WZO7zQSYrDTlafYl/GmzmUXvzkaVjFLe7A3EWxQpkxJhYo4qJ3n7aeHnVpAhFKZP
	ud/bBB2U6qeavOCaceautmQ3x6CwPDAUQKmynLKRHcW/j36iHesfOMIZIzqZTOJlVcdTvt/cGNS
	5kJXM3WVs1LLsaxokwnq7eoYpqGkXGc7n9DbHPSgkTT2RchN7mPpWKfzeGbTgoMTt0yboGGxzCc
	8kn975xvyijY5c2jaA/hqRFYOphNMGI9wYSJ3aXXxK+QOMV9JOwBFX3oxeVCC6t6jqEIrfb+F+V
	Mzowmi0qICco9hep0K0Ls+w80mwcqyC6E1lGCNyg4UMp8qNtGHw==
X-Received: by 2002:a05:7301:d594:b0:387:55b4:75f8 with SMTP id 5a478bee46e88-38755b4776fmr1968896eec.39.1796410921779;
        Fri, 04 Dec 2026 11:02:01 -0800 (PST)
Received: from Inspiron-14-5420.. ([2402:e280:21c6:671:ac2:3b38:fcf4:51a7])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875222ff7fsm10616966eec.25.2026.12.04.11.01.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 11:02:01 -0800 (PST)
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
Subject: [PATCH net-next v11 0/4] net/sched: sch_fq_pie: add per-flow class statistics
Date: Sat,  5 Dec 2026 00:31:39 +0530
Message-Id: <20261204190143.633361-1-hemendranaik@gmail.com>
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

v11:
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

 Documentation/netlink/specs/tc.yaml           | 32 +++++++
 include/uapi/linux/pkt_sched.h                | 21 ++++-
 net/sched/sch_fq_pie.c                        | 88 ++++++++++++++++++-
 .../tc-testing/tc-tests/qdiscs/fq_pie.json    | 27 ++++++
 4 files changed, 165 insertions(+), 3 deletions(-)

-- 
2.34.1

