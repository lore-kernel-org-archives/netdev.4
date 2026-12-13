Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797203139;
	b=rS81szVQ4CKQ6SFYmtbAIIPmPev5u00n+74U2WHmmkZmdtdQOh2VGLZhrhkaQQmAGlY6
	 ZMqx8cLsvM4RthmDbI0J5SlSA1QdN4Mlg4ker1WLCJVwp1GmXPI51nV/SEWDedNGs9y6r
	 Nc48v9KxkDaq4igYuiCw32O1xEMAtrnn99UMQ5C/yQUxE0HpZZC8X2iZTjQbk86pT27W6
	 sz8Tsu5TEcXrOiH3XOyuxzkKRe/sssiugK2Flxyals10Ssvedgs3R3NE1TgfHrmItD2SQ
	 KssgYIx+IqOMeh0gQKGS3cNnC1lUdS54tKJw16xB+IHpmQHQpv9P3do1BAJGxaydfbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797203139;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lEEsnNhM7K2mAD+tGi2CVfWwOJh6+n/jymD9nLCwL2Y=;
	b=2pXimfsrIXseknzRELTzmzwdmqUy+DFIVaUFF+99wWUkCdbMgWAWYdLBIVVnT1YFtBQZ
	 dIKa/lWvhJKEwhcUz9jXGRbMnguMdooyuugpXgsR9kAEpMyjLJWQSbi3bRP/8kpdoHtp3
	 o40ENhSM0Zay0PGMSLaiZioU+6t6i/pjWmYE96hv8x/VrBSa542m5C3KGFi3unmYB3TQV
	 SXvIlNShcA1UGgbROIafS7b27qgVvtPdo3YsrQB+3GIY8hfeQvpfGe/PQ/wh6V8dB9VrQ
	 9Lh2I+EW1J483MUOQ5V3aPWuKIcSvtypUNrUbou8XhjZODA2XyIrrLctFI/Fqv1Gfeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="S2ixsI/O";
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96E9A606A68F
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 23:05:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96E9A606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S2ixsI/O
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5d60183f9so4112457c88.1
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 15:05:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797203139; x=1797807939; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lEEsnNhM7K2mAD+tGi2CVfWwOJh6+n/jymD9nLCwL2Y=;
        b=S2ixsI/OU9k0UKLnexxkRMySU+uQWchgxeMFZ5/ItNycTSt2Vv809ybjAAiiWtR8cy
         KIY6/90kuv94OHPfRFkFyWuuEY0Z+SpbMvdO5z69I7aF97xlG6Aqs5ORP5GeInK06cLi
         Q5vAfyqQKOZA2SBzToI1y1M9pPjZg/VDGzyF3PbVhOyEI++AH7x37SyRDg0nGWZZYkC6
         ZozdfixhPNuLZwt+GVuUHN4AAgAYBUIhF/6FoAE8VLBnwPNQAgFGkuevU+A8b0d9Nsic
         LdSCZlwYhyHmpSUO/iwRPBwayFPJw578sHPa363TcfFvZtqi/PAYtCe5sj2OouhubOrN
         P3tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797203139; x=1797807939;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lEEsnNhM7K2mAD+tGi2CVfWwOJh6+n/jymD9nLCwL2Y=;
        b=faFnpetXT+phCwWVljTzh+rWDibxtNGaET80cPNQBcD/+/K4MnP7hGP/vDmi4zY/vb
         JVtXjFHIoTm0RiVasnrZAFX7k7Y+5Wd54RcFIMaVg8gAuyXULVe9/LmkXkh5hx1NUCnw
         N1pxxuKk+jbqRdNz4CHgIj1A7Rhg5XSVnjxqTb7zC9RAD1MIkvOdrHZTK380BUnDHHeZ
         qTFJDPa73k9UAgvz9T5+xY4I2jA18LUQr35B+f20217ZXIZ1xfDw/H/LCkyE1LCz0LYI
         40PKIhgTlG0irD/nVLV9HJcTMseXI4hH1fNRR0uBO1jeIIg6kKLv0x4pJYdgOzObNY4C
         rqdA==
X-Gm-Message-State: APuU4Z/nowuUcpf6CQipg393zShAUCz1jRky29PgELL7pLvsXeozAtwl
	v867RBQxNYwG3CkDKePAEM3pTBkem/vzWh+kAuRvN8WHut4yNh3mmTzJ2ZBbIA==
X-Gm-Gg: AZFdTZf0XdX9wOS7KE0zoKPwnimKESyKvTGaC+HXn5HwmAj+bes0GhWb2oso7f8gt+2
	sEi9nXcJyAiCYoAv2D0DXFak8lcwG1L3PddUMC4n8SLEOal2cExu0eXBrYhuCeXy+kmOAI6Snic
	XLdi0Fr95CCOqaYAGpKmenJkQr4HXaUvn1aGTA8qEiBtfqXlSuNGaZwt5D12etucWhNBVjGgDj3
	ve1Auef5GEYRU28GiAnTCLjsghrZ8LB5oYs+5BYzO6CzhvqVTU0P8CAUFtF8V+H7+bk7FrLgowM
	KPBdrxxfUemTzcnBz4hgiPsk2hddbBhX/mQRp3/cgo5CkP3RNqJGtd68jD3RgIG820OuUv7YB0i
	ijZvHn0IBGm7vFTuANIMuiD8wzcAqFJemLQU02QfoAv+MHtdIJM3vDhVp/Y6hDEFMyxIAv8Bseg
	Oy2zIksY+fsKybQYK75UMcFxVhs0q9yrj7mOp2RUunkGeZ3gfyJSP/vvL7F/njkf89T1aqgqZeJ
	karJ02LS6tiTFqbnBieSeHcqq2IXPJH36rth3RVL7Nnq2JHhUsC7UK1eZI/DzMtBmhp30VVPP+w
	JpJeLYq2XpoMrrEoBTLYEP9q89zizDZMDfhMfuVgOkeHLgLIW5+sXL3ItNq4jI7HAQZ4oA+FDbI
	moVUyYzTqDYh8OnTGjEv7YIyhb0Um+Xa3GpmCWFdboBliUg==
X-Received: by 2002:a05:701a:cc1e:20b0:1b5:3819:f8a with SMTP id a92af1059eb24-1b621b8f8d1mr4008321c88.38.1797203138618;
        Sun, 13 Dec 2026 15:05:38 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:f1fd:eb00:2fcf:8370])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622149410sm17902188c88.10.2026.12.13.15.05.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 15:05:38 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: netdev@vger.kernel.org
Cc: David Ahern <dsahern@kernel.org>,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2-next 12/15] ip: macsec: show the replay window as unsigned
Date: Sun, 13 Dec 2026 15:05:26 -0800
Message-ID: <20261213230529.2107201-13-dave.seddon.ca@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261213230529.2107201-1-dave.seddon.ca@gmail.com>
References: <20261213230529.2107201-1-dave.seddon.ca@gmail.com>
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

"ip -d link show" prints the replay window of a macsec device with %d,
so a window of 2^31 or more is shown as a negative number, also in
JSON:

  # ip link add d0 type dummy
  # ip link add link d0 ms0 type macsec port 1 replay on window 2147483648
  # ip -d link show ms0
  # ip -j -d link show ms0

Both show -2147483648. "ip macsec show" prints the same window
correctly. The attribute is a u32: print it as one.

Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
---
Before, a window of 2147483648 is shown as -2147483648 and 4294967294
as -2. Windows up to 2147483647 are shown as before.

 ip/ipmacsec.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/ip/ipmacsec.c b/ip/ipmacsec.c
index 1864ffd3..95d16e13 100644
--- a/ip/ipmacsec.c
+++ b/ip/ipmacsec.c
@@ -1307,10 +1307,10 @@ static void macsec_print_opt(struct link_util *lu, FILE *f, struct rtattr *tb[])
 	print_flag(tb, replay, IFLA_MACSEC_REPLAY_PROTECT);
 
 	if (tb[IFLA_MACSEC_WINDOW])
-		print_int(PRINT_ANY,
-			  "window",
-			  "window %d ",
-			  rta_getattr_u32(tb[IFLA_MACSEC_WINDOW]));
+		print_uint(PRINT_ANY,
+			   "window",
+			   "window %u ",
+			   rta_getattr_u32(tb[IFLA_MACSEC_WINDOW]));
 }
 
 static bool check_txsc_flags(bool es, bool scb, bool sci)
-- 
2.56.0

