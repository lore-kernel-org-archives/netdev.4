Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797361376;
	b=avMTWjO38MDkKnNMUGQ1VvYYC7bl2vOhUiT7Gw+2lLFDqNtusM0TvtslZXDZ+bu6ypyL
	 GHmZFD7ruVpBZ0y8my+v69+lResNEHhEkVVqwLsWRyWCf8Ck1UQvkhq1yDb4ZKruKi8Iw
	 YQX92eNQbXoXREI+Unv4fT6oXwEABkq3RclttN32F3yWox0V2GKY2drK4DV0s5I4I1w/R
	 gUt/HwhyMaw5wzNGnBBDZ70aCuCdNZsJ4VqbN6OIhT7DFoKxPM1o3dCL+iuX8okPDmkGN
	 TP+D6wwR1tGpfC0Rhnq3Ie7vBiwk5rhk+JP8mHjoxzTpak94kSnSMMWotf0iAWLeY6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797361376;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=DDz20MpDBfqMbUiywPbReNcL4c1i1k7YJs12J1TQcYs=;
	b=kYiTGyzRBdEUQJxag8iFJESLkf8qs3DP0Ug80ksj2Sr3SjljHOWvvTJx/bn4FDM7RulM
	 gDHHdLK43ZG9+8fnYr/8u47SgI150PClYH527tUcs+nCG9AVrbp4W5yzM4+bYCzhgD0WZ
	 BDClkB5qZPTi8CN5AMFJz7Q5FlhFP+VZ3TXLG6+vvF9zL+H7zVQFNTeZoVgSQmGBBqSY5
	 jMdVFLheFCOeG4ZtDM6pKJxD7zv4UF8C2umZpjP5rnMeIemkTwYU8cGHGgg9wjcioqEEl
	 hYLwWDl1RuO/u3VV8blNRIzfnCZXdRhaD36rCMgzeNveOLHKozePuGrELHKTUkBqhNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="QdAMzMS/";
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8F4C606A31F
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 19:02:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8F4C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QdAMzMS/
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b41188c8b9so729611a91.0
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 11:02:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797361375; x=1797966175; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DDz20MpDBfqMbUiywPbReNcL4c1i1k7YJs12J1TQcYs=;
        b=QdAMzMS/xe3P3NjrQHL8hUyPMpxUjM5GqrG2Iv+bLiQt4BwpzcGstKpi570VflO3lH
         3aWpoo7lEEtnx4it1bkSvS3oZ063j2kqD24ym5KD0rVPmvxgBSqWFrczM0U+7S6BAOk8
         OlnuGza2/SKFLuMY4HV5cVo2DZa2AijOIIc8oiuZuV6rTGn3SCh9Urlm3H+7l5sUJEKC
         l6C4GubM86alyMNOk5n44nLvhOA4jDjjrkIHx+fcuXBYM5YfsSb2jHcrQREMvl33uy1S
         BpFoFv0lsTtiXMyk3m03CQj0bhMPKAgmkimY1ZPjq9/Zm5MHjA0A8HVcgqCeAyvgvPeU
         sfZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797361375; x=1797966175;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DDz20MpDBfqMbUiywPbReNcL4c1i1k7YJs12J1TQcYs=;
        b=ps+/hTRwhYhuPYV4SlxnfZ41/xTEo+6vVCDYrom3GFWC5eqfDlcAPoX1cZmWCT1zi5
         R9BzKAdwT/vKrrHhx0XbfMoDA/tcNdVnbN0ZkLHMAW8zeiljwkDlMhShlvHw9/VH5NVm
         WdvWe1gMqwjojDNm99I+WH1f3SEERGwcodaIPPFkszg7E3SvWC43AOS8jbuKo6ZS6Ukj
         XatKx+fF9gkXQ/Re/LEL13o/V78koexWQjAJBpgYQI4mOnzRTdfWA/drg8Ygb8mg4/Hw
         2vug8qphxCEpqcyS7902keRU4r3S7rx9+puw4xatGen3Jsv9wSHyhXE/4FRrJK079pQy
         GLKg==
X-Gm-Message-State: AB4q+uE8B26PaKZz0HLQ7FROwHg8xcEf96zlwqBcp98yalFOOicquop8
	OSGdXHqf9dd3MYzAvAEiKIMSvZc/6rCE03vt6sGpxlfPLzLsJHeMr5Jb+LneLBhU
X-Gm-Gg: AZFdTZcdrok0hpShieqACtv97uD5Z+6/7evFFaY7+kCioXiszJO+VcnvRAOkS/IPM6u
	KVyerF1RzH+Gw5q2LgcK18dLt8bvW32wXQsdaeXWLsXQYVaSXAOmm16B5t6Y1LRr+wQ7tARfK3S
	BGOQeem6hTIxSwJcnumhBF7bzXhTo6KLvRywxISunj2sXysMwhTHntgiLSrWXNCZaURMrSTksC3
	1Ekoy3FtV0pMj+7xqsW1nZ+OtFW6W3VeATo760r/oeV/ogUF82Yj+IfdjdiwNdECjkuaXWOCmXS
	e29ZqaHHYdS9xsg5xJJ6VWwcLwuM8flRIn9AOPcEpKaDQVffgdNpaUbgzZkUODgn+lpc0veNu9b
	B5232AlgDGecg2zwlsWX2XfaUf/meQHsOCQGa7T6l2eKTd7gpqkAoJEXgilIfztIaF62A9BHfs5
	HZYOUpXEV/UP8YnjxVyglVyzuWe1iMEtLk2i3SaSEvxpXm/0FUWrvX/Zd/Wf73XjSs4ltL+6Wcm
	qn3ohYdGjVpkRjjfU43WoR6rLKJ+1w0yQCpYAswTYKBM7O6S+m/QvDFGu0c89cKsKjUNI2pALIO
	HwUJGBvkQNFOfbSeeB/WbHV3i4/wVykJXzcDRoCKfNCO8yY1OiBLRseDEaGeJVhng/bJSpyP7Hf
	Z4Pgv6GcdIB3RK1SgMkSh2/4XbGE=
X-Received: by 2002:a17:90b:5243:b0:3b9:31dd:333f with SMTP id 98e67ed59e1d1-3b9460463b1mr367131a91.28.1797361374930;
        Tue, 15 Dec 2026 11:02:54 -0800 (PST)
Received: from Inspiron-14-5420.. ([2402:e280:21c6:671:d2:60ce:e9d8:8ac8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc45csm5599847a91.13.2026.12.15.11.02.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:02:54 -0800 (PST)
From: "Hemendra M. Naik" <hemendranaik@gmail.com>
To: netdev@vger.kernel.org
Cc: jiri@resnulli.us,
	jhs@mojatatu.com,
	kuba@kernel.org,
	linux-kernel@vger.kernel.org,
	vishy0777@gmail.com,
	tahiliani@nitk.edu.in,
	"Hemendra M. Naik" <hemendranaik@gmail.com>
Subject: [PATCH iproute2-next v11 0/2] tc: fq_pie: add per-flow class statistics support
Date: Wed, 16 Dec 2026 00:32:41 +0530
Message-Id: <20261215190243.408192-1-hemendranaik@gmail.com>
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

FQ-PIE exposes no per-flow AQM state in userspace today. This series
adds tc support for printing per-flow statistics via
'tc -s class show', matching the kernel fq_pie class ops series.

The corresponding kernel series can be viewed here:
https://lore.kernel.org/netdev/20261215185434.389210-1-hemendranaik@gmail.com/

Both the kernel and iproute2 patches can also be found in GitHub:
- https://github.com/H-N41K/linux-net-next/tree/fq_pie_class_stats/
- https://github.com/H-N41K/iproute2-next/tree/fq_pie_class_stats/
---
Changelog:

v11: 
- No code changes since v10.
- Rebased and reposted patch since corresponding kernel series was reposted.

v10: https://lore.kernel.org/netdev/20261204190538.642275-1-hemendranaik@gmail.com/
- No code changes since v9.
- Rebased and reposted patch since corresponding kernel series was reposted.

v9: https://lore.kernel.org/netdev/20261109071748.438946-1-hemendranaik@gmail.com/
- No code changes since v8.
- Rebased and reposted patch since corresponding kernel series was reposted.

v8: https://lore.kernel.org/netdev/20260928044020.8304-1-hemendranaik@gmail.com/
- No code changes since v7.
- Rebased and reposted patch since corresponding kernel series was reposted.

v7: https://lore.kernel.org/all/20260922211139.38570-1-hemendranaik@gmail.com/
- Removed UAPI header changes. The series now contains 2 commits.

v6: https://lore.kernel.org/netdev/20260919061254.39678-1-hemendranaik@gmail.com/
- No code changes since v5.
- Rebased over the latest iproute2-next tree and re-submitted patch.

v5: https://lore.kernel.org/netdev/20260902040221.83734-1-hemendranaik@gmail.com/
- Addressed Sashiko review comments (folded into patch 1/3):
 - Dropped empty tc_fq_pie_xqd_stats placeholder; class_stats is now a direct
   struct member in the UAPI header.

v4: https://lore.kernel.org/netdev/20260727165028.106817-1-hemendranaik@gmail.com/
- Split into 3 patches: fq_pie class stats, pie avg_dq_rate
  formatting, and tc_pie_xstats comment fixes.

v3: https://lore.kernel.org/netdev/20260630184453.171410-1-hemendranaik@gmail.com/
- Moved print_nl() into each xstats type block to preserve output
  formatting.

v2: https://lore.kernel.org/netdev/20260614130729.10076-1-hemendranaik@gmail.com/
- Addressed ABI backward compatibility issue.

v1: https://lore.kernel.org/netdev/20260531131411.28213-1-hemendranaik@gmail.com/
- Initial submission


Hemendra M. Naik (2):
  tc: fq_pie: add support for printing per-flow PIE statistics
  tc: pie: print avg_dq_rate in human-readable format

 man/man8/tc-fq_pie.8 | 18 ++++++++++++++
 man/man8/tc-pie.8    |  2 +-
 tc/q_fq_pie.c        | 59 ++++++++++++++++++++++++++++++--------------
 tc/q_pie.c           |  4 +--
 4 files changed, 61 insertions(+), 22 deletions(-)

-- 
2.34.1

