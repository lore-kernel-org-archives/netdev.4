Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796065880;
	b=K+NUhYfR5Wuy1I92+sfUo0/E1BlvB1La07lqT9pJ9vcUBsZSGvz5R4JUT/DMSMQRQe+8
	 np4mWs7ahtRXAsWIZUdl7OHNkJjiC+NnOyq85SqoMFsoQaRK8tNraA7K3eCsYgGWoSIIq
	 h+pC9ribU++PGl0/JQiVRlLC3AIe42I14HL81KVts9sojLE1uQWeLuRHH8DW+cOyqhX6X
	 ijjkP+py2U22aciWCN7YM76U5EBLaCTdICfeFuCxPQ5szowGg4Co7vZNI55SDGxx4lEMO
	 9cg1dg9Y+2xV5kjudcyfGXk87r+IuMhlt+qfQ1USO0oxetIyIvIWNukX2BxIgjZOhmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796065880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AU8877XrxLgKqOzWkIhchloA3gm1Y78LJ4rcybZ8owM=;
	b=M6k24MHYTUHvsb7Jjfk/R03WZ/Wd+6LtOhl1aRWK8iUFd7rxqpbdAo34B8rlZw5m5uHF
	 z0XwR0dt/NEg5dJ84uVLJ6OJFi9Ac9RWZydrB2wLbNkT/oG6NcbJUCf9h91d87RpJs3nK
	 L7mD0FknzgJAAlDgXYofav6Am+w8ZJqAqtKyO1c15cTnKpbEZU0EJDOs0S+mI/O2AnJfM
	 Kx/Zg7yexw0zhBvGjN9GqVxXp+Xj88AQaJobPUdTX0UcW2KOFJ5pB5H4K2vtAS+XnaftO
	 ZXaQkWhUYnODCd2IJ8hh8nR1/XA3/9xkdgkrikCYeEWJUKXKXxwxkSm0IjiLzo+sXkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ofy+bAWg;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A1EB606A32A
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 19:11:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A1EB606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ofy+bAWg
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b54096b2d0so1987047a91.1
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 11:11:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796065880; x=1796670680; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AU8877XrxLgKqOzWkIhchloA3gm1Y78LJ4rcybZ8owM=;
        b=ofy+bAWgnnnlsAoCA+6ZB3xeTtmnBJ7GPyGAR1Am5jALvAzx5WoloA7A+NomtDY+EM
         Bf7cGOyUn/C3R55DincEbhqa3u4MQjNL/9Wbs2eHi+cvo8uCfWgl8OCm0BXF8w+aUs0l
         vyFGhPqqmvAa0W+Dm0bSzDSWT771kZ8iQvSUM3fqaFDNX9e9njUk0YpZfn0i/SKq2iG1
         Ejz+Dc3fdwcEsqohrIqbSDDbmqb+Atu5KDUCnY1mCvk1JZrcI2TK0vp9R3eX0Ut+eXxi
         Sd/5nKi7D73ZiBTyE/WQFdxY2QqinOvRVhIJik5GoCMOWWrY4LM5KOYRfd9xgZlPaI1U
         Lxyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796065880; x=1796670680;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AU8877XrxLgKqOzWkIhchloA3gm1Y78LJ4rcybZ8owM=;
        b=C65bLUmduwT0qXTTy+kHeG0ku8a4urZr8deR5/ZkHn5mB/ugoM/YigwOuh8ZhY7LLi
         jfHk2k9mXvOBq6xDuNc2KOYTFy5lOkWlGKcoLaJkbRlU/AsxZ2aKgXCuHbGonWisq08W
         lLhfapC6cH67TrDhYNwJ2WH77ESKR7C6APlFItclW+ncpppsIHWeO8HGXIhWZ2US2Z+/
         dHrWbPFZG+8mcSRVUjFW4Efyg6R6AUrAiypZ83oR8Gv2Wm1f2UB5GftwMFaOIgOYrQCH
         PDQYKFiuLruRlNG5HWXrfJqJvcBmApSrU0PoJujrU7tDCbfldiz8zTkSD3RLplpRZZYw
         +nbA==
X-Gm-Message-State: APuU4Z90isuLLl7rAQxI/DbQ147zN2nhtXNG/D3mP7M4TCVpjzW9qiFO
	Vf6NYFnecRER0AHdXKhO3eHCnbXv4jKrWKsqh0v86tQK35ZFxK+5MoBOc9JiaTwWs0XkT0j91Iy
	Q0OvLFQk=
X-Gm-Gg: AZFdTZfhrCtCIgie0wBfZRVP/BSeOE7g6jEtyJHcsmQ/oC9WIA4R5ziCVzpKgjRPzZ7
	b6LsXuQK6dawEDwNaLRN0LRI2gRgtCwN60xNs19qkGQ9bmybiE6NVgbYkHskaxyFbJiwtxeOFtB
	gUFzccQwiWUogdz7ki54e57TyTBBu6qmbZXIf5a7A8hVPVKtJMNZgSFdjLbFfgpRp87I4apr8ez
	T2ldhzz2m6lc+aZpIz9Ih36Y9v0L1/Wg2L4v3yD49MhaKZlEJ2VHPsqrKvP+kI1LThCsgRg1+s4
	BoBPUzr1bmWNTIBBxOhzQKn248YjhOq49N+l0F5Uclj1ts93koGjgzf8uCNEtChHaulgtKI+eFx
	Iljmgg4qOcB/en0NYjN0zu2y7rG3U6FH46of24nSewL8S8hgW9BJ1HDsvOfb/RJeZBaCcBWcNd9
	J7MHrJy42BW4fSWs6xzlc3h7qrAJO7VNJoGkENXDAlBLC3SNTRgMh4M6PeE5/DzgTYTyvD8J3x0
	Dh5+Kcgt0XH0VgabHp07QPbHGchInTspV9d2E4tgmwwnVpzYiHAYFaa7Vm3HQ90VdV2OnrpqU4Z
	Y3qIeUVVJvbqhlU1fEq4gmcrnffkR8t8Kd+YBEjyXeTePhkdz8FR1vl8qOSsWGR00FG+
X-Received: by 2002:a17:90b:4d0a:b0:3b4:9d6:5be3 with SMTP id 98e67ed59e1d1-3b41c8fe203mr36547490a91.11.1796065879992;
        Mon, 30 Nov 2026 11:11:19 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40f4312dfsm55591195a91.3.2026.11.30.11.11.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 11:11:19 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2-next 07/10] ifstat: rename shadowing local
Date: Mon, 30 Nov 2026 10:47:08 -0800
Message-ID: <20261130184752.545119-8-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130184752.545119-1-stephen@networkplumber.org>
References: <20261130184752.545119-1-stephen@networkplumber.org>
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

The IFLA_STATS branch declares __u32 *stats, shadowing the static
stats[] name table at file scope.  Rename it to ival, matching the
field it is copied into.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 misc/ifstat.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/misc/ifstat.c b/misc/ifstat.c
index ec59a9eb..319fc332 100644
--- a/misc/ifstat.c
+++ b/misc/ifstat.c
@@ -206,11 +206,11 @@ static int get_nlmsg(struct nlmsghdr *m, void *arg)
 	if (tb[IFLA_STATS64]) {
 		memcpy(&n->ival, RTA_DATA(tb[IFLA_STATS64]), sizeof(n->ival));
 	} else if (tb[IFLA_STATS]) {
-		__u32 *stats = RTA_DATA(tb[IFLA_STATS]);
+		__u32 *ival = RTA_DATA(tb[IFLA_STATS]);
 
 		/* expand 32 bit values to 64 bit */
 		for (i = 0; i < MAXS; i++)
-			n->ival[i] = stats[i];
+			n->ival[i] = ival[i];
 	} else {
 		/* missing stats? */
 		free(n);
-- 
2.53.0

