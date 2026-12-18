Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797573159;
	b=17jH8gzP3EIn0EYgDkktZSEzhqic3OGVJ3coWVTAy9UKMoZMibdj6XVJj1IJm6VucOcB
	 Cs78RFM6e2ENVbXSTQ56CFOllZjla83JMEQH0J2TvxTo6UFXKaEcWbQPxMsFYJMdcU7Og
	 0CgpxPMpcxzW9OESQCw4eQ7v3n5WUq6NbULEynB8i3TJRsqfX9cC6DTUpsbT2dHtZoOq3
	 OOhLQcrX4ZDj6nyUiL2kty88nGxA/OWLzBBSo59eMl6sNLuP/uc8jGIhn5/HhbFNCtgVs
	 8ltIfNyPE6ufNm4HbBppHSjYqemSHdv1DfnTSJTrz1QGhRgKPXAdgge3MxIFqhHoo1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797573159;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=MB6kOn3htzcJ2Iq+zFOprsZnWUVP3C5r/BP/ELHgIQA=;
	b=KZMtYZWdG8bS6ZNasnAITrWoxc/0wpaNpZtHIrzfsQsmpsUXnQJ6wBOeeiPO0Zwg+Bsk
	 kdTu45w1wscg54E1WPOVAT89GoUp15p11DGwRNQWUfot0pffxJIIvQ03JFwsmm15E5pSZ
	 xp84fn0hvEzeodZ8IKqjD9Fzdq9NZVBhtixHcoCsOM64h8f9Adryri49AcIOpkGQFOt95
	 9LaDkLhsKDJgv6WRn6lfGkGnNmvUUlCvTymot9u6LVOLekgbnYm2indgRKt5viNplr6E+
	 hwo1HQM9eAPcCf0kXneD5JH8n0UineFZ3c1M8vRc5Np9mGvFGJOtjQYZj6bYL+4k1MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=HzC8ak77;
	arc=none smtp.remote-ip=209.85.214.226
Received: from mail-pl1-f226.google.com (mail-pl1-f226.google.com [209.85.214.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 153B0606A33C
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 05:52:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 153B0606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=HzC8ak77
Received: by mail-pl1-f226.google.com with SMTP id d9443c01a7336-2f066274caeso8831505ad.2
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 21:52:38 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797573158; x=1798177958;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:dkim-signature:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MB6kOn3htzcJ2Iq+zFOprsZnWUVP3C5r/BP/ELHgIQA=;
        b=1Oj+wb2hm27rwhsOwt9KHC4phuiW91byS5QYXFOOo/1ogV2FG6ZY9ZxjO2kJR2xDFI
         FqapSfkmm/8ua3d3NI/aM11XZ6R+ucM4mg5TllVjXBRgs+ZpBbQYYiKv0n7NiKOK5KwO
         pZrvIj39MndCNEF8uD8vWoMohKRAcBm3jgShSKSk6LU71+Umhc6tSBThcUtPJ3vKbRDc
         Y61bZl/WKxVmJGbPlYvaikzZpy6hew5OONqvw/XQuH/rmti5vRSC3m+RpkD0moqAt5MA
         trIrHO2cfRUAwWgNVH+R4l0/OzP31Bh11KTyOm8ZU/WIcTkaMiB8r3OF6R7flBHTFkmL
         HyrA==
X-Gm-Message-State: AB4q+uF0JPSTF5lVwhjbVVssKt6cgBl3cp7wYs9iIVKZ9uKkzlS09rMa
	tlMHgZa12mX0fSqx7Nl2tCtDr8WvO5nsFnzAAxIy/U8pHSpU08WxiLKuc6iLaUOzDET0N3CnH+Q
	LeEbGwcACNQcaulplI2rvxC2tTyDonZZgVE7J54Lco+jILZ84W4mWjgvKy/B6BE+CipvEVB2ln3
	haBOOdgL+6g+fPDgPdt9orxOO/LrCKGZrZoJSmgTzpzyjdzqyha3lPlN1GxQQxDLwjsuOHk9VKy
	9gQbHCuEA==
X-Gm-Gg: AZFdTZem9MRJbWK9p2ABFJDjRouz4zx48tPHegWpFvAXuSVHFXagUYuqNgoa1+A3ox4
	tc0DEAwzAblmgYL7fgr91jPN3FBi6G3xtsFF+zy3g8Mx7yADtdJUvIvkRnNBth+LVkGXAGGyEA2
	D3ESMi1laE+Igd+MuMr/phv5wWk2GNz39M4Ax1pQ1/c1G826S7o2IJHqO0jhVFEf80T7bA/bmLF
	wqoFssa2Q/Pw4f3bTjnDKDi8fLee4O9SurdBYmQLk0DS/hCmAm3EpRTVrvHhsgz/8RuGVuI+ove
	/lwOD4+fc58CBW8bC1RqfLDJyxGsuRehpZN9PkHCtMaH42VBJSjAJgJAQSO5SfsiCCK5O6SQ9CZ
	n2Tn2+MADymzeuWV1OLfAKsvp3qbsyDg/STyGOJtcDY8T+YRRKV3EVHXlx4RrxBqbO/HmK818uW
	iJRkWjtcWB1utMv3awuXrjy7kDKC7YrckCQHR0rJZgPMLF
X-Received: by 2002:a17:903:37ce:b0:2e9:740c:36c with SMTP id d9443c01a7336-2f548eb9b18mr36625635ad.41.1797573158254;
        Thu, 17 Dec 2026 21:52:38 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id d9443c01a7336-2f509ba0dadsm4335585ad.34.2026.12.17.21.52.37
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 17 Dec 2026 21:52:38 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f0ac2d8225so14721185ad.3
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 21:52:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797573157; x=1798177957; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MB6kOn3htzcJ2Iq+zFOprsZnWUVP3C5r/BP/ELHgIQA=;
        b=HzC8ak77pFWvgV/e5Wp+UNOrlbdO8ozieg8hDEburFkHq5LZ2HHa5BUjhRfUwhldjU
         WFqKhNaU4J/pAIZUOhHyIMygqIkxYQqGmmp5CO7HDkjtENPtz3zb7xPkeVobG5vxwClu
         UAl79LLiXCRXPn2lkkiXLm+kD+YVV3IV6z7W0=
X-Received: by 2002:a17:902:e851:b0:2f3:fee2:53dc with SMTP id d9443c01a7336-2f548b6c25amr39065565ad.13.1797573156648;
        Thu, 17 Dec 2026 21:52:36 -0800 (PST)
X-Received: by 2002:a17:902:e851:b0:2f3:fee2:53dc with SMTP id d9443c01a7336-2f548b6c25amr39065285ad.13.1797573156030;
        Thu, 17 Dec 2026 21:52:36 -0800 (PST)
Received: from H5-S1 ([192.19.203.250])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc439bsm90780925ad.57.2026.12.17.21.52.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 21:52:35 -0800 (PST)
From: Vikas Gupta <vikas.gupta@broadcom.com>
To: davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	horms@kernel.org
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bhargava.marreddy@broadcom.com,
	rahul-rg.gupta@broadcom.com,
	vsrama-krishna.nemani@broadcom.com,
	rajashekar.hudumula@broadcom.com,
	dharmender.garg@broadcom.com,
	ajit.khaparde@broadcom.com,
	Vikas Gupta <vikas.gupta@broadcom.com>
Subject: [PATCH net-next v2 0/8] bnge: restructuring and enhancements
Date: Fri, 18 Dec 2026 11:22:17 +0530
Message-ID: <20261218055227.1230321-1-vikas.gupta@broadcom.com>
X-Mailer: git-send-email 2.52.0
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

Hi,

Patches 1-2 change the resource reservation policy so that resources
are reserved only at probe time not during open call thus the driver
no longer reserves resources during ethtool operations
(for example, ethtool -L), so these paths never request resources
from firmware and cannot be starved mid-operation.

Patches 2–5 restructure the NQ/IRQ code so that commands like
ethtool -L have a cleaner implementation.

Patches 6-8 split open_core/close_core to handle OOM gracefully.
open_core no longer fails on OOM — if a required allocation fails,
the driver keeps running with the existing configuration.

Thanks,
Vikas

v1->v2
    1) Refactoring increases the patch count from 5 to 8.
    2) Addressed Sashiko review comments.
       https://sashiko.dev/#/patchset/20261212085541.500764-1-vikas.gupta%40broadcom.com
       https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261212085541.500764-1-vikas.gupta%40broadcom.com

Vikas Gupta (8):
  bnge: rename bnge_napi to bnge_nq_info and bnapi to bnq
  bnge: remove resource reservation from open
  bnge: factor out IRQ affinity helpers
  bnge: rework NQ IRQ handler and naming
  bnge: keep NQs across open and close
  bnge: introduce bnge_dev_mem for OOM-safe open
  bnge: split bnge_open_core() into phases
  bnge: add ethtool set_channels/get_channels support

 drivers/net/ethernet/broadcom/bnge/bnge.h     |   22 +-
 .../net/ethernet/broadcom/bnge/bnge_auxr.c    |   21 +-
 .../net/ethernet/broadcom/bnge/bnge_auxr.h    |    3 +-
 .../net/ethernet/broadcom/bnge/bnge_core.c    |   46 +-
 .../net/ethernet/broadcom/bnge/bnge_ethtool.c |   85 +-
 .../ethernet/broadcom/bnge/bnge_hwrm_lib.c    |   47 +-
 .../net/ethernet/broadcom/bnge/bnge_netdev.c  | 1627 +++++++++--------
 .../net/ethernet/broadcom/bnge/bnge_netdev.h  |   84 +-
 .../net/ethernet/broadcom/bnge/bnge_resc.c    |  969 +++++-----
 .../net/ethernet/broadcom/bnge/bnge_resc.h    |   56 +-
 .../net/ethernet/broadcom/bnge/bnge_rmem.c    |   46 +-
 .../net/ethernet/broadcom/bnge/bnge_rmem.h    |    3 +-
 .../net/ethernet/broadcom/bnge/bnge_txrx.c    |  140 +-
 .../net/ethernet/broadcom/bnge/bnge_txrx.h    |    8 +-
 .../net/ethernet/broadcom/bnge/bnge_vnic.c    |   55 +-
 .../net/ethernet/broadcom/bnge/bnge_vnic.h    |    1 -
 16 files changed, 1716 insertions(+), 1497 deletions(-)

-- 
2.52.0

