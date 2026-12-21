Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797883831;
	b=ApSF//ErKOdqA/ESiAVovOhJu8anYK7WFX8xO9bTAzTnfrQequwdVbJ4F0og7JElnSVt
	 ttx51TtTINo+rV658YeKh9HzZISbDAl3Hh4FH/Rn3lgnl05Zx4hGWQoS8U0r01acnDGbA
	 TDsgGdwF89yTUc2UuYhXNz8YNbf7AwDGTXSq4Gw8ZTGFj9nnJ+TSkWOTflkKtOLUcSw77
	 UOo7RPGN/M7DNmxqzlFimE4/WxAxdGdeX5JeQppc/EmoGzB9B0k6BvKeIxAdwl0vuRP/l
	 Ublxspg0UIFBBFIAoOIZDCgpE7mXgMZ8pdJgmIUr6uqh79NXAKNqVloo3ZS16FaYTfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797883831;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KUB1Mwrl9uCT53ZEqMwCBvuVQE4nv7oWK4tYgWA6Kko=;
	b=EUBleJNmHw4HFIbPVfpkeywR85qjjIx3uymHxPVKQoR+LGmr9IuaZQgffZ8DjGOrwgUm
	 YKGU3SNlktfLzC+IeR/KFN6PcRh4YSHGWxuwjCe1unpsfnMS7yoI/yrdISEzmjNZlRaSd
	 ftuMaq92u+FS/2NKk/GDDnBUZUUldZ67YvuuK3OzlPG3pqdwgXvMmV9d5Q2F85aEFB29u
	 Feu//iQaur4/nVLS/5OlNGh6wtsgdQILag9je/8MZBBK5Na+etashkanJpzQG/3CglWvC
	 5vQxudAVsuUwXq4zvpYhoGXweY4l+wVGdludPWYX3TkC94jxV2MNoB5lbcmvZVgQ7iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=EqVg6nVi;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B080606A338
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 20:10:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B080606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=EqVg6nVi
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f72cbf9d45so1126305ad.0
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 12:10:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797883830; x=1798488630; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KUB1Mwrl9uCT53ZEqMwCBvuVQE4nv7oWK4tYgWA6Kko=;
        b=EqVg6nVihdMZFczktD9RGmkQeOTUep8AadUQuhR0H8AP8Tl1KaHlRmFIKYgesKdb8a
         bnkF0C+Rp+xpWmxyfdJC4v6+NdL7mBpQtQ4PESJKt6yp9FM+lxvjhGFq7PYqTrOcYpG8
         mBdBWWS3iOOxzkGiR+gAq6BNFL2sDK1FluhfcWDCyUjX5KTsyT7HxPUSRK/hOdwsu29A
         UPjbqDg8q8sbGf2ZLOltiCE/vEjiiJa+tJgqZQt8pYFgdlMlOj60yW+r5cMjTBPIuAZM
         DDCEZOl6RWby05qzE8E8P5NC0lSQmREzKjgV4RmzFNineWp6AOfdZTb2mFqE714bSLqp
         qD/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797883830; x=1798488630;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KUB1Mwrl9uCT53ZEqMwCBvuVQE4nv7oWK4tYgWA6Kko=;
        b=D0I4+6l1NXJzb+oTRw/GTJIe9N+SLkgng8mDsK9ShyAv3TjpYUN2JGFCbqIWbhppAk
         ds83zmaNj0qxb7E9j7zg4VtU8GRT3IKCdE2zcmV0Zq6YjY6YIPJxJi9CWpwq6rZ9u4so
         CVRBDkI0B1+EUkUInpekpRbWnb0WIReM1kYQLtGDXJrHhXuP/nhQA3thNGZlsWYp6S7h
         sbt3FcIH5gDKrisaSAhDXEtpJVVyWxm8oa4swL6SQxmxy0uvP2LbAFT/338iFYnTp66W
         D274O62dTz7ZDcfuhcqnnW7RmTOO2rNRQKYpgw56YdzXtkc/K8G6UW4jBYHHK+I/JZRp
         3pTg==
X-Gm-Message-State: AB4q+uF44lFW3weTtc4+He8OdWiZ20TgGa7O7szXpw6bXALzudXRzHDf
	eI0QpMOrfg8MXbUTitfHK5trx76RUwLbIJiaiMhmeTLEraEjprg+X1MD63NS8QcVvw9lrNG+iOF
	IjHE1Sj4=
X-Gm-Gg: AZFdTZcoiEOhslI3UrJdp9o+YVsYgsdiYLvGkllLLR3U3H+mu/pnNgZuflScNBRDdlV
	3SwwEdm+Mv7kGxuk2yzNmIAP5znJ7XprrRwPQGsjzordpaef0YxnBOX2wE2zUzRWJNjlwkvzhFU
	/wyqa76R5hwQfepG0SK9UnW7u1iQptVPYK/3xxPVHHtH+vubnSl7I3g/KLEaqEl/FXAlE2//QRK
	A+w2OE9boRULWW6r6Eu+NwercCBuGI4D7LM7e6ofXZFdY3Rja1Z0HQHGCGc8C7mTyN6vHIw1bki
	1P45+CcANFS83/splXkUzbXziZJB6kecNK0lEkxmn8FAQjHqDcsSoWRmHaN6hzVGKFpcoSxZlBs
	wQFxCKchrUR20ZW3oXyblB8abhDtq/WsASkTyjfWUjIGuEy4McRC5F7sBqE6yfu96Tpy0SqcL40
	DAH4L+Pe8oZn5ns9zqQ+QhbvSRi0ETn6S2pXLwhQX/Dpr3176+g/fnD9mBgBNHSlukRklMHIP5c
	X6+Fy3yO0Cdl0yyagKddgmdHgw3113f11k7Uo3l/Gfo6bvsi7I6jKpGm62z+ddYmEMMVvSFiTuL
	lluxkw0ayx53cxt+rmDo7wJSuIYXab55DBAnujin7MsbAXcbGkoe9diBw4WqZRktezKQQIUYTmW
	g4JqZdHuOewz1eQ==
X-Received: by 2002:a17:903:3c4e:b0:2f7:672d:bc79 with SMTP id d9443c01a7336-2f7672dbde7mr6382095ad.15.1797883829852;
        Mon, 21 Dec 2026 12:10:29 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f75509fb9bsm18834235ad.34.2026.12.21.12.10.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 12:10:29 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2 6/7] ip: correct the options listed in usage
Date: Mon, 21 Dec 2026 12:09:19 -0800
Message-ID: <20261221201021.409664-7-stephen@networkplumber.org>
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

The usage text showed the arguments of -batch and -rcvbuf as optional
although both call missarg() when they are absent, and omitted -force
and -help from the options list. -force appeared only in the batch
invocation line even though it is parsed as an independent option.

Spell help as -he[lp]: -human-readable is matched first, so -h does
not reach it.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 ip/ip.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/ip/ip.c b/ip/ip.c
index dd84f94b..6329c7f7 100644
--- a/ip/ip.c
+++ b/ip/ip.c
@@ -58,20 +58,20 @@ static void usage(void)
 {
 	fprintf(stderr,
 		"Usage: ip [ OPTIONS ] OBJECT { COMMAND | help }\n"
-		"       ip [ -force ] -batch filename\n"
+		"       ip [ -force ] -b[atch] filename\n"
 		"where  OBJECT := { address | addrlabel | fou | help | ila | ioam | l2tp | link |\n"
 		"                   macsec | maddress | monitor | mptcp | mroute | mrule |\n"
 		"                   neighbor | neighbour | netconf | netns | nexthop | ntable |\n"
 		"                   ntbl | route | rule | sr | stats | tap | tcpmetrics |\n"
 		"                   token | tunnel | tuntap | vrf | xfrm }\n"
-		"       OPTIONS := { -V[ersion] | -s[tatistics] | -d[etails] | -r[esolve] |\n"
-		"                    -h[uman-readable] | -iec | -j[son] | -p[retty] |\n"
+		"       OPTIONS := { -V[ersion] | -he[lp] | -s[tatistics] | -d[etails] |\n"
+		"                    -r[esolve] | -h[uman-readable] | -iec | -j[son] | -p[retty] |\n"
 		"                    -f[amily] { inet | inet6 | mpls | bridge | link } |\n"
 		"                    -4 | -6 | -M | -B | -0 |\n"
 		"                    -l[oops] { maximum-addr-flush-attempts } | -echo | -br[ief] |\n"
-		"                    -o[neline] | -t[imestamp] | -ts[hort] | -b[atch] [filename] |\n"
-		"                    -rc[vbuf] [size] | -n[etns] name | -N[umeric] | -a[ll] |\n"
-		"                    -c[olor]}\n");
+		"                    -o[neline] | -t[imestamp] | -ts[hort] | -force |\n"
+		"                    -b[atch] filename | -rc[vbuf] size | -n[etns] name |\n"
+		"                    -N[umeric] | -a[ll] | -c[olor]}\n");
 	exit(-1);
 }
 
-- 
2.53.0

