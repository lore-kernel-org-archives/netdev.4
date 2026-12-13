Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161556;
	b=JPD00M+ZCCa7LD9b5gBl0bYIKIOS4CLABeXakreW2QzRT3BLy0Ib9QpccezqHeBPgLhY
	 TIuKXHOTl1bYpwbmdOfUIhLD82vYX7+nmyxgyr0BBHS4iWR+fPyPf+C9WyMdc+P7myull
	 E3Y9F/tHMiHz4T4fhwWH/5Jxdo2ayUGO7qn2RXEo7DY8TQMGy+fmnY+WrBwOyMAk6Parm
	 otJ7SOadYPqVw/R3dcaIQHdWRXfIKSDWmwj8mBwn5xf51pMShIFET/WiUrIYKng1ltcSb
	 u2koQas+UfY9YWrqIwlDO4pbHaY57uZIY5JwVtD2WyklDEIxnQGgpQBJ16AMbg8f04Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161556;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	b=IePEaYXOmoNc//MlGVBFyWOLOL5d7BUomWCvnTm9rXWnHydE6ESfcU24PtGuNGYg1FjU
	 /PqVCTuGnlnUBBXPS07Ba46oCiOIbE6Oiz7pV969lTRYrZUbJn3jFMCt0tEc2gLhhOtrf
	 Cw1ndc85vzZBhOwb7UAZx0ukcGezG6pC46X/KIAZHWG4XfBh7LkHHqDKWEF3ge3N0dLn4
	 ZMqmnOpV9OYKgJ4dYi8iqO2GcVedsDN6uv96FDG1J05G/lwPGSieaS2AR0cJKAdKn+BD5
	 vYbmni7Kc2rQrm2Zwn50/7bbW0eIFtH73To6DoZiQDFza8yGROVlDUsegdM5RYTHgfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ijL1LKKG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3991606A327
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 11:32:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ijL1LKKG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3F6E1F00936;
	Sun, 13 Dec 2026 11:32:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797161556;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ijL1LKKGOT8VRJzeefwLEGv75jKe3oL8ZuNkbELQwd9HjoEbbBXG1uR3FQ+YaKQaF
	 0wG7ivMV/91Li9z+xEM8CnJA9cRrTYgQwr9OBb7n15aS8dT+NenPBEl7jp+UGv3A4F
	 /JG9E0K8f3oUykG+vyn6YuVuztz1HkMG5Y/f9oXxfd2YI/ypxNLItSFTY9shVVMyq/
	 alIv99/hMo3AcH99tEw7TfnAKs1Aclmvi8Qr+4LvEF8WsxKB6kI/zzN+t69b+uYQSk
	 a5Hoa6G1gLV//bmPrk80M/LPYcgSLCmmKpA35CElXk3S0CSFBkmaDa/tGjPI1ldtVW
	 hntpGG20Jph+g==
From: netdev-bot+sinfo@kernel.org
To: Chen-Yu Tsai <wens@kernel.org>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, Arun Iyengar <aiyengar1990@gmail.com>,
 David Laight <david.laight.linux@gmail.com>,
 James Hilliard <james.hilliard1@gmail.com>,
 Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Subject: 
 Re: [PATCH net v2 0/2] net: stmmac: Align DMA buffer sizes to 16 bytes
Date: Sun, 13 Dec 2026 11:32:35 +0000
Message-ID: <179716155522.3294.6822873796231973674@kernel.org>
In-Reply-To: <20261213112607.477267-1-wens@kernel.org>
References: <20261213112607.477267-1-wens@kernel.org>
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
