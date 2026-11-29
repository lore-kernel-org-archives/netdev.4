Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795994479;
	b=1U84zMmideZi5+GWagE4H2SQpo85aiY6Wkg1XQjgG9NBpZbqkXSM/pJLABq9L9CeDK9H
	 Z/YUIQJiKa5kKL3FJ4VSnUnxJju0s2pWH3x7InxHEqgCy1KX9729AN6nHD5QX8DZvg0eR
	 nHftVOQ0L/auK/wR3x3VDvytzBEASF4IUTRhCsx4BNpiNwcF6W8EQ6m/v8mEe23zatkI3
	 DBnXgYgT+XeXSlK7DXb6kCv7rjpRENkqb6EDjsFGLz9YMg3E/N2qWEKVOxC4FyUY207NN
	 PCcMamSRFNIZzF6Bglk3HIjmhCYl9lFkNHTmEbBZub07Zd1IxB7NBcWn4gh/WsYry3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795994479;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=IJBbk/5Na625wp6kqREIn1nlptgdArRB7xeHBrirHf4=;
	b=PvnMUP+jZWJxEmGEfdtKX22G00Tae3TtaLPrRClm/4Mzngv3dXB7TPzFCJku+aes9v+v
	 g5Q4ruyEHdTBqaEdtoQRWtm6i8XF20P4fVSY5XaE2alax1NBydTkl1QONIkazzTLUC/4W
	 2KFpVZd3PzdMYfukYtXZJXcyH71+lldDaWCPsTcOk8qyMG+gBtrEb+cJYkKKcsWJrXjrd
	 EqpAUclbmrGyJt1FKa3Jt7btIvh2O2IIpSq9PQibq6gmuB2HZ/cB4GP7OgUo/p8Hthppt
	 PRy91JnwDGEzE4a5egn7T3dc2mBPnPhhdCSUvCtWFXikYLLI/yVsTM2UY6GbkVnUfKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="YTU6J/9H";
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E49A606A31C
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 23:21:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E49A606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YTU6J/9H
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38699cf08dfso13198079eec.1
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 15:21:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795994478; x=1796599278; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IJBbk/5Na625wp6kqREIn1nlptgdArRB7xeHBrirHf4=;
        b=YTU6J/9HsEK0S1voBYiwaLxOwfOb0CVqibCyIXIrSCqvS7A6GEF3EvrnihXHgyyFqU
         HCG/avmcDcO/OQvR3EcPl1xiKQ2jc5lItrNY2kjRGJg/liCsMLWt6sG+vhi8JFrU78yu
         DUnw7V2scGCCEozCtUv+cg4MkWm5GHRmTPI/iDe6sasgxqIl6wn8ByPzYy4BGDETq0bM
         NqVqdUZaKlcbYC4HSZPvreocfQjhGyjQQnV/QoRpP3OczUCRPeSgwmZEDuwMs8R/QDmg
         V7H7ZeLynLBuyC6NzXKUixMN2mGaQgwMzhlzJqt7Mor/eZNQaW1siNcNN+MqFFLebpf3
         +/UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795994478; x=1796599278;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IJBbk/5Na625wp6kqREIn1nlptgdArRB7xeHBrirHf4=;
        b=Rb+Y+QQ91SZdxzaNimJQwbv/0gEFnKTIXQwKrpK1y2ZkS8B4OhHAkoL2zuNEnaw4Nn
         38q7g4gxLRrSUlbGVGGLUQy9mcUDHeQbW8Yo3jmoYWYe/v1vG0StJzb1lTBPE2qncbgn
         fmsAJxTPApkXFHExROU/+eEpJ0eKAw2xm2RUyD0u6418BvhMff3ZOFx5Fr5vRSW6JH2i
         38y2RekGcEJb7uMSCmryoE7Ae1S//lxFfFY6Ye8Oe55cA4h2BZVOKGkBz3VpxTiXNchr
         YPgarYTHgyazbyemVFsH8MlSs63pHpYX8icwtyfMkuZ7w3opVqQrRMWbJaVG6dwXoKEp
         IpFw==
X-Gm-Message-State: APuU4Z9AyBqkFqAsIO20ZIPPxfOC4AY3hfS7vacUYm0PKob0wGsZLDHE
	BmKq8rqCfx7uAchGCGGdqEiIXSCH6UJWp/50ZsZzJjtAyHyG0DjY+KNV2ei2+A==
X-Gm-Gg: AZFdTZeoajeoiYEnAlvQdFaW8PgS3bOYzomMViTqXVHpKsoEGbk5VEIRHgRuv01G5jy
	ueyx/YdZH2F8tzA6+O11Wiy1HxxCSVV5q7tG4dKA6hetegFrYLb1LFvmyJHz9yTwWkeqZpXs8yT
	wy0KvCwAVSYaRxuuVoi6zwLBqsmrGtJT482EcjI98kZsHuxWzLf/3jEJwoDnFdFJQ9bUQW319n0
	amswoFV92IChIKSEFg9CUa3EvN4QXbe3y71hz23abxz0LGTt+m7tzbtjmHJqe3eRhvybqr6dL6F
	YcFZLaOl0wEb2Zipl4f5Y9gFumovP40cPISsOX2vSF54czM6WDxq/wLrSNaqU4kNz9Fm6vk9jvL
	0YhZg1qr5yvQ1oRmEKPXc0pDJHW3yA/JDeQhiGarI2Hc4RwGi0Rlf3L6nHGGqfV8yEVsnZTAK2N
	7gSDtTtqFbLD4/n1frHejGx33H8VsQYh6TDkCV0Q4aQr8ZYqU4NtUlfiJSi/0pLhc1JGZJyz7NG
	WYfwXZoD70z1ADpxtTlnVZw7sj3pDgJQAjIwllwFTJ055mHQVXxDZxBdcI3ob/awYVB6rjGlF1z
	bff8eb97BuNDOshjOdDUrZG13DwReJv1eGKoTqICI6vQYVFJFXs14u+HhJTx1mEbSAjiTVpNoCN
	CQKjWzmey29KBZCrN5xlcIIrr9Xwr2G9YPjQEwjUv5eZVDqdV1Grb2yO63DjSxXElUxg=
X-Received: by 2002:a05:7300:c001:20b0:386:d2a2:135b with SMTP id 5a478bee46e88-386d2a213e1mr13730248eec.39.1795994478150;
        Sun, 29 Nov 2026 15:21:18 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:acfc:b097:c948:cd8c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567ea2cc5sm84846061eec.29.2026.11.29.15.21.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 15:21:17 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: netdev@vger.kernel.org
Cc: Dave Seddon <dave.seddon.ca@gmail.com>,
	Stephen Hemminger <stephen@networkplumber.org>,
	David Ahern <dsahern@kernel.org>,
	Jamal Hadi Salim <jhs@mojatatu.com>
Subject: [PATCH iproute2 0/4] tc: four small fixes
Date: Sun, 29 Nov 2026 15:21:12 -0800
Message-ID: <20261129232116.3399352-1-dave.seddon.ca@gmail.com>
X-Mailer: git-send-email 2.56.0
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

Four small, independent tc fixes. Each message has a command that shows
the problem on current main.

Patches 3 and 4 have no Fixes tag: the code dates from the initial 2004
import.

Dave Seddon (4):
  tc: netem: mark TCA_NETEM_CORR present for duplicate
  tc: sfq: reject avpkt 0
  tc: actions: fail list and flush of an unknown action kind
  tc: return after usage() for help

 tc/m_action.c  | 2 ++
 tc/q_netem.c   | 1 +
 tc/q_sfq.c     | 2 +-
 tc/tc_class.c  | 2 ++
 tc/tc_filter.c | 1 +
 tc/tc_qdisc.c  | 2 ++
 6 files changed, 9 insertions(+), 1 deletion(-)

-- 
2.56.0

