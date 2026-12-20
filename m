Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797784476;
	b=kSWC3RrBrRREa7O0fqslqiXagHGoa7qZcVOUKcEvh3nzM+BSGKgeBy6hCJ3pDo1UpGRX
	 q+2l7Sd5BquWh0nTrbUlnEDjKvuQlnTzqR0gmxUD0ngWYCPvyROcWyrRRynxFvqv7PzKZ
	 gX3dbxJ11RgU+oQxtIAxQEWEJY7nG9PtPW8hugjh2ofUkYWKsZpwmYNjEehzmC12e6Y7j
	 x3F7qPrpS1CvOu+wIXJ3dfMpquf1lJqbN/2GulFj1BBIc4769nkG7Rx6RgjDFFLD+UGuW
	 pMdyJ2r83G5QL6bM60pLhrVPfI8LQF+wUa2NW3eMF+D4g/RsElDW45UHBlD8zM8/u2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797784476;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=/oHRFgjyaFwzNTt576i5cHB6u/jriWAUcjdCQkQi2Zc=;
	b=Er9ctFuHXpZtNPrjU353UrryWKYFDKz7IGKotAVuWUAw8BTVm8UsOnBke17HhwVbZLkB
	 9JRCUpNyB7471fnlOtnytXfcPOzQYcRJg6dFFB0mbFsExIWF7E+mskgDWQZdwUwHD+hI4
	 315gVOR5ZiKzxWyEszAIvXH7p1vSJiq9srv5nCEL4xs5lPBhRAmDxcOHLMhqpIagXEYlA
	 3LWa1FruiZ2/fyhOru5PgN4EK+w90mznZhXsyS4/MwZhNfbOFTXmUf+kIHQlmPW1GHJfv
	 i+GHaJ3Gx1BMd6Sq1pDh62WrRRUgnue6uO3NH0Bz6TCpygAXKBwUqKcw8m4fI2TZwBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i6llb8ym;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3710F606A31A
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 16:34:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i6llb8ym
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F4C61F000D9;
	Sun, 20 Dec 2026 16:34:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797784475;
	bh=/oHRFgjyaFwzNTt576i5cHB6u/jriWAUcjdCQkQi2Zc=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=i6llb8ymrI4doBMG38pTUpvSNsm3xmnioVJdzH7YshMPaGcCtqqLc4Eh9eG51SrKt
	 Dx27Vz2/kO1CWXBJEa/bhTfjQY5bNMwhX5Tp0oLiQWzW5RTEg/U0/6cyyLAA0jAYeP
	 qhUzcAUvEHPECxOZb10h4yeUvDe90iNJyj3yLtI3F1iZibiedH3FM2YkU+i91EamH+
	 52mZtHs7CcJp1tD47hWqhVlh8pQ0JOUWOakC6R/8XmLFnCufoIcEWMhb7zgUAi9Kdw
	 o10voy/27NRVL/gTAt+hfJqS3Ww5Eq0mLUvhCqogdlaDByH1j4A7Wk/otYpl/Vvfu2
	 6AR/LisK1VWIg==
Date: Sun, 20 Dec 2026 08:34:34 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Linus Walleij <linusw@kernel.org>
Cc: Hans Ulli Kroll <ulli.kroll@googlemail.com>, Willem de Bruijn
 <willemb@google.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S.
 Miller" <davem@davemloft.net>, Paolo Abeni <pabeni@redhat.com>,
 =?UTF-8?B?TWljaGHFgiBNaXJvc8WCYXc=?= <mirq-linux@rere.qmqm.pl>, Myeonghun
 Pak <mhun512@gmail.com>, Eric Dumazet <edumazet@kernel.org>,
 netdev@vger.kernel.org
Subject: Re: [PATCH net-next v12 00/14] net: ethernet: cortina: Fix Gemini
 RX buffer management
Message-ID: <20261220083434.6879bcf3@kernel.org>
In-Reply-To: <20261217-gemini-ethernet-fixes-3-v12-0-5734fa072481@kernel.org>
References: <20261217-gemini-ethernet-fixes-3-v12-0-5734fa072481@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 17 Dec 2026 10:39:16 +0100 Linus Walleij wrote:
> The Gemini ethernet uses a custom software free queue shared by both
> ports. Its page metadata, DMA mappings and fragment references are not
> managed consistently as pages move through the free queue and RX queues.

As much as I'd love to just apply this and move on - the findings on 7
looks new and not obvious in the 10 sec that I spent looking at this.
Since these are fixes feel free to switch to targeting net and you can
keep posting during the merge window.
-- 
pw-bot: cr
