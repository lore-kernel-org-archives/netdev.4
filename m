Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798894288;
	b=Ggw6y1xefSMCRp1C2GI0uAVvrEEzJzJ/KXdb2YiAkH/pPodwVK6ulqG6lsf5Ro9xcNBJ
	 XfbAp95k0Ye+4uqWdKqrFqNkUpkpxE1WO0alv6XHdnbAXwI/gDQzi6qWnUCjfsCMkYGqm
	 oKOLYipMlWZH+0pmemK2K6CCA765XGw1PSrSYvLnysosVKVTACP5HbCWdwPcs/XWhhqxl
	 r6XbcD5mjt0OFKS+lNlXlQs1Yv1+//d7cMIVt0/ZYhsdU0Mumk12+I93sQRgu3J0mSof/
	 CG1zWoHAPAGbyKmwL63jeype32mX1RVcaxgvO/NulavdW2krMqkpQhO/9zBbeepx9Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798894288;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=gZU+5dail6VKPyy+B/qbd4p6mNXHgy5PSAakRWsd7Z/P7ihETwv584p63RRGUOIAChM1
	 ncFl8HEO8/BzgaMyckBKiSEKcj/lftNXYWNZiyDqyD1DdfS1ZSkZWkQ1fcX8XGs4xRHRU
	 Fkdc4jdMdTkoPlUKbI3sdQB9UXBFeHkz2Om2ktjXbDP4sWzxIFhec3pJ1fbGu28lSTc9S
	 0KMxn988zugm4iWyx4HpiSW9SDXxu3pv3fM1Z0C7wm4FTwp0CK5YS3loTnMEywA8qYm4w
	 IgQBwQuAT+sRtU/4PdzhAIsBg3egbZY3L23yxTLEwpUyijwPcE6+evPatonvE9KIKww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N5bEgcnJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 269E9606A684
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 12:51:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N5bEgcnJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21EC21F000C4;
	Sat,  2 Jan 2027 12:51:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798894287;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=N5bEgcnJT7M5D+9C8/u8BDgGQ8LRa6Kph0bHy/JeY4oRNN4pCi2G//EOn43keddDg
	 DynjpkjTEgjHkiXGB1pQMFWaOKzqtUESNBlXrFGFAlYTX+WRuqRu6rfo72lcGbLsDz
	 /R7tLsDZ3gOoRbutawL8m3KdYuoivZfnhlIyaNeNrI99pV+7MdnF2d6xQQeQK+nEoM
	 GMEF0uwQVK79o4QiFo9RczKk0FtPCSSwL1EBrvluxtQJNjzYwKRQMT/gILqhZZJR20
	 zBbHDw1JichMWZZz2x2Wc5iMZm9MHues7Ufz295JjbB/iiaGSDNYT3FVNDDf7DI3c2
	 Bd58n8psAXqYQ==
From: netdev-bot+sinfo@kernel.org
To: Hungyu Lin <dennylin0707@gmail.com>
Cc: David Howells <dhowells@redhat.com>,
 Marc Dionne <marc.dionne@auristor.com>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 linux-afs@lists.infradead.org, netdev@vger.kernel.org
Subject: Re: [PATCH net] rxrpc: Limit the number of local endpoints used by
 user sockets
Date: Sat, 02 Jan 2027 12:51:26 +0000
Message-ID: <179889428666.3287.6778872673064279043@kernel.org>
In-Reply-To: <20270102124538.63682-1-dennylin0707@gmail.com>
References: <20270102124538.63682-1-dennylin0707@gmail.com>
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
