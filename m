Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796620506;
	b=EZwP4kredyVckIhHuYV6sWntrvzd7iM2bCOidTS273w+qJ50x2POppHKrdsLKFFGSl57
	 6OM0o+3YriXnN97n/hKCPx/XMxSGeGRXMPd2wXKdq/um2UKmrCE4EJd6TKoUiYr9FxU3g
	 OaqmwKNP7UF0KLDWhKzPn0gLYTXwlgoysK8+qe16qKuoug4lrVdXzv5w4Ok3hgXOypzny
	 ivXRFOgXunSaiPFGiXQyAgAaIrzOSV6GlrsHQAVc0OoZrQX5GjsbEGktgTT5rfr8EGy2E
	 oB3n9lHJyXEIun7tfP+fsOvyryWNNbt6At+kSh8iGgRJnq4sPGc+QrZiRMgBIBR5efA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796620506;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=85NLYe6ryFblJXaAC0ywu8TBxzefX8HqksVCqM5l6wc=;
	b=NeAJ4CKDocJ7wy7aklQOT9cYSkH5POLBWJegiBFJRn9Bj4uVzHGWIny08Uh42FfaFyad
	 gDRyJ9hP+ggILTH+lO4bFU2PtOHY0BDjs8pDd1/tLKD/o09GjvnHZehnEKc+zltdcW0Zg
	 cAz/CiH+Pi+gA0jBl96Xc7lGIVnRDbci9ZkNboLK8xiLTqi0iF26svL8Pfv+l0KYCoZev
	 +mRuPkWqv/QmZFghPL6wrjbp/HH7NVS/36kyrnpaa+6BT4SbspH/pRPOv2p2SUN1mZrkA
	 kyPtKNfe6svPBFun3di2dBA9QA3sNJ+vEcORFJSNS7UVBsMFTPEuVdY+SPX56RNnkGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="A/y9lnDP";
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32704606A321
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 05:15:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32704606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A/y9lnDP
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-386ab9ab619so4757838eec.1
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 21:15:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796620505; x=1797225305; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=85NLYe6ryFblJXaAC0ywu8TBxzefX8HqksVCqM5l6wc=;
        b=A/y9lnDP1f/SRwkQph0Qo+7o0SUsyWP01ZjkiYSbcd7UkTZLsHCay3LWpPnmwUz5xe
         b5bqjMpBvdyQV+j8jKxn/+atFYUSUrWrqYvy8yuqM6Ycmk4KL6ayQQymgeSjMD5vmXX7
         XWmMR2yNpAms1nQT/Z9xaRkrUO4VmjWRj/nXzC75XVmQPeEa6Az+NuUW4hqw0dFtGLeX
         vTIqwPoCRJEKqqr1SzKLVV9OQgX+kGomO9AwlbrNtkLaRyjaBDi9bhhmvD9LJ1yxCM5q
         j3TrVcoa1zqwM6Gn7rKQXXbVEpX0Ak1Lapv9b7nN7WNZsz2jZgfLNFMTMR/tg/nG8Lsu
         ra8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796620505; x=1797225305;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=85NLYe6ryFblJXaAC0ywu8TBxzefX8HqksVCqM5l6wc=;
        b=RkhU9sCzOxg2eNABeIrVF5KCd/dQn33N+3OFESBhEY6CELFy1hdxBq+CMVr+szg6kd
         1ncXrAHtdcfQdAFDmcApNOih4JlGoFnkVyBHDQvxQOgdxqukh8ZvzJdz8khSpq3rTSny
         SBAQNLg3vpuQB9HIC9riZLNjxcc6PfLxOFYYHuH5Dgu9JLoL1J+fZd5u0Hdf7WZJ/6x+
         4fbNLCY+UY6VPeivvZf+dOy1PF46Oqh408a0Gi/XUPPv7Pip+m53rMk2/tAQVqB3ZC45
         GbJVRa0NQeafXzdulVoKJ3pHblWsu1kK30Dlnn58sXMcNy+1TPCXR7/I4HzJH4g6P4pY
         y/+A==
X-Gm-Message-State: AB4q+uG8SRJVQdaWnjpTzglV5qghph97Oh4/4hJqrSKfww+gnPl8pTrF
	gbfQofaE9CLLoud/69nPbKXWvkFLwfgT5vO0ui32w/s+RDjD6nTfm7t158SO1g==
X-Gm-Gg: AZFdTZezvACz9oki8QHumP/VzhAwV2Rrz53Tvp7PwTvRm+KZJxqMK+JCAXeI8Oj/143
	bHk0U+T5DVq4Nw+gXJbuMtvFXkXtfUPkTdAI7k/SdChTw1jhv0VQVfhC9+CBSXorywHbY7pxOtU
	3XSplkU9gE8UJOtGyfWgzQK0CqYsi40VwBVjqk9wv+tINGMDRxbxKwnaRvc+RG4BWZWYADgZK28
	IPw7foO9QNTDBw0zZ9gkHWNWoO8N/pFHMG6Mo75pNXceAYfdbQEpXZM0tnWFdaNR8pgeeu7u7qG
	5dKxbJI1Vy11RMdd1X43Tx3OadZIXoqpYMQbcgq2OIvDlDhChfr4tRpC92f23stlXxjNazIAPHg
	tfGKX4CUo1+5bQGmKYjqnrLGSf0nd4vz7iX+/DRdO2y5GcoAFbu5T9JxYiT5/ep3cTptyheJ24W
	dzrWx09wBvUjSVIOIieCgi1m3f3lN6Tip3q/KJInjgsuM72qyAffIsjbGtfbTHwawpdXU917OdP
	nsaNpwzYfLh2GoiWBk0PQL0ZYIN6kwV9lBjUrpv3ixUc9fEs04mTMV1nL7y7YBopFtsG8iadIKK
	NaHy3tF+apfpP8eZBbMdWqBvNbtRuST9K+FhWYQR+YTuTvw6Tbn977Fp2V8FcM9sfE3JBnZIY9V
	mFqBVedhRXNb/JSjO3THSJI8nXvHxEpYWUB0936QD2WeEOg==
X-Received: by 2002:a05:7301:7d0d:b0:387:217d:98d with SMTP id 5a478bee46e88-38752151bfdmr9406150eec.32.1796620505106;
        Sun, 06 Dec 2026 21:15:05 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:afc7:9d8e:ef11:d35d])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207ac8csm42120493eec.2.2026.12.06.21.15.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 21:15:04 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: netdev@vger.kernel.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
	David Ahern <dsahern@kernel.org>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH iproute2 0/2] tc: fix two memory errors in class show -g
Date: Sun,  6 Dec 2026 21:15:01 -0800
Message-ID: <20261207051503.1679950-1-dave.seddon.ca@gmail.com>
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

Two one-line fixes for graph_cls_show(): a use-after-free, and a double
free in batch mode.

Dave Seddon (2):
  tc: fix use-after-free in class show -g
  tc: fix double free in class show -g in batch mode

 tc/tc_class.c | 2 ++
 1 file changed, 2 insertions(+)


base-commit: d7e038f994799205b805df3629ab40ac0c97f9ee
-- 
2.56.0

