Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798356653;
	b=sDh4E+FnQTSmAKCKawiJr6aQQkPfkp4VUJyhUIrDpwqbQ/xQ+mI6paXjiY2RI5E81Euf
	 Vf8MVbTkA38lnvr5NUIN9pcs2y34aq7Du6xEAaNVOgtbKinqPaPRm2tYuVrFpJQZMhqIs
	 ReNmBqHA5KQzskgJcNYc3vNFaBE9mHMemOZali/01bmWB5obpOAACY7WCfOtC89HMLLXm
	 6n4V4OMc0qq55Vmd9iUBzKo1tdfIx3cRgh8jz0HoFe1sUIibRQh09ZXL71z6l8rLL6lo7
	 4zERThD/3lf0dxv7LEI8neBZ3LXiK4hoCqrgwLm98UE4DBeQskSX91auR+JqXXuFGNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798356653;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=95k2Iy13yoDS+kywNlvIjNWyQBsXVtjAHDEMSkqvDoU=;
	b=PmeoXGpqnPqVYJTPRsFDSN8XM8Mz/EE2flwa7AZG+cTR3POrSrE08qIK2gIBkMj3+p85
	 VyG9m7d7N/lGBpRgCaVGBIgwPHr6oQontWw+5jl3MVVbjT3sJgss/TvIrsd7sBtZliWzu
	 P2+G2/bNJjUi5nj61SYBhM9u/KSwyTZRq4zToqwuADq495m8tIU+ojRoPt4fHa3Io+jVO
	 5CJWRH0OF78F2FOAod8SNRR9payrSICBT1flfJPID6CFkCR8fr1u/1mdfgX9SgHBF8Tuj
	 IStWBrRlY+NQ8+z7p3KSaA6LKE5Q07KGlwU30x6e1bcsyel/MyLKM/xQ0rgdtDtN8pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X8Cx64mU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54B0D606A31A
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 07:30:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X8Cx64mU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DED61F000D9;
	Sun, 27 Dec 2026 07:30:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798356653;
	bh=95k2Iy13yoDS+kywNlvIjNWyQBsXVtjAHDEMSkqvDoU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=X8Cx64mU0Ovk/N9fhR+VfE6b5R1JeToBMYUH4zpdB18de7CzhcR82xH5+IOInLiNA
	 0eA6n/9R6F6XmTkgvh1YRdiUyqayN9fYe9jUMKX72WkC0AuLwCBs+67y/vbSAUQUtm
	 8ctlEKVFHdUGJ6+mm+Jg2XwYMtzLSufKseRDnCZ21pGeged2jDqZmVZwNXXoGv1EBg
	 XCxktnh7P8SRVD8uY6JY/2bSlAlV6VIL3hbC0dZmJo21TwJVYACEKlYwd5M3Yzunw2
	 p5IIojIYolIV+PDVfGa9bjLowP5CfJizFJrFN+/bQI3M0h8re9orv1yZC2fuKj4egg
	 v9LOrS8LT2FxQ==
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
Subject: Re: [PATCH net] ixgbe: match redirect targets by net_device identity
Date: Sun, 27 Dec 2026 07:30:52 +0000
Message-ID: <179835665205.3287.6209739696115019195@kernel.org>
In-Reply-To: <20261227.bug110.abb9718387bc16c1@jaeyeong.cc>
References: <20261227.bug110.abb9718387bc16c1@jaeyeong.cc>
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
