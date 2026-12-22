Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797939841;
	b=ZWmCOxv4You91o9aoNkQbUHWq9O5iud9RbmGjqgt6U813SP5AIaCaFpK8WCTuchlhR1c
	 vSJF97U2dduDqI2dnopyLhAbp7GN/JTJDS+YKz/meJZB6bXJZHdrEhSFnroHnalM9Skfe
	 2pynWmm0eF/g6fJByqnw7ldQryYR7OeTbtWSgFfP/ZWeQjG7o4VevcjUV6lR73IktWwBC
	 5Y7C9wjDm2/yYeFrN0HjXOPK4yJkoi9Chsc/n+P7eK9Y2WCmtzqfmuuj/bqh8EyoRPHJv
	 zhqqj07PZF8vu6Bc7k0Vwa/3+7xXTXlPsONWP0GFWUMan+/63x5IVZFgE/5FC6neR3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797939841;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	b=klvnbhhAHkwUBI8B6CFamspOLnJfSIU8B0QzoSOzItsq+wzpGE0d4Tfd9N2cRGNWwcMx
	 P/sQ88GapRWoRnITZPZI68+8Nw2jhgtRt+dsh+Oc9W4atP5yljRs2p9fijaJR5v8eZbFW
	 tSPqeiwm8nmp+9QVANpos5/VZu70nm8PK+G0GXu0w80HAQb4I5HRSlUtCDqxBibXYdft+
	 UFlRpH6lLRw05EkKebzlrVArRFX3AFTXgAqAZEQw7+s4RwANhIht0foX5g/eGuV29Kztn
	 7qGEDJblj/i4KQo2CvfX4IKIHmc5RbFHQLGvx4tnxtRQ0rce+9Dnc4WMCVjbYsQEzPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JBaNBjGN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7CD9606A697
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 11:44:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JBaNBjGN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D737C1F000D9;
	Tue, 22 Dec 2026 11:44:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797939841;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JBaNBjGNfsp7sUqR9XUU7+mo/Y3H5+2NUYsMTLwPi+l75OFGDky/ide/3JAqQsHOp
	 UZXec/UenahwrlR2ql9iztYQdZWocOZaqn9sWyyn027AouY4Ig9hR4ujDL6uKv5PuF
	 unFoUc/G1DYBROI9WyRCpweTuGu6sLSeFOgr60l3B1oqGlTofbYMKzu1sNWWRdnihp
	 JERMtKWXYinF64nHObV5r9kZ6HweH1FIFNz6ZOLH5BYAJr9Az+5A2MkVcGVXqDC0Zq
	 e2sM3rkdoF5+0DZYDn39n+ICpeU7B+5bBOYSl47HSb0m6qYqMcoJld5iLjueiOYIwO
	 o+bjifvskVZzA==
From: netdev-bot+sinfo@kernel.org
To: Tung Nguyen <tung.quang.nguyen@est.tech>
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 edumazet@kernel.org, pabeni@redhat.com, jmaloy@redhat.com, horms@kernel.org,
 tipc-discussion@lists.sourceforge.net, willemb@google.com
Subject: Re: [PATCH net] tipc: reject message whose source address is local
 node's address in tipc_rcv()
Date: Tue, 22 Dec 2026 11:44:00 +0000
Message-ID: <179793984037.3287.5968125412075277910@kernel.org>
In-Reply-To: <20261222114233.402555-1-tung.quang.nguyen@est.tech>
References: <20261222114233.402555-1-tung.quang.nguyen@est.tech>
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
