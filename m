Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797883833;
	b=36aMMub+FgAV58is5b6NUgTaw6rLosb02bahw622x0TIE4bRSGcq2IfNUhvHwWYxFAol
	 NM7VQXYNQQAWZ45AyqJKtx12JZPUlOqkyPqyCf16pqK4lGYjGfn4fRR4IK5EItKtSvMIk
	 4Cto+ro9q7iZiITCLaUALXhLWKyphBDjXfBaYjQ/ROlggMlS4dnHQ1YDwhf8h0TYWdUB/
	 QlvL5KhrRqVvc3lpi1Lx3RhWk77ZcdBYCLX2LHqqKLvXstwya/LmZx53NbrBh51/ub8mr
	 79i4rTk8NrbdgPnEvZuZ9Fm23V3NkXWUAOdJGHiDgzZFIK0MOVgzP06rOjR20n0ilDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797883833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IZZ1+UrWyWQW3KzrGzzrIrCKo5IWSJjs8BWv3M7uhaY=;
	b=ujG8ylLBMuQH1adELweHI6M3NiVJuJxwI/yJsX6uT96aU4r2X5qrlWF9mgX0Y9/oZfRR
	 KHbmGAeiJAhlf/YrqKpgku6UEXGyGrRl45ij5V9sDaB4Bnw8oC3RD+BsNpcymhf6/z6ua
	 a3SOZ8KXZkJEovBNuSfiyYBcW3MkSuFng+fJF0nUqtPvawibbQyyZ/TdaJZHQQ+6+DrDs
	 TuXhp9pq4TytcwjOODRkyeq1D/+boHigDV4ERAdRLBriiuakO1v8H5iXRvP3z6+dkCb1N
	 ReiMyyseUuklYnpZ0oVG4f80sxcVBAWCNeD45YTHfpIOvvkdY45Cs6dRUopca/PB4Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=aLYmRaJJ;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2033606A334
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 20:10:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2033606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=aLYmRaJJ
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f715bcb8fcso943675ad.0
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 12:10:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797883832; x=1798488632; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IZZ1+UrWyWQW3KzrGzzrIrCKo5IWSJjs8BWv3M7uhaY=;
        b=aLYmRaJJaIN8MSrvIdJwr2r8hNVIYuZPXxCuQTxM1hwsMaJ+WwkjiTAUMZd5OuCSiY
         mTZdd3gVN+oAQBUTpjWJgXsIE8cuNpvIcXdfdMgwAKXl99kTNXnmOHldI8fmIEze5nso
         PQbee+2qxvl7hUngZuVev/mq2b08IDn5HVd+VgWZjvuViQBl3uTzAxycO07ftj4reMmd
         qB6Ff3bdYAyHl1+FHEVKBKcKyY6p4c/LVFHUh9aD03IMEzJMVZiPxYQmtSgoBN2SM7FE
         l8kNIoVEwPEpHuSBcbZiYS2W3ie3qmRdDC1zlck680JXz5OAXi4Bj1feRaKgQ4gRslmr
         TENA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797883832; x=1798488632;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IZZ1+UrWyWQW3KzrGzzrIrCKo5IWSJjs8BWv3M7uhaY=;
        b=fv97U+gwTcAN2jk3NrkmIVcZ5/QZcZqtfmZOmy2h5NsDe0k1ualPsEHsuan+6+XpRm
         O2eJM0ikv1C4PT9/M/y91VY6qaWBTsO+trKklq/04YYddcdw3ND+wqKJlfYJhOVmfBZ8
         9vzcpHZCCFKrRA9jHalURsGJ/IOV9p7E6mD0MEV1QX24o38hEcPTpbJjiS/h62/LiigC
         wsxUIwlOUqJ1hen14Sr9YMh/9/YhH1BLOOOhv6+vpJiij3D8Laf9hiLfKIP7lKOVDKK4
         ZvqWOKz9U4eLCwDaRb9HeQZSBBZkS4RcSW+tfQmBMXUzbWLqVvUxSuQLKj8kYagpYQIt
         M13Q==
X-Gm-Message-State: AB4q+uF4LFQSXofDRVcmON5idorm23DWCiTjZB1axxTmztiLEShhTUjn
	/3IcfbQUzgCpq6wRO2jDwnQLeO5rQFd1DzIMjH0Y9GJC1f0fnIrTzGe60AY7DUQBQiDTvKe6k71
	MSi2u+Ts=
X-Gm-Gg: AZFdTZdWVvWl7jSwdSk56udKqRSl0+srKYFt3qheDm8wdtCjW8E7vOYqDh7TmuuUVkk
	fJDekEKLQSQC+9Rol9LmDbLwEAE2gYgVcaY2cLXK07kLSr5lsZ70RDddrY7778x0b12mmf/9yfT
	+ccPos1I4wNz+qdZdhe1ecXG40EFZnvAvqwvID/sADUG6l+lVTN2huo1ZpAy8v/8zwFB9EpceUb
	3cfKieKjopsn3zCVrSEGRT9xlKnzqmzxW3wuSEgWX9C4QYCH2FZc8qs0xDlsBaawfxwmeEQab0z
	YeUJB62d+ZroAzSgLKYlt8CFWswxx9mut5fPukmn4Dj2Fb/c5dm3ARfvqaPjey+X18IvkWVMmj8
	CyOGJxKsyq7bWVp+XjLsoobdMESU1E6IK3YwzLBbqy9BGLxxfOQnvqc7c+JeDZSD+1/j/GyOhZ3
	hIg51WMJKeKWNtKkL0STALTUy6nyd4JMq3khEpRxUFPmA/V+qPWgnNQh5OOdBo6P3JKIb0UVje6
	t5J9UUifT5+LlEt9gBfQwExvwYepWJ/Q80WsAtyXWr+yRqpWeHKpklfggcQE2y2COrlxkjjZ/Rc
	MxZAemUlwMxet8Yz5i+UVL/8+Ihm4gz7XJYTibUKkYWeYICVq6y83VRYxsJPG8c/AKvx3ALuDwO
	ydwfV5RHvTDE3kw==
X-Received: by 2002:a17:903:41c8:b0:2f0:6576:2817 with SMTP id d9443c01a7336-2f58ccdfd9fmr69139255ad.54.1797883831128;
        Mon, 21 Dec 2026 12:10:31 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f75509fb9bsm18834235ad.34.2026.12.21.12.10.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 12:10:30 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2 7/7] man: ip.8: sync the synopsis with the parser
Date: Mon, 21 Dec 2026 12:09:20 -0800
Message-ID: <20261221201021.409664-8-stephen@networkplumber.org>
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

The OBJECT list omitted stats, which has its own manual page. The
OPTIONS list omitted -M, -force, -batch, -echo and -help, showed the
-rcvbuf size as optional although the parser calls missarg() without
it, and listed only three of the five families read_family() accepts.

The -batch description claimed standard input is read when the
filename is omitted; a missing filename is an error, and standard
input is selected by passing - as the name.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 man/man8/ip.8 | 31 +++++++++++++++++++++++++------
 1 file changed, 25 insertions(+), 6 deletions(-)

diff --git a/man/man8/ip.8 b/man/man8/ip.8
index fdae57c5..685b43f8 100644
--- a/man/man8/ip.8
+++ b/man/man8/ip.8
@@ -23,27 +23,30 @@ ip \- show / manipulate routing, network devices, interfaces and tunnels
  l2tp " | " link " | " macsec " | " maddress " | " monitor " | " mptcp " | "\
  mroute " | " mrule " | " neighbor " | " neighbour " | " netconf " | "\
  netns " | " nexthop " | " ntable " | " ntbl " | " route " | " rule " | "\
- sr " | " tap " | " tcpmetrics " | " token " | " tunnel " | " tuntap " | "\
+ sr " | " stats " | " tap " | " tcpmetrics " | " token " | " tunnel " | "\
+ tuntap " | "\
  vrf " | " xfrm " }"
 .sp
 
 .ti -8
 .IR OPTIONS " := { "
 \fB\-V\fR[\fIersion\fR] |
+\fB\-he\fR[\fIlp\fR] |
 \fB\-h\fR[\fIuman-readable\fR] |
 \fB\-s\fR[\fItatistics\fR] |
 \fB\-d\fR[\fIetails\fR] |
 \fB\-r\fR[\fIesolve\fR] |
 \fB\-iec\fR |
 \fB\-f\fR[\fIamily\fR] {
-.BR inet " | " inet6 " | " link " } | "
+.BR inet " | " inet6 " | " mpls " | " bridge " | " link " } | "
 \fB-4\fR |
 \fB-6\fR |
+\fB-M\fR |
 \fB-B\fR |
 \fB-0\fR |
 \fB-l\fR[\fIoops\fR] { \fBmaximum-addr-flush-attempts\fR } |
 \fB\-o\fR[\fIneline\fR] |
-\fB\-rc\fR[\fIvbuf\fR] [\fBsize\fR] |
+\fB\-rc\fR[\fIvbuf\fR] \fIsize\fR |
 \fB\-t\fR[\fIimestamp\fR] |
 \fB\-ts\fR[\fIhort\fR] |
 \fB\-n\fR[\fIetns\fR] name |
@@ -51,8 +54,11 @@ ip \- show / manipulate routing, network devices, interfaces and tunnels
 \fB\-a\fR[\fIll\fR] |
 \fB\-c\fR[\fIolor\fR] |
 \fB\-br\fR[\fIief\fR] |
-\fB\-j\fR[son\fR] |
-\fB\-p\fR[retty\fR] }
+\fB\-j\fR[\fIson\fR] |
+\fB\-p\fR[\fIretty\fR] |
+\fB\-force\fR |
+\fB\-b\fR[\fIatch\fR] \fIfilename\fR |
+\fB\-echo\fR }
 
 .SH OPTIONS
 
@@ -62,13 +68,26 @@ Print the version of the
 .B ip
 utility and exit.
 
+.TP
+.BR "\-he" , " \-help"
+Print usage and exit. Note that
+.B \-h
+selects
+.B \-human-readable
+instead, so the shortest form of this option is
+.BR \-he .
+
 .TP
 .BR "\-h", " \-human", " \-human-readable"
 output statistics with human readable values followed by suffix.
 
 .TP
 .BR "\-b", " \-batch " <FILENAME>
-Read commands from provided file or standard input and invoke them.
+Read commands from provided file and invoke them. Use
+.B \-
+as
+.I FILENAME
+to read from standard input.
 First failure will cause termination of ip.
 
 .TP
-- 
2.53.0

