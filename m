Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797187223;
	b=go080XEdz0IJe4ysWKcJPS/qf6y49wmBhzCJ1hNQMgJjsgyWly9FgUhlCnPpmLXPnGLH
	 HHo0++5pctDd/1LFuWsHkquJTfI92MsN43PkyJ60m/jifJZSzZCbiiLu/pX1WGyYJAxHg
	 uvXPFlAubIrDluae2hOY5ZJ5um8RSKRrm5yMIulspzdpMUCrVS2pQTKQ8eFcxZc1RZlST
	 oaHd1JKeyRgiBy/RYQ00LgWjXY+HRPU15/M80e7V7NKrRck/2um0CyOAcBFJyogm1+hYD
	 tJRuUe6GvKjFNA724iMwmUsDoKSRDfSqQqeLjQAVTLRIxSECo91y6vlTtqeNdAG8LRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797187223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Djxsnu+8kd+5QVPyXuqFXEdWxPrC3NTwzitWdkdZFuU=;
	b=JZHggeoIX4RJBi8Wzouc+5iTwg24OnXaKb4092igO8gjlKygM9mgywovpxD+Ly/IsRQL
	 GRTE9oh602s8zrygLpJ2rJE1eJM3S4nxmJoyX+XMhfzVlNqyzk4gqNOOIe0+RuO7AHHKb
	 sEyNCGBvmUGw6Yo8LaxDBobdLo+6ZelTDs/2TNkFF+SLhpqgK6jR3rv1pBY+YIlyhHp+y
	 wSfxt6brpK7/tCz020+3AXhgycrpNSQf9HLA2wNzfiZhi69ydx1splkJeT0aWDb9ZFDIQ
	 m0UiNZfYwMADAI90TJ6ukffqGBMJmvMDywK3ubMamFZ2J0E3whUxZrjqkJ5EV3ZQW1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=gMjEmy3U;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F09D7606A32D
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 18:40:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F09D7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=gMjEmy3U
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8e1602a5d15so1182449b3a.2
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 10:40:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797187222; x=1797792022; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Djxsnu+8kd+5QVPyXuqFXEdWxPrC3NTwzitWdkdZFuU=;
        b=gMjEmy3UcGKouFXEBtG5uYDlEj9x2e+IH177WaE1mbpdFM0lko4hTxIB8FI5L4YJAX
         nTtEpPfnr+XkCf8hGJxDfO8eQidj6PZU3YaVEn2dTcTiGlqFuFNvBXSQGaaLldDXZCtn
         ZKm7tNpotfY/KN2xIJZC8lz0+GzwH9IRYCEBa1cTivbNbjOYwqZPjZ3mhsSs1IA4vB/M
         mJoNpdMecW5m45/zQFrbHGz84+4Dc6DurLElwGW/Kr9rZRnYU00UJB8tHy7PiorCAVO+
         6uIaylSBG3yx/pnwYDRiXDVaspeXtlSxm/nQ+YWD3TKKYojB90wv5kaluWf4QgwU1H7u
         Un6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797187222; x=1797792022;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Djxsnu+8kd+5QVPyXuqFXEdWxPrC3NTwzitWdkdZFuU=;
        b=QtIXRxer8MnKsiOe+mEt12oS+oT4jskJkVNoIjdoMaQ7GUI9/BbqvnCyQJrv8gZucB
         ara6SOVENgzWQD/LJ5S+flalcd56e8/fEIWcTOgXT0nOIrtfoLqkjufPhMjzEC8OE6HA
         L2Hn0QyblOXwJbI+hNFGpfwUNt284rFNH2jZNTJF5E4Oh1bExVGVN5vOe/PGJC0zcqZ3
         OMt1i8i9uUAmYs1nxlcV4pbi8jjZ36DtW+JSBmmZJx5O3eM3BqvSm7SSXtgjvakx9XNf
         oEvK7iXG4Gh53hZzzm+UtKuFQp0b5JIVYbo0H88NXf2IRU/5owOLuoFBlxUpK4RmgrMW
         snvg==
X-Gm-Message-State: AB4q+uHi8UaW/cAzZBmA1FuQGqacdK1vFs+/b+vbM/o/wq6sIbKACnk5
	OWNzZDsJWNP0NWSMpIljmtPHx3mGQ+W9ddZqqs2QChuVe4iV/SaxDd49zO9hQVDrQoVhaIq5VTT
	cWM7973k=
X-Gm-Gg: AZFdTZcEpHuVWZJbMQwLr7x0MQICN6O5NcD4mcRwN5Ztbd6UvfSGCmyvRaQYKhhkRVK
	lcYXre1fbv8YNJ0FeqefndtiNfgRcaE7tlQ+Tx+P2LEmtIsK5tp/JbC0Xux3zBsEtpY9RkzvdgZ
	Ubh1JbN3Ff3Y+hOGO7EbCgpe2D6goBBg8k45hfNpQ8doh3cwXY9jV+VAiHWVkC+WffBZTv/BgVt
	2sE5cZlaNGdbHCvsJmL7YnBZlGJmHdmie0zIEgu/ZyZQiA0nBgM0V5zqLy9oCIzd2UgvAmYS0qR
	3pf/7tXeaf6CO9dq6XcCGkzcjdko8hZkv0A9BztoFV/i++98vOj8uuwBAdmk3/+r6tuG2pGMpyL
	hSOrunBYTb7de6U/Y/87gIOOrWaLOEjws+HSHc9Yn5iViQc2UVX3CWHSJdWtAmcnIyTdX8ADzyw
	EihHMwLvI7tpwq5O6d4+TaqPbmzCKB8F5UbDA8JZ99JQWpU7KHGX7z38rMsJjjguwLfzX9wUuJf
	qRZOsqJuInDPfoM7OA/olsffHDHXPqWNgNMEBg/UpZti0x3i8O8mpf6XOArvRIcyX1/rbuH4lIO
	7pdpo8NAcFvwNeHrGF/DuYoNDZJxhEyJ8PmeLfigw+LCDtVsWqsHX7ifiTKFS3wNHT7J
X-Received: by 2002:a17:90a:e7c8:b0:3b0:a37a:230a with SMTP id 98e67ed59e1d1-3b8e063a7a0mr3559544a91.25.1797187222378;
        Sun, 13 Dec 2026 10:40:22 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf0e7c80sm12905847a91.0.2026.12.13.10.40.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 10:40:22 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	jiri@resnulli.us,
	parav@nvidia.com,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2 2/3] devlink: bound the traffic class index from a rate reply
Date: Sun, 13 Dec 2026 10:40:16 -0800
Message-ID: <20261213184017.1027303-2-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261213184017.1027303-1-stephen@networkplumber.org>
References: <20261213184017.1027303-1-stephen@networkplumber.org>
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

parse_rate_tc_bw() returns the DEVLINK_RATE_TC_ATTR_INDEX u8 straight
from the message, and parse_tc_bw_entries() uses it to index
rate_tc_bw[DEVLINK_RATE_TCS_MAX], so an index above the array writes
past the end of struct dl_opts. The command line parser already checks
this index, the reply parser did not.

Reject an out of range index where it is read; both callers already
skip an entry that fails to parse.

Reported-by: Anthropic OSS scanner (ANT-2026-IYYKR2JD)
Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 devlink/devlink.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/devlink/devlink.c b/devlink/devlink.c
index 16d636c7..85ecee92 100644
--- a/devlink/devlink.c
+++ b/devlink/devlink.c
@@ -5816,6 +5816,9 @@ parse_rate_tc_bw(struct nlattr *nla_tc_bw, uint8_t *tc_index, uint32_t *tc_bw)
 		return MNL_CB_ERROR;
 
 	*tc_index = mnl_attr_get_u8(tb_tc_bw[DEVLINK_RATE_TC_ATTR_INDEX]);
+	if (*tc_index >= DEVLINK_RATE_TCS_MAX)
+		return MNL_CB_ERROR;
+
 	*tc_bw = mnl_attr_get_u32(tb_tc_bw[DEVLINK_RATE_TC_ATTR_BW]);
 
 	return MNL_CB_OK;
-- 
2.53.0

