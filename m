Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797629163;
	b=1N2IuzTnYmr8tc5Ax6Uct7em6qtQ36modBPfTUpR7gipevgNfXDkIc7XUq5ps+7HV2lu
	 VRzbHkOypccGlsf0SgpuO898P6nvIq+RqlFvFwI0kgqhe4d+TajsMcaEfJN3PX+8py35E
	 hRcqnLgZj7oVdh6lbvIHVGZoOjpSA5Pbu/7656u/33XLjfGK4bLXt1e3I4ovuwmswvvbP
	 WGY3jaO1K6RbgoFC+6vNygrnNoccpwZM0YO4w0Bn4++mBfthW77ZUFr9U4jTIofdQl37q
	 kYpE4JkZy73drGUwVaMLUfVNVwjH9SLo4XRvM1T7sNh7jKkwGR44nR0AX3KSrF0J7lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797629163;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Z56T1D9kP2JLMfvNxEr4V+ibcqW0jS7urOD+VJDmFW8=;
	b=oLQpGiqpI+KbPdVoJLKsYLECyWetS6CrgGZvyPJSk/uspXIhYtYjVii7K7D+EAv9jpuT
	 5Ft4Hnl5TZGN1QScpi//9Ep5OTgGZlBqqVWfxWcqF6C4FF4jsumuaxqdYFMdNF9oae50j
	 +nKpbyrSiDnioVFhCrNFYClZB54/G/wkTcj1O3C6/3C5C+fwSPISNTV3ReEQiz50pYPw8
	 VrgGeElUg9x5IDZZz4F/y7E1qx8QLKSAQ7t+zOrVTKGpU+JqV94ZN5zNNJSVwBFdApkzW
	 Etw3gwud5v3ggLHecezg2kKuC5QiaJlDn6nHIVDCJetjJfPWPjLnoAF41tPN42eqUzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b3ZgXPR7;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC412606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 21:26:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC412606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b3ZgXPR7
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a9be758734so1444125f8f.1
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 13:26:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797629161; x=1798233961; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z56T1D9kP2JLMfvNxEr4V+ibcqW0jS7urOD+VJDmFW8=;
        b=b3ZgXPR7FIRQvOIciyHKdP3U4HHL+3HWFmCkW9pOyu3miafp4Dt3UxPfozMkV0mk5D
         CZU8cY1yZXS9Nd5/5/WnL/QiEdnj0fL6yw9uv7DgwotPrvS0fjjOztOYbTm7qEKvl7sy
         QO10285An8V3Ii4O68Oo0offTe27DNBOc91sfQg7wOwFkb0ItQ/kOeJqKiV4OaetY6lj
         w9ZqWHsnNcz4F6S/sJ0FfDG+vRl4toCpw3f7jzZw5U5P3jJplLbDbiYVemjlJOW0h6Zy
         T5Z+D61fgYskRDK3TEUmlWYP3xvOHsya9VTZWPtM4tJuKCjySyZ/7FjJm1fDUTgAuLqN
         W3sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797629161; x=1798233961;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z56T1D9kP2JLMfvNxEr4V+ibcqW0jS7urOD+VJDmFW8=;
        b=ps5D2LJKtPeU7KhxsCgHWFOYLO2Uh9SRHS9tZB9EnkrScifYPOjZigkBnAfbckerwF
         BM/W5QuazRfn4MMAwoSaYXm/0+J/uRSn+1S7ueiQjieS9oi4XINXME0rEr7lYyYbO5RH
         W28LkRNfclArvohgelCCgkfcbDv2Usdvs2SdNjbGucwkvH9rx3N1ZSKCmcqpd9yjRMM+
         XpW+mTFqQOua3rKOy4vGwrAcvL42sHbMxTsaySihKfuTctheFh3K/MEuYO2qTNt6kXTv
         n08YYK8rXdvQzPdKJ8iwoMz9rbUsnfP8YCqPmfxCN0o2n1ZLdVXTVYtAoMASRARJ40cX
         dpFw==
X-Forwarded-Encrypted: i=1; AL+hErGgWPZKbYMylxLCu5cvEyn5VWRMlmFqziaZKDVaJsJMbTCRbRlGxPo4wezRK+serNuQRfBFVXU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEwV8yJva6eeNff9Q28yRpCrycV6dstNz9ydRuBsBkwiyASBogK
	E/Zo4sI2nLq0wV+a2VxUQiHOtPlv6bZu1JoI58Py9BK+cDYPsCYX8i4=
X-Gm-Gg: AZFdTZfLvwfyfYUMOD5WvuqAjfQ+JF302+wRxVdTTBAqtwrA8/a6tA+mJ4c4wJRaLwy
	jAEcVFHt+cGd1Oh2rH4oVqZoPQumZimsIg0+f4EsHBCSZbD1b7K8LwX+9DEvfiTfX1T6LJpvZZX
	r10FqdidvL9PMd7/hiLnFYigvdqlKO26j6OT1KQBK1yk3XecF9mDbLssCRF9tHxQafaA1UoeDrl
	nS4i9Q7XXFT70DYCAb/giMNq0o7mbqvEJSS+si1Y/Yry3VOYx/C2wuucve8B/j6ShYVCuvWD4Ut
	4o9zMpQ+MSOZFHQTHMr4K9Faw3wEqbh+4cjvf2k3eUFoQUHX8q1m9k/4jCMTT7SN0RQ1TCCuETs
	I2X6S14ki9JtC1/sU+G0HQ/4mnPXCcEWhSTfz4h8H182nj85MWfFsO0hw6ehaVt+FAhPM70d465
	MRZRkucBCIStl8L4e6c2N2kv9vgXs7IFHhhLduGL/pn8PHIsUrzSQ3hfTP6UsmNThndAauVFtzk
	W08gaPMpWB5guNZn/GllB7M8iJIN8QoOtWtp1wVBLHgkqCbdyzJe9plWj15EUYj5DnotYSL6mRd
	8XDjDpUcaKQ6cxvFSJHm2c8SrGTlH2Y9idFL
X-Received: by 2002:a05:6000:4911:b0:4ec:39f6:ade3 with SMTP id ffacd0b85a97d-4ec39f6aedbmr12452904f8f.37.1797629161127;
        Fri, 18 Dec 2026 13:26:01 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3280b0sm24142292f8f.39.2026.12.18.13.26.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 13:26:00 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: David Laight <david.laight.linux@gmail.com>
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	andrew+netdev@lunn.ch,
	maheshb@google.com,
	netdev@vger.kernel.org,
	stable@vger.kernel.org,
	tristan@talencesecurity.com
Subject: Re: [PATCH] net: fix xmit recursion stack overflow on 32-bit
Date: Fri, 18 Dec 2026 21:25:52 +0000
Message-ID: <20261218212552.2933964-1-tristmd@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261218101649.6c67eb23@pumpkin>
References: <20261217152434.3619277-1-tristmd@gmail.com> <20261218101649.6c67eb23@pumpkin>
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

Hi David,

Agreed, stack-remaining would be better. The recursion count
does not catch cases where you enter xmit already deep in the
stack.

The ~1.4K/level in the commit message is from call chain
analysis, not instrumented ESP measurements. But the overflow
itself is real: on i386 QEMU (Debian 12.15, 8K stacks, no
VMAP_STACK) the kernel panics with "corrupted stack end
detected inside scheduler".

I think lowering the limit for 8K stacks is the right minimal
fix for stable. A stack_not_used() approach could replace the
whole XMIT_RECURSION_LIMIT mechanism but that is a bigger
change.

Tristan
