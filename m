Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044138;
	b=vK03LtkJTk9ExREfIUkK2PW7VRCWgRkiAnwBdB28VjcskpzUVXZRfXD8dO4iLzD1H/KN
	 B3akKJ65AyBlF+Bn4KcmE0XL5psL5D70bCiwbuXbGWxUL3v0BmFgjp7RbRCKHH02TcRiB
	 K32K4Ot3/tvbsoQHo5sGAiFZy6+D6QzRw3Ax5moNKPhunS2gspHp8cQEsijBWnswvoV9R
	 G8m79duZHmKCdqUZPK/PsQvK72tp4ULY/kEqgGzBm4mzBeXF0+5lFkO2nglQam2ECnNUi
	 Dwf8B29scT7n4z65pv4+DL/rvEwo1ibIbUmmAeg0L41QshpmPB1N7DnRg6yDV+dBVfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044138;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=D8VVbSUxWOiDScODeiAwhTHsmMCd/of7YG7Of60e4m8=;
	b=h0U8S02xlXdqT3pQ0TL9gH/KSlA1bjUKeHPZoGUaGWAc+JSUOi4NNBNg6nhUL1O69M3v
	 /xgZgpNaIRlm/c95n8GBgCAP7XToB91wwZET9a3g+M8+SMvYZgOTbYThXgCVLtl75zjQF
	 i2OZsOmIri9FEF1meyeZXaepykaJkyQlsI7DNguH3u3GT+6PZpVDeRqc7MLXei8pbBXpu
	 1J8cuLQJGt6ZrqSy21b742B9JL6qWvOA17PL8JyuwiNI+SuzizhrWV3jNRvsyEtc/9i+I
	 z1sMZkLhPJb06YzsDbNauRajo1jjxiwlc8cyanMebSTjNuX1yt+Aww2P2J/q/3I8XOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wpsgP5Jc;
	arc=none smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D37F3606A32D
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 13:08:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D37F3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wpsgP5Jc
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-67dae7d3f7dso12037983d50.2
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 05:08:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796044137; x=1796648937; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=D8VVbSUxWOiDScODeiAwhTHsmMCd/of7YG7Of60e4m8=;
        b=wpsgP5JcP4zmvrwhD+VYAX96LJ6xYS+V2EtlH/qA+loMZw0bNrH4i1zgtoWxmMTfhr
         MWbmJEE0YPtUMVOLLz/+OTqaFi4Y+OoO1etuMt4mGYpfnQxKOnwoeyjQWYsiOw4tK2fq
         8QbZjG23xITnIeH9D2mdsGWmYUcW4uvAvLgO3UiuYMnJmr1QxyIeMVFrdUdJWHFgp/T5
         qWxU3gdpdp8vx21yXa9+7yQmM+t8N2xGfjjdCgloSMFyBZTnHSbZohVAxGC7yRdE7Rj6
         hzRUQzyrTEaDNJGYxtMt6GSVTHDn+/WqzUTRfIKLwrOPSk4MInDsL5DWp9+GLR/yoP8B
         Pm7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796044137; x=1796648937;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D8VVbSUxWOiDScODeiAwhTHsmMCd/of7YG7Of60e4m8=;
        b=kgZPLO0Y2JCtwNx405zEmLixjejUuXQdpUmKb4WwTf+gpShjbtg4juxVvyOWyTpiUn
         CNuMnKFG0r09j5IU9tvYSjlprw2O9Zz1fWe6dqjBKM+YgK1E3a1oqFEHoV/CjWyIVgYw
         7sJ0R5Y1b9kWXRjoXdjIHKd5qY8+yYAvF+5a6CP0Ks+9Gn7eKjpxHy5pjpRqkGb/Cq9K
         uScq0eUUxl+ihTCZO7umx4LWC7P5/BigtECdh4fthLkaK2snL3VK5F7+aKX1HmDLfPNz
         J4v7ao8g607emo1ZEims4WqoEQy8vJZvPxhTbYVUKK8xUc7cM8YBGLklrduemsKJOntV
         ribA==
X-Forwarded-Encrypted: i=1; AL+hErGRC3Oetot2UPQxKGxke7XCrrZ8IP1FFTcBaFJQoWWBxPcpUkyYocU9y4RvJ9YA6m/0R0ouYfQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z99lMa1x7PKmZGfCBrzMivtqG0vp7fUPtdRJmV1/K8cc/hBpMaD
	UewvWeQbToZGPlj1nKkTXDTJ8qg8BzQFK73BO7u6pOhJ1DnKYwggyjWApi0I59nY
X-Gm-Gg: AZFdTZc+JNE9/6T5tuH5gVFxmSt0fyjU8o4zhks+VN/oUrxySNsuwuyG74/fyOon0Fy
	rP2LbKdb6a5ItWHDKRDuYII//E9c8FLYfKiOkVNhiINtvogm/DwPVj3OdU6bjjnhvkV6S8MCD+o
	lELsXfSNow2l/d1OZn4Wgl6fH/ahJYpcdZijIMGNTs4kNHnr5BW2OlMe2rFeJfZu3rJfDrUXR3b
	bzWTM3vEKTAsrz8CLnldz5Q/QYj4yx3yZTRK2gsYDxQEatY7bzZBl0kDZR3Fqe/OksjIsVMP1yV
	Doc+wfJCkvG0xClrUxRl6tFoE1J742mmTHXm6zYJOAJGxfKCHaPAsdOaQtjaf0H0rqE3Fe+jUV5
	fjn6cSD3sKO0XbmilzERub7q4EFjhCBscTWxkOUAQwoM26O17S1C6VlNYHGcSBWMWX4zEpSUbMR
	65yOW24PnO116jmq/yWjUO6t88pHVmeMGOnnKHcpLClqpm1IXj10egg8EKzdy8cvYLPyw5MTNwS
	Un25sl1c1+qSskPY4c7REDINfAY7zYKgZybOerjnv4I4Uqv6WRqWxFAzfjUyuQq/3abQiny6wKQ
	CdSt1R65M0pqSTEkwSUgfCpbOuNitSKL61XwYPDtNwEbpnZwLmWDr23dycG3Y24uz0gLJCOW8MG
	ptw==
X-Received: by 2002:a05:7301:d816:10b0:386:aa60:d560 with SMTP id 5a478bee46e88-386aa60de28mr25183733eec.8.1796043824548;
        Mon, 30 Nov 2026 05:03:44 -0800 (PST)
Received: from netdev-dev.asreekum-thinkpadt14gen5.punetw6.csb ([125.16.97.114])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f676c3ccsm24420552eec.12.2026.11.30.05.03.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:03:43 -0800 (PST)
From: Aswin Sreekumar <ash1994achu@gmail.com>
To: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>
Cc: Phil Sutter <phil@nwl.cc>,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org,
	netdev@vger.kernel.org,
	Aswin Sreekumar <ash1994achu@gmail.com>
Subject: [PATCH net-next] netfilter: xt_cgroup: use %pe to print error pointer
Date: Mon, 30 Nov 2026 18:33:26 +0530
Message-ID: <20261130130326.56204-1-ash1994achu@gmail.com>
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

cgroup_mt_check_v1() and cgroup_mt_check_v2() log the failure from
cgroup_get_from_path() with %ld and PTR_ERR(). Switch to the %pe format
specifier and pass the error pointer directly. This prints the symbolic
error name (e.g. errno=-EINVAL instead of errno=-22) and drops the
explicit PTR_ERR() conversion.

Only the error message format changes; behaviour is otherwise unchanged.

Signed-off-by: Aswin Sreekumar <ash1994achu@gmail.com>
---
 net/netfilter/xt_cgroup.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/net/netfilter/xt_cgroup.c b/net/netfilter/xt_cgroup.c
index 28e6cd51b..619b1eb4d 100644
--- a/net/netfilter/xt_cgroup.c
+++ b/net/netfilter/xt_cgroup.c
@@ -70,8 +70,7 @@ static int cgroup_mt_check_v1(const struct xt_mtchk_param *par)
 
 		cgrp = cgroup_get_from_path(info->path);
 		if (IS_ERR(cgrp)) {
-			pr_info_ratelimited("invalid path, errno=%ld\n",
-					    PTR_ERR(cgrp));
+			pr_info_ratelimited("invalid path, errno=%pe\n", cgrp);
 			return -EINVAL;
 		}
 		info->priv = cgrp;
@@ -110,8 +109,7 @@ static int cgroup_mt_check_v2(const struct xt_mtchk_param *par)
 
 		cgrp = cgroup_get_from_path(info->path);
 		if (IS_ERR(cgrp)) {
-			pr_info_ratelimited("invalid path, errno=%ld\n",
-					    PTR_ERR(cgrp));
+			pr_info_ratelimited("invalid path, errno=%pe\n", cgrp);
 			return -EINVAL;
 		}
 		info->priv = cgrp;
-- 
2.56.1

