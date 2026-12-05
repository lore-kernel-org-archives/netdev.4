Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796456074;
	b=I308Odi7WZ4CY34BXSgs6uN1LhaKmGwUkLJeqz4R/KonK7e+6fht72sqJMnzt4USnsdg
	 YmMfnKzPP8nkpEYl9/L7P0BZJb5kHxqwRjY9t+AgiB1rcXSgvb78AZuy+eqWPRvp4/Ri2
	 lJQ1/Quznjh+PVL1vpPUaQqByc5CM7ipVuLcXfJS7lNisejH/X3ReQIImCzIYG1YnfkSz
	 24lphDvwBsEqkC/vSVIG7rVnZsJH3whyyTPQYFdFZFibJUeu0BRzU+p93533WBtXSGDvj
	 J0xuZyqSRHyfDDrLjFKMwKdpfOdcsqapymscxsW0MKgIH1zgAgpHYkKko91VQ3e3QNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796456074;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XJAB43ZWcTbB9vWVncZhGYwCOH89ngrDLH0x9alDytI=;
	b=YpUmsxT0yshBDWkU86KRIgE8KAyxnImIpxkkTDeU4pF31D2NsIcEwRSaW+IO7ggVBI0Q
	 FNFz1zko2RyBJDixiM0mtb7H4wJrA5EhRf6sy9cjwXc+5w/SxDnqMOkpWcDbNQtD7vsw6
	 j145cOBd/mWw16yWIrX++WVcnz8FO1H1GJYphj5YxxXX56DOwG8bPdLXvOfrXfbDQrVb9
	 xmhbXIIdMPuaoESBLyrVEs2dNW46yppkb0JrOlLGqr/b6b5pTnpp525dcUMwmSce2aLN6
	 Cy+SeIRj/dbWGRDIkrPZU2+HU4zUZLrvbwlZbjbYMV5lhWOaZtM19njONzgCjOJMJGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CZzTc0Kx;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34ABA606A32F
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 07:34:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34ABA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CZzTc0Kx
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f04ad2c46dso9680295ad.2
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 23:34:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796456073; x=1797060873; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XJAB43ZWcTbB9vWVncZhGYwCOH89ngrDLH0x9alDytI=;
        b=CZzTc0Kxy4vwtNet6wPeTaRiV/i4vLeKweDLcTpAMAZwqbOcRePIC5RBSMJbuf+KqF
         MIg0/naXK80pJxR0KufYdeU8JrTYjqYTTGMgdAH6iXJtm/vIQfpQH+4BB1JIS547Thg1
         EpFBbkSx1fISZMMvQmbbbArVZAxPdMQzwbMIaZTJxYwksVd6/VEfL/F8/Ufp79PKz5si
         5THlpALnL1t358CaptozEWfdPgaJZZRuUnzLykH6XBzvZsRo7ZMs/3eD9D4gYGzccqTF
         aSZLu+DQsmr7duLt+oa7+gWs3Y9UPbgnCaO+yZsHW9Gvka9hvBExR8nc+T2O08sp5gli
         4uqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796456073; x=1797060873;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XJAB43ZWcTbB9vWVncZhGYwCOH89ngrDLH0x9alDytI=;
        b=kKOt/M3zlZYZcYcqXKGTnT/AoRdJd/pCIPM2LFL8KP/B7AFCec8lZ1OTVs+oERPOkJ
         wHM9s4xbrnADqNH9h7kqcqOWjAU9Nb+LnRbyRszA05Vr4OKX0+6kobFbzxkfiNpXWnm/
         qz3pE5NxeeCRK2sts9PsBs0DLJVsslUMkhnPCUkV14hbKRisN2HxSh1+nlcL0aQ+zlM9
         i2woh3gUhSQyaTHBOgvbbTkj0kijdOW+Sgep5gQCCbi/FiVaUjjAFCWPgHstMgRBFN3U
         gee64vgsW9jh9VVxMZtsX68eQKoLfSb1btYkpjK4Ba93RUP+JnlCXWvYfQRzeKFYDs38
         nNWg==
X-Forwarded-Encrypted: i=1; AL+hErFvnLGLw/69e8SDzFKkMLzEfMsAT3lJDWe1p2sZ9o1hnzwbCFKkaDLpY11y3PV8Apy/VA6wpVY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGYH1lrF9OuNHBjJyNuRdmJt5olGOsUnCvtvi4KWog3dudHUJbU
	FssdaT8qEtOQDoDwJZtNCk6nv+5Joy1u6Q81cblhC2LVWiw3IjEE4Lr9
X-Gm-Gg: AZFdTZe4/1rmgLPB+6UNHJXrWnr/SZIz0AeydVLU2CDk2kCNMuXLSKYGhyKGtr67+3r
	Uz0s3h1e+2DskErVArLPLyueFv6LdFS5GUVd/7DL6JMZtqxBgDxyEZQD69J6uwPlnihkcpS+scp
	8/SyVk2ax7z4MIOzdkoyO6kCvg/8VJeQV82SSvPzjkoT5z9dpaQTpiE2CN9jCAC9ZsUD9G/mXnW
	QlPcOiFkd8YXaMkJq/+TzIINiUIheHlT0RATbK99V0lx/a5uuQ1l3N9WCE2nkqlJZfx6o1IRlPN
	8NpWSpTCf0sQgw3xRG5K3N355PIyRe93l0V04XFGYFc+SJIiEDU6pvIrNw5gzj5QOrQWLampllC
	nrXKOBs/CjK6LHDSppIR8rcMDqxWriO1iYSPQJFD9t1jpEDUD2wdiXMv2FEQteHrHpoCGDnE74w
	T/NIUrtRp7REJnbMGmCcIk6C3QxaCw9Zu9Hpbpss4wZlr4IV/gYVBpRpBvEhvETicq8gMas0Or/
	zFTyi8fBuwM4+wreS35HuDQ/0p1ADDG6mNxg8n6OfQhOAVRM26VEYtff3+fm2DhpwUf1paNUt7m
	uf/+Pw==
X-Received: by 2002:a17:90b:5843:b0:3b5:5c8a:985e with SMTP id 98e67ed59e1d1-3b5e06f13ecmr3965286a91.63.1796456073426;
        Fri, 04 Dec 2026 23:34:33 -0800 (PST)
Received: from localhost.localdomain ([125.81.164.105])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc37998sm7774054a91.10.2026.12.04.23.34.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 23:34:32 -0800 (PST)
From: Jack Wang <163wangjack@gmail.com>
To: vinicius.gomes@intel.com,
	jhs@mojatatu.com,
	xiyou.wangcong@gmail.com,
	jiri@resnulli.us,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com
Cc: horms@kernel.org,
	victor@mojatatu.com,
	mhm.dawod@gmail.com,
	esalomatkina@ispras.ru,
	andriy.shevchenko@linux.intel.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v5 0/2] net/sched: cbs: fix 32-bit rate conversions and slope tearing
Date: Sat,  5 Dec 2026 15:33:02 +0800
Message-ID: <20261205073304.86227-1-163wangjack@gmail.com>
X-Mailer: git-send-email 2.53.0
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

This series fixes two 32-bit issues in sch_cbs:

1. Perform BYTES_PER_KBIT rate/slope conversions in signed 64-bit
   arithmetic to restore software CBS shaping on ILP32 kernels.
2. Convert q->idleslope and q->sendslope to atomic64_t to prevent
   64-bit tearing on 32-bit kernels.

The separate 32-bit overflow in len * NSEC_PER_SEC in cbs_dequeue_soft()
is being addressed independently by Mohamed Dawod, and the pre-existing
watchdog busy-loop and timediff_to_credits() overflow will be handled in
a separate follow-up patch.

v5:
- Restore the problem description and user-visible regression details
  in patch 1, and scope its title to BYTES_PER_KBIT conversions.
- Split the atomic64_t conversion into patch 2 with its own Fixes: tag.

v4: https://lore.kernel.org/netdev/20261201085406.228-1-163wangjack@gmail.com/
- Drop the partial idleslope < 0 check (watchdog busy-loop will be
  fixed separately).
- Cast BYTES_PER_KBIT to s64 for signed 64-bit math on ILP32 and LP64.
- Convert idleslope/sendslope to atomic64_t to prevent 32-bit tearing.
- Update Fixes: tags, remove the blank line in the tag block, and drop
  v1 Acked-by due to the atomic64_t change.

v3: https://lore.kernel.org/netdev/20260813060256.28748-1-163wangjack@gmail.com/
- Reject only negative idleslope (keep 0 for tdc test 1820).
- Defer timediff_to_credits() overflow to a separate follow-up.

v2: https://lore.kernel.org/netdev/20260812080204.32373-1-163wangjack@gmail.com/
- Reject non-positive idleslope values.

v1: https://lore.kernel.org/netdev/20260806155253.50252-1-163wangjack@gmail.com/

Jack Wang (2):
  net/sched: cbs: use signed 64-bit math for BYTES_PER_KBIT conversions
  net/sched: cbs: use atomic64_t for idleslope and sendslope

 net/sched/sch_cbs.c | 22 ++++++++++++----------
 1 file changed, 12 insertions(+), 10 deletions(-)


base-commit: 7b53449540502cb21b32bca62a6258e22cd97bbe
-- 
2.53.0

