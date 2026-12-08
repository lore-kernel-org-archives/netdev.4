Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746104;
	b=OQYPkeE8rwab0NUWrfzM2ZhHtaQr9d4mlriSBJ/BhCI5AbvdI+Clg2EkUIF3Am+cSwfr
	 9yRMyAeSYadOnnOsz28Sifm0cYdo9swfCYoc7kt9DA5kaciyYWy7skGyFMNylWavzGT+g
	 7VhgQPE2iy/DjonTfMFKJy1OlLm+HHDwMH2hZNjmO+rTGHYesIY8BRfRRLtZpxuUHt9rv
	 HZiUVwTUdoAeRwiiJ3JeDcmEbuNOBvsbNr5ZR/wYFayFUsw+D0doi6vvhpOQkLUkaGK8w
	 oKaSS4h8z5w7M6Joq9cipqTbVc5FXxccGosPWaVUq7gKTU3PNU/7REjmzIUGvy3HE2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746104;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=0y58ikjT2emGjRWaPcx/N7nRkX0nzH1MSs7ig3JMc9k=;
	b=EfsjWo/QaJ3Qq0NGW0lPbgbJjigDWx0FTlifzQSo7JdFYaycNhQli0y1aR6d4ux2OEdC
	 yn/NRTG1byTRB1sHpKbHyJZWWaSR98sUUZREUIMy6nzXIeZI642Vj/in0eCu82SKacF0h
	 u+3IAb75nMCTdrlgd7ViR1vWUzPPFPyGjPyZs873M3FM/z8JVs5iJ8KXVmqr8HdEm1OIn
	 jPAE06dRCy870yEJ73RyyCX0pkwgf5TPxDMiuhmSx6fpHlwfgRmzHQ7OnH+WcQ1o9Rkt3
	 PephrAMy6n5R1wOWKM9kTRTfE2NPKxqCg0vywfAvAM1LYnD/aqq8yBf0rzxh7A3UyJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tPRI2vI1;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7F7D606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 16:08:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7F7D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tPRI2vI1
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f0621eec70so118425ad.2
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 08:08:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796746103; x=1797350903; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0y58ikjT2emGjRWaPcx/N7nRkX0nzH1MSs7ig3JMc9k=;
        b=tPRI2vI1wwxygZQ3PO5uvcQNoWDiEEm0a6EMPTfrz9T/1vEN4H+8LFvfpB+JjccASi
         GnLLPGeOtlqNreMiJ/gvgzrS9R5ChR7est6WrXyb3rI4DvEcQxcqBZyjz0GiKdsPYTeO
         UDHQAhEEav8WK6Ep5Hz17dBI95lOFP0FGcRwdS4MPYcvFjk0a7HqtKfUHFKbayFeq+u2
         LB0FZFi9iLHsdanUlqd4oT4bqV59sbmpoIKpOA2bnIrv2WVOmPq8QyzioPq7mf00ZqbS
         sWAJ0NJBb5cHYy0IVjgu0XRe5OOVX38A65cRGYfVt2OUs+LkOduvYoN9kAuxPQ2OGZk/
         oLfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796746103; x=1797350903;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0y58ikjT2emGjRWaPcx/N7nRkX0nzH1MSs7ig3JMc9k=;
        b=sDqvRb9Ecy6umYpLZJhFOFyK2TN7s0EhJdX6XgIdc6WZDnzpiXh/WS7q3G6l2CQc4m
         QGH9YXioTqmkn3rU1fVhaq3HjlV7XHA8yA1xKFFtGkoeAtQAUuE+MLMnRcSzjq6FXz2C
         CG1EBmd1ROUcBdHdvaqyCtkJeRZCuWm4DuUZN+wvaJJxrUxeU1vcujN/HS+vgMYNwcHG
         PGYhLsW+WQ57SyUCisrKYuZCMdl16yt4/FJMZR/jENQlsBAZOVSsHNHImNqadvTrpizp
         UETF8o/1Lf4k4jVnaxFPfs1/jRaxQoWhnEutTPXr4APpeWFB06tOiWCWL+aqr/ZB1sZE
         d5bg==
X-Gm-Message-State: AB4q+uH/3K4ZxShwoNgjcfWgLZBzsa4Tb4kW7LOjGIjD8hOUGnsMJbcC
	zyCitrSQGOZVN2VcBHc3C+/HHDh0JvWL/8dNAEgD5MSYIV+LLOYAL5c+U7D6W8ry4GtRjONFM4J
	2+9TdBhoEHQ==
X-Gm-Gg: AZFdTZdHLsP+Xm6hB1pevsz5xZ/h7n+bP42GisY8xFEkOora4NWtttgXqkbr2jiNgHM
	aPpPcpSO+Nq6KjkniRaBWogFG/i9Rqn0SGCNWeiv+Uyn6Hst2UK1CKczBCT6iTnHVLXKngkapyH
	Vc9DFVEvzw221PYOOOA60tSI2ZMHn9LempGuNCccEhmwfeIZNIZ5z1fsG+RsSRIit/FHQNIHzrt
	eVqY54LJq/KonK1xYfIPBuaWb5bFMWqdXaNKCHF1Wb8t4WTOE+5Jr0xuR30MDpIWvpbb9k5o+++
	sMntqjCv90av9QllzdziNcY1V3/gAbbEpxW/IiihMj4Le0YDPG0zxhy+c8wEul/17x3yLYvNFAO
	1TqyqD5+8Vh1/cIT4Fvx15RbDRd9uwgZMEWehifwf2VffhQNaUJO61Y17u7KYS5DrD3N3Ew0DaD
	0IgwApoEdLsSopzGhQCiwm/nfjemG/8mrldv3wfBnQHujfR5bM4YsH2IeygIZKzJP1e8M1dXc6/
	TFrSUTFm7uwW+h7h4TqtdrQFw+Ea1hirB0XzytPZr8m5w11ODWVb4gf3CC0nR+adNQ2zkwpxPEz
	62gzK/3bIKvGIMO261KeDAaGp9GeMWnxBBoWWhr/geYZq7Wbryg6p8KvE/XQliuqJVMr
X-Received: by 2002:a17:902:e84c:b0:2d9:4358:73ab with SMTP id d9443c01a7336-2f1ba135855mr155445785ad.19.1796746103174;
        Tue, 08 Dec 2026 08:08:23 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78f9e7dsm71053275ad.26.2026.12.08.08.08.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:08:22 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2] tc: NULL terminate the argv passed to parse_eopt_argv
Date: Tue,  8 Dec 2026 08:08:16 -0800
Message-ID: <20261208160816.4085824-1-stephen@networkplumber.org>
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

This is bug found while analyzing ematch.
The function em_parse_call() allocates an argv arrayb but
forgets that POSIX expects argv[argc] to be valid and NULL.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 tc/m_ematch.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tc/m_ematch.c b/tc/m_ematch.c
index 0e55f41a..683d5486 100644
--- a/tc/m_ematch.c
+++ b/tc/m_ematch.c
@@ -182,7 +182,7 @@ static int em_parse_call(struct nlmsghdr *n, struct tcf_ematch_hdr *hdr,
 
 		for (args = t->args; args; args = bstr_next(args))
 			argc++;
-		argv = calloc(argc, sizeof(char *));
+		argv = calloc(argc + 1, sizeof(char *));
 		if (!argv)
 			return -1;
 		for (args = t->args; args; args = bstr_next(args))
-- 
2.53.0

