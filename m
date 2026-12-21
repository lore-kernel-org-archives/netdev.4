Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797823275;
	b=Nh/mCSckZitynfig1ZB8eTfN2ER8pmKfwz3wI9ITAZvu7QkaHsnMr1vAxiRJGptG+AXD
	 7qmc82XDoBeBmoWvw9GAJlt73TehCR4TP0w7fOylgoXwnxplhavMbaPEevgnyvVBrs7Wn
	 G2X+Zanu01hnY3tGJmAd30FOMs/Emkz0VlfxcjqqlgounH89IZcc4O9RwRL76Eg5lkj+C
	 BD7v6zaUPjxYKx6CJeilW/gKMres15bDp4tYOMv2Gm/A/zBZq7KtE+TKlue6H7HuMOq+r
	 diV2IXSQOvHYM8FNIT8odKZ8sTfT0Jf0VWP/8SXznGpNZtm522OtDphJokVi9VamzKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797823275;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XTmUQ73SEK3VHw3tDfW8kR8A8KR1PNJvexgaOCY0flc=;
	b=oFh7qeWPeCFGn3Zw8FJtWYy+XlixL8Tb2xA95e4c/PGvurEf8ArnUt+g6AvjBdXz4Hoa
	 +Y7mu/usD5ajIQTs2AsuzOtdbCbfCirTCQzjHkOb+VRnWvFX2tlkaBeLVBCgSQi5bdIAd
	 n2SdI4KV9QiNReeMnlqve+easF8YEmqk2zphs7XpeWtCyNhXbS6Gjwfkdi7ODGd57Qh5Z
	 J4tZJrPnEzepko+zfhHeNAzHTxffZFBgYgg6GFpz2Q39ObUrUJMmrcx9IOKIeGzEEFW4A
	 6tcrHPYXnpdPjFuTcgpeCnCQjSPvM4u6GToIvzhVkPqN9rc4Kf3BDte3prxkbSVX7lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=dGC6Nkn3;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 786E8606A31A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 03:21:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 786E8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=dGC6Nkn3
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8f156ce1844so1857543b3a.1
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 19:21:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1797823274; x=1798428074; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XTmUQ73SEK3VHw3tDfW8kR8A8KR1PNJvexgaOCY0flc=;
        b=dGC6Nkn3GaCA7CE6tObVLJp/iwhic0zFcbCuWL20kJG921z9vKwJKKaJZSz28VO3re
         YrcIg77rEGD1LLX7YcdS8I0i0xw9VIMZvx5UM6yc+Odm/JYMpjydK/XYjPZAibnpGKoG
         WbOmBUyOes5Cee2XCwvdLBBRzLpNF6UAzKZaC4subvXWFG0QtiH7Z1vDTjkZ4E8T1bkS
         4zuQdZS9NhqcbtGmCRhV0Ev6tEe+wkH/39CFiM0MR03zS8HCefVLK/82KBQnEKxKQ53t
         JIXqjvJPHL21QgwRK1fjX4A8HR465bb0S5+A5cMNWLkef7ReaITkprII/PDfjIlNKiqq
         4M1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797823274; x=1798428074;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XTmUQ73SEK3VHw3tDfW8kR8A8KR1PNJvexgaOCY0flc=;
        b=rbZ25nqhwrkfz33Opgr0Bd4ziPZAsSCpy0PGwxd5uNN4hbw0cZ1yGFORVo/Q+uYDMj
         kQVKJHH8llcLWBSlVu/llfFBDKnWQksha98sZcuyG9CxXK6ZIH1glDAM0T9eBaemkPre
         S5FOcr06OF9p+9W1a812C/nZ9cJp521hI7sClT9XV00w8r2Vcu4yGp33xZea4C6u9lNm
         cmZPSOoU6FvEJNfZ0PGrYgUNkF1hgdhI2wRIFD24mafzdVxFMzUe66wAIVAET8AQzA2o
         BKUPtfcpb4hG6j64HJXklGhsznIXXo4XOqFmIX/4UmXsJjYRVfDN2bqyYPFryd2uaSpq
         4u7A==
X-Forwarded-Encrypted: i=1; AL+hErHr2RZOI1Cisf6Wt02wE+4Tv8qR9g+KIAXYjeWWya8tcn080bW66KeQUXWd2Ee9tlVg+Sao9Qg=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+LyTdPN7zeIXitIvSqub0XYsLzt/vCrFmk4PXGGXnz8daOn3v
	N7FHhjoui6jR333i92rLPkrpOvSpBpfs/jF/zcxFRyx3iSJI1aRZjI3EmPLrUJU70ByFLVTFwZt
	oqNFi8w==
X-Gm-Gg: AZFdTZeLK7kENdoOsd/M6h25EGASbYoMKmmEiczYotnnsn+vXeyQlhZjG+eLMRV80J1
	j8yCqru5NeD4svGiwyZX1eK0/y+ZCpkyuJH4jFeW4T93qJoS6zMWHWQxbJ3dI5BpL2g6ThTp1Y/
	OgH3pV13vQMPFV9SS90BnAPSHbhcV54pO8ZqMYeqXdVbkPPAp8WPnSsVWjZElj3zI9g2b4oMoLk
	x5ki4VM610B0fpiRPV8Q1Rv0Yelk40wh/VsSg80Fb4gs4NbBc8SbEtB33CyVVPGuU0VsvGokcVW
	27sMmgDiWHoJ3jds8U+zF023M+3xUahtXaxzScaYWlhAXePqkVC2o+ip1vtCHvPeHa70uajylnj
	p1PXKnQTazh6ISmQqrEzYF7veXQ7ngSamXujt+yoD5GTwCU2bs4hBNNeH7v2Wt65RZMnVOyhAjv
	/cFWfq+c32SX2QvSYoSMeDSZimcj+w2J9Pcu/TO50nyTfOWYdCnrhwSosw/vWN6JctZT7mMbDZ2
	cQXMKwHNqbaPckMnzehaKiHx1q7dLFRNDhrE93XiIoUpVxm8e8i1a5vT7uPBP1XUnuynWoXeM/u
	ib4dEK+LdSVgtkg35Ln67iv8908bvWwBxfgw+T286AMDLP0zMStlzA+3WkZBSUVbQKvLMCp91gH
	cw0RzOtwNNviymNANxJClxa9w++00iy0l6KfYRQ==
X-Received: by 2002:a05:6a00:140c:b0:8f2:36af:c334 with SMTP id d2e1a72fcca58-8f24612e601mr4123695b3a.36.1797823273673;
        Sun, 20 Dec 2026 19:21:13 -0800 (PST)
Received: from cantal.lan ([58.136.75.69])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626ff9dsm4028712b3a.40.2026.12.20.19.21.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 19:21:13 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Jacob Keller <jacob.e.keller@intel.com>
Cc: Alexander Lobakin <aleksander.lobakin@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Dima Ruinskiy <dima.ruinskiy@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Richard Cochran <richardcochran@gmail.com>,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org
Subject: [PATCH iwl-net] igc: Fix system timestamp placement when reading the PHC
Date: Mon, 21 Dec 2026 10:21:07 +0700
Message-ID: <20261221032108.2353905-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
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

On igc, the system timestamp interval returned by
PTP_SYS_OFFSET_EXTENDED covers two register reads, SYSTIML and SYSTIMH,
instead of one. This was found on an I225-V while testing a change to
phc2sys that synchronizes two PHCs by reading each against
CLOCK_MONOTONIC_RAW with PTP_SYS_OFFSET_PRECISE/_EXTENDED. The measured
offset between the I225-V and an E810 jumped whenever the CPU core and
uncore frequencies changed.

Reading SYSTIML latches the PHC time, including the seconds, into a
shadow register for SYSTIMH. Taking the second system timestamp after
SYSTIMH makes the interval midpoint late by half the SYSTIMH read time.
That read latency varies with CPU core and uncore frequencies, so the
measured PHC offset shifts when those frequencies change.

Take the second system timestamp immediately after reading SYSTIML.

Tested on an I225-V (rev 03). With CPU core and uncore frequencies
fixed, the median interval width fell from 3552 ns to 1815 ns at
800 MHz and from 3028 ns to 1545 ns at 3.2 GHz.

Fixes: e5f020ad610b ("igc: Remove references to SYSTIMR register")
Cc: stable@vger.kernel.org
Signed-off-by: James Clark <jjc@jclark.com>
---
igc_ptp_getcyclesx64() takes its system timestamps around the reads of
both SYSTIML_1 and SYSTIMH_1 in the same way. This patch does not
address it.

With the modified phc2sys synchronizing the I225-V to the E810 at 1 Hz,
switching CPU core and uncore frequencies between 800 MHz and 3.2 GHz
every five seconds over 60 updates gave a median absolute offset on the
first update after a switch of 126.5 ns before the fix and 17.5 ns
after. The RMS offset over all 60 updates fell from 106 ns to 15 ns, or
from 63 ns to 15 ns excluding one five-update block with an 8599 ns
delay in the unpatched run.

I used an LLM coding assistant to help prepare this patch.

 drivers/net/ethernet/intel/igc/igc_ptp.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/igc/igc_ptp.c b/drivers/net/ethernet/intel/igc/igc_ptp.c
index b40aba9ab685..1c85b3399b6d 100644
--- a/drivers/net/ethernet/intel/igc/igc_ptp.c
+++ b/drivers/net/ethernet/intel/igc/igc_ptp.c
@@ -99,10 +99,11 @@ static int igc_ptp_gettimex64_i225(struct ptp_clock_info *ptp,
 
 	spin_lock_irqsave(&igc->tmreg_lock, flags);
 
+	/* SYSTIML latches the timestamp, including the seconds. */
 	ptp_read_system_prets(sts);
 	ts->tv_nsec = rd32(IGC_SYSTIML);
-	ts->tv_sec = rd32(IGC_SYSTIMH);
 	ptp_read_system_postts(sts);
+	ts->tv_sec = rd32(IGC_SYSTIMH);
 
 	spin_unlock_irqrestore(&igc->tmreg_lock, flags);
 

base-commit: 8092f60a2062c617212ef365fc78259a89286a02
-- 
2.56.1

