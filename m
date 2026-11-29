Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795917652;
	b=Oy4fMAhbQLrU5npu3W+VCch8obeGtE/UIh1krarsJn8ZPiPIADRh+/8/KMwnwO6/GC2t
	 iDMfa2fGrv3qb+7sa1Rz5KKIZVrc+7W/l2ocKQMY6gJlS+5evupRYCAsC+ppLtSPvUgFn
	 86hx/QJVlCETWszfugsKV3E4A3yKTRcuEDwINkmD1VZqgD7+zpaCgSt7QgtdYmKtHvCv9
	 wCBZGn8O16y8Cm1xOUzgCGkixNfRJUpeNnk60dmPQAj+4lhINpEJt7+xQydNGseQ0ZrKu
	 StBvwLFY0EmRihQQ3MlAxPhPbphkzb5iDKtpgkerDobKUWEOvsal9y5EomZr9tnnFrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795917652;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mC4miDRqORXgPltcL2Pm1GxX5KE0Ol1zj7I0GbueoZc=;
	b=cFqe2Po0hAz+v8zAGmQrDe2+ePt1d1r2DvHjVrz009csJo2vuboWIKWUeCpPuF1KWPe5
	 eCoERnTR7NZi9unEJJBEmyQZWVzY5jDDfFPruailT7aogoHM3f/xe+I5+nK1nh6DcEx/N
	 D81fKbN+LAjBAwk/QelLHIbQ+Uhus/UFpcY5qVvv2+kVhX5lSUsVBL1f4OQpnV038V82r
	 6b4PQHbgpfcpteOSlEKT21rLNoUCTGgOYtHPlhYN5exRmqab6z7N9qE2jdLKp04ZLpHj2
	 Ol9Bz35XDN54qpbDsIOP4OPgN+ztE1XZUAw8jvzjffW86k+PxJa3Z05crXcZWgm7DCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrii.net;
	spf=pass smtp.mailfrom=andrii.net;
	dkim=pass header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=fk+7V8kY;
	arc=none smtp.remote-ip=209.85.222.227
Received: from mail-qk1-f227.google.com (mail-qk1-f227.google.com [209.85.222.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 734D7606A323
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 02:00:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 734D7606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andrii.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrii.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=fk+7V8kY
Received: by mail-qk1-f227.google.com with SMTP id af79cd13be357-9495e8ae239so1029626985a.2
        for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 18:00:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrii.net; s=gmail-2025; t=1795917650; x=1796522450; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mC4miDRqORXgPltcL2Pm1GxX5KE0Ol1zj7I0GbueoZc=;
        b=fk+7V8kYig8RnRc2W1oTnEAXMsbZHNz6YSuf5dlho4ie4r/lv980q9VeAABMXwvdnX
         gQFegpE64M1d53IXpQPY+WYT7gi57yquEk1U+lwVQ25Yau10k0MJ98Bzcz8UXydVqGka
         CVEd/q53wPBpsakSIUasHihz5EzND2CXDC22ZPH2xgekko3LnNYowZfffgzV693c/CZu
         3+i+jYxGf/UJYczmxcVnqVEoEWq2q71xjE2LgG5JmBi436ZABhQpiwY7gQctCZ+8+qdj
         BeZn5WO2cTaSV09SVwXkgCRKg0eE7AKAofchSbtySM9/ygObiREHbfC/9TIfPmRO15Sc
         JoDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795917650; x=1796522450;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mC4miDRqORXgPltcL2Pm1GxX5KE0Ol1zj7I0GbueoZc=;
        b=ijoYCTwtExmqxS4kJPKsDuUQZWatB1ZPgf47bGVgz3tifmGDZnqKNiwz76zGqRFsVT
         Yba+kD+zxYlaSclWEcNhknWN7FvA43il1yDGOPTggMO+TVvlRRxX+hv7KhPMHreVtKd0
         1lP7ily1N/CHRUQ8O2BUTObbIUD9oNJjNkDRFZaXucHKPCJG81uXSiPHydAGtY7ON5z2
         cFKluDY244C4PJg9PIs144MHcS+EYQU9S2reYf5olU32ZfCAZawG6nnewGNgVAJLPdli
         aSwHHnoh1+xMS/6Q0cHiuNYwtIbDXPAOLfemGsj2OWIPCSjMc8ZW0l/gjiRIsiHBFHrG
         4cgg==
X-Forwarded-Encrypted: i=1; AL+hErGjCNOASEbazj+ln+rAVYTVcMnPJcAi5PFWs42nmQPD1/yx0mWY6tC+umSstYdY0c7o2VTQIsc=@vger.kernel.org
X-Gm-Message-State: APuU4Z91EOww6TCcn9620Q81z9xzOIcBgYlL2YC0+V1PmmPXgUZdxPrT
	N/QgP3h95L7DB3mmHXZ0KvYCnUK5cBRgNCcwaIzuQ2CIRFNhxb7ALAE7FA5z6l4Nn+jH/EeSIFR
	pKRKzTdZe6yzC/FhzQTVxF3J9B/OfLw8nCsbmUkuu0R+9qfV7Co/y
X-Gm-Gg: AZFdTZfBg6WeRhnS+PmHgun7nfFyWlnZmZxBbIunIwTQq5d6vy9OkEgpyPaijBL+75a
	o4KHRq4RcYYmC+RlUmHHMTJy23p6uhnuCV6EKXSwRDyJWUyF4buzX/6HSek4z0yuEWopoRSXgo6
	ZFeLadlTNSZxbqGeyLaa+fTzP8GW6qgVRdUH/plqCSHS43t4pi1XPN6XbDqYUNvgHpTG6Ca7BIC
	Z7jpHAL+M4nh+6owXYe1dxm9OkyWvCjDWe0LLAhgKp5QsVVd6wHf/yWpVaiiINy3JbokijHlypS
	+zZqJxSqRXNKqSovJgKrsfOA1TRaObEuJhOD4bxN3KnOdtYf5PmenmE0Q7AvcWtWR3YzpFoTU5b
	efHqj8htNBQ+MCdE7cK9qAsmGYcA=
X-Received: by 2002:a05:620a:3185:b0:93e:94a4:a97d with SMTP id af79cd13be357-949ba683204mr5328846785a.0.1795917650121;
        Sat, 28 Nov 2026 18:00:50 -0800 (PST)
Received: from andrii.ai (mac.hestia.andrii.net. [2602:f337:ed:4865:7374:6961:204d:6163])
        by smtp-relay.gmail.com with ESMTPS id af79cd13be357-949bb3de1c9sm246959985a.17.2026.11.28.18.00.48
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 28 Nov 2026 18:00:50 -0800 (PST)
X-Relaying-Domain: andrii.net
From: Andrii Tereshchenko <opensource@andrii.net>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	Simon Horman <horms@kernel.org>,
	Christian Hopps <chopps@labn.net>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Andrii Tereshchenko <opensource@andrii.net>
Subject: [PATCH ipsec 0/2] xfrm: iptfs: charge shared fragments to the inner packet's truesize
Date: Sat, 28 Nov 2026 19:00:42 -0700
Message-ID: <11df3eb5-b410-41bb-9198-b6c64654d029@mid.andrii.net>
X-Mailer: git-send-email 2.56.0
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

1/2 makes the inner packets that share the outer packet's page fragments
pay for them in truesize. Without it, any sender whose large packets
cross the tunnel can trip a WARN in skb_try_coalesce() on the receiver,
and receive queues hold more than they are charged for. 2/2 adds a
selftest.

Andrii Tereshchenko (2):
  xfrm: iptfs: charge shared fragments to the inner packet's truesize
  selftests: net: test the truesize of IP-TFS inner packets

 MAINTAINERS                                   |   1 +
 net/xfrm/xfrm_iptfs.c                         |   8 +
 tools/testing/selftests/net/.gitignore        |   1 +
 tools/testing/selftests/net/Makefile          |   2 +
 tools/testing/selftests/net/config            |   2 +
 .../selftests/net/xfrm_iptfs_truesize.c       | 297 ++++++++++++++++++
 .../selftests/net/xfrm_iptfs_truesize.sh      | 135 ++++++++
 7 files changed, 446 insertions(+)
 create mode 100644 tools/testing/selftests/net/xfrm_iptfs_truesize.c
 create mode 100755 tools/testing/selftests/net/xfrm_iptfs_truesize.sh


base-commit: 1213df0bc5993e479706c5eba5830243d778f164
-- 
2.53.0

