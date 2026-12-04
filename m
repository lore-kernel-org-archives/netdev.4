Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796409781;
	b=Lx8MLh6Lg76gH1116+Ehpa3C7AUFs8JtWQBXk16e3ggW1AmwfwPPyMMgZTaD2OfNnHHO
	 M2Nk7qJ01nrg9t6vD4zRlss1lAAIFISCEMZjC2GOZGsHkAkisAN4sC70lfDO5huIfr1dq
	 zs1+O1s8u2B4FSaLu8900un5lyurd2EmTb3addFlrRJVKa8TkdxXKQGxbJj/3mrKGtwcc
	 YZIs3CaKngAUbfOm1NgI0NlZ8hCH9u9ltuhaXGQgHEhtfVFSwCSjSmmaQ5G2rpMoTpqyk
	 TznMZ2oTjvNdTeOEMNyZqUZvD7uJnn+wbY5lTqnBfYN09zTZMgzYtCMIJz1nIe8hlUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409781;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9rTrK2R29nXTkYAywHO4Hu2HivBZJa7HUCzyXiEPNGo=;
	b=oyLkn+JKJB3hkrbaNsxzbOeuAk9sBZ2/A0M2PnMmCE1+54jcZynwrk/yk8mu7l/TsiHY
	 lWsoRrZkSv339wsD3BFZku5tQ0PkI/NlrnrUdhizA237886uBQJ2EhFpGJuDpI85OC8WE
	 Xi+aSixBTJZqTxvJB8XFl19s0y+8n4cUL8ihR1qGN+0fUTJ/NKZNe+KU87HrzmTORV4xb
	 qw6iJApC3kqB9PIZE1QZdLN2BKLZbd/Ich1iyjRrhnjpXnOanlDLwf4/YPpSU3lZxzbgp
	 0bbMMRNremwgGrFp50L+m82OtXl7ZtEInNqpfuuqgx4g+tDHQo4sgJ7nYBFnEtaW3Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=LnTQxtzy;
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80037606A330
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 18:43:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80037606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=LnTQxtzy
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-949b0d32315so91051685a.1
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 10:43:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796409779; x=1797014579; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9rTrK2R29nXTkYAywHO4Hu2HivBZJa7HUCzyXiEPNGo=;
        b=LnTQxtzytW4HuusCDv27ExV3Q+wxSMW2xOIPVJ6vCMmW7o1yTSa/VN7VOzjHhPKRKy
         FocXVA91IMuZtt5yMOTLW6/rg6GByXFgOrggvnhWxKUiWaLudBeWtCkRw9ujyeeLRD+W
         sU+GVLv3S+RSorE4VeCEAgiIJH3mk6ub4Vl3hBtqixpS4QWQBQ83qyQ3v2b33YBQNu3B
         /y4J/mYIf46vs21AU/OFaTJliDP+Lins0JLcDSpZyLVZ9Hl20qwXuvizvN7bVcrTSP3d
         BKydfSmg7SO2jloZp990QYnDVYTSCQ1hr49m0kC+j3PzfUBM7GF4CloI1ybQgAjlQVJl
         Lwdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409779; x=1797014579;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9rTrK2R29nXTkYAywHO4Hu2HivBZJa7HUCzyXiEPNGo=;
        b=rw1TJ+nCL1IJFObaZyx+QDyqc7v/dFj2tHvAcPMASthTGMZJtJZOH3TopQ1kDf1GWm
         EOog5CF8tHDPSNLLqUc1PMwA2Uvh7PYPReXc0j5dfuHiRZRHz/n+Af2VKjKJba4Q4sXw
         E+SSPAwYPVjKtHMqdIotm9exOA01BUT+qHRU6sAAAAsCzbz0zVzgx8jm46Ior/ICBpAN
         6yBfSLIUFJIlSsMhNASLRkRrmJpOmkM0mcbAbWupTPOBJYTmyx70BJkeNi1jLJOMo3iZ
         5D+h20vXP+OF9WRz2j1pf0Fr42xX+vobRI91EfHHlAm+DNRdB1GIm5SUG0NRRU8SDiKi
         ym8w==
X-Forwarded-Encrypted: i=1; AL+hErGmRqu3I7UJgoPpEv2jz5lCOUsJV+DgVzFUgOm6dBks5GAtNyOTef0woS27OTRXYV5hM0bLBn4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8xiQlItuGDTJ9jQlJewuv0lxzEHP6FrRTFTN+6AdN/Iel87DJx
	mthWEwCKPT/oBqN0Cn4Sbb9G5fjuGs3QU2qOtugZ0jNjpaQiu0l8v3I/xHXdFmCIFWc=
X-Gm-Gg: AZFdTZdez7axA+48zS/ycU69bB/yGyI8gvgxUSWPtKdUy1u/clqlSNOjR9ieXEAGv4g
	A25p5UWtA4LkRkMkS4ztPUPeu2otErfCaYjB3E/D8+6LwdTsEn1PItHVUad8NWI2ZU1ELe01prR
	agi4e4LpmZjaEbhhKHFyNZrMFprk1Hkh54kSYb431IErBc2t+Nf8XXdvHnonXejlihjSYXrClSO
	WixbF1E/+2R99+lxAJJpNESjuLgtIs7JXszzqng3pNPmIiQ9KFRiPtddKQOrrNkD3wk6KEdTtoS
	ExOZPODvUJx936sRQzcsNT9tnAVXNSXXyK8/1CaCuQAUYSUUDlyKSv5u3cLEYqChokN32Ua3v7a
	pQILB8WvA2KhbFlWe6rfbe9EfR+qZNBZDZmZ9YHSW5F8O1dorRxLhqRA0C3PXcaVb8F4R95utRc
	lrDeU3JRs8JFomxsr4ouL67TLzMW6EgwXfXN8zQ/5p+Rl/tcFr37dp8FERtKntMPAUZYYPK7SVY
	IgxHQWJXmcbu8DGI4bWAzcBhUNeGjaG93nRmU7DhTR+a/G+3yvFszKbu/P2gG7t6e4EXAFvQI2y
	6A0ECR7dJXe0m/jXP8N6PsF4xKZrRbmlfoEenM0xN4SqXGPl5l97dt+skozjVTqOmaPRupHItJs
	=
X-Received: by 2002:a05:620a:6f06:b0:949:8bd3:544d with SMTP id af79cd13be357-94a82ddac9cmr408515185a.58.1796409779488;
        Fri, 04 Dec 2026 10:42:59 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:62:766c:1c4a:276e])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05801f1sm28228006d6.23.2026.12.04.10.42.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 10:42:59 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Jeremy Kerr <jk@codeconstruct.com.au>,
	Matt Johnston <matt@codeconstruct.com.au>
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 0/2] net: mctp: avoid a zero-refcount socket hold
Date: Fri,  4 Dec 2026 13:42:56 -0500
Message-ID: <20261204184258.70828-1-bugs@stellman-greene.com>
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

From: Andrew Stellman <astellman@stellman-greene.com>

This v2 adds the KUnit case Jeremy Kerr requested. The code in 1/2 is
unchanged from v1 and has his Reviewed-by.

---
v1: https://lore.kernel.org/netdev/20261202164958.49945-1-bugs@stellman-greene.com/

Andrew Stellman (2):
  net: mctp: don't hold a zero-refcount socket in mctp_key_alloc()
  net: mctp: test route input with a zero-refcount socket

 net/mctp/route.c           |  5 ++++-
 net/mctp/test/route-test.c | 30 ++++++++++++++++++++++++++++++
 2 files changed, 34 insertions(+), 1 deletion(-)

-- 
2.53.0

