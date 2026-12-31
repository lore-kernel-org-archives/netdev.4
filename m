Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798698609;
	b=kGax5HiUI/PruzYCUSEhKOE+xkmB3g1u0LcKqxhaGKVoqWnIuDYbRobJi6rCwpNSSqU0
	 eP3V1rulpRdz7Sd9ECazIwzdufJyhOkORbktQekDdvoXldZ6VCcu7TQe7Gcccjzrb6LL2
	 Tmww4hSdbBtRf8tx47S5n90MBUOgg/v3g+Q6MB81jM81A6TDpFbzq3hgWHDTihbSwkBEr
	 dAo4IR8RcbMZLHQUjm1bxCKxBuoVnHYdWqrPVi3ubPRC2Ah2c4m+7JKw01rwNJVQN2xSi
	 SCvoAPGOXDKJFoMCGdNjHbFY6hpL/wIBQcJpza+U78WUAhxmbdZ8HPymbl/MAkWYeLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798698609;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=95k2Iy13yoDS+kywNlvIjNWyQBsXVtjAHDEMSkqvDoU=;
	b=jEGdyAUzVdDQOqAdB6ySzAIyUZ1voblmo7SK9Qel8yaoID+lKHNfb/F0W49p+pKkvdYC
	 HSYdIfi/wdCPgJvuv2vMXrbCy+sCJqQvmv4WU/2Na7pd1n9QW73LELgmrIrVVi3qZYAFQ
	 +Dt0iidxqwlclXoxz/Nhr98s0hYLKTWgC++9NJr99tSCOZPM88blIjw38PmIYjttxSBxi
	 cmDbgf7uRBmgi78xNhHqEy+Rdp2wU0cJGzoSV35mcrJqKs/l1E96xxTu2lpkIDzrAdbj0
	 FqGvG3mlQOOgk+3C0wvkATgSkNAmAke8Eh9ZeTQ8BKtHBoAeD3eIGjoQc5teNcEQ5Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="foW/usee";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67C0D606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 06:30:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=foW/usee
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6185E1F000DE;
	Thu, 31 Dec 2026 06:30:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798698609;
	bh=95k2Iy13yoDS+kywNlvIjNWyQBsXVtjAHDEMSkqvDoU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=foW/useerhzQVz57RKJVQFJOtrWWjke2zLZisHsfqqLzidj7MD++/ADUVLXoU23ul
	 DacLJRO+0UcChtZkGhwJc+AepvAhGyoofGNQ6y5UCC0MCwLra6FZUP3s/u/oXrtEvd
	 3MQiFFn/DV70IFNpZyHwDtArm6xYDzinKjArb7xx7rm1X5BSeCAGTwKb2BLux9whIc
	 7T8cMwj2VJ34QfLxT8O25B7TMm8BQWnKNut3jeDsg5vp4LzOqco0rv/qpFvGplPmX2
	 woe1lzwxJegHc+neuwElBWNFeqDhX7g5HFOkHmfgxJN1IHR49xQ9qKuR8eBXOVHZ+M
	 /8h9vaAMSeUZg==
From: netdev-bot+sinfo@kernel.org
To: Sicong Huang <congei42@163.com>
Cc: netdev@vger.kernel.org, Steen.Hegelund@microchip.com,
 daniel.machon@microchip.com, UNGLinuxDriver@microchip.com,
 bjarni.jonasson@microchip.com, lars.povlsen@microchip.com,
 linux-arm-kernel@lists.infradead.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com
Subject: Re: [PATCH net] net: sparx5: fix sparx5_owq use-after-free with
 switchdev notifier
Date: Thu, 31 Dec 2026 06:30:07 +0000
Message-ID: <179869860794.3287.10600282788402360067@kernel.org>
In-Reply-To: <20261231062650.2344265-1-congei42@163.com>
References: <20261231062650.2344265-1-congei42@163.com>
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
