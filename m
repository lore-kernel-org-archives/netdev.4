Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797470311;
	b=4qPPFa+sQ0GuCBzRiY65degYw25jS/TWYV0LgbJaXJs7Dw2tu60/VWJmAOFbzbGfxJLe
	 YCYM3psxDBPIoVe/++b31QoTck+Jp7Q2OtIJmDhXZJghEh2+ZSxFsWXTt15FbuMp482tQ
	 GILeORsgvCT4s6FxD3QK8Jp2hU2JGN+Yd+Dx3yWIpzhL3ReyOVB0BhYLUOt0up6w3m72M
	 UBOOdxS5bKkyxc0Itbvk30ToH/wBwZIa+WR5Ckl4Nv4rjHIlif0tK41RH2XBm7e+VOica
	 4U+mkne/DWSj+ajO/c0m6vs4rP4hKQIx4BIyLo1VauUHb9FINVuu8qN84HL37A0eJPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797470311;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=fE/3T9tYHBd5Kv8gJwfIkdPXb8UEQlGuGPz8ZXg+fzc=;
	b=E1/eoASbGVxnriSUKYzicyxDnupBOEp0EBo9Zl6/5fD5LVhUyV6RmLJp2HZRTOtG5Yps
	 Sq+01YqKQ4wwlUMEeO7lE4yrQ//5fMe9EBlivBJDlJB60tERZlXK15p8ajDB2ODzOipoY
	 gmzbarYAtbmqJOSRhX7X9n7lLMSe7ABUnTHFy78YqYeGMUZ+dY+TIHeu9yuQ7+Iu0Mtsk
	 H3M7r9xm20Gv33Qf/k+5/2dMcYykTX3keXNhKshIq0UQMhNVHzWsGUYnMs4jcZy17QYtC
	 3ZpCZDikA1ZWPismnL4S019caLgWzUN2bVM17F+xBptlyxY5Kz1jGXAMCFk4eOsUf3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=CaqwWKy9;
	arc=none smtp.remote-ip=74.125.82.97
Received: from mail-dl1-f97.google.com (mail-dl1-f97.google.com [74.125.82.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F20FB606A334
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 01:18:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F20FB606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=CaqwWKy9
Received: by mail-dl1-f97.google.com with SMTP id a92af1059eb24-1a2761c69fbso517043c88.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 17:18:30 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797470310; x=1798075110;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fE/3T9tYHBd5Kv8gJwfIkdPXb8UEQlGuGPz8ZXg+fzc=;
        b=itxRguPcSdCUhGhn1dcDIHAvuI6d7n3uw/FmOgooC0iYAUO5+vCa6/VnjzBD7D1jRa
         FJsIIuEHYwGKzkUS380n7PCkawKUS4yhXmKrvEQOVo6g3Tm3fB8i8uaoUZ8hPV16LjrJ
         QeMIohq50ERqwjVKyQvtJSgXoKNF3sG5cWYbk7wbn6yiS83yqVzKQfm/RkQh5V8txWn1
         dmIuCdFUhDHDSnrV/n9FMurBRg0BWQmylGwmtDTx5A3WN2DOtPW320VhbuRmFmtCbpGb
         VzslP46BOiAMOvIeyVebEt/TX25XdFXROrP7vhLtiTq8v78AxjGszvS8V9GWLLpV4y0n
         HHRQ==
X-Forwarded-Encrypted: i=1; AL+hErH1H9n0vpho/XF+N90ar2ZNjiS6wZZxfJ8PX4jkLTYjlpHUnl6xPNEf68Y1NEXnNuiQXXUagwQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFpl4U+T4GZAICS3CrurezCRmwrKVkqPjjTemikh4qyJPMoUzd
	m1Hv4luj4PfrdOq2ynRUQ3jNt//Hg9o41h/uZcyp2EKxEaSPwFcab/sMFq6OtMCQ1MpUP9yMbgj
	Qa/4N+QqWwPBu7d08pE8cmZsTBhVPSPq+cKGohrHLhke1mRBle3TOdPJBKhYCYLTACdLuDa29my
	NHaxPkJsiA8CTK3MnXrjTpMhKhRbHGk8ZU/dH3OesRgQMm1c+jwRmJMV0PIvkvAMUvmPZNwzf24
	6n5TT6p47hydgco
X-Gm-Gg: AZFdTZcaWUrs1PaOAXWWurfmrwEYTcWDA/3YUJaqkW0Q9twMJVng6vtD+asowr8TeVn
	cV6cOPudY3Z+4SP8UqCCOgbnzDYRbSGZDB5DDzfvF580UtRCJeI5PjdjPM04VkaSMuqqxyv7d1i
	2Mibf7sVTEy6eZ940iYR5gtbg10M/9vFT+GhVAjt31m6y9J7vHLyYWk9aD7jxdb+INKTyV9WyH2
	Gr89iDDa62eJO+Wj/jOKvtTx+Yv/CeV8nyRY6VJjDm6WtzWAGzFbHwO92qjOD2QMZn540s9pgKw
	zOA2uPkFnKMAn+/cju+S8idkQr30v6+yQI50BaGZY0fat2uJdfkHLuvCwP2Fgo0wQcodvycosfl
	LcWq6GCv+yCQhGTBE+B9jBhqFsfM/DREQp8SstbTWdRHDWVpQhinOo8nLbGaT9apQWBKTg28Bck
	LXvbUSlung8TzeC2m20yxBKgIrOAPIvO7jaOESqAqyNRHRgdnGf30=
X-Received: by 2002:a05:693c:8806:10b0:389:e2ab:16e2 with SMTP id 5a478bee46e88-38a7259c242mr122959eec.11.1797470309882;
        Wed, 16 Dec 2026 17:18:29 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-38a418b5cd5sm714743eec.4.2026.12.16.17.18.29
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 16 Dec 2026 17:18:29 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55e66b88b31so5626341cf.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 17:18:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797470308; x=1798075108; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fE/3T9tYHBd5Kv8gJwfIkdPXb8UEQlGuGPz8ZXg+fzc=;
        b=CaqwWKy9wYQ0Tm4biJUS/jf+p80LLHhRc2AOVOJDAZHyobk70/hqWOeaKzfMEuhFXQ
         1lisTSPXhE0HNruG3r2thhOvVBuO5JByVArJVoihptWunnyWt4a7cCzP0KsXVW/VKwYC
         z90jNQcs4GL60/RPU7EBZZpCeKzO5b47jiZOI=
X-Forwarded-Encrypted: i=1; AL+hErEPlRZcCzCBgQmd84mL4doluWijrgF6xmjH5SxnRgfQ77YipjUDL+bkumRgmYRE/RkVCKcgxaU=@vger.kernel.org
X-Received: by 2002:a05:622a:4013:b0:55d:3254:6253 with SMTP id d75a77b69052e-56050aa5e35mr1073501cf.42.1797470308582;
        Wed, 16 Dec 2026 17:18:28 -0800 (PST)
X-Received: by 2002:a05:622a:4013:b0:55d:3254:6253 with SMTP id d75a77b69052e-56050aa5e35mr1073071cf.42.1797470308003;
        Wed, 16 Dec 2026 17:18:28 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603dfd8a8dsm33078501cf.2.2026.12.16.17.18.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 17:18:27 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: stable@vger.kernel.org
Cc: Eric Dumazet <edumazet@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	"David S. Miller" <davem@davemloft.net>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	David Ahern <dsahern@kernel.org>,
	linux-kernel@vger.kernel.org (open list),
	netdev@vger.kernel.org (open list:NETWORKING [GENERAL])
Subject: [PATCH stable 6.12 3/3] net: get rid of net/core/request_sock.c
Date: Wed, 16 Dec 2026 17:18:17 -0800
Message-ID: <20261217011817.3157695-4-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217011817.3157695-1-florian.fainelli@broadcom.com>
References: <20261217011817.3157695-1-florian.fainelli@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

From: Eric Dumazet <edumazet@google.com>

commit 7d2064eb731716f34677fb2627a4a1b5cd1f14ce upstream.

After DCCP removal, this file was not needed any more.

Signed-off-by: Eric Dumazet <edumazet@google.com>
Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>
Link: https://patch.msgid.link/20260204055147.1682705-4-edumazet@google.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
 net/core/Makefile       |  2 +-
 net/core/request_sock.c | 18 ------------------
 2 files changed, 1 insertion(+), 19 deletions(-)
 delete mode 100644 net/core/request_sock.c

diff --git a/net/core/Makefile b/net/core/Makefile
index c3ebbaf9c81e..410a7f703c11 100644
--- a/net/core/Makefile
+++ b/net/core/Makefile
@@ -3,7 +3,7 @@
 # Makefile for the Linux networking core.
 #
 
-obj-y := sock.o request_sock.o skbuff.o datagram.o stream.o scm.o \
+obj-y := sock.o skbuff.o datagram.o stream.o scm.o \
 	 gen_stats.o gen_estimator.o net_namespace.o secure_seq.o \
 	 flow_dissector.o
 
diff --git a/net/core/request_sock.c b/net/core/request_sock.c
deleted file mode 100644
index e6c451e549ce..000000000000
--- a/net/core/request_sock.c
+++ /dev/null
@@ -1,18 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0-or-later
-/*
- * NET		Generic infrastructure for Network protocols.
- *
- * Authors:	Arnaldo Carvalho de Melo <acme@conectiva.com.br>
- *
- * 		From code originally in include/net/tcp.h
- */
-
-#include <linux/module.h>
-#include <linux/random.h>
-#include <linux/slab.h>
-#include <linux/string.h>
-#include <linux/tcp.h>
-#include <linux/vmalloc.h>
-
-#include <net/request_sock.h>
-
-- 
2.56.1

