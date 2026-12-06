Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796576918;
	b=CXRkdYJ5bvs0rxQBKamRkKEa8oxfFd+Mdq7ShP3rsXxXv/H51n4kVB5uDDpW1FY3RvqO
	 QvppWI4EPSeSp7yMefZeTKQIHDCIjdbON2b/x7JlaKv6g5MUKoY9BOSc/61sKsohBGfKa
	 haRgP4DXeH2EeOgfFUcADzl2Dry1hCOVwrWPv0wh+WCl064CmGShIoc6Pw/qnZlbYA5Q0
	 hKo7magsGdV+HScOYZ3Iyy+3l8JlcC1XyRL7XvDD93ObB/OfQfxKx93Wn9zUiznCtcpIY
	 LPHLazU+eQZJJy1ceMKOFfZ3n/5m1q8baSa4N0MJJ1l29732zlQALg03OIDI0iL7IwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796576918;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=2i5+fAtt1TlfpN9WRVJ3TlnB6/IMh8xnBvlbwKvnyDw=;
	b=N7ldlgJjrDkNNimNU+AHzHnZtEBOjVverstywoq6Y97Iz5QY+OFRChfjcfNV5CO4cdEw
	 CXBGHHRoerNZE9L+rOEz9Iu5af9PbsCQy0UW9QLXsLsHsvMrqOqsyHC8b99tc+KGtbHTb
	 RP/clEVbqva47YKxv1EJsEIR9l9mKzUt6ZWwBdqWeXhJAeQT0FRBweXg2eZ4m+DaUNGPd
	 2PH3CEN9m9dmEo/xYU9piqHu/odORdx2FOxAg1HoHrHAnM9PrFTameMRpNQNtP6c5oZ0p
	 W+RH/J51LELy+bzev0jtLhDhoVjulwTRz3/MzOk7IY0LyhjWicTHq0J/wveuwJPvV9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=n+YwrXlQ;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A7EA606A326
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 17:08:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A7EA606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=n+YwrXlQ
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b532f8a51eso1234079a91.1
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 09:08:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796576917; x=1797181717; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2i5+fAtt1TlfpN9WRVJ3TlnB6/IMh8xnBvlbwKvnyDw=;
        b=n+YwrXlQ16c9iurfgXf4QP+657dicFrqNXup6aEUk/337nfeD/+Tzi/EpeJ6cRQDRk
         oJ1R8/3DprF0slL+etMkuzgXAkWcscKve+SjBls6EeCuGhsAkrkBbVl/iZfGaeh4PtQt
         wCXb7dJV3wiAAjkXHB5Udi8hUEy2ZMaQnyV7lbtssF5E68oPofaCVE69t0cFRtSgck2P
         hqlR6x2+9VTr2Uoa0dDV3C5Ys1e/aH56WD2JW1vb3axDhF2r2Xn59Irfhhf67h9/ERE0
         dgtgTWQyJob6NFOTc9n9As2/S2HoiEIZqf8Dx+HXOFfvaM0Abia0yOOqeRxtZmwUQcff
         rwRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796576917; x=1797181717;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2i5+fAtt1TlfpN9WRVJ3TlnB6/IMh8xnBvlbwKvnyDw=;
        b=KYxqVYQ9Tl/zu16NQ2Lv/EF++E7m65x4iJZn0rDsq3F/z0vf/6oGJoyFJ9k6w4YnmG
         6HZyU5c5BdHCZDERxOQZwcxOCqziw1WfD09ZNEC3SONW7iAEIUQbrpKV6H65Q02HAkG9
         8Q/VYKNx0ZR2NgWGRvQuFwBvI2k1ZNuu80Vx0ji+0LpIoIZP6IlNOwqi5OFdj4QoXvO4
         C99m1yTg7mHzKauPVYPbmqxYRSwuxeVrnryZx96HW6QGRDK1nwrinnngaVwSykrnHzWV
         z2nQCrwBB9A0pk+AJRero5EZtDs6OsVIDhg8hzdUvymBoYipH4rcmmvTvpOpmalCO6eD
         xxXA==
X-Gm-Message-State: AB4q+uEt17gL1IK52WwyyzLALggPwwTPrKuk+cHq7MZCDgWJbI6a77DE
	O5yi9AzJFiULVelCd3aWJXT4oXBFvB3bah/yRS/8NdFOI2nKGJ8pHSpveuJeVs19e5TiNfktLC9
	Me4/q/jk=
X-Gm-Gg: AZFdTZfakYQDTqesyPE76IbcnInDfUS5qruOA4MAaRUQs83KBbni8BQNEhjyjBuy3y6
	hi4yxpAATPRN/WRA8Iqqu78aGCuXDuHEx4QP7gs25VehRdjZnLyYTdfcrOZnnC+UFCREEwb1bAJ
	jMJCpqsksbrjsrCxXO36zU8t/tixXgHe8jgAIqdxv7M0Q33NbL7Py++H1sRoG/FWFZbnq9xm9yo
	MXd3KEjzRcowKefQvQO1AcvFIVBXjJqePPX2Kkd/AEvi/vojYjExhNRamSGZ+dVuj6zzugH3b39
	DkSmZsobpNI2pbXvaF+iDVD+oEGQWfWJvMyJJeD2TM0DnAWR1LN5QHDNv73mMReVf6ADDCO+X59
	sxqbpX1nsFgt6GzDdRgRiua8RkeRQXs6vGMgHGoaUOH9Shp9FGHDbnV7yp1rK297ognSFLo2gAP
	/5JGgxXsx5weMNY4NZmcVaoUatO01Dp9u3zV8Y7UfmTqJlcMR09VMwp89HGnxB6Qls8UCj8wisM
	Y91Qu6MYlzx1olqDzcGJPZnQD/UEZyQLimKBTrWzNFd5A/7L3C0egDjzP0JVM5OWDI3MBkod0xO
	d+4YuKbbqyobIa+cyuBFTFNCrEFcI+XUwpE2uoF2YZt2aVjOCRe2rAHP6ELvAHnEANYl
X-Received: by 2002:a17:90b:4f8f:b0:3ac:bfa7:b079 with SMTP id 98e67ed59e1d1-3b5e0537856mr7024300a91.7.1796576917606;
        Sun, 06 Dec 2026 09:08:37 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10d06sm19097908a91.3.2026.12.06.09.08.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 09:08:36 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH 6/6] xtables: drop guards for pre-1.6 libxtables
Date: Sun,  6 Dec 2026 09:08:34 -0800
Message-ID: <20261206170834.2401308-1-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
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

The bundled header carried XTABLES_VERSION_CODE >= 12 guards around
xt_xlate and the xlate members, and em_ipt.c guarded compat_rev on
>= 11. libxtables major has been 12 since 7a0992da ("src: introduce
struct xt_xlate_{mt,tg}_params", July 2016), first released in iptables
1.6.1 in January 2017; major 11 dates to 1.6.0 in December 2015. With
iptables superseded by nftables there will be no further bump, so
nothing can take the excluded branch.

compat_rev is an unconditional member of struct xtables_globals, so the
em_ipt.c guard only skipped a valid initializer.

include/xtables.h is now iptables 1.8.13 verbatim apart from the SPDX
identifier.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 include/xtables.h | 6 ------
 tc/em_ipt.c       | 2 --
 2 files changed, 8 deletions(-)

diff --git a/include/xtables.h b/include/xtables.h
index d02fb507..2903c6a5 100644
--- a/include/xtables.h
+++ b/include/xtables.h
@@ -212,7 +212,6 @@ enum xtables_ext_flags {
 	XTABLES_EXT_WATCHER = 1 << 1,
 };
 
-#if XTABLES_VERSION_CODE >= 12
 struct xt_xlate;
 
 struct xt_xlate_mt_params {
@@ -228,7 +227,6 @@ struct xt_xlate_tg_params {
 	int				numeric;
 	bool				escape_quotes; /* not used anymore, retained for ABI */
 };
-#endif
 
 /* Include file for additions: new matches and targets. */
 struct xtables_match {
@@ -293,11 +291,9 @@ struct xtables_match {
 	void (*x6_fcheck)(struct xt_fcheck_call *);
 	const struct xt_option_entry *x6_options;
 
-#if XTABLES_VERSION_CODE >= 12
 	/* Translate iptables to nft */
 	int (*xlate)(struct xt_xlate *xl,
 		     const struct xt_xlate_mt_params *params);
-#endif
 
 	/* Size of per-extension instance extra "global" scratch space */
 	size_t udata_size;
@@ -375,11 +371,9 @@ struct xtables_target {
 	void (*x6_fcheck)(struct xt_fcheck_call *);
 	const struct xt_option_entry *x6_options;
 
-#if XTABLES_VERSION_CODE >= 12
 	/* Translate iptables to nft */
 	int (*xlate)(struct xt_xlate *xl,
 		     const struct xt_xlate_tg_params *params);
-#endif
 
 	size_t udata_size;
 
diff --git a/tc/em_ipt.c b/tc/em_ipt.c
index 69efefd8..c6e9f8f2 100644
--- a/tc/em_ipt.c
+++ b/tc/em_ipt.c
@@ -38,9 +38,7 @@ static struct xtables_globals em_tc_ipt_globals = {
 	.program_version = "0.1",
 	.orig_opts = original_opts,
 	.opts = original_opts,
-#if (XTABLES_VERSION_CODE >= 11)
 	.compat_rev = xtables_compatible_revision,
-#endif
 };
 
 static struct xt_entry_match *fake_xt_entry_match(int data_size, void *data)
-- 
2.53.0

