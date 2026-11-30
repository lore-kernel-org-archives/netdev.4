Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796064164;
	b=iZl74m6rdX/RnbCpTe45wjtxk6JkIVEPuKIFlWd0Y6oti4ESZ8/V5AJOKZxy/TLoOheh
	 tmUW7TzsFEWcrP4zNA/aQ5gmqc+1N/RE9WchktqRZVtVXAXLapF458yPbBiHI61zcYhrh
	 QCc9qmeDsy3O+O8aWta9gHcelxbVfaFaqBxKLgDRtLjTxxaCIPVe5S6+5P3ouoBMq4xCx
	 ShRUj5oFMtd5Nn1iqXfdYMspSJ6ywVnNDpFQSY5toft+HTeqCUhqAOjdXRCQaiA9HDYsF
	 81ZjX1yKDvKGXCexkgHjraZj2YCAAVysU1Fafu4gNW6ZAdKkxsTWRLvCwuoNMxPiznw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796064164;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=QseNh2YXwt9F+HlZSk3TX3+feiJH/YIrqOT5AuRwvw8=;
	b=pE1h3Vq+MAB679IbcARlRIDkK4vUwcqnR1zX0BlHpsLIX6ChSdqcLbxgBv35kTiwQWth
	 CK6axhoFY6+2ZAD67j2CWr2NFyofjezRo9iuM38MA5trK9A+cBx5sv5bHPFnfxEO8lV6I
	 vu9GlYtKB4VUmtESy+W48mVAOh2G1UBJtfiPLAfTyIZKpTwsFY4i2fW0R0uEkFFVRancA
	 aRXqI//51y27tEzBdOdwS5ky22B1lN4dfgWhL1sQjqctdoP1XEKOkmyX4+uxWOFio7OpH
	 7/+mp3V7kIAgmmGeGRaCwLKQgsAziS0jYlF6+zVQI7D7U/eRCLZwqqkTpx1YwJABwZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=P1KFD1t+;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 938EA606A31C
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 18:42:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 938EA606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=P1KFD1t+
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8d9a1df134eso118046b3a.2
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 10:42:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796064163; x=1796668963; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QseNh2YXwt9F+HlZSk3TX3+feiJH/YIrqOT5AuRwvw8=;
        b=P1KFD1t+xr6YZou9isLC7pQVrFsnOuL2aWs5KKnl9+A6Euum1jdStdvqpdAuU0quyO
         eabrvakLNQlBxqi0NS5dP/7cbSrohtCOsmRwyfqmOPoEMv9HIVHRk0uOVl9fG32OOdkM
         2PvC81H4yjdFKlDhFzMCryMjWyPS9UigMfiYUIsHBlp4vxqvrz17wlDDmN/qhO5gJ6cF
         d55F2QdjuHVD5DJ3sedWqQ4ORUFSQKzVek6Ic5O01fGVQ9TpXMwZqD0y9X6zRN5Whe7R
         adJIy3zFG0ffbIiFuVe7cM6svijcLsd1RHaDTBaT8AqRnOJ9LC64TU5HYqfq1dXUQRJq
         ImYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796064163; x=1796668963;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QseNh2YXwt9F+HlZSk3TX3+feiJH/YIrqOT5AuRwvw8=;
        b=Niu8YXGTIbaY6ayJQBkkdDN8AMitV6kWRBtk+MMBH9x9GY7X+dclf9s9z2pBmOzqnH
         cFILHMBUv5rCNopIwXlR5f9/vT6Iz2TOG825sHYOB4OOQvnMkPliYLqRIz0GqS0eXW8R
         aAboWta9yemj8i1yrCBPuFgzRsGIjt/BikCKFmiKAVhCypjemcKIjBGY0oUXXyGQoqHv
         NsPI2ENGzSsWoRU8tyZeTB305pxJMK5IveUK1r8frpqFTINb3hQ1H26oENVsI2xmKRLz
         yyNJzvGAawoPfZHtbDjKPoCAV3Chxkr087uzmAPxO3EoyYV2qcfDTJy3Zisy9oed0lBR
         7Rvg==
X-Gm-Message-State: APuU4Z+XOOlLsiaCwlh6QzdHFHvreXKVPwnN3yf3qs3W7L0ziDu1yn4A
	J5Vibecmo2K8SxLq5XWgEDqhUHYlT9L4Z2lGW+hsBV42usqTJd+QgP2zlWIaniRncHIKJnxT3iS
	JmXyrnXI=
X-Gm-Gg: AZFdTZf3Ll3fdlpBn5HhtJm8o64SltqYof4tHUIEvQ1gRGyV//0XX+S5LcYi3H1/tWB
	TasgTtJa5rJJ41E2iBU2YHRjZeNB4RSGhW03nar3DgxvXKaHDDK/uYA2y1wikkPSJbkgEjJ2UqH
	nKpSk97JJkGFZm83Ad/TGE95uWE5lY8QQSbO4HNkemZuT/7xi/LfYp0QB0pAjI9J+a/KiFDSSSI
	UFtzMp/a1tx3nOK4mlEfbJbxLRLYgmTR16BkqctxPqmxOgQw+oI0ohj1DcxaGH5MOt57VLSQ9rk
	AiApKaIq+PxoeYfsr7+jo8+CcfNjraYFQJZoSGhBN6Y3+62UstuIz9I70ikcQDe3IQvgm9My7q9
	8z+fk7tRiA/ceWo3b+yyGqDgsCC47/9uemobDEoQCom2Ba3Gb5W4Coa6696EYg+q965edj+8sfH
	lb9QOMIWjoYqKceqabp6+Kso3Ctbw6fxnlIfloo4Z4h/uqZBaLr2Rg7I7P+lIBrjZ6My11z57ep
	xWGXM5CzrFLnBlqqBCrFjU5182evLDbMisnAOFwphlULfsJ6NxGBCBDrlotrjtZmAPJHlx6RBfq
	nChfp0pYXfXp3BbJx6d3EGZzntUie6xLlJgf6CES7Eg5Z5hnf8Boalm5FHtR5bYyB40H
X-Received: by 2002:a05:6a21:a0c9:b0:3fa:3e8f:4b47 with SMTP id adf61e73a8af0-4014df578e9mr26577001637.74.1796064162909;
        Mon, 30 Nov 2026 10:42:42 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c873f11da2sm17729925b3a.55.2026.11.30.10.42.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:42:40 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2] xfrm: report unknown object instead of usage
Date: Mon, 30 Nov 2026 10:42:37 -0800
Message-ID: <20261130184237.537191-1-stephen@networkplumber.org>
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

"ip xfrm <unknown>" printed the usage text and exited without saying
which object was unrecognized.

Fall through to the message for an unrecognized object and keep
usage() for the explicit help request, matching every other do_*
dispatcher in the tree.

Update the help command to match.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 ip/ipxfrm.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/ip/ipxfrm.c b/ip/ipxfrm.c
index 78d9e192..20d23ed6 100644
--- a/ip/ipxfrm.c
+++ b/ip/ipxfrm.c
@@ -1566,10 +1566,9 @@ int do_xfrm(int argc, char **argv)
 		return do_xfrm_policy(argc-1, argv+1);
 	else if (matches(*argv, "monitor") == 0)
 		return do_xfrm_monitor(argc-1, argv+1);
-	else if (matches(*argv, "help") == 0) {
+	else if (matches(*argv, "help") == 0)
 		usage();
-		fprintf(stderr, "xfrm Object \"%s\" is unknown.\n", *argv);
-		exit(-1);
-	}
-	usage();
+
+	fprintf(stderr, "Object \"%s\" is unknown, try \"ip xfrm help\".\n", *argv);
+	exit(-1);
 }
-- 
2.53.0

