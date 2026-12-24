Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798077858;
	b=YtJPHvOQxbpQY/yeMNXaVXIRVLX5lWCgs8af5xwHWLj0z+dddB42YG5QlB4HpLTeuaFB
	 5wegab4RB5/AAJkarF1mr06AlUQ3P7nWj/JUWSjWbIyV0xd1gTepCeUbdZRfW338/X/Gc
	 hCUTk0VbDXNctSXPmYv7Qbq7pxoW/+3tgOruZS2djiU+1MadtWdIz5v+n49zEpKnRqW47
	 38rm4y/vnXMSsMI7JV3WljEaFCkvfKLi9wMq+WxYxPNsV9A5xiQ7O9rosTZFVkOTD4Rh5
	 No9f80Oh0o6JQWTFIbrqG4wVzMipegLO+/PncuGiZpsjCmlb3gIKon+JtxfBP2RkwWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798077858;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	b=B0ikcnVsJleJPWOsZ3qPy4AQuIiMxUJqOA3mZ1N0GqE3UbuPeD4H+4Diu22APAL/LJDM
	 Iwup9EtVVYpjZdV8fRJOSfs9OjcPWtcfCoYVuvh6RPk3lHKg48gcCjAH/mKQZNep6ON7u
	 KtXSRFqZ92NN9KVrSOG/dw7j48Hl/WGowOmMeLu7yZgGil/zQPi+Y13k9GrrUYAE6J6rP
	 98pE4GRa0TITx9/9rBe4nW70h2IPbhdHmxZ24oCluc8bShN4pHMBv2g157klafLbdWFoC
	 ri68jIYrwfseMmYCazIOsjs9QTQOcOUDbcv7pOZFiJC9EspHmB4qwvIbwUcsj9RiXng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="NGwyP6/n";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B26D8606A31A
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 02:04:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NGwyP6/n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF51D1F000D9;
	Thu, 24 Dec 2026 02:04:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798077858;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NGwyP6/nOMrGpJ5VND9NSfs2IRBZo5eMGOhZaF4jRTgXpmn09buVnHAXknIh0Y+ij
	 jbGc+hLU6pBfpdlpYhKTOAbt0d5l892NBUyORcwMvEnzZJnY+fWYFb0v/TavoQt41N
	 8TebTnKy2w7TUufNgNL3e3KBmAH7ILfiZyAek7S0t7kTqlLKGDrQFlQCPchsnl/nyE
	 m7PRQqLTIEloXUak4yj065DGiVxn1a+Sokh4rAGQUAVWFDq05YBRODAYvEY7BR2cgS
	 BwhHA5DRZo9e7ZraBdoxgv/h+UWE03SOYCJ47Gke/9QssyrKwgKg2Qtdoy+HkO0RWK
	 AGIDm4qBHTWjg==
From: netdev-bot+sinfo@kernel.org
To: Dawid Czaja <czaja52@gmail.com>
Cc: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
 Russell King <linux@armlinux.org.uk>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org,
 Lucien Jheng <lucienzx159@gmail.com>,
 =?utf-8?q?Bj=C3=B8rn?= Mork <bjorn@mork.no>,
 Lucien Jheng <lucienx123@gmail.com>
Subject: Re: [PATCH net v3 0/2] net: phy: air_en8811h: fix CKO gating
Date: Thu, 24 Dec 2026 02:04:17 +0000
Message-ID: <179807785731.3287.2847931558205708498@kernel.org>
In-Reply-To: <20261224-en8811h-cko-v3-0-59f82241dd1b@gmail.com>
References: <20261224-en8811h-cko-v3-0-59f82241dd1b@gmail.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
