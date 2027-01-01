Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798843498;
	b=pu/CeZc3mF4Ds8r5w7KspxKgPxdgpkSa4Aom0/a/eDkAQ3rhZ7i38amI7Fq75I8q1Kgq
	 cPc/06TRE6tqvkyPr6RIUV7XloB02htbTGmAna1RjAyRBhQfCYJB99oGtTod63fXU6QIK
	 Tf4XZDPd2tvb/0Xg7HHGiabqbZOja2AJzn2YlBTeDmmLGJCofEs/C8D7LGGJkrVX6J/9N
	 2/2NxD43pp7YYqhT/2sfh4CbEAs9b/zwxsWdsOSDzW7zGbG3NeFDwVFWQuRteDOxCnUUw
	 Ez5KxpjRvi6CGQzMqBNvUGfs7FcUprWRdTcDf8KUtHadvdZa07VRSt+kK/dubVMyczQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798843498;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=e4yp0QJz4GpUrh/UnUKzGLaSkbUmnSnnyP5B6TFbmOo=;
	b=UisG1qvf8BcwOTDasg6Sz5rv9BRHXxhFdDqbhmnBvg2f4qhDi2RD0XfjH55hPAcO8OuK
	 Q/Wv/NpEnne1Dnn5CMeR+YaANvfUFNb8KIu8sGSWcbUNlniwtgcPsYIokkrU0JXkhq1/I
	 4eF457/ZauLWV6XWCZlG5vC3vRhZhxA5bOH5qrMMouyTZEt1szKv13XOuJawNEf7dAE+F
	 qaWgf8YaY12EBWRTnTJfcdFqB3CelXeYZUiPISB7fYlTutLrXdkjOYhtm8I9nRzSbigLg
	 E9fyWFQuw07W/DbJIU4z9/VR97GyxlddIXawCmYj7S5n4fN6BBYOtFeaH1+HTO9y1Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zomp.com;
	spf=pass smtp.mailfrom=zomp.com;
	dkim=pass header.d=zomp.com header.i=@zomp.com header.a=rsa-sha256 header.s=google header.b="hZTlCC3/";
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE4AA606A31F
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 22:44:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE4AA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zomp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zomp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zomp.com header.i=@zomp.com header.a=rsa-sha256 header.s=google header.b=hZTlCC3/
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-951589aea94so898395585a.3
        for <netdev@vger.kernel.org>; Fri, 01 Jan 2027 14:44:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=zomp.com; s=google; t=1798843497; x=1799448297; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e4yp0QJz4GpUrh/UnUKzGLaSkbUmnSnnyP5B6TFbmOo=;
        b=hZTlCC3/q9L4Hzy6oipdGxiA5HX+Dt/mWr6QKLZ4jBOVpOJRAforyVT+/29dku8xRX
         3YTKxSi7Oz8yjtpfcr76nCQAB71xzgsnI95qKjFDVUtEWNwwEzD2gBWqk3UvdIZmoZe9
         +FPCxiLyo6ucR1wf+TXSnR1LwNHkewPr0Jm+rLcmvxyJ1UuqPQan7STfJZuGP4biXvoJ
         lqQEHofYD1Y28S/jA3EySRJn+4nGMPtLym+kAIWWEj/hTZCRydhWkCopliqgMs77RI1J
         G+KE36Tz9kKqQjLyf665VBMwkRDjHj2uHTKRC9yjfvzw++ZeY4gVApIfISUneV/S1nlt
         H5VQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798843497; x=1799448297;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=e4yp0QJz4GpUrh/UnUKzGLaSkbUmnSnnyP5B6TFbmOo=;
        b=Hw8+RbwFfQ2z/T0eO9CC7Xj3drFfg/SAqsMrvi9uQF/TLBa1CNp5OOiBcVi0/h58HD
         Hn0WuxFXHE2MSQdUrm7kdlzSYJIPuBxLPTHLZrVrptMMA8JiROL/wrLMGZp3GS9Yoxp2
         2bK5DaiL2LoqE0ZxpzEISzKZdsUwCpWQQ4vkkPyDPITf1YOkkR/E9Dv7LFfEH9GLXhwv
         EGi3cIjikYzMNzCJiT2VB/0lDYcZHC7zCEeM+9uv+WbOBKvgitMc7aXDvqYXZEaDYJJJ
         NKgCiTjGoXPX6h4NVx5IefK8e39jk3mWWu6hGHJmZaJwHE7VFzqsqGQq7STAdJ0sZSIK
         0/4Q==
X-Gm-Message-State: AB4q+uHTF0GOlyYXeVxnKNdy5X4PvyXKXWz/oBrhjbBbRNrEiomnEO9e
	Ta+ajjSUdCW36EjRNaCehZ7t8uYl3aDpUCg4pIunmhtzJChITOYsMPbev4Dx1WOnw/nFpbglmU/
	+N5LCoMA=
X-Gm-Gg: AZFdTZd+3MYS1aP3QvRW3WwQGQ0WM6dqYQSHfL8qhstqIY8TpwUKsLY6nLKLBo1MKTR
	vQIY3BO6/Y6aUyVG2An4UPLNEW7U/Wio1qjXYpEpkn8xUGoULiiinFNX6otNucyu/Khfqsv0iFr
	jnf6iOcFmAq7Prr3q5h9ej1g6jV2zZ9M/kC9O7P4KdIcsLlRN3J9aOqRsix9ZhzM0v8Ujmg+8AB
	KbVe7LLQk8HsI1BPOc0I5eGXhVy019iFCsls89FUKj+uygUBM/RSNUssWUfOWaS+zMsjN8nc37/
	nBZnbr+pd6nbQ12xnJxGVtmkBXwlnP1NnNPApqHueNLzuT8lekl4nDKTrKp53V9B8j5CawkYjju
	vnUH3fHKVs7x0n8iBk2hrQe4j5KOsb6Exk/BKYEZo/d/iR2zGSChOhLLJVKrLqhu0RY4V3KKoaE
	XWhEsH127kZhIjo7D3WeyfAKprhvFnt/WjQ6lkhBpI9+AVAW0Wb9eN/nafna8LrE4+SxBb01Ae1
	UAturad+oCVl5GW8WRCPDmnbPcAIoeTH5oq22b8KKuXA+hVeXnBNrYEKWPjWnse49q34JPNrin5
	njdLDu5HpWjEGNSCI0VODz9GbrwFe5BOul+PvnQK5tHnYarDBpjM6nwTmO1xpmTvhIKEqhQSu2l
	MkEN2GBrXS/eOZWgR5uIUbHUF+RCVNsq3LwNk1HvajCah8FSbRJhgDfSW/d1JdSmGK35QxR2qG/
	LlMTCDQPtCjxfX
X-Received: by 2002:ac8:5989:0:b0:560:5508:58a1 with SMTP id d75a77b69052e-5608f47ad7dmr598730461cf.30.1798843496692;
        Fri, 01 Jan 2027 14:44:56 -0800 (PST)
Received: from zompbox.tail109f3e.ts.net (bras-base-toroon0648w-grc-95-70-49-188-60.dsl.bell.ca. [70.49.188.60])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5625aff912asm44291901cf.18.2027.01.01.14.44.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 14:44:56 -0800 (PST)
From: Victor Irzak <victor.irzak@zomp.com>
To: Andrew Lunn <andrew@lunn.ch>
Cc: netdev@vger.kernel.org,
	linux@armlinux.org.uk,
	hkallweit1@gmail.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com
Subject: Re: [RFC PATCH net-next 2/2] net: phylink: fall back to 1000base-X for SFP modules
Date: Fri,  1 Jan 2027 17:44:30 -0500
Message-ID: <20270101224430.419577-1-victor.irzak@zomp.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <b27c32ef-4e46-4c62-9633-874d3a0c36fe@lunn.ch>
References: <b27c32ef-4e46-4c62-9633-874d3a0c36fe@lunn.ch>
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

On Fri, Jan 01, 2027, Andrew Lunn wrote:
> The module is clearly broken, so it should be a quirk.

> So you need to make it clear you are dealing with a GPON device, and
> limit the scope to just broken GPON modules.

Agreed on both. sfp.c already has a quirk entry for this module (FS
GPON-ONU-34-20BI), so v2 would set a flag there, and phylink would only
arm the fallback for modules with that flag. The names and comments will
say GPON.

One thing I should have said in the cover letter: my stick runs
community firmware, not the original FS one. I have not tested whether
the original firmware has the same problem.

> are you making use of the GPON stacks which have been discussed in the
> last couple of months?

No. If you mean John Crispin's net/pon RFC, that is for a host which
drives the PON MAC itself. Here the PON side runs inside the stick, on
its own SoC, and the host only sees an Ethernet SFP. There would be no
PON device on the host for that stack to manage.

> Since this could be done from user space, should we be putting the
> workarounds in the user space part of the stack?

It can be done with ethtool. This recovers the link:

  ethtool -s wan autoneg on advertise 0x20000000000
  (wait for link at 1000base-X)
  ethtool -s wan speed 2500 duplex full autoneg off

I ran that from a watchdog script before writing the patch. The drawback
is that each distribution would need such a daemon, with its own list of
affected modules, while the kernel already identifies the module and
knows when the link is down.

So I would prefer the quirk, but if you think about 200 lines in phylink
is too much for one broken module, I can keep it in user space. Which
would you rather see?

Victor
