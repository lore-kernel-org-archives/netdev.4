Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797883829;
	b=g9x8d8g29jEkogAuusPETowZMnJAP11mKC+fIps76oUQGjFXpzyBvn2iMg8Rm6NYjHph
	 1KHrtw6rsUwIqCOoNevjslObMWc29eMSxetKtxrFSYwhvxbOcF92+IUgqhWw8PcxAxpCx
	 0m90j4fvc9KrEOj1XiE7RvsluZspa5yYAZtqKb0++7XDfuqXmxn9dCPFzq+xtjTRZYxcx
	 qGoJxjf6i0ohK67GHhzNrB+El3fZirETcfeRhu5TqTkQBXxR+LfufMd+GgzRfnCKA2AW+
	 FjWaNXDIs06PWnXTxOvmJMkj3OWZx3hw3RbUE+J2dcyEGpkM1reVUwNl84hEKhvuGqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797883829;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=szkI2lJyPfQwdduYvHsVQGJNJ/CiFI3y4TG+dPsc2Ic=;
	b=NBXdb3nK/K45KNfXkgpjOkNI2ZpW6l9ECNM9SBwy7WlV2j9Uoq/3krQtrJhuC4XRs9ik
	 4uOkraGn84WkE3g4Pl3JsiWEi5Mft/CAq1bc/qnTrdfQKGscyvCSZn7fzNW2JmG2i5eJg
	 /o9wlPbfeJxNbdPnOcUsojML5SXABvs8/BNIrvlMiP9w9qE0TKI+/5oXLOhOfb3goWgun
	 MTy/Kr+dEMeDaetW/AoXptR3/KnWicXbLchZb6p9+VTzZtGybRbF/zYnHUX5mfaGXyhTd
	 Y+viDlxvMgJAm6D6c2rMTmUuZxQvxixAyeZlQg05wsymXbWJxlH0AIrz/ZxA4Dbg61g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=sRaaCw9K;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2ACA606A33B
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 20:10:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2ACA606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=sRaaCw9K
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f76f7542edso122125ad.1
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 12:10:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797883828; x=1798488628; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=szkI2lJyPfQwdduYvHsVQGJNJ/CiFI3y4TG+dPsc2Ic=;
        b=sRaaCw9K6TDZltVzD+mGIy11z9O1n1BXL7E5P+tSe8n4HYowwcSv3l6q1tP95ndEoa
         XngARmODL332O2wg43ACLmSodqCEzFqbd9m+TrwID4MMt2/YIEWKP0UqjABdGY7N4UC3
         0YnpHXjMIlakdZKpyUT9PCeg5+1smf6/ZYbiWDYaz4SyYe3+bxlOROtoAU4W3gyV9ZXV
         d0dC+BbatYoRSR77gUJ7mPfPRcOVUyJicksOJtkR4yIlJ7dvKp8rI8ObFK7DXwj23BFd
         qhMh76gAw0/4X4I6j6G0DlSW9m/bGCoy0nbok9ZYjLf3uBLWgalAHl9dS9D8HXERDtbK
         pBhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797883828; x=1798488628;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=szkI2lJyPfQwdduYvHsVQGJNJ/CiFI3y4TG+dPsc2Ic=;
        b=jqEQXT19plTeJ9dYgApDXAu9QGmiz6rp4ANHI1cWvY5FmhKu7AZ2Wnf07n59HW1cne
         0yzZCneHeSTPRvh7E9Gmw8cYnPIKpdECogsfWLkG0hnBmOBswiDUpw3WkyfDx2cYZfCI
         MKJOd4Oxx4JI3+TWf84Gmw7u/lnhAuELqjCYT/9XshuwKuSPNVIFxnb8KUyMMY7nCq2+
         zmJdjLpgpxG4saNhZ9PzzQf8sjniQHZ+fA7+TI+2qTHMxDeOy5Lm1Gnv9t9pASID+ktW
         ZgoTBPoXdzH0y6vs0vXKWNeEFc8RdAi5WFq31ZL6uw9nGqtNUU92eZQm7uRgCUWQqMyk
         dn9A==
X-Gm-Message-State: AB4q+uHEc2zFTaMZxOoz3loKgU4f9gZULJ6qRIiytB+mQyMJbkj5C0oC
	vXfdiw6mziee9YmgB5iAK4AI2JYILA466ALZYgViCLiVo/bXFwXUTxPesmQgK/F2vjzfKlBqsHW
	It/mJGNI=
X-Gm-Gg: AZFdTZeE6AWOLf2j3UCpDkQNyY+VKktXwyqVIbhko7SgIHMHqtZdLFyFQy1eD9m4grp
	LAyRDJAP/JSHpCk50peRGSTAKNLDP8Rx+yap1844m050YdlibVT2y4LgHXl5WNrEoXzdHRNqrc3
	XX7J+gmPNtZ2SAgbeDkZIKMEFvCY4F+5DlesJi8KPoWJS1GVkP8yuxgWw/dTtxEprpjQpHVuPnD
	PqAxKcGt96ZsM031zdJ3zbSlo8RsD66vjpevTalWcZGijm7gzT7h1MCzWd69rNYZspQP5kNPks1
	ccrEnGRzhglecXZPq0T7qu5syR7InAKU4dSTyxy806J9IsRMVz3TZ5ys3FejSOlavb48z4sSaJ/
	U2kJp3aN6D3L7MntqhKu0S70H1o1lU+pkt09aqqIy0iQnL+yEddO0U/I5JQ4HfFitLpDzopzAqk
	CtoP3QFpCNa4vF2xEy2Kkscn3NcEIv13NJ0WNqixYuvnU1qaDR++B1wRzhhZi3JjQ2irpC+Hyvy
	I4oP91zE51oxIcmVQZQ4+YzPoGBBwCKas6bJ/PCV5AO5z63q9mnHOlXr6OLpGyx6zYdURRlrzME
	Qf3+TAwxdOZChlpdQyph7pOlKSQfU1W83EddOtY2f05xmqWq3M+KqO/L4AP+gXzNid6MkXUeR/5
	gimGfPvFb1bhlMQ==
X-Received: by 2002:a17:903:46c6:b0:2f7:12b2:5a11 with SMTP id d9443c01a7336-2f712b26684mr52204525ad.15.1797883828085;
        Mon, 21 Dec 2026 12:10:28 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f75509fb9bsm18834235ad.34.2026.12.21.12.10.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 12:10:27 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2 4/7] tc: correct the options listed in usage
Date: Mon, 21 Dec 2026 12:09:17 -0800
Message-ID: <20261221201021.409664-5-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221201021.409664-1-stephen@networkplumber.org>
References: <20261221201021.409664-1-stephen@networkplumber.org>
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

The usage text disagreed with the parser. It advertised -c[olor],
but -c and -co are both consumed by the -cf/-conf branch which is
tested first, so the shortest accepted form is -col. It showed the
-batch filename as optional although the parser calls missarg() when
it is absent. It omitted -help, -iec, -graph, -timestamp and -tshort,
and listed -force only in the batch invocation line.

List every option the parser accepts, spelled at its shortest
accepted abbreviation.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 tc/tc.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/tc/tc.c b/tc/tc.c
index 7d69e4d5..edcd03c0 100644
--- a/tc/tc.c
+++ b/tc/tc.c
@@ -190,14 +190,15 @@ static void usage(void)
 {
 	fprintf(stderr,
 		"Usage:	tc [ OPTIONS ] OBJECT { COMMAND | help }\n"
-		"	tc [-force] -batch filename\n"
+		"	tc [-force] -b[atch] filename\n"
 		"where  OBJECT := { qdisc | class | filter | chain |\n"
 		"		    action | monitor | exec }\n"
-		"       OPTIONS := { -V[ersion] | -s[tatistics] | -d[etails] | -r[aw] |\n"
-		"		    -o[neline] | -j[son] | -p[retty] | -c[olor]\n"
-		"		    -b[atch] [filename] | -n[etns] name | -N[umeric] |\n"
-		"		     -nm | -nam[es] | { -cf | -conf } path\n"
-		"		     -br[ief] | -echo }\n");
+		"       OPTIONS := { -V[ersion] | -h[elp] | -s[tatistics] | -d[etails] |\n"
+		"		    -r[aw] | -i[ec] | -g[raph] | -o[neline] | -j[son] |\n"
+		"		    -p[retty] | -col[or] | -force | -b[atch] filename |\n"
+		"		    -n[etns] name | -N[umeric] | -nm | -nam[es] |\n"
+		"		    { -cf | -co[nf] } path | -t[imestamp] | -ts[hort] |\n"
+		"		    -br[ief] | -echo }\n");
 }
 
 static int do_cmd(int argc, char **argv)
-- 
2.53.0

