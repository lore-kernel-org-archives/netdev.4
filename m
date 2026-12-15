Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330665;
	b=q0ocFMX5HfXixvJnoUZCs21D/cw9t7A0wGCqbIbH8MARQYIo33jdLoFjcMNCIrBOwotW
	 rjqiZBnjpmsWK2rxVtPDlK9rVoZfULUElG3reZ3JmCUXob5Uh3Lve+1e6aFjFV4mt140N
	 Ec6JdVyWXifcgykqb3DhVo2VBLAWoP54apUdfr2SBEnBfygoUI3ZKbxoyq6RwaCT7kB/e
	 AgB9Aixr+sRfgLf9LaJa8ZPk6goAgo1ZbGpv224bE6d+deGuWbNFrOR06d5slY+DYf5pP
	 77xw/dOoKW9es8Q23yuyiDiBTNG/2+4suXaEvpk2z65g85gvOBZZJoBUi6cc+Bjki0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Ku/OcTlY3uXQgfpfYXgqwURV7UJnI5EUR73ksYtMBwc=;
	b=Sv6zOATZp1HHu8AfKC1YlcUdad6IIwdBL7C4Vl//H8QJvHDl2KJ/FtCT2uLN+WK6c93c
	 vgPS8xFFb0wloQE5lhaY3msaEkk5bT9ZJeJiWa1hfM4UR0cNU3+Gr6/Q/YPdUM7PMGBB6
	 cuP7tGm6111yX/Q1bZyw0rZGjpEK+7ylhyAGVHLgxVS4jU6H2A8EJXnNKgLeVbNcW4d3M
	 gv37HBcgoeTnCGlNHxQ5PcKbAFb1v/x2W9z5vIdH2ASrEZJo2p8zehQ609HupJp//1Hzc
	 yg+t7RlugQy79CMPDm5GyrleAbckCHD1vJoSe3+3yPPaI+pBd4bKTX4b9vTpFMrjt/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=Q1IxNUWy;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56654606A31F
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 10:31:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56654606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=Q1IxNUWy
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-94c3441515fso65006585a.0
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 02:31:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797330664; x=1797935464; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ku/OcTlY3uXQgfpfYXgqwURV7UJnI5EUR73ksYtMBwc=;
        b=Q1IxNUWy/fOhDeZp/9FQmsaQB0VK7xGaxYHQG2j4vKRA9J6CPPrmljoGs4PISHyhSC
         VO1mwl2+kWtgmXm3OveP7zi2GNscaDecGphcfZnZMAU3BpBXh5Q7dYZdF0hkEM4wwsU9
         MKysu0kV0NG4CY0ithg6Um66My3mmq/3IRCdc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330664; x=1797935464;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ku/OcTlY3uXQgfpfYXgqwURV7UJnI5EUR73ksYtMBwc=;
        b=n5Ez4qiZXcWmQWSqyYNxOUArNt6l0M6gVqLWyn5JwzJ5Eo5RERjzTtP38yjwtWQT/K
         k9QwrDq4q3N20BrlCtl3vygrryr0N/JM4z532mIZOZ6/yByUBuJwY3lOlfQvSA9XHqwM
         X4suZRgwUx8u7jMUj8/YW6XGkh0DOV+dwEhFJLNMrHVnAzNigfdE2/1YFMf3ovtVxlRH
         +OPc5/e4UhKzjlE6IeYX8HafbgxUOcfIQTjVzEYpqCHI2pubS8WQ/ulFZLo8UJYFvxU3
         IEgR5HY505TAkVlrIET4Mx9BAc/E/1S59JXeaz0WEjjX94I2gl1da3F0LZaB/iVFGrXP
         /2ow==
X-Gm-Message-State: AB4q+uG9E+h6+toE7DOXrueOTDzu9XXJ+RPJFRxZCh/5+egkOf/ibIOT
	iB5AQALWlusVP4Fs6uJIHq7mVQbdx/b4N2vPHZbvl0S47I4MUjKgqNRYCr1zTQPN2yEdFvfX/db
	BVs38ww==
X-Gm-Gg: AZFdTZf0ihIjh2voMqwXhXEuyFjU0tSBhg1+XG4JI/6JV9YgB/9EAu+0bJlNEqbSTOZ
	EJBwnRj6MG2qEEsS2tGdGuhMRS9EOzSA8nDt6ZP6tA/rWL6eG6q41pTyBx+fciimFVL3mbJrFoU
	hri0bZm2M6RQGwveZtF+R+LNM7Bs/25aThLGdsMWpIX98E86vB434abKdb9XdWF4ScjW9OwQHzX
	aWkjg6i/3iawAy+wS7tAhtsPiVWl8gXe/NbuX17qopCsjhvzZMbIR1wZBiG8Oh8nBbSaQU1NtAX
	9o+sFkw1pRYu+QhbGod2J0PqtPrOy8uX8mhQP+27J9H4FQkwBQdKjCji8M/zT2rVuQvCh/toQdL
	54MtUABTZ04aM7IAgGTJ46vvmgEHsXzv8b6x/WrLXmJdUdsx6FH1CkBmXzwWDvV1E1zAAjPUak0
	FCcn7e/zomCmjadyz35vQ3fIdc1NqaSoqCXNBUN7St0nMbz6cvRctMRXdDayXn92Xv1Rh6upxlj
	5okSW057zutBYkOd/JtE92VySW5RUAMPQtzUVSvW+6wUNE1iXtYBe1IjLjBNCdmfpBrT0sfiAbj
	HOeu+tHex9n1LyIIHkVK4wM9wbvjmN5++bxmyN1ZE4OzdYuvp1WracICUQfDHa0zLgK40ybTtNL
	PZpMnlD13ZhF6s+kvyk7zW7xyISuO5JvaLCUFNAbS5DfWpozV6s1PLnlIBeQnJ3GqBfn2FE9Srh
	SRP34EJeRvh5VmyXe16h8L
X-Received: by 2002:a05:620a:28c8:b0:94a:7cbc:1fbe with SMTP id af79cd13be357-94ca92cbdadmr521589285a.8.1797330663996;
        Tue, 15 Dec 2026 02:31:03 -0800 (PST)
Received: from tg.tail33bf8.ts.net ([174.94.28.232])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94cb2f21fdbsm84361185a.33.2026.12.15.02.31.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:31:02 -0800 (PST)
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
Subject: [PATCH net-next v2 0/8] net/sched: do not commit a change that fails
Date: Tue, 15 Dec 2026 05:30:20 -0500
Message-ID: <SER-FAOP.v2.r0.20261215052557@mojatatu.com>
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

v1 -> v2: 7/8 validates the start-time checks before the offload and
commits the per-TC values after them, closing the full-offload split v1
introduced; 6/8 stores the limit inside the table definition's locked
region; 8/8 strengthens the fq matchPattern, renames the fq_pie case to
the immutable-flow-count branch it exercises and adds the 85b3 taprio
max-sdu case; 2/8 also reports a completed delete as success when the
notification send fails; 3/8's declaration block is ordered longest-first;
subject tags are normalised across the series. 1/8, 4/8, 5/8 are carried
unchanged (`git patch-id` identical).

Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>

 net/sched/cls_fw.c                                 |  26 ++--
 net/sched/sch_api.c                                |  32 +++--
 net/sched/sch_fq.c                                 | 138 ++++++++++-----------
 net/sched/sch_fq_pie.c                             |  18 +--
 net/sched/sch_gred.c                               |  17 +--
 net/sched/sch_taprio.c                             |  93 ++++++++------
 .../selftests/tc-testing/tc-tests/filters/fw.json  |  23 ++++
 .../selftests/tc-testing/tc-tests/qdiscs/fq.json   |  15 +++
 .../tc-testing/tc-tests/qdiscs/fq_pie.json         |  15 +++
 .../selftests/tc-testing/tc-tests/qdiscs/htb.json  |  18 +++
 .../tc-testing/tc-tests/qdiscs/taprio.json         |  23 ++++
 11 files changed, 274 insertions(+), 144 deletions(-)

base-commit: d5cf954cebe4f175dfd834e1dc471a3aa203ec7d
-- 
2.43.0
