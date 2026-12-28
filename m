Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492998;
	b=GveAUaytPYfoFuJC96PJmUNS5414EAcpRC8gghQBcdV0vEwaFsgFfJec+3+q9cO60w1r
	 wB7glJ9WBPWAAybUT0Cd2LqdBsjucZBVItfR7L7e/8kSUvjDJtOVOZ1z1u4Pt/8mVLghw
	 4gZ8HFwqgMOWWYnK08OoWuiQt5A/J68OB4Ojmp+Ue8x4pw0Y3sQobrivXYFCPfFPprcRH
	 Dk8ei/i05o46l9DzbU/Mj6IfZFVUHHG+v2ac9d+bAp8xGydboysXpO0hGCifnJPtEkEFE
	 y6UEKWEc92n5+WnHgbLSz208BmAEzf5WMuY/g0bnnjIJ2+IRpDjgHlXMNN/Sby6Npcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492998;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=oN4sgoK103dLPfCrZallIusL5HxEDgeO5y/aL4DXHEY=;
	b=HM7prtui3IxOBwcTkTvxWM45y2C/SzHlLiRkEXnOJ1z9hDkjDhwnIXGW2n7SJZrCsiVk
	 pKObSVl53Q9eQxfbbl4xY9zbzpF69KAH5Rg8UrjGDE9JpIYwGOW8nB9MqHHt6i8PUZGE4
	 dBknK10BaTMImpJj+CAqdiRgDLok41bxF5vCbUtn4zA+cKQKK5TKH/Uq9FTNcpYlwvsI/
	 X9q1G7SX2AWQwIfgTnKeZMnCsJgAIDCtPCdSS/l9gfFkBUnL5cJw7XFR+fFzdCI+1cIYD
	 9INwGpF14ddCqTaxQRN/UsWV5ZVlnjZhOBUzvWocELcj+EmB0kP+pU5NlyF8JaMVgCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UHCCUeGH;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71FDF606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 21:23:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71FDF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UHCCUeGH
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ef78b685b8so4475037f8f.3
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 13:23:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492997; x=1799097797; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oN4sgoK103dLPfCrZallIusL5HxEDgeO5y/aL4DXHEY=;
        b=UHCCUeGHcxrQyLEoD9ncmIkN//uW+guT/Qns1ovsjlXxvTKJMcjlYe5u13MXDCfvw/
         sqPP4S2OEavl7P72ca03CqNKajWCRsHsxsi1X7XKSOabCJKmAG8JVKdVoQYfeJaQ6DDw
         83VIdKqY2avXOiprjP6SvjNV2wkI05wQJS5LrDzYUCMybe0edQ3A/4dhlBfgxsceqI82
         7T5kNx/so/TcJ3wNxUVphgxXjXA5HPi+sOw0IH4F85Nh/rOQF7vpU9H9bePxfQT52AzC
         dVUz7oCXEnLQgfy0TvDPRSGV9hGcahDzF+e0kiDC243J0M4ta/HZYfeY8VcgEIEJyWod
         gXkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492997; x=1799097797;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oN4sgoK103dLPfCrZallIusL5HxEDgeO5y/aL4DXHEY=;
        b=ycu6hXYuEC7lgAvpPqjpcLuZiCy20z/4pOR2fVB4S6yTsQCSENeaxBBzfnIe5wd55a
         64XYggiE7z/eG4UaiIZh33p9ep80nJcPckf0jIKmqq+rrd4CwOk3OY2iBJkbNkQ2UAaU
         uqEwUElJDwU8pcqsTX9LSgFGLtnVzRjjhr5t7mpaqlHWnVDWRGGnuYcUZYY8x0e9Ravi
         lwV9OAqTIUwdNoAxDdQui8i6m704yNTwoXfsU5CLBHzhUEwGIyoLS/gamswUAxigXxmW
         8KEVcX0ejQZScKsiLbKopwnMBo+1ejvojXAGjffPh/DREZvQEzC99ExkfA98QIf1N4hp
         pHUw==
X-Forwarded-Encrypted: i=1; AL+hErFZYIj09mmDHYVqO/gXNUaTtCx2fft5/IlmGrcBBpU3WQA4tl3WKQkjkTDf1J9g0b64H7GCeVU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGkvYykk4997s0C+ZTuzNJhlqAblRBcEbKl1CqLnn/xK8oXENgI
	MIolMrnL98vZVV7dTjzx7QutO24+QkaCb9ZGyq8NMEs1rFF7iQRvgccq
X-Gm-Gg: AZFdTZdVXGNKPiWUhref38SY4G8uBseZbxBGENsI6XT9eGuDlveoGdqhRLVGXOUZg1S
	gBwInp9gld/C+qVPlSApGhl6j9iMxJm7NzrEQ/opBb0Ng1XvWACD0/gzoV/nMfI6p/BfyEkHcL3
	lQQLTBN+hODzdakJ1yGar516JTc7HF9mDIXFw4Qz06VjLgZjugqAIfyuyTrjIt33JfpxnuxbwhJ
	GVJprSgHXIpiZrT5FU0E6NR7sES2pImIj+kyv4sL6dwc2Kf56Jaw0MjxKyN9v9Mw1fi/HVkmD4y
	ys7By8+umz02J4WyQz1jxgqWbAragGbdjHS69ZvurMsyvao596AnZWab2a8t0xPgkbBN1dK7XrO
	nsZWaVS5awt1b5XjpsUaDRJ1xHUG1aoQ+3m++Nr7z36Gra/Apbm1XOCZYh/Y4j3bLOtpTDl2WOG
	eVwtpvf7BXgXxu13pYQBQGAOWaGQyBDLdo73ZJbpQ4jFFB1TgvyehR8vPhkckuZf1gmQis9XT2x
	Xq8RnOCWmqfE5/7Zin3GSGB1FZyxN8UHHfCMpddpCbsRIHUXUnOMLr/rSl3IBQUYJeoA1BKCoKi
	0a9iUOrOWT7435ftLQIGwocPrt4kJ0cK8dV+5+cUYyx/9u/y/A==
X-Received: by 2002:a05:6000:290c:b0:4eb:67e3:f272 with SMTP id ffacd0b85a97d-4f00dc0458amr31017035f8f.36.1798492996746;
        Mon, 28 Dec 2026 13:23:16 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1413a3713sm36599462f8f.11.2026.12.28.13.23.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:23:16 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org
Subject: [PATCH net] net/sched: cls_route: store fastmap entries under the full id
Date: Mon, 28 Dec 2026 23:26:07 +0300
Message-ID: <20261228212134.413346-1-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.98.0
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
Content-Transfer-Encoding: 8bit

route4_classify() clears the lower half of id before it searches the
table for wildcard destinations, and stores the result in the fastmap
under this masked id. A later packet whose realm equals the masked id
hits that entry and gets the wrong class. Packets that match a wildcard
filter never hit the cache, because their lookup uses the full id.

Use the original dst->tclassid as the key.

Found by Sashiko. Reproduced in QEMU: packets to one destination are
classified to 1:1, then to 1:3 after another realm was seen.
With this patch they stay in 1:1.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
 net/sched/cls_route.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/sched/cls_route.c b/net/sched/cls_route.c
index 6f8b4a98bb..b1279a5980 100644
--- a/net/sched/cls_route.c
+++ b/net/sched/cls_route.c
@@ -125,7 +125,7 @@ static inline int route4_hash_wild(void)
 		}						\
 		return r;					\
 	} else if (!dont_cache)					\
-		route4_set_fastmap(head, id, iif, f);		\
+		route4_set_fastmap(head, dst->tclassid, iif, f); \
 	return 0;						\
 }
 
@@ -194,7 +194,7 @@ TC_INDIRECT_SCOPE int route4_classify(struct sk_buff *skb,
 	}
 
 	if (!dont_cache)
-		route4_set_fastmap(head, id, iif, ROUTE4_FAILURE);
+		route4_set_fastmap(head, dst->tclassid, iif, ROUTE4_FAILURE);
 failure:
 	return -1;
 }

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.43.0

