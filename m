Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510715;
	b=BzCZJiIZCg8Qx+SmQ0NWspDtegRaPckjPcK5lsWsdLVGCZwv5uggZygPKX9kHJpOx9uL
	 TCg2MKhAJdkByhA/vUwn54asPzNbBZ/ZWcWrrLLxeRs2ynn1JPvccNmamEjhRb0WrPT36
	 FK8osJgquA5UgIbU19siSHPymMGWPgzgOaMWBOFWrsAdRCfO8kDHCaS4ppYqtJH38tA4M
	 i6g7lLY0PnDZ5KT3+VqsQKLFnqhvdPAxtBoqNCyudUUunWIueDoDPBVi/yIfqeTYjFihy
	 JUUH5QkNS8Z4zpDlI/wh5RQwMaNo+GhCBnf/3I4XBsk4gW27YNBpOKztWAiGohtIPFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510715;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=95k2Iy13yoDS+kywNlvIjNWyQBsXVtjAHDEMSkqvDoU=;
	b=h/0HtippPnXyjsrNbNqwgNbPuUydebdMJ2rabBsOpStQdVXWRWn35YKktmgkciBUJSke
	 /LdbCFDJCdpIb1bh3ixrOMWVFTsplQl66EiqvVzOx5CosUwHp2xt/UqV6SiQfp356RUm9
	 mlEHcifFdfXaNh+j/K5bVfiwo3kmUMv9VBK9mHNkus0l+l6MqW5Q9aerqknCZEpTU6EA2
	 QVT5WDtcnRoe92AVHE+YZS7FOxY7m2E6mTybXTfD3wrju+EDGGxVsZ/rjhE6kB+0ToNPC
	 q/ako5RurE8nlQrzaqjL1lt6+jBGg1px7+nQOUuvGjDLrk4+rIS9bTBPXElUzQP/x/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cmWllr+G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A488606A323
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 12:31:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cmWllr+G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 197201F00936;
	Thu, 17 Dec 2026 12:31:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797510714;
	bh=95k2Iy13yoDS+kywNlvIjNWyQBsXVtjAHDEMSkqvDoU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cmWllr+GWNLbed/HbyphfqZzMNdj5ru60kznKo8tA098RbBZBlbfHrAHjru+dQ5il
	 KlHwGvTQYb11de2UWJjFUDli1ddxugsXYMHqABES94Mw2eQye+T4N81RQD8Xj51nCc
	 bFkZbMk1Bnv8EfhddWLPUdtlcNLSKezTliyTM7sfkFiOhS2IQm2OHlQsuPXzj8i3pQ
	 ornnl6/Y1dbd6ouMrtut1oIN7yaWjUoTQ/1dcAUUbHgR2RqFTg+TFOcBpk0gcnl0ms
	 XTOryfOwYujTRR1K6o3qJVdGkTHprl9jrWgTUytQiM5Hpei9/GrC5a6pN32Eu6Up5C
	 r+HDiMXBGMToQ==
From: netdev-bot+sinfo@kernel.org
To: Suraj Gupta <suraj.gupta2@amd.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>,
 Michal Simek <michal.simek@amd.com>, Russell King <linux@armlinux.org.uk>,
 Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>,
 Daniel Borkmann <daniel@iogearbox.net>, netdev@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, git@amd.com
Subject: Re: [PATCH net v2 0/3] net: xilinx: axienet: Fix teardown after
 failed MDIO setup and open
Date: Thu, 17 Dec 2026 12:31:53 +0000
Message-ID: <179751071366.3303.5414947629185731155@kernel.org>
In-Reply-To: <20261217122704.3807004-1-suraj.gupta2@amd.com>
References: <20261217122704.3807004-1-suraj.gupta2@amd.com>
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
