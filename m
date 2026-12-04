Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796369718;
	b=VfxpHZ5ad+1QRCkMaELlJ3oeu4n8+9S5MDtw/vZWM+k6QgqGx9CRKd6frnmHajHZ+04Z
	 Qe1zNlQINikjoZWygDKgDwp8g9QgZ+7lqP8BxosaNH/X0F/d/2Euwj+WjieYh+SX+P1PR
	 RG+7SokXFNUDXyjk8uWp4SyiYJ+BlBYjSDSe+73YgIiVrDq6nX1nzo92IxHRV8mKk2NrA
	 J8t8KHLJlT7R0zeXCHDXLIHrsiBtofGM5PG8upnc4EMN1hOkGP6tF0v7zVDTyWw80NQD3
	 h6jtgUXXffZK6bbbytS4lzm0SC82mII3sE4n1PtK3Q8XFY36kR5agvwtfnkFReOWOkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796369718;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=sXs3OI4chpONb2L5cG/pMKe7IajfQpERVSPXd+DVpy8=;
	b=vWtiFQiZLGYmoO1x7PBeCkXmBYk7wAxmmJae2cVN2CPxcxcMp3SngooILm8Q9gG5lvov
	 3+RfTGQiBPUsPlhRxGTxJGtCJ5FZp0V8lXmKEMqi1H7BEmnLFhrj8hdAKu/cBfuAy1qnn
	 jAOQHPJwlbv9tIQwWNvART3xHzh4P5dlXG6vwk7c3RpD1RAj718lCMnL+Tf7BcSlLKseR
	 d5DLcDpWIyK6P9a8pg6czcifrHf1dLqU7Xbhj9uER23gVn77QuE34RNtybSCEbjxxHI7C
	 solk0Zmo0EAECSdZuQNZuGcJKfipXF81FUdUYRYA43OTVFG3D7mBplDqr333AQN59qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrii.net;
	spf=pass smtp.mailfrom=andrii.net;
	dkim=pass header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=RpPvkbo7;
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA6D3606A699
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 07:35:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA6D3606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andrii.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrii.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=RpPvkbo7
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3ae1da332bcso357162a91.2
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 23:35:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrii.net; s=gmail-2025; t=1796369717; x=1796974517; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sXs3OI4chpONb2L5cG/pMKe7IajfQpERVSPXd+DVpy8=;
        b=RpPvkbo7NmSZBikpGj2UtGE/fpGBVtsSpCw5n0JrNNKusPq8skouZAl1ZSKJZf4cZz
         h5Pa9KS4IWh51d4mOvOeXbneSq6ZQDDVcWFgPnU+OfnmSgZYml925La7y0aOVsYlVXxF
         VoTApoRBhc+nJxSkHlQcheua4sco2BVJ+ORFjeFuE2B3F1w8Q2V849prFc1IfvHeBs1o
         ovKdwkuTyhkqL/QSxc0yAiiN/BeXVmqV9tnHiwOM2V346iwNhodG+Z5RAz1tFUAHTUem
         iq9V0K9NRhzSsQQY/Y4javzgqJk8sDEVXLyAU8Km4Lvk7JurMVgGqhVPdk3t1BCJJ8lr
         yuSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796369717; x=1796974517;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sXs3OI4chpONb2L5cG/pMKe7IajfQpERVSPXd+DVpy8=;
        b=oaPwqXH3FWxim6myW8k8nWDbMM5M3jZ2RStT/Gci4VnkSSuK0mSYr5qGBFebCV95Cf
         FxEKbraAdc3T0eKdSnqDM/C5SDfTOV3PtPIrWvtG1Imvg7VSYPaZpMIA1N2tUoDvVCZ7
         wVXucJdryfWDTZbYUlDTYP0wylIH0fzxyNQ3IWVR9/m04avHnXAoFYnmfBMi/cBs2HcX
         22P0rphosHSPV8/eEmkyUU+T+p2rpMFqJ/05UlzgKREB8LP39pNf3UhoZ5EebopTJsKq
         zItqNuO+N/S4uklskwHvUXWa7Ka5lf8yz95yzOwwuyUEtq+ZNl/uyV0sLhFXl/Sr3slk
         G6gg==
X-Forwarded-Encrypted: i=1; AL+hErFU/keK0pb11dtHgs7cG40jSKAdn1UuedP0kO1AerrvUxxORiS91xYACpI81D7eiWZ9J3ddHwc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/wZbHvSLQSu3dMP2DstvGUcSKfUUnrxLnB9mYdG1KPSEMV6pMd
	VVk8BFtrrm6hgWoUHKD8SJ4OWwI5FmrLlbtw4LIraizfvXQtuC4FfruEVb69ywxApJg8CM862Ue
	aB+ExWCiL83SllloOeVzQLsfWqSZd2AJCkDWvmECm1oslp3L2MWSA
X-Gm-Gg: AZFdTZepss0qnAx+F3w7O1Yd6gThw3S85+L3YiR2dBqrAxQ3b3av3jmCmZ8wgAcbfGA
	pldpXSzEClD81dFCdK/lsGgr9BBDy2PvtckSvgfeI9hOaSU1kqqedMo3KdiYvSaOTsytsbgPqPd
	eDNnU25Qxy9Y0GXvPNLBgM4vPl+V2zOnA5ez2AcGqgDhts7qfGKyqAwULL/dOunPbsoydtPApeD
	dE3ZyhiI3mQmp4ICjVciYMUbp7UcMQM5CLGA8fexhWQyRCDvm2/kq2MN0ezxlb9bdsOXyN0JBnc
	25z54SqXXLHGcK8/di4VYfvgVzVCH7SyoVDIGJKVqgkSVUYREX/XY8m6fOXw11NFNyBjLGEoBRs
	PVOjNVTJOsFcCXktNdIcbX6TrBZBVOrqZwKY+rsclbm2/Bg==
X-Received: by 2002:a17:90b:4d81:b0:3b3:bf8f:9ccb with SMTP id 98e67ed59e1d1-3b5e06590c2mr1053855a91.18.1796369717383;
        Thu, 03 Dec 2026 23:35:17 -0800 (PST)
Received: from andrii.ai (mac.hestia.andrii.net. [2602:f337:ed:4865:7374:6961:204d:6163])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b5c7bb9b71sm3381928a91.5.2026.12.03.23.35.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 23:35:17 -0800 (PST)
X-Relaying-Domain: andrii.net
From: Andrii Tereshchenko <opensource@andrii.net>
To: David Ahern <dsahern@kernel.org>
Cc: Stephen Hemminger <stephen@networkplumber.org>,
	netdev@vger.kernel.org
Subject: [PATCH iproute2-next v2 9/9] tc: refuse an out-of-range classid
Date: Thu,  3 Dec 2026 23:35:15 -0800
Message-ID: <6566390f-5fcc-481f-a3cc-86d34320f077@mid.andrii.net>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <3c88d843-f74b-4982-88c6-2bcf648348e6@mid.andrii.net>
References: <3c88d843-f74b-4982-88c6-2bcf648348e6@mid.andrii.net>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

get_tc_classid stores strtoul straight into __u32 on the
no-colon path, so nine hex digits wrap: "123456789" arrives
as 23456789.

Refuse past 32 bits, checking errno so strtoul saturation
cannot pass as 0xFFFFFFFF on 32-bit builds.

Fixes: aba5acdfdb34 ("(Logical change 1.3)")
Signed-off-by: Andrii Tereshchenko <opensource@andrii.net>
---
flower classid 123456789: was sent as 23456789, now Illegal "classid".

 tc/tc_util.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/tc/tc_util.c b/tc/tc_util.c
index 27e64d0e..50de3a7f 100644
--- a/tc/tc_util.c
+++ b/tc/tc_util.c
@@ -9,6 +9,8 @@
 #include <stdlib.h>
 #include <unistd.h>
 #include <fcntl.h>
+#include <limits.h>
+#include <stdint.h>
 #include <sys/socket.h>
 #include <sys/param.h>
 #include <netinet/in.h>
@@ -105,6 +107,7 @@ int get_tc_classid(__u32 *h, const char *str)
 	maj = TC_H_UNSPEC;
 	if (strcmp(str, "none") == 0)
 		goto ok;
+	errno = 0;
 	maj = strtoul(str, &p, 16);
 	if (p == str) {
 		maj = 0;
@@ -125,6 +128,10 @@ int get_tc_classid(__u32 *h, const char *str)
 	} else if (*p != 0)
 		return -1;
 
+	if (maj > UINT32_MAX ||
+	    (maj == ULONG_MAX && errno == ERANGE))
+		return -1;
+
 ok:
 	*h = maj;
 	return 0;
base-commit: 06b62d179bbb5b62cba965dcda48a613dbc59416
-- 
2.53.0

