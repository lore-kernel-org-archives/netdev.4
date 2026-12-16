Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797401537;
	b=C8stwY2t378vBjF3vT888ty7uOcZnYi/+Dbm+F9RSCUBjcdViSQV/jSEeR5cNC75ncA7
	 WK5zl/ZVbO5X+ZdIYJr7W9pm3s3c2QJsbDMCj2yjHjZE/6nSUMcetDK35hftXOIpOIK0C
	 6R2rjzpnOoWoSti5nvyL64pMunakjFstrkbcuFBJiBZSrVf85hKUSRkio3Tl53Mbq/rpN
	 QIMdrZAhBMiF12J09uvYjN0S3ISZdwEeTjaZ9AVULcJ9E/PjSsqHNaIYeGenovMHYzNBL
	 B24wkefM8sKTK/MfBTtqEu6PlnkbzBU3nv/VwhU5CezceZpQhDcmydLw5VKddatMOpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797401537;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rXE6D9YzP4jMridi3hPr/nT9ZxDSymBL9ojCalDBq4Q=;
	b=Sqq1iV119uL0Kf7d+VJmt7Tu8plR/umw5VEVq5i6Obd+u/cv0dTu7eehnISvNUMy3o41
	 HRVsoCU+JV4yBkNVR93Mx2SoF4EnGKIDSN5sNdMGeIDFpR7IuRcWkHsTk/DcruavCJ0RR
	 5D5MQkrlLtEFXZyrzxtTU5yxuayP40Qe2l9IvzQufgmDU2V6PYWBc1QWWpNfa3TbQeb/c
	 1K05AcJdHOHK8z5pqRFlVWe3/PGy6jkwrB5QLk71lk2pTUnL6OAnbvu5BsdYHmlF8Fuei
	 id8OxdYa6iuAHHyta1Y7leOtJ0avAmbaSWuR7xcprhgn8DehHLRDUSWcRYOJGIu1kfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=B8c2ueYE;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1279C60A2619
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 06:12:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1279C60A2619
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=B8c2ueYE
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8c4cc85a315so1121649b3a.0
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 22:12:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797401536; x=1798006336; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rXE6D9YzP4jMridi3hPr/nT9ZxDSymBL9ojCalDBq4Q=;
        b=B8c2ueYEb616UsAPlIZ4pOivvwnzVvBhl2qmRorzT2kMWkxM+//qQN4guI1TLtHZ50
         n5a1dPsHHX1ePAE4M884ysfK2J3ALjdeqZOKornqNNShBccjRj6kuKnQVCzKXvzOADsx
         0038VS+N9TLrHujMNnRJ2gt6ad3IV8tUVbtFTndDHEggBBas4YPhTW3ZKxf+AKcnzSdJ
         FaEDE2k50Zrp9ndqpUQEH8MXSN3qbazs52zWxyPmliOgHLT+hWKaAn+d9lfwnMbXpxj5
         GUF6zy7FhYbYnmHKTua2kD8TRk2mSex/2kXlFxjRyvgMo8wToce6eeCr0FZNFWrraAvz
         QYkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797401536; x=1798006336;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rXE6D9YzP4jMridi3hPr/nT9ZxDSymBL9ojCalDBq4Q=;
        b=dm7rVdEMMTkZpG+aKY6J503LWEbT4eUS189Em00z9Ainn3LbsrR83CYKGW/BGaD5Y3
         uJ1i67gWF3czyzolZMY+RGqMO1xA1hk3heiNIkMQU9MAgzEMZrp4B1ot99yeCItaKkqM
         bUZohg0GWcSZUoWSBI+nfoQ4nvQ1HKl6uzX+D5NfRJA2sHZu04/3qcRIk+xCkrLVE7qx
         cOsQo6w0YPXcMD19KcQLVh1mqChwvWDWnMazLnbY2wBmkIIb3GFOfRSf8ta76mK+AcsA
         rAtG8VUjMvCj8s9FWuDcU0yJi/2LcamN8vmH7NBcPexbM4zqxhjZCCfH1AABnpuK3AYR
         XPMg==
X-Gm-Message-State: AB4q+uE/4oEFT2lP9PNAlFDGhD80JAlRmt4iqshnvTLd4I/8RkG/EA+2
	/fuyjEPlFXTStLFdbpfYilJ7xNRlGns71gStf5bAxXKMjvFdg8/oHFs3PTCuca3dClmhgfMP0FK
	kLGNXY9I=
X-Gm-Gg: AZFdTZdQsZyasxkIrMEoopewcDYPCF6r76FLYwg8RfrXOBkbDL2EICKHY2wzGBqLIji
	TlDpDsEW518q8Yc60uKQlFH6jngSRGviwbL7m0/fAf7Qi4zHUB6DXEqWw4Mu+5cnop7BCHIwtkO
	VdL1zyv1Uz2FulLzXXGfOKljjAHlvb9rfVTme75b1jVzKG3tG0ljLR9RozEC4fcCajb+JS4n+LZ
	ly/IhGr4C0cVVzdZ1h/baNGxGrIxZ7wx/ZhvVg5yQeKCUgFMdbMx8wVkENHv8p5q/HgchzDWJC0
	IlfDkDgYVVF+nWJBWB39qDK7vZQ8kfFhSKi0nIA8H3cg3IrQ9OU/QTy7FYPGVolrVjBI3MP714E
	amBJEJBCO8OBzlDOsFY8taH5ecxQb/Rl79D2vD7J/kPwkFvIOl1SPFbhvTsgV70Y7sxC/xK1aJo
	jJTLyrr1YE6cshHKlv2JDjVH6cgdm6IbC792qDK/HQjeHQOuldadI9A/2ngXh9fRf8oPLUvv7Ja
	e5s49lx8Yh2XHiAk8ToZdu/Oa4kHEclex1eeKzLSlnPf3viu51C6Jx242+x7N6pPjEIkGV4HTLO
	G4agySfl/qKR8KP2VqCuVv+sjfZhy1aU3/X4XGVdud5s10t0ehIBvw1yChVldno+hVq+HBYrrKA
	qVCf2X8vmUfLHKw==
X-Received: by 2002:a05:6a00:3cd5:b0:89e:9084:b02c with SMTP id d2e1a72fcca58-8f0a44b2896mr1141077b3a.48.1797401536368;
        Tue, 15 Dec 2026 22:12:16 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef799f81a4sm3950754b3a.25.2026.12.15.22.12.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:12:16 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2-next 16/17] rtacct: validate scan interval and time constant
Date: Tue, 15 Dec 2026 22:04:29 -0800
Message-ID: <20261216061203.430016-17-stephen@networkplumber.org>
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
 misc/rtacct.c | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/misc/rtacct.c b/misc/rtacct.c
index c1d738b5..f85e10f9 100644
--- a/misc/rtacct.c
+++ b/misc/rtacct.c
@@ -11,6 +11,7 @@
 #include <fcntl.h>
 #include <string.h>
 #include <errno.h>
+#include <limits.h>
 #include <time.h>
 #include <sys/time.h>
 #include <sys/file.h>
@@ -439,14 +440,22 @@ int main(int argc, char *argv[])
 			no_output = 1;
 			break;
 		case 'd':
-			scan_interval = 1000*atoi(optarg);
+			if (get_integer(&scan_interval, optarg, 0) ||
+			    scan_interval <= 0 ||
+			    scan_interval > INT_MAX / 1000) {
+				fprintf(stderr, "rtacct: invalid scan interval\n");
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
 				fprintf(stderr, "rtacct: invalid time constant divisor\n");
 				exit(-1);
 			}
+			time_constant *= 1000;
 			break;
 		case 'v':
 		case 'V':
@@ -491,8 +500,7 @@ int main(int argc, char *argv[])
 
 	if (scan_interval > 0) {
 		if (time_constant == 0)
-			time_constant = 60;
-		time_constant *= 1000;
+			time_constant = 60 * 1000;
 		W = 1 - 1/exp(log(10)*(double)scan_interval/time_constant);
 		if ((fd = socket(AF_UNIX, SOCK_STREAM, 0)) < 0) {
 			perror("rtacct: socket");
-- 
2.53.0

