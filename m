Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797401535;
	b=gQCCtoVP8O2iT4nYJhrGT0baVZiki9YpBSeCICG3z49iKN4hGE62KWNP5SRtmGPuu1en
	 W/Q5EzE5Auu3O449Tc7X6TX5HOXSlx/oh85s0opNHxbKlWTLnHXjHKje/GAXqCWyamyx2
	 S4LqFIOT+f9mbJF4GX8Tcvz5e3YXxERWJ1ANqOZ5jHH90QlniR+y09WjHZlR36J7KLFG9
	 /GwE4S1ROLzH6hPBhdyW+GifnJpUrG4OMPUoidNdRXcLoo8qYzeRMUUoIjyqTn2itE/l6
	 KoG7jDeGDKaGGMupnWnXXJOTo2E/SAlwa+ezNNZCVwMbUTMTao/W7y53FRqncMxUWVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797401535;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hvt19A3pxBdaPgcrS6F3PQguDxzLFQSP+qUlxtTEI8Y=;
	b=Y4kHivqB5a+t+LmrSDXQ/Eg13c0R24UZpkxawcUCORRmmVkQLuD+uW6efauPoFVos1Xa
	 3+sShGCryWAedsuNtCZ8uoN6sMNT7jSzDTmPLZuPyzUJN24nQp740SlX4H1LQpplPm94S
	 Pl2Vrun4cLEyz85WuozjBM1LkfoBBsRcPM0WZY59Y/dSzMNoqqLgYksu4b/t/kd6nhpQ4
	 zOiJrFxMshUh85mULicj119mPsYJDr2puX1LjanPrcTB9Rxq0Pvl+MHUGNrEwIym+48Ke
	 HBaNjDXh7iZMMKY0WI5XQ7L4jhm1vDpFPlj5q1jI0Dw9BOexrYAyyf2QZhKbmJD4m4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=S1AWtLye;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECDC660A2603
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 06:12:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECDC660A2603
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=S1AWtLye
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f4f5bf835dso11913915ad.1
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 22:12:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797401534; x=1798006334; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hvt19A3pxBdaPgcrS6F3PQguDxzLFQSP+qUlxtTEI8Y=;
        b=S1AWtLye1un/Y46YHnq0rnqLcc6AZoiFOls2iDZR4Pld6TQLQRO+JSHUsVY0GBuziB
         AGf3nTJRprHibfqf92e64UlFFQnAuQ2oBao1ue43Cvx0HqLDNNe5yliCF9TXw1XsC3/n
         WQknlcTnAfNTglXM/37BYx7ZDN8Kadx1NBJs1HKC+VXkqBBJCiLePiqUiqSQvacK7Unu
         3b3z/XydXFycPWMa3haENRdsOhyd4SvEgZ5KRHj5VphKgSlBs4cFpePZeyw9M30ZVfeA
         jApx2/sCDd9URDpmwTR5upf+CxVNw0UZaSK3Xq/UPhQ5dAWodcZCLXhBkPJM90oe+dlx
         ymuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797401534; x=1798006334;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hvt19A3pxBdaPgcrS6F3PQguDxzLFQSP+qUlxtTEI8Y=;
        b=iNw9AsfjJ3Ch7TKljcRtFcuHfPQ0VhJSt25YcvbN4+U1RDj6E2o054+HKuuB68mFPH
         f2DY56UTE1nfBcMvGwBQncDVHUfRZWgXg0GLfOx1uS6xNadzbngzGslTBxLJ4jPsuIVx
         NoGZYUFis7mr6j5OWlaaPSsYDG1gws6my7Pk2mbzEuLQXnBY0d1l53sM2JF/+UiwRDs0
         uBGDN5WQv6mxXVKyW0z0oxv//y/g5ywMB6x8TotW/2A8DX8iUjxoE+Ya98m2dHNt5LFT
         qPvv9HskAxvxqhSObGxkAo4yHwURw/X7Si97EIiS1/VLxsz5xBRS2IpIzF4xvM5KbNWX
         20eQ==
X-Gm-Message-State: AB4q+uGkxQtW1tW9HburgzowwLqLzKXB7p7+TD/Xelbx8gr1afAMxefl
	QH8e0z4UL13Ad5k0HIYqICklbW3cHyIFCNvDH6SfIt0vMo5eGlPnQbwRmGWG/z9dLX5gGxatQ+p
	Chl1NwKI=
X-Gm-Gg: AZFdTZfTSZ5BISlgPJP7R5IqdUtbtZ0R4x2QBoefVK7Smn0NCUhdVyEVoByG9DWbMtd
	T7t+5lRnt9DZwe9MiHTT9xwio5MKwZLIRhXc6TM9EFYrltByC6tmM1mAOtExzkA3VCdL3eZ/zFY
	pf484LxwgalqsEZERhrNI5KoHcKTDQlx765nIAGMYHxRQMIdDrtrJWqB8EdQRAvB6YE9vhH32l6
	tnxXsSHLq7GYJRWD+ZGYrhSKb3bGhtnAXEkGRABReVNnwTYr2YguBszKb1yQZoSzqDZGEOZwuJF
	4ZbfmBkxj0mSjqrENegWzE3Kum1CYEMFltMgf2UlBVuBaGEngodETokfEhTMfPOSKLpxYt+Hewa
	cQM8x27UgVrDta2stdV9Tpxd2amu3LdN7BkpQeSM4PPdGO84s9tIvfGaa29rr0HuU1tl7jfaNe5
	98qlzj/QPprCgFsKyjSQOF8dUnjzjNOdegMik8G51jTlh2wuhX8QzuCVC3fiukE55nEZH25wU0w
	0HgHTYOsGq0Jbon+I1/pbN5k101+/FUXnrS1qMyH32HxHYDSfiRiGgX0rFOJ4QqQSxvzSOFU+o2
	0WlKZvWbXjnx484VWj/3t6NmhtCNsWQMq70A3wrGk+SSIU2QmKgE4ReS5gCpH8uJZAU9M9h1jPF
	5AZOJg/q8nMOYqg==
X-Received: by 2002:a17:902:fdae:b0:2ef:e36f:c51b with SMTP id d9443c01a7336-2f51f2c1f8amr12993745ad.48.1797401534340;
        Tue, 15 Dec 2026 22:12:14 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef799f81a4sm3950754b3a.25.2026.12.15.22.12.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:12:14 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2-next 13/17] ip: validate numeric arguments
Date: Tue, 15 Dec 2026 22:04:26 -0800
Message-ID: <20261216061203.430016-14-stephen@networkplumber.org>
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

atoi() took "-loops 5x" as 5 and "link add index 12x" as index 12, and
accepted a negative loop count where only 0 means no limit.

Use get_integer().

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 ip/ip.c     | 4 +++-
 ip/iplink.c | 3 +--
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/ip/ip.c b/ip/ip.c
index dd84f94b..871c277f 100644
--- a/ip/ip.c
+++ b/ip/ip.c
@@ -202,7 +202,9 @@ int main(int argc, char **argv)
 			argv++;
 			if (argc <= 1)
 				missarg("loop count");
-			max_flush_loops = atoi(argv[1]);
+			if (get_integer(&max_flush_loops, argv[1], 0) ||
+			    max_flush_loops < 0)
+				invarg("Invalid \"loops\" value", argv[1]);
 		} else if (matches(opt, "-family") == 0) {
 			argc--;
 			argv++;
diff --git a/ip/iplink.c b/ip/iplink.c
index 6b325e20..8be5fafc 100644
--- a/ip/iplink.c
+++ b/ip/iplink.c
@@ -901,8 +901,7 @@ int iplink_parse(int argc, char **argv, struct iplink_req *req, char **type)
 			NEXT_ARG();
 			if (index)
 				duparg("index", *argv);
-			index = atoi(*argv);
-			if (index <= 0)
+			if (get_integer(&index, *argv, 0) || index <= 0)
 				invarg("Invalid \"index\" value", *argv);
 		} else if (matches(*argv, "link") == 0) {
 			NEXT_ARG();
-- 
2.53.0

