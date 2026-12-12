Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797037081;
	b=YcKn4U9WY4HSdWWcIT8IcbSfZUDnMquxDGVXtcTkz3/K6oWmPyOHIYMFgkmErhKOmsma
	 IeXU1Kxp8bjJf6u1zAVfi8y1jvrHPi/48DiSYpIHiLTAbNJFcTwyFPE9DkY6sGXjnNr2v
	 L1ldDjJsPg2NRUX/Wllhc9PJelwvgPwYI/ZPZGpo+vzplmV5rE5Vonb61x/f50KX2sLVl
	 aIPp7PRwSHs/w9BKkbPn0nWyJLmnOvC0QB2Hzvy9HYz22fVYJ0YHGHnKzaqhERRd/KY56
	 7GMqMJ8oC7OMOvolzyyTz5IBVGjE9tqHBTktmhv8UJn8PBPbvZJQGEXQ3iNEJh4wVRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797037081;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2pGWcHDwgtkRZD3aD07+28lTOKCC2x+4e74or7AqW+o=;
	b=iUlMhih6RneTLxSncgRzvjYfiKX+Jbq/dnwCbjEBVcaa7tuDvn1pDbxjUArutV5aQkz4
	 lCQe3BvXgfsjPWQwV20BFiEacSWPeWuYFdRd51If9/isky8jV+rud6cYaNRrkvBgJyNvm
	 2u67sgAPFe1FTTXzGRaT7zHolj0sKmZ5LM0+mEp2Tt0aLtzUmLdUBD6j8UQOTK/3eXSpg
	 Y/7BftD6Y3RsI77bXGWbemkw9xmg7eRlqcTaRN5HxBCjMIQ56B0mZ/8UO2plujD0ib7SN
	 M/ro5uMAUmNvVPaJBj0zLqJ8VV9/67fRuUVVvNcV4CDxUz1XhEr41CIggmgIlWm8G2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=s4tKmcVk;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BC28606A325
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 00:58:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BC28606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=s4tKmcVk
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ce14f644f55so662839a12.3
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 16:58:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797037080; x=1797641880; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2pGWcHDwgtkRZD3aD07+28lTOKCC2x+4e74or7AqW+o=;
        b=s4tKmcVka/wamackipWbSp666xp957wnyfa8ZHCDyKGhdzfuqz8hrNtufHmZLrh4t0
         4mK/4m9LjwIv6MHnPevZQj7y1sglHk8tmvrcGtEn3e1pk3GtmxDigwIIUkN+zbMDtKMF
         F1QZj1DvE+LM2v46NFuTL4WNvF2/v2xnC3kHm7AmBz7BmmxSDNZI548pwn8cKNXfAkxA
         m+ZJqNisAn+3XMQBwhDeVdYMV8etbCjlKs6w0BQdiJgDVx8PWBGMSvahy20FFtESl2ND
         Ub0uxPm2DIm9VVEavkQlQ50yrL7XW/5qvac3NtaYPUdklsy0cf5LgwPAjmdRGZDEOsPY
         F1RQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797037080; x=1797641880;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2pGWcHDwgtkRZD3aD07+28lTOKCC2x+4e74or7AqW+o=;
        b=QGagYIyKseTG0v+X3mgxlU9BLEVAdvmk/mUHFd2tKtEt8cCY47tNAy46i/zCib0cm6
         hFvoxqShur689h+sbs69PfoskiiiF+2KNPyKRZSLTRmGCnN37Q4e8OULcEZiCImMdN9h
         6sv/BxZO1oCF8swdHHSj7289azYnPnctLL5l3RWUh0hdVu7goI4kvQIowxfIrw0fjDOy
         cuWPL1164NETghMDJXdDFjCGSwmfbneFsIzR+lhKRcncoqNsoLm47oC6nEi0jy+kqYPu
         WbLuu1QhD3jEcSOdiqiLPYqlJb/iDzGVR2hcxUE8KSxQ5t4F6+LyGgHEL+lvlYN71oBA
         o1Jg==
X-Gm-Message-State: AB4q+uESeBdNZtea4nYBvcS3FsQzc/ocVtwrItRg2hVZCGPnvZwOYCy6
	QkeLfqn6VTsjAI/gn9l/IQDHkp64LEMDghbL4zj/HLOsuKLjbfsS2RXy2ue8a3hfmBgfmFY3XI3
	EdGHTHvY=
X-Gm-Gg: AZFdTZc3LJG85bWYK3oAGXNgipmic15ofPNRBXg0WkFS3Eghw99cL4+o70K7p6t3IOQ
	GlRmB0NqjupUKT5rS/Ls6lC/LcXKHFZG9nuTOEXS5MfGh6+xDcLMWqqO4ddZaIYq5U/CAvYyc3b
	1tJIo1GjMCKzV1+N1LxSq3LAfDIsg6jm4n8ghlS5uNDgeyYXC4XQdVsO6e7axT1DUsCAVcdoY3S
	sioXR/QvjbupSiq7hWoXpZHPbIMh8sO29VHptuUP5LnOmr7p+NviN20uGS4BxJbLUqRbxrvOIH+
	m/t6E3BKFs2jcjUfAoiiBVBC16QVv4e7QPGaXx20gnYV65pk3X76/VtL+993zXmhPR/Rseipwg3
	SqXIhFy6HWPjdVxC+s5o28zC/FhmSu6Z2n5A3KQ4YRSuZfBp5QRxJ0duQvdSMrVeOAyaMOYBYxi
	G9uLfBVBRDWYhutyg7dqTyS//cMhl7QbPaltjVpArrjjgk8OaVdsD1ln/snW/WmQtcuApoTrfRQ
	7JZrSosA/4i3Tl5FI2oLoSHGcaajd53tBuWiE+3znc69tS9Vcbf0rEy1YnQY20xg1kt5pvNdVIU
	Gam4Yig5hG8ovFVjFnvHEx1DMmf1smiAya5RnXUVfJu9ekjUnDHRq2Uude+CV1FKtuaRmYN29iH
	Ne26T5n6F6slGpg==
X-Received: by 2002:a17:90b:1d43:b0:3b4:c66c:ba01 with SMTP id 98e67ed59e1d1-3b8ba7dd8e0mr3664797a91.50.1797037080480;
        Fri, 11 Dec 2026 16:58:00 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf339f31sm5848154a91.1.2026.12.11.16.57.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 16:58:00 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2 2/2] ip xfrm: drop dead buffer size comment
Date: Fri, 11 Dec 2026 16:57:57 -0800
Message-ID: <20261212005757.3487271-2-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212005757.3487271-1-stephen@networkplumber.org>
References: <20261212005757.3487271-1-stephen@networkplumber.org>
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

Both deleteall buffers carry a commented out copy of an older size
above the define that is actually used.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 ip/xfrm_policy.c | 1 -
 ip/xfrm_state.c  | 1 -
 2 files changed, 2 deletions(-)

diff --git a/ip/xfrm_policy.c b/ip/xfrm_policy.c
index 8c25cb98..ce869b4a 100644
--- a/ip/xfrm_policy.c
+++ b/ip/xfrm_policy.c
@@ -17,7 +17,6 @@
 #include "xfrm.h"
 #include "ip_common.h"
 
-/* #define NLMSG_DELETEALL_BUF_SIZE (4096-512) */
 #define NLMSG_DELETEALL_BUF_SIZE 8192
 
 /*
diff --git a/ip/xfrm_state.c b/ip/xfrm_state.c
index e61d479e..7befaeb4 100644
--- a/ip/xfrm_state.c
+++ b/ip/xfrm_state.c
@@ -16,7 +16,6 @@
 #include "xfrm.h"
 #include "ip_common.h"
 
-/* #define NLMSG_DELETEALL_BUF_SIZE (4096-512) */
 #define NLMSG_DELETEALL_BUF_SIZE 8192
 
 /*
-- 
2.53.0

