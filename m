Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442425;
	b=q1CvYNJQruT+RapBuOy8pSEvlvUC8kYgne9RNLS5YLcTxYIN3ZQFeLIZl3+Uzhw99usT
	 Jm+g+4SsXf7k3rOSQbmhFsHCs0PoWA4TSVOQ1dahfvuSdYtsRtv4G84/NL/UdftyUigbU
	 aHVgDwu/3jrJcxbJSzp3ops30ZbNDNlgLRwUQ68g8twIn0zrg3H4GV2MNE3q/R3iF1QeJ
	 e0s//I6wWN9PZYG8cokfqWQ7Az5Q/xn2weBFRtvDvtOB9bFhSoU4uEAh54MfdGNUbBTII
	 NRKcwQj+tPQL1kRhOUphtsRx2pSEiKFWObGdGlouhMC4VOviIAw2VG/6oQTgT2YA8EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442425;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=yW6VVr+CTXV+a/xonsS0NzfVFhYgGywYD5e0Epl1Kl8=;
	b=ZxpeKqWX/QH6Cg8d9K31UKN7VWc2zKl4tgZGvrlRNa+P4NWyomACeCMpkCwu1xFVtnyJ
	 bsKldbOLUVq629elFcP1eWwx82BD+oW4OL4pta4SwNPviOtMd2x9ffrVF1dPWMQ8KT30Y
	 44rYihvhw6j9j0ka1hcZp3ZN/4gD5SklU89dSDx/qZS25vOzflUP8daECODFNQ+KEBMrH
	 akJI0aV+XfQjQD3liWmivfCz8FOEwXZT92vW0lIJUTXa5NWvnRWKZhlDtCVIRXBC+yfH9
	 vOm+muGn2fiaxHt5GR2dQ7b4+huWeUrO79LVer1UN0oAp+FdhbwD3dHNtecZEeUwujw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Nyeb1/Ym";
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 254A5606A326
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 17:33:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 254A5606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nyeb1/Ym
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f53ee71e36so100185ad.2
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 09:33:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797442424; x=1798047224; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yW6VVr+CTXV+a/xonsS0NzfVFhYgGywYD5e0Epl1Kl8=;
        b=Nyeb1/YmFmDHuRgC3r3egMtPIRxFgoxdIWe9nKhEnJJMP74xJbosMrDpvT5m/9wZpk
         RYNW5w+DBnxtXjF+YOZEZQPVPbIZDSS5DZUuAOnf0Z5mBqQsQt4tdxUvmU8qQEoDQFVr
         dIVWBs72xHq6waFt1k6Q2U1pT6kqbqTnxHtTDjuTbaqHxjWVd+AbYGubay6cTtzxM6V7
         fa0jh74NWchsgVSBlF5RrBNyPGJMAUpRr6GNpWzPRC9MS0/YgZChRQ+jU6ZzhaTulS6j
         gGZ2uHAQme4HDcgWRzfENlMyIEGMy4hGAevR0zKlUlwsghOSjo/ZXr9vyhZ0fZn9ZqcR
         oUqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797442424; x=1798047224;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yW6VVr+CTXV+a/xonsS0NzfVFhYgGywYD5e0Epl1Kl8=;
        b=d8h//rL84qQyELP2oy/PeU8Uk3w2LXT4CmVeG28yfOBmWfSk9SUibliteGdc9WowB0
         k2kty133qppGTwgO7RvO4YN8efXAzMxAGvlziQhMmLrcnHHWi1ZaLMR2bsmi3IoDi1Hq
         0ikGPzgwLPJXBVjt1jDHuCpFoUGl5KhO8hYhoqhvQZhZgD9BvWG040Vh/FztN+sAO5I+
         6NTz2FDo7EoC9GquaYBvdtpjKlTykxTP7bZlax+q7ghkDkSW7m2cS3BxStIuifu9ErbF
         Tajvtoyl7G68TB4+ZL/Uh3xOdYyFz/8r6e03LLEYSE8++1wT8HbE1uQaCnPzwD4zp3RX
         wrkw==
X-Gm-Message-State: AB4q+uEct8/QP9PwA3j4/So7i262UgLc8Yl09sqobFV+/1HmznAjyLQJ
	590g010dRBdp+q1c6UUJnO5Sqp0XBvqtK1Ez/ejRO8FJIhGCjSBgtAH9P/BZYA==
X-Gm-Gg: AZFdTZdiHNOs/0N/EnczdKZ5E0NfbLARhqCY/vhfW2zROXCRaf9nS5Eobhsn4wI20of
	pLU0koepH3ZT0mOJ2MffGm3x/HYtdQlJiQOyMEzEgcA8DqK4+KjzG6pW2NwO1IYlajnl0qto4R2
	ZdDO42LyhSe3Tbsvi5ONxJAFYvVDOudtmWbyhkta7OewSZevJegLOi56wvO4dh/nYZb/r5Sea4P
	xJYT4d1DLJG0jdgJKdNLsFib0G+SGtLdF7lrlrZNRw/GvYVRPxyd6qJjFkbK5fQsccbK+E+u+1s
	litTmBJV73FHbPU1qnRqkv+e8/+nLSC2cnmOfu3UDeUK+oxcaJfq4tVctyiJaTLwP97vcbV63+A
	5WERdzgYZLpZ1ai+VbueHfGIXryjvd0pzJsIESMOba1UBhy5KlsF76O623PfqhxRn9oE0/N7avU
	Jz+izODeOc6BcRIOEqKTy7eebQs+bvv6oPPRTFh9bwFBOlloIHmBDgDb2yzLwjk2GsARtRoATPZ
	doBb+7wbCMBYkrbOb7KdJNxfWyFsIhcLZGvbRKgbG1cJsu1xKxnIMRrYpng7HC3Nv824G/0tizV
	PTGmpLj9MLrSKxwuOf13eADfEW1mWZDk4L6iHWJgJe6VUz0tH4LsDDGDV0zmIwLcxNPBCbjks+8
	63g==
X-Received: by 2002:a17:902:d50a:b0:2f1:70a4:7ce with SMTP id d9443c01a7336-2f52132bee8mr28162725ad.48.1797442424214;
        Wed, 16 Dec 2026 09:33:44 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac5:661e:3050::4d0:31])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a56d11sm52497025ad.33.2026.12.16.09.33.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:33:43 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: netdev@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-doc@vger.kernel.org
Subject: [PATCH net-next v2] docs: net: fix claim about ndo_features_check
Date: Thu, 17 Dec 2026 01:33:09 +0800
Message-ID: <20261216173313.3128589-1-mmyangfl@gmail.com>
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

ndo_features_check is not called for every skb that reaches
ndo_start_xmit: pktgen in start_xmit mode and teql call it directly,
netpoll calls ndo_features_check but ignores its result except for VLAN
tag insertion, and skbs produced by software GSO segmentation are not
checked again.

The statement "called for each skb" read as if ndo_start_xmit is
guaranteed to receive a checked skb. Fix the statement.

Fixes: f7d7d7e2a53c ("docs: net: refresh netdev feature guidance")
Signed-off-by: David Yang <mmyangfl@gmail.com>
---
v2:
 - fix the statement by only claiming "xmit needs check"
v1: https://lore.kernel.org/r/20261210204719.1097647-1-mmyangfl@gmail.com
 Documentation/networking/netdev-features.rst | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/Documentation/networking/netdev-features.rst b/Documentation/networking/netdev-features.rst
index f9e1f3921f53..39d20158b691 100644
--- a/Documentation/networking/netdev-features.rst
+++ b/Documentation/networking/netdev-features.rst
@@ -83,11 +83,17 @@ bit in ``ethtool_ops::op_needs_rtnl``. The ethtool core then keeps
 rtnl_lock held across those SET callbacks so the contract above still
 holds.
 
-ndo_features_check is called for each skb before that skb is passed to
-ndo_start_xmit. Driver may perform any non-trivial checks (e.g. exact
+ndo_features_check is called in the core transmit path before the skb is
+passed to ndo_start_xmit. Driver may perform any non-trivial checks (e.g. exact
 header geometry / length) and withdraw features like HW_CSUM or TSO,
 requesting the networking stack to fall back to the software implementation.
 
+ndo_start_xmit must enforce hardware limits itself: not every skb that
+reaches it has passed ndo_features_check, and skbs produced by software
+GSO segmentation are not checked again. Driver must handle any skb that
+reaches ndo_start_xmit, either by falling back to software processing
+or by dropping it safely.
+
 Part III: Implementation hints
 ==============================
 
-- 
2.53.0

