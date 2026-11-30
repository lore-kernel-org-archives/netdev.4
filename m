Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796038780;
	b=YH1/pvEcmN1bbFXU8ol4o+bzNVqkBKoHX2ox22Ac7R0/YTzPGGBV4la8IsEagZ8a+4PJ
	 fma6uH22QsepzM7lzHkvR79+MFQ/IAVeAIdMvLLEesFsvndI9bjoVWGHagh9VB55OxPR+
	 xAInWNS8wKSSoXpjWrlLW7m28TV5ri6tgRlH5gJPDeNAd6/Ft0I3CNw3m0zwbU0N76z80
	 fW9PsdS8rQjXKUNCprsCg02YZVUbi6B1vZEZUSn/jnLK00sh3nJRPmm9FHJybo4SAVilf
	 VPgYytZMyf87xGmTyYxW1UULKISZz/mmNT1mT8wK6kHj1gvohKY4FGqtOqyiMGxsS2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038780;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	b=JZbyJzaAKSkiXXcSqALhvT43MB6vxxRm2ICGkc0tnAXKlYDL+jVCLmgWi09PkmSTEvrO
	 bukQq3Ag4CBxzBV+7URITx7pfAEEsZ1eqP+cDh61RWoM/2kXAy+DPa08jWIbBFigYwHRX
	 tb+829O+KxLuVYmjtfC9mRknKEZKKBqRzJhYtpb7ZXx7TDO8AB5B5yrKMCOdW7yaT4S5o
	 DnVV+HxqBFhTMJOw1UaNvin4sckB9gAwSclwaUdzyDyGqya/U1dkQ0uoWgRa1XFEKa8QU
	 oWD9uln7hK5JZ/eaA02jGmHl2bvWV1scYabw+yptb29htbtmPBGg92xRPmxlDyuWyBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="AUs/MEs4";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ECDA606A31C
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 11:39:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AUs/MEs4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C70B1F00897;
	Mon, 30 Nov 2026 11:39:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796038779;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AUs/MEs4tDNJKc6LAQsAqHk4r/VJgFdlCyIq8C8EAIGGx4PJt56Mbhd20Xw8On4Ja
	 chQqgm5DU3QE4Y1MSlULcoa7MzkQTJ5R5DnlBzet+cuG9tdXvNwnWmwzdclcx8lOJk
	 ZnTPgQCnAha8grdHdKdcF3HlZoI+hIbAIyLWaaQGiLJGFmp2ZWfg0NNVVm7Iv6DOBI
	 4yYWxkocVpYqgZhWnm2UYdY3nd/JO5+RqPOUMbhvU2bYaY23Br3psMKrk6+kKTVYi1
	 KrqyBjZbqFjGAGhNV19ZUjDvI7fa1huLpvPsknW/3lt5KZfRXkxJW5rx3Mmq8reC+b
	 l96ikp26Tv6XA==
From: netdev-bot+sinfo@kernel.org
To: Mika Westerberg <mika.westerberg@linux.intel.com>
Cc: netdev@vger.kernel.org, Yehezkel Bernat <YehezkelShB@gmail.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Mika Westerberg <westeri@kernel.org>
Subject: Re: [PATCH v3 0/4] net: thunderbolt: Various fixes
Date: Mon, 30 Nov 2026 11:39:38 +0000
Message-ID: <179603877888.3305.10279308862494855398@kernel.org>
In-Reply-To: <20261130113657.3440005-1-mika.westerberg@linux.intel.com>
References: <20261130113657.3440005-1-mika.westerberg@linux.intel.com>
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
