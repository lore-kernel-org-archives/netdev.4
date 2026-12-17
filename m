Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529559;
	b=arfYAj5Y8wiCK/S3ONKqjJquN5ypWwECsLLMTLf/1rLdVs9vGsD5mehp9gNcQbB39aAu
	 VZ170eHV/oHAMoXg7/lRvdewIaEr4ZtPyut5Q9nmLtOb+HQQG8kC06ZdTS25B5wL8VP1u
	 26tadNMlG9Cb/qdbn17h5kDfyG1HzpbeJijr3tvNDHy4KarAjO8vaPSAQNONYuPtbf46n
	 WwgMq0CC68OZuQadXgzcpiLJV598Pi/QGJzay78X46kw9JO++34QJ1K3Sg3wtJz1PsvCi
	 4wljc19+o8oVeZBgADN9svw/JjaU/N8HC6GHzydQ7VPf9y8FeY2A5a9WYZJXtueXn4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529559;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=95Z/OW3BEKVkhHPCWQmoCUo7XCurZogTan9CfSCDk/w=;
	b=Qr6ZUwScCNbpaFgVsJgWVWFs8ItDDAwueQXF2xWKofwat267Fa69bY7JFwbuRTLeliRe
	 uceArJ/i3+oxVEwqrScuOpiqaeyimX7304WRDQn9nxEA6PVdd4gzVt+uTnE3tKPd23Ub4
	 rJcRQEOwMY+W7d9OPWn6QRyUJJBP8lZUpyOtq/GOu+WiIfT7dBKu+/yPf130Gl39Ne2z/
	 B5rGrE0Nby5LT1I/SpQWvBcaQ9JTSNhQwQ4bEEM/GrDvERwExKxVG7BbVuUeLMZzfA5dK
	 OjnatQQ/jrqbgDbSY9G+YhpYTk/1EBUXMdGF8y75Cn3lIs2mY4lXv5kxkGDx7Njkg+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=jk+0vKYm;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE215606A323
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 17:45:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE215606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=jk+0vKYm
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce1a6b24b52so580580a12.3
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 09:45:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797529558; x=1798134358; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=95Z/OW3BEKVkhHPCWQmoCUo7XCurZogTan9CfSCDk/w=;
        b=jk+0vKYmF6II+7WgdAyaomF2iZkaxUioL8hYMgNPkjWiBkiQ+u18VauC9gcUN/CBQk
         nh2O4mIBwHMbbQT9rhRMlUB1+t001I4GzIIJdqa9Vk1n1LunHRGOtTluEXoEdinenPT/
         XjK1H3gLUZliIPmqZMkQiyBWjSxlicnYzTnS9vOXu6nsL+NPCVfq1IBgiiNGuQ6LQUDQ
         zmDta+ubxYM69lCurwXOsS5Vquk+24AgGPeucXRh9gLLSeLvNroAQa9VxqF9OtwD3fBf
         ZdjAtxyj8MbOtzbWAQCkZ+LqXxGln+mSs+B9FpnZnPiJUMpOv7X3Hf215uLgM1oIOzyO
         S0RQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797529558; x=1798134358;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=95Z/OW3BEKVkhHPCWQmoCUo7XCurZogTan9CfSCDk/w=;
        b=RaVm3eBbcHRPZ+iXATqzNQjJDz7r5Ikpxu3YfIDW43WYoPfvf7cNwOAa6+dT/e5uXi
         KEvRECUCWTNWEcBBu7ZhQuWnTc5BvL1cpNDyKt8DLc4OVxBWkFmqrThJX/vx9bz16rv9
         33b6oK9BR+xvTPqH19ymuYxZY6V8dQQOYq386VOphYwg8O/CUo2ec7y7IkPWATn+NFX6
         lz+LQTkR7SidLtQqCjwyJTjRzIWABLRgnf2csOjwsUU/ENFaazkwEFbvla+oSmcuaivS
         sEAiyC32X2t7pYuLgvo7Hybsdjjb1dd+KBVWdz2DBzZMbWQhbFDM8y22xED9TPxMVw2s
         uOUg==
X-Gm-Message-State: AB4q+uG+zgQBteidozJOQo1Fqm50SAoTMuMSvHaAGvKM8EMfQL29E3tx
	i68XmSY/0UIFVMz9IE0fwYk29m2+FtkoikH/QPmvWKjI+CZRS+BU8cYCrsxR9FL1EMjckT1aJ7t
	0DdUzR+M=
X-Gm-Gg: AZFdTZfi569eYghPpIQhBfYYIZK5CCLjQiPnga2HR/v+IUsEtu0xMbw+E6BW228HxNL
	z6WcFfhAYXiWNcrwk/DaAk4rLYSOpBOeg6RpwDhYkbfCg4aMozx+p8sU2xkBw2p8RdWAjMwqcqC
	G4GU6SGrQHcV+2ECPkTPgDWLWqapKsqKthjCWDuNga8Bnuji758lZiPADWlJrxQ8yz6ROs8KRon
	FCIayzg6pTSMdI71dMnVDnWbMbCKaDn5iewEvZyHBTwL/LujjTRj5hcZ3VfpTKCV6Nkvhdh7eWq
	8066hL3HcD+T9+nSHhJqirLBJmGKSiwHEeUbtJMDON4XZHCa5+NU0wEv4BxRGzcLIGIiRGef0YF
	w1pJFkZfgk30jjObOkmCnqVChcrCPV+sh749I7zp03iDIqp4DimDI4/4a83N7QHE/m00zNWXUGf
	JybKU9+yAxrUkkObrmvhjnK5bT52Hb99ARNsmKwEn8VWzSAbFE2japRWwUtt9F5VzmsW81KwsYA
	jEILYusGw/tPDgR4VZAPvkpk6CVGvY3grtTW/dc7kb6RnNNmvu21XejDY1lwHoentssGoYvuc5I
	mH8VwI+LKiATZ5zgun/i0sxbutgt72yEX6ddi11aWLJHwp5ooylZX5gJgNiavMf9hfYsnKTLC4o
	Y2nCGqcgNh7oczJaKBnlXoGLpmXO9f8EEvJA=
X-Received: by 2002:a17:90b:1fc8:b0:3b9:6260:318c with SMTP id 98e67ed59e1d1-3b9701a1d79mr2098451a91.39.1797529558070;
        Thu, 17 Dec 2026 09:45:58 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf7897bsm6640857a12.18.2026.12.17.09.45.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:45:57 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	jhs@mojatatu.com,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2] tc: ematch: bound the match index by the number of matches
Date: Thu, 17 Dec 2026 09:45:29 -0800
Message-ID: <20261217174555.167796-1-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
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

A crafted ematch tree makes "tc filter show" read past the end of the
match table and crash.

print_ematch_list() sizes tb[] from nmatches, but print_ematch_seq()
walks it without knowing how big it is. iproute2 won't build such a
tree, but a raw netlink message can.

Pass nmatches down and refuse to step past it. Check the container
reference the way tcf_em_validate() does, forward references only, which
also stops the recursion a self-reference would cause.

Fixes: 7a473c77e613 ("Overlooked one more file.")
Reported-by: Anthropic OSS scanner (ANT-2026-6QB0PPNT)
Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 tc/m_ematch.c | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/tc/m_ematch.c b/tc/m_ematch.c
index 683d5486..3d1d917b 100644
--- a/tc/m_ematch.c
+++ b/tc/m_ematch.c
@@ -390,8 +390,8 @@ int parse_ematch(int *argc_p, char ***argv_p, int tca_id, struct nlmsghdr *n)
 	return 0;
 }

-static int print_ematch_seq(FILE *fd, struct rtattr **tb, int start,
-			    int prefix)
+static int print_ematch_seq(FILE *fd, struct rtattr **tb, int nmatches,
+			    int start, int prefix)
 {
 	int n, i = start;
 	struct tcf_ematch_hdr *hdr;
@@ -399,7 +399,7 @@ static int print_ematch_seq(FILE *fd, struct rtattr **tb, int start,
 	void *data;

 	for (;;) {
-		if (tb[i] == NULL)
+		if (i > nmatches || tb[i] == NULL)
 			return -1;

 		dlen = RTA_PAYLOAD(tb[i]) - sizeof(*hdr);
@@ -420,10 +420,14 @@ static int print_ematch_seq(FILE *fd, struct rtattr **tb, int start,
 				return -1;

 			ref = *(__u32 *) data;
+			/* Like the kernel, only allow forward references */
+			if (ref < i || ref >= nmatches)
+				return -1;
 			fprintf(fd, "(\n");
 			for (n = 0; n <= prefix; n++)
 				fprintf(fd, "  ");
-			if (print_ematch_seq(fd, tb, ref + 1, prefix + 1) < 0)
+			if (print_ematch_seq(fd, tb, nmatches, ref + 1,
+					     prefix + 1) < 0)
 				return -1;
 			for (n = 0; n < prefix; n++)
 				fprintf(fd, "  ");
@@ -481,7 +485,7 @@ static int print_ematch_list(FILE *fd, struct tcf_ematch_tree_hdr *hdr,
 			goto errout;

 		fprintf(fd, "\n  ");
-		if (print_ematch_seq(fd, tb, 1, 1) < 0)
+		if (print_ematch_seq(fd, tb, hdr->nmatches, 1, 1) < 0)
 			goto errout;
 	}

--
2.53.0

