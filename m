Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797883828;
	b=Hhxbp3X5QPEHOsier3q5bFXhv4gBn+w0Ltw8kqZHhv7XDGM2eUXCzLZXAwGQi9xc89nW
	 LjW9ySPlO0456xgy1jrWBqZI4fL0ylS9DhXTmYxnpIfgJeU0tkHXubstomdwFOKfP4y/H
	 AUUgnG2SaojERTYbTZ2DLQ2v7j9sjSLNg+zeCdOAB/osAjpDTTFVe9Hz24boQgOvkZpsT
	 f5ElaBPlyDqFf2FO6J19MUyM7pksShKKlhp7pie269qAz2kl6y1t8SgWncKZXSN1gwQOr
	 wmAxm6WMd8+yWTATFAgjoCuYUBm+CKx/Wl3itcTzWlOVWcGWHZUySZcEdTmfIfP4Cfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797883828;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6/OF8g9YsJM145mCPdyLCAmXOy61ihePIg/O+ZJB4eg=;
	b=rDA9cafP6jZ7549rFl37RhqBQelj0ikTjA/jfCKjhC0+K2YlyHE0uLII3rfw0E9wxIRt
	 iZ2VULpAdUYXSgrykmdEsn2Be1trhnPvM9UVqW3Ge2fqpr1eayrAeMhbj19xdbuDMdIc6
	 yuQuLZ8DshdhxTAdPSgWKoBMO+zUaTMjWXBNYUjI7hdkAoyINivOx2JF1GuwjWMHKOHXp
	 NOYK3b7bYY+5hubjMlel7Bg4i/u4roFCnj0BSHuAJLV3PUe+6JRhr2V6gdQxcwoE1RLzf
	 1VfKOj9d4uFbod4sxTGaxLW0/c3GPCloIwba8YjtAYWsVAzjMwZaGB4yQD31OCmI6AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=HKE5cYx4;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9989F606A337
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 20:10:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9989F606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=HKE5cYx4
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f7607efdb3so812425ad.3
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 12:10:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797883827; x=1798488627; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6/OF8g9YsJM145mCPdyLCAmXOy61ihePIg/O+ZJB4eg=;
        b=HKE5cYx4KGuTZpQnl0fZI77yAYSmYMIgC7QCQgY+bd4lOwyMr1nlxuKGj6vdaTLCal
         5JDNR4Yw/c38+NF99APolwuEgwunwxoG1sUP3AWp5/w+FUFixq4NRucrr8kJmI4BiCWM
         in0MxraVJ8nyhItEDHBpY7rctTjGFB50jhiX92Kd26oikEOnwslnOw6EAoqE1lTWRSCM
         wNWZ7P7r2tW1dhRTTDoWLZTY2gpDlVImfteLZYKmDZ2UqS6xHq6LOS3g2+s3dqkRPr2v
         yB1zvQ5c1wSefeyEMMOuuO1GAVBbMqXCHSGm+RYBMBvTpflGf1fJB5IZ8vBLEzLvHmAX
         Xg0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797883827; x=1798488627;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6/OF8g9YsJM145mCPdyLCAmXOy61ihePIg/O+ZJB4eg=;
        b=T0hE7CfayMUlBT5MAyFLjc7+8P2zbWwKU9lrczdl5gwy8gWZg8XozAh04jENq+03vK
         9EqUz/aUg1NoEgQhe2JN9v2UiGQnt8j4pOLYFnS9VnKBOJmkq4RWkcdUH0w1fioFGCeo
         bNp89ChOr9LAQzYqSrz9zZipU/L9CwEyL+hL8DomHoj238C6qjZe3z+IfHJ11mK9fAqB
         WnYqODGVcMMN6WzUfTGbmw0mpRvtOFuXD6/H0m1hMTIk63lGZM47bilpM4hcPrlJNB2T
         0ml6kBT2tD1jG5Vu0vpZ6UpsTzpcHZYOuxD0+XkuyY55B9xFULFsUHiSwcSb/4dJW6TP
         z96A==
X-Gm-Message-State: AB4q+uH4a7IysbXbyM2xYv/6XsnamneCvKomoQKCKbRJwWk9JdlWbMqu
	Nkuo4F1WAfmrofNZC0aI6j1cBOFys7I8a+nh9haZP7SywmMjY6yQJY81zKhfWlrnQBd07Jphtge
	iKMbc6Rg=
X-Gm-Gg: AZFdTZfcLX/XTo+G62xpGed1jEyhZKP+Yam0OaBFGhreV8/oF8I9RYeJfV9dQU+6KRE
	i8blKwEA9Ba4flx/eEhlsyZ6ijbtGDFVYZMRsMyXUPNxhvQMyqkv3Ze6L9qs1R2w7C1v7fx8soJ
	cXfVTu9VBICPBHYqJJxZNt//k+ov9jRdDOqiGbQT0ahzRDg6fu36U7/8xt5tQVJGXSrxD5/RBJV
	crwH3irHiK90vDv5YmOSu5X6DRS88twQ5TLGPc7/qrMIaAMoaiLKoNQlBmWzsZNSudG3A7Nk3KB
	uXVbEUZoeVV83rHThks8DagrERmBBMFpS1TyRY78vZGqyAA1FX/QsEuxYFzWjIexn4IMaOs8RAu
	0V+bjJmUvkDvAoY7biWTzysOMJhw0resEhDckNATIWrAGEGt3YcEUZ+ev/wKniVqcPjz9eaydq6
	ExIgivnQ5BH/NxBYnHd/cdYmF7eXR4R4sxWXU2c3DeocjdcJzQxkRtvZSiHwUpFm92tGFG9mp3m
	68GLGJ1TTy3OHE0myW4oJgrHaSC9yyuGo2qQ0YaJCXbEeClx0nHttuZcdb4nJ7o+QTnqbchcHl/
	NksUssagk05s50yxbTISnRYLli+c+OG/EHMBeK6aCl/EsoLZNgS58iW7JR/tBUrG6BwnJETMRB5
	OSfW0MdVG2BEu042D1UFxX64S9+3uDNBnpAE=
X-Received: by 2002:a17:902:e5cf:b0:2f7:6566:619c with SMTP id d9443c01a7336-2f765666a5cmr8162965ad.47.1797883826962;
        Mon, 21 Dec 2026 12:10:26 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f75509fb9bsm18834235ad.34.2026.12.21.12.10.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 12:10:26 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2 3/7] man: tc.8: correct the OPTIONS synopsis
Date: Mon, 21 Dec 2026 12:09:16 -0800
Message-ID: <20261221201021.409664-4-stephen@networkplumber.org>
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

The synopsis did not match what tc actually parses. A missing '|' ran
the -cf alternative into -timestamp; -force was shown as a prefix of
-batch rather than an independent option; the filename of -batch and
the path of -cf were shown optional although both call missarg() when
absent; -tshort was spelled -t[short] even though -t resolves to
-timestamp, so the shortest accepted form is -ts; and -brief was
absent entirely.

Spell the abbreviations at the point where matches() stops being
ambiguous, mark the mandatory arguments, and document -brief. Also
correct the -batch description: a bare -b without a filename is an
error, and standard input is read by passing - as the filename.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 man/man8/tc.8 | 27 +++++++++++++++++++++------
 1 file changed, 21 insertions(+), 6 deletions(-)

diff --git a/man/man8/tc.8 b/man/man8/tc.8
index 02a2514b..7ad84de4 100644
--- a/man/man8/tc.8
+++ b/man/man8/tc.8
@@ -121,13 +121,15 @@ tc \- show / manipulate traffic control settings
 .P
 .ti 8
 .IR OPTIONS " := {"
-\fB[ -force ] -b\fR[\fIatch\fR] \fB[ filename ] \fR|
+\fB[ -force ] \fR|
+\fB[ -b\fR[\fIatch\fR] \fIfilename\fR \fB] \fR|
 \fB[ \fB-n\fR[\fIetns\fR] name \fB] \fR|
 \fB[ \fB-N\fR[\fIumeric\fR] \fB] \fR|
 \fB[ \fB-nm \fR| \fB-nam\fR[\fIes\fR] \fB] \fR|
-\fB[ \fR{ \fB-cf \fR| \fB-c\fR[\fIonf\fR] \fR} \fB[ filename ] \fB] \fR
-\fB[ -t\fR[\fIimestamp\fR] \fB] \fR| \fB[ -t\fR[\fIshort\fR] \fB] \fR|
-\fB[ -o\fR[\fIneline\fR] \fB] \fR| \fB[ -echo ]\fR }
+\fB[ \fR{ \fB-cf \fR| \fB-co\fR[\fInf\fR] \fR} \fIpath\fR \fB] \fR|
+\fB[ -t\fR[\fIimestamp\fR] \fB] \fR| \fB[ -ts\fR[\fIhort\fR] \fB] \fR|
+\fB[ -o\fR[\fIneline\fR] \fB] \fR| \fB[ -br\fR[\fIief\fR] \fB] \fR|
+\fB[ -echo ]\fR }
 
 .ti 8
 .IR FORMAT " := {"
@@ -682,8 +684,12 @@ format and contain netlink messages.
 .SH OPTIONS
 
 .TP
-.BR "\-b", " \-b filename", " \-batch", " \-batch filename"
-read commands from provided file or standard input and invoke them.
+.BR "\-b", " \-batch " <FILENAME>
+read commands from provided file and invoke them. Use
+.B \-
+as
+.I FILENAME
+to read from standard input.
 First failure will cause termination of tc.
 
 .TP
@@ -743,6 +749,15 @@ When\fB\ tc monitor\fR\ runs, print timestamp before the event message in format
 When\fB\ tc monitor\fR\ runs, prints short timestamp before the event message in format:
    [<YYYY>-<MM>-<DD>T<hh:mm:ss>.<ms>]
 
+.TP
+.BR "\-br", " \-brief"
+request a terse dump from the kernel, omitting per-element detail.
+Only
+.B filter
+and
+.B action
+dumps honour this.
+
 .TP
 .BR "\-echo"
 Request the kernel to send the applied configuration back.
-- 
2.53.0

