Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797189632;
	b=gMyEqU1zcmTfNVGqZWOypHy5Y0UoLsiTE7FwwFnzxEkhQL628NhlLA6F09hqlJjevHtY
	 eQziPsPz4VvEFuicCpWZElurUx/orjOuj0by68lzIPfHWTpcH9Qeq4N6SFJQdRzELjECU
	 JV5/8ZPh4+YiHUjvc03i3wJvXyt4e0gF5zJVBtKz8/NIACJHfkfpJXCmaR4iWuW2iqrhR
	 2jbrlje5LeAe+RHkEG0DyZUkNK/2zIrmsVvGPilsHIX1e5OIVZ9qXZioT+oeiSV0HMUXv
	 bUacdNH4NbYVgME/qeIHK5ML/lMyjJ6hls7Qt1GFpK0qYtI19NSirURg7uRD13hdR2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797189632;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=2pGWcHDwgtkRZD3aD07+28lTOKCC2x+4e74or7AqW+o=;
	b=wg069yMKbLynSKHN6NRo0rMXbXwsdCJe7p7U2hDaEY0CurN42PM22xbOp/zqRiYrynls
	 k1ft/a3IrntTBrUdq2QIsPn4ynE7USbb3o+Hr5qr8SvTLWp4acae9qtLIoSUUEhIyS5P7
	 Yyy28Zx11u2cO+mrpNzYbVyjtoQC6b6JF9cQg2OuMQZug4bwD7Fmt3Dpwn3pKdx1J668g
	 NrG8vpzSFVEH6ukcxvVGzdE5fYQh7V5tm2DJ8xJZDDiyRI2+HjjyuZHCGID+douJqC2gQ
	 IyJvKDyzkYAQfjLQYM7tEcHJ4GtwMMKWa4ZK1QR6TTeDXs4LHQZO36/FUbl/JPFxv9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=k3PC7kYg;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0388A606A31D
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 19:20:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0388A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=k3PC7kYg
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cc4be0e5351so1852869a12.0
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 11:20:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797189631; x=1797794431; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2pGWcHDwgtkRZD3aD07+28lTOKCC2x+4e74or7AqW+o=;
        b=k3PC7kYgXAzvwr6WbBaL4b0kAeFcpBfzf0vZniR1GwLiA9WPqm1ZJv0CGWokoahJSw
         8qFF7K5nYzVLFN6nOsjbeo171OYwNMU5K3oLOVPNk7rqe4nHyla+HScTci7ZgtVQL56l
         uSMV2HJrm5K318sZ8soV9oIz8QDSMRDCxVyjhHpSMAJjTSiXfQYKqlKo0ZY0Cjhp2/v0
         yoLu0GrnpDF2C+LP2SljOR3LklW5IG3vuxNSgYQjQn2eJhiQfZK1V0aUnRc1jgHd/ht9
         iAtxqCISq5uKgKCdRJvFd8sMpCo8Z7CusdQt8soU4Jxt1Mcp6fW8reOgh6X1QLMcfWYi
         S0HQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797189631; x=1797794431;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2pGWcHDwgtkRZD3aD07+28lTOKCC2x+4e74or7AqW+o=;
        b=YA4joCM5cBjj/Wxk8PytdfdY2NlAaKsPZphKVvn7N2gJ5QNMgWD2aYh/GMz5WXjyVt
         YueXPNr7ybq3t8rvn+OVWA/OJ/1/2OiTFRMuhLHmcUQvwOgJ5CPoJh3fX/Y4kB0n9yJt
         cjLkFM1ErpBG9G8yV9Q0Nf3T3ZrU7iFwu0q4pybRiSKz5Nq93t7rgw8f9x8poDSZp6BR
         Bh4KmuCHvbi6B83pkqOWz49aJ7fVMqXOtBx9ELMylr0DWmWgeqW4AATQQDPdaI+9TynQ
         qGcobDLZaKnKlAZkddSqxfVbeZoJ+7xA/T7hIwN45mP1fAYN+eddEpPGP+O8t7rZOIdH
         ES3w==
X-Gm-Message-State: APuU4Z8eWwAPJLkyhE581+r88STHIeaIvH+e1R+SRF1mg4CvsjqaLyEO
	JJPnt3iNHW6d7Z/vA7VMOmDlbxKUC5FJUp44PHVYMi847fZsgcak0pci7nMIUI7SIjmcvepo0fk
	U6boR9cU=
X-Gm-Gg: AZFdTZePne79xfPtSkqR2nXpJMsjh/0GziMQ+j6xIeEz2qBwHGZ8YUDU8h3X5np3mcZ
	JBKu3MYKNzDyZWPCW6GhpLgXPXcrAqMufDc/8Ri4kDTRtw5FyYmQWfrDA+VbktqY4R/kklubTCX
	YPqlmrt+EOP7ZaxPzDBPtrCfcxcFRfh5Z9BYyv+a9URbOPz/vZS63uOnPdANK4czzX7JhT3rEH5
	KsvqEuKBd/960ysYqpcc+KvhI9VlQtFMc6mE1YitjYxyRYOtwDFPOAY2lvGsQ2Zg0blYdyUYM/W
	rojKWlESX5AOcF7CjZ5ysgkjg/X4F7uApWZotHEYBsyUogM3RhI6a/IMFiGJZ/Y3Wt4FnbcHzNk
	kOfnce9n5bG9Fezl6Y2TPBTpj9D6nxjn5s/G28q80Ezk34dwr0T33p8Dt2k8NjAwCGv9rbXQsU+
	eFCCBpC8cH+GvB4BMnOcBVS0uL2LpkMX9pxwaffW//nMgp69IxrZ/JytRJhihLxfqh+ZeAQe5qh
	mzq0RpQZQgGyQSO68h7pMiyoeKDaruiLMtJ8MRDz4aZcZCy+MdWPhhVc7BRUDXdpb2XnnHm78+n
	GrNBO6EygH2WCUi/9OenW94irYjqKDUM7sfm9CwriM3ib+loem54+xGF+OaSmAMXR6GkJHzNph5
	XP3Wlx2Z7iD1szQ==
X-Received: by 2002:a05:6372:4581:b0:424:d6d0:ba42 with SMTP id adf61e73a8af0-424d6e02199mr989074637.68.1797189631311;
        Sun, 13 Dec 2026 11:20:31 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbf20d8sm1396531a12.25.2026.12.13.11.20.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 11:20:30 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2 v2 1/2] ip xfrm: drop dead buffer size comment
Date: Sun, 13 Dec 2026 11:19:49 -0800
Message-ID: <20261213192029.1501441-1-stephen@networkplumber.org>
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

