Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797155158;
	b=w9ac3JIp74fjmsUhcxPvLSIsM2F+X4rOiUVIzpc4W/87uot1jpR/ujweFRtMgjp9ET70
	 D651SyDKONKC0AaglkrFt71D3RhNG+2jW0W5UceW9XVpdkFAXQJ2D5Tez0nDIpkEungN3
	 9T0GUodh4DHv4SEMkO4ZnqdOZ6fzCm67W5UNrt4u038lS/U3fPT8ZLC/fKnBhhhf4k+Bu
	 IpWFPcdb+gEXiuL3D06RmkjLS38i9tWPI/xwn2fiIThMMj722T2Dq6mUWlTTinsSouyp8
	 6QbtuxyqeVr+iBKkSgbhe0BcOlz0AcA+KhWb9oBFDYeQd9e6Xf/vwlmWufkwVRyChow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797155158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dwseFGoG0j6CHvcQi/H1T3QkDecl0SzAznBUI9rLpLM=;
	b=mOi8ldVcZzE4/auH7NFOTTBcXNQBFLWuwjB37lb1azbpNobZ0WlEzbxojKTRWkFjF36z
	 xE3fXgNsIwrWOq41ALhKIj3ND6cpnzBYU5AGgwmnWLEFbqukVeAUy7PTSAVE9f5okbuvx
	 sZixa9m6QhKAlBK6YVIVDZUrgjndHWheeCZIUR1Ix97s5MbnRYnvXAkIeSxZbbF1yudEW
	 4kE40+iBKEMCFX84uurM6nskqEVhm2cxu/LJRIn0lYPINhfMi52JGwHpNuLVJUW3ThKOn
	 yw7WlTZrGP30LCTw1OvLNW5XUXcdUMnPBqa2cnL9Rm3aW2QYJeNDXH690qU53L2aFQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qAFM3fuf;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4935D606A31D
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 09:45:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4935D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qAFM3fuf
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f0481b35c9so12376445ad.0
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 01:45:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797155158; x=1797759958; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dwseFGoG0j6CHvcQi/H1T3QkDecl0SzAznBUI9rLpLM=;
        b=qAFM3fufFMWPqjylsX8jEwnWfI3QWFE9GPIAbDd2osn17XArW1Y+IhrwUpB2DbtLMl
         2ntF73Ls2zEDOAoIrp1l2kRAFMcrnGkmyHl72GLqv0PdUv6/9k6q75f9El5JPTyQc3Qf
         eqUCCvDAIjbNkUJxmUFg487rtXtSI0diHX5SBB59ruGPtIgDPVlFae2zwgdodkbtaIlt
         yRSU0Hxj57jMcUx9edLjic76iZfygAbgsLYC9nsa8YhKH7XYMVKDykqC8g/K18lGhRt9
         9n70WWgibEnnE10WbHIESNa5noSVS41kLPfUqpR9IliF8T/3kU+sXC42Tec1Jwv4H2aN
         NCzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797155158; x=1797759958;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dwseFGoG0j6CHvcQi/H1T3QkDecl0SzAznBUI9rLpLM=;
        b=NVTEHWYPvZzVIPDn+8zbRoWxW5fGwUcqi+odvAIKJB28Adpo+48hdF/jJXRyK2ildF
         aarbeiQC0X8odZe9wm2kZlfSfzqFK5A89lqqpED2BMesRqzzk12MWGUiuOMpio6XLBbu
         WdPbGr+zdASqsweFLSVr1cRvz+IgN4gjrm2v4vLMZ1d6m6f0OsDPjIf3AEnmvLRD/KM1
         45hLkumLxneux9n7d4KNimS1ZF/zi942vIYkDQomVSrt/HyX6lek5NXChDeyDXsQxoy8
         /qOwPRFURATnEC9MVeBNQVotaNLD0NZVIkeutglRANo92R43RiIh1Bc1u4amYmBqEFii
         HypQ==
X-Forwarded-Encrypted: i=1; AL+hErFj6gjETopYLgIdtmaykwb1661FHbs1MA5Y1TM5i1Avcohk+3lZGCascXRhl1eQnpNijpJZzl4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFmpxq/HTiIGT1KjC6wyEBTbm7cdi6h56WsTcA1c2P77daq1+Vc
	DBqulFkRciBC+TfEUo9AZF0eIwHZcvp07VaCTdnP5mCrGSRORkdMBnGo
X-Gm-Gg: AZFdTZeXD+QhoJFtlSQLfwRtNBX/hKBFFsLEGXrb4r1RXGNU/hkQ59//x7SgZbYrVlE
	LzILosXSk1vBHSIBQ+rbKf71Z1BYZHjc7vq1gpGvtUAUw/OadUmOn0n/9lg8OBeUGu8WhyGkcdC
	H+dgiGbiDceevG77+yxf1Vfl+SzohvQ7CyqUr5TlE1JcPKFG85vTP7UKbdXZ7sVvps0FyGtkTKf
	HTRKqBKQKY9XneEgqG4LEBwnv16b8TuMC/5+HziLpbsVL8E8jsN+X/p/iCeyRx6V0HchsXo1ofc
	xFoBBAY/ZCDtwbcL6nmpN7AjjnwwKZKSjBfqBhDmIJgxlL6d+IyioLyrAaWQ9RBy4i3auaXIzhc
	m3UO1BvYFHjNnB34Pvdfm0j0xy3XKUNIQcFA+IoW/B6dSLCMOEeGua9KXfTXCPLSZur5CykoLET
	Lg5chqwzRPnxSNLODtlrlCWw5XgUigrLaTL07fJEszm3RLomDJaFpZCCfuzh2hrKZlg7GtY+xW2
	glXop8sEP4JVQGEkR9RCjWwOEKUkYQFNU1QCLxTIEBpG/gLsYcZ/KnZMST1S0MRkqvqr/PYqq5m
	Ecb0TprWc2RGo1bi2NQK/pzbfpFY20lu/N0tIcIYCLNiy1uGpY7SvJhmZ8F3LuczDetRnEbfX5L
	XhRidKG5R+tXs/xknumc=
X-Received: by 2002:a17:903:184c:b0:2ef:d46a:aa2b with SMTP id d9443c01a7336-2f49f545f2emr25852925ad.38.1797155157609;
        Sun, 13 Dec 2026 01:45:57 -0800 (PST)
Received: from shan-YTG-XXX.. (ec2-16-106-84-210.ap-east-1.compute.amazonaws.com. [16.106.84.210])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b70e23sm15445335ad.42.2026.12.13.01.45.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 01:45:56 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Sergey Ryazanov <ryazanov.s.a@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	M Chetan Kumar <m.chetan.kumar@intel.com>,
	netdev@vger.kernel.org
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: Re: [PATCH] net: wwan: iosm: Use raw spinlock for task queue
Date: Sun, 13 Dec 2026 17:45:46 +0800
Message-ID: <20261213075000.99999-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212101511.82121-1-shanshanzhang711@gmail.com>
References: <20261212101511.82121-1-shanshanzhang711@gmail.com>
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

Hello Loic,

You are right. I rechecked the hrtimer modes and the original commit
message was incorrect.

All five reported hrtimers are initialized with HRTIMER_MODE_REL in
ipc_imem_config(), and their hrtimer_start() calls also use
HRTIMER_MODE_REL. They are not marked with HRTIMER_MODE_HARD, so on a
PREEMPT_RT kernel these callbacks run in softirq context by default,
typically in the ktimers thread, rather than in hardirq context.

There is also no hardirq caller from the device IRQ path: the MSI
interrupt is requested with request_threaded_irq() and a NULL primary
handler, so ipc_msi_interrupt() runs as a threaded IRQ handler. The
q_lock critical section therefore does not require a raw spinlock based
on the reported paths.

For additional context, the patch came from a static-analysis scan and
was theoretical; I have no runtime stack trace or kernel log. The tool
incorrectly modeled all hrtimer callbacks as hardirq context on
PREEMPT_RT without checking for HRTIMER_MODE_HARD. This answers the
automated netdev-bot question as well.

I am withdrawing the patch. Thanks for catching this.

Best regards,
ShanShanZhang
