Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797401533;
	b=uPVlgG1+2wrKRnjQGxUUaDGf8Fsk7uQIUuoH20bmTK1lvVajCCB0ggtebsRrzXrxwWKw
	 gDoNOYw3X/NlvLQ/Jj6LgOC2IYr1dPccJF7sYo5sCJ2B06QT0LNiRoaIUeROxsgcONJ2y
	 0aCCS+a9V63P2ZDt5NCblPZSq373OsZ9f49uiDV4Go6UyRp2662E52FJLAYVJAsHQyZ4h
	 PwS5QjKQ0/Mpzt7pQsxki01QQyfjQzSpnwJt/pC8mrwqEBwZ6ZWBuO75HL47YQsJkWITH
	 1Iv803DxQRsd/q6gG3wBxYHsEalQP+L3cNX9YyzMRsWVirNLutjgc5vxeWCG2JU1xKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797401533;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RqhrK36GsibKWvEPR8lW966B/PPb3vDllfeVaQSI2sA=;
	b=i41qaN1gpmeWH61/JOV7aN2E+JXUIPo9ETmXlXawjOQJeOuYJaIB55TCTx26UZo5qBOe
	 bwqlPwAaAQpduwIxfapsihl7KwruqkWZJwMP+zgRZTLEoPw1Ota5GlbckbYtfw6t4vFLX
	 JR0xRNVFWVoItEput90bdre95bDCFUG574KkjystXxOvgKq8cy2Ficqi2KA44q1ffbhgJ
	 PWz1zd+Ol8+W+RyMRnfLO7OhEgpluj2UEbruyw3sejKTpgbmlNDOGKnsQ4uvT1/2J3m0m
	 gI8jQ3QxM7IAJHeqhT+AYIkNPrqCst8g1g6YDqXeC3pMyhd10XuMWpaWVIlFqpwgKVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=g7+nwuFV;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E886C606A682
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 06:12:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E886C606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=g7+nwuFV
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8dc85e3adb1so747694b3a.0
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 22:12:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797401532; x=1798006332; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RqhrK36GsibKWvEPR8lW966B/PPb3vDllfeVaQSI2sA=;
        b=g7+nwuFVv28Mw3OCOOlnlGaGoMARJffeder6cI9owZGTRjumxJdlILnBzmnuQQkGf2
         F0UK8gD4crqMo2YSBOGRFgPQGDWM/6350oIvO63EoB+OuIVJCScGy+MlXE34cBuJGFpY
         aAHS0hFKIZqey406Zj9NwpObunyXu2nf02pCaUkSfLnUuqzj9vLfpSJvKsh1I0Re2rMm
         DkATvxb5SVW9DpBFrwRVzK5xGp3iy+027Lr27R3vPxt9v6Hdceza223VSNdUHf4lw3i8
         wSXGOeZeeohrziOtbBjEFcH2dwMW2CpSWWeDreN54zr3ZJElyrsXxcu44yfccfvb/JVr
         H0CA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797401532; x=1798006332;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RqhrK36GsibKWvEPR8lW966B/PPb3vDllfeVaQSI2sA=;
        b=XsuwWbHdbWyXgZnYlmvZy+dn41AnCkayAP1BqSoiJYuwCQB2uxicefT4ZHxaTCQi+o
         3Jv5UDO3Qk0S/oY6tlXnZQcLoWJ4BLajBOja5gXy59U1ugIU1lsvnksf6BpGD9EpbGnZ
         VaQgW+vpK1r9aBsWn0TBpfbSBWhRVkdGBD0AfkLPw1J5XtbJe3FtPvd/+BWZdN5srk0j
         yerWVA7ae2GyxPjEOIY+Rx44WGERbM3sMXTpR5uQooIxDoPn1riZyq3ler5Q5vg2WKOD
         VFNSyPXvpDVkE0tk1CzV+GU7RH2iNB1KBj0YGDI/g1kq/IlAELmk94Flk1PcDpkfA+A3
         KwGQ==
X-Gm-Message-State: AB4q+uG0Ch8frdvSEqPDOuLVMQZVVJ9ystjnYBH9cuWcZTNYC/a24A/R
	gJnuzbnxAvJVWwQPNaLQYio9rYIkAYtYYHNUTK30OdzjuKcfy3PYKMZpdLrDm5tKdQo1G5BAyax
	m5imamtg=
X-Gm-Gg: AZFdTZdOQ9CUbGw91dXgI5wwJ7ckEKxQBp+wxGZ4PUKsEQbhHfBOYEkZsUL50o0kawJ
	OqXbDNUpP+Q4tbqS2d4gBUHAorqnChp2XTjW4gVAahmql36S4V7lyjJSvOujk4rnkd+EbXfI3ge
	tCBGPqiNMJYQRdO+I73Zcg4SsqFF6e478uX1XOuu+PQa2IPlBxEmC+Wc0NOhMt8SgNQrORK0FIZ
	0DTD3RdZD6Yb3KDLICCTKjz3qnAPWc7xL2/3qzfzIeXRwQrWxRPv2gUN7zQtPn+lYmsYCcjU6+Z
	2zFfpPoHnRt2eopbtDftEOWQyWsRWRpFQab2DlXLxSZtwO3RIiEIKSbiMLR80CtROL43/Xa+n52
	Fyx4ElOBXMzJJnLkQ3hFkcy2Ahkn2KNg/JWWVX4/jRDnXdDCngGanNmxol2AAfTV6Q7txSgROFU
	mWCYjDT7Zuio6Wf3+yWRnYKpfBTbInVher88gAqBIjIGo4DpaEX+YeA+WGsEOwFwZJGfD80970r
	8Jyasx6TQqRa4p7uRjYBGkfoJIAOLfcfAxx8tYnn/6HYhJDNI8St1cN44biuVLd9zQrDuNt3BLL
	yVmymgQw/5KYaPeKR8WTzxI8CQG80UTvODAanHm41bq/Z/TubbauauT/ZLKHEL+eElmlS8AxiLf
	yGkBvITpav1GDqA==
X-Received: by 2002:a05:6a00:1994:b0:8e1:77d0:a674 with SMTP id d2e1a72fcca58-8f0a2a6e1b0mr972559b3a.32.1797401532309;
        Tue, 15 Dec 2026 22:12:12 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef799f81a4sm3950754b3a.25.2026.12.15.22.12.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:12:11 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2-next 10/17] tipc: media: validate numeric arguments
Date: Tue, 15 Dec 2026 22:04:23 -0800
Message-ID: <20261216061203.430016-11-stephen@networkplumber.org>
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

atoi() took "priority 5x" as priority 5.

Use get_u32().

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 tipc/media.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/tipc/media.c b/tipc/media.c
index 5ff0c8c4..885518e9 100644
--- a/tipc/media.c
+++ b/tipc/media.c
@@ -16,6 +16,7 @@
 #include "cmdl.h"
 #include "msg.h"
 #include "media.h"
+#include "utils.h"
 
 static int media_list_cb(const struct nlmsghdr *nlh, void *data)
 {
@@ -170,7 +171,8 @@ static void cmd_media_set_help(struct cmdl *cmdl)
 static int cmd_media_set_prop(struct nlmsghdr *nlh, const struct cmd *cmd,
 			 struct cmdl *cmdl, void *data)
 {
-	int val;
+	char *arg;
+	__u32 val;
 	int prop;
 	struct nlattr *props;
 	struct nlattr *attrs;
@@ -200,7 +202,11 @@ static int cmd_media_set_prop(struct nlmsghdr *nlh, const struct cmd *cmd,
 		fprintf(stderr, "error, missing value\n");
 		return -EINVAL;
 	}
-	val = atoi(shift_cmdl(cmdl));
+	arg = shift_cmdl(cmdl);
+	if (get_u32(&val, arg, 0)) {
+		fprintf(stderr, "error, invalid value \"%s\"\n", arg);
+		return -EINVAL;
+	}
 
 	if (parse_opts(opts, cmdl) < 0)
 		return -EINVAL;
-- 
2.53.0

