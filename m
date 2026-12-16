Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797401530;
	b=VBAEp+/3KzpDKRCb0QUl0nJdzdDRebNhFvlM9Qd+TNLvEQ3h76V4ojoWcKOTlUMjuubN
	 oJ/mMp3/tqpypz8hfnkaGPcg19NG+viXHg6uE3aHUeXePqe9cIFV0+keVD7u4ahtvnPHa
	 aUKBC0mfqpcLXetP/Yj4mebJ827+jHQU8kC3c/VVtYjBeYBr2Cad2rhs5q0suKH44uz3M
	 1EbOUrFJq1zMUeJ9kNvyuasGYNUejwVrXSlhJjR8GB0nLTbqwYlrKyRnjPgc/+4h0B6tw
	 uC+MRsAuvEo2mh8Asv3oDACnuB7Fn+M6ez/SEOzIYmHRqyfSUnRzgK2JZ0x2c4xVtgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797401530;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CtEz4xk9okqv6dhdaO9ClIh8Bnlb4QuSJS8RiHX0Y64=;
	b=JW/v60+OfJ0cDgVzZJreVYBoBIHLpn3+klPpwE7EfzWP1I/Dd6Bv5aqgik9Q0f+pWvE1
	 wdgNZnKkLb0jZMb/+POkZZTic4ZM84Myxygqmg7iFhXxrlem3uHmmQifYRVpiP+D/WqxP
	 PfdPWGc6y9Wlo7QUNqBMobuLyK0sBekiXIius9QkHSFZduD4izE64dB2Og3HE+Yun+cXS
	 d7fRJOPFH/ZSaKybfmK7y/WV1zO5pN3BCqfnBX4hQJO/vvil4RpIv3M8vMJo5QUpdxMOL
	 g3GuIZ1LW36Cjl+IQ5wbDgbZ/C2UnvARwc68tsjGSxX7dSfk3O8VWUsjcg/X57VRsAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=mYwRgCjc;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21102606A68F
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 06:12:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21102606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=mYwRgCjc
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8e0efd1bd5aso740919b3a.3
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 22:12:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797401529; x=1798006329; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CtEz4xk9okqv6dhdaO9ClIh8Bnlb4QuSJS8RiHX0Y64=;
        b=mYwRgCjcg6z0vW38GUsZtkGojW1yxx2bw0tLSeqC3dqtd0PHO2EmC4vdt4R+NJ6EWV
         A6gYTpdlysReIGfXyKIK0YQHhsGamdywEumB9AB8Z1vyAh5AJnS3MnjNbGvr/4Tg+z1t
         DPIgITM+F0V1tjQ//afVq/YF7i4d6fzYf0cb/h69BiPWdoXi6Can2BSGMP8ys9i8Koty
         Om2axBw/m1IAtGCSW/mpi41YUK1xGUoq0XBMD1BDjOrjrYy7QJ/1TeBvfRH+5QjF86pM
         EZNIwhn7GFriV+3WyCm/Ic3J05W3cAMzPvKOJuPmqqWdGx2lOgGrGWL7ib4AzsCoLb2p
         8GiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797401529; x=1798006329;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CtEz4xk9okqv6dhdaO9ClIh8Bnlb4QuSJS8RiHX0Y64=;
        b=Lj7bTcU5nHS0K4PM0FhMdw8vOiX2I4ojgVu3tSv09Q2n04VLqIVk1gwduQQlP9118A
         qf13pFjUkoqUxqIwXTjat3BQ3DC6jQLZRyhJ8mYZSy3e5in0oz4QbJehEN8rE5n/v7PO
         ZGxiaDb+E9if9c3hSkVNTQdO4n+aHbvW4FzlmdTVV5DvYVfUPWeUtvKEPLn+Q45wZgEo
         wD3WCVdgzkoYp7EZrIKnBCtS2rDNh64+eKE5epr3yMBcL6riikkecc2+WHCAp+/6iZ6x
         M3wxcOiasJyAEqyv9eQL540VbBkjZ5cFko6Qfa0aqPw/mU0FxtQ9qo/WdkN97475ofHd
         3p+g==
X-Gm-Message-State: AB4q+uHany9pa8QChQNH3rb8q0OyE8ith3QZjVN1FXtHJgy75wAmzGey
	6dJatiUNYFthpjCRebLD8bDwx3BCN2BrHdUywywv4lFm85SOPyUeK9AUHxSoUdOSXTvYr4dTk3F
	gZt5Tnyw=
X-Gm-Gg: AZFdTZd6hXgkkrPLlkHv781VOJ91GoAimNB84NKf5N9waEnohAb9/+ojRqwaJlqeZ/v
	2tpTL1rwHKVZULbtQBIzHUMWPJ5JvtzHdY+MGRnHfxzBCi6dT5yyW21UvvMofUze4EcZPS5qZWs
	jRwK/Flm4UjPnRENWJy0Rg30U5z2wJUNlCtw4wpPX+WLabBIVGCcywL0+yf0f02ZPDZto+rMrz0
	uLY+hj2V3VJ+pdLg3AgxIHUvy/DnS1flGnu+9Vqme2yH7nLkg1/8LppHK6oN12RhgORAjjY485J
	GiaAvsps2YuDRYtqalIN2MOFo0Vh32jivHZCmLy5Cejy3vx1jBLty3zKRNYHczl3qMe4Hin4SCj
	p4X4D33s8ptv0k4yWoiBzYHLdLT6v2CM9YckaCpnjKxEpoYLNwoN7Z5/p7KzXzvxxZtl3OxuqP+
	MjtUnC38Nb/Lxx/QR3JJ1RKcDmKTxRwOLCJz68+TyOBm9/XVDBW4TpbB1YFQjgVny+nSwN+ywgj
	wPGTZuhTsRDc1GURrHiTYrUJSc8Euq0bLeJSUNiRuOaLvsynZ7dCGE0y/Rwg1+wjoISbwPZj8yM
	JaLOj2NBbPnSXpwKDqjydBXoWU6UZ0J34puQ3LNDqsfk0G3LsVUrJ4H8Q34ezNMmN+NubqwRuAH
	oJ9lM9kGzu11T9EnNzCqQ5FmgGRszSejmuYY=
X-Received: by 2002:a05:6a00:17a5:b0:8ef:1a72:f737 with SMTP id d2e1a72fcca58-8f08dc91a42mr1064723b3a.54.1797401529457;
        Tue, 15 Dec 2026 22:12:09 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef799f81a4sm3950754b3a.25.2026.12.15.22.12.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:12:09 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2-next 06/17] bridge: link: validate numeric arguments
Date: Tue, 15 Dec 2026 22:04:19 -0800
Message-ID: <20261216061203.430016-7-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216061203.430016-1-stephen@networkplumber.org>
References: <20261216061203.430016-1-stephen@networkplumber.org>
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

atoi() took "cost 10x" as cost 10.  mcast_router and priority are
signed with a negative value meaning unset, so an out of range
argument could wrap negative and skip the attribute.

Use the get_*() helpers and refuse what does not fit.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 bridge/link.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/bridge/link.c b/bridge/link.c
index 370d7de4..ff68a9fd 100644
--- a/bridge/link.c
+++ b/bridge/link.c
@@ -369,6 +369,8 @@ static int brlink_modify(int argc, char **argv)
 	__s8 state = -1;
 	__s16 mode = -1;
 	__u16 flags = 0;
+	__u16 val16;
+	__u8 val8;
 	struct rtattr *nest;
 	int ret;
 
@@ -413,7 +415,9 @@ static int brlink_modify(int argc, char **argv)
 				return ret;
 		} else if (strcmp(*argv, "mcast_router") == 0) {
 			NEXT_ARG();
-			mcast_router = atoi(*argv);
+			if (get_u8(&val8, *argv, 0) || val8 > 0x7f)
+				invarg("invalid mcast_router", *argv);
+			mcast_router = val8;
 		} else if (strcmp(*argv, "mcast_flood") == 0) {
 			NEXT_ARG();
 			mcast_flood = parse_on_off("mcast_flood", *argv, &ret);
@@ -435,10 +439,13 @@ static int brlink_modify(int argc, char **argv)
 				invarg("invalid mcast_max_groups", *argv);
 		} else if (strcmp(*argv, "cost") == 0) {
 			NEXT_ARG();
-			cost = atoi(*argv);
+			if (get_u32(&cost, *argv, 0))
+				invarg("invalid cost", *argv);
 		} else if (strcmp(*argv, "priority") == 0) {
 			NEXT_ARG();
-			priority = atoi(*argv);
+			if (get_u16(&val16, *argv, 0) || val16 > 0x7fff)
+				invarg("invalid priority", *argv);
+			priority = val16;
 		} else if (strcmp(*argv, "state") == 0) {
 			NEXT_ARG();
 			char *endptr;
-- 
2.53.0

