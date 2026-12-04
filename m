Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796365008;
	b=4PAt3lEfUUo9SxMsY2fIw3i120K+3pIU6GOkr0IXqQtBonQFKcI1lxW5KZc9qcWR/XEg
	 2LunzNQGA42MiMhedrIqBC5PULaPz+u36Bm8rwoznpspgvvE3ZqF8jtqrtZlxPhNJvcpy
	 eajnbptrrxLaJqnTH+gIVp8hgtAOvF1vr47K5CAp5snfjjhOWKjwcYK7yC9Xng1kdCZ/e
	 C9tSpOFlwX8tZMPNPazKMBlwojPxZ5BWM1rXhb9+wSC1JHh3yDgQ4WVbEHjnUuHNG25bM
	 IGZpvRia210wdJOLXSQ4R8ngkE8ESLlHxrx26HeSQ6uE98jrXHbbe+hpYcpe1dxxruQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796365008;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=rQkQnsel1KIinfadQ+Eshjq96R2LazFzsuQNZC/ZQOX5wAD5IIFhB/nyLqhy0K//FS3Q
	 6xBF5hTPaJpO8SZC0s1RQib+qyv2ej6+DnlhhDxJlEE4nj5ZTUtTWyTtosXGiPIrMQJOA
	 tzvqJNwZbb+mjfBYLqce8soxCmTdFR0qBf39mQiCeW49jpLZCFZwzjxVDy40Y0husdLwi
	 1DrzyPnApdWqsj1x4YQ+hSqpnHfm5dBWPsRQ8RGm2y6uE81sx+uZ2RLGDSKb7vzGtGRbH
	 uVau3Iu3LJgoXEUsa2CQVhQMkXuOP9Zbh0NEIQvievmwq2fFK5pbFK96NOasxIkJTbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZDMCEiqU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4493606A322
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 06:16:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZDMCEiqU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 13DEC1F000C2;
	Fri,  4 Dec 2026 06:16:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796365008;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZDMCEiqUE+n+uQyTpP1/aczzSd3fQEGEznMicSDG84EQpAeW7JopBCp2Am38lqsgx
	 A6TJnhvDFHEdzsFh0K3RyKG/cC5ios9WaPwrbLStVCRNkgLaDSmSokpr83SvEc8lkG
	 z2qPY2VfTD7ImjH8viyi7Ajjs1MXbipWPL12iIQ0jd5WoprMsFqPTWsDt5vvES5r3V
	 iZjDdabaaIssmuasteCdNU850+kAcw4q8X5gkgKGcR3UoQnY4wh0d3J5rtMiO7FXvG
	 pii1ZSqE1GSTZYegyoHse0Xr1km3HOKcLQUQFwKD89+DwKHZ6GT2tyLyz2k6rcYPjT
	 S/W1YW8E6aABA==
From: netdev-bot+sinfo@kernel.org
To: mdshahid03@gmail.com
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com
Subject: 
 Re: [PATCH] net: cxgb: fix uninitialized variable in mi1_wait_until_ready()
Date: Fri, 04 Dec 2026 06:16:47 +0000
Message-ID: <179636500756.3305.4139019234274794105@kernel.org>
In-Reply-To: <20261204061548.59242-1-mdshahid03@gmail.com>
References: <20261204061548.59242-1-mdshahid03@gmail.com>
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
