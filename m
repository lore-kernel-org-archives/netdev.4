Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796061430;
	b=YkafsoYeua/DzIqFWSOkdBnf4WH5dwnKBBFcBxfIUxdlacKY3m/Bd8eWOT94MazMeFnH
	 otnY5/jDnm7+1+KFBLFI4APkhsxYbshf8TiznfNtxrkuRGIx9aX8bQwXNvzxdeBhAfmYJ
	 r7KKs8N/dwAfa3twfy0H+mPf38gziAynXhrD+xls7ZGeymoEebJUseWXFN6QE7p0nJXq6
	 b1P8/d+W92bRJGRQxui4UglBwWn8QIPFSF6rWusqWfY261p3xOvM0KiyNc5mmv1km66YA
	 AC+OWhEE01LguYV0qwTv35LxnNhm2sJn5sZbyWkBmjt5HZTI7cLIj4cAH6NiFvdDEjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796061430;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=21WXLSYx3i4LqDq5V3DaRpu8PqPPiAtKPvTcXUKuRFM=;
	b=m/9XjJjRlN/8xkbtv3c/oTZmGe4vTT0XZbM8FpJYx4tYdje0ebH0yoo3t9RRbJi4oUnj
	 fMt1wRLPmp1i3gZ7XTVNt8nED87HY9PXo25fnZDuHz6ZWz5t4UTf6ks7xXL+36KS6bi8M
	 8oUIsxzRShDtWPB6o/KjAok/xCeuJMpWzhx5Ms1T94NxB/FQvzb7uFE+gllZkE2LuGDFh
	 EoP1X5jtC8duyFESyBywJPzYrBdOE1VsxsVA8Wsyi1g+JPEMG74ae9L4BeUBFdMFG/NP8
	 pOQ0YyK1ydmzK1Fbmj7ayS03H0r+sG9ymSBcytIvegsk5xAL+JnDHVbJNemOGZvgZQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Azikf2HT;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DA1E606A327
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 17:57:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DA1E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Azikf2HT
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f04ad2c46dso65084465ad.2
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 09:57:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796061429; x=1796666229; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=21WXLSYx3i4LqDq5V3DaRpu8PqPPiAtKPvTcXUKuRFM=;
        b=Azikf2HTrrRO9+1mEKoMqMZ/3OUd72h4QkTZffz1R2xqNyhDeTcJacnoJr9RXzSD8m
         jQ0UmKLeqUaMD9szn6x2h9c+jshq5OCZcmluXDl5f91saxcggH9qnfzIlzGl5dh/0MnK
         NjqlG5obXbRl3pu0ETfuVmbI5bakFqGy9zbBkLxhE76NA7STG+Ew7cVrCE0zz+KHsSSy
         X60H2XATaYODj/BdeaPw+QOyC5okmapvbW7B3i9zkUNt9d6VJpAHySTEXUKFwXzmWuwa
         nHbGf+/qeLSiEAhZi2MwBY55b/JXUuvz+Wjlo3IZPmGER3YjdRkiuiP5GePvlN1LuLhZ
         356g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796061429; x=1796666229;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=21WXLSYx3i4LqDq5V3DaRpu8PqPPiAtKPvTcXUKuRFM=;
        b=0KmXL1XfJNOXdCnDKTh3mBl2lWQ9lLXXntLlipcp58AMzUCKwUZT+IY6U8BYR+VMM8
         Ry9WplX0E/35yxerDYdD4QmSXXY94NkQeeaXRyLAq/jEDyCQOrN34zO7lk6vbCIRvJ4E
         HhOgAZP+yuDG9/tX7FwDwOro6IfAtmHKk46KIdCce/ttDp8DEtfDvfMPdz3ItievN4wA
         df9fIdrvcgDiK31Hp2ZEo2jpi6lVpx9WBBDCzBbvBd8CfpNzNFW0eWoDl3QffzUNPUub
         d+pcO8bb6+pYd/NC/2oBkPx+SbJLl9JDY3u44TTAozBUiOnRHjQU546vSRDh9h1LS61h
         LGpg==
X-Gm-Message-State: APuU4Z937tGRNuXYpf/A9ODcTrTDdySyA7pTF7bEQr1FribSCrHVwNDI
	m/UR6IJ1Jd+H1gTwJ+PpAkW5viopQbKxGMP8hrcLzmIEP2i63VHuh8Gm3YXB6StUU2x+S9WYnG3
	q6g9qw04=
X-Gm-Gg: AZFdTZfyFhPYadzgSuMke79YeUdl3W7zyxo8wI4pZqX2QMF5Vd8Ivh022K6aIt/BEtD
	+2EAu2H3LdeF70a3kZqTHj+HN4K8HEL9Wdls3j3QOxXFwLqndGt+h7Oeg8WOEU+XuEvpNaROCC+
	maXexaeAAzojyE88S+e9rJr5IwKojkjKkqL9dYnhhkM8d83ERX9EDtp0L++NVAE6FZAZoox3S9T
	xYyc9j5739114wH2j/QycwQif1XH4KqsPFBGxbtTI8naLwLXYZIvHUANtQTvPxIDTm9vTN46jyY
	WdUfa0sjOmg4bvP5wIy6tsq5T6qyV9CAJCpChm7yZMfA5Fjk+Kwo5+gxcBAaiQ9U2RBaC8NhhGD
	fmZ+AycQKqjV5GgeUDCv7DlaGB80pNCtmH1WAuTJOCyyqBqo/nd1i0HUSFuT6zqE5UmwCkzcYI8
	Q4y3bvyfJ3P1qkJP/XICEndaphMK0X1ujDNHVA4j05/IcGGLTfbizZaFREa26xN56E3fxmt2QOd
	B9u5ysb8pWGjoPCppZ32Jfxkx2F/liU6ToMSAIgeKr07cU+omu2/Qspk+OgG/dqe76mc7HuK4kT
	cV7+aaxeci4dY4tsFwQwMZB5iBDm0PpZvY2aQTAsNF0d4R/xzS1ScS0E0x7/tg7xBA6t
X-Received: by 2002:a17:902:db08:b0:2ed:790:b8f8 with SMTP id d9443c01a7336-2f03ef5a24fmr379321635ad.2.1796061428981;
        Mon, 30 Nov 2026 09:57:08 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0f5a31dcasm72384895ad.66.2026.11.30.09.57.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:57:08 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	jhs@mojatatu.com,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2-next v2 2/3] configure: remove dead ipset compat block and IP_CONFIG_SETNS
Date: Mon, 30 Nov 2026 09:57:04 -0800
Message-ID: <20261130175706.336492-2-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130175706.336492-1-stephen@networkplumber.org>
References: <20261130175706.336492-1-stephen@networkplumber.org>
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

check_ipset() had a fallback guarded by #ifndef IP_SET_INVALID. No
released header has ever defined that macro; ip_set.h spells it
IPSET_INVALID_ID. The guard therefore always fired, defining
IPSET_DIM_MAX as 3 where the header says 6 and ip_set_id_t as unsigned
short where it is __u16. The test only kept working because ip_set.h is
included first and defines both itself.

check_setns() also wrote IP_CONFIG_SETNS, which no makefile reads. The
-DHAVE_SETNS on the next line is what gates the fallback in
include/namespace.h.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 configure | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/configure b/configure
index d81a6a81..ef155ab3 100755
--- a/configure
+++ b/configure
@@ -84,7 +84,6 @@ int main(int argc, char **argv)
 }
 EOF
     if $CC -I$INCLUDE -o $TMPDIR/setnstest $TMPDIR/setnstest.c >/dev/null 2>&1; then
-	echo "IP_CONFIG_SETNS:=y" >>$CONFIG
 	echo "yes"
 	echo "CFLAGS += -DHAVE_SETNS" >>$CONFIG
     else
@@ -121,10 +120,6 @@ check_ipset()
 {
     cat >$TMPDIR/ipsettest.c <<EOF
 #include <linux/netfilter/ipset/ip_set.h>
-#ifndef IP_SET_INVALID
-#define IPSET_DIM_MAX 3
-typedef unsigned short ip_set_id_t;
-#endif
 #include <linux/netfilter/xt_set.h>
 
 struct xt_set_info info;
-- 
2.53.0

