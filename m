Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796400275;
	b=T5EIj0ZNY3noWQ9X3Ji99AbnCprXOjTZTfkl9EMkq6pAx1BLge4uP73Jmo8u15z3lA84
	 YpzkgG/szPBlJFAIcSHquxc7+zxoMSzGVjnktBf1YrJ13OhEeQIjlTZKCGaaM9/xfjmIv
	 zPEGZlxf0Yd0pP9Zml+xKMvLQsSbWRvTXCN/PvZFjYd+ipORJ8xK3eRwj3yew7iIkl3Q5
	 k24VPQxz+6vdXJBGjRYzJ1vzoiZFcP5YM326bSp8a2HgFgJlW2H0FO57/0xNCb90T3GOp
	 kKSVWWQeMiKdr1tgHTdzERkLYODW3d53HRzj5MCK/B03ia28EUaFRfxshIDbFFf3cvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400275;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8KcV64+3gQKxSy5KvyaBw1KpSBhTdnaQcDjQVOcu99c=;
	b=HWozhLPjehCTgQ1GbBh7Fx/Gxp70sh9jERRenOLyMRezr8uQG0a4DTYf/RCY+38ZfDh+
	 f+ZAAGDE0y2KbG3K9AQkH1ZSm3yDBKGxJlQjDsXdVLv7PxalqqBAy9pzsm0fiHq6avFWQ
	 tSCOHEJWsdWAsDOojM+BQKRufdG5s9ScslwnzrvxZrxnmEXE0MAmD/LuVY08yaBgINXTH
	 Gp9+D/uWrIt4J0Gek+W3EnWJR/sYLSDM5MeH+7CNX5u6o75lsX2jVMx2sainfpMXIR2IY
	 b2cVCTKoDxHHh9OJpC9ZHRFEUNunzOe0Z3Llu87nA6og7wvBSM1drC/v5gEZPyDqSrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NO4CGWjD;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AD0A606A322
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 16:04:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AD0A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NO4CGWjD
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so10871245e9.3
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 08:04:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796400274; x=1797005074; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8KcV64+3gQKxSy5KvyaBw1KpSBhTdnaQcDjQVOcu99c=;
        b=NO4CGWjD5mx7Pgd4Txi3NHoi6BLb/hJjGU1IgIfqeR5FI95Yd2VUoiH6PfwlxnHM+T
         0Ll4WEMwYW8b+oV94fB43PZtqKhGBYqCJod/erSU9TcKDT7CrnKx59/lUc61ghq4tHy9
         lfNJzdWnEW9b2s17S9riGOBBrY5TxaIQ8HQgpW96srXlp55TUIg4KhQ4c3nvMUTKH5Lt
         gmFRE+SMD+/hM34T50eXBxFOK0JorpZS4UliXyAjCdYRPqJXSM+ZMXW15uWDGIby2TxS
         xP/df6fDDWsJVzYLcxLgowdbfVsHKddCYNHc1C0W+hwAYKsVulIyTVB/mmOGJ/qF1Dc6
         HX7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796400274; x=1797005074;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8KcV64+3gQKxSy5KvyaBw1KpSBhTdnaQcDjQVOcu99c=;
        b=yfmck/+U4zG3X55/tj4xcLDXdMEb2GrBY8BHiynJ8Qk+Nx8YBZsFtS4J7bgitF8Sku
         YzCTkgtQ1Gg5lWNsxinQAWXCGV6aMES0Zmb8kZWuPl44i0kJMkclxG6Ar5czuRYLE46b
         C1paQFxp3cy27AyORZVrKgoeaWZBI+Tlqm1o3Kw1+3kD5SwBNmt6vnJVJYVq9SNuZc9A
         LVj+vw/xbKYkusxzqbJDcEKqN4cVJ1kv5Ua4/8cq9vBt0KyszcX8K3K24nbWwLeWnaKk
         Z71Ksp9iHulzWfH+Ht+l1RjePvTc1I6zLfKp+4lo9Ccw9Q+icgmIWCH/JVDBU2Ckwh90
         UsGg==
X-Forwarded-Encrypted: i=1; AL+hErGSw/dmTYwNPvak7+Di1yRCCcvNCSdDby/tP1dU4E/xdkJ8hYbJUrJfMPqf97+mU9UPKcmDdSA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9k7hsw522c68/o6dOq7K9CEb6wyZmeOKmfnOZHvw4LunByu0q2
	i/sFlz0raAYZwvxFdtZThjx3AcK+seEz/0zLjZhFPpV4IfG2ppMWNmxb4KPkPJ6Y2lA=
X-Gm-Gg: AZFdTZfHVqokRlxhMzY0Gpyb5Q/7YCjumzYgwONT9fbpBUjJwUEmpSSWnkUa040wCVk
	1vyDfl+hP+aIKLz0S1lxZPZ8YKGtD94jH/QafJ02/DOjfYxf33ofUwf9Q5Vh9MruaPeIxanZ4Mf
	j/G+WcX6hM9Q1/kkidfYogbAZS+xYfLiqfgPAIAaOAPQrIVR+0ybTho5mYvvFZPlcmRuIABlSGn
	VpvLBVbXzbuxhLXXs3qZU6Tmb0HqxJfxQWQgR4d2cdlEuRPz64duzVclL1amDPNRQT8ySBxgP6c
	VWAKOnAzOZ/gA3Qxwe061s+mrvyL5sEfosCelJ0f9F5et5vtuCMM2nB4h39SD9F9u2IBZdAnEdo
	5orahlw77nL3M4fOSZU4Kw5JRRpRkyMG8TM4gcZmpfIItCDAiqmFpb+cf2Kmd9KhES31Jw4goq5
	s+6gKD5Cs00CyM6cKD4FnHzJKGOpopByfpTakIZ3tm0Llc6YBUblk3zm2TGydm9rkDhSWFDANg9
	a3//pYYBTnqT0sUzH4uVeBDWmBvRHi5rBguzdVBrflw51P0tADQqcIV+zL5O3vBQ6veEbFCsgim
	Kd5OUQOf6GX/iWueNCKdnMVTBvL6bGoFF8KjujM=
X-Received: by 2002:a05:600c:4fd1:b0:4bb:9dbd:feb7 with SMTP id 5b1f17b1804b1-4bbeb8bf3e4mr49921045e9.9.1796400273721;
        Fri, 04 Dec 2026 08:04:33 -0800 (PST)
Received: from debian-ql.TELEVIC.com ([84.199.255.188])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe21895edsm158369685e9.15.2026.12.04.08.04.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:04:33 -0800 (PST)
From: Qing Lee <l.qing95@gmail.com>
To: netdev-bot+sinfo@kernel.org
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH nf] netfilter: ipset: do not exceed maxelem when reusing a deleted slot
Date: Fri,  4 Dec 2026 17:04:22 +0100
Message-ID: <20261204160422.181200-1-l.qing95@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <179639924046.3305.14799040042850658552@kernel.org>
References: <179639924046.3305.14799040042850658552@kernel.org>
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

Hi,

This bug was observed during real-world testing on an embedded Linux 6.18
system running an iptables rule with a hash:ip ipset configured with a
small maxelem (5) and a timeout.

After a previously inserted entry expired/was removed from a bucket and
5 other IPs subsequently filled the set to maxelem, inserting another IP
that hashed into the bucket with the deleted slot succeeded, resulting in
`ipset list` reporting 6 entries with `maxelem 5`.

From there, I traced the issue to mtype_add() in
net/netfilter/ipset/ip_set_hash_gen.h, verified it is still present in
nf.git, and compile-tested the patch with W=1.

Thanks,
Qing
