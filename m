Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797401536;
	b=qJl3lD9HmL8PJ2FxcMtQz4MCdFIX+MDOUU28JvJ9Ak30+J0/apibDYIombrdea2hZE6i
	 IgkUQNovGx5hNWh4AcB1vSfifZqRAgMiRaKRElG/aQRliBEs/FoR8787wuEQS5efR3uN5
	 mSA+r8uq7c8w/S/MbVk97GVM5fsVvNFFF2i9+819rupY6btL32/dM73JcTyk03elHfC+R
	 DZyhD9e54WL9TFPLDzvyH5x6AJDwrXVS+NXnF/I5PGzPwZ3My6D7BGgxTLk2UPO6d1viR
	 AhuFu4mBp+R+FhfrUQEm4iw8JZ7a9UgHH8skeGRCE2SH0sxtm0iZKwKWtuogA2/JIWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797401536;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pIUgrwWYpR87LbHjBH0kHV8ccMHdJMNKmK4StsAE1uo=;
	b=Jyv34Viswb+LsKoi9M7/nb/ygUNkHjNq1FRpgb2gkag5VNXz5Q8ij+FVE8w81Kz8hAIA
	 2Ss4LEDQEejEzYM5/30P5d511p337wbMZYDumbnduHnKBP8ND8kyfwECocIp6NI9ZKZmf
	 JNmBcXiC2EM34s7Hk9xN9ipiB8oHqX4zxrr76Zof66ycc8XlQMq0d207cd/WHDzZD3dTY
	 TTxPBsV1ynroAAbyeVwBDJ4+xf0wkvCNf3AG4pawazzsctTFcuJk7fVPm5+sUlB3TbHHO
	 LkuefU8B1Vfo9NPhXV05gqZLLZ+E6UHZ22RahSyBTCVsXbNbMnbrfvtme1g1/XRntMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=NJQTGYEd;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DD3760A2610
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 06:12:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DD3760A2610
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=NJQTGYEd
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8e9316550d7so809112b3a.2
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 22:12:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797401536; x=1798006336; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pIUgrwWYpR87LbHjBH0kHV8ccMHdJMNKmK4StsAE1uo=;
        b=NJQTGYEdQDIgZeDYEBuAzRAILrcjmsT1XsfC3ngLvu1dbJ08p645cgRTg391kOko6a
         HTtCFSVvQAtqWA9zFDb7hJkHQTcY3UvNWuQCnoDh2tQXDyO6X0Am9URyBNqq0mS1YEt2
         Oli7kB/4iAgvewNngnYm2NKHM8NS3UCKCrsFuQ/CRaPbIMAyV2i9Qpa+wmLsweItpzps
         5/p0arJ4VLXrdPeR45i9V/Ub3RmrDXf/xTqCoQt2ZCjDKxM7dO5l0dafqzRZRuwksmBF
         XrC/62Yn8LOXuzy3Z0lxU0Iyfkj/1t8dAhsVgD6TvKLbwm7I6zw3vIXYhhrr6DeZONfk
         WQeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797401536; x=1798006336;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pIUgrwWYpR87LbHjBH0kHV8ccMHdJMNKmK4StsAE1uo=;
        b=KgkMozOPRRxsErQFNjO8CNHQf4i00XoRGDobe+itY1oLd2eLjekzLD1IPe60ae1xC6
         e6tSh9Y/0IpCrhN4IY2+aIHMuZ80Ec3QuVpYIxg7fyO0rouBIODTYZbhdWpxdx8ra2VE
         iBvthok05SFHwxqWRDFfbMhPgXho0bJGKZ4+wUPWDmyOjbSI3gueatGzZuB+ZQp4qnqa
         +UOudmZM5DKmYOA6OoX5hV3uuCcfFn1YHzLp8nFaycIEbeTuUzN8KgrXV8gkK2SO5rLQ
         4FNHvPIWMFVCSgj16d26Bb6E3UqPRDHOQVamrBUaV6O03/mbR83uF/Tw1PvDXfd2jE/V
         2+fw==
X-Gm-Message-State: AB4q+uEYS9x99TJkH+3Sov2Rel+ynmnEhx5VQDMFzn0jYHFBg3u4VWnk
	QIBsgWGXY7/cVtu95Rvhwzzrd0MVygpP23TkhaFfpD4paOBYkhCy1tySe2tViKk7TPHFcuhQU+O
	Lf+9JuV8=
X-Gm-Gg: AZFdTZe6xHqEZOx1AFAB4TC+L9UmcwYiRRI+jl/vOJl5XD4KG52AoLmZjQEYVztRwgU
	kT/UuxZJ/wbdq5POzkjfGZSOsFNBDb0DSr8dOfpj0t1NExc6NrnGSGkUu/MPR0sOiGxqzrzrBFY
	uNviGI4ta/FOTBhXgmLi/1F3Xups3u0SCyBUTZLPBF4NM9kLtC7Ryiz3iZ8AToydfPC29hhwX87
	cBFO1ysw/9NST9FOAsdEzzWMU6zDeOwq9Pya71UNgDnh7jyicqxtFr3uToIjn0C1ZdDms6pT2q3
	WgoZ6n4bV97bmJSW5V53vKLHpryKyCoviGtR5cFOT/NVeli0fuQZPFgUSXy1I3eRzKXL7eZA1l4
	cg4MrLFBwFGqe+oHBfOPeAa8RTdVHCQLoV4+13z4qCqCvNsHP8NVzWf/VX1B1U2jRYU1XJ7zv5O
	14ZCYOVMtwCbwmDU6UUTFhbamq3Ofxnl4hExFn+qMTVzHi38ITDjWyQQ4dlqZLgWJTU8maOWi7e
	56F3QIIyhXQtaAXCLBInA7pHShqGm7/tXdZnjpKQHWQwt2z46JL+nfnXhqSm4he/pCv/6pN323z
	VJWVduOuSCZDpxwks5f0TcyEpMgHcUm+SVP3gzQmVC3Vi9VX65Wor7bXT5Fhs7Ym/XPS+7ONZVk
	WfZ2V77GHuDuMZg==
X-Received: by 2002:aa7:88c2:0:b0:8c0:7517:b9de with SMTP id d2e1a72fcca58-8f0a1fb5896mr1134736b3a.32.1797401535676;
        Tue, 15 Dec 2026 22:12:15 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef799f81a4sm3950754b3a.25.2026.12.15.22.12.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:12:15 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2-next 15/17] nstat: validate scan interval and time constant
Date: Tue, 15 Dec 2026 22:04:28 -0800
Message-ID: <20261216061203.430016-16-stephen@networkplumber.org>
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

-d used atoi() and -t used sscanf("%d"), so "-d 5x" and "-t 60x" were
accepted.  Both are scaled by 1000 after the range check, so a large
value wraps negative and the time constant then gives a negative
smoothing weight.

Use get_integer() and scale after checking.  "-d 0" was a silent no-op
and is now refused.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 misc/nstat.c | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/misc/nstat.c b/misc/nstat.c
index 4a9f3326..02a6cf04 100644
--- a/misc/nstat.c
+++ b/misc/nstat.c
@@ -11,6 +11,7 @@
 #include <fcntl.h>
 #include <string.h>
 #include <errno.h>
+#include <limits.h>
 #include <time.h>
 #include <sys/time.h>
 #include <fnmatch.h>
@@ -590,14 +591,22 @@ int main(int argc, char *argv[])
 			no_output = 1;
 			break;
 		case 'd':
-			scan_interval = 1000*atoi(optarg);
+			if (get_integer(&scan_interval, optarg, 0) ||
+			    scan_interval <= 0 ||
+			    scan_interval > INT_MAX / 1000) {
+				fprintf(stderr, "nstat: invalid scan interval\n");
+				exit(-1);
+			}
+			scan_interval *= 1000;
 			break;
 		case 't':
-			if (sscanf(optarg, "%d", &time_constant) != 1 ||
-			    time_constant <= 0) {
+			if (get_integer(&time_constant, optarg, 0) ||
+			    time_constant <= 0 ||
+			    time_constant > INT_MAX / 1000) {
 				fprintf(stderr, "nstat: invalid time constant divisor\n");
 				exit(-1);
 			}
+			time_constant *= 1000;
 			break;
 		case 'j':
 			json_output = 1;
@@ -625,8 +634,7 @@ int main(int argc, char *argv[])
 
 	if (scan_interval > 0) {
 		if (time_constant == 0)
-			time_constant = 60;
-		time_constant *= 1000;
+			time_constant = 60 * 1000;
 		W = 1 - 1/exp(log(10)*(double)scan_interval/time_constant);
 		if ((fd = socket(AF_UNIX, SOCK_STREAM, 0)) < 0) {
 			perror("nstat: socket");
-- 
2.53.0

