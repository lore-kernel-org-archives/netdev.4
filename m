Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795875868;
	b=CAu7H+Py1bdajealZTHFFSZnA6w6+ioIiIbYU2D596VZN8qOLaNLXM8zQhLOB2t/HAsZ
	 aiDQ9Mx2WjduMQZjklUcetZyj6uhVJJq6BBRIQPUr8T6v461BxRzYZcouWCRlYAy7E2M2
	 TIeLkGIViDuEwXfJ4awZOOkdTLaMWLC69dNntfaanbWAsx1/RDLx313wMN3Il1Jhw61ac
	 +qty9+3rebdhgQG99vSJZTBL4BI5SKb/rUm/33zoEiZ6sUpKrxeXW/3HeK75eGFNxZQq3
	 RP0AQZC+w43rWEv4YXiIpkvAflWWbWUX0Pi9rlJSBO997+WWHHZPGNonigTCVTZgV6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795875868;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5X8d3HsDBivPLdnAdOrzG4BO+ebQzBXrIMOSDxhQM0I=;
	b=0HpSFJUP3qGRVhhgh9okgRGLiBThBnUuDcUEqLr27+B3DZpBPKshn0WRI7a/T1tiOcjv
	 FvhDmUtAL9HY8R1AUqbJIzZ34ojFimmdiY5HPuw0r8P3tVQxCur7o93NHxjdTlXQb7GdN
	 XKSVKwhyAw+LlElJfltCvrHEnw8zgBEy4ppfNXZBEYSdGQZhUPHeLOG44GLtZfKyV0jNP
	 uJyqNmuoFnwHhMdZ63+XBFpCEJHm1oTMJuEfvUnfwfAhLxyK8ryCNOEGWv92/QBLzzhLv
	 Yn0jXApge+dNUpJRcb9fDx320BspQglYVj66ophBrDgg+G2WdpAIbD/7X5j0WEtQK4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MXvWUoup;
	arc=none smtp.remote-ip=209.85.208.169
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7CA7606A31F
	for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 14:24:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7CA7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MXvWUoup
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3ab3b29a1d4so72191761fa.1
        for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 06:24:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795875866; x=1796480666; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5X8d3HsDBivPLdnAdOrzG4BO+ebQzBXrIMOSDxhQM0I=;
        b=MXvWUoup056aojkZQ64kDIhuF72O54OMEH/2rvWL0ShljRoGjaKEqN03MATwapdPF2
         baf+o5EUuQKsYq7e+b1wKfnu1a818OdkTOJL1mluAV08w8E4rYIjKwj5GqHCxlrqNJJs
         sZJ7Ympoxh9gYih8zbcOmyB08m9wco9SlU6CEzHlssjmgAzBcj2GiPtVaFEnqVFwEu8b
         7bPGyaeZpLmRwOXwCE/yW03qfzxtJuxjMcctj4CqlGvfEyNorX6rQ6kjcJsWyniTlInf
         DnCc6jAE599wdemXnSerfkcTx3LIEwBn/c97tb3Ajno2HjE2MQtIHWHpkJsJmXp5LoCC
         Ikcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795875866; x=1796480666;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5X8d3HsDBivPLdnAdOrzG4BO+ebQzBXrIMOSDxhQM0I=;
        b=K4ogSdBV2hK/K3hv1hKQGuLblpqpzzIJWQtcLQmHwck7tTGUd0dtE3qiX5aJPQQceS
         7ZxRdGopbXMQb1c+f8Md0PJ8oR6szpErMEQLqCjCSq0I3qC+m2uaUt1W9hS/TLpc4NfX
         uCX7MhWOudrzDX/gK/Jq3DEd83K3rtCnV/attpIz+iDVnqiCwWlfX/x1F5p9UUJxgqQ0
         0wpX+RLYpzZDwte1fPOeBlVXEvS68+hIWWLbfRuUKRWo84R7KRmWLGJWA80uh8mAucUJ
         qpb2VKrL+8V053QvtRd4OwrYXH6IVWnI1SLWxbco1PxCjbgM5Ld7pqcI0VQiZpQXfLXL
         ptvg==
X-Forwarded-Encrypted: i=1; AL+hErE5I7fa7u0fNm+HD5DdoD4+7svlCRpR+7dxvIA/V+WpeOUr8d86Tnw4u/cEUHrwV3VMdWMaeWA=@vger.kernel.org
X-Gm-Message-State: APuU4Z95D+lDbIgj8Z5uJvrWCmO+Z5QFD+nG5sirAwBGlwcRWWjhMnLG
	RmyiEYZUlzdUz6Ygjaa5mc3mqOiEXvGwnJkJXkXiyQE4jwhll46q5IGV
X-Gm-Gg: AZFdTZcwotIapWBRrPlXwRRAPQxLhiyWlfcy2qBTbhak7F3avOrK5ihwx9vtmwXfWx3
	rh9sCRd8O6wr76oLB5Zz/Zhyk/rUl3nO8jyG6dp/plkMEbUHSKgkaZKk8iek5byHL4OcCjDmZut
	Ebr1mFFQvCWGDfiwal1wrvwAAGxcLDKrothvF/+kJ0CGi2iDwE6WqH04B0CSeatxv+njcrp8wMB
	FSIYH2NC1tBSUydG4Qu01K+gCU/2/SjW3cVmXFYKhHF3rJ8CgGepKnBS7ozdl8lYVWsSXiTde5P
	2bp5ZKO+zbpqhWDIDS27TnwvqgxzMZrhek90a7PbKQIUf+jOKTUsLIpiZNIKurjwXEwXdWBBPva
	B6lmX22IhqLoXFKpjcsWFXbINxvYJ0zq2iGfRgBgyTYBaEhw4PDjonlJeGtbEEwn/Qm6uHf/XR+
	JDhd1tpK9I9eP3u/a2rOHbIjOnOPVANJxbgQNJNxNuNWLQYvVOBgnjjlSHEPdSY9JaFZeXLpbOh
	Xpn3G8H5DX4h8eE3DJZ1nM19R/rncpRSZwSclUil7V79a/BC1V60wOgjf/dxe70lxTefEBiwi/J
	ZpsTdWaelsjLM69tkzKNDsvjBuI64OzzMjJ3n+hG+E47zhsxM6JwALEM7m2nzQWMrFNB
X-Received: by 2002:a05:6512:401d:b0:5c3:38ba:937b with SMTP id 2adb3069b0e04-5c338ba94bamr2049562e87.36.1795875865485;
        Sat, 28 Nov 2026 06:24:25 -0800 (PST)
Received: from CCM-PC ([2a00:1598:d30f:a700:4c20:59e5:ba8a:3252])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c344c5e10asm501588e87.43.2026.11.28.06.24.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 06:24:25 -0800 (PST)
From: Yongzhao Chen <yongzhao.derek@gmail.com>
To: Christian Marangi <ansuelsmth@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>
Cc: Stanislaw Pal <kuncy7@gmail.com>,
	netdev@vger.kernel.org,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	linux-kernel@vger.kernel.org,
	Ziyang Huang <hzyitc@outlook.com>
Subject: Re: [PATCH net-next v8 1/2] net: dsa: qca8k: let regmap serialize register access
Date: Sat, 28 Nov 2026 15:24:25 +0100
Message-ID: <20261128142425.5385-1-yongzhao.derek@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <20261106225403.272212-1-yongzhao.derek@gmail.com>
References: <20261104120130.48455-1-yongzhao.derek@gmail.com> <20261104120130.48455-2-yongzhao.derek@gmail.com> <6aca850a-ef67-4451-aaf2-977be884d1b0@lunn.ch> <6aee175b.f01aa0c8.37eba4.18ea@mx.google.com> <20261106225403.272212-1-yongzhao.derek@gmail.com>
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

Hi Ansuel and Andrew,

I am following up on this thread because Patchwork marked v8 as
changes-requested on November 11, with no replies after Stanislaw's
and my messages on November 6. Stanislaw's MIB and management frame
series has now been applied to net-next, leaving .disable_locking = true
in qca8k_regmap_config as agreed.

Before I rebase and send v9, could you let me know whether our
November 6 replies answered your questions on 1/2? If they did, I
would keep 1/2 unchanged in v9 and add the two-reader work_buf case
to its commit message. Otherwise, please let me know what fix you
would prefer.

Thanks,
Yongzhao Chen
