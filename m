Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897936;
	b=nzNZ29hbmfZ8cfYc7ys8QLbRc6uOkwj/olVD76WQ6B8Fjv4JL9zrG47Qv1Fvip8VoGjY
	 JbVicO8UCoJSNJDEUNlpm0TvV5+BJj2BA1SK+J82jrGxgOrhu4gKb+du7y9hDaR5sz7QT
	 A8eQ0Q1US+xGwsAG+twAPXkaRGRM335uI9cunwC4KSqjzVu2KTuuzrJNm7zyzIW9JdTBZ
	 VRGjsKoneodBvbCJnlzHNDMcDUZh8p1/BV9c/xR6DwaVc7PtvJXUCI1BQO7VkN8D8/zvq
	 Im/LnkIKzg06KeE/N5jLfsHU3rOsY0edfvyfAuwZi82aYbyO5LnOdZIKbUQY7DixHuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897936;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	b=yW87k5H0LYb1UYYjPMg8a/lI4TlPLLjpMqr3D822J+k9YuckwSNbciFUiKhei+P3Rz1D
	 wMZ/9EABHT0umKUJVaSX2+XuMKvtY16HyJGkvLKntFyYfRG20u0pZUhxxf87hqsz85I0/
	 mGO77bdLSfhM+0Ou5E9sr0qtespNeAlZ8XSuTWH9mKl/DHGoIWuG9W2YyiVEDSRVaIXqT
	 RXKRcEFXV0H/mujPF5sPOszOQZ7tuROAX9WMKLBe0JkujgoDsVHHQyYsmwx0eCJAPByQi
	 ytzIxgh9m6rzoxRdynY9z/y+DZqYuRMgjD4qhzJq1hsDOmaxKaYameccaMMAweUpPbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eLZYwjv1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1197606A684
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 10:18:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eLZYwjv1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 387451F0092B;
	Thu, 10 Dec 2026 10:18:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796897935;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eLZYwjv1L15lh9L9zQn5m3hSvKD3pG/2Zsk+Nbre3bB1gJ+HGBIbG7oDJA99GU1Ce
	 6XJ1Kcgn01XrbmIIVeucrIxWf/irWU7JwNfbqptN+9w3OzsMkfvcfz4F/0Bj//CxsN
	 se50isDjxKMHeBtSvq9gKyQZvHLc73s5hHQf7iI2Qe/ydjrKXVKF7umgjRT9Hv1F2h
	 xOBAnmfSl6yEpU9kVqeN68PybsyjHJk4tAp3Oj8hSaAEJt2g7vjxDORbjc7bxUnzV/
	 Ik9rsL6+709Fpn1A5n4lWtfu06nvlaDUG1MHkdVkdtG219X0hskpoZNAaG9F0GjFpu
	 UsbVKmdQb0WSw==
From: netdev-bot+sinfo@kernel.org
To: Karen Ostrowska <karen.ostrowska@intel.com>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com
Subject: Re: [PATCH iwl-net] ice: restore AQ-based Rx LLDP rule after reset
Date: Thu, 10 Dec 2026 10:18:54 +0000
Message-ID: <179689793472.3307.5147653355057662922@kernel.org>
In-Reply-To: <20261210101501.1314320-1-karen.ostrowska@intel.com>
References: <20261210101501.1314320-1-karen.ostrowska@intel.com>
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
