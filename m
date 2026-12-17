Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530971;
	b=P7uOGY20bqUIEM8sGfULLC6i5WuZcH2mhc0uLwFsinK37/DzistEIvwujFw/BrYDP7H9
	 D8puWlLkg5jqqR1J0INMs3CAOQeYl5om//gyK7bEVqOkE+kmG+aZcNYvTDTlQP0QQBTo9
	 mIb68KOfNGH4jFUD3+DA5jA8CRg+qUx48ID3OPVduKFf8n7xHh3/6RylAi1bxf25BGaZK
	 +Zxf+Vv1Q9Hmi/WxB1B0NBteKG9FQrDCMIzUywpuTOpjXN3CRrQsMgwX2ybrBKn1A+U2m
	 5QLSJfQxXRZWqfp4CyvWhpia8H8ziy31smZXjqvIHpl+SBd1UT2nFBOLixNLeoHh8Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530971;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=WFIdaKV6aswImWnrk6tbPHDooY79VJswUZNHTneKChk=;
	b=4MEBH3/AJ+0g+gjENGbqar3FLgswe5nUX1J/hqwIq69Mlou9TLAd8ETlepS52EjVyVhb
	 79X05uK/8oOXM1obpOTExE6ieumOkhQox850y3oRZ1BJ3+9MJxkiZFr/5kfA1g8JbgjGy
	 lZ8tAwVrxYfsp0411bJwL0fU3s0inTLb8hbmMmDFtoLFQMMEtuJGc3s7vl63VbZYP6uD6
	 JvuhvMZnMN15YKU7ggxbFT7q4sHuhJ8wpVUoimaQui5aIKYNmdJlyhfkNAveFitJQGubN
	 bhLI+Au6nISmR0nBwBoMY4EC5iSYFAQnhapGk6AO83xQXyOvFsuHhOaHnHDZIg3acoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ENTdccw8;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC677606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 18:09:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC677606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ENTdccw8
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8b271e573adso506311b3a.2
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 10:09:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797530970; x=1798135770; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WFIdaKV6aswImWnrk6tbPHDooY79VJswUZNHTneKChk=;
        b=ENTdccw8ZKcsqdMwnQOXZkOw5cQRZrj9C2U0Xf9xvTZUrKoW/3XFr8whDGwXIPw3HC
         zQEDA382xQNhSAGqLL2pHJpZYTX7J3RCWxFUtqDB4neWm2qlQI03vrRctieLCchIDQL5
         j+LyfljFg5KGpaz3dWcU5FWWdgNoeT/qPng8mlaq2q/K+XaEEIgV5I3N3zoa0uzsEil6
         QaV4YdeKlf62bSX6AFv0QKlO/n/OKAPpQxhYdwUYoh/OGVboSRfV/E4xD5NpTVy7RpZ+
         B8/Ct1ZH9z/OcNh+M8Lj92yeEn7c8uE/am25+guPl4mK6kOzp2IHiTPGUuRYYfscd/6N
         VjHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797530970; x=1798135770;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WFIdaKV6aswImWnrk6tbPHDooY79VJswUZNHTneKChk=;
        b=UAeTOq1KfU7vorsBoOPOi3bWt5s5HEmCrZabyWBzZTAz7KC/5iIho3p4SZnFY5Ys7v
         6R8K2dFun2J6TZJEC8RQRlaToaxpWxvAoQILDhGNdg19HncqpG5ajU4WV2+3yqTF1ynW
         ArVx1Bt0+cD1wPyOtsWpap1jInc6zdpZjgL7DgNmHGHAxjBKFats0ayXqSv2Ayv49AU5
         4bZjvKbxK+R5pykqOQeIFQXTYE/Kt8TvJMJrjvnazrC1tK3hFxNgdTW5VbgcEG0JnHOp
         oCEc3AkBtVVAqauUFivytkHLBmKvQmpJ6KhShLxcXu5r33/h1OiAVZIzNoUjgA8WRFkk
         hYeg==
X-Gm-Message-State: AB4q+uGWBSzN/yQ8mVMcbwmXbnVxNkMmW5IRfNYF1CGzalhcFoS2x5ji
	+Fj+7nMsuwUyOGgWglq0h5jy6KvXfO4kmzu0IPBBRizCJkXU04sgF8l8D7D9DA==
X-Gm-Gg: AZFdTZessNxnVPkQVsMztBGJsHwBSOPEyptCeqw8wvTS11iew9jSb8cN8tK9jgHqPhy
	87sNABQRdfNKnSGS44OVIR1JDhSQPMEDVm9Hv95EdLK8vRQIxzoj8H50f2In50NFhXXthnhpW4z
	21UUbzOVzoziYeOefPA5WVw4gcYPE6DMfZirnTdYx/Zhab7h5G+x9qYQlNDajV6J0eLK/8b3Ecx
	pSL9lpdh2ml7aTAneuXKm9sEbtsIIm41KxLR1RZPUY5uzxqEOkKBGbYCtDXISCvq2JHRTjGk1FR
	a9ExPfHr6rgDXkSxfSI/279BN3rmxfFZhmP3bZxngyX6QCvZ8hjtW3JWsqNBhzD1fO3W0C3++5P
	bzET9pLrFEJ34SwjgxEhaoCKHmSNs8nNG97AJ1Ftu7d8/vamIibY47c5khwXT36dvXFVQWW0kMk
	rzp2EFW/UPEHHbYiT1/FRwVgNG/dEiF+fbardRuvHEuxznlrxDXLt5usaxep4YXP6mkbjKQtFr0
	IQmeuDqs/DhPDVRK179wNrVu5/ebSyhylvaFTJEPIV1HHxzsUERhqD6JYUlwF5wrShb+CmDWYCt
	i0S7VqxU1Tw+VS87Ad+HGBOtw/USZYCu222VvNWs5IWCUrcnOffVpcQHotzO1R3qc6jQawSL02K
	zrg==
X-Received: by 2002:a17:90b:4488:b0:3b9:4904:2074 with SMTP id 98e67ed59e1d1-3b9701f8612mr2355686a91.22.1797530970003;
        Thu, 17 Dec 2026 10:09:30 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac5:661e:3050::4d0:31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b9a35csm16872041a91.0.2026.12.17.10.09.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:09:29 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: netdev@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net-next v9 0/6] net: dsa: motorcomm: Reject isolated redirect targets
Date: Fri, 18 Dec 2026 02:09:07 +0800
Message-ID: <20261217180916.3472398-1-mmyangfl@gmail.com>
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

Port isolation takes after REDIR judgment, but software delivers such
frames. Reject such offloading and handle bridge changes.

Although triggered on YT9215S, target to net-next for low severity but
major refactor.

v9:
 - fix NULL dereference in patch 2
 - fix the missing port filter in patch 4
 - fix extack message in patch 5
 - fix flag veto on lag ports in patch 6
v8: https://lore.kernel.org/r/20261213094446.1963274-1-mmyangfl@gmail.com
 - fix lag-related isolation
v7: https://lore.kernel.org/r/20261211213729.1433287-1-mmyangfl@gmail.com
 - drop rule reloading which depends on dsa core fixes
v6: https://lore.kernel.org/r/20261207022358.37700-1-mmyangfl@gmail.com
 - fix build warning
v5: https://lore.kernel.org/r/20261206022040.4020726-1-mmyangfl@gmail.com
 - reject bridge join that break redirect rules
 - ensure no frames are dropped during isolation update
v4: https://lore.kernel.org/r/20261204101300.3680838-1-mmyangfl@gmail.com
 - do not block hairpins on standalone ports
 - derive port isolation masks on the fly
v3: https://lore.kernel.org/r/20261201081459.2104904-1-mmyangfl@gmail.com
 - compute the isolation masks in pre_bridge_flags
 - fix code type
v2: https://lore.kernel.org/r/20261129115556.1669188-1-mmyangfl@gmail.com
 - recompute redirect rules on bridge changes
 - reject bridge flags that break redirect rules
v1: https://lore.kernel.org/r/20261127142732.1337041-1-mmyangfl@gmail.com

David Yang (6):
  net: dsa: motorcomm: Remove local cpu_ports_mask
  net: dsa: motorcomm: Treat the whole LAG as a hairpin unit
  net: dsa: motorcomm: Do not block hairpins on standalone ports
  net: dsa: motorcomm: Derive port isolation masks on the fly
  net: dsa: motorcomm: Reject isolated redirect targets
  net: dsa: motorcomm: Reject bridge changes that break redirect rules

 drivers/net/dsa/motorcomm/chip.c | 286 ++++++++++++++++++++++++-------
 drivers/net/dsa/motorcomm/chip.h |   9 +-
 drivers/net/dsa/motorcomm/tc.c   |  74 ++++++--
 drivers/net/dsa/motorcomm/tc.h   |   6 +-
 4 files changed, 296 insertions(+), 79 deletions(-)

-- 
2.53.0

