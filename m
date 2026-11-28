Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795870418;
	b=QIvmOfXWzvKar7wCNYVpG/hf1KOGSZ13qljWFogQ1KS1j+99oZv3jjWnk0OCGRCBEeKM
	 bAuxrHW+hRrMDrC5iIR5Ctk47uaEgu+iIu6mVq/lbKv5d0npXtcyYO2ldnWfFhKGmJvbH
	 gHschbTT5ipQV7pWriD/yEjJG/ml70UFoJpa4nyY81AEW6A5e/WXXYHNlVRd2aXfqe1kI
	 dedk3CNNaS+lUZvO+f8axsslZyBCWDZ6+IfLC5HhWzel4hUBco+cH6soSyVbLac/w5zFY
	 1QZhs5D0fUgEEF5zqhlWPCocZx9j2N7tpS7G8dLS8jztJbGvaD82AbF28IJINjCK7tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795870418;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=Fo9saT433Pl75bIBAL2ul6+sNUzVedshQQ3lEGlUuOmDZ0eItXvUvk37hilKxxfoYAYG
	 Mqyb3D+aqC6kSc7YuaUfXQx7MZjXoQjfny3tfGKYIWMaPPIH5lR5Us+QTvA1tTTmKSYfX
	 ySW/DKhNvJnVbTmp0e3iGElTWFknSUo5EFRUQxS4GqFLI7/DSdhJsqjDeaYH4qR51ZuH2
	 lQqM4+zxsSrWW9UoHMu5dtWNats/S3VfNV2FB3/zytvfEydll+x4pVsJzxF1JrXj4joMa
	 Jk18n/Gs++UJn9A6vQSUEgHu1J3PGntDQv2eTPMXUly2NZ0LWl8GA0ksFuqBX0sDj4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RIK6JkrY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D72B5606A31C
	for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 12:53:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RIK6JkrY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E56861F000C1;
	Sat, 28 Nov 2026 12:53:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795870418;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RIK6JkrYH/DNAZtRHLAu8E6ULv+SCtNnBIn+9pdmhmVcyj3rGv6mHvsDhvKvz0PF0
	 F1MwrBxgNrpkedYd9XYb445xAqFsRbYMlVG2vPwd/ps9i5/2TVS+iUxGQO5pXWL+Kh
	 LoQ7vEyAFrIN0xsYpVKk9TlAIPtVXw/oBGdMDosQWI6KFVMQZCE2Sj30Aku9K8qjzH
	 XmhMFNycM9ouOWQXSojKNBGIvBa8mgaotOZ8W/M0emcHASCfWd3iRBOUEN8yiETwQn
	 OWApqwlD+gDHtZkh/KBkhwK91nIe5Tl7SrcdqHp8tZVRfE95fPflAkHBco440qHstz
	 I2K6goQCtdVgg==
From: netdev-bot+sinfo@kernel.org
To: Haoxiang Li <haoxiang_li2024@163.com>
Cc: rmody@marvell.com, GR-Linux-NIC-Dev@marvell.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 michael.chan@broadcom.com, netdev@vger.kernel.org
Subject: 
 Re: [PATCH] bnx2: Free temporary statistics on netdevice registration failure
Date: Sat, 28 Nov 2026 12:53:37 +0000
Message-ID: <179587041738.3294.8122183572445716967@kernel.org>
In-Reply-To: <20261128124827.1272924-1-haoxiang_li2024@163.com>
References: <20261128124827.1272924-1-haoxiang_li2024@163.com>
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

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

 - What hardware the change was tested on. For driver fixes please
   mention the device (and if relevant firmware version) used for
   testing, or say that the change was not tested on real hardware.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
