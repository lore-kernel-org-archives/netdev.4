Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810595;
	b=rrFywK0LppMo44iFL5QZuvZB0+a2otDkUdIhRtxu0vRJSOajDqno9+IWZuL0lre+UTU4
	 F9zPXC74sKh/CDvpZFyN4MuzkrPhrVD233U+VLTREJ7kscKvQ/Z9mzgg8aNRnG+/ZeePV
	 793GAJzU4YgqDR0r8nBQKkY+FJrUSCQZV+ccRcZn/PDjagjflptZrKDoOQn7D/23FLsbN
	 TJo8OZ8J5cR7TcHDalfOAaQmbvaUbI/hZ1hB4UL7zNr3zPOYcKBS8gNM0DzO4MK00mGaB
	 1dGO7MUsxuvMBlEgb+S40AzPWQLRBAgBwPhXWNz6IrHJT86glrcYU5zhuYsu7EV9Z7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810595;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=JcagBLz+1ougdEWmlooOq+S9DzRjeCYYwLrDY0+ZvQLXdNz4G1ziOBjLssznr8NP9Mh0
	 ZW72DfRN1zIEk3aUMl+SDA03RBVQWCGZY7TPSjJM2a9wxsDPu59/t0qATKwF9sWI1ZCo6
	 PHDdDIzmQLf9/9QflY2BcjUWC8McgNFzWH5eJsPtK4DTIt90zRci1HnVRPfjZ3QV7loRR
	 5/QtgRlIRDQpYOtDN4pN9pkGfZOqRBzpW6/uJm/IW8bKyswGBmiEW0Cukf+JZ+8sDKxUX
	 OGJ1d10Zq8vMMWMWcLMhPlGzZv3/WT5Qku4g+X3UE9+yzwokNMgYI/o2LmF4MbNhbJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fPaboC4E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F035606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 10:03:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fPaboC4E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 71DB11F0092B;
	Wed,  9 Dec 2026 10:03:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796810595;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fPaboC4EEWZrYZ7MSk3UNfiIZNPUqWsOlrmj1TZTeG0O0wSZCncHNhsKky+w8qWxE
	 4gHW0WteqFYYrGanD+1OUuvjZsOWqnZ+GYC0I0djp9PxEKvkxNmokVZQ1mDLRlyKpn
	 FM7TrnnozArmTp7bF2H19+ZVD1GNga8Cs2dq9zuEEnjInCurORSXKx3+8k0oJGBffA
	 3jpr5g5klaNW5Jwp9Z/Jx6GnFcy9t1kyZGodKTW7BoJvHfONOgVuip+rZCOdX7+KTH
	 hOWNWyTzRB0pZg2wIriB6Gt796zdr51DBIHG9sOE8WyFBzUHL8+TvZ3cwI//xMeSKF
	 1AhMOa+6T7jzQ==
From: netdev-bot+sinfo@kernel.org
To: zhuorao yang <alex000young@gmail.com>
Cc: willemb@google.com, dsahern@kernel.org, idosch@nvidia.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org
Subject: Re: [PATCH net v2] net: ipv4: reject invalid fragment ranges
Date: Wed, 09 Dec 2026 10:03:13 +0000
Message-ID: <179681059394.3307.13465541644920040527@kernel.org>
In-Reply-To: <a418afbc8b6a4cf38a39297bd2bec529@kernelpatch.local>
References: <a418afbc8b6a4cf38a39297bd2bec529@kernelpatch.local>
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

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
