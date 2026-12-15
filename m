Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365168;
	b=C/CotoXGC8601Nw8T6o15Dw6nWjKI18yQFoxoR8he8+KZ50s0lM0zvY4nyBekjkgFyLi
	 pCLEqxUOXOZiMDSeums3mivPmOnP2310sEVkdAyXZJqJY3zdu7bYRpEIKHzHSISOrUEhC
	 LMXJP7wapcL6J4wDJLwE1y03utkXbtvfIo+2Ny2I2xyHy1HRGjKaVLbKItCV8rwB81k0s
	 lHGv0AE+aPUVxSHZHzHyZQO9u3NjbbWxoepNq8UVRZXhGhc4oesevCxb6i569OeOuiZhB
	 eeHtCvEB70XHsObBsWTzceGgFR62V4tNh4kGorCjMN/RN+7nnaeY5czLOXPMXfzc1eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365168;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=t7VUugmM06OcG2P/hwCFTUyMAqJsCVr6tO0EbHZXjdE=;
	b=kY1PifEYBMCAUWY9r+r1R1KVYVdcuEA20J4MsFZswjEM+ge9876Q79EhViUtBvZeBotf
	 iuq/ckd/pyQZPFWHfL06RGmZpK5i/REGW1Jc2Ilt5Fj4EFP0S+AJBOJEk/QcaAbJPkDSq
	 kD0LsWfKG97oP4oulDsW6LRSkGaVCLmQC+F7REG4fB8SH0AmtOeHoWsbN50zpxuRb8sBb
	 CGBPwgm1CVA2axCegIdmun90wUQtJIS9dqUDZq9R4AOj7eoceL6xo9x2rZeSufluqimL4
	 R++dgcEkYKuGCK9MgiLGH2eCGpFfcMl+wL1sX8t6AM0JkKA4d74nhP49l9UU/MkRESw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cuV4Gxmy;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99050606A321
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 20:06:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99050606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cuV4Gxmy
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38a456f1491so2901865eec.1
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 12:06:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797365167; x=1797969967; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t7VUugmM06OcG2P/hwCFTUyMAqJsCVr6tO0EbHZXjdE=;
        b=cuV4GxmyL2g5PouslK1Lzr3Hx6SeGZJcyFoASpLjTr5zkSjp0FKsVW2xEUD9EcxWY3
         EeOrHFYZ5PtljIMrCFecctzo7T41cVbQFNVu9iZUMfvNA6f4MnD5VXl1fCpJjKpBUJSf
         O51p+s8eoMoMBIEGd9Glk9jqBjQ6bZwgoZ+a+0HyRcgvxXeX6nIR9A6aDL1gIHs7MA9/
         2IDX7jQ0/5mBvu0cjNDW9BiocZ1Ll6jN06jlnkk09HWWvl2Uenf9SY6KupGUJ1Q7d4lI
         51vH41ii4pvKuQ2RaIzwWBPlHV6w8ZFEy0Rxj/SKergJqKSmAVaa0sDWdO8RYzBcU+h5
         AAzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797365167; x=1797969967;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=t7VUugmM06OcG2P/hwCFTUyMAqJsCVr6tO0EbHZXjdE=;
        b=HmKFtHqQw4SlEVE2f/hv/FI9j2MfnmE/7MNBYsTqQ3hglspmDGW6TkfjUGkRzZSsA5
         4pYgMYTseE9U2sNvEv1gzBzgMRM4orBVTB+G/rux4yjS4tQnmoPnAHqLzvgqm/U05vFU
         thuVj4WZ3nfQeazWoCWCAPC4vAO2J496+eEZYZVTGc3CXC2+fz5ijFnApgh0WvNqFJHY
         OugLlIL5NtGqLqfI7r5LoL5pVTAbbLH5Z6SIWqaZkDtttgqb0WSJOB3pNJ1H2LUA9wli
         2xgcVfoYZWfVBhbVfnVPe956tDKFBO5HfsB8kNiauRQdokAcuzIht8r+/qD3MfnP717V
         qFnw==
X-Gm-Message-State: AB4q+uFdziGRYqtXsOOb17Cf421UFEF4FnPr43Kt/Jj09Z9FvpKTG8jW
	NUCwsPlberrZsYmeNscdjKY+TMKvyXW45KiTkf/5B0dH88Excv0rlUkMnwb7MQ==
X-Gm-Gg: AZFdTZeTIf51aSSyOb314+ldUSq0TWro3w7el3ohuNusHHqZQhzsLSmk81PeR0bjewN
	9ndaMcW/JOhQMBRG1T5EOGBSYhIMvUPSroK3O0bMjxLdq4mGsogeMKmF6MHxlB9yzzOZI9p/Ex9
	dirfEn2HnIhMi8gG9lLyKh1QPcOU7jLO+ldvQZCdadrb4qYZ0a4PsXUTVKQpsDX9C67FNkLOvML
	ghk4gTi5vKfb/7Dp3VBce4ICSs1XGCi85TL1ucz/Cm26LKxmgDqWstmVFAxyHlFhKh03B9T+PNK
	keHRUM5q2r/sKd2+vs8//6U5XOVGyIYJw5GNOvgJd2YL+3xZMaVPfbBNKkORR0eRPDno5R8RAh4
	lvOCHBwxMa2lv2v3Oj3YWYypKPdhl2aQ9tbTA33sy2dEIu8kVTuIDyhzqOAau4k+M58O2Eo24T/
	jc3w/IexpbadH5AoE6muzSRRifThHVpyOm0vPWnGzx/YNEdOB/9EFDCJDuPrAAhCk/vOrOqYJDj
	1omNHyPpmYPXX7eR0XGrgi2iQkR7g4A2AhkLvXqo6O3ss/5+tghxQ/shS+4sv7Ku4m5ePCcI+mY
	0d0pemsE+CtigzrYHT1cVaXC8r+MREPaySqBsY6QlzlSvGMgkET12gIqTY3R322wzmlrQd/BsHm
	8ElMNT1Jo2Bu3/2LahyoxV6S3+PKBK3Hsh4GHowE7HzEpyg==
X-Received: by 2002:a05:7300:f694:b0:389:ade8:b005 with SMTP id 5a478bee46e88-38a545dce06mr587069eec.9.1797365166434;
        Tue, 15 Dec 2026 12:06:06 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:2222:bbe6:49b5:495e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a51211590sm1643921eec.19.2026.12.15.12.06.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:06:06 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: netdev@vger.kernel.org
Cc: David Ahern <dsahern@kernel.org>,
	Stephen Hemminger <stephen@networkplumber.org>,
	Jamal Hadi Salim <jhs@mojatatu.com>
Subject: [PATCH iproute2 8/9] tc: filter: refuse a pref above 65535 in show
Date: Tue, 15 Dec 2026 12:05:57 -0800
Message-ID: <20261215200559.1930298-9-dave.seddon.ca@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261215200559.1930298-1-dave.seddon.ca@gmail.com>
References: <20261215200559.1930298-1-dave.seddon.ca@gmail.com>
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

"tc filter show" accepts any 32-bit pref and uses the low 16 bits, so
it lists the filters of another pref:

  # ip link add d0 type dummy
  # tc qdisc add dev d0 clsact
  # tc filter add dev d0 ingress pref 4464 matchall action drop
  # tc filter show dev d0 ingress pref 70000
  filter protocol all pref 4464 matchall chain 0
  ...

70000 is 65536 + 4464. With pref 65536 it lists every filter.

add, change, replace, del and get already refuse a pref above 65535.
Do the same in show.

Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
---
A pref up to 65535, "pref 0" (every pref) and a pref with no filter
give the same output as before. The error is the one show already
prints for a pref that is not a number.

 tc/tc_filter.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tc/tc_filter.c b/tc/tc_filter.c
index 31f27b1f..90924be2 100644
--- a/tc/tc_filter.c
+++ b/tc/tc_filter.c
@@ -665,7 +665,7 @@ static int tc_filter_list(int cmd, int argc, char **argv)
 			NEXT_ARG();
 			if (prio)
 				duparg("priority", *argv);
-			if (get_u32(&prio, *argv, 0))
+			if (get_u32(&prio, *argv, 0) || prio > 0xFFFF)
 				invarg("invalid preference", *argv);
 			filter_prio = prio;
 		} else if (matches(*argv, "protocol") == 0) {
-- 
2.56.0

