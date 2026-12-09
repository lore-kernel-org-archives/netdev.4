Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796778016;
	b=32/xjvbtVbHjxVQGEk1D/3+FCAPfBwNt0qqIklPJ9PVBalDZPONJeLTfUDLHmkgPXFCu
	 ogqLJNkw8nL2R9USDyq5oEgDjlEUg52lkvZ5XpxaFbD8lIbHoegbOLL1RSdhoYOaugver
	 JJCcvZ4edk4ku3edhLLro9adwPaDWyk1+8Q+BIIHp3X0GBvejTLHR1zMZLYo9Jmsb4a56
	 UQ3t9Xho9baobIwCroUdc511eFtsjwBMuxFlL5F87Q+2Ii8ZGnluCgp8hXUuJtCaO84Ri
	 PbIeAh322OsVHqzu0+PxGJYZwnz5Z2XnEe1dRn1w2ErDWkx2rAtgVTA1fQupXUYnGfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778016;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CbzzQdqEk/wRuxmmjrJKJMVL8MyI5tV86nYfMUCzq2E=;
	b=No7GMEK9vj1aKcixwbj2i9oHY9woSEV+3f7xgVZJ8qVpVmDGuHz87HACux45Q69RN3MY
	 2TQGaJeNnkzWMVjUe78Sc0BJD8+++xQYNohL3/bdQKCUNDr3+zP3OdT+haVi0KsvNpFKc
	 xmUzPjYmvEOSrhp5Flk7KXIna2ZVGIdkXzxHtP6QeSgss4+tNgeIF8tz9HZiXrpRWDbtd
	 7I98v2r5QdEKLIVRTMU9f1bs0zGWqNX+Xk76oXkbQuAoEp0ZCVbt0y4HSSTCoIFKUQ+ro
	 e0tUpNyGFz+O5Njuz3Oygi3WQgay6B9TEXigXIIQ5/sf643Bi6mlV/kzyfbe5fOdZ+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a2lLoIP7;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 998CD606A692
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 01:00:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 998CD606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a2lLoIP7
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1a3c08d6928so588843c88.0
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 17:00:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796778015; x=1797382815; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CbzzQdqEk/wRuxmmjrJKJMVL8MyI5tV86nYfMUCzq2E=;
        b=a2lLoIP7xUufvoQc5oqQqK0jeCt83N7Vj9at9+B56bZ6HPx/dHDECOvjwjfD86wQJV
         9HZfoQTEcya/R+2ID4LI0UJguzuRFXLsDZcrGTPqlJhvH2AT8YkypZWFI1v+0YqWQp8Q
         P9uXUE+TwAObX6FQJX9ogl5lYDctY6OLpu1Ecb+QO6ImU6N/p6KkAWDBbG/bzsUKlZmB
         9sNRP33PySInQ5CanOnELqk3VxsFdjAMkzVOsgV9ON1FqfMuTFI9qvxnIzcCIzX2h4Kc
         byVN1RvJqKy1OTqWjGd8lkBbJz+T+W8DG/1diAv5HSavaE5HuoNWz/o5+Q76zVkb+EqY
         L0Ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796778015; x=1797382815;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CbzzQdqEk/wRuxmmjrJKJMVL8MyI5tV86nYfMUCzq2E=;
        b=VTYsZaIXFKtQ4cgnmY+YQXFYym0Wegn9dQQWNzikVAVYOAdcwtua6CNSvlwNzCxYDr
         rygNyuhVat0Cp1aN6owqaIzQsoysnSbngEn+GB14OypwI05qxf9srMbdHF3KEVrBQps7
         8JbMeSRVHRDcDGDyZNN7rL8tpaLtnL8JKnbahSR+noqiZU2BluWekbDd1w3Y7rx9Lnbo
         g+s+4ReCl37QhlbrCB21W3SHBAGHKbKeWepIQxoqXMaxl7kr6Ka4Z6u7DBQ62Ww6X1IF
         SUNhZxCsOpUJ/Yke+nf7DwN7grblT3ra8uVu0rfg7B6Qix/ox/IpgX3WSn9Af36pY7Zs
         r7tQ==
X-Gm-Message-State: APuU4Z/ol9hH6VT1Wr0wytYgUM0/K/wLdZuuH90hKeS0fpVxCK9BBBBJ
	O71fbUWBuwQdjOGZqghyHXDnn59rBQ0Ryu5Fsf58zXNLcPBEcr/9gsO7cP+nLg==
X-Gm-Gg: AZFdTZcod9oQ5HVUSoOD4ZXZ2fHGrFP1MIPcIYw1ymiequdXdjZSGErC7qMRnFHKQIm
	NJqgWy53Qfr8JDNJqIAbdPzixMxe/uJrDKnS2eIre39yra9OHyLCssx6tg+qUmA6wVR77fdP/p1
	RBTJANEkaFoHJ43Nxs2hE+zjpgMeNoMbbQl7hq/GvO+VaEP8+Rs4F6qW9NaIl6ougZ5upBNgsTU
	WFoGBMtCauV03QofACKWddKdwgcKOpc1TcKcarzhlccUhxWMaaGQVkUabcCorV3y3XCrkWRFuJl
	P8N/P8uu8TjIuXXY/MHq/9L0Qx09NONta9rgUhZ2jAbTaX8r8l3JpuuK6JbpwbJ6G6zWI/x8cgb
	YGJe2XZWMMg1YrVyqk6X1rOXLTU957XB7o/G17J9MGZJzjtaFYwrUzNlBFljN+R5NGp04q2XRSs
	/A4rn6liN6lWVK1ty78HH5d9OMu+ZWepv8NK/wb9VJCdOWC/URvK45cA+aAZnRbjkWUvvyrjfqH
	+s99IJlehQ2GjTJ4EyJJOytYcJoXtON7SsFPRs5UDdB9I5VdAYHUqwfsyW2x4Gc/BuWiYAb65PE
	E7AMtBU1NP17l9yfw/ihoT0xZrRcNol2CpAMavNmZkTeC5Y531tI7DrcKokM5jmptjjJJO/z/5l
	/qOJxOlyphhimG1KAXmLDSqxLClmlZsBBfwDNtgGk2mARkw==
X-Received: by 2002:a05:701b:2058:10b0:1b5:7329:90a8 with SMTP id a92af1059eb24-1b5fe884003mr812262c88.38.1796778014684;
        Tue, 08 Dec 2026 17:00:14 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:2b5b:868d:da64:3608])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe5a1780sm2322035c88.1.2026.12.08.17.00.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 17:00:14 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: netdev@vger.kernel.org
Cc: Dave Seddon <dave.seddon.ca@gmail.com>,
	Stephen Hemminger <stephen@networkplumber.org>,
	David Ahern <dsahern@kernel.org>,
	Jamal Hadi Salim <jhs@mojatatu.com>
Subject: [PATCH iproute2-next v2 3/5] lib: test for overflow before converting a rate or size
Date: Tue,  8 Dec 2026 17:00:07 -0800
Message-ID: <20261209010009.629310-4-dave.seddon.ca@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261209010009.629310-1-dave.seddon.ca@gmail.com>
References: <20261209010009.629310-1-dave.seddon.ca@gmail.com>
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

get_rate() and get_size64() test after converting, and converting an
out of range double is undefined. The only result that changes is in
get_size64() on arm64, which accepted 2^64.

Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
---
 lib/utils_math.c | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/lib/utils_math.c b/lib/utils_math.c
index d9bf3aa0..9cad9409 100644
--- a/lib/utils_math.c
+++ b/lib/utils_math.c
@@ -63,10 +63,10 @@ int get_rate(unsigned int *rate, const char *str)
 		return -1; /* unknown suffix */
 
 	bps /= 8; /* -> bytes per second */
-	*rate = bps;
-	/* detect if an overflow happened */
-	if (*rate != floor(bps))
+	if (isnan(bps) || floor(bps) > UINT_MAX)
 		return -1;
+
+	*rate = bps;
 	return 0;
 }
 
@@ -136,12 +136,10 @@ int get_size64(__u64 *size, const char *str)
 			return -1;
 	}
 
-	*size = sz;
-
-	/* detect if an overflow happened */
-	if (*size != floor(sz))
+	if (isnan(sz) || sz >= (double)ULLONG_MAX)
 		return -1;
 
+	*size = sz;
 	return 0;
 }
 
-- 
2.56.0

