Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518999;
	b=Ra/h16NQGkjtMWCRDUquo1qN0J7Zq7ZaqLulVXoexHlFdUG7naKQr6+HZADS3IKe2Xe6
	 psGpOA3AZp1J62FZ7sISYI07l1xPLtE3a+cS6QgmkrWPZ2XOJYMNnENLnJwRcj9B4dvKg
	 IZRQjqpTXWThrN2+9UKYhKKmZkr7v80GOV7xE2jKmJ+L2/VP577KLKdPSxljl+tgbOVW+
	 IrpBf9BtDvIgDaf+JOkYjaKk96Mv0DeGn/a5eOM/sjqtIeGP0S19hrKAFXHGJ4vXU+LHv
	 8CBVykMNpyQZ/6fkptkPrclOduoXOO2x45qOXgXu5kXMxSHgZo0dWlaf0jFRKGW8/bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518999;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=BoqkAYCRKSfe0tfFWIZlx8PbLN5GkIYyD3rJVZHUQ/yTehwoSpK1+1PkDpX1i3URtmWB
	 NLTAPvld/uRM/M4c244dTVjBucrfEq4iDN52UHg0v8lKcPVnOL6zyH95R0O6PGt39N/Cj
	 coKmM9xVLQO+d3lRhK+TSWljERZnkgIzQWaqqKIqsQEt4DnffsWW1BmcTMKsLXkRzGy0F
	 RdMbDLve8hxKQBy+tu+Sp0Ghkf97x2JI6c6kS/UldwW2ERSlDM8eWAaln9ppWQ53mKBfe
	 DcGdU2TJFYrkuHJ6P6ccg4fJ1YrQp4vdbS9kI9iXQ4jRSV+Mra8n8gtAPCr/EnOfmfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gujc+kEp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0941E606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 14:49:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gujc+kEp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17AC51F00936;
	Thu, 17 Dec 2026 14:49:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797518998;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gujc+kEpyjCe15pjRwgPb7lpPO9n3/+rn79t5oLtzlSjZPn2QqLfqBLiu+peiIiI3
	 DfFuUlMTMKrtDcH+4ldOfAQx5hWENz3tM3F+9S4YELj31r1Cmy9Fsb1vJNU+5mLdZr
	 UNMkpqMJIR2xs4wCxxfAZvyNPmfCHciktPvoztW2H3A2t4523qqUsLl2Vx7KWrKufv
	 7XE8juKUnkIXCjO0mBi8GG5tpK5Myn8S3tR/LmpXwDd+7aKFWE6dzoKOuEu46mtkjA
	 /GjGYbZ1hbxkOQEp5cLdsDpL9eRf4x/osphNjcRUBUtTq1CIX1F8egNI41SJnvtojS
	 A33CzG6jg0n4w==
From: netdev-bot+sinfo@kernel.org
To: Tobias Klauser <tklauser@distanz.ch>
Cc: Boon Khai Ng <boon.khai.ng@altera.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org
Subject: 
 Re: [PATCH net-next] net: altera: Don't leak priv->rx_ring in free_skbufs()
Date: Thu, 17 Dec 2026 14:49:57 +0000
Message-ID: <179751899758.3303.3701336049842604229@kernel.org>
In-Reply-To: <20261217144423.28133-1-tklauser@distanz.ch>
References: <20261217144423.28133-1-tklauser@distanz.ch>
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
