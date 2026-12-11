Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797018310;
	b=RvJJMhJKH65ITA4Z6HVhYjb9NXtjTC7Y1z/AT1DjtySd4Ba88NEKF9UbWCjUaQqC/j6k
	 roe6w1RUzblENbwWwaCCmJCcmousTuweORYNw5rwBOz1fyOFrmJ3+rvw3dGzrL4W1u41l
	 kqYXWq6A9GUaGSe+obgz98mXiLsMvGLhTbmDkCkyxOD6lUbGYr8H1Xuxk1Fi1URziguZA
	 Gg1MehEwB/PuMRELWrZwa43bg4yEx1+1aMVltVVgHpjOZQlM//gV80J4+gxyBfAS2NqN8
	 g0mihd2qnYysfFwN2pO0CZcl7+ktAjkYnDA+m0hrAOHnd3YQWq1VG+xnp7n05kEi41g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797018310;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	b=1PJjSCWwKTdNMTUrrzpHO0q559/xN4iGpJCsJi5UJ0R/uGALyxr0QYDCSYlzQ6jHnoG7
	 SubphSXbDma7rhmHg5DaQWWRZVM7ms01a+6s4t6cQUIacizGNRuWTlV1Gqva63I+XuyFn
	 aB1LoeooVO2S1U3xQnisqHpEnyfMvJdKLmpDKhmxXdDBPj1h5Jn7On0YWQPjXWQxEBkYd
	 sD/rYZ4R23VxYI35xxWHdSdeBILEIAyNZ4J3auRlDoqxyjKzLxeeQhHeCbB3eedck0tYP
	 4zhkh5m87d5HPjjzbj3EcEORFtl9lHol/Ok6C/XbZ8VYi5PWv9L5FgmhweMs4gFv1/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cqQ9VsUE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9952606A31D
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 19:45:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cqQ9VsUE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22BA01F01563;
	Fri, 11 Dec 2026 19:45:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797018310;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cqQ9VsUE2lrYusyWo1ZX93w0msXlLhUoHmEz+zaay81Ytf6eMQDd5WBG7/boTegvX
	 2mifnUwn7/EFzP7BTjgmq5qOEx2SR5AkCADpHLDP1hmIBY6Vg6B4BodFsk0z4ewlt5
	 LeveyUjHKnm8MIDo7F+Ygc/Lui4RtwmjAfgAW+0WioWz8jou3K6wq2P8Cuah5KrOkB
	 e5KEwQIEQ5ioCjBZ/SPStU1xvV5poh6+K/XtF+hHT751prq+8ZJGITWaqXGFR52Kxh
	 x8ixWtGBlWAARkm9iZD4LTLUmg+Tg4csY46MDqG1GryxG8VOrH4HB5Rc3I3ZmTYcQF
	 3HhxgTa84C2zg==
From: netdev-bot+sinfo@kernel.org
To: Alexander Duyck <alexander.duyck@gmail.com>
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@google.com, horms@kernel.org, kernel-team@meta.com, kuba@kernel.org,
 pabeni@redhat.com
Subject: Re: [net-next PATCH 0/5] fbnic: FW mailbox response fixes
Date: Fri, 11 Dec 2026 19:45:09 +0000
Message-ID: <179701830966.3307.5073660804087344505@kernel.org>
In-Reply-To: =?utf-8?q?=3C179701687884=2E268913=2E17750237306935361223=2Estg?=
 =?utf-8?q?it=40ahduyck-xeon-server=2Ehome=2Earpa=3E?=
References: =?utf-8?q?=3C179701687884=2E268913=2E17750237306935361223=2Estgi?=
 =?utf-8?q?t=40ahduyck-xeon-server=2Ehome=2Earpa=3E?=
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
