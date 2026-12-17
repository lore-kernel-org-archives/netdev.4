Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510809;
	b=flidGvrbyFP7gjahcqB53Xxcbp912B+vzKKk7hvuF8cfWDhIlz53PoMG32d4EwZyHYDR
	 ZG7KNFJ6XmXqXDhgMZFa/IdOTVGswQkri5Ek3mtLj7E3IGpG3OAfhs6ZSvu7Z/8mq2R8D
	 vZJpfSZICrpsbnIif+xYEa8mpF1ZUhY3hrGlPIGqFh/e2mpKMG3yoNzu3jGLxRm1ufr+x
	 VF+AYn+FMbnYmdgNKwdy1MnPtV8D2MDb5tzvO+EIkC3dDIC2WkoAJ+sOWnrtvNiLZhLCH
	 kIWCkUfmz0VYJ4kLv7J1LV64G4hpXe9dfUwPkqFgH9CB3WEgteT0dPPMpEe3hgxoqzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=B2rgzf+nHcuzPrN0ZN+SVG/39ysdl7oVL+uU3RVKYRc=;
	b=Ibq3w7CHYR/VRgWlroMqb3n4rjCBEJjhSTI2RcDnuat0RYO0fT5xsnm7Z/XPGDe2b7FK
	 vka6CSKvgABs7e+VaARUyNJg3Gyc9Ej36s2hmBM9avrj8HOV1NLhAr5v77cmkI/M/1O2k
	 cdsLb7sHzAcOqBw676N3YD2W4Xt9Qcb6TrTl2m9okoc3LBVYUXfo2wD3d6y+HJohGtilP
	 5rg5BC0S+QfQc6qQvVvTK8rMXN22AVp7beY2MTZKn+yiqnVsd9qFtf2MI+n2ufGuiq1Zc
	 8PlgZa8xCI8vjRzBuh/V4PnoDRbPKHHOnE2o7FH9dAA5VYdUX4VBbugikfd3m4ZQ+xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jva+jrlh;
	arc=none smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 683FC606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 12:33:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 683FC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jva+jrlh
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c39fd557d5so508479e87.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 04:33:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797510807; x=1798115607; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B2rgzf+nHcuzPrN0ZN+SVG/39ysdl7oVL+uU3RVKYRc=;
        b=Jva+jrlhY2tNq40R2H75y5GttsVvObsroLJsGZaPgAROZyUWLYPZk5+ja2ZH94AruX
         iA1sm8nFtvUVXSXV6YWvpqysmYvuv9rJtah0LJWn8XjCLTk2o9g2W7qAPrDyzUHjqpo6
         PhiPvtSKoX4MXbX+WLlUvfjuUAzJK0k+uONUwJTIRYWDfLOQl9O13RjkcVHCSFWR4goX
         ysiF8l51lzIyvc5Cq3F+XMcyOrqJYBaYaSwbg5gOZoJa61sfcNfrV/8HNDXTzlnsN2cv
         6JukbRlgNnOM23NiwiKGnT6gA96H2joLwAQ+lAPynupt0W6bsFU6gUGQUDcmpHee5dwI
         21+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797510807; x=1798115607;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=B2rgzf+nHcuzPrN0ZN+SVG/39ysdl7oVL+uU3RVKYRc=;
        b=rZEIL9MjO30lRqMB9BWtpqf/ATapRtg/C6KxmZwZJgSA/eZcwnjdo2jw3vbdhdEzn3
         1Esj6Tw5Y9GJzgNWKaIYndtg/H//GxlwI5PDkOLe42DzWRDPiAxDMmFRL/9XPFm/ruWe
         qNcx75iKUsuP2FH5klVmMBonzQN0O7rHXqEATVPy+sKbvAn8DdLBYapl9QRp33ZoCQXx
         kdB07fcbeyCkghb9Cl/E/+xmpUCN8mHPNwGmjy6GG8B+9UqBAq7BZd6zb0Yp6TPcgKq6
         PQNT+mIwVo3ukAgbhYkk6/QYIGYSlGcMMNfkelK/0fThb1yZxdci+ieKKc7HWpI6q8xX
         V3Ww==
X-Forwarded-Encrypted: i=1; AL+hErG+VCu+yjey/1011WdiJ/j4Mp9VGQRwqgdoFBab+ZHsvgBNhK+jkpw0HePLBBfDm4k6X+TRWc8=@vger.kernel.org
X-Gm-Message-State: AB4q+uH90zK1pIuw7SZelfZvoHW58t3kacKg5GUAAHCHrSbaRJbXD0AY
	2rRQujHJMwKEkIp7LTorp93/dj2a90pv8IavHvmKcgaG4gvfnwlE5gT0
X-Gm-Gg: AZFdTZdeJPekhk3bQzlrX/uOghzGcwZ11m9Un+0C1xlZ997Na77KXLdX9j5JN6r4YaD
	6IU/JNvYlFdlK4xaoFhsCvKiBC/TYBp0H69zgerJiMxrV8V9eV1c94GwsaE/5+AwdSUkSv9/Ypd
	4aFLZYqzl+9KRpf9lNQIDccK502GE62dlql8MvaDJch/kTEmdEusHOAZydTsGvTMEMPukmb/hbs
	2equpdW/ax7WrTe4NqSbkIllpug25X3vPfkmQTrvxgmaAkvo5mAWRhl3n3NoDoO19zmGneJxdmm
	pkKRP+NiSJuBigbHXrtOtlW8imEMK1i+2f3PFc45DyEd7dpFgjsbiAYrQcSwk2dJjJ6eP+yKbZq
	WSeS5Rak+7I+Q5knPeUlyLArc0iemxnssMEDqSLu2ZqjZPb140Nap/w56/1b705+YFu67gnGvps
	cCWm0V3W1iVmYcQl1yPBD7Y1lzgjrMLE/wFArezMZK5zvUAYaRCUnCF3iqhSzv/DyvhcNAq5v5O
	OjJaOfQXbEtSfRoSsesCKCJfRTCN6Pb1sO+MjKlc2li9bZEdnGUM8YbmjiNQrd/UjAZy0/uygtZ
	34wRCTMD0EfB14heCNty5SmaIFmYvCZh8l0gfCi4mOtG2rYHFg+rvwjzb3dCQLmwTckb1wqG3oB
	SzgJL7/YUNGSYOxE+tC5akuK7YKaG6ZkA0o98ArYc+vK47oA8a2WJJJ4BIUnHES4aBFs/64LtMG
	yEuB2Fau+IXC1PI68UV6jicz/aZWrQ6fnteJOjJqhe7A6u4NTegFS8gS0vXHNSVGEIM/o+7gcbp
	A==
X-Received: by 2002:a05:6512:31c6:b0:5c5:3c5b:2a58 with SMTP id 2adb3069b0e04-5c55af09d11mr465463e87.32.1797510807249;
        Thu, 17 Dec 2026 04:33:27 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040bc0csm1723351e87.47.2026.12.17.04.33.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:33:26 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: Stephan Gerhold <stephan.gerhold@linaro.org>
Cc: Manivannan Sadhasivam <mani@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Kalle Valo <kvalo@kernel.org>,
	Marcel Holtmann <marcel@holtmann.org>,
	Murali Krishna <muralikrishna2444b@gmail.com>,
	netdev@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH net v4] net: qrtr: smd: hold packets that arrive before probe has finished
Date: Thu, 17 Dec 2026 14:31:38 +0200
Message-ID: <20261217123138.1270980-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <ayOy1PRglNF94bO6@linaro.org>
References: <20261210112606.345505-1-gabin278@gmail.com> <ayOy1PRglNF94bO6@linaro.org>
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

On Thu, 17 Dec 2026 11:00:52 +0100, Stephan Gerhold <stephan.gerhold@linaro.org> wrote:
> Can you try this patch instead and see if that also fixes the issue?

Yes, it fixes it too. I tested it on a Redmi Note 5 Pro (SDM636, modem
over GLINK): 7.3 with your two rpmsg core patches, and your qrtr patch
on top of smd.c from before v4. The modem came up fine in all 21 boots,
also with a 50 ms delay added in probe, with an RT task slowing probe
down, and with the ADSP running. The old smd.c with the same delay
crashes. Modem crash, restart and reloading qrtr_smd work too.

That kernel also has my GLINK patch [1]. Without it, 1 of 5 boots with
the RT task still lost the modem's HELLO, so that patch is still needed.

> I'm not 100% sure about the lock ordering there.

Lockdep reports a possible circular dependency on every boot:

  &node->ep_lock --> send_lock --> qrtr_node_lock

Probe holds send_lock while qrtr_endpoint_register() takes
qrtr_node_lock, ->xmit takes send_lock under ep_lock, and broadcasts
take ep_lock under qrtr_node_lock. I don't think this can hang in the
normal case, because the new node is not on the list yet while probe
waits for qrtr_node_lock. But lockdep turns itself off after the report.

The error path can really hang. If rpmsg_dev_open_ept() fails, probe
calls qrtr_endpoint_unregister() with send_lock held, and that takes
ep_lock. When the open fails on GLINK's 5 s timeout, the HELLO work is
already in ->xmit, holding ep_lock and waiting for send_lock. I forced
the open to fail in a test build: both got stuck, and the modem stayed
down until reboot.

Two smaller things:
- If probe fails before the channel is opened, nothing is sent back to
  the modem. Before, the endpoint destroy sent a CLOSE and the modem
  opened the channel again. Now it waits and crashes after 40 s.
- rpmsg_ns has no .callback and sets rpdev->ept itself. After your
  second patch nothing frees that endpoint on remove (virtio only).

[1] https://lore.kernel.org/r/20261203170512.3597156-1-gabin278@gmail.com/
