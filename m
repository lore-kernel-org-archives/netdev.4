Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797090140;
	b=XzaimjRw6CNdp2zqoYXFoT5WivFVZ0bDU39ijfQWPKDo2e7+MQ8+uP5EWMc1KCHyenUA
	 aRVOFnEQRyPSZU3GN5fQFFVkwHqdsGwFfB/5q3QLJ2V8pHEFUqv3hnN/9i6c1hZXb58ki
	 KKOy7fud0ankxi1R+8KD8mrV+ng/EIKaxLdPklwRr08uKbYBCY+4IITP8e8hwYPPpr0jR
	 C6tqMs9SC1V0ucZ4vyBfxKPKi16b2kiYgWFXPDAeEHbB/wYhf/MOzkLUU+JF74X3iQmTi
	 LPeAs8D2fehrUN7fp7Eh5kQRq7mLbN9MfuZDeoG95cgION7hBVCp6+e8b2AcNspSm1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797090140;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=wsjLDmwzf/kdce/A9lQ1mbp1XnFCD6cbZlpN0JW0DS2wxcbWiVYvZDEtFVoasgT5mhw7
	 vsvUWDrjjlxToJ4HmL+HSnrZmROM06BUMSuSzaittULYN79mGZXj1vzRBrTCIj43mRu4u
	 g06yUdyZegjOWBWvZiPJvhBzsatavbazJ9KTBcJRh7vCAZmjjEmCS/EpxdrQvzlvmxGxd
	 1uEZ7uUT0OBU31NEqJenmTI4oiAeIViZ2he5VDNTtbMcYL77+cVgH2x1WN6GHcnTulvQy
	 sUT9PnfXVSIDqYp/e/Dfb/q5xd0GjcAvOkVtWO/ZM7I988vOXAu/xjyzLp/p8twR/bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jL2edLT2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8859606A31A
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 15:42:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jL2edLT2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 065DF1F00936;
	Sat, 12 Dec 2026 15:42:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797090140;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jL2edLT2noP4CU1fukZxxF6Vcy4SU4ogF439+QVDmKGW82+djpvQk/FdMDXygxloa
	 L+QK1/TEV3jb/DFbvcGBS701A1lDWqr/vd/ulv1djtGdVoZ9yIn6bS9eguGkx3tEL8
	 qPM3pSjTybta/otTXF3tF83qRNgsI7Hog1/0t3DRg5CiI9TcW+0CJbbtnEDVpOt6i+
	 5TJqCATJfRprXfEMXHLbMDcO7cVZtPJDznqk7DTv29tjRdYZlWduoYK9O72YCSh7Zu
	 iDgRoz8DE1GM+sG40BPmgP1iHSIT8m9Ef/3F6i+4rHv1EPZWo8F5OGjky1Mwr5lQVR
	 y7qp6TM1nQL7w==
From: netdev-bot+sinfo@kernel.org
To: James Sawyer <james@jamessawyer.co.uk>
Cc: David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 netdev@vger.kernel.org
Subject: Re: [PATCH net-next] ipv6: do not confirm the neighbour on ICMPv6
 PMTU updates
Date: Sat, 12 Dec 2026 15:42:19 +0000
Message-ID: <179709013953.3307.7649999158934123325@kernel.org>
In-Reply-To:
 <20261212-ipv6-pmtu-no-neigh-confirm-v1-1-0f0806286b79@jamessawyer.co.uk>
References:
 <20261212-ipv6-pmtu-no-neigh-confirm-v1-1-0f0806286b79@jamessawyer.co.uk>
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

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
