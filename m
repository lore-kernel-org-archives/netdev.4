Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844436;
	b=yFBHWX6uW10bcpigvEpL041BgiE0jybM8pbAItuOcbHP5aG9Ogd1huIRd7Cc+Fo6v5kC
	 8WOlgkifPnVtQ+mk/dsafl4WNMVMKT3PvVJFvf1K7SVWA8EY7fe4MCKr9jfs6umTfJeu+
	 kJoAAOeReg3O/f+fEFI4WY8qx7oBZICDXmeLj1nu4Ds69Cm4PRvYu9AGE1vgwCJlMcUxZ
	 FwCsAI+sRT9pexXoxsSWOx3m+NsB71zQ5Wki5hilEu1xIL9207UP9o0d9AyPcpmzr0l7N
	 ne/f4iAj+/LVcDRPKE/rN8SPnN/9vYfJKT5puC5FHKHrsZy7s3AW4wH1ogdhiu/4GFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844436;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=claaAG3/qXAvQidBhXpGlDYiiSxyGzYAoE9VNMc6rjw=;
	b=TnhPJ3XxepJzcoULdyS9Ja5beYiV0WJwnHpvkWCc7MKMp51r6U7h3gdgHWkARtqXDXqq
	 mz00K2Z5u+eKeb1qI8EyRmoQgmEXcoBm1BU8vX1GLW1/2xdVgFDX6fSASjAQK6n0uqxSs
	 AxlNwruzt1lhXVnilsvRuExi4lOVbJgiNTBXgM+JgcHeYf6sylGqLCuro2xQEMPirUn1m
	 SRTOtPLOffnrk1b1LaWQlrz//yzhA0GQjGdffECjW2Cae0/+AVSIJPHBACF6XdnyRNysG
	 RqTV8o7HkoZmzCsVl7L0xN1HYhuy2JZWMzlMT+ehQmc9pBypYoaNyrZAngxMhEvqC6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IBREDLlF;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B0C060A5BD0
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 19:27:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B0C060A5BD0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IBREDLlF
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso897282f8f.2
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 11:27:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796844435; x=1797449235; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=claaAG3/qXAvQidBhXpGlDYiiSxyGzYAoE9VNMc6rjw=;
        b=IBREDLlFwbZn/smaTneNRBgw2fFVaDDZgili6rvybTkRLKlJOPSgIjEfGc275Ispk9
         SEzf1H6+g7wdN1AfoG8Y1tVhjef120Zf8iFV7UWxqBa7uRPvr0ehaDwyrRiLCt/BtU5Z
         Dgq5wsMITuOkfRwclW36N1y/WfMdYa1YQD77uHzIjTXuW4U1g7P4qXRxxVEfZPMb3fjq
         ZdM4F1t1nH8iqUfG8KRY8CT0mKDkjs6ACGrv5dG/34Qlq+7pYUVVffT1ZvpfRmXE+aey
         DV9IVO3YWvmuTswWYmNNKAVZjA8I/c6ZGwO/lt9/5+8lzfVI64lPqJQNQ4Hi8OdhffYo
         /VIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844435; x=1797449235;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=claaAG3/qXAvQidBhXpGlDYiiSxyGzYAoE9VNMc6rjw=;
        b=vF3cOcT4orAg/hORN6AhiXV/B6T01hdjmRUTPICL4/JvNKhFaUqbG1b1b3CMIZ5qS1
         smvER98iHQZcl8Rt0Vuy33GB715nb92otkRu6a+bXM11wgn3F+EIJTiuzt1wQdJmDnrS
         pecFCuCv8cVeqENt6Ovurl/k/5L/Dt3I3RUC1wVFKJS/LpPssr82HP1M5hJWZAvD58RK
         0rYtfCqvD6MLQR13RklN3LtbJvBgn/ztozfE+sAi71RTFSQ2IAxCh83JRG/OUzw0nfmG
         6PuAX+Wtmc9GJKE9Wz8MRX92nUBM9jFf7DT7nnsjcGb9S82cjIc1gSv+J3pw80p0n1fW
         T1LQ==
X-Forwarded-Encrypted: i=1; AL+hErGG/0IcuOchTCPQfIkBD5AUFcc2rz0gDjv0fhsr3z1QRrLTev1VCpe+E1Z+J4lKHiO4hCv4L3I=@vger.kernel.org
X-Gm-Message-State: AB4q+uHKSB/FA4jEMXRSYKXDF5sg9QrSdVQKHmFwsBnMHQj5NTq1cPGt
	Cy8hMvuiJyJpV9Jzt8jGf6RUZvSJ2w2j4DNfaMD1o5T23TncwK8/Xwdk
X-Gm-Gg: AZFdTZf2b9PyOA1bVKpeSDgexJVEU+mshGRhmGbPJxoXVXESs0AFL82dedCq+8l4ROn
	E6Mg7sXaeARRKRc2QyHHS7L8nTdpd7ZxTeFtRuETC8TpQ2M+o9lui3mCXVqL3NLGMMbBChLL+If
	C3uIyvpK5IqIh8V3+G9Uk3An2jVcI9u7al48KTOH1FiwvgeZT7At4v22T68Wq/hii+7mKrwav+f
	xASbD4wFtgipOjXwEMbVNgkFvF2NU9e7eU2ywLxzA0fLL24t01l1nb1v0gRGDPdtx0YGZxxp5M4
	Ws7x6k9pqtRHGF//tQnasA6pqy9pY/5RKX5ZbyrtJDWOCqTk9Vo27PWMdPB0FpmE8hVESKCRZ3y
	PqBxZ2IcUBjlwvmirwO8OsWZROL7m9aAaTV+qcTc+dtpMJXXYJlH+bvynE25ocOSued0gS6IPuz
	37RuikLT9ME7xee7f6SiYTvbxnQ4tRL+WbwwZliwZ45xwMFE39VkkD/jxETg8vwF5Jkzj7ESvTE
	Qbtk6mTVwaPJJbHEqa2h1lbwIUnReMWS8y7Em90cD+B6c7cp2TVz+kG81A7XJlnuAbKDG6TzyQ7
	5tyIZbTIOM5Z3DrfccB0yMDZIxzpuy8t/4TGXceeMt2CazE3hXo1mbMBPGlz9b9bswyw+Z6900i
	srFxDZOcJJGJlxHQwuzxBXwb7Zd7GaXKVMA==
X-Received: by 2002:a5d:5888:0:b0:4c3:c220:c1a0 with SMTP id ffacd0b85a97d-4e04daef9fbmr6651195f8f.56.1796844434990;
        Wed, 09 Dec 2026 11:27:14 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e029007665sm8658055f8f.38.2026.12.09.11.27.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:27:14 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	"Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	llvm@lists.linux.dev
Subject: [PATCH net-next v25 11/15] MAINTAINERS: add myself as PCS subsystem maintainer
Date: Wed,  9 Dec 2026 20:26:35 +0100
Message-ID: <20261209192644.816952-12-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261209192644.816952-1-ansuelsmth@gmail.com>
References: <20261209192644.816952-1-ansuelsmth@gmail.com>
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

List all the files of the Ethernet PCS subsystem and add myself as
maintainer.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 MAINTAINERS | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index bfa5a7248973..a642823993c3 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -10036,6 +10036,15 @@ F:	include/uapi/linux/if_bridge.h
 F:	include/linux/netfilter_bridge/
 F:	net/bridge/
 
+ETHERNET PCS SUBSYSTEM
+M:	Christian Marangi <ansuelsmth@gmail.com>
+L:	netdev@vger.kernel.org
+S:	Maintained
+F:	Documentation/networking/pcs.rst
+F:	drivers/net/pcs/pcs.c
+F:	include/linux/pcs/pcs-provider.h
+F:	include/linux/pcs/pcs.h
+
 ETHERNET PHY LIBRARY
 M:	Andrew Lunn <andrew@lunn.ch>
 M:	Heiner Kallweit <hkallweit1@gmail.com>
-- 
2.55.0

