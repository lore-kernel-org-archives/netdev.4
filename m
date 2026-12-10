Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893166;
	b=oRsmoUsC9/LSR6MhDpMlyNPVl+Kb2z/MHXq7OU8Cu0Ig9V9sRaI3eKO+J+aRXT7TMa5V
	 gjkJpUGywM2CoyUe/DB2R5ZAhVB4ApfdrQlqMjjvI4dUAT4AnKiRCqvP2t66PwTaEkQWZ
	 JWeptH3FEHphENbxsV+UyDootb9rpZd7El+MYtey01D5PpzQhFwstTwDB54NfETBsY1VK
	 w0SdZ+C9sIHNk55hgLbGhW3p08d7uPZoyfBvDh9N2820zb3ZDacrVf+Ii2StefEEj2Eg1
	 IR8PHTmFpTJaTE6xHfWjslHYwdg354lbiVWlTO2kiW4vwQTaDXss5UAfyL9G9i1Mo4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=4PfSfV5Hpw5eLSrJxaPsq3g2TwMKJWdiu60AMuv90nA=;
	b=ZIt8IhnPAUCquiD7K4ohT671TlODc/gbv0bu741xpqemTaypD5Z+hzIeoznJxHjjyQkA
	 xa0xnOhXwMugQ+DGyKF3ued+CwK+WXt9f4sevPAN9JrUGv/gDbV0CUjDmT4IiuP7mmh38
	 G/QoxI/x8+90U+sAgH0WrN5p53/HJ6VZ51XVdQkU2EEJmuut5wZsY6X7KwDMHnhE2wWey
	 mb/l5C9GK8X5wTnQiIpsANbaf0PSn9pMSGBZZZN95DvRLmWdGTRu26DxV8/4HSrAlKeLT
	 eC6WdrIYOiF+Y6Dcox0SI9v0VUCQcRHFNUaD7jSeCaZlWMFVhnvnsGyfuUP3EAgqcFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b="Bg/9wN01";
	arc=none smtp.remote-ip=209.85.221.173
Received: from mail-vk1-f173.google.com (mail-vk1-f173.google.com [209.85.221.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73510606A323
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 08:59:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73510606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=Bg/9wN01
Received: by mail-vk1-f173.google.com with SMTP id 71dfb90a1353d-5f0390b0faeso1052035e0c.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 00:59:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1796893164; x=1797497964; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4PfSfV5Hpw5eLSrJxaPsq3g2TwMKJWdiu60AMuv90nA=;
        b=Bg/9wN01Lp9ceAc1dldngw7f7OidrHLK0qu/2dwQU/wssWoJeeWwx8jkbMZVBm1cDP
         pJwpK2MUv7Fsie63EkimOzp4YW/S0f3jDyuGNR00Tz5hzCt0TESb+QfRWVaAjfss7R3e
         QqkKT04xBZiEvZXZHTTa5ELDQBX6NA0PR/lno=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796893164; x=1797497964;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4PfSfV5Hpw5eLSrJxaPsq3g2TwMKJWdiu60AMuv90nA=;
        b=QjtzrykK2A5KpyBTQQUhmIQp7jkL0CvdnvdIWMfbs1K3ZeSzpWOwtfUCYqkYb7xg9Q
         77LRkKi4NOvDf1KYi9WjrP64jIK8+HPDN7rNcgFquYA8MvrIihCW1s0gw4Zqt96Foic1
         CEDZCZGiSdW4iyW3vcgus8oUYM+VrB2cP0tUqr7xV7kbVKkZ20yqiesi8YK44OaXLZNg
         3uWD4h3hNxF2snes8rXqOIaRwFGyAoqZT15H2K2Fhu2k74JSJBlJjHG5StbczkqRWvWT
         2nvjqyceZki1D7xZFdZvOvxdNJxYFbE8p4WjElBG1+VkjwjRiNQAnPaQ2T+OzZ2A6H29
         4SHA==
X-Gm-Message-State: AB4q+uG1ByZNUyZ9SP+8B+9vm0zYhlrPvUCh7hdI5yFWaw+nR/0RpI8l
	gJBgp8chdtFvVxcMh3lF1bdUeILxLCWagLGBNJiBLO/PZg0M0bh3qV8Tv3gUqY0WDsSpxLPp7q5
	Xu6e1Nw==
X-Gm-Gg: AZFdTZfvLT2honSjOkseD6xOk1yOyJNal//S3fLDtJcAt3dXaJn0JGuyU2Ppc2rQOWk
	h4MbRRMsH4bqc6zTOL6AAqXrcAICNJBnOS+7ethRtobIfMF1HgERGU2oyN0pTpgk+R0n0DfMHrS
	+ZbHnha8PINI/7w5TvzB37MfwP86ZW1BCEsSiRQTGH/88MzgseDdm30VEUp1vstVjuVvJlhTSsb
	KQIWZo3ko+29j8wo5C2ZUCL5YtZ535GeZonRmhRpzb+WeNaoG9Gv+1JpAwqhvzyldaQdB29E80J
	+Gu+spTEWyBCg1TjNR83nLUYIzNzWqSH3kmzF79GbCUjtGAVif0O7+bt6ZugOp2GRqPSW/0Iqyu
	LniR1zPgHVjO/Su9EaMhlzKeeCqLThIMCsaNoOn82tyJ7PQvv44+m+WHMDIt1V47CrcEAq4mE16
	/eM3esAXTHlvtwYYgDeeQmSjasbAKVKDlqlTET/fLOyczoCi7/I1e7N28RFiD8q9gyss2Sramr3
	qlcVLzAjmFyklIsQXjxNXufKIbBE0Dg1sFHnufTmd1QlIpVpM9sAhW/MVA2xVeKX3ILjHKOuj8x
	orEI+AQfTvgCtyyYjCTpkcBYm9LpWFab7Ekw/ZxQKw51f1X+E0kxb9I5YrgMT0msuy0NDUKJLGN
	ub2r1IjWfC1aGtBZYiQWyzuaozPmnZBT/1Ga2ccVPZ9UBRS8U1qqylDE5GITIPdhaMeNNbjJ6VU
	gxf+GD/mZ0x2uvDjhUPcul98zHq7RojLNX7TVUTIZHezXThwWuT8PxJ0Iyg0Xz9Yo=
X-Received: by 2002:a05:6122:3d0d:b0:5f0:18c7:6dff with SMTP id 71dfb90a1353d-5f0532d4696mr3035594e0c.13.1796893164463;
        Thu, 10 Dec 2026 00:59:24 -0800 (PST)
Received: from tg.tail33bf8.ts.net (bras-base-kntaon1621w-grc-19-174-94-28-232.dsl.bell.ca. [174.94.28.232])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f052e28b27sm1837441e0c.0.2026.12.10.00.59.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:59:23 -0800 (PST)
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
Subject: [PATCH net-next 0/8 repost1] net/sched: do not commit a change that fails
Date: Thu, 10 Dec 2026 03:58:35 -0500
Message-ID: <SER-FAOP.v1.r1.20261210035509@mojatatu.com>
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
pass with the fixes. The gred, taprio and size-table requests need a raw
netlink message: iproute2 rejects the gred vq count, a malformed size
table cannot be built from tc, and older iproute2 does not expose the
frame-pre-emption max-sdu; their witnesses are the series' reproducers.

Two instances are known and not closed here. A change that carries both a
size table and options still reports success when the estimator update
fails after the change was committed, and a full-offload taprio change
programs the device before the last two checks, so a rejection there
leaves the device running the new schedule. Both are tracked separately.

These are pre-existing error paths that never preserved state, so the
series targets net-next: the behaviour has been wrong since the code was
first added, and a backport would change control-plane semantics on stable
kernels without a reported live failure.

Reported by shaos <shawnq1@163.com> with reproducers, which were verified
in our test environment.

Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>

 net/sched/cls_fw.c                            |  24 +--
 net/sched/sch_api.c                           |  29 +++-
 net/sched/sch_fq.c                            | 138 +++++++++---------
 net/sched/sch_fq_pie.c                        |  18 ++-
 net/sched/sch_gred.c                          |   5 +-
 net/sched/sch_taprio.c                        |  49 ++++---
 .../tc-testing/tc-tests/filters/fw.json       |  23 +++
 .../tc-testing/tc-tests/qdiscs/fq.json        |  15 ++
 .../tc-testing/tc-tests/qdiscs/fq_pie.json    |  15 ++
 .../tc-testing/tc-tests/qdiscs/htb.json       |  18 +++
 10 files changed, 216 insertions(+), 118 deletions(-)

base-commit: d5cf954cebe4f175dfd834e1dc471a3aa203ec7d
-- 
2.43.0
