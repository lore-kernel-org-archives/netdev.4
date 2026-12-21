Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845630;
	b=KoZWSJqv1o3rZWzBb5R3exd3FoRr3imB8NkCTFLpvnMLyy427cfJKyq2DK8PZ5Pp67UN
	 9HgJoqzxY10hSfeuG4GzDUxLYF+Q5mLSFJ4tpZs3/lYuUTCZMmSoHQk+MuP24HrNnM9cA
	 sdqBppo/QAPSmJnyVxFHdDL7ry5P3YGVPbeigS62mtYdvokfCFUK+etXutSZqhG95heMU
	 ipQv1RG3yQn04L4QHphQ+ohQYIiOvo2VRDC7u5l9GpJa+q67iWZYQDVs1hsyci3hZ9ghf
	 bydrHhD8TETZH5EuIpt2IVi6yo7Y0TrQuLdxKv/gB+V7gvdfvfe6v7k8OVfVnX4+mew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845630;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=TdBx+6NusYBnrnn6SosuWRzxZqwMG6dqvQPGKYKbWkssYo4IXKgqL5bNy0bRCZ8+Zq/b
	 YGByFrtaNgUGt5s00/fnRNQrQihtSOnThBYHZkUqtpU/VvYSTPEpP3x9qKYoQm1yysDHA
	 rSXyBJ8NOHOcM06Ea1ktuKusS6S3WmKQH2I7d24/VtgZBj2wegq8DPPMJTVHCrGJiMG3X
	 sVtelI9h2fSwVgEdUe/7FBm2Mwe2PsLjgvMyDmTENXeAvEq42Kf1oE2UGSMpWkg2Jy0zI
	 Gu2MyHxTKrKgAiNi6NGZ7q8QHveGesZk64yemYTHo9GL7nX/MBCnboGNj79eb980wXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OHiQfgh9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DFCA606A31A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 09:33:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OHiQfgh9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 487751F000D9;
	Mon, 21 Dec 2026 09:33:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797845630;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OHiQfgh96MJwI7d1/tt9feaQU8JJUqNtN6iBzOgMeV5aMy2+cbbJU/BeXnczKrnmx
	 +D42CJBmK59JDVOTQgCQ4S1OwcjF6q2El3fe47E74V+/KOFOeH+QSAwqHKKh22OHBi
	 7mNzgW1ugcOBA+CApZUwGgx0AzU9FnQV9OGhZvxIfvbMbksopTGKHXGjii7ODIZYsY
	 a9+NwfLXKAL64CUo4LN8azNkP2/C5itoSNSKiBylse6C3Z2qQobJLHGB1IbqIGrR9v
	 v49xlS2u4JPvWzUkl+2CKxOUruVrhXXK4iqnSI5Q/VI3K7fmDRLFciGtDbSnN7S2Mr
	 w1a/RZ7OAwWJQ==
From: netdev-bot+sinfo@kernel.org
To: Quan Sun <m202672221@hust.edu.cn>
Cc: netdev@vger.kernel.org, sashal@kernel.org, richardcochran@gmail.com,
 horatiu.vultur@microchip.com, daniel.machon@microchip.com,
 UNGLinuxDriver@microchip.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 Lei Guo <M202572300@hust.edu.cn>
Subject: 
 Re: [PATCH] net: lan966x: fix ptp_skbs double decrement on a stale TX skb
Date: Mon, 21 Dec 2026 09:33:48 +0000
Message-ID: <179784562879.382735.3177552616661580501@kernel.org>
In-Reply-To: <20261221093024.3047258-1-m202672221@hust.edu.cn>
References: <20261221093024.3047258-1-m202672221@hust.edu.cn>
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
