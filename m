Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756299;
	b=TmnNIJG95whe8fCxCQOuoWnnXwMVtRK0cH1NFzhlZ//I405FR6g+0vzj3dxcGdDf/FM6
	 CYPP1fvG+0idr8llLiYZ8HFnJ/G8Oj9H1KOTMnAPJDizV4d0RdJ44RXtunRe1wKq0Z/pp
	 gSgHsgw7R6F9wu2ZDynWHK8KbJ6tKszA69G75HRUvV8sUYlSApJhLBYK6ZvielXcji08l
	 T2k6i2yq5Ljb/7GI0WVZF0Q7bx89AVeVXzKWqlw0JoXwWOsT8pbgxVVJQJCUsQZNNPaY3
	 /0bfs0RHCVfjLgqwP1zW/ofO4pb2W1285z7YAn7P5qG++0XXFWWck5wnahL3GKXI4lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756299;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=Dp/3j9PLnd/Hti6Ie+omOXL5QYFXr1gSkeVMDloKBHI5NkjyeydozdAUonRpMhPcX/ci
	 KewJpRGh7pfIijFgreb5vSm4Wj8JRQIS1wyzXnLmYBzlT5oKcgn1C1vJg1VfgvL0E+f0b
	 T7ZLXQ2Gn5TBoKT8zNIcXr3aM23tkTUUZnFJ6hvTxJZ3R9X1hZbxvSnaP8IHGRYjPldds
	 pdnfIm6ddD63MPRtZDJZ9fL3vZfj5rRv4a0YASaMQ/tp6eh1kgPlsZZg3nvpfr3BLjE2M
	 5Ced731K3WDOrNjcmkhCPz4KtJRZ8Hbt17FcMusFuTzY+8C64HdeoqM1C1lBHW3p39A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IT6V4iX8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FC16606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 18:58:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IT6V4iX8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 503821F0092B;
	Tue,  8 Dec 2026 18:58:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796756298;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IT6V4iX8MTsAZXKbjs2Gfdh4G6XVIZYYBjyXHd9PasFiB5F6QZI+wkp7YSYn9r+it
	 03LGBbuewU7Y7NlHW1oJ+I4oaD3uKEitts03O9YCzIb5KCBBf0k+U0ROSCkHhcZfW/
	 +RgHIQL3ZVJDQ/ZJKYIw/JUWaL/iKspJ3xLyGThc3JkeVpbBWxsBxmQp3qcR9jwuJg
	 fBpEKQMG169oyAaTYIeXgq9K7O/eQtaJD6yPZPIs4Y3vOO+uMzVmMlosEI+VuTrHqO
	 OghX1pKbj9flHTjR8q33HNutRw0WtL4QMBnwjGqmcuqtKEcA/zhc3JGu/7nM/sa1Ix
	 pL/G4wfQIGl8A==
From: netdev-bot+sinfo@kernel.org
To: David Yang <mmyangfl@gmail.com>
Cc: netdev@vger.kernel.org, Andrew Lunn <andrew@lunn.ch>,
 Vladimir Oltean <olteanv@gmail.com>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Julius Bairaktaris <julius@bairaktaris.de>
Subject: 
 Re: [PATCH net 0/2] net: dsa: undo a failed bridge join as a leave does
Date: Tue, 08 Dec 2026 18:58:17 +0000
Message-ID: <179675629781.3307.7780155412589179757@kernel.org>
In-Reply-To: <20261208185553.621547-1-mmyangfl@gmail.com>
References: <20261208185553.621547-1-mmyangfl@gmail.com>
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
