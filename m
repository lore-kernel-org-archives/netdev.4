Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.193
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796883205;
	b=xtrXjohRneOr3LZOLn/tUrsDLwtULrB8nuEM4n33Y/zGiAbhELzszNV24Oqs093ehcAm
	 DzKuerOU2syjQN1sjBXDcoWNUDGsYCE3bIRRs0whs5mRLdVhlpoyA2pVYsuWyeB3+PDBb
	 wmLQ62Ch8NvvEqnHyz/1gDV6pPT7+hOyucCF0STBtN596JOneazMT5oi8RuHxmwyDM5Ry
	 YCYYBTNe59YIWeXh0h6hbQs5xBIm5/VJfHYzMoWl8WECQFzuX4+vwY49KBEqV5N0PQPOT
	 aUyBzug/deogqx2WO+Kcl9fbAdF9H1I8iRF2E5aaoYGk4cLIwQAS21lNkeMAmHS8RRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796883205;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Gorni/jIPCRe11cSq5m71ScNRnc+Bw4zOJXf1FzA5vc=;
	b=u52+niSuHDESIhAywaKjtDv5Bpwa2+FQb0u04mrdh2er3zqvAFtG7w3QO/v6oMJfglz7
	 PcmeSSteUyJisPQn9ZKAE7AEMRScZhabBPP6i+ZrKOf0pgQ0sWb5vU5eHnCHURBEdRETC
	 oxzUYWZ2sxjPFN1ayUw2C+gCtC+psr6gPI1xWmhSulOGlyTAZJqM84wZrbNXtzD/27jvR
	 vyfd7ItN11ORfO8YS9pCLj/mgHAj8Lu6vL0e9p/4nskQ0F+F5emEa9UbGM50Yy3iaIUUv
	 RvNrAA/Y8QyJukuiQ4gipZKUWNACuQ+PhybHbRlGoKKjJWWyj6vvqtcoLjpCgss9//Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eXD7v6Ak;
	arc=none smtp.remote-ip=209.85.214.193
Received: from mail-pl1-f193.google.com (mail-pl1-f193.google.com [209.85.214.193])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAF1B606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 06:13:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAF1B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eXD7v6Ak
Received: by mail-pl1-f193.google.com with SMTP id d9443c01a7336-2f0634667aaso3243455ad.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 22:13:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796883204; x=1797488004; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gorni/jIPCRe11cSq5m71ScNRnc+Bw4zOJXf1FzA5vc=;
        b=eXD7v6AkquOHXyLZvWWpgFdsgkM21L3eXtQ4tvz3I5Z4gb14I6+AqK33U9gIwojy9s
         PCa+drLQpm/IVRNNfcEgmoiYVxWYlH9u7rNatU9rwhGnrlVObitsQOHGBD0usk4S7Bhl
         +cSgDj5JEVk5bD6BYlYMlIHWPZp+LShMK0qiczSVLCqz7cifzOO1RA6fDL+DyAIOeWfi
         1OkJbwTuhx6Qn2xC3v2RME/J1QYulfp+CooNq41A95MWzE/wSAyYQ4HOIqOdRlPi/XDI
         8GaWIe5lljShXUJsGLekCzOMO75i+74LPSd2uZg9UlUkTfZArogMtDh7lklrPyY1uQgx
         vc5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796883204; x=1797488004;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gorni/jIPCRe11cSq5m71ScNRnc+Bw4zOJXf1FzA5vc=;
        b=S6zrNQu/hKYmcSY1JZOyH18FfswRK+rxi29MrM8gcG7itqpkGYhmNJjdfgeUS+WzNA
         Hus5l2vV2pY9YKJ/jcPHySYIYND+rMBeCzQ7IOJ/02pMOYGO1UsyOGfUm/VJwPb10vXu
         0+fw1yv/mLXGIiZsyQ11fpNsSOl7+sAuIxQ3hNzFbCaZzO0oFAiN4iywjl+tKWwtoGFf
         yAskPg7SrGXmPweRCkogkwBQPwqUcWGo3uoyrQvsFTM3Y0iv9/TC63VDZW+9B2g2P5my
         yu+hFGjkq+a/oxG+lbRBaSL/dGGgU+DrJseQq2frL7IGhmEP1aKTbQaXBZ82xGreov7V
         RT1w==
X-Gm-Message-State: AB4q+uGxfP6sbFbUeF0/ZyYY/aslW23d7ILdbudGsVh+TPhBnFV4SBqD
	AiUycRh7A0hrlLGpKiYQ8KjGxdwKkZfs9dzIUnat7PGxDeFix/LokxEtjOjvu5DQFu8=
X-Gm-Gg: AZFdTZc9Ps2XT6xT1V0ToCu4mgC339CFQkELnLsQC2rIf3+n5D2DtVzE07/8o9/W/zp
	3uJUqmY5lbtNNPf0rfgUfmkquaIykdZG0vvPduPMHEePZlcvjvttKjLN8rWGe2nyMrSAUSyCWN2
	DEO2GxL0AjbJ9GbBWyecTUO7ZoXw3KR21QzdMfNx3xYzHJKSkH6+6xxNyMWeLCxW5yoGs3FBjYC
	6uRdVY/0dAJqAQkXqY1R+aJtvRUJm3KqY9XKakZtfOm5ShtBlsZGdB5hQmGgAVJ/YJN1wAYbX6V
	jeRaVIkrV/Awe6L5XWqveZ5Et2vBbEO/YcRXBLesrs8MCREgTFUdPRk1YTB6Mmjdl+LM5dnQKe5
	KC7EbBp08YSFH70Rmc1aO2XGprZflFujh9OiN3thUthUq2fziozPZR9SB3I82pSduXABFrAUtlz
	Hu3MTl0X7OUJ8U/eQGnaeJjPTMHUC7i2Gd8Q7KdlGQZhpGHWvi7bn9xigXNtvMIHa0+gQmH5gTg
	HzndpFvsXXDBHNKPpBhjgF7KdHFLQD5uHIRETLE+mzzZpGcXsJDMVR/hczd1YVirI2Ze5WzcdN0
	73yt/5Wh8DEFb3CYum8VoEB0aKFFwsgm7CEizHa06GdRe3hYZNIEZeigc0Zyy2Qp
X-Received: by 2002:a17:903:2ec4:b0:2f1:8fcd:80e5 with SMTP id d9443c01a7336-2f4573d12b7mr11640925ad.27.1796883204144;
        Wed, 09 Dec 2026 22:13:24 -0800 (PST)
Received: from amasharm-thinkpadp16vgen1.rmtin.csb ([2401:4900:1c8e:fc21:eba4:83f7:c94d:530f])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c5819sm31199645ad.31.2026.12.09.22.13.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 22:13:23 -0800 (PST)
From: Aman Sharma <amanrsdev@gmail.com>
To: netdev@vger.kernel.org
Cc: stephen@networkplumber.org,
	dsahern@kernel.org,
	amasharm@redhat.com,
	Aman Sharma <amanrsdev@gmail.com>
Subject: [PATCH iproute2 v2] ip-route.8: document showdump command
Date: Thu, 10 Dec 2026 11:42:38 +0530
Message-ID: <20261210061238.986293-1-amanrsdev@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The 'ip route showdump' command is listed in the help output but is not
documented in the man page. Document it alongside 'ip route save' and
'ip route restore' in the SYNOPSIS, DESCRIPTION and EXAMPLES sections.

Also note that device indexes in the stream are resolved against the
current system, which is why an interface that no longer exists is
displayed as ifNUMBER rather than by name.

Signed-off-by: Aman Sharma <amanrsdev@gmail.com>
---
v2:
  - Resend: v1 was sent with a bare "[PATCH]" subject prefix and so was
    not tagged for the iproute2 tree. No review comments were received.
  - Reworded the description to match the wording of the adjacent
    "ip route save" and "ip route restore" entries.
  - Documented that device indexes are resolved against the current
    system, so a stale index is shown as ifNUMBER.
  - Moved the usage example into the EXAMPLES section, where this page
    keeps its examples.

 man/man8/ip-route.8.in | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/man/man8/ip-route.8.in b/man/man8/ip-route.8.in
index 1e6042c..b00f826 100644
--- a/man/man8/ip-route.8.in
+++ b/man/man8/ip-route.8.in
@@ -26,6 +26,9 @@ ip-route \- routing table management
 .ti -8
 .BR "ip route restore"
 
+.ti -8
+.BR "ip route showdump"
+
 .ti -8
 .B  ip route get
 .I ROUTE_GET_FLAGS
@@ -1457,6 +1460,23 @@ routes are left unchanged. Any routes specified in the data stream that
 already exist in the table will be ignored.
 .RE
 
+.TP
+ip route showdump
+display routing table information from stdin
+.RS
+This command expects to read a data stream as returned from
+.BR "ip route save" ,
+and prints the routes it contains in the same format as
+.BR "ip route show" ,
+without modifying the kernel routing table. It is useful to inspect a
+saved dump before restoring it with
+.BR "ip route restore" .
+.sp
+Device indexes in the stream are resolved against the current system, so
+an interface that no longer exists is displayed as
+.BI if NUMBER .
+.RE
+
 .SH NOTES
 Starting with Linux kernel version 3.6, there is no routing cache for IPv4
 anymore. Hence
@@ -1515,6 +1535,13 @@ ip route add 10.1.1.0/30 nhid 10
 .RS 4
 Adds an ipv4 route using nexthop object with id 10.
 .RE
+.PP
+ip route showdump < routes.dump
+.RS 4
+Displays the routes contained in a dump file previously created with
+.BR "ip route save" ,
+without altering the kernel routing table.
+.RE
 .SH SEE ALSO
 .br
 .BR ip (8)
-- 
2.56.1

