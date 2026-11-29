Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795993605;
	b=jcDlhF1LW6E1NpCDJbEIbZUQq2v4VUYOsVB8Dl/MdnaO2Qrc2YxA+kGKUSzNdrT8leKJ
	 k1uwwkk7eoSd45ym7iGNbMmspCARgJGJ3P2KfCJ7Tze0plv5MB5HF/+m3xf/KmaUn+2bJ
	 NZplWXcNFI3hiGrz3y+Usb1ty619rQkSPKrNXw6AM+YK6w1jWQEOhGs1AJ8WnBnn+w+xH
	 gvgmEis6A64zp4LsGmD1UYdRRPRaa4C5ZkrNiPf06Q7LGxXP7U8iYSn9s/4/9olId99kA
	 W9VcBcPKAl41vlqVRcRX/SgT8LWwLfccXgz6g4gaxYjd7NDg1bV2I2AkfLAbqNJOiRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795993605;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FsSgxFeWVQdRl8F0VeFkWL97x9OUq0CsR5wlX+PGnlI=;
	b=NjSVQIa9miq5JXLoovSHXfGHUHa3d1YFXOtnnDL+rdu9xpG6apKtCNlYfbkjcM/2rWgv
	 k5wDhYLl0C3EIaOAZW6tJFwVi+kiQGjOoOXJyLB3NRdIMUzS4aWv4/2ei0I+kSkHJVTkU
	 qCrd3wX4jLfsiFUpVvq/xZdsyC/CHnKtwJKUlKJ8ZIBIRhBN4LMhvGfPbywPGey6Lh0ba
	 THEMbEeLfGb1HftR3mYtqIraQEAyMebk1xVsxzaCogbEqiafpWu2yrFmsWHvBKOxG1QOg
	 SR4G75yU8Vuzq9mc/aN/H9h92MvuZ1gnZbpo/yzYAhanskixw0LdI7mBvU8RtzGGEzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u1YEwzXi;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8577A606A689
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 23:06:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8577A606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u1YEwzXi
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-497614c95f0so5493171f8f.1
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 15:06:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795993604; x=1796598404; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FsSgxFeWVQdRl8F0VeFkWL97x9OUq0CsR5wlX+PGnlI=;
        b=u1YEwzXiTb9jJenenbpVlw+jlclFYkj/IHTJl47PZdVSr2pM7rzVc/KWAsfOO1aYcE
         55kRcyRXZhXeNyRwH6Fa3iaOumaNnXgsKDQrIx7iKzmKTwwjWW9lnmwJA8s+22p5Blq4
         PKzgl9DY4pynR74OYCHMl2cT0Ddw8C8q8lv4QupMsmEucY92csgZvI/D4Oq8oedlqtap
         j5goS/GpnGg/d/MjqqXeIwcfOVD/hZ4ljqKokRidri4xbT2C9GIP4cXpDogET2wWKXfB
         mXBCmlh6l6NiNJNN/+EtowGEOFbfHaFLzZnPQ81ftXxTuIZjxK/Yeb7WAWrrM1fY2x/z
         rtAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795993604; x=1796598404;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=FsSgxFeWVQdRl8F0VeFkWL97x9OUq0CsR5wlX+PGnlI=;
        b=J30RJjTy2ZGzB6a1ySHqiCKjiKokUv9Rt2/XsuytnOjZRYsBWW6BlHSAOdMvMLHctl
         0/fqfZ4YCdYP5gIKxrznZoSPhhr3TCVaihBJCfHo7dj2fmaHirP83bgQ7Iq/VeHumNbF
         X8MLwEMWuAsbDVDE9T22aRT6aocWM+/SEbDjbhWNpWORHD/CpqUCX34LxuCXuYslTIzV
         T3RzxdKleAl2FLKffKfVc2r4Mct3zzhCxIulXndsIzoLuOHejkQfLlBquopO9QR36z+h
         krGBdaG6LvgkKUvwUJodeCLKt0Y0bYL9Erk2OHPcGeGjn3m61WWeoT5OwJqsqxtLMxLh
         DqpA==
X-Forwarded-Encrypted: i=1; AL+hErFhVXlyqM9zIGHSDx1Uew2hDNA4gCJRPbZ/MAwEVt+ZDJnaA0jmVWgUVLt5OyqIRdWPKZGLhYg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8h5uYN8sDQSENCZ93qjtAPqQ/6qf0FRXMvroLpV/5idWX2dDHM
	BIdXuWp5uQV7U35RIA++tm6GBFfeIg/CklcEDY2x4NQz1CGbGM6WjKEt
X-Gm-Gg: AZFdTZcgBdLtrimOY1vUGVC3bzhq9s4XRNTXVZGGf82lg/IaymrcGJ0P9JMygmWiI+p
	QzNNE3wBUrKblxbRn35NmwgVhOSyNZYzpjQp1BptoOFbueBgazc2BeCu/WomxPoR4+gYyEnxPm3
	qVz+EmG0fdwuKhUKcYtusuN1lrJcpO6b6Tzzhvxb2AcYwawwI7vBdRaJ40j9cfBc3fYF21i6uKA
	Df5lY6LPL3xShLXlG0MmFjxuMHE3OGmVAPm1Nb3zfd/NOqN1LJnbb31YAlbLRTJtx8bMFwgqSdd
	ZJmcBskFLIduPpZKLv7pJGgHGwQdN+bl/YoE9AOpqVBnbVZphaH6zlJBJrO6PQ5z1PcgO/mp2D/
	YnWj783a3OSeFQYshu/2EsnIJ1XrvScFc7ak2qN9eqqJyJ6iVgDEwpBiQO6yH9neP2lI1rHuO4o
	ETienCfbhce0MOViL0LElxzK3USauEwCCEKZR2UckRqTjg9rXGCX0vvMSH0FruWewxlGAGeDLaq
	oy4taDo3gS3ClT11jih+CDU7GgqbomEBHDFa0Dc+QjRuwd6dfdGMOmalnCsC++C+v8pxhml4RjP
	8IgWJp2+eKdqZPNyNzVG61qIDOJ39iI06Nqhl74TduUfYi9rMUDYR5v4Y+V8pHB3VflX5MVSJpW
	iTzostXn8olKyTkNPZA==
X-Received: by 2002:a05:6000:4024:b0:491:f150:caa7 with SMTP id ffacd0b85a97d-4abb5eac4fdmr64069584f8f.54.1795993603832;
        Sun, 29 Nov 2026 15:06:43 -0800 (PST)
Received: from Ansuel-XPS24 (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ab6c4353d6sm58448894f8f.56.2026.11.29.15.06.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 15:06:43 -0800 (PST)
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
Subject: [PATCH net-next v23 11/15] MAINTAINERS: add myself as PCS subsystem maintainer
Date: Mon, 30 Nov 2026 00:05:41 +0100
Message-ID: <20261129230558.612526-12-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261129230558.612526-1-ansuelsmth@gmail.com>
References: <20261129230558.612526-1-ansuelsmth@gmail.com>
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
index 68d5736ca3cc..835f789b49d8 100644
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

