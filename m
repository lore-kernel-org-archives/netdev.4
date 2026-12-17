Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797470329;
	b=c0+dS1OhQlFL9i6ftyEd4g8CgUkvjaVP2ALT8C+DtFk461qWbxV+mIGnjEd3+zwGAuIv
	 R/o4LzwKo+kd6FSvnn2r2PsdE3iVZhqJz6XTqkIp0+hmgE5kZwu/MClGQh8Qnn1V3RTXs
	 9O8j/yx7zminSxwZ7vVq88nYKq+pWjfhho7BZFbZaAPLqxFG+A+kqj7m5nwnNb0vTt+zK
	 +SrTyu3vD8G4XOnDv6M4JtZiBbAU8fanR9UsawzCZD6xfegFKML87J29K8bRAjn0Dr7XS
	 kpQ6aS2mzJL+PKYbtcO1+kh1xSwU1JHjNChx3CZvc9vh9b4jFat8em2f2gBDzENarvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797470329;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=KmmC5HBIG16B0uO0/7gCiAxkI/TFgPQNOlZrHmwchCQ=;
	b=bOAYDVKpsQ6nD0LrosMwcVO1BG/WJwCk2PCBcxF7jawm/u+h3OOhD5Pn3uvptXQHxkik
	 1UCKtvwK2CWHDUWSsZz+edJ5oWc6QVT5eCf9N7ZJ0DcH1W4Ew0PamKE+i1asfSBKRH4Zn
	 oy4Sf4HrJLnx9c2jl4QmgWahTW0AYApPyfh3VXsqoLxLp/GGMT7iu++GJMwL/5OZoRZch
	 JYP0/gPhV3VsdeFUnpA+nbeUoQNsnMXqZmlqpwP/ZMgRduiS0wxcvumd+sIqIhXxC+Vhi
	 AWwLLF6ZgMqnnOV2XRUUEA+qmNll85Pnz3o2NdocUQqC+cT65e+rk2gzz39Xt6ZUcNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ZtcritWl;
	arc=none smtp.remote-ip=209.85.161.98
Received: from mail-oo1-f98.google.com (mail-oo1-f98.google.com [209.85.161.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E31F606A33F
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 01:18:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E31F606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ZtcritWl
Received: by mail-oo1-f98.google.com with SMTP id 006d021491bc7-71c590bc244so171923eaf.3
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 17:18:48 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797470328; x=1798075128;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KmmC5HBIG16B0uO0/7gCiAxkI/TFgPQNOlZrHmwchCQ=;
        b=bnDmraXOa3ecKm1K5Nq8dv7xzezNSYSkgJ3P67kW12Mjhx4k0f30rSK31hCuFsnI3c
         9EPsmu/HrKi1tH8Dv4AIrDrj0ZKtpSFUreZDFdu5CVOV9dGU2GT3hB+D8ik9R3lbA66K
         HboUbgGl3D6VEWe8EV9u/I+LUuSbrYnt2jmM/zsUGTckzQWZDYLoWpcuHgN2W8E+m/d2
         EegZLyvHzNQ4hYQg2rsSQPg0nBHcgZJvaJ7/rsxsHeQXlW5EI/Jjm0aVS8wsvTUr400j
         1v9WBY4y6wk0BNLgAbK5G04yjnNA13+GiWP1H7WhKVO1ZEg0gpbKAsLMtJj8g5nYdL3s
         xccw==
X-Forwarded-Encrypted: i=1; AL+hErFh9IL1N4nBS+nfsvy4yW/qqWSKKDP4joOk/rMr1Jkvipr1te1b9ukKqqdwLSqfDP2kZupe5Hg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEKuhzz+gp881S3KQCPFCptTHjTeRSmRZa/9yRq+gJXBS4SD/Da
	UFzseFi2VVTzofn3u64r9ftio+ZX88l1YHQo2DJ0vbSVf8cJwxFLGLAKSby9hwD84i4JjdhRLas
	lY1HR1gHfht/UDs8CvsRsuDGxxbo6Edcg6B1Vf0HyzxTJEOlEebR3HTkOK32lmfldU5DCxwTl0L
	POSIN/o8Rm0To6jlD4jdXmTpnzQL1tH8K+TH7049K915vA9jgGkYAfebclJkgHZkU3FQzB0Jzf2
	zBMH6r1efOZztIm
X-Gm-Gg: AZFdTZc/nbJ0FO1KRQ6KZ1yUcQ1oI5t7+mfwuiiybbrDocc43I0yGIWYn9PUb8il4zI
	iRa/Z0sbM2VRXA4r/zy6vqsnkfE/gNcFQhuvTLfN+Ft80Ps7DCRFtME0VtkYMj+Z/cPAvZaHujl
	g9YYUVQikRiuQA+CrcLn3OA++MJ0Dv+Ed2dpZFxfLKT7EKZw4MsY4mT8UCbodgBqyxGUzorMYoj
	PdpJLWHu2V2k7SxKcqnTK4+fuxkw4sXScm7LDzBJoUsJdnfKwecNJHrcN+BaQoxeJib/kTMdKSs
	XeLyj5xJL7dT7Ylv/adTsof4ZEuKF7QH9B5277yf0/UFTS7eHtcyCKGY20s/OKNeaefYuTdSnD+
	avqTAi9ZyZ9dOAt9gryyg90SBa+eCb1kzGfrqAryAjRS5zhMQQcGMKSszAvXuKRAsu9esnfgwb/
	+ypDFGR2JPGPLHL8hGSAzX8GtEa8o9kWuFvnstFFgCviPc27QZ
X-Received: by 2002:a05:6820:e0ac:b0:71b:cfa4:c1c0 with SMTP id 006d021491bc7-725d81379c2mr205653eaf.46.1797470327994;
        Wed, 16 Dec 2026 17:18:47 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id 46e09a7af769-865961506acsm237538a34.4.2026.12.16.17.18.46
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 16 Dec 2026 17:18:47 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94d50bd21f9so58554085a.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 17:18:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797470326; x=1798075126; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KmmC5HBIG16B0uO0/7gCiAxkI/TFgPQNOlZrHmwchCQ=;
        b=ZtcritWlStVikRdF2zi4RItRt431qQy6ROb9UB+NFalcVOFNnPHgaUed0nP/HiAT74
         ToPSmKkfLy9FQADq7tW948tJzaeVt+Tm8STW7BEvzNFfRf8KMJT/zKXYohX3K62qgs5w
         XYIC+pomNvKTkrASoERD/YPpOwoP4r4+gDPhg=
X-Forwarded-Encrypted: i=1; AL+hErHt7wC1vqeYmKLup4gNKet36tJgn7bcCrqIypk9eyYklYQP8n8JfgEkXdo+xldYTjnIZlErVz8=@vger.kernel.org
X-Received: by 2002:a05:620a:2802:b0:94c:96cb:96d6 with SMTP id af79cd13be357-94f0e9791aemr34254585a.11.1797470326250;
        Wed, 16 Dec 2026 17:18:46 -0800 (PST)
X-Received: by 2002:a05:620a:2802:b0:94c:96cb:96d6 with SMTP id af79cd13be357-94f0e9791aemr34250685a.11.1797470325761;
        Wed, 16 Dec 2026 17:18:45 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94dfe81f958sm193215885a.15.2026.12.16.17.18.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 17:18:44 -0800 (PST)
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
Subject: [PATCH stable 6.18 2/2] net: get rid of net/core/request_sock.c
Date: Wed, 16 Dec 2026 17:18:35 -0800
Message-ID: <20261217011835.3171692-3-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217011835.3171692-1-florian.fainelli@broadcom.com>
References: <20261217011835.3171692-1-florian.fainelli@broadcom.com>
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
index 9ef2099c5426..ea1d8f1bdb98 100644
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

