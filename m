Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414367;
	b=wOeWCaffR6FN/CRSCZvVqIBtmsqAS8PPTOYXB+/e6LzW8Tu6MjZb5pE1OcX+UAsyXjL8
	 LUTZoHDjtU7+hOw8D3N6kB64N1FKo03dRO0rpVqfXJGe++MlURx0sbfzExJdsG6J71GD3
	 RpB/myhuL4zfI406LMZBw1BSm1hYSKR1eQxObcacfr9FEEdoKR6bXnvdmlB2TLMDuNDxK
	 KXx/Fv2ADMWf89k5lzGTAkqwDy9Dn7U/XRaRZgNDjNHEtFaSR1PhCzOKzWg6c+2LVFSWa
	 q9JgtkUtsjalYRYx3xGuntp6t3gGBKReELwhF3s2nHD92/yMEM7NhuB6MbY8kyLEhaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414367;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PhAWtVVdlb0XdfU5IfV6MWcnGUriVh0KCAPGSTFJ+dQ=;
	b=yWHJU9BeszyS/Vz7zN8aOUTcsmg+s3m0n9wAieW9yTSLwUSdbShyUBOwrGZsnNL2iQVz
	 RXN/J5DZJId5mTnzAgSP0H5PtSdvCypxV0F+44FMbi6DbTb1hzxnYYfw+rJ7sDYif1dGx
	 eK+IMO9wj2PfKbbXrgtYd8yV/jypAyXErBmyXPLPmI6NUITpnlF6Daks/7OFQUthsrX2H
	 LG6jXMB2BXRza6DhuTAeiQAG3PZ+qWSDsZCCZFTZ2OonXgVpExQCrBGdtBG2+o0zgzpk+
	 6PoFZ1cnHm5jYJaU6YWLjb04UNG0B8ZN+y5Gg9/iHw0dd5R58K/vTrBq7Q0cez6r9dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F+5QsnQ0;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E8F9606A322
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 09:46:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E8F9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F+5QsnQ0
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce1b8d16c31so920680a12.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 01:46:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414367; x=1798019167; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PhAWtVVdlb0XdfU5IfV6MWcnGUriVh0KCAPGSTFJ+dQ=;
        b=F+5QsnQ0vc77eABfvcNDhcR5qysGYMkojc/K9RN8K/JNl7o8CEYp4m2vlgnA/LigmA
         bx9ytxku8aJypRb301sbRemodPO9BcBNraOw/A0QGVAX9q7rGCsYvpMbjwUvoR0jne3D
         oBX5LB2mgw2t2qsC91rJpkSZUE9VIDxLlHg78yZer3Bp38pScHtVjBLvusDq1MRktqpH
         QWst0g4G9uChc0TYq+gYQeitpjTGhtk8ywxOGBeQDhdEE2bZ0gS3DREfYIDHBpi3Jnf1
         MQcXhIbJnIVOF7J/ALXn1GO5RaQsHHgVYuDBN94PcF1cBwcsPeuExA8xIcDfP2u/BN/h
         G4JA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414367; x=1798019167;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PhAWtVVdlb0XdfU5IfV6MWcnGUriVh0KCAPGSTFJ+dQ=;
        b=HBiX/Jo4rWe70EGfom/nQTjdKh4gs3OL9FC+OHeihk45KC6YbZBkwggjYp2dQrxHUA
         VEGn3vGmH+swO1PAYKgX8xkeuYOl4P8fYuD8JN9WeJnMyMUgGK8IYrZguRV1LFpPfq1f
         tSpB3pKsGWS+p3a9OESuGD+khX0+uxYzuZukj433Fv/7fY+PBBsqoHrPFuI2cy7tWlpw
         BbIkxs8HMf5T0jjXQjdAZcXipIfTtzdHaa+BFByS84nD+I4Q5NR8quvtEZFN678iUQ+f
         v3+LJ2uWf2UJmBU3VAtBxdMcg0lfwrpEV39W+dYeb9qF1GFDtQhwX3vhhRF/CgANSw4k
         zGTQ==
X-Forwarded-Encrypted: i=1; AL+hErGAHI1jhOrGD8LGebXguevJxjPqdybB9zhZ1P1c8VP9ZUQbaEr41XveP3G7PeRFYkPeoO8P9G0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHzDe2aMw9/lbx5LL6KpEUbhYpLEO5OiYoWZRnlYFc9lTplaetR
	5JiErfW92Nzfo2/h0lldkssPP6NGCLZOO1f27zG1yG3Uk3NDhVLlTt4d
X-Gm-Gg: AZFdTZd7KMdSEbDuG4RSnhqatnlqVpGz1QmywiVBDWaUgD6w48oKZh2zoB+Kk7I6R5C
	t+6iIJYCZrK9oJJBJhbYsCNJPsNZ+eQSuxDf5+eo2C+Lp3I9vacSDHm6FBFRztpXQUVmFTdEti9
	2RCQmHvzb2QuVmWRiM0MPm03OfrSbHdGvu1ONS+J/RKS3G6K+RU6u9noaQPyyTKfQju9y9wzxHo
	osqW6gL4kSkOotZqU9W/n7wBzwV8rFz6sCtHPTok+FG0NDMV7/vc9ktCPbTGRm0SOTRashJEcyr
	b/KVzcMZnHuDHOTzqzJD74by1se1SaoYaFeIv+3A8Do1IbaTxLTMz+MnDWqHXVa6RkqY9kHMFZm
	/ngz9QK1LwOpJKBHE9moUytVkmomQd0bhFydOzkHtaWf6J8uspyheDorcKfXcfAhvlvgs+JKBG/
	HJZTTnQDypdRggVH5/D3uFfoOHFWBl+nZFCySbSqpHUbaaOTDeT/0ysnyaUKS+/b2K9fPE0TQQ1
	P5NoYBOOfRm23B+qOTzT7S3y/5/9azFjktsZQCVemVOqctIInXxgIA+nxinCPmuI7r88pQcV0HB
	Z/8xekGmbfBUTE19hAO4//B32F5k/Pm14iOShtveyJ2+49TtND3rDQZJPK0CHw==
X-Received: by 2002:a17:903:94e:b0:2e8:c331:fc30 with SMTP id d9443c01a7336-2f51f2f7e21mr16141335ad.69.1797414366668;
        Wed, 16 Dec 2026 01:46:06 -0800 (PST)
Received: from shan-YTG-XXX.. ([209.33.166.175])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9f049sm45311485ad.47.2026.12.16.01.45.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:46:06 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: ShanShanZhang <shanshanzhang711@gmail.com>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	linux-wwan@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] net: wwan: iosm: Use raw spinlock for task queue
Date: Wed, 16 Dec 2026 17:45:52 +0800
Message-ID: <20261216094552.138081-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214163824.dlCTbF2I@linutronix.de>
References: <20261212101511.82121-1-shanshanzhang711@gmail.com> <20261213075000.99999-1-shanshanzhang711@gmail.com> <20261214163824.dlCTbF2I@linutronix.de>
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

Hi Sebastian,

Understood. I will state explicitly in future patches when a finding comes
from static analysis and no runtime trace is available. I have also added
this requirement to our patch submission checklist so it is not missed.

Thanks for the review.

Best regards,
ShanShanZhang
