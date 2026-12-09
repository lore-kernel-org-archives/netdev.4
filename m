Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796787465;
	b=GCBN1AWRYoTqaQBq9Pk2uKk5RptcpTAp0ewQ+ttrQ0mflRzhl3UfRmQMPBQOmBprTo2A
	 RMGr6jn8ov5WDmKD3MIf7LHKXyflnLbOK+cJvlZALATTchJ4aX0nEwvPpri5Ulo4pB4bE
	 tnjSbheuC8yBB20EY4lxlSgxZqCOk/D/fNDf1IS9VZE9IPaj9GjZjrpPYxQ6YV+7VFLgq
	 HXAuXCwtPptI9SAJFxJMu1DY/PlqCNqbJhYIemhwhWxrmEXcCaFv3bTnCW4+0eI/L50KR
	 linDFiz/yRzn20itl/FOriwKBBaSJd5ypCiPio50DNkDTq2oJ+D8yW7gCXDT78Opbow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796787465;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=h+VMnfDvaSyrEKiKBVC2wxu6waK46cGwO5sCgzySHKc=;
	b=YM/+Li41IEeVL1HqZaKtHT4GX04paCwshnJjCVl64nTVSsSC8A95wrz84Y5KyTQCNie0
	 xd5odzKsnP5/sRRZ7nNSV6JyRJDmMqpK2Lf99Kjt9o41Vn2QnFUjqZHPjUM+Rn7sHl7S9
	 qjC3RJmEVD2vdTHOlBi46xGzmCUooOepLmrw47wMwQQ8iy/PYxpivk/j99Xk+MLR9eJH7
	 GS2brI5FTO0Is/ja4Ktc7iyP94DiMRjq9vQtQeKUN8d5oki8VOT5dOnX5OxmKqModBmRq
	 F4mDgOeh/GCMrjokq09qM582eEUp4rkN7CLtY1bOrTLcZAw6d62yW1HmMoEnplj6/AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tsROUW5U;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7CBB606A689
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 03:37:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7CBB606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tsROUW5U
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5adf7eacdso931777c88.1
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 19:37:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796787464; x=1797392264; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h+VMnfDvaSyrEKiKBVC2wxu6waK46cGwO5sCgzySHKc=;
        b=tsROUW5UqA7FKfsjFFNVSBkasnMKv8uakSaYYi22334b4nRpwxssKgrtuVBnSu8HUF
         Ggg4kTghyPF9OHt3FNqKA8Md4ZZ3/A2mDSRQwU+7ts4Rv68syrdzI3SHVSryaVPUC+FI
         dZ09KU9G5J8/Y1/+UNWWYIYDxgZ5xpfj9ZCyNQgzqmssgRqpiV/0UpKMlZmgGLeuiDyS
         vah2KNcEIjoU2APVse6jesX7nx+zuYZCmr++MUiDnGzf8W4iS04LHrENzrB6XY9aPUKw
         eIe3SU48LgHqAtm0p5GN9TREU3Tpxtgx0oPKvNkkHbRxfh02AO6rIBxfkNUnKkGmFjtt
         BCoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796787464; x=1797392264;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=h+VMnfDvaSyrEKiKBVC2wxu6waK46cGwO5sCgzySHKc=;
        b=GWOfJe2fmYfvEqxaqcRq8MCFrDf0siihkCQuGpeaRIkVlfM/tJ+sC2FXKrUmTL9qXf
         wx2KU3649dY2ZNOnAadilsGqyw5Us1x/XCql5q1iCpFQm+ToeGrCjysEafS2ycvUJ3Ie
         j/nqZzDJExQJBSepPfkcONrbHKJgPzIGlwHqjh8MtztnrLukMmOcr67zwdSPVgwBOS0N
         7ILwPbEkIwB+8YR9obXQzuL1WTMn0zhiCRDDrdb23tb/TRq9DeFyi+lvWCIXsgz90OJa
         dr+rHGSm8eGYBmapT0Zipd5wu/wgtdaOuuA7YDt/CI/ebRkwU9s2r9dNLDCVpUhK40UZ
         Xalg==
X-Gm-Message-State: AB4q+uGGsydM0jXFss6IixgAXf8EVq93NpEsJVbWZZHdoYdntUpPp7Is
	yMB8VHDrBdvibbsBo0yqhqGMNaNbps/xgqLB9vobPpPBQ9wXacqGFa8qGpTaMw==
X-Gm-Gg: AZFdTZdAW0vCXmrQQKnoDL+xcmSEzxt6b2zb3GrHYmnyEtZJeyY60zbtPlFqzMSEvEq
	Gskutts9v67rf8Gqvi9auzKfxE6mqjFM3stfr4GN5mnnEIr7mK2PhAOAXKhsbzIXyi8N2cwM+DY
	NPc1aMsp9KSpUp8Tp+XNgIggOVZt7z22WUXU+DXk6VbccKP82C5XCQY7K9yOWJluIbCMRJBs/Wd
	Kd9mtGW2Pz8P7Giob3SvluweJPUWMi34bd8Mnj4Zvk+2JaimfbuFGBdcVX1oKKoRIpnS0m6WGNA
	gL0QcP5f4MVCE8I4K55MpxE1e8l3Fy8oaxaZsLbgJCy4/ofO8fn8fUD9Um5Far8qZK8xZYsAyrE
	oGSFoIMOz1JgWITxDBz7M8zrgHujVseoqRsMUQDOdfeAq5qehRn5GZz7gQ8rUaj+MPB5an8ivDU
	PLHqqso9mCR4jxhms0UeqF0lpg3a/dyGGaXgLBWqPxHSSoc0U1nUogA9/9qqgzungWXEDXH7EQB
	ilhHGafVTBWUC2JQD5iXHtIssoQB+kkZaAEniKuQGcpLgQi0C0snnsCY24d5y5HBKXXoc6cDAvi
	qZL99BErHbjO4Us2KROXYhFGqvTH0lm33Sg6GtMuxKNzTQm8WoywVXf5unF+fD1P9H2RiiAlWfu
	BOTkgwzvv2LF5pX5wshJV3UO+HBQpeulkGtt616QFcbD23Q==
X-Received: by 2002:a05:7300:b905:b0:387:6eb0:fc90 with SMTP id 5a478bee46e88-389bc344427mr2120391eec.16.1796787463604;
        Tue, 08 Dec 2026 19:37:43 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:2b5b:868d:da64:3608])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6bacesm2956930eec.13.2026.12.08.19.37.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:37:43 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: netdev@vger.kernel.org
Cc: Dave Seddon <dave.seddon.ca@gmail.com>,
	Stephen Hemminger <stephen@networkplumber.org>,
	David Ahern <dsahern@kernel.org>
Subject: [PATCH iproute2 3/3] ip xfrm: bound the security context by the attribute's length
Date: Tue,  8 Dec 2026 19:37:39 -0800
Message-ID: <20261209033739.2472028-4-dave.seddon.ca@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261209033739.2472028-1-dave.seddon.ca@gmail.com>
References: <20261209033739.2472028-1-dave.seddon.ca@gmail.com>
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

The security context printer prints ctx_len bytes after checking the
payload only against the struct header, and the truncated branch prints
the marker but reads on, so a crafted XFRMA_SEC_CTX with a large ctx_len
prints memory past the attribute. A stock kernel sends a context that
matches the payload.

Check ctx_len against the payload, and stop in the truncated branch
instead of printing on.

Fixes: 605005538700 ("ip: xfrm: limit the length of the security context name when printing")
Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
---
 ip/ipxfrm.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/ip/ipxfrm.c b/ip/ipxfrm.c
index 193e3856..cce1bab7 100644
--- a/ip/ipxfrm.c
+++ b/ip/ipxfrm.c
@@ -981,10 +981,14 @@ static void xfrm_sec_ctx_print(FILE *fp, struct rtattr *attr)
 
 	fprintf(fp, "\tsecurity context ");
 
-	if (RTA_PAYLOAD(attr) < sizeof(*sctx))
+	sctx = RTA_DATA(attr);
+	if (RTA_PAYLOAD(attr) < sizeof(*sctx) ||
+	    sctx->ctx_len > RTA_PAYLOAD(attr) - sizeof(*sctx)) {
 		fprintf(fp, "(ERROR truncated)");
+		fprintf(fp, "%s", _SL_);
+		return;
+	}
 
-	sctx = RTA_DATA(attr);
 	fprintf(fp, "%.*s %s", sctx->ctx_len, (char *)(sctx + 1), _SL_);
 }
 
-- 
2.56.0

