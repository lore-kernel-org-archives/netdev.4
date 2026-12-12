Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065755;
	b=x+SAvN2tsIwsQIRs8Zkrl3OzesG1BBjh+xa0xoQxg4Wtpxn5MdhRYeZoNFz/9qlB9GnM
	 ALv5QP5CzrftPGyJ1teyQ7VERYkk1xzljEnoAG9K40kOUrqhaDMbEF1vfiMG6Q+cHZQq2
	 vagsHhnRW1H7nS4EkjgLeWmRfy8lKQBl+BWM3u7KgtR+e5WY92kBAdHhrDkgRSWI2Ys6i
	 NWjy/Y/7Hfj9p9+lXY2+hFu9hWb9/6Ocbh2S0e5JDagnO18m2NzRr8O5pni4qtvX7KU3u
	 EGEt09nLbMfLl0KOyiJs0IT57BokHMong3hwCg6olbcMxzMdhdIeER4upDfgiFRbvgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065755;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=DcUC7LS67hiKvo+6RL4RBHxikJIVpAsrcjslTbeVock=;
	b=ZwlEa/35gsZQc0qPsdzKdNRGX9ZgvngAT2tzQPdia2o/03kDQGB9/KqRvGGXF030dEL5
	 Llkc9/dlVgoVJVEJFjrNu/bRgOyCbWMEdGf/PAt0n4hu8Zk459oIcy8p61Uwrv0tmCV3o
	 owgrTwUQfUKzL8GsORBI7ibDnhRMYnZI7DgfHEGbo36olS3wVfiGEVsBi4tqoctTGxZ39
	 r5WLCSsNm6MD77Bz5evyd4fWiERpom/CcmhUhqWi9qReptK6YdisRCvQa/w9dliB2qdH8
	 A+5kvJAHzpdb1Zp9xHjb20ijPkHjo5qx9sSLBFhd2OvqxjX0TbBgUoZBhaF57C+Qn5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=GuCZTZWo;
	arc=none smtp.remote-ip=209.85.219.100
Received: from mail-qv1-f100.google.com (mail-qv1-f100.google.com [209.85.219.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C21E7606A31A
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 08:55:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C21E7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=GuCZTZWo
Received: by mail-qv1-f100.google.com with SMTP id 6a1803df08f44-9213922de73so31609176d6.1
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 00:55:54 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797065754; x=1797670554;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:dkim-signature:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DcUC7LS67hiKvo+6RL4RBHxikJIVpAsrcjslTbeVock=;
        b=fh3CwKybsV0xkLKmxS+Idt7Fm3w3lDMihCLen4idMTeGVgdre9+DSU1c2EpcRBgUj4
         1PU4qBItgCTN8GwuUDXEW+fTtc8X5vmWSymu4u4Pi0sa537rdRJWdYrbqgQgz0M7DUcp
         AjGhNxF+RdHogZtnYQdtW25iwCwNS2d9ckgYA5VIUbrDMzgMYhqfh8OZkl6bz1tCDwC1
         K4bkEPrjGLaDh3leZPjcBCbjCTW4Oc2tib0VBcdjzDz3NKVmyREq88z4iT+Z/C7JpqxY
         ypjPKsuHPDV5tdYQeAtM0UuPFwsVZuQJVTzXaeL1kdeTlqG/CMBSct0iGNaq8fsDkgwe
         42iA==
X-Gm-Message-State: APuU4Z9ijl7vZ7gbeK4LoTbWu7RiHrh4i74j7Bze4g4Q/weZO1jhEwMM
	e92p+gHICy0BbTOQNrTazNqFb32ArTGvOVaPEwiYW3Av3cxill8W4kwSxgj2ocfr4QNazubx1nc
	nWaLFBd4DaroIk8YoKIMD9PTkj8gSIIjWOdAeUWIsR4+FeMAYnKGiMCRT9W9VO/T9BPJXtJvOyx
	n2M3K3IjrMfMB8VYDDx6YGrdbynvc2bahuOoc05r/WuFH8vBNKDLsTDXpDHqArLaZ64EATZ6SI1
	JlKzvPEhA==
X-Gm-Gg: AZFdTZdisI5PjJweC8p6d97/8Zx5SOeNkOSNKNNpGi0NeyNfd3UCIIvsLYyV8fbNsLL
	Rh7xXSCQi/+qxkGQQ8tm1VYeYMmnf0yGlgyOFJwigNxiu5j2OBZmWPeHgwl37P5zOdJgkSJtI9o
	SdQfZzm8gviaQ1ZNVwt2Rhu3xm+GwRgsoGGmT2KjyT4JvrnRTaePo2F40YDGp/xaG/eRGSkaGa+
	Bmqh4rt8Gcc9hlk50Khr9KIiJA49HFLj4NOLFzyWiLK8e7ku4xJfdL9ViEvnPcOg9FFp5TPD8RP
	YzukvVKOBlCJYEPiasyQL6DedL+g35ff86wow2HaFdQgkSWceQ05wm1v1c3PezPAfsIA67n+jW7
	gbqY4J8L9L188H81JKxYG4NqVsdi1+rPXU8XkoC8qwkCJcGvQ9QdIFzkpzg==
X-Received: by 2002:a05:620a:1a0c:b0:949:f895:1845 with SMTP id af79cd13be357-94afdf4e21emr132811585a.74.1797065753672;
        Sat, 12 Dec 2026 00:55:53 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com ([144.49.247.127])
        by smtp-relay.gmail.com with ESMTPS id 6a1803df08f44-923e3d223ccsm308346d6.3.2026.12.12.00.55.53
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sat, 12 Dec 2026 00:55:53 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386c3309469so2910997eec.0
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 00:55:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797065752; x=1797670552; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DcUC7LS67hiKvo+6RL4RBHxikJIVpAsrcjslTbeVock=;
        b=GuCZTZWokm9M9Si0rvzbY5h7okZrMTTi9Ukq8vjFFdEYl8P3agFbm5nj+cg/JywXY1
         QO0jVQDzBulaBfPTJyOfc8wq+hLoZ/i32jl+fmtnXg+cJk2NBjJ7LZfviokvUpV7+rvy
         gQjN00URvYX+ilZmSCmkl0F4MvpS6WuQRi1Mw=
X-Received: by 2002:a05:7300:b584:b0:386:c6f9:b56d with SMTP id 5a478bee46e88-389f6341b3bmr1375847eec.16.1797065752344;
        Sat, 12 Dec 2026 00:55:52 -0800 (PST)
X-Received: by 2002:a05:7300:b584:b0:386:c6f9:b56d with SMTP id 5a478bee46e88-389f6341b3bmr1375817eec.16.1797065751700;
        Sat, 12 Dec 2026 00:55:51 -0800 (PST)
Received: from H5-S1 ([192.19.203.250])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770a967sm5557193eec.26.2026.12.12.00.55.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 00:55:51 -0800 (PST)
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
Subject: [PATCH net-next 0/5] bnge: restructuring and enhancements
Date: Sat, 12 Dec 2026 14:25:32 +0530
Message-ID: <20261212085541.500764-1-vikas.gupta@broadcom.com>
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

Patches 1-2 change the resource reservation policy so that resources
are reserved only at probe time not during open call thus the driver
no longer reserves resources during ethtool operations
(for example, ethtool -L), so these paths never request resources
from firmware and cannot be starved mid-operation.

Patches 3-5 split open_core/close_core to handle OOM gracefully.
open_core no longer fails on OOM — if a required allocation fails,
the driver keeps running with the existing configuration.

Thanks,
Vikas

Vikas Gupta (5):
  bnge: rename bnge_napi to bnge_nq_info and bnapi to bnq
  bnge: remove resource reservation from open
  bnge: keep NQs across open and close
  bnge: split bnge_open_core() into phases
  bnge: add ethtool set_channels/get_channels support

 drivers/net/ethernet/broadcom/bnge/bnge.h     |   22 +-
 .../net/ethernet/broadcom/bnge/bnge_auxr.c    |   21 +-
 .../net/ethernet/broadcom/bnge/bnge_auxr.h    |    2 +-
 .../net/ethernet/broadcom/bnge/bnge_core.c    |   46 +-
 .../net/ethernet/broadcom/bnge/bnge_ethtool.c |   66 +-
 .../ethernet/broadcom/bnge/bnge_hwrm_lib.c    |   47 +-
 .../net/ethernet/broadcom/bnge/bnge_netdev.c  | 1539 +++++++++--------
 .../net/ethernet/broadcom/bnge/bnge_netdev.h  |   83 +-
 .../net/ethernet/broadcom/bnge/bnge_resc.c    |  971 +++++------
 .../net/ethernet/broadcom/bnge/bnge_resc.h    |   50 +-
 .../net/ethernet/broadcom/bnge/bnge_rmem.c    |   46 +-
 .../net/ethernet/broadcom/bnge/bnge_rmem.h    |    3 +-
 .../net/ethernet/broadcom/bnge/bnge_txrx.c    |  128 +-
 .../net/ethernet/broadcom/bnge/bnge_txrx.h    |    8 +-
 .../net/ethernet/broadcom/bnge/bnge_vnic.c    |   54 +-
 .../net/ethernet/broadcom/bnge/bnge_vnic.h    |    1 -
 16 files changed, 1655 insertions(+), 1432 deletions(-)

-- 
2.52.0

