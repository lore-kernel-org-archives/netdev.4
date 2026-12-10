Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796864841;
	b=C+FAoNrwbwW7xgBq20CkES4g5CHjiOrBaFSsL2UJ4pp8eASIj8Bp60MXoGv2wdZfU6Ak
	 EYlfD+zQbcoTNIFxfmu20ECeqV4G6M6zov5enWgxK3lKOFRFh8sKx7Hn7dH5mcwVBAp59
	 LeCp+zyXozjONv9DjUhfQbDffIPqH541J1042i0yfaC+eA7WMHPZ+8G+z54aufHl0cYCs
	 cpQ4OHU/L+d30f+HpZ7hnKE+17cge67OoO2kmlonOJ8tCut/bglmJwHRR5y+L5U6Y0TYq
	 dHT0LO5duWP+GlzKT/ffD5J5XjHUkKyOHm2AMkKPRkxWO85DmJK/mr1uEyDfNGLN0+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796864841;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=lAfUve4YAiqHUiNuVF2e3O/oKcCbPw7E+WW8huiZCpk=;
	b=Evy79A+ZjyfmlAULk14apJfOqLxD67XHZUycJn0EtGS98BIHfRjkIeZ0ZrUldz/ZA80g
	 6V8FBl/hhLMZSm3MCwB51eY7W8TvsVzKO3tR8dIBUzOEC08R7NWzZi9brhRme8o9UORx8
	 foUkRmkeHBcrOGvTxjVIaXRUnrdyKjGsPClIIUze4Ss5/+ZOAxznTBz2/bsOdOh+tHn8Y
	 ZHWI5cZjhwFHbGuk5lEJ1Fh1R3EXyoBNiDLyBiFHzjJ+XuoTbCMf/anS3mHU6ADEXf5qD
	 lova8pWCZ6DavqnjT99Ek5KsvbGzul1465cKlTOBkP0ZFQLezEFESVDHJGvN9y3F+Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bDJTEeLj;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF184606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 01:07:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF184606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bDJTEeLj
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ce16b3e3f93so53187a12.2
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 17:07:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796864840; x=1797469640; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lAfUve4YAiqHUiNuVF2e3O/oKcCbPw7E+WW8huiZCpk=;
        b=bDJTEeLjCHN9DZIfLttHFkWHt24g6bKu5nDVBScWsuTny7ExSmtADYh3LImhLNBqW0
         gYS4Muan0X/0SWP0ANbIGXKCHTnqI1FMwJuJV9pAo2TNQF+TObW0sdZvwQw1usSlFWEt
         8VMKX+O+1VSmRQanvRpUcLK2E2+f1VLs2vM8GGOHQbuBzrQX3Mk4EN9zfCT/cYbFnYlG
         ZmEOuSoMnZv0EJgqp/+voZJglOOiPLvSekrxqywDR9I3VC8glUGw5dkapCR7n2fnU7Aj
         4vukg//zdORH5rZqwyIMU/vHGl0XY7+Tvc2KKKVnCEFLjABtPXDLdzT9mXmXxVhIGKbG
         J+/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796864840; x=1797469640;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lAfUve4YAiqHUiNuVF2e3O/oKcCbPw7E+WW8huiZCpk=;
        b=bQFe5aaK76d7W2cDvjbR6yvSNrcCVNwteIQGIwtKhxnaaqcSJtX07NeIqouBtOl96f
         6jEQ1tvae5uTac3bxFkyu1Yq9lXnInKVtP3TRmH3hJuWnYQPjHPZSMNJZV6qDEUdM6p7
         i1xKm2Du/v3NpYLdjU/UDLmpgljovc8dROf+uXxCU1asRlDsHYzxmX/XP1i8x5fleon8
         l+vqZPfNLa8a3d+FmQab5tRjNo+tdirdHiRY/sDewTD0VadjyYQeMU0SnuPuzrD7TStz
         7u4fJEySK72gW5Qrefh24/IhXVk/Z8c/UzzlfRKORgpZw/aCPgHoWpEFJ4LaqFVwjur/
         TCaw==
X-Gm-Message-State: APuU4Z9VghtgeDgZrAcwH9cU3Vzm3b4ydD3LHc7tHg4wAp4zh1OsSTPu
	gutAXLGfas0YPQ9Ag1NscKG5NeTJyDjlLHUNB/c5ZVTLO5DEPaOVTNZx
X-Gm-Gg: AZFdTZebN5wuU7ifC+4hCBAA1Wn0zb484ySzmNiSzjIj0dAheNOf4IdLHPQl2X1Z+jA
	AHIMJlYVBCbffv+BT7fz4wvRqtVXjlBbLBwNohdj19pO0gPuStDs6s5TDEYLoNt8zKjd1x9gj9Y
	oEsUmUX730qXDufMu29XYdiAQPMW56a9D74HiU+wx1kbuAu1ed2WyEUgOYl6S+zOXst3QwBzi76
	ObsUr1OsYiA3KELzfK068S2wdM+ns5LU8dkbo/G9OtA6Hb8OwBZBc+DmvUF+He3pQvN57Y/K/cQ
	UPxCq87bRKniasqc0qCD5lhjb7ZKO3agqJaNpj55Gwv4VP/VAmj1h6YSwTZ+c4Zt2KdU5qzo+Yx
	m1FS/9OYzfxh0hi+Ovp99TkOEuhMrCewPQ0jm19dE32RP37eRNqhXDeZCEbdcKMquTw6G7PIu9/
	2UJdIS70w4TLaJzRG8hBstteOZKdXL/pedEv6SZKD0UfptlK3xAcwRi/KPl7R4cUS5L+9ON/wHz
	NVV6NnSd7ZohWbsKaRWkp8R+Zqua9lL0dWWT7DwfN33pezi8iWlno8zc1V+FvDIeBaPsDS9Kgxf
	5N6HAH4hnHpvnGKo/vbUWXkgWc+7mOvS37uvctyD
X-Received: by 2002:a05:6a21:66c7:b0:3e2:a07b:f383 with SMTP id adf61e73a8af0-41c5c9a698bmr4068119637.70.1796864839949;
        Wed, 09 Dec 2026 17:07:19 -0800 (PST)
Received: from hjkim.. ([114.29.144.232])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce173b7feedsm2434691a12.3.2026.12.09.17.07.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 17:07:19 -0800 (PST)
From: Hyunjun Kim <rlaguswns901@gmail.com>
To: jk@codeconstruct.com.au,
	matt@codeconstruct.com.au
Cc: netdev@vger.kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org
Subject: [PATCH net] net: mctp: propagate local route creation errors
Date: Thu, 10 Dec 2026 01:07:13 +0000
Message-ID: <20261210010713.56011-1-rlaguswns901@gmail.com>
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

RTM_NEWADDR can report success and leave an EID without a local route
when route allocation fails. Create the route before publishing the
address and propagate errors other than -EEXIST.

QEMU fault injection confirmed that RTM_NEWADDR now returns -ENOMEM
and leaves both the address and route dumps empty.

Fixes: 889b7da23abf ("mctp: Add initial routing framework")
Signed-off-by: Hyunjun Kim <rlaguswns901@gmail.com>
---
 net/mctp/device.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/net/mctp/device.c b/net/mctp/device.c
index 9f76ff092..c55ba5a3e 100644
--- a/net/mctp/device.c
+++ b/net/mctp/device.c
@@ -229,6 +229,12 @@ static int mctp_rtm_newaddr(struct sk_buff *skb, struct nlmsghdr *nlh,
 	memcpy(tmp_addrs, mdev->addrs, mdev->num_addrs);
 	tmp_addrs[mdev->num_addrs] = addr->s_addr;
 
+	rc = mctp_route_add_local(mdev, addr->s_addr);
+	if (rc && rc != -EEXIST) {
+		kfree(tmp_addrs);
+		return rc;
+	}
+
 	/* Lock to write */
 	spin_lock_irqsave(&mdev->addrs_lock, flags);
 	mdev->num_addrs++;
@@ -238,7 +244,6 @@ static int mctp_rtm_newaddr(struct sk_buff *skb, struct nlmsghdr *nlh,
 	kfree(tmp_addrs);
 
 	mctp_addr_notify(mdev, addr->s_addr, RTM_NEWADDR, skb, nlh);
-	mctp_route_add_local(mdev, addr->s_addr);
 
 	return 0;
 }

base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7
-- 
2.43.0

