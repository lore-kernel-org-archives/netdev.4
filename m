Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796259199;
	b=bSib5sEONTTMyV0nAcjcJ1PeDfW0mZe2NUmtMJ32LfEP7Rm8OgfPBP2xePiN2ElQk2oo
	 TK1TL1bf7Y/sJdTRQg+Bi8EI8ixb9vUDcu04q5cfcTmssXcHUm+CB0lfcxHUyAB74OVvo
	 dgzCsn5VGF3if9a7hZlRC726umqZveLJOo4L7nwi/OBN5o8QgvVmTfa646SadzqVBTiBC
	 wt1QqqK+vNwS+FmfqL/I33riKDCj8R12ZAIPU0Wje+OkCt8hDEsTBiwKVgOaurk5JC/Ys
	 6h5yGtndB7xc6AIJYqlwDyaoWJBlFLIsOhccpjK6PzkkAW4+/ZMaN+B+CxheIUD0vDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796259199;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	b=KeFgO/stK79DyGJkswQnSBOkXHERMR+zddJRppbE4PSGOJZoam5roiQaFvbuntzWq0/y
	 x4w/tuFaxoPjKgeCHbxoyPRxUyQt4+/6j6D/r4nB8k4WhG5ZCztcnXHOi6TAAMSPStXq1
	 fBRdex7wAH6QzpYHPKu+jPFhQnWsCIgHtUr3nmUsN6K3s+dOIWs2cQvFK2fDe5CN6Q1PQ
	 6APoqFEiq7+y/Yf8dhEAzvMk2HeXAlVnOak2HCDPk21RUXFHfwDfhUH9DW1tJpMSYsuFg
	 y8QReWPE7bSS8OjvRhuaESrEyifaHBAetpy5WE5QYm9WzUXWlq7Wl5GoJjx//Sr6iuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jJ3AKEb3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFB1F606A322
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 00:53:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jJ3AKEb3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6EFD1F000C1;
	Thu,  3 Dec 2026 00:53:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796259199;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jJ3AKEb3DAGGd4w2WAO8TA8I6q6Eyx86399nfCdqgDQwvwrJF0fjiZE+P93eAEEai
	 Cso59jZAcX1xFcfb83tEunEg05FxyJFn/EKzB8oReNXdc1h7207zeGiFwayxPE5n4A
	 2eisro2Gh18TW0Q0xutdactgC8sYWzu2EfdNWcg2kK6Ym5zYIWw4NVJ3e1VaFLR2os
	 YHj1YFHTjzspf3qG7wxwjBuk8wne2kH5Z3YKHnxQmS7+MW6iOO9qtbgqPSga/dLDuE
	 r32U4H5Gk4QXU6HbiO0eM9wJPi0NaAon954tX++l3XCLX0x3xnABJgNi7IDIhEuxlk
	 A4PE2flqL/4vg==
From: netdev-bot+sinfo@kernel.org
To: Tony Nguyen <anthony.l.nguyen@intel.com>
Cc: davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 edumazet@kernel.org, andrew+netdev@lunn.ch, willemb@google.com,
 netdev@vger.kernel.org, dima.ruinskiy@intel.com, paweldembicki@gmail.com,
 pavankumaryalagada@gmail.com
Subject: Re: [PATCH net-next 0/4][pull request] Intel Wired LAN Driver Updates
 2026-12-02 (igc, igb, e100)
Date: Thu, 03 Dec 2026 00:53:18 +0000
Message-ID: <179625919836.3305.617799033991626977@kernel.org>
In-Reply-To: <20261203005042.348952-1-anthony.l.nguyen@intel.com>
References: <20261203005042.348952-1-anthony.l.nguyen@intel.com>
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
