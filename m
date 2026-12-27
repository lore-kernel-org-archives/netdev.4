Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798356661;
	b=tWqB38AJH5oNl0k5vtNv4OQzMd5zeuO+4YnNQi8/5AC4SdVhfm2V69hf72wGhzmeo9QG
	 237pUnNTA/I7ChSJ4zrw/lm7Y1R9+QfLx13SEiKv4sASB21etNRoD7GB0R5ZtR2x5dRSz
	 vD7PCMy0rL4KukIJ7SOhuGeRDfAWjbOA4G+edSk1NEk55WvEtzOdNIZvI89L7J3uPT4ZZ
	 CslvosKY0rtGdNOI1ELWRY1p0BNKab3xuWuwUgvwTDxg/TUS5emjcgJRJOdJFcR5smmmj
	 tubs5pS2A2+kpx8fdGjTeEXL0w5rq9e/ptV10KMVtDsKfrLmgPEmkNlVwulWUbmFrcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798356661;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=95k2Iy13yoDS+kywNlvIjNWyQBsXVtjAHDEMSkqvDoU=;
	b=w+60nVejspqL+CiqCpDDJ14Eb7w2DR72SRQ+STGCrHsAT/Lh3z/WVnSqbexNZwqpdDhK
	 HNhA8VrA0hQyBJCdf7d+kIvT44nfG0f78DOu1T/eSqYSI2Xeqinwu0HQ0qu8q3C3F2ly/
	 yOTSuzMLkF5IpEE9zV8ixQdWfHk7bpg69FnE4SLa/XDz09NfLHifLLWVZkET3dTbMA/sS
	 B9Kq+Tjt/pqVJd/PtffPanlVJcXiIAQ6kbsWvBPpACJbyftroa53CxQ9S/lN7cPyZhv1q
	 o+U9bbxpMmJfew77fAThVB6FbdtCQG5OibSxtd0MouUMDbeciNm8u+j7v9ETiVJnmKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dlkkRu1p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45507606A31A
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 07:30:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dlkkRu1p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 196281F000D9;
	Sun, 27 Dec 2026 07:30:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798356659;
	bh=95k2Iy13yoDS+kywNlvIjNWyQBsXVtjAHDEMSkqvDoU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dlkkRu1p+1nqmwMPUIiFNNcI3KK+qSdoGnNg3XsSIRl9+uIFVI0RcdxuLDo3pfGxP
	 9d1BzlqBSwBUM2kAcW2Rr9hlkA9k6PLuDDMMm4Ej0rz8tZY8DLulFueXw07FXu7rqD
	 OvYZG5BeLDIt89oMFWa9XfvTxr40wVbjje3UKOxiUtp5wU8nEQ8FoMTqIuMxTXnDZI
	 xpdURJTkwaFK8WzwCmK+e8vIFGk9ZCyo7RyiIOUC0pQyiNeQbE0MxYMOZAvVnio8NO
	 yxVIT+1YEnmU/SNkSjoVbRALzvAAbsIYMGmBCgEJxKGnC7yBYvp19LqjPDvJ/gUlRm
	 vVfPO7yFcBRbg==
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
Subject: Re: [PATCH net] ice: identify the eswitch bridge by its net_device
Date: Sun, 27 Dec 2026 07:30:58 +0000
Message-ID: <179835665862.3287.4373786024976757790@kernel.org>
In-Reply-To: <20261227.bug111.29bea53652b66aca@jaeyeong.cc>
References: <20261227.bug111.29bea53652b66aca@jaeyeong.cc>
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
