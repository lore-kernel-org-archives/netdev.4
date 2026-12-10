Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907797;
	b=d8jTNn+f6f5pKpYmBDrE4Cn/oF/iySsrrMenBQ2WUb/WL4xvQ0CV8SACp/TsPYhNScVv
	 8NJOsuxNOt9RBTfsZ/PeTiEp4vEbPYJ1Vncaxnv9uc3ezAS9Zr1icqPC2I+vRf0v6KfFs
	 T3eoS9hYG0wdfT3xVydi6yFuH8cSeZTLxs10wXWwrKcLGcUNyZfIyJPL7YdN5H3GFRFna
	 hnVxoRVTCjV2KBYMKNkvo7DhDsF546EjMDIUpVV4B1aZUVZvJdnULl9F4PWAR1sawBaoZ
	 1VK5hpsDbmGTF5pVsDTQLXx3OX43wSxkAsKMLgKHGC+kif2QM4Nzn5LvHLi5+65EPag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907797;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=ZnXIm0TIWGGOt+4f2l8vn5CFV8XnWlVK/WYPGuJJdfzziXYv7cqBC/eWkEIiFjdtY2ag
	 vxnXn1MGT/b8GcLOg/K5mYb/gvIpsNxc8VObMfSZxYOO8r+GYZhH8ZSfetEEomu8ZH15X
	 p8RIoIOBTfedNr5X4p7yXT5lSFYKkbR0eDY3rnqKA+ObCN6V8VmL5TZN4zHLY+GKssYRo
	 tQs+H0jMNbIlCYb47M2IBVY1jrZmcCGCRs8CzyV0YyBeO2IZnXGhARNQmMos/+zfnq4iI
	 PMEBfXSoEJ1YDjpKMThcnG51CobhHLPhznWc2yeUP/WnwWYGLfyr832DmlyZsBQPhvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pgv5Ubgs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00664606A31D
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 13:03:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pgv5Ubgs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 13B211F0092B;
	Thu, 10 Dec 2026 13:03:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796907796;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Pgv5UbgsfrSt21ssW0PjByxfrI/tYoW9DUWSBSrGalkUTS1LLPoTUVPMAvNGxxOzH
	 wRVyb8QsZ+EGb3LTrl/5jK48YPRagSTNhfHMwb5q47OivTJw8hyZ6NqtsF4vYhhkoV
	 YySlx8uSN/W0o/9uEDqBnunVXy37sAVDUBf+00pe1Jlk3GgcSDLcCaIztQobexnfpa
	 fC10HQf8cHJT32DQ0AQcDj6UCUK10+Y6d5yJdSmGij2lP4SoF80HqfXAIv+R74yS08
	 m6oWFhRm76oXx0z3ncY0cass4XTXxeQc5NxG+Gdia4VuiawRg9nG8uoKRYiO6hSfjx
	 UTnBDZ+Snhxcw==
From: netdev-bot+sinfo@kernel.org
To: Christian Marangi <ansuelsmth@gmail.com>
Cc: Russell King <linux@armlinux.org.uk>, Andrew Lunn <andrew@lunn.ch>,
 Heiner Kallweit <hkallweit1@gmail.com>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 "Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>, netdev@vger.kernel.org
Subject: 
 Re: [PATCH net] net: phylink: make PCS phylink instance access RCU protected
Date: Thu, 10 Dec 2026 13:03:15 +0000
Message-ID: <179690779564.3307.8898000871883533708@kernel.org>
In-Reply-To: <20261210125914.1112762-1-ansuelsmth@gmail.com>
References: <20261210125914.1112762-1-ansuelsmth@gmail.com>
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
