Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798693816;
	b=A847fwCeyIcTFLzgFl3w6aOHflikqv16/Embd6PAwzkesxLUGJPTpEbWrxYQzgt90+KV
	 jrPyEvz2YQVrJaO3iM4UPGNAI6Clkce8+s9kz9U1mHSn1QfCCIB2m7JrvnWiX7V9o1CpK
	 3+YYUip8nTAhgaes+A/z4t/Zpz8E++PLzsBGZUSl3Ck92oGUeCraBRTzIWXcUDUtA/KdJ
	 JXmVNOBwFs2eEU+3I/eiIRltyQNNdz985JkkkHjyVpH9gPRzhRU8WdYOHCX9j0GC7rq0N
	 l8nC/k400XG6pyOqxQc2zT5pQ1mIlT8zkpKBXi8kvGg/+++h9pEj2NODI0tX/J6duqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798693816;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=95k2Iy13yoDS+kywNlvIjNWyQBsXVtjAHDEMSkqvDoU=;
	b=jaGJNGY00ULq6WD6qMQXk9VxZEUrEwj5rGKoBxP1AFVYfb/o2Y+g9l6IxMaw8YEFCgYs
	 4ciygZrhP2hN6IaYGSSGTiuKrRaj8q3yAHpZBvmFuVokZR0BYLPZ5sfL/+Bj+7olcqamM
	 ixZCOjga454Ne9aKGtADnC/H/OK9MZATRrPDDxt5N37Pde+GfBhT7MKjrLulBn4HfEePW
	 CCeT0nIkGVHWjkIvnSQoYZnxxx/k9LBBIPzOqzQnUh7kMB6XoExRkAez9V2mJqZiWGzUw
	 hBATC16Jha35s713ijEScFPfQ8boa4uh4kHjttdWnNVT9VS16v6hIa1YAUFPPjtezCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R3ikD5Hg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E854606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 05:10:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R3ikD5Hg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D53AE1F000DB;
	Thu, 31 Dec 2026 05:10:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798693816;
	bh=95k2Iy13yoDS+kywNlvIjNWyQBsXVtjAHDEMSkqvDoU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=R3ikD5HgKQpxQsiJ/Mvh2ESg+l4EjWgEaE0DbDfJ0PRXzmry/9ArAsWYb9EV0nFNI
	 V0fEkrUn0kUXG9DGKUxviqjBAjLyMnFiWHbBZ4mJ5gxXqqN8j/tkONYy+Ag8yObp2w
	 G5mkXuuJ/gVHynZtYEktwZ7YBgeI3lJYQfroTBMAJTCijOv0vY7B4zgD7dR1uNuPKR
	 u/FUUMciaTX5mPAMhHKeks7NRhMv96IRmvH1KdvrtinJzhiNpMy7gzK39A4YoK5ncJ
	 /2AHJNlw8c4SDtxUHbcFugffWLheRJFUprpZ70mSH4AzJIp3pQknO7tOtH8NgL+xVF
	 KwYOpcLFQ/Aiw==
From: netdev-bot+sinfo@kernel.org
To: Jaeyeong Lee <lee@jaeyeong.cc>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>,
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Subject: 
 Re: [PATCH net v2] ixgbe: match redirect targets by net_device identity
Date: Thu, 31 Dec 2026 05:10:15 +0000
Message-ID: <179869381545.3287.11901277389902523634@kernel.org>
In-Reply-To: <20261231.bug110.v2.signoff.5944b21b86de798d@jaeyeong.cc>
References: <20261227.bug110.abb9718387bc16c1@jaeyeong.cc>
 <20261231.bug110.v2.signoff.5944b21b86de798d@jaeyeong.cc>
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
