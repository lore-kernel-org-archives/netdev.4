Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906996;
	b=F49vASuVG2yIXCOv3mSJr3Er0pZQhdVBCfpB+BRXbRBaWzGregrHOt74Ccjxt1qK+PhI
	 i6+NqZoVQInRPRrO2p7x3shRH/gAKxdw/F3egC60wAABzZzAhnPJn8CEIW8iIk07PL/a1
	 FyCG81qxiNuu2/PELHsqJwXTlPrnjc+SCYm91QUmPTmmGjx9mB+5XLRa7hSFNGTZFnSGY
	 CzmO+iZEyon4DxcTVQDzwSUUJtHgC4ryonDt2WaADasr5h+JExgsxZj3DdASRrqv+6hx9
	 XKy0cyOAtHCmu/8ndoVWrhK1bcJyQUtQL9JBD/5AD6aHGVUzWW1DXW2m4MSB68JPRsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906996;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Oe4qXGfBJp94jA1bQTafyp0Ajv19LYcU8x6dbtgxvW8=;
	b=zf5Kz0f1ro+K2hPabU5kFxCsALrGb537mGI4VCLwiJdqzIwIKkvc22kFP66ZZDXR/D4C
	 nqi0CGWNrALaktO9XOikloMt7hPGvQzFHJ3DaoE0WyTBROIXWlLW5jf8wy5ddZFURHJtO
	 AawZbmKJLvIItRM0Q4/4pwm0OuGbBWnrh+9aBYtFvwbyrdsUYpgk5MWdZ1IWZ8/jirwJV
	 OFoj9Ym4mYUZt7KnLYi2rOSNuIbqCtY4yiLMBETIxyPMDHngfbpMeaxAxUNFcldNVFHr1
	 JqVhi+NG1JSCUtIQN6G9uwFFCSAjep+IJJJTbReA2NbNmuNW/oSoAaXEh4I5Upruosg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wdZ3PbXP;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE1D6606A338
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 12:49:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE1D6606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wdZ3PbXP
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-498f5fa5103so1218054f8f.2
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 04:49:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796906994; x=1797511794; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Oe4qXGfBJp94jA1bQTafyp0Ajv19LYcU8x6dbtgxvW8=;
        b=wdZ3PbXPDtZyA8elsu4taiwd0rcJ7pzX8a0hbo7ubzwwhgdRoOzaoP4odYmjXwbo/g
         QN6/rt/nMlR1uD58VXIBMl469AY052bJgR2qIg8W1yRrMHemzLNeAMnl8usp8s3LS6iG
         pstDhNJmghTWWswscVVGFTwzeZpXc1Hbvichx6Fve5kWBJyL5mpO6iAqfob6+dKlw2X5
         9IZjsKJyN0+QofaFyNl+t3YKTKOBBZ4iumTS0o3iYh5XQJjnn9t5kY8C3L8ztmFxswQ9
         CNvB3LsFE/jrjAC14twDsD0vjdOp9UcxWtrICns4hA3HaBxhsfX3yyO/icmioBifE8hQ
         snJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796906994; x=1797511794;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Oe4qXGfBJp94jA1bQTafyp0Ajv19LYcU8x6dbtgxvW8=;
        b=MJWYrJooYg2xSlklrsS1Y75jOn5VQplvxA40q4Axeh1t1MuJJLXSb+PtHRq0hJiway
         9BFik73YZrZo0QN6+FVTaTBDgrWWbhUITdfKIJH5wK+3DIAPfkSr21uzSy70gEM/z8aS
         qkDymPOsrfmozjnJqNTBt04AyuPqHdOE3yKy338CGbIeZDTuz92FwUZXypUdbMRMAdDA
         bbSaCDo10eNEWj8BGKy8YanH+w5ViDBIZYFYyXd1qVQTVgWcN4lwhh1jlYbZayYRfS5p
         3zIBrgkOhANPnTMIH9iVRU3n4axkdXH1bLeH92KA/352pGfkYIDnjHBlmPBs/J5GW24/
         HYFw==
X-Gm-Message-State: AB4q+uGwUghlqOp61ZSW33l/1NfvqeQiE1TOZOlRC9tIWNuKeNauveNi
	VSlco0RnZjy+gToWBuMYj1NvMYul22fEbIBmxdxWceIsBIqOfbIGfohv5eN6Ng==
X-Gm-Gg: AZFdTZeHzPc9vZjT0O7EqSZiQaMmAdG1pXwrmpc1e0TlYFulrpT4zxTKplJg1GcHbgi
	7/5n0fcLJCgT9E8KSrDvE1ahpybqzmWfuCphTZ2G58rHEPWOYhUTxhNrln4VM8vlWb6V1t6puNN
	OGpKTJ0aTHEfjsaZsrwZrIKvLbUp4SiamhoGWR+NvEHL+79JUxUfFdAiCe8cJNz/ITl3ilIHTLH
	iRuNe+awilq7tKVrQqjYhZmT5L584XNuJP0NiBhHnZ0GzwemOes6FFFhFyGDJz0Dz1FH28g8GK9
	2cRZ4uJ5Ht6G3fHwPmjia52dVIT4ytYR5dg7NPlonh0FW+eszE1yb0LDAiDvqMKZKqxoVqDw6gs
	8vOa1kSaoDsN/zsMfr6JKIWjguy81adGcJ6cYuHhhVx+5eODwX39PKpB7mFQUmBXq98Oj22XWrV
	oeboZsXsBywaCuTRi09lkh/blDH4xxP+BKypWg8F3YtJA/XAS96p2am2/5j2HawdMWlM3iLPO6n
	1dNk2M+2AA0QsjgjZhn5b2hb+gAuj9i0mHhpCMawOI+VWkhzVrliKry9Zef2s4EADxu5J0UdIA8
	3If/M1Z6tcJto0AE34e6xc1aF4aygMX9UjIuUKNanu+b+qsMRVmt+dWbIr2cfVuOcKKCaO0X2RV
	QzUqekdQU7H2vG8W7ZMcGfMiUeCokxvvOnWQ/iA==
X-Received: by 2002:a05:6000:4509:b0:4dd:f692:abfa with SMTP id ffacd0b85a97d-4e03fc98d1dmr7383625f8f.7.1796906993995;
        Thu, 10 Dec 2026 04:49:53 -0800 (PST)
Received: from andreayoga.localdomain (93-42-14-189.ip84.fastwebnet.it. [93.42.14.189])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e167dce64dsm7771272f8f.15.2026.12.10.04.49.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:49:53 -0800 (PST)
From: Andrea Parri <parri.andrea@gmail.com>
To: netdev@vger.kernel.org
Cc: Eric Dumazet <edumazet@kernel.org>,
	Neal Cardwell <ncardwell@google.com>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Simon Horman <horms@kernel.org>,
	Jakub Sitnicki <jakub@cloudflare.com>
Subject: Re: [PATCH net] tcp_metrics: replace reclaimed entries under RCU
Date: Thu, 10 Dec 2026 13:49:45 +0100
Message-ID: <20261210124947.3448-1-parri.andrea@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208111709.169014-1-parri.andrea@gmail.com>
References: <20261208111709.169014-1-parri.andrea@gmail.com>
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

Replying to the Sashiko review of this patch at
https://sashiko.dev/#/patchset/20261208111709.169014-1-parri.andrea%40gmail.com

> Can kzalloc_obj(), tcpm_suck_dst(), and kfree_rcu() be moved outside
> tcp_metrics_lock?

The non-reclaim path already allocates and fills new entries under
tcp_metrics_lock.  This patch makes the reclaim path do the same, so a
full table costs what a table that is still filling up already costs.
update_or_create_fnhe() has worked this way since commit 67d6d681e15b
("ipv4: make exception cache less predictible").

kfree_rcu() only queues the old entry, which is freed after a grace
period, outside the lock.  Moving the allocation out of the lock would
also change the non-reclaim path, so I'd rather keep it out of this
fix.

Thanks,
Andrea
