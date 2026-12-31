Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798739738;
	b=CmQH5DAQTS9VlcxPY2GaHLvway0GrVSBBE5B5ifWIdqTagZkSFht2bqAxkyDUv77nTY9
	 vkCALQyUOkGhmUyXTo91YI5lpwmsnNtHemv2P6GiUxIUxs/cY2yrV8uyoCjpgyt+IJYMZ
	 eoJDaSAZCt5OvZk5/SanAFOaPxIygnpYwa0Ko4YDI38fZOyU5AoPXwONx1/xKBiaLqlfk
	 L3FQjSULYrfoI9Jnveki3M8mctRUnIaXkmNBpbYZXc/YtLxzqvMaVeWGyX6EI8EJiViCu
	 ntLl/tkPgzI4zwbt8saQ+k/hysWwP87zvhptDb2nQE7YMpvsDVrIW+t7SjZT2ol1Gqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798739738;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=pxG/rZtwm2j8r66CCwoMblEqh2924JPycA0AqUnqm38=;
	b=19rMwW+9/Y00dkiHSb6/5zFC4ax0rEHqZCIqo7BcPf3eKaZ5cVu62JZ3biBKX8FSU4Rh
	 kyTTCjoNIWcmg4JcR0NDAnLIiyMvFxPH4hpCaJ4J5rDqMObckHpxaKwkvSfSJ3ZYcYaKf
	 lGPzRg2i/6tB5pbF8qHcJz1ntyqC7tBumTnbnUjUz8TXAFn6i0ERhG2SHOvWFyayzduNw
	 96piTGq+VIJM/WU4GuFavi7rOk5xBSVDL3+tC+xjMhucSqmYcAps9P78VDYFurFlSb33I
	 iS39XCr/mPCFwXb5fEfp7nGDWbbSw+RfONCmkvTBtvWtMssf6DyLIbOHpNP8X0BA/7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JYXgoHk6;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DB4A606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 17:55:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DB4A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JYXgoHk6
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bf49fea8a8so4342695e9.0
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 09:55:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798739737; x=1799344537; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pxG/rZtwm2j8r66CCwoMblEqh2924JPycA0AqUnqm38=;
        b=JYXgoHk60YCpI/0po4pSs1Ac3Qao1hMTzcO0OxFIJAUO+AWMciFNw9/T/VAMwJh3El
         utdWQB+fHJTxIaEGFKO0ockkc+SaFr10BOY72V9C2TyeCbexRoTS/o8O17Upv0Wn7xhT
         FB0rxDdWWXcRosfjjnPugBglKtUNSCfLwIVPoc3ZM8wvXNuVQiF0uYOrK3asoKT8PdaO
         7sNm3j+dm4ZOGm4rb5LxOjFaMqt/Sgboa+oAo3QOYJ+Gwme8xGxFBqhEhgpogJfcnjDK
         QJL/he33DtIlFnccfs88PErP44YXs2mU3okQ3u2irclAMRAYJUyipy7Kora5qCJahIif
         bP6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798739737; x=1799344537;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pxG/rZtwm2j8r66CCwoMblEqh2924JPycA0AqUnqm38=;
        b=z0H+X6WKF/Tk/eZGlUWJNlmyqSpFjradmNAVxDgkuHUtq9UIe5oZ8VQDi+H7Hl6tR/
         WNXXdmlfLMxn1PmoYOEur4BLbb3q/VweedcjDtAR6D7AHC/5+vkipz6mnjl+hZO4mHDj
         dq48j4eyNqK/YPPZp7NvkO2DlDApv+MWCc72OoeMXpVVDuT9PGMBU5kxwIPY1EyZnheX
         nK64Rb5vcZtKcxUHILnSmO5q0EpB9ZEbnq5B2W2GduU8058X+lONdNNEW7ZbLMwIUwX/
         UoHnSLfSPv5tccJejVr64rbL+jk2gzH+os9SIj72arUYW1/Kkju9rkYotmXTQNkOCO0F
         XEGQ==
X-Forwarded-Encrypted: i=1; AL+hErFBuFMxnipGrLLDVQ+0HzJnk8zUXjLj6KAj0ynskd1qgyJ35F8fXykewTyvzUi+0DV41LjF6yM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEumngZC9yVkO3ehkDnLVt7QoholEMZi9o5gxRgFBUKDs3q9dMX
	FbGDlHhL+dONzLrpadrJ7UxOA/oyOsxp5+k6Fn0NwuIFfbSeS0oDU4nw
X-Gm-Gg: AZFdTZcMJs+MOOXT3h05X85eONxX8ZRcFQidsq6Z2t5D6ID2PILXUGFhwigwOl9bY3N
	F7ZqRGnRqo9hvBMzFB1Jd/M7RPuTxViTdypqjTvywXDTKpVnxS/ELZQb8mCUssEPWdQ/8E1h/J/
	kLnolUx5ViprC60d1rygci3uGJAoLRZXIpngX/8dCkBl74Zav0KsH+LHZBzdsFnGsqdJ6D3IhNy
	ESvhFpEP/HKna5K2HgseM6kEjESn2dMGwmaWoLGla0b+g73yrd/qXWgWfMMNVCb7IKXXgVcc31C
	M+05qrV05LSecASdDFS+mknDQW+nxNCl3XWphJwH64P1YADlEV+DwkV3HfxsAlDjPU+HjraXJmt
	lpQynx6L/bnWknD11m5US48wXcF7DrslGnl7+wHJm2XfrhujCTGr9luCQ0bb3NdchwErxy7qdNa
	spHOYMDWVldOrJlnq2lkSClWRqujuvVNeTptaRvSVrhoKzhdQjAbvQHChpCvgskuVK2u3Fd/9ow
	U/vafkkhlwMyishLEyx2e7ETdw2rINVHtTQDWZOZFtX15rZo7nahmX933TkUFk1tnmxln0etJAw
	ztILPMuj7VQ7LS2i+0cCnZI06rcLLuwgOlVCO821kYDz47BhWQxm0xHAUaFPswOcavbIoA==
X-Received: by 2002:a05:600c:6995:b0:4bd:a1a5:4503 with SMTP id 5b1f17b1804b1-4bdcf80943bmr466988355e9.0.1798739736613;
        Thu, 31 Dec 2026 09:55:36 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46c0163sm641499755e9.3.2026.12.31.09.55.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 09:55:36 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Mahesh Bandewar <maheshb@google.com>,
	netdev@vger.kernel.org,
	Matteo Croce <mcroce@redhat.com>
Subject: [PATCH net v2 0/2] ipvlan: fix L3 header parsing and an skb leak
Date: Thu, 31 Dec 2026 20:50:58 +0300
Message-ID: <20261231175502.432864-1-omermetekaya0@gmail.com>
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

Patch 1 fixes the L3 header parsing on transmit, which lets packets bypass
the private mode isolation. Patch 2 fixes an skb leak on the same path
when CONFIG_IPV6 is disabled.

The bypass with a raw socket and a mismatching sll_protocol, which Sashiko
pointed at, is older than this series and not addressed here.

Changes in v2:
- Patch 1: correct the commit message, no code change
- Patch 2: new
v1: https://lore.kernel.org/netdev/20261228194305.385455-1-omermetekaya0@gmail.com/

  ipvlan: pull the L3 header relative to the network header
  ipvlan: free IPv6 packets when IPv6 is disabled

