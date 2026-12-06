Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796593557;
	b=E2AMvrkmoWK1AJcHeBa2io1dX8YbIu0JukPJHJN5gUQE6Grg25XIogc0WfLoVW3lpFsJ
	 DjYYaME5HPL6VT7vHnVs1ALLOCJ4XNJEB7TLhQCaK0NV6vtOarFxHLovahDTtxAflsQCF
	 DFknuN5l0eUJvmunvZuRnSb26rF3iry4sH3mld6CHZnuPWEcKDbSbj/8H/kp4hUAe0NvC
	 Yx22dCnGXTBnRtl/2jN3kJ3RY342Krl19g9AIhr8bCi/rMbwv28mC1CsFhSjkI915nEDC
	 VEOUtQFJlblsdI7Aj3Yef3DBdQpE4e41lBzo1FJyRmGgLEJlA5LAx1DY3heVjDxyOpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796593557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=JCX0CL6jTpNp3zxcdvSoy5roglXhK0slFgI1+UyO/4I=;
	b=hs8nboUSliDwQ1Gnfdzj2G2AO5LIavQmYdqe+vof4lAuFUyD+ZCo9m+AUu23hVilx6EC
	 76m79bprwveuh/qBtQSvRqNRKlQW6JiMSY2PWyXwjQD2FSBn/HZ7AGbdAwZgw7+hP+4Hf
	 727rbhxGj3Y1kvKa49yWV4L3DASWU9jIxf1VLHNx0i15HQHDfXAYEO4dclUvWA8jM+e4m
	 heanUmf07yI53e5wyw3EUb6byGvLtayEA2YzRHbMe2YlVYqXRA6ZkUhaR7HqNJf2/S0Pv
	 NMXeSQqRjyJXr6WOnWdThFIeyO+T8KmzjHkKnmxU5/5atN2Hnln9qM4rC4vFWXpkReQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=S2Cbbdra;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D76C606A31F
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 21:45:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D76C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=S2Cbbdra
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b54096b2d0so1814086a91.1
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 13:45:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796593556; x=1797198356; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JCX0CL6jTpNp3zxcdvSoy5roglXhK0slFgI1+UyO/4I=;
        b=S2CbbdraHZ+z++jhBiipFHeQ3FnG+7xWneMJteCTsjF4HeisKvsasHdcIQt1z6S0mJ
         hHNDUzAT+sspeCBp4V99k/feOydUYMsgsDG6q3NFlimQ3qKx6dBU4QKXs83kWtZuq3Ql
         kq6HUhD+PLALGrHl4hjmzALJ4GjIDZKYfAjeZMvOFNiWZ5T5ueRGKELNQcPAzpRU5TZu
         KMV2Wl1uchGXFARyIubtTWd+wzUQo3dx6AhErv3W231xEH0RHvHIo6WuAAWJLwyOUI0Y
         7jo8F2T4pPVE1u12FvxKIJUUe5fxyd43JffMJNyb6S8fwEx+HtwvmthFx0e7Ts2ZrnGi
         ATJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796593556; x=1797198356;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JCX0CL6jTpNp3zxcdvSoy5roglXhK0slFgI1+UyO/4I=;
        b=DT/ftZVx3T5DNgTaM8/M5LlnyZlBio8447KEtqMPaS9a8BQogAld8uwIPEAZpArJRn
         Cm2PLwU5tDAKjmgRp7lOMDlHKHDlLb7xB5K11T3SsRYcltRUOj6eJbhCdKU2KRDjgr0B
         3JW+ndNcDYLLumJZsDflAjxln4iTsnbQchadu4zUGzKXnoUNsny3NHU4nRJSSCOl05HH
         Ftwq1Nat7gpjpEK9C5INwI5epMVJHgWyGXjjp4TIjYnasWMrCqFvBt8ZTLl+JWEmPMkr
         QS1McdK2uZc0ijf21/5EW33RVwxItqAV+KX3v4TVLozOqF8alGMEZQGhdfJ6TWWi5rtO
         JArw==
X-Gm-Message-State: AB4q+uG23JWD19QchJD5lfc+sHQNjgTz1djMHLvepSEpeC9n8XYxxeu0
	MhpjtvYzmThUeLORGVT1vPZfX+JV509Qb1wnoBbKXnqfJhQIf7k5IPuQC6YqjoJ1d6b54EG/rjd
	EPVDj3YM=
X-Gm-Gg: AZFdTZfwFY3idLn3Y9KlQuYh6oVuOXtXwhHvMpX8TGiDkJavGsouZ1rHRH64Y/8Sd3t
	QTWuZ7gbxI+kXGBs4BQbvX7e/Ck9Xs3WSbj7FwOqQp43FMjrooguewOYUB1/dypmbxIVva4DWXn
	kIS7FadBYAnNE5H6zJCy1qkrTlhquNOpLHHGk3iMl6JWr+aUDfObIl2SO2x1vY8Ie4XNpdKVxi6
	XnGmmImuLYTJ3l6UAHLnbQyRxombh+rYn+mSX25bQS4bYTeUFHfwxTLGRlqzYhvdUoPtUzXauyy
	ionkT6MDIwq2y8W0iqzg6qC9iBvkt0U/fYNwYzj2k9iHdu0qNYXcvreFyIz9cWDbCaMx/rIGBSV
	dGPlBnQ95tL7q4sOFJywWUpnqKM6cPR4PKcbwqsbmv24GSXYKJOpE+Za4oltpI9mLvSofj9FahJ
	nhGcX8gkgoBf8kEhcZPBLGtOM4P8r6FsZILvSXNjM2v3IBqTzkbyubOaya/day6kwlRSUVkREvS
	D7rNH3bVQe7i0eCpMFOH2iVpF4AN80Xy9bMfQ0SL3suVSSkZVLTGKVFZ5ZdnR22bJN9/Nv7rp9J
	hqlNuLatUpIWsQnZYNE18aG61MfouVHIFP+zl95fqMkgckKmq482rJgIEWAqXgybgBNBgg==
X-Received: by 2002:a17:90b:580b:b0:3ac:95d7:2fa5 with SMTP id 98e67ed59e1d1-3b5e0695f7emr8166248a91.44.1796593556379;
        Sun, 06 Dec 2026 13:45:56 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de0b61e1e5sm4607511b3a.0.2026.12.06.13.45.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:45:55 -0800 (PST)
Date: Sun, 6 Dec 2026 13:45:52 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Niklas =?UTF-8?B?SGFtYsO8Y2hlbg==?= <mail@nh2.me>
Cc: netdev@vger.kernel.org
Subject: Re: [PATCH iproute2] ip route: show locked metrics in JSON output
Message-ID: <20261206134552.54f24fc1@phoenix.local>
In-Reply-To: <e51759a6-0ce3-42f4-a7ce-cef961cb83bd@nh2.me>
References: <e51759a6-0ce3-42f4-a7ce-cef961cb83bd@nh2.me>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Sun, 6 Dec 2026 13:19:48 +0100
Niklas Hamb=C3=BCchen <mail@nh2.me> wrote:

> The text output marks a locked route metric with "lock", e.g.
> "rto_min lock 10ms", but the JSON output omits the lock flag, so a
> locked and an unlocked metric print the same JSON:
>=20
>     # ip route add 198.51.100.2/32 dev dummy0 rto_min 10ms
>=20
>     # ip route show 198.51.100.2/32 dev dummy0
>     198.51.100.2 scope link rto_min lock 10ms
>=20
>     # ip -j route show 198.51.100.2/32 dev dummy0
>     [{"dst":"198.51.100.2","scope":"link","flags":[],"metrics":[{"rto_min=
":10}]}]
>=20
> The lock flag matters: for example, the kernel uses a route's rto_min
> only if it is locked (tcp_rto_min()).
>=20
> Add a "lock" array listing the locked metrics to the metrics object:
>=20
>     "metrics":[{"rto_min":10,"lock":["rto_min"]}]
>=20
> Found with AI coding agent Claude Code while fiddling around with=20
> routes, noticing the JSON output lacks info.
>=20
> Tested in a QEMU VM with an unmodified 6.18.60 kernel, with one locked
> route (from "ip route add ... rto_min 10ms") and one unlocked route
> (from systemd-networkd). Without this patch, both print
> "metrics":[{"rto_min":10}]; with it, only the locked one additionally
> has "lock":["rto_min"]. The text output is unchanged.
> The iproute2 testsuite passes, but no test covers route metrics.
>=20
> Note this is a 100% LLM drive-by contribution.
> I have currently no clue about the iproute code.
> Nor am I currently using it; it just seemed wrong not to report
> this JSON vs text output mismatch I found by accident.
> Originally I just wanted to file a bug, but netdev doesn't seem to
> have a real bug tracker and only a patch mailing list,
> so consider this my bug report with some added line noise.
> If you want the LLM code, go for it, otherwise ignore it
> and take only the report.
> I don't currently have time for iterating on this patch and so on,
> so feel free to e.g. change this patch to your liking
> without my involvement.
>=20
> Fixes: 663c3cb23103 ("iproute: implement JSON and color output")
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Niklas Hamb=C3=BCchen <mail@nh2.me>

Good observation, the JSON output should include this but tacking
on an additional print of the locked attributes is not the right way to dis=
play it.
The locked bit should be included in existing list of attributes.

How about something like this:
diff --git a/ip/iproute.c b/ip/iproute.c
index 067569c2..67354654 100644
--- a/ip/iproute.c
+++ b/ip/iproute.c
@@ -366,7 +366,7 @@ static int filter_nlmsg(struct nlmsghdr *n, struct rtat=
tr **tb, int host_len)
 	return 1;
 }
=20
-static void print_rtax_features(FILE *fp, unsigned int features)
+static void print_rtax_features(unsigned int features)
 {
 	unsigned int of =3D features;
=20
@@ -618,11 +618,22 @@ static void print_rta_via(FILE *fp, const struct rtat=
tr *rta)
 	}
 }
=20
-static void print_rta_metrics(FILE *fp, const struct rtattr *rta)
+static const char *rtax_name(unsigned int i)
+{
+	static char buf[16];
+
+	if (i < ARRAY_SIZE(mx_names) && mx_names[i])
+		return mx_names[i];
+
+	snprintf(buf, sizeof(buf),
+		 is_json_context() ? "metric_%u" : "metric %u", i);
+	return buf;
+}
+
+static void print_rta_metrics(const struct rtattr *rta)
 {
 	struct rtattr *mxrta[RTAX_MAX+1];
-	unsigned int mxlock =3D 0;
-	int i;
+	__u32 mxlock =3D 0;
=20
 	open_json_array(PRINT_JSON, "metrics");
 	open_json_object(NULL);
@@ -632,10 +643,13 @@ static void print_rta_metrics(FILE *fp, const struct =
rtattr *rta)
 	if (mxrta[RTAX_LOCK])
 		mxlock =3D rta_getattr_u32(mxrta[RTAX_LOCK]);
=20
-	for (i =3D 2; i <=3D RTAX_MAX; i++) {
+	for (unsigned int i =3D 2; i <=3D RTAX_MAX; i++) {
+		const char *name;
 		__u32 val =3D 0U;
+		bool locked =3D mxlock & (1u << i);
+		SPRINT_BUF(b1);
=20
-		if (mxrta[i] =3D=3D NULL && !(mxlock & (1 << i)))
+		if (mxrta[i] =3D=3D NULL && !locked)
 			continue;
=20
 		if (mxrta[i] !=3D NULL && i !=3D RTAX_CC_ALGO)
@@ -644,22 +658,17 @@ static void print_rta_metrics(FILE *fp, const struct =
rtattr *rta)
 		if (i =3D=3D RTAX_HOPLIMIT && (int)val =3D=3D -1)
 			continue;
=20
-		if (!is_json_context()) {
-			if (i < sizeof(mx_names)/sizeof(char *) && mx_names[i])
-				fprintf(fp, "%s ", mx_names[i]);
-			else
-				fprintf(fp, "metric %d ", i);
-
-			if (mxlock & (1<<i))
-				fprintf(fp, "lock ");
-		}
+		name =3D rtax_name(i);
+		open_json_object(name);
+		print_string(PRINT_FP, NULL, "%s ", name);
+		print_bool_opt(PRINT_ANY, "lock", locked, locked);
=20
 		switch (i) {
 		case RTAX_FEATURES:
-			print_rtax_features(fp, val);
+			print_rtax_features(val);
 			break;
 		default:
-			print_uint(PRINT_ANY, mx_names[i], "%u ", val);
+			print_uint(PRINT_ANY, "value", "%u ", val);
 			break;
=20
 		case RTAX_RTT:
@@ -670,21 +679,15 @@ static void print_rta_metrics(FILE *fp, const struct =
rtattr *rta)
 			else if (i =3D=3D RTAX_RTTVAR)
 				val /=3D 4;
=20
-			if (is_json_context())
-				print_uint(PRINT_JSON, mx_names[i],
-					   NULL, val);
-			else {
-				if (val >=3D 1000)
-					fprintf(fp, "%gs ", val/1e3);
-				else
-					fprintf(fp, "%ums ", val);
-			}
+			print_uint(PRINT_JSON, "value", NULL, val);
+			print_string(PRINT_FP, NULL, "%s ",
+				     sprint_time64((__s64)val * NSEC_PER_MSEC, b1));
 			break;
 		case RTAX_CC_ALGO:
-			print_string(PRINT_ANY, "congestion",
-				     "%s ", rta_getattr_str(mxrta[i]));
+			print_string(PRINT_ANY, "value", "%s ", rta_getattr_str(mxrta[i]));
 			break;
 		}
+		close_json_object();
 	}
=20
 	close_json_object();
@@ -979,7 +982,7 @@ int print_route(struct nlmsghdr *n, void *arg)
 	}
=20
 	if (tb[RTA_METRICS])
-		print_rta_metrics(fp, tb[RTA_METRICS]);
+		print_rta_metrics(tb[RTA_METRICS]);
=20
 	if (tb[RTA_IIF] && filter.iifmask !=3D -1)
 		print_rta_ifidx(fp, rta_getattr_u32(tb[RTA_IIF]), "iif");
