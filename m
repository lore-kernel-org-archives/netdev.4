Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737794;
	b=JS4+AM/HBn6l0jk64KPOPWnZKPn1M6pNYqItGm9KN4ASS3rKwQwbY1fxTra/iOWI+jfx
	 f13t+7sJFqD6ZtIv8x+RQexXkCuJLBtxFLGrnqZeDqdLX9wmY4tts/bQhOmvzHfH2bTxv
	 WL0UN/Ew8XvMegdWUigIZhezFSD6pzbst2S4EaaXtTvmsFG7Fw9kMOTSCxcscviouvRIy
	 3CX/1gG6VjP4tTfu1oS5ouN/UE81sDE0HkltuUurTgeNCjE/tYywCCgJLRaerT7IGZFSu
	 FR+MuJclET/1v8j2RtlCGLPFwQ8WlLN21LlB8ygfBRLN3+rXTiF0jFr/rl2cerBP03g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737794;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=claaAG3/qXAvQidBhXpGlDYiiSxyGzYAoE9VNMc6rjw=;
	b=ugLxGv0WsldDHH5/D+1+MxqH4mHQm9rjiN83WuTRk9MI1s+RKn0UBGsxfvuy9Up4/1XF
	 DD8XNdn0WsAdqUVah/ZklBH81Qxtd0F3EST5IrYIOKMwH5r6P4yvlUkZ+gLClyuxh0qzV
	 wETj7uDRzavRFzz32KtiZgXpJYvuIRne7ctNiO8AMxbbV5plJD4rpmN+lyMws2bCCluCT
	 kIPzmjP9qL2/XR3CeC6dOvnVWhXYWQNT380RYbNZSPQ+ibiFWK3kkAXuiOcR6MY9EldZ8
	 gU4LCPXM4XPxoOe1OxlewDBLpc2c+A4r/zfGkwBiWbg/VURtX52DML5bBkDi0wkE+yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BnYxVCHd;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A0F060A3823
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 13:49:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A0F060A3823
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BnYxVCHd
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb69f5b161so28621205e9.0
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 05:49:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796737792; x=1797342592; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=claaAG3/qXAvQidBhXpGlDYiiSxyGzYAoE9VNMc6rjw=;
        b=BnYxVCHdjByyLua/E5tVcuCZkvMI54ce0lyVEU6jqKOOr6Pe7CGWAI4Mg3I2N282xM
         169rKtqA+ZgQwCsw3SW7hNZI1yILlAOsJWjk7LR6WIO02LD+PNdpCdLLKr5PrVw3ITv6
         WZPsUrPhiwvq4XlZh5Rlvqy7Hng4V7/832jKUw534A2BlX4b2kXS/z+2OrDN38I0wgxF
         vHBUQrwhaOZixn1IdNp6kchb3+KSPlkpPUdDI9c+CQzvLXHOfqxIZnH2O4ROCnJ408yr
         8hXKINMbpJ5Gig3WeQZN0m7It/Dtk1Jh2MsDpC+52fjzXKQqFlm5aPwcUCXltPV7ZUzJ
         HiKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796737792; x=1797342592;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=claaAG3/qXAvQidBhXpGlDYiiSxyGzYAoE9VNMc6rjw=;
        b=DAkmkc7on5OmIKtkmWx/sAWEFNGRdwO8dHhn3FbSXyMYdqD58Y7mx0anEYMN8HE9Xj
         nUUQP6QpAFU9SCvcL3BQYJ2M3a1QJnp1XTnlStZyzs8JvsYckvp1/dOnnK74R+ROft99
         ey3rkgr2KWB/Ox4j3fFBQYuA733S/AJ3b6EgYVYRllyFPdkON5SGs3XfEA+2OO6wpIbt
         iFqjwqHHOHFNHgGtBA5j55dkjgRNNLBqzFUx9fYS7hlbDXuV6xYqqgw+gMVUV7GJ8Kzb
         nmKK4m5Blz6Y+C17TxcTEcGRi/Okd9Dl3QLvz4JFH/aiZ6yoS+PmffWpUT0aFU/NRcF/
         spSQ==
X-Forwarded-Encrypted: i=1; AL+hErHP1gvc5L4UfKB1ctjpCkI80tk1GR6/WWk/YPIx1ip1cBvoQKZ+SM8IISCvgCD5EHa14/5N/G8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8grGzdgU5oNFPTHE7opDC+71mPSe6rNZGoWcegs5CHDRXtRO/o
	Wx48UzCT/rj6FmHa7ZqUKvksjq5jdIbDsxqUM7nNR/X0lKi3LCqrg8ms
X-Gm-Gg: AZFdTZcUGzjurBTpBS0Mq6pGOYPBjnIVfXOdPsDCizX1utF8ylE0SJ7tXBRLr5ZO5MN
	rh7hNMt1M+OOACmH1ZE7Jcw+OjmN93as1KIoi7xd84VNQ8BUFAYDKJAuk+UtvxQ1SYHGWtMMoxq
	mR7rsp2Uu6AzZ48/MlH4DH5k2yLbLRUUJOKX+zv6x5//4Ki7FvuKHJ8kIevHebDe5d5STVs1uvf
	kALbVyP2UfppMHomIlWGSOOUNlZgAlySw4llHMkSrJhAX4KA1wrycPsQzkl7c+Y+qfrndeS/dFe
	8/OHaNLT1KPo3rWxqk6j4VfPL43FnPQiUqsH8SmOe/CYOq3JtxN4D9PAfxl3LczfZSIwxJVpJAi
	QkuLRFAg4P6CovEouHtDXJq3eGQ3mnysb/XIl43ut8va56d5gqGKeswuctgFK5wdiC+nS0W5XaH
	K8clAcmSmZdEybZtUMaeD6UaPhFiSOGz4wqW6ekep6f4I3vd5JTXdjYpuN4nkmZrPoZ1/ExpgWl
	tDBcScoci9xQO4BXaFu9v1XXmUjvBotkm7lZHwDcmkO3TRBlt1iCeYF5N28uqeZIjysOHzq+9EJ
	AkFJ/UEO/oruN8T8im9PgepVPkOiWsBfkV59eHLYOamImiVvGB+N5xtnLq11q27UfKUU+mxyjpq
	creq8Avn92qmeQ4ybdA==
X-Received: by 2002:a05:600c:848d:b0:4bb:694e:496c with SMTP id 5b1f17b1804b1-4bbeb8ae760mr259866225e9.22.1796737792555;
        Tue, 08 Dec 2026 05:49:52 -0800 (PST)
Received: from Ansuel-XPS24 (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc078c209asm65540335e9.1.2026.12.08.05.49.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:49:52 -0800 (PST)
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
Subject: [PATCH net-next v24 11/15] MAINTAINERS: add myself as PCS subsystem maintainer
Date: Tue,  8 Dec 2026 14:49:05 +0100
Message-ID: <20261208134922.236684-12-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261208134922.236684-1-ansuelsmth@gmail.com>
References: <20261208134922.236684-1-ansuelsmth@gmail.com>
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

