Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797427988;
	b=I32pJFDpl5YLYjk3zfPO9AllRp9YqeXyQn6CHh7pzbYwq/z1GQCqFmjwvU6XxV4bjato
	 yeE/0dKAcmTXxqaJVu/BYdxjpbQ1EW+IMbbFdANbUYsLtKodW+ar3TtoqQQLdkK9+QOxC
	 xrZa04N+VCpcNE1PN/c1we1YfoKbrQ0CgF6oyw3BdGfsR6mmhCafF69eayUnQzq8ehZd+
	 0utHyzBHl/l2+d+GhE+aTVVA6jQUBhiqpPWOkwQzcmh/nRXNaVWeXjL5e7MnLJEC5CeDS
	 vauf3YfSORSkqNablZ9NxzLWbF5p4B8cctrbIsQWJvNF79BDbcecxFHBhfYr0eKFzaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427988;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=/7pEBa1wpWmYZNnaGHG+ykGQhIJ86q2qa51D6Ivz8yA=;
	b=cceNvgEMEq/YRQjf8sxvpvRiUMWfvffJ32zKyEpdrbFvudBdRkDQJYSajiOm62X/S6/y
	 EcWXw5aq5snbB2MXLTpdF631s7dpye5dhGsmj/MzGAQHtUjUYeCIVV/CAQ5q/Pl+fKDME
	 tHeuTZd0dfyUrPcL3suFyo/D087vVExyd5KfZTA3Y5lf55+5W/lJzVTeJ8GMyaYleE/tm
	 ++OzAdh5fzYGinr4xsl2SzywLAZE6R9HHwdtsXt1uyb5/RUN2LrtgPAvO0qaZOK5w+FTG
	 GRpPsavcV4GkilTbesdN92XQCK26pkIgxDmYl6raRyoYbH1KsZndWtuPHq74FyyHOKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=Ag2+CHbr;
	arc=none smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01761606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 13:33:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01761606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=Ag2+CHbr
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-56026665960so24564751cf.2
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 05:33:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797427987; x=1798032787; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/7pEBa1wpWmYZNnaGHG+ykGQhIJ86q2qa51D6Ivz8yA=;
        b=Ag2+CHbr7uI9rZzTBXBe4wRZgSOxGZszXyR8654bvOTrEA7c3d+hxR/b5BgzRPhz7l
         5znRjekTAIE5fefjmwS4DEnJzjKFyN1Sv/Zh6a+/rNf30ggoHZEwZ2GaXq00oyUcZKR2
         SdeNNQFPMhM4Hd67ZiZiTEPdHb//m0WCUvEA4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797427987; x=1798032787;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/7pEBa1wpWmYZNnaGHG+ykGQhIJ86q2qa51D6Ivz8yA=;
        b=Y3aD/ceg6XAOkjWvTIk1jwQcUHKEHixQWhK5XK5k2zWCibJFVhAtEO6hnPoVKPYnis
         jCMyn703G8t3U1ImTOy751RSOHZZVVieNacbuqFkS33HxFGcg4uHR4PfgzaqFVKPXmqq
         PQWDz6XwOYfodyb4D6KYCFCzvfNPvCYgX6jqS10uUThdDW3L2lAhmEJR5WAlirg99PtG
         FDea8tALC15/ECxI9FIysFrnq+pGkrT68k5u4cgoUHjq6brk7+krE/OaoAFI9rkaJnjf
         yq0yNEtKys2DhbxAaqvTbLzwGZPI1iyHw4UA23okSoR1sMQjZQeGtoUthXxnbrX8Sd/E
         /xug==
X-Gm-Message-State: AB4q+uFyVu4qq/dXsPgz5G4JqBQ68hYeDEpWEWgLeN+gZ3RPb9qZM4Nv
	/zui92XNzucK9Z2C4rEXEDNMuG4HcCvgjuIok3l8JHfF7maWMzucPLfYOgy7VYmqzOvvO92jIYi
	FshSGrA==
X-Gm-Gg: AZFdTZfX0QMHKitDyK+ehsMh3QTB7VRq/SmEqJCB2i1zFXutiE7LOe+G7VJa02cDjBJ
	GRlTUk3r0RpIAyISDo08AWuexObkyCcScbLnde5RSifntzfalg+2ejZo3z4hc+uy1TUGrDksZT8
	kNmrSKYzRYTrqsQPyPxXRVO2CeWLEwa7Yyov7WTc8AiLgReXLwLeETrbK0mocHreDdqsTjEL3Y8
	L16H4tWdk0e+F43MqC3tvHDnrz4PSj6CuYfyVb8t7r8/82YIB6iMMbEF3LIMi9zkuXeRm9qjbOk
	eOxTY3bBNkhAxMo37EWzzrBaNMbMsqgKSHGeTUhwoirJhDZEoUMspL4K6zP1YLl/u5qjkcpOlOm
	mFzEucuYqwAwvtiK0AX7TRrDiCBNoUAlAGFepl7vdPZ/EyTZ8EH4HwdoVnB32e/MzMz1fGOuET9
	jh9hZJK4XnGbw921r3XbgEZuVs+HVniNUae1gwdGODb5O4c3v+IMNCZPtHHSiISgo8J7Ax/bqid
	4MoVJAeTCX8J7II7l+RLwRgFH1adgYyMCnkF8U5K7rv9W1XP9ZAP/WL2FGRwcQGmIxw41UUoOA8
	riAOABUlCsn9sLYZ8e97kfUlwsbfWIx25Pyq94oxExGfS/Tup6YgeGlriBLpIZg1x8TCBobCXzu
	qOj7cnkioZyJRwczMdIppvHyQjSgal7BN8wIsbzfF+Q68JdhX+Afc4jaf0r7Etl2As5MFOUnxr9
	c4ffJYj8j0cywizgBlyQHk
X-Received: by 2002:a05:620a:8d08:b0:94e:38d0:ead7 with SMTP id af79cd13be357-94e38d0ebf4mr71589685a.5.1797427986660;
        Wed, 16 Dec 2026 05:33:06 -0800 (PST)
Received: from tg.tail33bf8.ts.net ([174.94.28.232])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3ab75e19sm180980985a.4.2026.12.16.05.33.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:33:06 -0800 (PST)
From: Jamal Hadi Salim <jhs@mojatatu.com>
To: netdev@vger.kernel.org
Cc: Jamal Hadi Salim <jhs@mojatatu.com>,
	jiri@resnulli.us,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	shawnq1@163.com,
	victor@mojatatu.com,
	ycheng@google.com,
	ncardwell@google.com,
	mohitbhasi1998@gmail.com,
	tahiliani@nitk.edu.in,
	lesliemonis@gmail.com,
	vsaicharan1998@gmail.com,
	sdp.sachin@gmail.com,
	gautamramk@gmail.com,
	david.ward@ll.mit.edu,
	vinicius.gomes@intel.com,
	vladimir.oltean@nxp.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH net-next v3 0/8] net/sched: do not commit a change that fails
Date: Wed, 16 Dec 2026 08:31:48 -0500
Message-ID: <SER-FAOP.v3.r0.20261216075206@mojatatu.com>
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

A control-plane request that returns an error must not change live state.
Each patch closes one verified instance of that rule. They are posted
together so they can be read against the same invariant, not because they
share a file.

 1/8 net/sched: validate the size table before a qdisc change
 2/8 net/sched: unbind class filters only after a successful delete
 3/8 net/sched: cls_fw: publish the head only after the filter is added
 4/8 net/sched: sch_fq: validate a change before committing it
 5/8 net/sched: sch_fq_pie: validate a change before committing it
 6/8 net/sched: sch_gred: validate a change before committing it
 7/8 net/sched: taprio: commit per-TC max-sdu and fp only with the schedule
 8/8 selftests: tc-testing: cover failed changes that must not commit

Every patch carries a reproducer that fails on the unpatched tree and
passes with the patch applied. The fq, fq-pie, htb and fw change paths
also have tc-testing cases (8/8) that fail on the unpatched kernel and
pass with the fixes. The gred and size-table requests, and the taprio frame-pre-emption
half, need a raw netlink message: iproute2 rejects the gred vq count, a
malformed size table cannot be built from tc, and older iproute2 does not
expose the fp attribute; the taprio max-sdu half is covered by the 85b3
case. Their witnesses are the series' reproducers.

One instance is known and not closed here: a change that carries both a
size table and options still reports success when the estimator update
fails after the change was committed. It is tracked separately. The
full-offload taprio ordering this series originally listed as open is
closed in 7/8: the user-input checks now precede the offload, so a
rejected change can no longer leave the device and the qdisc disagreeing.

These are pre-existing error paths that never preserved state, so the
series targets net-next: the behaviour has been wrong since the code was
first added, and a backport would change control-plane semantics on stable
kernels without a reported live failure.

Reported by shaos <shawnq1@163.com> with reproducers, which were verified
in our test environment.

v1 -> v2, folding the Sashiko reviews of the v1 posting
(gemini https://sashiko.dev/#/patchset/SER-FAOP.v1.r1.20261210035509%40mojatatu.com,
nipa https://netdev-ai.bots.linux.dev/sashiko/#/patchset/SER-FAOP.v1.r1.20261210035509%40mojatatu.com):
7/8 validates the start-time checks before the offload and
commits the per-TC values after them, closing the full-offload split v1
introduced; 6/8 stores the limit inside the table definition's locked
region; 8/8 strengthens the fq matchPattern, renames the fq_pie case to
the immutable-flow-count branch it exercises and adds the 85b3 taprio
max-sdu case; 2/8 also reports a completed delete as success when the
notification send fails; 3/8's declaration block is ordered longest-first;
subject tags are normalised across the series. 1/8, 4/8, 5/8 are carried
unchanged (`git patch-id` identical).

v2 -> v3, folding the Sashiko reviews of the v2 posting
(gemini https://sashiko.dev/#/patchset/SER-FAOP.v2.r0.20261215052557%40mojatatu.com,
nipa https://netdev-ai.bots.linux.dev/sashiko/#/patchset/SER-FAOP.v2.r0.20261215052557%40mojatatu.com):
2/8 drops the redundant deleted out-parameter (a completed delete is a zero
return) and the commit message now describes the best-effort notification;
4/8 names the rejected attribute in the two new extack messages; 8/8's 85b3
waits for the taprio admin schedule to be promoted before dumping and its
commit message states the netdevsim/CONFIG requirement.

Patches 1/8, 3/8, 5/8, 6/8 and 7/8 did NOT change since v2: same diff and
same commit log (`git patch-id` identical); only the subject version tag and
the Message-Id/threading headers were re-baked for the v3 posting.

Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>

 net/sched/cls_fw.c                                 |  26 ++--
 net/sched/sch_api.c                                |  24 ++--
 net/sched/sch_fq.c                                 | 140 +++++++++++----------
 net/sched/sch_fq_pie.c                             |  18 +--
 net/sched/sch_gred.c                               |  17 +--
 net/sched/sch_taprio.c                             |  93 ++++++++------
 .../selftests/tc-testing/tc-tests/filters/fw.json  |  23 ++++
 .../selftests/tc-testing/tc-tests/qdiscs/fq.json   |  15 +++
 .../tc-testing/tc-tests/qdiscs/fq_pie.json         |  15 +++
 .../selftests/tc-testing/tc-tests/qdiscs/htb.json  |  18 +++
 .../tc-testing/tc-tests/qdiscs/taprio.json         |  24 ++++
 11 files changed, 270 insertions(+), 143 deletions(-)

base-commit: d5cf954cebe4f175dfd834e1dc471a3aa203ec7d
-- 
2.43.0
