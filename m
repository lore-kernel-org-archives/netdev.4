Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796369717;
	b=xGpf+I4GRFAZ9YpwFNMc7It9s2mLZQ73FPRBnhdiVHrMDCaCt128zu072/aIY2oiCExA
	 8cF1EKF9D/kMS+pk29li4LYHv2DoYeuttlU+u1SlM4KRTgTRUZhZFQLZv4TlwQY47eD8o
	 oyw+t84HMor7gA7ZJHthfluGYl4DZw5pQoDVcSFPxLOo1upK2zERCgiG10mfKstDY51JZ
	 oABKQ2B5JNkNBrYJtzndIhms8bvwYncBQZqM3m9liQ6v+FRR2BlPLG4MMFhAj/oYbMe3M
	 bKCpdsu6kS3nIZcSuLC7Y6gomV/+RcRVSuQmvrmjzytvSST4gQX4UudtgSjFH9MuuzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796369717;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=NyMffxyYzh3lNUL4n8uUaB2Cs94YJ4IX8JUznRPEBnQ=;
	b=oGJkX98h62MxYi34gvGN1hMMf7varnwYoTe5DjRmZjfTEPi33A/9lkt5ivl+E2DROTA1
	 aRK8KI44LQJv/aFP9qqpS/XUfKAtYPftUCMt8ymmV+DI7Wt8ivAHkNz65be13BNRP3APi
	 mdB/Ej1TGLk+mDCx5locBpl3sU8dzmPa8cv65lBiHGWcdmtRoDSqrIBJ+MQVMS4HBO4/Q
	 YfABOdr7it4jU7qkkErGIqpJXgbHByUGdTn9+0pBXTyujRHHNf2+DSiechT1fuXeQS4W8
	 KjRF8jyzJe/AtHIb6pzo6nOVEIz3PxE6944xbztq9LaGigXLsq38aHyEPPjs/ZcT0/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrii.net;
	spf=pass smtp.mailfrom=andrii.net;
	dkim=pass header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b="Qj9zqOI/";
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E930606A335
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 07:35:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E930606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andrii.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrii.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=Qj9zqOI/
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3b09a83d12aso463907a91.2
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 23:35:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrii.net; s=gmail-2025; t=1796369716; x=1796974516; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NyMffxyYzh3lNUL4n8uUaB2Cs94YJ4IX8JUznRPEBnQ=;
        b=Qj9zqOI/62ga3K9y60csPqqH59pKA992hHNtkK+C0HmoBm+DteJlHz0DMEKvrYcRle
         oW2Z8YyvSAcq0cynNdT5SvluNrMAfHFokKanuUiUux8k/bv5KTV9nsRCWzOzXbshZ4lr
         6tnoB2fPMt3t/9fgFabQKSFZ8hTN2WawyrEOsHE5ltC+fClchWVYmar13pJIbxXQ4JEa
         UMbMI9BNSsCMC3+n+W5FG7QkLVTtjx2rJuuxc3ONuwqqV+ZidcXs0ltn/4sZiK8Brtiv
         K/L5X3dbsoZcE7Ei0rr7WjyaNZwC71WHu4qs4IzU0QJ/PVBmrLvol7UCq16EKNXScavN
         lKHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796369716; x=1796974516;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NyMffxyYzh3lNUL4n8uUaB2Cs94YJ4IX8JUznRPEBnQ=;
        b=URzLKDCt1/aZn5qxIk2v8c6N4ky2TsFfeeFu+IGCdBwRc6Gxce7Ef0+Nql0GFclA9j
         qWGjCh5OM9Bv7OHcxyYWu1KvBqyxvt9Ba/sXlAa0mE0NFW1oaUx7MLuC0qzfjA9qlt0s
         58m3GXKk6O1neVcPMGaIN+i3u1kKipB0Ylsc/H8eDlA7E8KWiHOgemEs+LxbaP1GQuG1
         HsiE6OfLfU2A08veVMDppb8IODJT3hMhBTtODCUK747cF/6TgWxCWRnif53yFGHF7XsX
         vYylH6oh9LJozg9Gtg+97dLb7ZsSFgPyF/fM7g/HfQd2+SIKbuCp+vEBKRGziokB7pSz
         5pFg==
X-Forwarded-Encrypted: i=1; AL+hErFAoy85/rKv0y0LbBJQvzKJQdUyvUW8R7nIdOlB92dfpe4Tu1+C5bV8SgZxY8W8x6WWMUlRsxk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ybIo5708GL74v17CSQ0mGg57c3umw8nCd54VmKW+oSiFpbLEN
	GvNJ5qej91ilWEAhFgU+YZqSICQr1L3y2gtvacGpP8ALsDu/QhsPpdj85CLQSilUvdDKdBBcYd9
	YfiSvfLdw6KWibzo+IH3sRXslmRprRRpyGnrFA1o9GfZ5Vc3h8V1T
X-Gm-Gg: AZFdTZcRySEEuwpze6j1COptFoQLPzeClHMwwej8TL+AkZDghQTdxcxVe27gn+QeVgt
	2iwblZaaX0IP8bSqbp50xpT5rUrEXVVp6GKM/RTRE1qDcwOgZ66hUNBwpZLQ8xFDW9dFR0VyhGw
	BL445zWyMsM0YYkoacL6qPV8035CCytYhPcY7xOGjc4az5N5FWIM1Vrd0e+Sl40Wd/XByr120eR
	9Dr8tq2Ei3n01zb6nlPmollyZdRLP8rPeaLopobn7ZYKq/2B94+BBNwkvyokvsiPJgEs8R7FeJn
	lzepIg+rCVNdF1Q74/hETi6h3JyA9fUulGLY9zKx5R+ITutzQCEzzv9BeNhtgJf6ry1fxWDSZIu
	CkOPGYQeINQMZivYHzDqOu5WnTH3KdxjL0DRE2D3TDWsGVQ==
X-Received: by 2002:a17:90b:4a42:b0:3b3:fd13:683a with SMTP id 98e67ed59e1d1-3b5e06aaa6bmr1017889a91.59.1796369716694;
        Thu, 03 Dec 2026 23:35:16 -0800 (PST)
Received: from andrii.ai (mac.hestia.andrii.net. [2602:f337:ed:4865:7374:6961:204d:6163])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b5c7bb9b71sm3381928a91.5.2026.12.03.23.35.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 23:35:16 -0800 (PST)
X-Relaying-Domain: andrii.net
From: Andrii Tereshchenko <opensource@andrii.net>
To: David Ahern <dsahern@kernel.org>
Cc: Stephen Hemminger <stephen@networkplumber.org>,
	netdev@vger.kernel.org
Subject: [PATCH iproute2-next v2 7/9] tc: refuse malformed percentages
Date: Thu,  3 Dec 2026 23:35:13 -0800
Message-ID: <b2903b97-52aa-448f-84db-5f660afb2b5e@mid.andrii.net>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <3c88d843-f74b-4982-88c6-2bcf648348e6@mid.andrii.net>
References: <3c88d843-f74b-4982-88c6-2bcf648348e6@mid.andrii.net>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

parse_percent() takes a bare "%" as 0 and accepts NaN, which netem
then sends as 0.

Require digits and refuse NaN.

Fixes: 927e3cfb52b5 ("tc: B.W limits can now be specified in %.")
Signed-off-by: Andrii Tereshchenko <opensource@andrii.net>
---
netem loss random nan: was loss 0, now Illegal "loss percent".

 tc/tc_util.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/tc/tc_util.c b/tc/tc_util.c
index 5f03f950..27e64d0e 100644
--- a/tc/tc_util.c
+++ b/tc/tc_util.c
@@ -175,6 +175,8 @@ int parse_percent(double *val, const char *str)
 	char *p;
 
 	*val = strtod(str, &p) / 100.;
+	if (p == str || isnan(*val))
+		return -1;
 	if (*val > 1.0 || *val < 0.0)
 		return 1;
 	if (*p && strcmp(p, "%"))
base-commit: 06b62d179bbb5b62cba965dcda48a613dbc59416
-- 
2.53.0

