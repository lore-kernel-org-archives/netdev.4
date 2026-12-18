Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621735;
	b=CefxgzJxpYQjgXc/xxH3tWpk9xb5bNHzyjy0V4rp5jJz0LEPAX98NQ6pJ5e/Qvze/QHn
	 VRYXSUf2yxJzzme5G0IL9ElcvS4rCV3ZpUH0db06LG8wlxIK3+T+Y+O5yTZCldRvhJZ9e
	 fZxTeEe+taskhMNX2zZtJeJZ1Dtx8OuTH3OzWQvN1DSj9xrnVOa4Ujx03BXdAgob1tbf7
	 iT+eFQegS29kpWMXjFNqUinI8g/035AI16FRkKIpCKdf07+WfBYEALbL3QU13llktcLwn
	 EOmm8LkLKhGzb3+FBJAoJYxEYBymz23s5eCi6CEfT2uDbo4YH0Khe3LKfC9og7yLfyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621735;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=kEtONEGtWAOPliI+L00H03TDcvV/GU4J+LKPgmRtCeJ62o5HCxIZlYNY933tjgp+lGiS
	 bVl7pVfdjHXTnB8fkLF8vZhsW78Gn69CaJttmHNSzwBviwBZFBfg5VsZ+zXbqXh+qEbcP
	 BiYdUzVUoeGECihoL29JKYYtUsTPqpYDZjnHUYB/0lyjkc8vOAzdEIexZqSxJfIV1Tvm8
	 lX9sIa8k6o0v2JqEWDGeQ1yoJdyzMZqS3H+DhedYrOzSirF1FFsMgKq8A2NjBSuCQKlfH
	 QzMXV4gpXXtCG3t+t8IW47axfSk0Z8WhY+FrLSKaZQ5ScLiGamGU1mqnChCV9Vh7g2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AwB1vllO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A45760A2635
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 19:22:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AwB1vllO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DA6F1F000DA;
	Fri, 18 Dec 2026 19:22:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621734;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AwB1vllOCiXCWn3idY+zOXsDTyu7yoQNSTcvDkBWS+PLnqoukqv7Gal8kF0Uteaj1
	 2THJtycUS8sYGmVZuwIbVJXPpkqJ9+S2Ac2QgZvFyp8LnKS6TV7qmbAUdHHtf2AzLq
	 Seuombf6i+K0IQ6eNZI+l5I83kWQiEEEb5hGnqjzuj/bvif+H6tpD+T/i1ir4lgWc3
	 8EvabJZBNF7QyOZjGNWpQrOihW7GVbD5ngKa2ozk4iQ9boxNM7KP06Us4x/eC/MSmd
	 unkqf4juJjD9S2AjQwAwUJLswFDUYi41sY1jpCSxTkheXPwVShQuX/C23OOlVxHnzy
	 DbmqJNv0xbW7Q==
From: netdev-bot+sinfo@kernel.org
To: Ren Wei <weir@nebusec.ai>
Cc: netdev@vger.kernel.org, pabeni@redhat.com, dsahern@kernel.org,
 idosch@nvidia.com, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 willemb@google.com, horms@kernel.org, vega@nebusec.ai, x24n8t@gmail.com
Subject: Re: [PATCH net v2] ipv6: cap RTA_DST and RTA_SRC copy size in
 rtm_to_fib6_config()
Date: Fri, 18 Dec 2026 19:22:13 +0000
Message-ID: <179762173386.382735.5198677613873208633@kernel.org>
In-Reply-To: <20261218191836.4000637-1-weir@nebusec.ai>
References: <20261218191836.4000637-1-weir@nebusec.ai>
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

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
