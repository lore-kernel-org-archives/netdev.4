Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795884731;
	b=PUaOqKmvqCS7oM75eJiToffqtqIm2nuzNTUluxDbsweGc5suqlkXcQMv+AUqfHPwB1xC
	 jhAXdREGDwfxURpwMMjIbtD8lcMSEaYK1VhsaijxQXNio522lT556bvp0S+Myl/kPfzYL
	 B/BCoQoQC3ei/+fRvaVrcOJbvREjz6gDuaSBNaY21iHZ+79fLwRvXRUXUgaFl9P45FX/C
	 0kQUsV7NfIyYLcebtjquwQNEWQBVfuZ7lqRxol5gIQVPBiXhv51ivSZcvVuFcyMIoglGD
	 aPJJPjAK7oldTdJ5Poq2pk0GMCCNkRnOg1P5Ltyf5sn/7furAsnSCPIY4sMCb7h9vPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795884731;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wBU8+cAmg3igsvdbEi1eUF0PFheTO8LMlB0mvQPjR/Q=;
	b=ELEQiODtRIilxRPxXL07bFPNDiO0E6OCs6ucBffyJZucA9aWwFA/gDYEcY/AwQhq9I+B
	 1N+7XBkHKyyCI+Yc//NnNl/p0nfuebZ71bkijc0B1xlahfFqE9wAQ5n9JN/CG9kYHfbqj
	 sYbveIQMka+nehugIIO26pUztSmRSkEqZQxpd9xeaTPV1h/vUWQ7QK7cfyAHzWhwOCTbj
	 NbJxksP3zxchjWqorI7PlvUSH2n9anoIWF4PV0fAIaW8j6VmogeDdzd2xlrphEhnZJGWh
	 cxgl2wNyQmbOzL+p0mEq1cKIJgXnv+eMYP+8kSeH0i3o7WhrlBR8a7fNnkxTY4v9S8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=HSKg415n;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5757760A2619
	for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 16:52:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5757760A2619
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=HSKg415n
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c4d427836e9so1185060466b.1
        for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 08:52:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795884729; x=1796489529; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wBU8+cAmg3igsvdbEi1eUF0PFheTO8LMlB0mvQPjR/Q=;
        b=HSKg415ndxYm8VSCkMBcEH45ZWmlTlxYFHGaAptIGCcHZ5/oEsDIEMmdQGzSDJgL9w
         l8Q4TW4QlDSvQ4SOQnkqr8UnhXD7TlYI98wtfoNeEO9YL7hbTfZIh+oqcN/M2xNrvRRo
         gtcRi6CubY+qx+7cTNUmTmjpScMz5rjn/LJyFI9gDDdKegVQSz4Al497aFGhKv9JQW++
         hGh09331a9S70RLvdeogs3irO36LIVs4aWYFdRR/hESswHuGaASVL9WlabO2UIzsAk4R
         rQQ1x01Lh7SycMBfv827F7CcEZWUfkHddeu9JYhn/ZqHBcflQnGmsF1fWgIadSpZ4f4n
         RSCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795884729; x=1796489529;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wBU8+cAmg3igsvdbEi1eUF0PFheTO8LMlB0mvQPjR/Q=;
        b=B97JGuy6IEcUeJOXVpsN29mXFkyKbkXGcbQWn3aFdzJRGk5EBrYgNzy3MC+NY5asLG
         SF3JqzPqKNib9IYxWUtEH0sXlEzOuZAh+V8g7YIekgtKh6bBAcLUsQOcvPo91EhlyR7e
         pX8Ht0lVp/KW4Toi+SCpNn4DGVOf5ev1M7UhRHcb8G1nqWwgTpiYfBc9gn3VLdmZvGIH
         I5IoqeyKWBNeijpOhzuS4CMDS3r+3MSD+2xtwz253a432r8D0/1PUov2WSpYLBntcqdo
         FylEMqFF+FxP50I6aj3p40T5M3rzs8/YP5bvgULIkJz6LydjvN8/GXCb6wUCTQe7VyLQ
         Fm3w==
X-Forwarded-Encrypted: i=1; AL+hErEVtog+ROJUKWnBWN/vbIFEdN1s5C0pTopzF4qQ79ZkPaDS1U3mPd5y1//wKvb448qWE77dGxg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/CI0z+UT/e3hzTcII9eGakRH3CqIMSinpRt7dDTSASSyNsUF/O
	ltJg3yd9cppHJtjf5x66DqcSjNr5MIQ+B+r+LOzYVoADpvEuOQ6yCryYUKGEuKYlcQ==
X-Gm-Gg: AZFdTZekWQ/SSvjAPA72yuFleQlXTK9DZD5Vr8p9PIj8raoAQWCIvoCLofAw/M8jXbL
	ZEPbIFJh+oTWYLYOC8J1ZMdFFV1P1tC/wNsxZrQuw/7FJUepU22PiV33G9aKfw5RrvPypbWh1zv
	5M0nBp2rHJXN2RBoIiBYHBl4U9GaJ+UKl3FtJEl9NMQD4hG8RSYWa0o4UaH2/Q+oq2bnG6rND+V
	b28s+bU6it1k6LiqmPyHcDGDR6dbOAdqHTLqkw0skQBUzOZOG/cmTaiSDpB5au/S1emvmUGUfcd
	offRv0Pa2+s7+Q1u2xG+tNpF0gXuqx54IEUyotef7d0c2gQdoiWc8jyvBGgv6Cb6+9Vy912SL0Q
	6VTvWERq6ie4Kyvn0qFn+INrP+PGVJN1KG/u5ajTMDWmhFtQQNBIVVPHdg/KpQ0afj9/1nygQ/7
	4ZJ0bC0i837TTkuxkmncZlPO92uRvC/MCnrzaCqU9reJkFAavs23GqoSy8tsXAH6jXYqPxACzpH
	Z0pxSL7rFQxgBOD+8GwDqmmtiue4PDkmC+aSmGc4M3EIQrQMTnyk7fgk4jXjkhDTkQcTb9gaR7m
	U0UDS6GDnm/mTkMQ7ti+Tiu+wlJtHYbXmW09tyeMWqKhvcF2p9cws3jj30Nx/wrml46xyKd75PO
	u8+QoDx3IsvZfbr9qn19MGMAMLbDrJZ4yYLwnwKaSrOwcyxzTQSyTQviOvGqqAaNjbbz+7bKZL5
	tQ4M0LSypeO5c3qo+VVeizK+FXGa7z/+Gxr2iuR46eX5avifvz7HWYsxbA+1BTJ2UFMsAjVEjYS
	Y7+YRi7bTdOvutXjMCYwbeL+05UeqgyL4vH0WPojtoQSDr48Rt++XwMNNUL6OxwfjDFwfehJMB9
	uasZEcC/xw9wcQ==
X-Received: by 2002:a17:906:b746:b0:c50:8d2b:4391 with SMTP id a640c23a62f3a-c513ac659d6mr1799294666b.37.1795884728782;
        Sat, 28 Nov 2026 08:52:08 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.145.248])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aea3537sm954627766b.36.2026.11.28.08.52.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 08:52:08 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	=?UTF-8?q?Alvin=20=C5=A0ipraga?= <alvin.sipraga@analog.com>,
	Linus Walleij <linusw@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Pawel Dembicki <paweldembicki@gmail.com>,
	Tobias Waldekranz <tobias@waldekranz.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Russell King <linux@armlinux.org.uk>,
	linux-kernel@vger.kernel.org
Subject: [PATCH net 6/6] net: dsa: keep a bridge number while another tree uses it
Date: Sat, 28 Nov 2026 17:52:05 +0100
Message-ID: <20261128165206.3248835-7-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261128165206.3248835-1-julius@bairaktaris.de>
References: <20261128165206.3248835-1-julius@bairaktaris.de>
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

Bridge numbers are unique across all DSA trees, and a bridge spanning
ports of two trees gets one number, which both trees use.
dsa_port_bridge_destroy() puts the number when the last port of its
own tree leaves the bridge, and dsa_bridge_num_put() clears the bit
unconditionally, so the number is free while the other tree still
offloads the bridge under it. The next bridge that gets a number then
gets the same one: on a tag_8021q switch both bridges share a VLAN, on
mv88e6xxx a cross-chip PVT row, and frames of one reach the ports of
the other.

Clear the bit only when no tree offloads the bridge any more.

Found by an LLM review (Claude), and reproduced in QEMU with dsa_loop.

Fixes: f5e165e72b29 ("net: dsa: track unique bridge numbers across all DSA switch trees")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 net/dsa/dsa.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/net/dsa/dsa.c b/net/dsa/dsa.c
index 67b5d2c42fb..bcb398615fc 100644
--- a/net/dsa/dsa.c
+++ b/net/dsa/dsa.c
@@ -177,10 +177,13 @@ unsigned int dsa_bridge_num_get(const struct net_device *bridge_dev, int max)
 void dsa_bridge_num_put(const struct net_device *bridge_dev,
 			unsigned int bridge_num)
 {
-	/* Since we refcount bridges, we know that when we call this function
-	 * it is no longer in use, so we can just go ahead and remove it from
-	 * the bit mask.
+	/* The bridge is no longer offloaded by the tree that calls this, but
+	 * the number is global: another tree may still offload the bridge
+	 * under it.
 	 */
+	if (dsa_bridge_num_find(bridge_dev) == bridge_num)
+		return;
+
 	clear_bit(bridge_num, &dsa_fwd_offloading_bridges);
 }
 
-- 
2.53.0

