Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797037065;
	b=yVDoFYvu4uoEEy/9RpZYXGJjop+o8Ev86jRknzuQTwjRIVFWMHfP2DdMoGn5Hm+bvxml
	 rAJtcU8W8Bz7x9F0BFKp7H+5A5ZTwzcC+eAJKPBHDgUtny4gsL+SmUuUKqe51BOQkvf2Q
	 eNciv0AtXBQMRY5PYltwDJa+o4067PmiwdeZv8Ob3GXNlkdiZ9ko9W3KU4Ga81VjRD/kc
	 xllBjwtdjIPh5kHXrbmaYz5XIym41AlpPNztj0QJ/ME6WSfnOTp/W40oe3wI1WX/5835w
	 MwMkH53XVeG1i3lJk4di6EwiY9eOmCdeSYin3YNUgeTqFSHClBXnKETF0qFFHsB4kmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797037065;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=T6MiWVacIr2poJ1gI7H4qWnS4NVLXUb0Sqq0J6owuHg=;
	b=lCQRuhQGqWMMl8Uw3Pf6CwBtcxjHRe1/1HpNdn713Jp8733R8NA87dfLJp9ndU7M/tT5
	 yBWj2GX30LWJc4Rw2AxDy34Dol7LalUadkLgFdIczgU4oxRvpt6JB97elxkaNwLRyZ6VQ
	 Dclg1q0lim6+mHSSLgJW4U1moby2rk8XhwY9hFWyQLIAJlqCValkw2gHjfsM+GwCm1Z7h
	 zDiL7aoGq3i4qEUKn+FlzpN5p1jT5GXFIvMFPVgPfzUXg3uN/YxtBRdCYT/q7F3nm/Xve
	 O6IvI+mepUk8ZkET9i+K/cQBzlWsLXl16cMDd8r30DLuFOjXk6fazX+l4viMvw0HT2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=gttlk7lD;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3B8F606A31A
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 00:57:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3B8F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=gttlk7lD
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f01f296937so12971855ad.3
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 16:57:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797037064; x=1797641864; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=T6MiWVacIr2poJ1gI7H4qWnS4NVLXUb0Sqq0J6owuHg=;
        b=gttlk7lD9G4/u2sy6ahBbn++PNx9SBmLCa3n9kmjRLnJDVfqn2B39S03s/LFd75lYh
         W9fuSn14vfBnVeNhbhwGET6B3JijNqnnkLxcRipRp0Y2Shh+leTsERH5319Swzc5uA+t
         MbHvMsA9tvpfiOTfUcef1WG3IOjNhkc+rEWLZ0kk+77QkuEXmFDsTwIC1KnJvvxlCGbx
         YvmgTQenomP0IxW+XBBDJifVqTgadYXS1jQKrDb2DllkhZl6nErbH3Zq+PsuMvsdSEB1
         gYCIMTlecjEpqL3sv6Hmg+xm6hl05c0dHq6z3b9HEbkKkbbEsale0qekh3A7d+VcduW9
         FJLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797037064; x=1797641864;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T6MiWVacIr2poJ1gI7H4qWnS4NVLXUb0Sqq0J6owuHg=;
        b=0kgD493FtHV9EfzklAU/YNv0KzOiX9ifFAvpCJ6fvHLPuEUl7vEUiXx1W71YLVgRfW
         9B1jAYR4sxx/JSfs73XIx9b7YIsUZ1TzM+srGpFtuNDQbBguJfi/1rb5KX0XsDbrus/1
         KYw8gmouJyQR4QsVrLruRczPOBON+JZyY6L5s2tvWROMRa96dVlLrIkqgLsHTDNj+pRu
         U9tb+7dy29E4iHe6aVFQCIbOYEct0Smt7mvQYkAt+DkFIkTdYGlaF7HmhjAe5dKzZPut
         CdZO9yRN6Xx3QlkLMr4s5RwJIsrpkwvwn2kr9jfiXF8s+cRBH6a8WLP8QeLTbX8hNH2P
         1GKQ==
X-Gm-Message-State: AB4q+uH3GtI0E441ABk/L4jlJORPE17lA37KyrQIcDmug1eEpGPLUYdI
	hq9RW57zxnQDpJodyxXVcPgm0anvg1ZoK9J10Uzlw2Hdg69Wbj+SKHCh+YXNdr3UTc8FMY2yTBM
	7XjbPuB8=
X-Gm-Gg: AZFdTZfGyCh/JOzzeh7oehzLW1Tfr2hA66U23g7sYmsxpv9RQ/kXmysmTmyPK+8RKC+
	hX8/oFR5yMY0+Qenqmz2/JLQJZI84aJKKl15RVdVHGS4JvqmOaZoSd8Bm43hWaqWlMGiORf2xs4
	MzdpAmdhzAr5q3tuiFfKmDqhGpdpn3QLF3ow9rGKFCmy0dn7OFMvqnn0WK8Vldn7iFT23MmvIhr
	GqonJBmVdC7T6q0DvAD7U4w9cY64iTC3bP0X7YfUrBKheCjXsNwbYaP1PGWKyPTXRIio6nCaaBD
	MXZQk112oOQoZLg01BA6KYy7cDOtv82OeZGkx/tNqE1LZOys29CzEjAo9KgmXDWvQ9hosCkNpxE
	d7UnknfU/WINBuIm4e5tuiRLfePwIFzThBR4Dpn2L7WEWRUCisOuDeK6OscWBmny0FU/4m8ccth
	F9adRcOE9BD61Q0iyRRqgP4fighgkSHP1MgBRvV1SB0Raqjel2FSlkjur0SEsFibe/DiU+OOyij
	xa8bbxWG165qmnlMUldTSl7AFNFj4l/y430KbT1a5JnNKXOKWdSijzPtIRYTKc3zwhDRGU2E+fp
	KW9Jl+D2e7nJUoaFXS/MWw/UMlkFlnFKCOBOCDOJT+IXKbsQZl7zVR18lxfG0XS/BD6G
X-Received: by 2002:a17:902:e5cb:b0:2f0:8799:415f with SMTP id d9443c01a7336-2f49f559bedmr2564165ad.44.1797037064162;
        Fri, 11 Dec 2026 16:57:44 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d990e57sm27536245ad.33.2026.12.11.16.57.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 16:57:43 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	Dave Seddon <dave.seddon.ca@gmail.com>
Subject: [PATCH iproute2 1/2] tc: fix double free in class show -g in batch mode
Date: Fri, 11 Dec 2026 16:57:39 -0800
Message-ID: <20261212005740.3486712-1-stephen@networkplumber.org>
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

From: Dave Seddon <dave.seddon.ca@gmail.com>

graph_cls_show() frees each node but leaves it on its list, so the next
class show in the batch frees it again. Unlink the node first.

  ip link add d1 type dummy
  tc qdisc add dev d1 root handle 1: htb
  tc class add dev d1 parent 1: classid 1:1 htb rate 1mbit
  printf 'class show dev d1\nclass show dev d1\n' > b.txt
  tc -g -batch b.txt
  free(): double free detected in tcache 2

Fixes: d954b34a1f8d ("tc class: Show classes as ASCII graph")
Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
---
 tc/tc_class.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/tc/tc_class.c b/tc/tc_class.c
index ff0eda9d..6f032147 100644
--- a/tc/tc_class.c
+++ b/tc/tc_class.c
@@ -290,6 +290,7 @@ static void graph_cls_show(FILE *fp, char *buf, struct hlist_head *root_list,
 
 		fprintf(fp, "%s", buf);
 		buf[0] = '\0';
+		hlist_del(n);
 		free(cls);
 	}
 }
-- 
2.53.0

