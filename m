Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365162;
	b=BQ2sQkMCxm/17ZEnZBI0MiQLF4D26npvCcMx9r4VRdhRkotqIErfAArvNmzHIaZVf/3t
	 fc3QEXl3nermvnY8WWUnPtGeJzlNQ5cv+qLq5aE+FLsNDNBR9hN1xShrmhDmWhkEpn49+
	 DjersRoF9mL7aRT95coKk09r8xPJR+P1p3N7Z3G663KFhCTcMrbIwrKxHrhh5XmDOzyNO
	 acVPKjrErQ8xiZMyjv7C+uq1Wrk8gh5xPMH7UXTiOLBwYLHIrYGL085RxbyXUJcDqhLgB
	 LeCXK3F0jbtIc62UBhtFJ2dxGwmeS8dnVA69UksgvAN0vsW85SsA3Yjy5qaaiokoboA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vT2T5cNXyQxOnVvB1DByO1lXCnWRt/RrKqXjJ5rBgig=;
	b=QLx/sbRHZJ5epgxSEZF76+6AjaHZ6MxnWsOLPyHlBh0LbkNIs1bjipIGjF0HTVfHNbJq
	 DgOjRvE1ZYAFOpXQZjWNjtxwmN0Dj3VINiDfrARFqTj4McS/Plz4v2ptehczp89cwMlbi
	 ZJfXdfoBm7LrSJqfFer60BL3dzrjy99rLKojWB9thpH3NIRbEoyEQmd2/FqCycuR18HGQ
	 Fo+a1sr+7d5rALtTYXjpryz91TtbPhIzf03yI5zNTbTqCIYr36b5q2OQ8yalCy7EGhI7p
	 /qbQbry6JvEE+ZZrHCGaSi/0nioHvOIx90NgJN8u+8d/KQSpGg0qW/XI7+sNReYPH4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PMmHu1bf;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B920B606A31F
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 20:06:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B920B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PMmHu1bf
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38699cf08dfso1806625eec.1
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 12:06:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797365161; x=1797969961; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vT2T5cNXyQxOnVvB1DByO1lXCnWRt/RrKqXjJ5rBgig=;
        b=PMmHu1bfll4EQoTg1qzVqmPwCdTrAZekdH4xWzk6cx/MJhtnuTp1RIHz91A05RQl6P
         bEEemmNu09WqJYrJTekfsS2p282qj47aIOakQj+PdIwl6tt1q53DkBseghLWTWKroO/A
         p1B3UwdeJqQizuV9k1B7pT+Q/E8W4VlIV4qma+tJ5DN6tn5HaYgVlE83JmuAVM6YTcIp
         CXlPhWD9SWuQgRe5LXbOIXL+gNhX8mKPOg28Ui6dz7WUhQjHX861knUSfp4eZJ/MdEYL
         uLQ9h/dKN9T2lSoyaAAHEmHwkyvBLIOc3aQDm0Gk7I60RKGgcvlx5q7AXZ1ziNbR0JaH
         u4uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797365161; x=1797969961;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vT2T5cNXyQxOnVvB1DByO1lXCnWRt/RrKqXjJ5rBgig=;
        b=tjkhSecfarJ+LJTomevZuUB0mXnJ+YqmesObrrgIFrxONEz+nOqiXhcUhBS3FnUfN5
         KMNgddwnASKcxm6UlJmFxyAXrnIKn7DPKfU5xc3w4aSwF6xhYjRshy1wWNqHYr70f/U2
         rXedXHeOkcvbFWqW9LGjZu1Ab9RPOy/V8Ba/ZGYMd9cjONcN+yUc1W/89OKrwFaYErvH
         FNRSiWTHglPxbO/3XdEF8vnMGvp7fEC5TVZloXd2UM0NYaL/RCV5+JI8B0EVGi0JOA4n
         1rmKi18KmfyiJ9I9SSDTTELCU9e6Y00YkSTJUajVMrgYjoHa45lTwNma7jUx8nqq01Nm
         JvHg==
X-Gm-Message-State: AB4q+uG+53eZVZCNyWWytLmpIIWl2K/1DJUTy5FViPLhVuAUyL/+KRWG
	JclhKRucOG7uGE3vCfSgb57tF7Q1zmjHSA66slAE4FfdiAdS4Vfd3BYI54BuBQ==
X-Gm-Gg: AZFdTZd/9UNGxR2XQJ6NJgiOOL5gAHHVD1To2cNHtB9RabJGpG14nATwB11ammx2PFB
	uWipvwcHCMpCqZ2DHaJ4rY/loYmhhKB/spJJf9iR++nZv+qYFchOhHuVWNyCEkYxKnV0+wVg+i8
	RCIIxbb2Ymc1BL+G0F2j4MkT+TeMSMzYbrLnmaYgcbW5ktwQ0OCRolWdYoIzxPTnyOsWdLyC0GD
	8Eb3YpAPllU+F6XtZAbyZNSFDaXg5lt9HBhvlE3scTdKqvzftjf2eSMNXfJny+TShYTLlnhhrZ6
	4VdfVt6rnlCNrCti1p1xVi2NVKYlXyQYGyRPD+Cv6im14LukvFhai1Yg2GUxEZhdTLNbWHbdEYD
	6WEoPJVeuVlrjkhpPVqBnoHFofJndnCV8H9V7W6m/Jq5EnNqEVooeGHD0ireESp4WWGTHj94rF9
	co8cMNO6YBZjcaoolljCQCfLmpTOjmm4jcwJdtYK9W86Ay8+Ta/YmPUsPpM9kmH/NX/upf2HqXB
	65EJiBYVlag208L0u4kln/m4rZhMkjwj779mGNJnn4yKD/PPU0gEfWijSEIZNqsPLEWFk6z6ed6
	AK4Q2y0Krj2vhp6nE7Fy/+TcJxMs+qwKLqix/S3hFCF1H4H17C2JIv+lfyBUQBAUigSUi6DJO9q
	CvYfswXULofjlrlP8rdfbXG4/9GLKGt5aK5b7vbHr9yr/U0E=
X-Received: by 2002:a05:7300:5bab:b0:38a:3cd6:10f7 with SMTP id 5a478bee46e88-38a53e27d19mr637268eec.4.1797365160943;
        Tue, 15 Dec 2026 12:06:00 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:2222:bbe6:49b5:495e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a51211590sm1643921eec.19.2026.12.15.12.06.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:06:00 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: netdev@vger.kernel.org
Cc: David Ahern <dsahern@kernel.org>,
	Stephen Hemminger <stephen@networkplumber.org>,
	Jamal Hadi Salim <jhs@mojatatu.com>
Subject: [PATCH iproute2 1/9] tc: ematch: accept a match that ends the command line
Date: Tue, 15 Dec 2026 12:05:50 -0800
Message-ID: <20261215200559.1930298-2-dave.seddon.ca@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261215200559.1930298-1-dave.seddon.ca@gmail.com>
References: <20261215200559.1930298-1-dave.seddon.ca@gmail.com>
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

An ematch expression that is the last thing on the command line is
rejected:

  # tc qdisc add dev lo root handle 1: htb
  # tc filter add dev lo parent 1: basic match 'cmp(u8 at 0 eq 1)'
  What is "cmp(u8 at 0 eq 1)"?

parse_ematch() always steps argv back by one to undo the parser's
look-ahead. At the end of the command there is no look-ahead word, so
the last word of the expression is handed back to the caller. Step back
only when the parser stopped on a token.

Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
---
Tested with basic and cgroup filters. A match that ends the
command is now accepted, alone, split over several words, or joined
with "and". A match followed by classid, an action or an unknown word
behaves as before, and so do the parse errors.

ematch_char is the parser's yychar. Built with bison; byacc gives it
the same name.

 tc/m_ematch.c | 6 ++++--
 tc/m_ematch.h | 1 +
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/tc/m_ematch.c b/tc/m_ematch.c
index 683d5486..5b183403 100644
--- a/tc/m_ematch.c
+++ b/tc/m_ematch.c
@@ -361,8 +361,10 @@ int parse_ematch(int *argc_p, char ***argv_p, int tca_id, struct nlmsghdr *n)
 	free_ematch_err();
 
 	/* undo look ahead by parser */
-	ematch_argc++;
-	ematch_argv--;
+	if (ematch_char > 0) {
+		ematch_argc++;
+		ematch_argv--;
+	}
 
 	if (ematch_root) {
 		struct rtattr *tail, *tail_list;
diff --git a/tc/m_ematch.h b/tc/m_ematch.h
index c4443ee2..df8a25f7 100644
--- a/tc/m_ematch.h
+++ b/tc/m_ematch.h
@@ -106,5 +106,6 @@ int em_parse_error(int err, struct bstr *args, struct bstr *carg,
 		   struct ematch_util *, char *fmt, ...);
 int print_ematch(FILE *, const struct rtattr *);
 int parse_ematch(int *, char ***, int, struct nlmsghdr *);
+extern int ematch_char;
 
 #endif
-- 
2.56.0

